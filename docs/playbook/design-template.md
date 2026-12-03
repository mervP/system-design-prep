---
title: "{{TITLE}}"
date: "{{DATE}}"
status: draft        # draft | self-reviewed | mock-tested | interview-ready
confidence: 1        # 1-5, honest self-rating
time_spent_mins: 0
target_rounds: []    # e.g. [google-em-design, amazon-sdm-design]
tags: []             # scripts/new-design.sh sets this to [system-design]
---

# {{TITLE}}

> **How to use this template.** Sections 1–8 are what you say in a 45-minute interview. Sections 9–16 are the depth a senior architect probes for; cover whichever ones the interviewer pulls on. Section 17 is the leadership lens that EM and Director loops score. Don't delete a section: write "N/A because …" so a gap reads as a decision, not an omission. Each section ends with **Architect checks**, the questions a principal engineer reviewing this design would ask.

## 0. Summary (write this last)

- **Problem in one line:**
- **Key design choice:**
- **Biggest trade-off:**
- **Scale it handles:**
- **What I'd do differently with more time:**

## 1. Problem framing

What is being built, for whom, and why it matters to the business.

- **Users / actors:**
- **Core use case in one sentence:**
- **Explicitly out of scope:**

**Clarifying questions I asked, and the answers I assumed**

| Question | Assumed answer |
|---|---|
| | |

> **Architect checks:** Did you narrow the problem before drawing boxes? Is there a business goal behind it (revenue, trust, cost)? Are scope cuts said out loud?

## 2. Requirements

### Functional

| Priority | Requirement |
|---|---|
| Must | |
| Should | |
| Won't (this version) | |

### Non-functional (numbers, not adjectives)

| Quality | Target | Why this number |
|---|---|---|
| Availability | e.g. 99.95% | |
| Latency | p50 / p99 | |
| Throughput | peak requests/sec | |
| Durability | | |
| Consistency | strong / eventual, per data type | |
| Data retention | | |
| Compliance | e.g. DPDP Act, PCI DSS, GDPR | |

**The requirement that drives the architecture:**

> **Architect checks:** Every NFR has a number and a reason. The read/write ratio is known. You can name the one requirement that shapes the whole design.

## 3. Capacity estimates

| Metric | Assumption | Calculation | Result |
|---|---|---|---|
| Daily active users | | | |
| Peak write QPS | | | |
| Peak read QPS | | | |
| Storage per year | | | |
| Bandwidth | | | |
| Cache memory | | | |

**So what:** which number changes the design? (e.g. "10 TB a year means a single database node won't last past year 2.")

> **Architect checks:** Orders of magnitude are right. Peak is distinguished from average (usually 2–5×). Numbers are used to justify decisions, not just recited. See the [estimation cheat sheet](estimation-cheatsheet.md).

## 4. API and contracts

```http
POST /v1/resource
GET  /v1/resource/{id}
```

| Endpoint / call | Purpose | Idempotent? | Auth | Notes (pagination, limits, errors) |
|---|---|---|---|---|
| | | | | |

- **Sync vs async interactions:**
- **Events published** (name, key, payload, consumers):

> **Architect checks:** Idempotency keys on writes, versioning, pagination, a clear error model, backward compatibility. Every event contract has an owner.

## 5. Data model and storage

**Access patterns first**

| # | Access pattern | Frequency | Latency need |
|---|---|---|---|
| 1 | | | |

**Entities**

| Entity | Key fields | Partition / shard key | Indexes | Retention |
|---|---|---|---|---|
| | | | | |

**Storage choices**

| Data | Store | Why | Alternatives rejected |
|---|---|---|---|
| | | | |

> **Architect checks:** Stores chosen from access patterns, not habit. The partition key avoids hot spots. Schema evolution and data growth are covered.

## 6. High-level architecture

```mermaid
flowchart LR
    Client --> GW[API gateway / load balancer]
    GW --> Svc[Service]
    Svc --> Cache[(Cache)]
    Svc --> DB[(Primary store)]
    Svc --> Q[[Queue / stream]]
    Q --> Worker[Async workers]
```

| Component | Responsibility | Scales by | Stateful? |
|---|---|---|---|
| | | | |

**Write path**

1.

**Read path**

1.

> **Architect checks:** Each box has one clear job. Data flow can be traced end to end. Sync and async boundaries are justified. No box exists only because big companies use it.

## 7. Deep dives

Pick the 2–3 hardest parts: the core risk, and where the interviewer will push.

### 7.1 Deep dive: …

- **Problem:**
- **Options:**

| Option | Pros | Cons |
|---|---|---|
| | | |

- **Decision and why:**
- **What would make me change it:**

### 7.2 Deep dive: …

- **Problem:**
- **Options:**
- **Decision and why:**

> **Architect checks:** You picked the deep dives that matter, compared at least two real options, and know the failure modes of the one you chose.

## 8. Key decisions (ADR log)

| # | Decision | Options considered | Chosen | Trade-off accepted | Revisit when |
|---|---|---|---|---|---|
| 1 | | | | | |

