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