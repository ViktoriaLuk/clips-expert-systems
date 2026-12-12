(deftemplate person
   (multislot name)
   (slot age (type INTEGER))
   (slot gender (allowed-values male female))
)

(deffacts people
   (person
      (name Anna)
      (age 20)
      (gender female)
   )
   (person
      (name Ivan)
      (age 22)
      (gender male)
   )
   (person
      (name Maria)
      (age 19)
      (gender female)
   )
)