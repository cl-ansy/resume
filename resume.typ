// ============================================================
//  Resume template - content imported from resume-content.typ
// ============================================================

#import "resume-content.typ": *

#set document(title: "Chris Lansing - Resume", author: "Chris Lansing")

// -- Colors --
#let accent = rgb("#2d5a88")
#let subtle = luma(100)

// -- Page setup --
#set page(margin: (x: 0.65in, top: 0.55in, bottom: 0.55in))
#set text(font: "Avenir Next", size: 10pt, fill: luma(30))
#set par(justify: true, leading: 0.6em)
#set heading(numbering: none)
#show link: set text(fill: accent)

// -- Section headings --
#show heading.where(level: 1): it => {
  v(12pt)
  stack(
    dir: ttb,
    spacing: 4pt,
    text(size: 10.5pt, weight: "bold", fill: accent, tracking: 0.8pt, upper(it.body)),
    line(length: 100%, stroke: 0.6pt + accent.lighten(60%)),
  )
  v(4pt)
}

// -- Job header (single role) --
#let job-header(j) = block(sticky: true, {
  v(3pt)
  grid(
    columns: (1fr, auto),
    align: (left, right),
    text(size: 10pt, weight: "bold")[#j.company],
    text(size: 9pt, fill: subtle)[#j.location],
  )
  v(-5pt)
  grid(
    columns: (1fr, auto),
    align: (left, right),
    text(size: 9pt, style: "italic")[#j.title],
    text(size: 9pt, fill: subtle)[#j.dates],
  )
  v(1pt)
})

// -- Role sub-header (for multi-role companies) --
#let role-header(role, first: false) = block(sticky: true, {
  v(if first { -5pt } else { 2pt })
  grid(
    columns: (1fr, auto),
    align: (left, right),
    text(size: 9pt, style: "italic")[#role.title],
    text(size: 9pt, fill: subtle)[#role.dates],
  )
  v(1pt)
})

// -- Company header (no title/dates) --
#let company-header(j) = block(sticky: true, {
  v(3pt)
  grid(
    columns: (1fr, auto),
    align: (left, right),
    text(size: 10pt, weight: "bold")[#j.company],
    text(size: 9pt, fill: subtle)[#j.location],
  )
})

// -- Simple header --
#let entry(label, right-text) = {
  v(1pt)
  grid(
    columns: (1fr, auto),
    align: (left, right),
    text(weight: "bold")[#label],
    text(size: 9pt, fill: subtle)[#right-text],
  )
}

// -- Bullet style --
#set list(indent: 8pt, body-indent: 5pt, spacing: 7pt, marker: text(fill: accent, "•"))

// ============================================================
//  Layout
// ============================================================

// -- Header --
#align(center)[
  #text(size: 24pt, weight: "bold", fill: luma(20))[#name]
  #v(-2pt)
  #text(size: 9.5pt, fill: subtle)[#location]
  #v(0pt)
  #text(size: 8.5pt)[
    #link("mailto:" + email)[#email]
    #h(6pt) #text(fill: luma(180))[|] #h(6pt)
    #link("https://" + website)[#website]
    #h(6pt) #text(fill: luma(180))[|] #h(6pt)
    #link("https://" + github)[#github]
    #h(6pt) #text(fill: luma(180))[|] #h(6pt)
    #link("https://" + linkedin)[#linkedin]
  ]
]

// -- Summary --
= Summary
#summary

// -- Skills --
= Skills

#block[
#set par(justify: false)
#grid(
  columns: (120pt, 1fr),
  row-gutter: 5pt,
  ..skills.map(((label, value)) => (text(weight: "bold")[#label], text[#value])).flatten(),
)
]

// -- Experience --
= Experience

#for (i, j) in experience.enumerate() {
  if "roles" in j {
    // Multi-role company (e.g. Cisco)
    company-header(j)
    for (k, role) in j.roles.enumerate() {
      role-header(role, first: k == 0)
      for bullet in role.bullets {
        [- #bullet]
      }
    }
  } else {
    // Single-role company
    job-header(j)
    for bullet in j.bullets {
      [- #bullet]
    }
  }
}

// -- Education --
= Education

#entry(education.school, education.year)
#v(-3pt)
#text(size: 9pt, style: "italic")[#education.degree]

