# Handoff: 2027-01-01-2029 windows move and skills setup

## Summary

**Baseline:** `main` at acabec1, plus the uncommitted `js-yaml` fix and this handoff. `make api` reproduces the committed API docs. The module loads and runs in Foundry. The project has no automated tests yet.
**Outstanding:**
- Review and commit the `js-yaml` fix (`package-lock.json`) and this handoff
- Agree the working rules below and add them to `CLAUDE.md` (the next session's focus)
- Sort existing Claude memory: project facts move to `docs/` or GitHub issues
- Run `grill-with-docs` on #383 (unit tests with Vitest), after the working rules are agreed

---

## What happened

- **DC23 skills set up:** see `CLAUDE.md` and `docs/agents/`. `ready-for-agent` is not used in this repo. The `needs-triage`, `needs-info` and `ready-for-human` labels were created. No issues have been relabelled.
- **Move to Windows finished:** the same working copy is linked into the Foundry 13 and 14 development instances. They share a port, so they can't both run at once.
- **Makefile works on Windows:** it needs GNU Make (`winget install ezwinports.make`). `make yml2ldb` and `make ldb2yml` have only had a dry run.
- **`documentation` is now a dev dependency:** the Makefile runs it with `npx --no-install`, so no global install is needed. This reverses the conclusion of #241.
- **`js-yaml` updated from 4.1.0 to 4.3.3:** fixes a high-severity `npm audit` warning. The macro compendium gives identical YAML after a round trip through LevelDB with both versions.

## Known and left alone

- `npm audit` still reports two moderate warnings, from a Vue package that `documentation` depends on. The offered fix, `npm audit fix --force`, would downgrade `documentation` to version 6, so don't use it.
- `make lint` reports 24 JSDoc warnings, so Make shows it as failed.

## Issues created

- #401: check that the API docs are up to date with a GitHub Action (low priority)
- https://github.com/DC23/skills/issues/75: rename the `question` marker so it isn't confused with `needs-info`. Until then, its meaning in this repo is the one in `docs/agents/triage-labels.md`, not GitHub's default description.

## Proposed working rules for `CLAUDE.md` (not yet agreed)

These build on the decisions and policy notes in [the previous handoff](2026-12-31-1009-foundry-workflow-planning.md). The live Foundry AI policy was checked this session and still matches those notes. It also explicitly allows AI help with testing and package documentation (4.4).

1. **Batches:** agree a table of small batches, then do one at a time. The maintainer tests, reviews and commits each one.
2. **Design first:** significant features get a design discussion before any code.
3. **User-facing text:** written by the maintainer, including UI labels, notifications and compendium text. AI may proofread. AI translations need review by someone who speaks the language.
4. **README, release notes and the Foundry package description:** also written by the maintainer. The policy only names the package description, so the other two are a cautious choice.
5. **Testing:** automated tests for logic, and manual checks in Foundry for templates, CSS and most UI work.
6. **Sources:** Foundry's client code is for reference only, never copied in. Paid modules are not read.
7. **Privacy:** no local paths or usernames in public files.
8. **Project facts:** kept in `docs/` or issues, not in Claude memory.

Two questions are still open:

- **Does AI post triage comments, or draft them?** Suggested: draft them for the maintainer to post.
- **Does the maintainer answer design questions before seeing the AI's recommendation?** Suggested: yes.
