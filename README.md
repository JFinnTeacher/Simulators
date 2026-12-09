# Simulators

A growing collection of interactive, single-page web simulators for teaching and learning. They started with **Leaving Certificate Computer Science** and **Leaving Certificate Engineering**, and more subjects and topics will follow.

Each simulator is a single, self-contained HTML file. You don't need to install anything, there's no build step, and you don't need an account. Open the file in a web browser and it works.

---

## Why single-page simulators?

- **Works anywhere.** It runs in any modern browser on a school PC, laptop, tablet or interactive whiteboard.
- **Works offline.** Once downloaded, a simulator needs no internet connection.
- **Easy to share.** You can email the file, put it on a USB key, upload it to a VLE such as Teams, Google Classroom or Moodle, or link to it on the web.
- **Easy to read and change.** All the HTML, CSS and JavaScript is in one file, so students can open it, see how it works and change it.

---

## Subjects

### Leaving Certificate Computer Science

Simulators that link to the LC CS specification, across its three strands: *Practices and Principles*, *Core Concepts* and *Computer Science in Practice*.

| Simulator | Topic / Learning Outcome | Description |
|-----------|--------------------------|-------------|
| [Von Neumann Architecture](computer-science/von-neumann-architecture.html) | Computer systems: CPU architecture and the fetch-decode-execute cycle | Shows step by step how the control unit, ALU, registers, bus and memory work together to run a small program, with instructions and data stored in the same memory. Includes input and output devices, editable memory and a choice of sample programs, with a blank memory for writing your own. If a memory entry isn't valid, the simulator explains why. It warns when a program has no `HLT`, and it pauses a program that may be stuck in an endless loop. When the program stops, it shows the result. Includes revision notes and exam-style questions. |
| [Turing Machine](computer-science/turing-machine.html) | Computational thinking: Turing machines, states, transitions and computability | Students set up the input tape, the head position and a state transition table, then watch the machine run. Each transition is broken into Read, Write, Move and Update, with an explanation for each part. A state transition diagram is drawn from the table and highlights the current state and the rule in use. Students can also build the machine on the diagram: add, move and rename states, set the start and halting states, and draw arrows (including loops) with their rules. The diagram and the table update each other. A tape summary shows each step, like a trace table. Includes two worked examples (unary increment, and a binary machine laid out like an exam diagram), a blank machine for building your own, revision notes and exam-style questions. |

### Leaving Certificate Engineering

Simulators for the LC Engineering specification, covering topics such as materials, processes, mechanisms, electronics and control.

| Simulator | Topic | Description |
|-----------|-------|-------------|
| *Coming soon* | | |

### Other subjects

More subjects will be added here as new ideas come up.

---

## Repository structure

```
Simulators/
├── README.md
├── DESIGN.md          design guide for every simulator
├── CLAUDE.md          points Claude Code to the design guide
├── computer-science/
│   └── <simulator-name>.html
├── engineering/
│   └── <simulator-name>.html
└── <other-subject>/
    └── <simulator-name>.html
```

Each subject has its own folder, and each simulator is one HTML file named in lowercase with hyphens (for example, `binary-converter.html`).

---

## Using a simulator

**Locally**

1. Download or clone this repository.
2. Open the subject folder.
3. Double-click the `.html` file to open it in your browser.

**Online**

The simulators are being added to [Practical Teacher](https://www.practical-teacher.com), where you can use them in your browser without downloading anything.

**Controls**

Every simulator has the same controls:

| Control | What it does |
|---------|--------------|
| **Step** | Shows one part of the process, such as Fetch or Decode, or Read or Write |
| **Step instruction** / **Step transition** | Carries out one whole unit, such as an instruction or a transition |
| **Run** / **Pause** | Runs the simulator at the chosen speed, and pauses it |
| **Reset** | Goes back to the start of the run and keeps any changes you made, so you can try it again |
| **Reload example** | Puts the example back to how it was when it was loaded. Your changes are lost, so it asks you first. |
| **Speed** | Sets how fast **Run** goes |

You can change the set-up (memory, tape, rules) before the simulator starts. Once it starts, editing is locked until you press **Reset**. Each step is highlighted on the diagram, explained in plain English and added to the step log.

---

## Design principles

New simulators should follow these guidelines. The full design guide, covering layout, controls, step-by-step behaviour, revision and exam questions, colours, accessibility and code structure, is in [DESIGN.md](DESIGN.md).

- **One file.** Put all HTML, CSS and JavaScript in a single `.html` file. Avoid external dependencies where possible. If a library is essential, load it from a reliable CDN.
- **Classroom-ready.** Use clear visuals, large readable text and controls that work with a mouse, touch or an interactive whiteboard.
- **Linked to the curriculum.** Say which specification topic or learning outcome the simulator supports.
- **Hands-on.** Students should change inputs and see the results immediately.
- **Accessible.** Use good colour contrast, support the keyboard where practical, and don't rely on colour alone to convey meaning.

---

## Contributing and suggestions

Ideas for new simulators, bug reports and improvements are welcome. Please open an issue describing:

- the subject and topic
- what the simulator should show or let students do
- the relevant specification learning outcome, if known

---

## Licence

This project is licensed under the [MIT Licence](LICENSE). You are free to use, copy, modify and share these simulators, including in your own teaching materials, as long as the copyright notice is kept.
