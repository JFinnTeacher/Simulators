# Simulator Design Guide

This is the reference for building every new simulator in this repository. It is drawn from the existing simulators, [Von Neumann Architecture](computer-science/von-neumann-architecture.html), [Turing Machine](computer-science/turing-machine.html) and [Resistor Colour Code](engineering/resistor-colour-code.html). When this guide doesn't cover something, copy what those files do.

---

## 1. What a simulator is

A simulator is one self-contained HTML page. Students change inputs and watch a model of a curriculum topic work **one small step at a time**, with a plain-English explanation of every step. The same page also holds the revision notes and exam-style questions for the topic, so a teacher can use it for a whole lesson.

Every simulator has four jobs:

1. **Show the model** the way the textbook and exam papers draw it.
2. **Let students change it**: edit inputs, load examples, build their own.
3. **Explain each step** in words, as it happens.
4. **Check understanding** with revision notes, exam-style questions and "things to try".

---

## 2. Files and repository

| Rule | Detail |
|------|--------|
| One file | All HTML, CSS and JavaScript in one `.html` file. No build step, no libraries, no CDN, no images or fonts to load. Diagrams are inline SVG or HTML/CSS. It must work offline from a USB key. |
| Location | `<subject>/<simulator-name>.html`, for example `computer-science/turing-machine.html` or `engineering/gear-train.html`. Junior Cycle and Leaving Certificate simulators for the same subject share its folder. |
| File name | Lowercase words joined with hyphens. |
| Document head | `<!DOCTYPE html>`, `<html lang="en">`, `<meta charset="UTF-8">`, the viewport meta tag, and `<title>` set to `<Topic> Simulator`. |
| README | Add a row to the subject's table in [README.md](README.md): name (linked), topic or learning outcome, and a one-sentence general description of what the simulator shows. Instructions for students (controls, how to edit, examples, what to try) belong in the simulator itself, not the README. |
| Footer and version | Every simulator ends with a `footer.version` after the revision section: `© <year> Jim Finn · MIT Licence · Version <n> · Last updated <date>`. New simulators start at **Version 1.0**. Each time you change a simulator, raise its version and set the date: the minor number (1.0 → 1.1) for fixes, wording and small additions, the major number (1.x → 2.0) for a redesign or a big new feature. Say the new version in the commit message, so the git log is the record of updates. |
| Version record | Straight after `<!DOCTYPE html>`, every simulator has a `SIMULATOR VERSION RECORD` comment: name, course, version, last-updated date, source path, Practical Teacher site page, instructions for updating the site, and a version history (newest first). On every update, add a history line at the top and change the version and date to match the footer. A change to the comment alone needs no new version. Copy the block from an existing simulator. |
| Index page | Add a card for the simulator to [index.html](index.html), under its course and subject: the name, a short topic tag, the README description and an **Open simulator** link. Add a new `section` if the course and subject has none yet. The index is the start page of the download package. Good tools on other websites go in its **Useful tools on other websites** section and in the **Covered elsewhere** table of [ROADMAP.md](ROADMAP.md), instead of being rebuilt here. |
| Download package | `.\build-package.ps1` builds `dist/Simulators-<date>.zip`: index.html, LICENSE, a README.txt and every simulator, inside a `Simulators` folder. It stops if a simulator has no card on the index, a link is broken, or a simulator loads anything from the internet. `dist/` is not committed. |
| Publishing | Commit and push to `main`. The simulator is added to the Practical Teacher site separately, through the Teacher-Toolkit repository. |

---

## 3. Page layout

Every simulator uses the same three-part layout:

```
┌───────────────────────────────────────────────────────────────┐
│ HEADER  <Topic> Simulator                                     │
│         <Course Subject>: one line saying what students do    │
├─────────────────────────────────────────────┬─────────────────┤
│ MAIN (flexible width)                       │ SIDE PANEL 370px│
│                                             │                 │
│  The model: the diagram and its parts,      │  Controls       │
│  drawn like the textbook figure.            │  What is        │
│  Editable where students set things up.     │   happening?    │
│  A hint line under each card.               │  Step log       │
│                                             │  Reference ▸    │
│  (Optional) extra views: a table, a trace   │  Things to try ▸│
│  or summary, a second representation.       │                 │
├──────────────────────────────┬──────────────┴─────────────────┤
│ REVISION NOTES               │ EXAM-STYLE QUESTIONS           │
└──────────────────────────────┴────────────────────────────────┘
```

