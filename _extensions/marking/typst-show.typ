#show: doc => marking(
$if(student)$
  student: [$student$],
$endif$
$if(course)$
  course: [$course$],
$endif$
$if(topic)$
  topic: [$topic$],
$endif$
$if(module)$
  section: [$module$],
$endif$
$if(delivery)$
  delivery: $delivery$,
$endif$
$if(slides)$
  slides: $slides$,
$endif$
$if(background)$
  background: $background$,
$endif$
$if(content)$
  content: $content$,
$endif$
remarks: doc,
)
