tags: [mistake, auth, security]
created: 2026-05-15
status: resolved
severity: high
related:
  - FastAPI_Production
  - System_Design_Fundamentals
# ⚠️ Mistake: JWT Token Not Invalidated on Logout

### Goal
Implement a stateless authentication system using JWTs for the NLP Platform API. Users log out and lose access immediately.

### Problem
After implementing logout (which simply cleared the client-side cookie), testers found that the old JWT could still be used to make authenticated API requests for up to 1 hour (the token's expiry window). A captured token remained valid indefinitely until expiry.

### Root Cause
**JWTs are stateless by design.** The server does not maintain any session state. When a user "logs out," the server has no mechanism to invalidate a token it already issued. The token remains cryptographically valid until its `exp` claim passes.

This is a fundamental misunderstanding of the JWT security model that I had glossed over.

### Fix
**Implemented a Token Denylist (Redis-backed):**
```python
async def logout(token: str, redis: Redis):
    payload = jwt.decode(token, settings.SECRET_KEY, algorithms=["HS256"])
    ttl = payload["exp"] - int(time.time())
    
    await redis.setex(f"denylist:{token}", ttl, "revoked")

async def verify_token(token: str, redis: Redis):
    if await redis.exists(f"denylist:{token}"):
        raise HTTPException(status_code=401, detail="Token has been revoked")

```

**Tradeoff Accepted**: This adds one Redis round-trip per request. Latency cost: ~1ms. Acceptable for the security gain.

### Lesson Learned
**Stateless is not the same as secure.** JWTs are great for scalability but require deliberate design for revocation. The tradeoff between stateless (no revocation) and stateful (session store for revocation) must be explicitly chosen, not defaulted into.

For high-security systems (banking, healthcare), short-lived access tokens (5-15 min) + refresh tokens stored server-side provide a better security/UX balance than long-lived JWTs.

### Prevention Strategy
1. JWT expiry should be **short** (15-60 min) for sensitive operations.
2. Implement refresh token rotation.
3. For critical operations (password change, payment), always invalidate all tokens.

### 🧠 Human Reflection
This bug made me realize I had been treating JWT as a security feature rather than a serialization format. It serializes claims. Security is what you build around it.

