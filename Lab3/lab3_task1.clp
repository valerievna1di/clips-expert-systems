(deftemplate family-relation
  (slot relation)
  (slot person)
  (multislot relative))

(deftemplate person
  (slot name)
  (slot gender))

(deffacts family-data
  (family-relation (relation father) (person John) (relative Tom))
  (family-relation (relation mother) (person John) (relative Susan))
  (family-relation (relation parents) (person John) (relative Tom Susan))
  (family-relation (relation father) (person Tom))
  (family-relation (relation mother) (person Susan))
  (family-relation (relation son) (person John))
  (person (name Tom) (gender male))
  (person (name Susan) (gender female))
  (person (name John) (gender male)))

(defrule print-father-of-john
  (declare (salience 90))
  (family-relation (relation father) (person John) (relative Tom))
  =>
  (printout t "The father of John is Tom." crlf))

(defrule print-mother-of-john
  (declare (salience 80))
  (family-relation (relation mother) (person John) (relative Susan))
  =>
  (printout t "The mother of John is Susan." crlf))

(defrule print-parents-of-john
  (declare (salience 70))
  (family-relation (relation parents) (person John) (relative Tom Susan))
  =>
  (printout t "The parents of John are Tom and Susan." crlf))

(defrule print-tom-father
  (declare (salience 60))
  (family-relation (relation father) (person Tom))
  =>
  (printout t "Tom is a father." crlf))

(defrule print-susan-mother
  (declare (salience 50))
  (family-relation (relation mother) (person Susan))
  =>
  (printout t "Susan is a mother." crlf))

(defrule print-john-son
  (declare (salience 40))
  (family-relation (relation son) (person John))
  =>
  (printout t "John is a son." crlf))

(defrule print-tom-male
  (declare (salience 30))
  (person (name Tom) (gender male))
  =>
  (printout t "Tom is a male." crlf))

(defrule print-susan-female
  (declare (salience 20))
  (person (name Susan) (gender female))
  =>
  (printout t "Susan is a female." crlf))

(defrule print-john-male
  (declare (salience 10))
  (person (name John) (gender male))
  =>
  (printout t "John is a male." crlf))