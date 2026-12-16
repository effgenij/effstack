---
name: eff-debug
description: Diagnose an unexplained defect, intermittent failure or performance regression in effstack. Use when the cause is uncertain or a regression test does not reproduce the symptom.
---

# Isolate the cause

Example: /skill:eff-debug Find out why large exports sometimes stall. No edits.

Use [eff-explore](../eff-explore/SKILL.md) for missing facts. Reuse existing
observations, including negative results. Keep the project read-only. Run
experiments on disposable data and copies. Do not generate large datasets,
touch live systems or install tools without permission.

1. Define the expected outcome and its source. Capture a failing input and a
   working control on the same revision. For intermittent failures record the
   frequency. For latency compare repeated measurements under the same load.
2. Trace the first point where the two paths diverge. Pick a hypothesis and
   predict what would change if it were true. Vary one condition, rerun both
   cases and record the observation. Reject hypotheses that fail the prediction.
3. Check callers and consumers before declaring the affected scope. Stop when
   you can explain the symptom, reproduce the difference and name a regression
   check at a public boundary. If stuck, return the smallest reproducer,
   excluded causes and the specific missing input or access. Do not guess.

Return facts with source locations, commands and observed results. Redact
private inputs. A diagnosis grants no permission to fix anything. Return to
the caller for the next decision or stop here on a standalone request.
