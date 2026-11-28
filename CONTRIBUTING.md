# Contributing

Thanks for wanting to improve the agent. Contributions to the prompt, the docs and the templates are welcome.

## Before you start

- Read the [Code of Conduct](CODE_OF_CONDUCT.md).
- For anything bigger than a typo, open an [issue](../../issues/new/choose) first so we can agree on the change.

## What makes a good change

- **It solves a real problem.** Describe the problem, the symptom you saw and the new rule, in the same format as [docs/design-notes.md](docs/design-notes.md).
- **It stays subject-neutral.** The prompt must work for any subject. Subject-specific examples belong in docs, clearly labeled as examples.
- **It keeps the prompt short and literal.** No sarcasm, no idioms, one idea per sentence when it matters.
- **It never weakens integrity rules**: no exam dumps, no inflated scores, no invented numbers or sources, no doing graded work for the learner.
- **It keeps the safety, privacy and accessibility rules**: permission before saving sensitive notes, no personal details in state files, plain language and the low-energy mode.

## Rules for the files

- `PROMPT.md` is the source of truth. If you change it, copy the part below the `---` line into `AGENTS.md` so they stay identical. Check with:

  ```bash
  ./scripts/check-prompt-sync.sh
  ```

- `notes/progress.md` and `drills/results.csv` must stay empty templates in this repository. **Never commit your personal study state in a pull request.**
- If you change the prompt, also update `docs/design-notes.md` and `CHANGELOG.md`.

## Pull requests

1. Fork the repository and create a branch from `main`.
2. Make your change and run the checks above.
3. Open a pull request and fill in the template.

CI runs a Markdown lint and the prompt sync check on every pull request.

## License of contributions

By contributing, you agree that your contribution is licensed under the same license as the project, [CC BY-NC-SA 4.0](LICENSE).
