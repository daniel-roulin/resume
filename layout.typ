#let github-icon = image("images/github-brands.svg")
#let phone-icon = image("images/phone-solid.svg")
#let email-icon = image("images/envelope-solid.svg")

#let section(title, body) = {
  set align(left)

  v(1em)

  heading(level: 1, upper(title))
  {
    set block(above: 2pt, below: 14pt)
    line(stroke: 1pt, length: 100%)
  }
  body
}

#let contact-entry(gutter, middle, right: []) = {
  set grid(columns: (2.5em, 1fr, auto), align: horizon)
  grid(
    {
      set align(center + horizon)
      gutter
    },
    {
      middle
    },
    {
      right
    },
  )
}

#let language-entry(language, level) = {
  stack(
    dir: ltr,
    language,
    {
      set align(end)
      level
    },
  )
}

#let work-entry(
  timeframe: "",
  title: "",
  organization: "",
  location: "",
  body,
) = {
  set block(above: 0pt, below: 0pt)
  stack(
    dir: ltr,
    spacing: 1fr,
    stack(
      spacing: 5pt,
      context {
        set text(weight: "light", fill: text.fill.lighten(30%))
        timeframe
      },
      {
        {
          set text(weight: "bold")
          title
        }
        " – "
        organization
      },
    ),
    context {
      set align(horizon)
      set text(weight: "light", fill: text.fill.lighten(30%))
      location
    },
  )
  {
    set block(above: 6pt, below: 8pt)
    line(stroke: 0.1pt, length: 100%)
  }
  context {
    set text(fill: text.fill.lighten(30%))
    set par(leading: 1em)
    body
  }
  v(3em)
}

#let education-entry(
  timeframe: "",
  title: "",
  institution: "",
  location: "",
  body,
) = {
  {
    stack(
      spacing: 5pt,
      {
        set text(weight: "bold")
        title
      },
      institution,
    )

    {
      set block(above: 3pt, below: 8pt)
      line(stroke: 0.1pt, length: 100%)
    }
  }
  stack(
    spacing: 8pt,
    {
      body
    },
    {
      timeframe
    },
  )
}

#let github-link(repo) = {
  set image(width: 8pt)
  link("https://github.com/" + repo, grid(
    columns: (1.5em, auto),
    {
      set align(left + horizon)
      github-icon
    },
    {
      set align(horizon)
      repo
    },
  ))
}

#let project-entry(
  title: "",
  body: "",
  repo: none,
  space-below: 3em,
) = {
  {
    set block(above: 0pt, below: 0pt)
    stack(
      dir: ltr,
      spacing: 1fr,
      {
        set text(weight: "bold")
        title
      },
      if repo != none { github-link(repo) },
    )
  }
  {
    set block(above: 3pt, below: 8pt)
    line(stroke: 0.1pt, length: 100%)
  }
  context {
    set par(justify: true)
    body
  }
  v(space-below)
}
