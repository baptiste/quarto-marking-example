#let marking(student: none,
course: none,
topic: none,
section: none,
delivery: none,
slides: none,
background: none,
content: none, 
remarks: none,
date: datetime.today()) = {
  set align(horizon)
  show table.cell: x => smallcaps(lower(x))
  set text(font:"Source Sans Pro")
  show heading: set text(weight: 600)
  show heading: x => smallcaps(lower(x))
  set page(paper: "a4", flipped: false, header:     block(width:100%,height:1.2em)[
  #table(columns:(auto,1fr,auto), align: horizon,stroke:0.1mm,[#date.display()],[#strong(student) #h(1fr) \[#topic\] #h(1fr) grade: *#(delivery, slides,  background, content).sum()* / 20 #h(2em)],[#course (*#section*)])
  ])
  [

  == Oral delivery and answers \[#delivery / 5\] 
 
- timing kept, well distributed
- speak clearly, engage audience
- appropriate language
- accuracy
- pleasant and confident in manner of presenting and answering
- able to answer at the expected level
== Slides \[#slides / 5\]

- layout & presentation, proportion of words vs pictures
- structure: context, results, conclusions
- clear and legible graphics
- spelling and grammar
- references
== Context \[#background / 5\] 

- introduction to the topic, wider context
- motivation, aims of the project
- structure and methodology
== Content \[#content / 5\]

- clear description of procedures, methods and techniques

== Comments 
#block(width:100%,height:1fr,stroke:0.1mm, inset: (top:2em, rest:1em), outset:(left:1em,right:1em))[
  #set align(top)
  #set text(font:"Source Code Pro")
  #remarks
  ]
]
}
