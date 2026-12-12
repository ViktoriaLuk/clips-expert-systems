
; LABORATORY WORK 2
; TASK 1
; Family relations: Tom, Susan and John

; Template for parent relationships
(deftemplate parent-relation
   (slot child)
   (slot relation)
   (slot parent)
)

; Template for both parents of a child
(deftemplate parents
   (slot child)
   (slot father)
   (slot mother)
)

; Template for person's characteristics
(deftemplate person-property
   (slot person)
   (slot property)
)

; Initial facts
(deffacts family-data

   ; Father and mother relationships
   (parent-relation
      (child John)
      (relation father-of)
      (parent Tom))

   (parent-relation
      (child John)
      (relation mother-of)
      (parent Susan))

   ; Both parents of John
   (parents
      (child John)
      (father Tom)
      (mother Susan))

   ; Family roles and characteristics
   (person-property
      (person Tom)
      (property father))

   (person-property
      (person Susan)
      (property mother))

   (person-property
      (person John)
      (property son))

   ; Gender
   (person-property
      (person Tom)
      (property male))

   (person-property
      (person Susan)
      (property female))

   (person-property
      (person John)
      (property male))
)