- **Grid:** `.layout` is `grid-template-columns: minmax(0, 1fr) 370px; gap: 20px; padding: 20px 24px`. Below about 1200px it becomes one column (the side panel drops under the main area).
- **Revision section:** `.revision` is a two-column grid below the layout, one column below 1000px.
- **Cards:** every block sits in a `.card` (white, radius 10px, padding 14px 16px, soft shadow) with an `h2` title. Use `.card-head` when a title needs buttons beside it.
- **Wide diagrams** scroll sideways inside their card (`overflow-x: auto`) instead of shrinking until they can't be read.

---

## 4. The side panel

The side panel always has these cards, in this order.

### 4.1 Controls

- A `<select>` of **examples** (programs, machines, scenarios), each with a `name` and a `desc`. The description shows under the select in `.prog-desc`.
- The last example is always a **blank "build your own"** option, for example *Blank memory (write your own)* or *Blank machine (build your own)*.
- Four buttons in a 2×2 grid:

  | Button | Does |
  |--------|------|
  | **Step** (`.primary`) | One smallest part of the process, such as one phase |
  | **Step &lt;unit&gt;** | One whole unit, such as *Step instruction* or *Step transition* |
  | **Run** / **Pause** | Runs at the chosen speed. The same button changes its label to Pause. |
  | **Reset** | Goes back to the initial state of the run: registers, tape, head, outputs, log and step count return to how they were before the first step. The student's edits to the set-up (memory, tape, rules) are kept, so they can change something and run it again. |

- Under the 2×2 grid, a full-width **Reload example** button (`class="wide"`) puts the set-up back to the example exactly as it was loaded and discards the student's edits. If the student has edited anything, ask first with `confirm()`. Choosing an example from the list also loads it fresh.
- Keep the set-up separate from the running state so Reset can restore it: for example `setupMem` and `mem` in Von Neumann, or `cfg` and `sim` in Turing.

- A **Speed** range slider, `min="1" max="5" value="3"`, read from a `SPEEDS` array of millisecond delays (slowest first).
- If the two step buttons need explaining, add a `.hint` line under them.

### 4.2 What is happening?

- A **phase indicator** showing the named stages of one unit, with the current stage lit up. Examples: the Fetch → Decode → Execute cycle diagram, the Read → Write → Move → Update boxes. Draw it the way the exam paper does.
- An **explanation box** (`.explain`, `aria-live="polite"`) that says in full sentences what just happened and why. Classes: `.error` (red) for problems, `.done` / `.wait` (green) for finished or waiting.
- Optionally a **status row** (`.status` with `.stat` tiles) for the key values, such as state, head position or step count.

### 4.3 Step log

An `<ol class="log">` that grows as the simulator runs and scrolls to the bottom. Each unit starts with a bold heading line (`li.cyc`, such as "Instruction 3" or "Transition 2"). Each step under it shows the phase name in a fixed-width `.ph` span, then a short description. Cap very long logs (the Turing simulator keeps the last 600 lines).

### 4.4 Reference (optional)

A collapsed `<details>` card for reference material students need while working, such as the instruction set table.

### 4.5 Things to try

A collapsed `<details>` card with a numbered list of 5 to 7 tasks that build up from easy to hard:

1. Load an example and **predict** the result before running it.
2. Make a small **change** and predict its effect.
3. Count or **observe** something specific.
4. **Break** it on purpose and explain why it fails.
5. Use the blank option to **build** something new.

---

## 5. The main area: the model

- **Match the textbook and exam paper.** Use the same names, labels, layout and notation that students will see in their notes and in exam questions (for example "Arithmetic/logic unit", arrows labelled `(read, write, move)`, double circle for a halting state). An example taken from a textbook figure should be laid out like that figure.
- **Highlight what is in use now.** Outline the active parts in the `--active` orange and briefly flash a value that has just changed (yellow fade). Only highlight the parts that take part in the current step.
- **Show movement.** When data moves between parts, animate it (a token moving along the bus, the head sliding along the tape) so students see where it goes.
- **Make set-up editable before running.** Students click cells, type values, add rows or draw on the diagram. Each change resets the run straight away so the display always matches the set-up.
- **Lock editing once it starts.** When the first step runs, disable the editing controls and say so ("The machine has started. Press **Reset** to change the rules."). Reset unlocks them.
- **Keep different views in step.** When the same thing is shown two ways (diagram and table), editing either one updates the other.
- **Add a trace view where it helps.** A summary of the state after each step, like a trace table, lets students compare steps.
- **Add a `.hint` line under each card** that says how to interact with it ("Click a memory cell to change it…").

