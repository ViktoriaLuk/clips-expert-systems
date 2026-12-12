
; ==========================================
; LABORATORY WORK 3
; TASK 1 - FAMILY RELATIONSHIPS
; ==========================================

(deftemplate parent
   (slot child)
   (slot person)
   (slot relation)
)

(deftemplate person
   (slot name)
   (slot sex)
)

; Початкові факти
(deffacts family-facts
   (parent (child John) (person Tom) (relation father))
   (parent (child John) (person Susan) (relation mother))

   (person (name Tom) (sex male))
   (person (name Susan) (sex female))
   (person (name John) (sex male))
)

; 1. Батько John
(defrule father-of-john
   (declare (salience 90))
   (parent (child John) (person ?name) (relation father))
   =>
   (printout t "The father of John is " ?name "." crlf)
)

; 2. Мати John
(defrule mother-of-john
   (declare (salience 80))
   (parent (child John) (person ?name) (relation mother))
   =>
   (printout t "The mother of John is " ?name "." crlf)
)

; 3. Батьки John
(defrule parents-of-john
   (declare (salience 70))
   (parent (child John) (person ?father) (relation father))
   (parent (child John) (person ?mother) (relation mother))
   =>
   (printout t "The parents of John are "
      ?father " and " ?mother "." crlf)
)

; 4. Tom is a father
(defrule tom-is-father
   (declare (salience 60))
   (parent (person Tom) (relation father))
   =>
   (printout t "Tom is a father." crlf)
)

; 5. Susan is a mother
(defrule susan-is-mother
   (declare (salience 50))
   (parent (person Susan) (relation mother))
   =>
   (printout t "Susan is a mother." crlf)
)

; 6. John is a son
(defrule john-is-son
   (declare (salience 40))
   (parent (child John))
   (person (name John) (sex male))
   =>
   (printout t "John is a son." crlf)
)

; 7. Tom is male
(defrule tom-is-male
   (declare (salience 30))
   (person (name Tom) (sex male))
   =>
   (printout t "Tom is a male." crlf)
)

; 8. Susan is female
(defrule susan-is-female
   (declare (salience 20))
   (person (name Susan) (sex female))
   =>
   (printout t "Susan is a female." crlf)
)

; 9. John is male
(defrule john-is-male
   (declare (salience 10))
   (person (name John) (sex male))
   =>
   (printout t "John is a male." crlf)
)
