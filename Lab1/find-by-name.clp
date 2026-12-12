(defrule find-by-name
   (person (name $?name) (age ?age))
   (test (member$ Anna $?name))
   =>
   (printout t "Person Anna found. Age: " ?age crlf)
)