### 5.1 Converters and look-up topics

Some topics are a conversion rather than a running process, such as reading the resistor colour code. The same structure still applies, with these patterns (see [Resistor Colour Code](engineering/resistor-colour-code.html)):

- **Both directions.** A two-button `.tool` toggle in Controls switches direction (*Colours → value* / *Value → colours*). Switching carries the current set-up across when it is valid, and says so in the explanation box.
- **One phase per part.** Each part of the answer (each band) is one **Step**. **Step &lt;unit&gt;** becomes **Step all bands**. No endless-run guard is needed.
- **Hide the answer.** A *Hide the answer until I step through it* check box hides the result (and in the reverse direction, each part until its step) so students can predict first.
- **Pick, then choose.** Click a part of the model to select it (dashed outline and ▼), then choose its value from a palette of buttons under the model, or from the reference table. Only the values valid for that part are offered. The table shades the column the selected part uses. Choosing an invalid value from the table explains why it can't be used. Selection moves on to the next part after each choice.
- **Reference table in the main area.** When the table is the thing students learn to use (such as the colour code table), put it in the main area, not in a collapsed side card, and outline the cell used in each step.
- **Taught two ways.** When teachers explain the same idea in two ways, add a `.tool` toggle in Controls so students see the way they were taught, such as showing the multiplier band as *Multiplier* (red = ×100) or *Number of zeros* (red = 2 zeros). It changes the labels, table, palette, explanations and working, but not the set-up, so it does not reset the run. Revision notes and exam answers mention both ways.
- **Working out.** A *Working out* card is the trace view: one line per step, built up as the student steps, with the current line outlined.

---

## 6. Step-by-step behaviour

This is the core of every simulator.

- **Break each unit of work into named phases** that match the curriculum's description (fetch/decode/execute; read/write/move/update). **Step** runs one phase.
- **Every phase updates three things together:** the highlight on the model, the explanation box and the step log.
- **Explanations** use real values: "The ALU works out **7 + 5 = 12**." Put key values and button names in `<b>`.
- **Mistakes are teaching moments, not crashes.** When the student's set-up leads to a problem, stop and explain the problem in terms of the topic. For example: "the CPU tried to run **7** as an instruction, but it is data. Instructions and data share the same memory…", or "there is no rule for state S1 reading 0… S1 is not a halting state, so the machine did not finish properly."
- **Validate the set-up as it is typed.** Show errors (red, block running) and warnings (amber, allowed) in a `.msgs` list under the editor, and mark the bad rows. Messages say how to fix the problem.
- **Guard against endless runs.** Pause **Run** after a step limit (for example 500) with a message that the program may never end, and let the student continue.
- **Waiting for input.** If the model needs input mid-run, pause, explain what to do, focus the input field, and carry on in the same mode (Step, Step unit or Run) once input arrives.
- **Finishing.** Say clearly that it has finished, show the result (output, final tape) and tell the student what to do next: press **Reset** to run it again, or **Reload example** to go back to the original. If it stopped because of a problem, say to press **Reset**, fix the set-up and run it again.

---

## 7. Revision and exam practice

### 7.1 Revision notes card

- `h2` "Revision notes", then short `h3` sections with short paragraphs and bullet lists.
- Cover the definitions, the parts and what each one does, how the process works step by step, and why it matters (including well-known limits such as the Von Neumann bottleneck or the halting problem).
- Bold the key terms students must use in answers.
- Tie the notes to the simulator where possible ("Registers in this simulator").

### 7.2 Exam-style questions card

- `h2` "Exam-style questions", then 8 to 10 questions, each a `.q` block.
- Each question: a bold number, the question in exam wording, and marks in `<span class="marks">[2 marks]</span>`.
- Answers go in `<details><summary>Show answer</summary><div>…</div></details>`. Give alternative answers with *Or:*.
- Include a mix of:
  - recall (name, state, describe)
  - explanation (explain, compare)
  - **questions that use the simulator**, tagged with a `.sim-tag`: *Use the simulator*, *Check in the simulator* or *Build it in the simulator*
  - where it suits the topic, a **recreated exam diagram** with dropdowns, or a short-answer box, with a **Check** button
