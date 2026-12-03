---
title: Architect review checklist
tags:
  - playbook
---

# Architect review checklist

Use this to review your own design after each attempt, or hand it to a peer running a mock. Score each dimension 1–4 and log the scores in section 18 of the design.

## Scoring scale

| Score | Meaning |
|---|---|
| 1 | Missing, or wrong in a way that would fail the round |
| 2 | Covered at a surface level; needed prompting |
| 3 | Solid and unprompted; trade-offs stated |
| 4 | Senior-architect level: anticipates the follow-up, ties it to business impact |

Aim for 3+ on every dimension and at least two 4s before calling a design **interview-ready**.

## Dimensions

| Dimension | Strong signal | Red flags |
|---|---|---|
| **Framing and requirements** | Narrows scope early, names the driving requirement, quantifies NFRs | Draws boxes in minute one; "it should be fast and scalable" |
| **Estimation** | Rough numbers that change a decision; peak vs average | Precise maths that changes nothing; skipped entirely |
| **API and data model** | Access patterns drive storage; idempotent writes; sensible partition key | "Use MongoDB" with no access patterns; no keys or indexes |
| **Architecture** | Every component has one job; data flow is traceable | Kafka, Kubernetes and microservices with no reason given |
| **Deep dives and trade-offs** | Picks the real risk, compares options, says what is given up | Only the happy path; one option presented as the only option |
| **Scale** | Knows the first bottleneck at 10×; caching with invalidation | "Add more servers"; cache with no consistency story |
| **Reliability** | Failure table per dependency; SLOs; fail-open vs fail-closed reasoned | Assumes nothing fails; retries without limits |
| **Data integrity** | States consistency per data type; outbox / idempotent consumers | "Eventually consistent" as a hand-wave; dual writes ignored |
| **Security and privacy** | AuthZ model, PII handling, abuse controls, compliance named | Not mentioned until asked |
| **Operations** | Golden signals, alerts, safe deploys, runbooks | No way to know it's broken; big-bang releases |
| **Cost** | Top cost drivers, rough magnitude, levers | Ignores cost, or gold-plates v1 |
| **Evolution** | Shippable v1 with a path to v3 | Designs for 100× on day one; or no growth story |
| **Leadership lens** | Staffing, sequencing, risks, rollout, success metrics | Pure IC answer at an EM/Director loop |
| **Communication** | Structured, checks in with the interviewer, summarises | Monologue; loses the thread; no summary |

## Questions a principal architect always asks

1. What's the one requirement that drives this design?
2. What happens when each dependency dies?
3. Where does the data live, who owns it, and what consistency does the user see?
4. What breaks first at 10×?
5. How do you deploy and roll back safely?
6. How do you know it's working? Which SLOs and alerts?
7. What does it cost, and what's the unit cost?
8. Who can see what? Where's the PII?
9. What did you choose *not* to build, and why?
10. What's the smallest version you'd ship first?
11. How would a team of N build this, and in what order?
12. What would make you change your main decision?

## Before each mock

- [ ] I can draw the high-level diagram in under 5 minutes
- [ ] I have numbers for every NFR
- [ ] I know my two deep dives and the alternatives I rejected
- [ ] I have a failure answer for every box
- [ ] I can give the leadership lens in 2 minutes
