(defrule find-by-age
   (person (name $?name) (age 20))
   =>
   (printout t "Person found by age: " $?name crlf)
)