- **Auto-checked questions** give feedback in a `.feedback` span (`.right` green / `.wrong` red, `aria-live="polite"`). Feedback is specific: say how many parts are right, or what is nearly right ("Right number of 1s! Include the blanks…"), and point back to the simulator.
- Put the checking code in its own small `<script>`, apart from the simulator script.

---

## 8. Visual design

### 8.1 Colour tokens

Define these as CSS custom properties in `:root` and use the same values in every simulator so the collection looks like one set.

| Token | Value | Used for |
|-------|-------|----------|
| `--page-bg` | `#f3f5f8` | Page background |
| `--panel-bg` | `#ffffff` | Cards |
| `--ink` | `#1d2733` | Main text, lines and arrows |
| `--muted` | `#5b6875` | Secondary text, labels, hints, marks |
| `--system-border` | `#2a5d84` | Header bar, primary buttons, `h3` in revision, log headings |
| `--system-bg` | `#cfe6f5` | Light blue areas, `.sim-tag` background |
| `--active` | `#e8590c` | What is happening now: outlines, glows, active arrows. Not for text. |
| `--active-text` | `#b93e0b` | Text in the active colour: the lit phase, the active rule label |
| `--state-on` | `#1f3b6e` | A current state shown filled in (diagram node, read/write head) |
| `--device-border` | `#3f6b2a` | Green: answer boxes, output, success |
| `--unit-bg` / `--unit-border` | `#fbf1cf` / `#3a52a3` | Parts inside a system diagram (CPU units) |
| `--device-bg` | `#cfe8b5` | Peripheral parts (input/output devices) |

Fixed colours used alongside the tokens:

- Active fill `#ffe8d6`, active phase fill `#fff4e6`, change flash `#ffd43b` fading to white.
- Right `#2b7a3b` (also the PC tag), wrong/error `#c92a2a`, error background `#ffe3e3` with text `#a51d1d`, warning background `#fff4e6` with text `#8a4b08`.
- Answer box: `#f1f7ec` with a 4px `--device-border` left border.
- Faded text, such as blank tape symbols and locked inputs, uses `--muted`. Don't use a lighter grey: it fails the contrast rule.
- Button grey `#eef2f6` (hover `#dfe6ee`), border `#8a97a6`. Table header `#eef2f6`, table border `#c4ccd4`.

### 8.2 Type

- Body: `system-ui, -apple-system, "Segoe UI", Roboto, Arial, sans-serif`, `line-height: 1.4`.
- Values, code, symbols, addresses and registers: `Consolas, "Courier New", monospace`, usually bold.
- Sizes: header `h1` 1.5rem; card `h2` 1.05rem (1.2rem in revision); explanation 1rem; body text 0.9 to 0.95rem; hints 0.82rem. Values that matter on the model (register contents, tape symbols) are large (1.15 to 1.55rem) so they can be read from the back of a classroom.

### 8.3 Components

- **Header:** `--system-border` bar, white text, `h1` + one-line `p` at 85% opacity, starting with the course and subject, such as "LC Computer Science:", "LC Engineering:" or "JC Engineering:".
- **Buttons:** radius 6px, padding 7px 10px. `.primary` is filled `--system-border`. `.small` for toolbars. Disabled buttons drop to 45% opacity with a `not-allowed` cursor.
- **Toggle tools** (such as Move / Add state / Add arrow) use `.tool.on` (filled) and `aria-pressed`.
- **Pop-up editors** are positioned next to the pointer inside their card, with a title, a ✕ close button, the fields, a red `.pop-msg` for problems and a **Done** button. Esc closes them.

---

## 9. Accessibility and classroom use

- **Mouse, touch and whiteboard.** Use pointer events (`pointerdown/move/up/cancel`) for dragging, with `touch-action: none` on draggable items. Make click targets large.
- **Keyboard.** Every control is a real `<button>`, `<input>` or `<select>`. Enter submits, Esc cancels, arrow keys move through cells where it makes sense. Typing a value into a selected cell should work.
- **Screen readers.** `aria-live="polite"` on the explanation, output and feedback. `aria-label` on controls without visible text. Decorative SVG gets `aria-hidden="true"`. Visually hidden table headers use the `.sr` class.
- **Colour contrast.** Text must have a contrast ratio of at least 4.5:1 against its background (3:1 for large text, and for lines and outlines).
- **Never colour alone.** Add text or shape as well: a "PC" tag on the memory cell, a double circle for a halting state, bold text for the active rule, a ▲ under the head position.
- **Reduced motion.** Inside `@media (prefers-reduced-motion: reduce)`, turn off flashes and transitions, and make movement animations near-instant.
- **Animations must not stall.** Race each animation against a timeout so a paused background tab can't freeze the simulator.