> **Architect checks:** Each major choice is either reversible or knowingly one-way. Trade-offs are stated as what you give up.

## 9. Scalability and performance

| Scale | First thing to break | Fix |
|---|---|---|
| 1× | | |
| 10× | | |
| 100× | | |

- **Caching** (what, where, TTL, invalidation, stampede protection):
- **Hot keys / skew / celebrity problem:**
- **Back-pressure and load shedding:**

> **Architect checks:** You know the first bottleneck. Stateful tiers have a horizontal scaling story. Cache consistency is explained.

## 10. Reliability and failure modes

**SLOs:** availability ___, latency ___; error budget ___ per month.

| Component | Failure | Detection | Blast radius | Mitigation |
|---|---|---|---|---|
| | | | | |

- **Degraded modes** (what still works when X is down):
- **Retries, timeouts, circuit breakers:**
- **Disaster recovery:** RPO ___, RTO ___, multi-AZ / multi-region stance:

> **Architect checks:** Every dependency's failure has an answer. Retries have budgets and jitter. Fail-open vs fail-closed is a deliberate choice.

## 11. Consistency and data integrity

- **Consistency model per data type:**
- **Delivery semantics** (at-least-once with idempotent consumers? exactly-once where?):
- **Ordering guarantees:**
- **Concurrency control** (optimistic locking, transactions, sagas):
- **Reconciliation and audit:**

> **Architect checks:** No hand-waving about "eventually consistent". Dual writes are handled (outbox, CDC). Money and inventory are never lost or duplicated.

## 12. Security, privacy and compliance

- **AuthN / AuthZ:**
- **Encryption in transit and at rest, key management:**
- **Secrets:**
- **PII inventory and data residency:**
- **Abuse prevention and rate limiting:**

| Top threats | Mitigation |
|---|---|
| | |

> **Architect checks:** Least privilege, tenant isolation, audit logs, minimal PII, and regulatory hooks (DPDP Act in India, GDPR, PCI DSS for payments).

## 13. Observability and operations

- **Golden signals per service** (latency, traffic, errors, saturation):
- **Business metrics:**
- **Alerts** (what pages someone vs what opens a ticket):
- **Tracing and logging:**
- **Deployment** (canary, feature flags, rollback, schema migrations):
- **Runbooks and on-call:**

> **Architect checks:** You'd know it's broken before customers do. Deploys are safe and reversible. Migrations are backward compatible.

## 14. Cost

| Cost driver | Rough monthly estimate | Lever to reduce it |
|---|---|---|
| | | |

- **Unit cost** (per request / user / tenant):

> **Architect checks:** You know the top two cost drivers, their rough size, and how cost trades against latency and availability.

## 15. AI / LLM components (if any)

- **Where AI is used and why** (vs rules or classic ML):
- **Model choice, hosting, latency and cost per call:**
- **Retrieval / context strategy:**
- **Evaluation** (offline evals, online metrics, human review):
- **Guardrails, safety, prompt-injection defence:**
- **Fallback when the model is slow, wrong or down:**

> **Architect checks:** Evals exist before launch, cost per request is bounded, there's a deterministic fallback, and prompt data is handled privately.

## 16. Evolution

| Phase | Scope | Exit criteria |
|---|---|---|
| v1 (MVP) | | |
| v2 | | |
| v3 | | |

- **Build vs buy:**

> **Architect checks:** v1 ships and isn't over-engineered, and there's a path to scale without a rewrite.

## 17. Leadership lens (EM / Director)

- **Team topology and staffing** (who owns what, headcount, skills):
- **Delivery plan and milestones:**
- **Build vs buy / vendor decision:**
- **Stakeholders and alignment** (product, security, SRE, finance):
- **Success metrics** (business KPIs plus DORA):
- **Rollout and comms** (shadow mode, beta, % rollout):

| Risk | Likelihood | Impact | Mitigation | Owner |
|---|---|---|---|---|
| | | | | |

> **Architect checks (manager altitude):** The plan tackles the riskiest unknown first, staffing is realistic, launch is reversible, and you can explain the whole thing to a VP in two minutes.

## 18. Interview delivery

**Time plan (45 minutes)**

| Minutes | Phase |
|---|---|
| 0–5 | Clarify and requirements |
| 5–10 | Estimates and API |
| 10–25 | High-level design and data model |
| 25–38 | Deep dives |
| 38–43 | Scale, failure, operations, cost |
| 43–45 | Leadership lens and summary |

- **Likely follow-ups and my answers:**
- **Where I got stuck:**
- **Mock feedback** (date, who, score):

**Self-score** (1–4 per dimension, see the [architect review checklist](architect-review-checklist.md))

| Dimension | Score | Note |
|---|---|---|
| Framing and requirements | | |
| Estimation | | |
| API and data model | | |
| Architecture | | |
| Deep dives and trade-offs | | |
| Reliability and operations | | |
| Security and cost | | |
| Leadership lens | | |
| Communication | | |

## 19. References

-
