(deftemplate marriage
  (slot wife)
  (slot husband))

(deftemplate parent-child
  (slot relation)
  (slot parent)
  (slot child))

(deftemplate sister-relation
  (slot person)
  (slot sister))

(deffacts family-data
  (marriage (wife Ann) (husband Bill))
  (marriage (wife Carol) (husband David))
  (marriage (wife Susan) (husband Tom))

  (parent-child (relation mother) (parent Ann) (child Susan))
  (parent-child (relation father) (parent Bill) (child Susan))
  (parent-child (relation mother) (parent Carol) (child Tom))
  (parent-child (relation father) (parent David) (child Tom))
  (parent-child (relation mother) (parent Susan) (child John))
  (parent-child (relation father) (parent Tom) (child John))

  (sister-relation (person Ann) (sister Carol))
  (sister-relation (person Carol) (sister Ann)))