tags: [career, leadership, behavioral]
created: 2026-05-15
status: active
difficulty: intermediate
domain: career
related:
  - Behavioral_Stories
  - FAANG_Preparation
# Amazon Leadership Principles Matrix

## What is it?
The 16 core principles that govern decision-making, hiring, and promotions at Amazon. They are used as the absolute grading rubric for behavioral interviews.

## Why it matters in production
You cannot pass an Amazon loop by just being a good coder. If your stories do not explicitly demonstrate principles like "Customer Obsession" or "Deliver Results," you will be down-leveled or rejected.

## The Concept
Leadership principles are the "Constitution" of the company. Just as every law must abide by the Constitution, every engineering decision and interview answer must map back to a principle.

## Under the Hood
When preparing for a behavioral interview, use a matrix:
Rows: Your top 5 career projects (e.g., [[03-Projects/Flight_Booking_System]]).
Columns: The 16 principles.
Fill the intersection with a specific STAR (Situation, Task, Action, Result) story. 
Ensure you have "Failure" stories that map to "Learn and Be Curious" and "Ownership".

## Implementation Example
```markdown
# STAR Mapping Example
- **Project**: MLOps Pipeline
- **Principle**: Invent and Simplify
- **Situation**: Model deployment took 3 days of manual testing.
- **Action**: Built a CI/CD GitHub Action that automated the evaluation using a shadow-deployment technique.
- **Result**: Deployment time reduced to 45 minutes; zero downtime incidents in 6 months.

```

## Where things go wrong
- **"We" instead of "I"**: The interviewer wants to know what *you* did, not your team.
- **Lack of metrics**: Saying "it was faster" instead of "latency dropped by 45% (200ms to 110ms)".
- **Arguing with the premise**: Failing "Are Right, A Lot" by not admitting when you made a bad call.

## How to discuss this in interviews
Senior/Staff roles index heavily on "Think Big", "Earn Trust", and "Have Backbone; Disagree and Commit". If you only show "Deliver Results," you will be leveled as an SDE II.

## Related Concepts
- [[02-Career-Interview/Behavioral_Stories]]
- [[02-Career-Interview/FAANG_Preparation]]

## My Experience
The behavioral loop is exhausting. I learned to memorize just 6 robust, multi-faceted stories rather than 20 shallow ones. A good story can be pivoted to answer questions about Conflict, Failure, or Leadership depending on which angle you emphasize.

## What I'm exploring next
Review the "Bar Raiser" interview process to understand how the final debrief works.

## TL;DR
A strategic mapping approach to tackle Amazon's behavioral interview loops by categorizing past engineering experiences into specific STAR stories that explicitly demonstrate the 16 Leadership Principles.

