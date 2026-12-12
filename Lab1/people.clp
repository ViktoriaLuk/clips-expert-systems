(deftemplate person
   (slot name)
   (slot age)
   (slot gender)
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