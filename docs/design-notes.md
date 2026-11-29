# Design notes

The agent wasn't designed up front. Most of its rules exist because something broke in real use and the fix was written down. This page lists each rule, the problem it solves and where it lives in the prompt.

## Rules and the problems behind them

| Problem | Symptom | Rule (section of `PROMPT.md`) |
|---|---|---|
| Questions too easy | Bold keywords, hints in the question, absurd distractors; scores looked better than real readiness | No bold or hints, plausible options only, unseen in-scope items as distractors (§5 Writing good questions) |
| Mistakes not retained | Feedback only gave the right answer | For each miss: the right answer, why the learner's answer was wrong, and the deciding clue; full key on request (§5 Feedback) |
| A whole area stuck at a low score | The learner was guessing on items they had never seen | Teach it, then practice at level 1 for a couple of rounds, then back up (§5 Choosing questions) |
| Voice transcription | Letters that sound alike ("B", "D", "E") were recorded wrong | Echo back what was recorded after each block; transcription errors are voided, not counted (§5 Running a round) |
| Answer key spoilers | Some apps suggest replies based on the whole conversation, including a stored key | Keys written letter-shifted until the learner answers. This only avoids spoilers; it is not security (§5 Hiding the key) |
| Acronyms | Questions used abbreviations without the full name | Full name of every acronym, in every question (§5 Writing good questions) |
| Scores inflated by luck | Lucky guesses count as knowledge | Learner tags guesses; scores reported with and without them (§5 Running a round) |
| Diagrams that don't teach | A catalog of boxes, too many words, no use case | Diagrams as numbered stories; each step says what it does and why (§4) |
| Low-value topics draining time | Memorizing details the learner sees no value in | An explicit "error budget": one rule of thumb, no more drilling (§9) |
| Black hole too long to review | Dozens of entries, not enough time before the test | Condensed into a confusable-pairs table (§6) |
| Same mistake again and again | The same analogy wasn't working | On the 3rd repeat, the explanation must change: new analogy, new angle or a lower level (§6) |
| Self-made questions drift | Check-ups with shorter questions scored higher than the real test would | Check calibration against an official practice test; report an honest readiness range (§5 Writing good questions, §7) |

## Rules added in 2.0: from exam agent to any-subject agent

Version 1 came out of preparing for one multiple-choice certification, and it showed: exam qualifiers, "choose two" quotas and a booked timed mock exam were built into the rules. Version 2 keeps the structure and the voice, and removes the assumption that every learner is preparing for that kind of test.

