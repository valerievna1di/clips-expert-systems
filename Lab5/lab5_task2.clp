(deftemplate question
  (slot query-string)
  (slot answer))

(deffacts initial
  (start))

(defrule ask-big
  ?start <- (start)
  =>
  (retract ?start)
  (printout t "Is it very big? (yes/no): ")
  (bind ?answer (read))
  (assert (question (query-string "Is it very big?") (answer ?answer))))

(defrule ask-squeak
  (question (query-string "Is it very big?") (answer no))
  =>
  (printout t "Does it squeak? (yes/no): ")
  (bind ?answer (read))
  (assert (question (query-string "Does it squeak?") (answer ?answer))))

(defrule identify-squirrel
  (question (query-string "Does it squeak?") (answer no))
  =>
  (printout t "I suppose it is a squirrel." crlf))

(defrule identify-mouse
  (question (query-string "Does it squeak?") (answer yes))
  =>
  (printout t "I suppose it is a mouse." crlf))

(defrule ask-neck
  (question (query-string "Is it very big?") (answer yes))
  =>
  (printout t "Does it have a long neck? (yes/no): ")
  (bind ?answer (read))
  (assert (question (query-string "Does it have a long neck?") (answer ?answer))))

(defrule identify-giraffe
  (question (query-string "Does it have a long neck?") (answer yes))
  =>
  (printout t "I suppose it is a giraffe." crlf))

(defrule ask-trunk
  (question (query-string "Does it have a long neck?") (answer no))
  =>
  (printout t "Does it have a trunk? (yes/no): ")
  (bind ?answer (read))
  (assert (question (query-string "Does it have a trunk?") (answer ?answer))))

(defrule identify-elephant
  (question (query-string "Does it have a trunk?") (answer yes))
  =>
  (printout t "I suppose it is an elephant." crlf))

(defrule ask-water
  (question (query-string "Does it have a trunk?") (answer no))
  =>
  (printout t "Does it like being in water? (yes/no): ")
  (bind ?answer (read))
  (assert (question (query-string "Does it like being in water?") (answer ?answer))))

(defrule identify-hippopotamus
  (question (query-string "Does it like being in water?") (answer yes))
  =>
  (printout t "I suppose it is a hippopotamus." crlf))

(defrule identify-rhinoceros
  (question (query-string "Does it like being in water?") (answer no))
  =>
  (printout t "I suppose it is a rhinoceros." crlf))