---

## 10. Code structure

Use the same structure in each file so any simulator is easy to read and change.

```html
<script> /* exam-question checks: small, separate */ </script>
<script>
(() => {
  "use strict";

  // ---------------- Examples ----------------
  const EXAMPLES = { key: { name, desc, ...set-up data }, ..., blank: {...} };

  // ---------------- Constants ----------------
  const SPEEDS = [slowest, ..., fastest];   // ms, for the 1–5 slider

  // ---------------- Helpers ----------------
  const $ = id => document.getElementById(id);
  const esc = s => ...;                     // escape anything the student typed

  // ---------------- State ----------------
  let cfg;   // the set-up the student edits
  let sim;   // the running model, rebuilt from cfg on Reset

  // ---------------- Model: one function per phase ----------------
  // ---------------- Rendering: render() calls renderX() for each view ----------------
  // ---------------- Run control: step / stepUnit / run / stop / reset ----------------
  // ---------------- Wiring: event listeners ----------------

  loadExample("first-key");
})();
</script>
```

- **One source of truth.** The student's set-up lives in `cfg` and the running state in `sim` (or equivalent). The display is drawn from these, never the other way round.
- **Examples are data.** Adding an example means adding one object to `EXAMPLES` and nothing else. An example may carry extra layout data (such as fixed diagram positions) so it matches its textbook figure.
- **Steps as data** where it fits: each step can be an object with `phase`, `hl` (ids to highlight), `act()` (change the state), `move` (animation), `text` (explanation) and `short` (log line).
- **Escape student text** with `esc()` before putting it in `innerHTML`.
- **Event delegation** on containers, with `data-*` attributes (`data-i`, `data-f`, `data-act`) to find the item.
- Section comments as `// ---------------- Name ----------------`. Comment only what isn't obvious from the code.
- Plain modern JavaScript, with no frameworks.

---

## 11. Writing style

All the text students see (labels, hints, explanations, notes and questions) follows these rules:

- **Plain English for 16 to 18 year olds** (12 to 15 for Junior Cycle simulators). Short sentences. One idea per sentence. Speak to the student directly ("Press **Step**", "Predict what happens").
- **Irish/UK spelling:** colour, centre, licence (noun), recognise.
- **Use the specification's terms** exactly, and define each term the first time it is used.
- **Name buttons in bold** exactly as they appear: **Step**, **Reset**, **+ Add rule**.
- **Use colons rather than dashes** to introduce an explanation or a list.
- **Explain why, not only what:** "The program counter goes up to **3**, ready for next time."
- **Keep labels short.** Put longer guidance in hints and the explanation box.

---

## 12. Checklist for a new simulator

- [ ] File at `<subject>/<name>.html`, one file, works offline, no console errors.
- [ ] Header with title and "&lt;Course Subject&gt;: …" subtitle, such as "LC Computer Science: …".
- [ ] Main area shows the model as it appears in the textbook and exam papers, with editable set-up and a hint under each card.
- [ ] Side panel: Controls (examples with descriptions, blank option last, Step / Step &lt;unit&gt; / Run-Pause / Reset, Reload example, Speed 1–5), What is happening? (phase indicator + live explanation), Step log, optional reference, Things to try.
- [ ] Each phase highlights the parts in use, explains itself with real values and adds a log line.
- [ ] Editing locks once running. Reset unlocks it and returns to the start of the run with edits kept. Reload example discards edits after asking. Changes before running take effect straight away.
- [ ] Invalid set-ups give a clear message that says how to fix them. Runtime problems are explained in terms of the topic. Endless runs pause. Finishing messages show the result and say to press **Reset** or **Reload example**.
- [ ] Revision notes and 8 to 10 exam-style questions with marks, hidden answers, at least two questions that use the simulator, and at least one auto-checked question.
- [ ] Shared colour tokens, fonts and components.
- [ ] Keyboard, touch, `aria-live`, colour contrast, not colour alone, reduced motion.
- [ ] Tested at full width and below 1200px; tested by stepping all the way through every example.
- [ ] Footer with copyright, version and last-updated date, and a `SIMULATOR VERSION RECORD` comment at the top; on every update raise the version, set the date and add a history line.
- [ ] README row and index.html card added with a short general description, `.\build-package.ps1` runs cleanly, then committed and pushed to `main`.
