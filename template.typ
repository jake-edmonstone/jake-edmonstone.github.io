#let page-head(title, extra: none) = html.head[
  #html.meta(charset: "utf-8")
  #html.meta(name: "viewport", content: "width=device-width, initial-scale=1")
  #html.title[#title]
  #extra
  #html.link(rel: "icon", href: "/images/favicon.png", type: "image/png")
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
  let domain = "jake.edmonstone.ca"
  let url = "https://" + domain + "/"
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
        "@type": "WebSite",
        name: name,
        alternateName: domain,
        url: url,
      ), pretty: false))
      #html.script(type: "application/ld+json", json.encode((
        "@context": "https://schema.org",
        "@type": "Person",
        name: name,
        url: url,
        affiliation: ("@type": "CollegeOrUniversity", name: "University of Waterloo"),
        sameAs: profiles,
      ), pretty: false))
      #for (key, value) in (
        site_name: name,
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
