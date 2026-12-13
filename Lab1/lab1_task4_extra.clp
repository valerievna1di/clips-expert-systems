(deftemplate person
  (multislot name)
  (slot age (type INTEGER))
  (slot gender (allowed-values male female)))

(deffacts people
  (person (name Diana Yakovlieva) (age 19) (gender female))
  (person (name Anna Ivanova) (age 21) (gender female))
  (person (name Ivan Petrenko) (age 22) (gender male)))