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
| [Von Neumann Architecture](computer-science/von-neumann-architecture.html) | Computer systems: CPU architecture and the fetch-decode-execute cycle | Shows how the control unit, ALU, registers, bus and memory work together to fetch, decode and execute a program stored in memory. |
| [Turing Machine](computer-science/turing-machine.html) | Computational thinking: Turing machines, states, transitions and computability | Shows how a Turing machine's tape, read/write head and controller carry out each transition, using a state transition table and diagram. |

### Junior Cycle Engineering

Simulators for the JC Engineering specification.

| Simulator | Topic / Learning Outcome | Description |
|-----------|--------------------------|-------------|
| [Resistor Colour Code](engineering/resistor-colour-code.html) | Electronics: resistors, the resistor colour code, tolerance and preferred values | Shows how the colour bands on 4-band and 5-band resistors give a resistor's value and tolerance, working in both directions: from colours to value and from value to colours. |

### Leaving Certificate Engineering

Simulators for the LC Engineering specification, covering topics such as materials, processes, mechanisms, electronics and control.

| Simulator | Topic / Learning Outcome | Description |
|-----------|--------------------------|-------------|
| *Coming soon* | | |

### Other subjects

More subjects will be added here as new ideas come up.

---

## Repository structure

```
Simulators/
├── README.md
├── index.html         start page listing every simulator
├── build-package.ps1  builds the downloadable zip in dist/
├── ROADMAP.md         planned simulators and tools covered elsewhere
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

**Download package**

Download the `Simulators-<date>.zip` package, extract it and open `index.html`. It lists every simulator and works offline. To build the package yourself, run `.\build-package.ps1` in PowerShell. It writes the zip to `dist/`.

**Locally**

1. Download or clone this repository, then open `index.html`, or:
2. Open the subject folder.
3. Double-click the `.html` file to open it in your browser.

**Online**

The simulators are being added to [Practical Teacher](https://www.practical-teacher.com), where you can use them in your browser without downloading anything.

---

## Design principles

New simulators should follow these guidelines. The full design guide, covering layout, controls, step-by-step behaviour, revision and exam questions, colours, accessibility and code structure, is in [DESIGN.md](DESIGN.md).

- **One file.** Put all HTML, CSS and JavaScript in a single `.html` file. Don't use libraries, CDNs or any other external files, so the simulator works offline.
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
