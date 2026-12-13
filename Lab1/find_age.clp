(defrule find-age
  (person (name $?name) (age 21))
  =>
  (printout t "Person: " (implode$ ?name) ", age: 21" crlf))