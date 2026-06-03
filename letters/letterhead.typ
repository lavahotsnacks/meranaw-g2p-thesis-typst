// MSU letterhead. Apply via #set page(header: msu-header()).

#let inst = toml("../institution.toml")

#let msu-header() = {
  grid(
    columns: (auto, 1fr),
    align: (left + horizon, right + horizon),
    stack(
      dir: ltr,
      spacing: 10pt,
      image("../assets/logo-msu.png", height: 36pt),
      image("../assets/logo-cics.png", height: 36pt),
    ),
    [
      #set par(leading: 0.2em)
      #text(size: 7pt)[REPUBLIC OF THE PHILIPPINES] \
      #text(size: 10pt, weight: "bold", fill: rgb("#662028"))[#upper(inst.university.name)] \
      #text(size: 8pt, weight: "bold")[#upper(inst.university.college)] \
      #text(size: 8pt, weight: "bold")[#inst.degree.name] \
      #text(size: 7pt)[#upper(inst.university.campus), 9700]
    ],
  )
  line(length: 100%, stroke: 0.5pt)
}
