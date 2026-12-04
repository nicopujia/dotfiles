---
name: verify-changes
description: Use when verifying a code change, before reporting it done or describing it as working in a PR, status report, or reply.
---

# Verify changes

Have a subagent verify, not you. Brief it from scratch, without your conclusions: what the change should do, who or what uses it and how to reach each place, how to run it, real inputs to try, and for a rule or filter fix, examples it must catch and must let through. Include these instructions verbatim:

1. Use every place the way its real user or caller does, with real inputs, since builds, typechecks, and tests alone don't count.
2. For a rule or filter fix, run every must-catch and must-pass example.
3. Remove temporary test code, but leave anything long-lived running in the tested state.
4. Report each case as verified by use, verified only indirectly, or not verified, with evidence, plus what's left running and anything that expires.

Fix what fails and re-verify with a fresh subagent until everything passes. Pass on what's left running.
