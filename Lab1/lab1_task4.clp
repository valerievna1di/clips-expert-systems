(deftemplate person
  (slot name)
  (slot age)
  (slot gender))

(deffacts people
  (person (name Diana) (age 19) (gender female))
  (person (name Anna) (age 21) (gender female))
  (person (name Ivan) (age 22) (gender male)))