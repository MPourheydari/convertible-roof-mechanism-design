# Convertible-Roof Mechanism Design for the IKCO Soren Plus

A preliminary kinematic design study of a convertible-roof mechanism concept for the IKCO Soren Plus. The study considers a planar four-bar linkage and examines two synthesis approaches: geometric synthesis using three precision points and algebraic synthesis based on Freudenstein's equation.

## Mechanism motion previews

The animations below provide a visual preview of the mechanism motion obtained from the two synthesis approaches.



### Algebraic synthesis — Freudenstein equation

![Algebraic synthesis motion](media/animations/algebraic_motion.gif)

The corresponding AVI files are retained as source videos in [`media/source_videos/`](media/source_videos/).

## Project overview

- **Geometric synthesis:** construction of a four-bar linkage using three prescribed precision points.
- **Algebraic synthesis:** MATLAB-based search using Freudenstein's equation to identify feasible link-dimension candidates.
- **Design-space visualization:** the candidate-design plot is included in the algebraic MATLAB script; it is not maintained as a separate plotting script.
- **CAD modelling:** SolidWorks part files for the geometric construction and linkage-dimension work.
- **Motion study:** mechanism motion visualized and assessed in MSC Adams.

This is a preliminary kinematic and mechanism-design study. It is not a production-ready roof system or a complete vehicle-level engineering validation.

## Repository structure

```text
convertible-roof-mechanism-design/
├── README.md
├── .gitignore
├── convertible_roof_mechanisms_design_Technical_Report.pdf
│
├── cad/
│   └── solidworks/
│       ├── three_point_method_sketch.SLDPRT
│       └── linkage_length_finding.SLDPRT
│
├── matlab/
│   └── algebraic_mechanism_design.m
│
├── results/
│   └── algebraic_design_solutions.pdf
│
├── figures/
└── media/
    ├── animations/
    │   ├── geometric_motion.gif
    │   └── algebraic_motion.gif
    │
    └── source_videos/
        ├── geometric_motion.avi
        └── algebraic_motion.avi
```

## Main files

- [`convertible_roof_mechanisms_design_Technical_Report.pdf`](convertible_roof_mechanisms_design_Technical_Report.pdf) — the final technical report.
- [`matlab/algebraic_mechanism_design.m`](matlab/algebraic_mechanism_design.m) — performs the algebraic search and includes the code for plotting the candidate design space.
- [`results/algebraic_design_solutions.pdf`](results/algebraic_design_solutions.pdf) — tabulated numerical output of the algebraic search.
- `cad/solidworks/` — SolidWorks part files associated with the mechanism design.
- `figures/` — static project figures, including the candidate design-space plot.
- `media/animations/` — GIF previews for the two synthesis approaches.
- `media/source_videos/` — corresponding AVI source videos.

## Tools

- **MATLAB** — algebraic synthesis search and candidate-design visualization
- **SolidWorks** — CAD geometry
- **MSC Adams** — mechanism motion study

## Scope and limitations

The principal mechanism is represented as a planar four-bar linkage. The study focuses on kinematic synthesis and preliminary motion assessment. Detailed structural optimization, comprehensive clearance and collision validation, actuator sizing, and production-level integration with the vehicle body are outside the scope of this study.

## Author

**Mohammadmahdi Pourheydari**  
K. N. Toosi University of Technology
