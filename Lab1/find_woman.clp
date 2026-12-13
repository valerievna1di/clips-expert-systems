(defrule find-woman
  (person (name $?name) (age ?age) (gender female))
  =>
  (printout t "Woman: " (implode$ $?name) crlf))