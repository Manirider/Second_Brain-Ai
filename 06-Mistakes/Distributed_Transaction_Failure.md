tags: [mistake, database, distributed-systems]
created: 2026-05-15
status: resolved
severity: critical
related:
  - Distributed_Systems
  - Flight_Booking_System
# ⚠️ Mistake: Distributed Transaction Failure (Saga Rollback Bug)

### Goal
Implement a reliable booking flow for the [[03-Projects/Flight_Booking_System|Flight Booking System]] using the Saga choreography pattern. The flow: Reserve Seat → Charge Payment → Confirm Booking.

### Problem
During a load test, 0.3% of transactions resulted in a "ghost booking" — a seat was reserved and the user was charged, but the booking confirmation was never sent and the record was in a PENDING state forever. These users were charged money for a booking that didn't exist.

### Root Cause
A **race condition in the Saga compensation logic**:
1. The `ChargePayment` step succeeded.
2. The `ConfirmBooking` step failed (database timeout).
3. The Saga triggered a compensation to `RefundPayment`.
4. **The compensation handler also failed** (the payment service was briefly unavailable).
5. The retry queue for the compensation handler had an off-by-one error in its exponential backoff — it stopped retrying after 3 attempts instead of 10.
6. The seat remained RESERVED, the charge remained, the booking never confirmed.

### Fix
**Immediate:**
- Manually identified and reconciled 12 ghost bookings via database query.
- Issued refunds manually through the Stripe dashboard.

**Structural:**
```python
@retry(stop=stop_after_attempt(3))

@retry(
    stop=stop_after_attempt(10),
    wait=wait_exponential(multiplier=1, min=4, max=60),
    retry=retry_if_exception_type(ServiceUnavailableError)
)
async def compensate_payment(transaction_id: str):
    ...

```
- Added a **Saga State Machine audit table** in PostgreSQL to track every step and compensation state.
- Added a background reconciliation job (runs every 15 minutes) that scans for bookings in PENDING state older than 5 minutes and re-triggers compensation.

### Lesson Learned
**Saga compensation is as critical as the happy path.** Most engineers write thorough tests for the success flow and minimal tests for compensation. A compensation that fails silently is worse than a transaction that fails loudly. 

### Prevention Strategy
1. Test compensation paths with the same rigor as happy paths.
2. Dead Letter Queues (DLQ) for all compensation events that exhaust retries — trigger an alert for manual intervention.
3. All distributed transactions require a reconciliation process for orphaned states.

### 🧠 Human Reflection
This was my most expensive bug — literally. When money is involved, "eventually consistent" is not a comfort to a user who's been charged. It reinforced my belief that the **failure handling code is the product**, not the feature code.