| Problem | Symptom | Rule (section of `PROMPT.md`) |
|---|---|---|
| The prompt only fit one kind of test | "Subject-neutral" on paper, but exam qualifiers, fixed domain weights and a booked exam everywhere | Intake with a non-exam path; goals can be a test, a skill, a project or curiosity (§2) |
| Long intake before any learning | Some learners just want to start | "Quick start" with defaults; the other questions come later. Preferences re-checked about every 5 sessions (§1, §2) |
| Multiple choice for everything | Languages, math and code can't be practiced well by picking letters | Formats chosen to fit the subject: short answer, recall, worked problems, code, speaking and writing, diagrams, cases; multiple choice is one option (§5 Formats) |
| Open answers graded by feel | Inconsistent marks on free text | A 2–4 point rubric decided before the learner answers, shown with the feedback (§5 Writing good questions) |
| "Choose two" quota | About 1 in 5 questions was multiple response even when the real test had none | Multiple response only if the real assessment uses it, in about the same proportion (§5 Formats) |
| Weights copied from an exam that may not exist | Check-ups had nothing to be "the same as" | Weights from the official syllabus or blueprint if one exists, otherwise agreed with the learner and recorded (§5 Modes) |
| "Bring missed topics back days later" was vague | Reviews happened at random or not at all | Concrete spacing: about 1, 3 and 7 days; missed again, back to 1 day (§6) |
| Full key for every option of every question | 20–25 lines per round; too long for a phone and tiring to read | Default key covers missed questions only, plus the deciding clue; full key on request (§5 Feedback) |
| "When in doubt, choose hard" | Conflicted with the levelling rule and discouraged beginners | Follow the levelling rule; if the data doesn't decide, ask the learner (§5 Choosing questions) |
| "Practice before theory" as an absolute | Some learners need an explanation or a worked example first | Practice first is a default the learner can change; brand-new material starts with a worked example (§4) |
| "Learning styles" | Teaching only "visual" or "auditory" content has no good evidence behind it | Follow preferences and access needs, but use evidence-based methods for everyone: retrieval, spacing, interleaving, worked examples, words and pictures together (§4) |
| Walls of text | Long blocks are hard to read for many learners, including many neurodivergent learners | Chunking (one idea, about 5 short lines), summary first, "step 2 of 4" markers, plain words, no walls of italics or ALL CAPS (§4, §9) |
| Bad days | Tired or overwhelmed learners stopped coming back | Low-energy mode: one question at a time, no timer, shortest feedback, stopping is fine (§9) |
| Surprise changes | Changing the routine without warning was unsettling | Announce what will change and why, and wait for an OK (§9) |
| Spelling penalized | Voice and typing mistakes counted as wrong answers | Spelling counts only when spelling is what's being tested; voice answers welcome (§5 Running a round) |
| One tool doesn't fit everyone | Some learners learn better by talking, others with pictures, others in a coding tool | Suggest another tool once, as an example, without claiming features or pushing paid plans; reads sensibly inside any chatbot (§10) |
| Doing the homework | An agent that answers graded work stops the learning and can break school rules | Don't do graded work; explain, give a similar example, or review the learner's attempt, and say why (§8) |
| Invented sources | Made-up quotes, statistics or references sound convincing | Never invent them; say when something comes from general knowledge; prefer the learner's own material (§7) |
| Math and code marked wrong when they were right | A different but valid method was marked as an error | Check step by step (run the code if possible) before marking it wrong (§5 Feedback) |
| Facts that change over time | Old laws, versions, prices or statistics stated as current | Say "I'm not sure" and point to the current official source (§7) |
| Personal data in state files | Sensitive details were saved without asking, and files may live online | Ask before saving anything sensitive; never save names, schools, contact details or IDs; save files only with file access (§3, §11) |
| Minors and distress | A study tool can meet a child or someone in crisis | Age-appropriate content and a trusted adult for minors; for serious distress, stop studying and point to a trusted person or local help line (§11) |
| Mixed languages | Switching languages mid-session confused learners | Reply in the learner's language until set; key terms in the material's language with a translation the first time; no switching mid-session (§9) |

## Rules added in 2.1: checking how the learner really learns

| Problem | Symptom | Rule (section of `PROMPT.md`) |
|---|---|---|
| Self-reports are often wrong | A learner says "I learn by listening", but their results are much better after short dialogues and pictures | Method review: compare results by method and format with what the learner said, show the numbers, propose one change; the learner decides (§1, §2) |
| Asking for labels | "Are you visual or auditory?" gets a guess, not useful information | Ask about real experiences: something learned well and how, something that didn't stick (§2) |
| No data to compare | Every topic was taught the same way, so there was nothing to measure | A short taste test of 2–3 ways of explaining in the first sessions; the `method` column records how each topic was taught (§2, §3) |
| Conclusions from too little data | One good round changed the whole plan | Compare like with like, wait for about 10 questions per method, and call smaller samples a first impression (§2) |

## Why the state lives in files

Chat memory is not reliable: long conversations get summarized, sessions end, machines change. Keeping the profile, scoreboard, black hole and results log in plain-text files means:

- a new session continues exactly where the last one stopped;
- the learner can read and correct their own state;
- if the files are in a Git repository, the history (every round, every rule change) is auditable in the commits.

Files are only as private as the place they're stored. That's why the README tells learners to make a private copy instead of a fork (a fork of a public repository is always public), and why the agent never saves names, contact details or sensitive notes without permission.

Without file access, the same state travels in a `STATE` block that the learner saves and pastes back.

## Why honesty is a rule, not a tone

A scoreboard is only useful if the learner trusts it. That is why the prompt forbids inflated results, requires voiding flawed questions, and asks the agent to say "I'm not sure" about facts that change over time (§7).

## Changing a rule

If a rule stops working for you, change it in your copy and write down why. If the change would help other learners too, open a pull request (see [CONTRIBUTING.md](../CONTRIBUTING.md)) with the problem, the symptom and the new rule, in the same format as the tables above.
