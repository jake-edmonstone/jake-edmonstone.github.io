// Run make serve to preview or make check to build and verify the page size.
#let el = html.elem
// Use the PDF typesetter for both inline and display math.
#show math.equation: it => {
  set text(font: "New Computer Modern Math")
  if it.block { html.frame(it) } else { box(html.frame(it)) }
}
#let name = "Jake Edmonstone"
#let github = "https://github.com/jake-edmonstone"
#let external(url, body) = el("a", attrs: (href: url, target: "_blank", rel: "noopener noreferrer"), body)
#let section(id, title, body) = [
  #el("hr")
  #el("section", attrs: (id: id))[
    = #title
    #body
  ]
]
#let research(title, report, slides, body) = {
  let pdf = "documents/research/" + report + ".pdf"
  el("article")[
    == #external(pdf, title)
    University of Waterloo Directed Research Program · 2026

    Joint work with Matthew Tchouikine, mentored by Paul Cusson. #body

    #external(pdf)[Read report] ·
    #external("documents/research/" + slides + ".pdf")[View slides] ·
    #external("https://github.com/matt4tch/drp-spring-2026")[GitHub]
  ]
}
#let project(title, repo, body, demo: none, height: none) = {
  [*#external(github + "/" + repo, title)* — #body]
  if demo != none {
    let url = "images/" + demo + "_demo.mp4"
    el("video", attrs: (
      muted: "",
      loop: "",
      playsinline: "",
      hidden: "",
      width: "480",
      height: str(height),
      aria-label: title + " demo",
      data-src: url,
    ))[]
    [#" "#el("a", attrs: (href: url))[Demo]]
  }
}
#let notes(number, title) = el("a", attrs: (
  href: "documents/course-notes/pmath" + str(number) + "-notes.pdf",
))[PMATH #number — #title]

#el("html", attrs: (lang: "en"))[
  #el("head")[
    #el("meta", attrs: (charset: "UTF-8"))
    #el("meta", attrs: (name: "viewport", content: "width=device-width, initial-scale=1"))
    #el("title")[#name]
    #el("meta", attrs: (
      name: "description",
      content: name
        + " — fourth-year Pure Mathematics and Computer Science student at the University of Waterloo. Projects, course notes, and contact.",
    ))
    #for (key, value) in (
      title: name,
      description: "Portfolio of Jake Edmonstone, Pure Math and CS student at UWaterloo.",
      url: "https://jake-edmonstone.github.io/",
      type: "website",
    ) {
      el("meta", attrs: (property: "og:" + key, content: value))
    }
    #el("link", attrs: (
      rel: "icon",
      href: "data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>J</text></svg>",
    ))
    #el("style")[#read("style.css")]
  ]
  #el("body")[
    #el("header", attrs: (id: "about"))[
      #el("h1")[#name]
      Hi, I'm #name, a fourth-year pure mathematics and computer science student at the University of Waterloo.

      #el("a", attrs: (href: "mailto:jbedmons@uwaterloo.ca", title: "Email"))[Email] ·
      #external(github)[GitHub] ·
      #external("https://www.linkedin.com/in/jake-edmonstone")[LinkedIn] ·
      #external("documents/resume.pdf")[Résumé]
    ]
    #el("main")[
      #section("research", "Research")[
        #research(
          "Iteration of Linear Differential Operators (Continued)",
          "analytic-iterates",
          "analytic-presentation",
        )[
          We proved that for real-analytic input and a linear differential operator with real-analytic coefficients, pointwise convergence of the iterates gives a real-analytic fixed point, even where the leading coefficient vanishes. We also constructed a smooth input whose iterates converge to a discontinuous limit.
        ]
        #research("Iteration of Linear Differential Operators", "drp-report", "drp-presentation")[
          Fix $f in C^oo (RR)$ and define $L=frac(d, dif x)$. If $L^n f(x)=:g(x)$ converges for every $x in RR$, does $g$ have to be smooth and does $L g = g$? We studied #link("https://mathoverflow.net/a/413247")[Terence Tao's answer] to this question and generalized it for $L$ a first-order smooth linear differential operator with non-vanishing leading coefficient.
        ]
      ]
      #section("projects", "Projects")[
        - #project(
            "Sudoku to SAT Reduction",
            "Sudoku-to-SAT-Reduction",
          )[A C++ project that performs a Karp reduction from 9×9 Sudoku to SAT and decodes SAT solver assignments into solved grids.]
        - #project(
            "WLP4 Compiler",
            "WLP4-Compiler",
          )[A C++ compiler for WLP4, a C-like language, that generates MIPS assembly. Includes scanning, parsing, type checking, and codegen.]
        - #project(
            "Chess",
            "Chess",
            demo: "chess",
            height: 480,
          )[A fully functional chess game in C++ using OOP, with four difficulty levels and modular structure.]
        - #project(
            "Game of Life",
            "Conway-s-Game-Of-Life",
            demo: "life",
            height: 278,
          )[Conway's Game of Life in Python using 2D arrays and stateful logic to evolve the grid over time.]
        - #project(
            "Gravity and Collision Simulator",
            "Gravity-and-Collision-Simulator",
            demo: "balls",
            height: 240,
          )[Simulates bouncing balls using vector math and collision detection in 2D space. Written in Python.]
      ]
      #section("course-notes", "Course Notes")[
        - #notes(352, "Complex Analysis")
        - #notes(450, "Measure Theory")
        - #notes(347, "Groups and Rings")
        - #notes(367, "Topology")
      ]
    ]
    #el("script")[#read("demos.js")]
  ]
]
