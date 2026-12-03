---
title: Estimation cheat sheet
tags:
  - playbook
---

# Estimation cheat sheet

Rough numbers for back-of-envelope maths. Being within an order of magnitude is the goal.

## Time conversions

| Per day | Per second (average) |
|---|---|
| 1 million | ~12 |
| 10 million | ~120 |
| 100 million | ~1,200 |
| 1 billion | ~12,000 |

A day has ~86,400 seconds; round to 100,000 for quick maths. Peak is usually 2–5× the average.

## Sizes

| Unit | Bytes |
|---|---|
| 1 KB | 10^3 |
| 1 MB | 10^6 |
| 1 GB | 10^9 |
| 1 TB | 10^12 |
| 1 PB | 10^15 |

Typical sizes: a UUID is 16 bytes, a short text row ~100 bytes–1 KB, a compressed photo ~200 KB–2 MB, a minute of 1080p video ~50–100 MB.

## Latency (approximate, order of magnitude)

| Operation | Time |
|---|---|
| L1 cache reference | ~1 ns |
| Main memory reference | ~100 ns |
| Read 1 MB sequentially from memory | ~10 µs |
| SSD random read | ~100 µs |
| Round trip within a data centre | ~0.5 ms |
| Read 1 MB sequentially from SSD | ~1 ms |
| Disk seek (HDD) | ~10 ms |
| Round trip India ↔ US | ~200 ms |

## Availability

| Availability | Downtime per year | Downtime per month |
|---|---|---|
| 99% | ~3.65 days | ~7.3 hours |
| 99.9% | ~8.8 hours | ~43.8 minutes |
| 99.95% | ~4.4 hours | ~21.9 minutes |
| 99.99% | ~52.6 minutes | ~4.4 minutes |
| 99.999% | ~5.3 minutes | ~26 seconds |

Serial dependencies multiply: two services at 99.9% in series give about 99.8%.

## Rough capacity per node (sanity checks, varies widely)

| Component | Ballpark |
|---|---|
| Stateless web/app server | 1,000–10,000 requests/sec |
| Relational DB primary | a few thousand to ~10,000 writes/sec |
| Redis node | ~100,000 operations/sec |
| Kafka partition | ~10 MB/sec |

These are planning numbers, not benchmarks. Say "roughly" and move on.
