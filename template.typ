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
    #html.head[
      #html.meta(charset: "utf-8")
      #html.meta(name: "viewport", content: "width=device-width, initial-scale=1")
      #html.title[#name]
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
      #html.link(rel: "icon", href: "data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>J</text></svg>")
      #html.style(read("style.css"))
    ]
    #html.body[
      #body
      #html.script(read("demos.js"))
    ]
  ]
}
