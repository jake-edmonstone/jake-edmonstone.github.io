#import "template.typ": demo, site

#let name = "Jake Edmonstone"
#let github = "https://github.com/jake-edmonstone"
#let linkedin = "https://www.linkedin.com/in/jake-edmonstone"
#show: site.with(
  name,
  (github, linkedin),
  description: name
    + " — fourth-year Pure Mathematics and Computer Science student at the University of Waterloo. Research, projects, course notes, and contact information.",
)

#html.header(id: "about")[
  #title()

  Hi, I'm #name, a fourth-year pure mathematics and computer science student at the University of Waterloo.

  #link("mailto:jake@edmonstone.ca")[Email] ·
  #link(github)[GitHub] ·
  #link(linkedin)[LinkedIn] ·
  #link("documents/resume.pdf")[Résumé]
]

#html.main[
  #html.section(id: "research")[
    = Research

    == #link("documents/research/analytic-iterates.pdf")[Iteration of Linear Differential Operators (Continued)]

    _University of Waterloo Directed Research Program · 2026_

    Fix $f in C^oo (RR)$ and let $L$ be a smooth linear differential operator of positive order. If $lim_(n->oo) L^n f(x) =: g(x)$ exists for every $x in RR$, must $g$ be smooth and satisfy $L g = g$? We proved that the answer is yes when $f$ and the coefficients of $L$ are real analytic, even when the leading coefficient vanishes. We also constructed a smooth (but not real-analytic) function $f$ for which the limit $g$ is discontinuous.

    #link("documents/research/analytic-iterates.pdf")[Read report] ·
    #link("documents/research/analytic-presentation.pdf")[View slides] ·
    #link("https://github.com/matt4tch/drp-spring-2026")[GitHub]

    == #link("documents/research/drp-report.pdf")[Iteration of Linear Differential Operators]

    _University of Waterloo Directed Research Program · 2026_

    Fix $f in C^oo (RR)$ and define $L=frac(d, dif x)$. If $lim_(n->oo) L^n f(x) =: g(x)$ exists for every $x in RR$, must $g$ be smooth and satisfy $L g = g$? We studied #link("https://mathoverflow.net/a/413247")[Terence Tao's answer] and extended the result to the case where $L$ is a smooth first-order linear differential operator with nonvanishing leading coefficient.

    #link("documents/research/drp-report.pdf")[Read report] ·
    #link("documents/research/drp-presentation.pdf")[View slides] ·
    #link("https://github.com/matt4tch/drp-spring-2026")[GitHub]
  ]

  #html.section(id: "projects")[
    = Projects

    - *#link(github + "/Sudoku-to-SAT-Reduction")[Sudoku to SAT Reduction]* (2026) — Implements a Karp reduction from 9×9 Sudoku to SAT and decodes satisfying assignments into solved Sudoku puzzles. Written in C++.
    - *#link(github + "/WLP4-Compiler")[WLP4 Compiler]* (2024) — A compiler for WLP4, a C-like language, that generates MIPS assembly. Includes scanning, parsing, type checking, and code generation. Written in C++.
    - *#link(github + "/Chess")[Chess]* (2023) — A chess game with four difficulty levels and a modular, object-oriented design. Written in C++.
      #demo("chess", 480, "Chess demo")
    - *#link(github + "/Conway-s-Game-Of-Life")[Game of Life]* (2023) — Simulates Conway's Game of Life on a two-dimensional grid. Written in Python.
      #demo("life", 278, "Game of Life demo")
    - *#link(github + "/Gravity-and-Collision-Simulator")[Gravity and Collision Simulator]* (2022) — Simulates gravity and elastic collisions in two dimensions. Written in Python.
      #demo("balls", 240, "Gravity and Collision Simulator demo")
  ]

  #html.section(id: "course-notes")[
    = Course Notes

    - #link("documents/course-notes/pmath450-notes.pdf")[PMATH 450 — Measure Theory]
    - #link("documents/course-notes/pmath352-notes.pdf")[PMATH 352 — Complex Analysis]
    - #link("documents/course-notes/pmath347-notes.pdf")[PMATH 347 — Groups and Rings]
    - #link("documents/course-notes/pmath367-notes.pdf")[PMATH 367 — Topology]
  ]
]
