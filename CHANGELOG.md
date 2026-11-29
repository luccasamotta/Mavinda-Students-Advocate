# Changelog

All notable changes to this project are documented here.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project uses [Semantic Versioning](https://semver.org/spec/v2.0.0.html): a major version for prompt changes that break existing state files, a minor version for new rules or features, a patch version for fixes and wording.

## [Unreleased]

## [2.1.0] - 2026-11-29

### Added

- Finding out how you learn: the first sessions ask about real past experiences ("something you learned well, and how") instead of labels, and run a short taste test of 2–3 ways of explaining (dialogue, diagram, worked example, analogy, hands-on).
- Method review after the first 3 sessions and then about every 5: results by teaching method and by question format are compared with what the learner said about themselves, shown with numbers in 3 lines or fewer, and turned into one proposed change. The learner decides.
- `method` column at the end of `drills/results.csv` (how the topic was last taught). Older rows without it still work.
- Learning profile in `notes/progress.md` and the `STATE` block: how the learner says they learn, what the data shows, what changed, and the date of the last review; scoreboard by method and format.

### Changed

- The quick start now also asks the first "how you learn" question.
- The "is this still working?" check is now part of the method review, so feelings and results are looked at together.

## [2.0.0] - 2026-11-28

### Changed

- The agent now works for any subject and any goal (a test, a skill, a project or curiosity), not only multiple-choice certification exams. It introduces itself as Mavinda.
- Intake offers a "quick start" with defaults and a path without an exam; preferences are re-checked about every 5 sessions.
- Practice formats fit the subject: short answer, free recall, worked problems, code, speaking and writing, diagram labelling, case studies and multiple choice. Open answers are graded against a stated rubric. "Choose two" questions only when the real assessment uses them.
- "Mock exams" became optional "check-ups", with weights from the official syllabus if one exists, otherwise agreed with the learner.
- The default answer key covers only missed questions, plus the deciding clue; the full key is available on request.
- "Practice before theory" is now a default the learner can change. "When in doubt, choose hard" is replaced by the levelling rule.
- State files: `drills/results.csv` columns are now `date,round,mode,format,area,topic,level,summary,answer,key,correct,error_type,contested` (`domain` renamed to `area`, new `format` column, new `slip` and `input` error types, `input` meaning the typing or voice tool changed the answer, `mock` mode renamed to `checkup`). The `notes/progress.md` template has new profile fields and review dates. Version 1 state files need these small updates.
- README: setup now says to make a private copy (template or new private repository) instead of a fork, to paste only the part of `PROMPT.md` below the line, and how to use it with any chatbot or any AI tool that works with files. Added an example first session.

### Added

- The rules file is now `AGENTS.md` (was `CLAUDE.md`), a file name many AI tools read, so the agent isn't tied to one AI product.
- Evidence-based methods for everyone (retrieval, spacing, interleaving, worked examples, words and pictures together) instead of fixed "learning styles".
- A concrete review schedule for missed topics: about 1, 3 and 7 days.
- Neurodivergent-friendly defaults: chunking, summary first, progress markers, low-energy mode, optional timed sessions with breaks, plain language, spelling not penalized unless tested, routine changes announced first.
- Suggestions of other AI tools when they suit the learner better, without claiming features or pushing paid plans.
- Academic integrity rules: no graded work done for the learner; explain, give a similar example or review their attempt instead.
- Privacy and safety rules: permission before saving sensitive notes, no names or contact details in state files, care for minors, and what to do in serious distress.
- Accuracy rules: no invented sources, step-by-step checks for math and code, a clear list of facts that change over time, concepts only for health, legal and financial topics.
- Language rules for conversations and material in different languages.
- Today's date: the agent asks for it when it can't see it, so review dates work.
- The `STATE` block lists the topics asked so far, in a compact format, so questions aren't repeated without file access.

### Fixed

- The prompt claimed to be subject-neutral but assumed one kind of exam throughout.
- The README told learners to fork and make the copy private, which is not possible for a fork of a public repository.
- The "protecting the answer key" rule now says honestly that it only avoids spoilers.
- The README quote is now attributed.

## [1.0.0] - 2026-11-28

### Added

- Adaptive study agent prompt (`PROMPT.md`) and the same prompt as `CLAUDE.md` for Claude Code.
- Empty state templates: `notes/progress.md` and `drills/results.csv`.
- Design notes explaining why each rule exists.
- CC BY-NC-SA 4.0 license, Code of Conduct, contributing guide, issue and pull request templates.
- CI: Markdown lint and prompt sync check.
