// Anfängerpraktikum der Fakultät für Physik, Universität Göttingen
// Typst-Version der KOMA-Script-Vorlage (scrartcl, 12pt, A4)

#let sans = ("New Computer Modern Sans", "DejaVu Sans")

// ---- Allgemeine Einstellungen -------------------------------------------

#set document(title: "Versuch I - Die Gravitationswaage")
#set text(font: "New Computer Modern", size: 12pt, lang: "de")
#set par(justify: true)
#set heading(numbering: "1.1")

#show heading: set text(font: sans, weight: "bold")
#show heading.where(level: 1): set text(size: 17.28pt)
#show heading.where(level: 2): set text(size: 14.4pt)

// Beschriftungen: Label fett und serifenlos, kein Einzug (\setcapindent{0em})
#show figure.caption: it => context [
  #text(font: sans, weight: "bold")[#it.supplement #it.counter.display(it.numbering)#it.separator]#it.body
]

// Kopfzeile: aktueller Abschnitt + Trennlinie (scrheadings, 0.5pt)
// Fußzeile: zentrierte Seitenzahl
#set page(
  paper: "a4",
  margin: (x: 3cm, y: 3cm),
  header-ascent: 30%,
  header: context {
    let all = query(heading.where(level: 1))
    let on-page = all.filter(h => h.location().page() == here().page())
    let before = query(heading.where(level: 1).before(here()))
    let h = if on-page.len() > 0 { on-page.first() } else if before.len() > 0 { before.last() } else { none }
    if h != none {
      let n = counter(heading).at(h.location()).first()
      [#n #h.body]
    }
    v(-0.4em)
    line(length: 100%, stroke: 0.5pt)
  },
)

// ---- Eigene Befehle -----------------------------------------------------

// \corresponds
#let corresponds = $hat(=)$

// \chemical{...}: aufrechte Schrift im Mathemodus, Aufruf: #chemical($"H"_2 "O"$)
#let chemical(body) = $upright(body)$

// ---- Titelseite ---------------------------------------------------------

#page(header: none, footer: none)[
  #set align(center)

  #text(size: 17.28pt, smallcaps[Anfängerpraktikum der Fakultät für Physik,\ Universität Göttingen])

  #v(4.2cm)

  #line(length: 100%, stroke: 1pt)
  #v(0.5cm)
  #title()
  #v(0.5cm)
  #line(length: 100%, stroke: 1pt)

  #v(3.5cm)

  #text(size: 12pt)[
    #grid(
      columns: 2,
      column-gutter: 12pt,
      row-gutter: 0.6em,
      align: left,
      [Praktikant/in:], [Lucas Chao],
      [Mitarbeiter/in:], [Lorenz Göpfert],
      [E-Mail:], [lorenz.goepfert\@stud.uni-goettingen.de],
      [Betreuer/in:], [Christoph Ellrott],
      [Datum der Durchführung:], [07.12.2026],
    )
  ]

  #v(0.8cm)

  #text(size: 17.28pt)[
    #rect(width: 6cm, height: 2.5cm, inset: 3pt, stroke: 0.4pt)[
      #set align(left + top)
      Testat:
    ]
  ]
]

#outline()

#pagebreak()
// Titelseite zählt nicht: Inhaltsverzeichnis beginnt bei Seite 1
#counter(page).update(1)
#set page(numbering: "1")

// ---- Inhalt -------------------------------------------------------------



= Einleitung <sec:einleitung>

= Theorie <sec:theorie>

= Durchführung <sec:durchfuehrung>

= Auswertung <sec:auswertung>

= Diskussion <sec:diskussion>
