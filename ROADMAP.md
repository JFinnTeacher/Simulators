# Roadmap

Simulators to build, and topics already covered well by other websites. The aim is to build simulators only where they add something:

- **No good tool exists.** There is no free interactive tool for the topic online.
- **Doesn't fit the course.** Tools exist, but they don't follow the Leaving Certificate course.
- **Too complex for LC.** Tools exist, but they go well beyond what LC students need. Build a simpler version that keeps only the LC content, uses the specification's terms and steps through one idea at a time. Keep the link to the full tool on the index page for students who want to go further.

Tick a box when the simulator is pushed. When you find a good tool on another website, add it to **Covered elsewhere** and to the **Useful tools on other websites** section of [index.html](index.html). If you decide a linked tool is too complex for LC, move it to **Simpler versions to build**.

Some linked tools also get an **information page**: the underlying theory at the level LC needs, in the specification's terms, with revision notes and exam-style questions, and a link out to the tool for students to try it. Information pages go on the Practical Teacher site as content pages (Teacher-Toolkit repository), not in this repository. Mark these in the **Information page** column of **Covered elsewhere**.

Last reviewed: 10 December 2026.

---

## Done

- [x] Von Neumann Architecture: LC Computer Science
- [x] Turing Machine: LC Computer Science
- [x] Resistor Colour Code: JC Engineering
- [x] Download pack with index page

## Planned

- [ ] Number schemes and conversion process: LC Computer Science
- [ ] Searching: LC Computer Science (simpler version of VisuAlgo, see below)
- [ ] Sorting: LC Computer Science (simpler version of VisuAlgo, see below)
- [ ] Thermal equilibrium diagrams: LC Engineering
- [ ] Gas welding flames: LC Engineering
- [ ] MIG and TIG comparison: LC Engineering

## Gaps worth building

No good free interactive tool was found for these at LC level.

- [ ] **Pneumatics circuit builder** (LC Engineering). The clearest gap. Festo FluidSIM is paid after a 30-day trial. Build circuits with valves, cylinders and flow controls, then step through the sequence.
- [ ] **Heat treatment** (LC Engineering). Annealing, normalising, hardening and tempering: how the cooling rate decides the structure. Only university-level TTT diagram tools exist. Follows on from Thermal equilibrium diagrams.
- [ ] **Corrosion and the galvanic series** (LC Engineering). Pick two metals and an electrolyte and see which one corrodes, then try protection methods: galvanising, sacrificial anodes, coatings.
- [ ] **Material testing** (LC Engineering). Tensile, hardness (Brinell, Vickers, Rockwell) and impact (Charpy, Izod) tests in one simulator, with LC wording and step-by-step calculations. Existing tools cover pieces only.
- [ ] **Gear trains and drives** (LC Engineering). Simple, compound and idler gears, stepping through speed ratio, direction and torque.
- [ ] **Casting and moulding processes, with defects** (LC Engineering). Sand casting, die casting and injection moulding. Videos exist, but nothing interactive. Sits next to the welding simulators.
- [ ] **Networks step-through** (LC Computer Science). Packet switching, routing, DNS lookup and the TCP/IP layers. The only full tool, Cisco Packet Tracer, is far too heavy for LC.

## Simpler versions to build

Tools from **Covered elsewhere** or **Partly covered** that go well beyond LC. For each one, note the full tool and the LC subset the simpler version keeps.

| Topic | Full tool | What the simpler version keeps |
|-------|-----------|-------------------------------|
| Electronic circuits: sensors and transistor switching | [Falstad circuit simulator](https://www.falstad.com/circuit/) | A potential divider with an LDR or thermistor driving a transistor switch, an LED, buzzer or relay as output, and live voltages at each point. Step through what happens as light or temperature changes, with the voltage divider calculation worked out. Optionally the 555 timer in astable and monostable modes. |
| Modelling and simulation (ALT 3) | [NetLogo Web](https://www.netlogoweb.org/) | A few ready-made models, such as disease spread or predator and prey, with sliders for the parameters, a live graph and step-by-step runs. Shows the modelling cycle: assumptions, run, compare with real data, refine. No programming language to learn. |
| Ciphers and encryption | [CrypTool Online](https://www.cryptool.org/en/cto/) | The Caesar cipher (shift each letter) and the Vigenère cipher (a keyword), encrypting and decrypting one letter per step. A frequency analysis chart to break a Caesar cipher, and a brute-force try of all 26 shifts. The idea of symmetric and public-key encryption (two keys, one public and one private), without the maths. |
| Searching and sorting | [VisuAlgo](https://visualgo.net/) | Built as the planned **Searching** and **Sorting** simulators. Only the LC algorithms: linear and binary search; bubble, insertion, selection, quicksort and merge sort. One comparison or swap per step, with the explanation and a step log. Counts of comparisons and swaps, plotted against list size, to show O(1), O(log n), O(n), O(n log n) and O(n²) growth. VisuAlgo shows the steps but doesn't plot growth. |

## Partly covered

Tools exist, but they are university level or miss what LC needs. Build only if the gap matters in class.

| Topic | Existing tool | What's missing for LC |
|-------|---------------|-----------------------|
| Tensile test | [DoITPoMS tensile test](https://www.doitpoms.ac.uk/tlplib/mechanical_properties/HTML5/tensile_metal.html) | LC terms, stress and strain calculations, exam-style questions. Could become part of Material testing. |
| Hardness and impact tests | [DoITPoMS Vickers](https://www.doitpoms.ac.uk/tlplib/mechanical_properties/HTML5/hardness.html), [IIT Virtual Labs](https://mec-met-iitk.vlabs.ac.in/exp/bulk-micro-hardness/simulation/index.html) | Little for Charpy and Izod. Nothing covering all the LC tests together. |
| Compression and error detection | Huffman coding tools, CS Unplugged parity | One guided tool covering run-length encoding, Huffman, parity and checksums. |
| Levers, linkages and pulleys | PhET Balancing Act, technologystudent.com animations | Mechanical advantage and velocity ratio calculations. |
| Images | Pixel and bitmap tools on 101computing | Resolution and colour depth with the file-size calculation worked out. |

## Covered elsewhere: link, don't build

These are linked from the **Useful tools on other websites** section of [index.html](index.html). Check each one still works before recommending it to students.

| Topic | Tool | Information page |
|-------|------|------------------|
| Recursion, call stack, tracing code | [Python Tutor](https://pythontutor.com/) | |
| Logic gates and circuits | [CircuitVerse](https://circuitverse.org/) | |
| Sound sampling | [101computing Sound Sampling Simulator](https://www.101computing.net/?p=22331) | |
| SQL | [SQLBolt](https://sqlbolt.com/) | |
| Data analytics (ALT 2) | [CODAP](https://codap.concord.org/) | |
| Embedded systems (ALT 4) | [micro:bit MakeCode](https://makecode.microbit.org/) | |
| Building circuits on a breadboard | [Tinkercad Circuits](https://www.tinkercad.com/circuits) | |
| CNC and G-code | [NC Viewer](https://ncviewer.com/) | |
| Cams and followers | [GeoGebra cam profile](https://www.geogebra.org/m/t9twrxgg) | |
| Flowcharts | [Flowgorithm](https://www.flowgorithm.org/) | |
| Vernier caliper and micrometer | [Stefanelli simulators](https://www.stefanelli.eng.br/en/) | |
