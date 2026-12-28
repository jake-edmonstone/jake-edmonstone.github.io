#let page-head(title, extra: none) = html.head[
  #html.meta(charset: "utf-8")
  #html.meta(name: "viewport", content: "width=device-width, initial-scale=1")
  #html.title[#title]
  #extra
  #html.link(rel: "icon", href: "data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'><path d='M3 3H7V4H6V10Q6 14 3 14Q0 14 0 11H2Q2 13 3 13Q4 13 4 10V4H3ZM8 3H15V6H14V4H11V7H13V6H14V9H13V8H11V12H14V10H15V13H8V12H9V4H8Z'/></svg>")
  #html.style(read("style.css"))
]

#let demo(name, height, description) = {
  let url = "images/" + name + "_demo.mp4"
  html.elem("video", attrs: (
    muted: "", loop: "", playsinline: "", hidden: "",
    width: "480", height: str(height), aria-label: description, data-src: url,
  ))[]
  [#" "#link(url)[Demo]]
}

#let site(name, profiles, description: "", body) = {
  let url = "https://jake.edmonstone.ca/"
  set document(title: name)

  // Preserve the same glyphs and spacing as the PDF notes.
  show math.equation: it => {
    set text(font: "New Computer Modern Math")
    // Expose native MathML to assistive technology and draw the equation once.
    let wrap = if it.block { "div" } else { "span" }
    html.elem(wrap, attrs: (class: "sr-only"), it)
    let drawing = if it.block { html.frame(it) } else { box(html.frame(it)) }
    html.elem(wrap, attrs: (class: "equation", aria-hidden: "true"), drawing)
  }
  html.html(lang: "en")[
    #page-head(name, extra: [
      #html.meta(name: "description", content: description)
      #html.link(rel: "canonical", href: url)
      #html.script(type: "application/ld+json", json.encode((
        "@context": "https://schema.org",
        "@type": "Person",
        name: name,
        url: url,
        affiliation: ("@type": "CollegeOrUniversity", name: "University of Waterloo"),
        sameAs: profiles,
      ), pretty: false))
      #for (key, value) in (
        title: name,
        description: description,
        url: url,
        type: "website",
      ) {
        html.elem("meta", attrs: (property: "og:" + key, content: value))
      }
    ])
    #html.body[
      #body
      #html.script(read("demos.js"))
    ]
  ]
}
