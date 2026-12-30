# Handoff: 2026-12-31-1009 foundry workflow planning

## Summary

**Baseline:** `main` at e453ec2. No code changes this session. The project has no automated tests yet.
**Outstanding:**
- Finish moving development from WSL to Windows
- Update and release the DC23 skills (old `session-start` references), then install and set them up here
- Agree the project-specific skill adjustments below, and write them into `CLAUDE.md`
- Sort existing Claude memory: project facts move to `docs/` or GitHub issues
- Run `grill-with-docs` on #383 (unit tests with Vitest), the first v2.0.0 issue

---

## What this session was

Planning the overall approach to the project, not a specific feature. No code was written.

## Decisions

- **Understanding comes before speed.** Work continues in small batches that the maintainer tests, reviews and commits. Larger batches would be faster, but would erode their ability to maintain the module without assistance.
- **Human-in-the-loop here means** "pair programming, with small iterative loops of dev & review".
- **Significant features get a design discussion first.** This applies especially to the ApplicationV2 migration and fuzzy time. Describing a feature at a high level and letting the AI build it is not acceptable.
- **The DC23 engineering skills will standardise the workflow:** https://github.com/DC23/skills
- **#383 is the first v2.0.0 issue,** using Vitest.
- **Development moves from WSL to Windows.** Foundry and its Node version already live on Windows, while the WSL copy of Node had gone out of date unnoticed. One environment also avoids mismatched npm binaries and unreliable file watching.
- **The repo will live outside any single Foundry install,** with a link from each version. This keeps the project and its AI context in one place when Foundry 15 arrives.
- **Personal machine details stay out of the repo,** including local paths and usernames.

## Foundry AI Content Policy

Source: https://foundryvtt.com/article/ai-policy/ (revised 18 March 2026). Check the live page before relying on this summary.

- **1.1, scope:** "user-facing content" means anything "delivered to or executed on a user's computer as part of a package", plus marketing materials. "AI usage outside user-facing content is not restricted by this policy." Issues, PRs, plans, handoffs and ADRs are therefore out of scope.
- **4.4, code:** AI assistance is allowed. The author must be able to understand, explain, modify and maintain all of the code. Commit history and design notes can be used as evidence.
- **4.4, Foundry source:** Foundry's client-side code may be given to AI tools, but only for developing Foundry packages. Use it to check API behaviour, especially for ApplicationV2. Don't copy it into this repo.
- **4.1, user-facing text:** must be written by a human, including UI labels. AI may proofread and format. AI translations need review by someone who speaks the language.
- **4.5, marketing:** the package description on foundryvtt.com must be written by a human. The policy doesn't mention READMEs or release notes; the suggestion is to treat them the same way.
- **Disclosure:** not required for compliant use. The module doesn't carry the "Zero AI" tag.

## Proposed skill adjustments (not yet agreed, except where marked)

1. **`grill-with-docs`:** on design questions, the maintainer answers before the AI gives its recommendation. This could be changed in the skill itself; the rest would be project configuration.
2. **`tdd` and `begin-coding`:** require tests for logic, and use manual checks in Foundry for templates, CSS and most UI work. Record this in `tests/TDD.md`, with a matching exception for `begin-coding`.
3. **`CLAUDE.md`:** the maintainer reviews and commits each batch, and writes user-facing text. Project facts go in `docs/` or issues, not in Claude memory.
4. **`triage` and `to-issues` (agreed):** use both, without `ready-for-agent`. Every issue is human-in-the-loop, because the maintainer always does the in-Foundry testing and PR review, even when AI writes all the code. During setup, don't create the `ready-for-agent` label, and define `ready-for-human` as "fully specified, ready to work on with the maintainer". Still open: whether AI posts triage comments directly or drafts them for the maintainer.
5. **Artefacts:** commit ADRs, plans and handoffs, after review. ADRs should be in the maintainer's own words.

## Questions for #383

- **What to test first?** Suggested: the time calculations in `timekeeper.mjs` and `helpers.mjs`, using characterisation tests that record current behaviour.
- **How to handle Foundry globals?** Most modules import `settings.mjs`, which calls `Hooks.on` when it loads. Options: stub it in test setup, move the call into a function, or extract the time calculations into a module that doesn't use Foundry.
- **What stays a manual check?**
- **Should CI run the tests,** and when?

Tests should live outside `src/`, because the release workflow packages that whole folder.

## Later v2.0.0 work

- **ApplicationV2:** four settings forms still use `FormApplication`. Suggested approach: agree one pattern, record it in an ADR, then convert one form per issue. The maintainer could convert the first form.
- **Fuzzy time:** agree the vocabulary in the domain dictionary before designing the feature.

## Ideas to explore

- **Claude in Chrome:** could let the AI do first-pass UI checks in Foundry, in a test world. It would add to the maintainer's testing, not replace it.
