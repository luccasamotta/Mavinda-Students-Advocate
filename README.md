# "Mavinda, Students' Advocate" - Study Agent

<p align="center">
  <img src="assets/mavinda-students-advocate.png" alt="Mavinda, Students' Advocate, a Magic: The Gathering card from Strixhaven: School of Mages, art by Wesley Burt" width="280">
</p>

_People should not be taught what to think, but how to think._

Use this as an assistant to help you learn anything you want.

## How to use it

### Option 1: any chatbot (easiest)

Works with any chatbot that accepts instructions.

1. Open [`PROMPT.md`](PROMPT.md) and copy everything **below the line** (`---`).
2. Paste it where your chatbot keeps standing instructions (project instructions, custom instructions, a custom bot), or send it as your first message.
3. Say hi. It asks what you want to learn. Say "quick start" if you want to begin right away and answer the rest later.
4. At the end of each session it gives you a `STATE` block. Save it (a note is fine) and paste it back next time.

### Option 2: an AI tool that works with files (saves your progress for you)

1. Make your own **private** copy of this repository:
   - If you see a green **Use this template** button at the top of this page: click it, choose **Create a new repository**, and set it to **Private**.
   - If you don't see it: create a new private repository on GitHub and copy these files into it (**Code** → **Download ZIP**, unzip, upload).
   - Don't fork. A fork of a public repository is always public, and so would your scores be.
2. Download your private copy to your computer (for example with `git clone` or GitHub Desktop).
3. Open that folder in any AI tool that can read and edit files on your computer.
4. Say hi. Many tools read `AGENTS.md` on their own. If yours doesn't, tell it: "read AGENTS.md and follow it". It asks a few questions about you and your goal, and saves your progress after every round.

## What it does

- Starts with a few questions about your goal and how you like to learn. Or say "quick start" and answer them later.
- Spends the first sessions finding out how you really learn: it asks about things you learned well, and tries a few ways of explaining to see what works.
- Every few sessions, it checks your results against what you said about yourself. If you said you learn by listening but short dialogues with pictures work better for you, it shows you the numbers and suggests a change. You decide.
- Picks practice that fits the subject: short answers, problems to solve, code to write, speaking and writing for languages, diagrams to label, real-life cases. Multiple choice only when it makes sense.
- Uses methods that work for everyone: recalling instead of rereading, coming back over several days, mixing topics, solved examples, words together with pictures.
- Brings your mistakes back after about 1, 3 and 7 days, with new wording, until they stick.
- Shows only the questions you missed, with the clue that decides each one. Ask for the full answer key any time.
- Doesn't inflate your score. Guesses are counted separately, and bad questions get thrown out.
- Won't do your graded homework or exams for you. It explains, gives you a similar example, or reviews your own attempt.
- If another AI tool would suit you better for something (talking it through by voice, seeing pictures, practicing code), it tells you once and keeps helping.

## Neurodiverse and comprehensive

It asks how you learn and focus. It never asks for a diagnosis, and it asks before saving anything personal.

- One idea at a time, a one-line summary first, and "step 2 of 4" markers.
- Plain words, short sentences, lists. No walls of italics or ALL CAPS.
- A low-energy mode: one question at a time, no timer, shorter feedback.
- Optional timed sessions with break reminders.
- Voice answers welcome. Spelling doesn't count unless spelling is what you're learning.
- It tells you before it changes the routine.

## Example first session

```text
You:     hi
Mavinda: Hi! What do you want to learn? We can do a quick start
         (I ask the rest later) or a full setup.
You:     quick start. photosynthesis, biology test on friday
Mavinda: Got it: photosynthesis, test on Friday.
         Do you have class notes? I'll use them first.
You:     no notes
Mavinda: OK. I'll use general knowledge and tell you when I do.
         Step 1 of 3. In one line: plants turn light, water and air into sugar.
         Your turn: what do you think the plant takes from the air?
```

## Files

| File | What it's for |
|---|---|
| `AGENTS.md` | The agent's rules. Many AI tools read it on their own. |
| `PROMPT.md` | The same rules, to paste into any other chatbot. |
| `notes/progress.md` | Your profile, scores, mistakes, review dates and where you stopped. |
| `drills/results.csv` | Every question you answered. |
| `docs/design-notes.md` | Why each rule is there. |

## Good to know

- The AI gets things wrong sometimes, mostly things that change over time (laws, software versions, prices, statistics). If you think an answer is wrong, say so. It can void the question.
- If you're preparing for a test that has an official practice test, take it to see how ready you really are.
- Your progress files are only as private as the place you keep them.
- For health, legal or money topics it teaches the ideas, not advice for your own situation.

## Did it help?

That's all I want to know. Send me a message on [LinkedIn](https://www.linkedin.com/in/luccasamotta) or open a [feedback issue](../../issues/new?template=feedback.yml). If it didn't help, tell me too.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

You can use it, share it and change it, as long as:

- it's not for commercial use (no selling it, no putting it inside a paid product, course or service);
- you credit this repo;
- you share your version under the same license.

Full text: [CC BY-NC-SA 4.0](LICENSE).

The card image and the name Mavinda belong to Wizards of the Coast and are not covered by this license.

## Thanks

- Wizards of the Coast, for Magic and for Mavinda.
- Wesley Burt, who painted the card.
- [Scryfall](https://scryfall.com/card/stx/21/mavinda-students-advocate), for the card image.

<sub>Mavinda, Students' Advocate is unofficial Fan Content permitted under the Fan Content Policy. Not approved/endorsed by Wizards. Portions of the materials used are property of Wizards of the Coast. ©Wizards of the Coast LLC.</sub>
