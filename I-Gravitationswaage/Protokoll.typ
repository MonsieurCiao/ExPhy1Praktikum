#import "@preview/diverential:0.3.0": *

#set heading(numbering: "1.")
#set text(font: "New Computer Modern", size: 12pt, lang: "de")
#show title: set align(center)
#set outline.entry(fill: none)

#align(center + horizon)[
  #title[
    I - Die Gravitationswaage
  ]

  #grid(
    columns: (1fr, 1fr),
    align(center)[
      Lukas Chao, Lorenz Göpfert\
      Tutor: Christoph Ellrott
    ],
    align(center)[
      Durchführung: 07.12.2026\
      Gruppe 05
    ],
  )
]
#pagebreak()
#outline()

#set page(
  header: context [ Lukas Chao, Lorenz Göpfert #h(1fr)
    #datetime.today().display("[month]-[year]")
  ],
  numbering: "1",
)
#counter(page).update(1)

#include "chapters/Einleitung.typ"
#include "chapters/Theorie.typ"
#include "chapters/Durchfuehrung.typ"
#include "chapters/Auswertung.typ"
#include "chapters/Diskussion.typ"

= Literatur

= Verbesserungsvorschläge?
