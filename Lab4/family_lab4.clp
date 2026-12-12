
; ============================================
; LABORATORY WORK 4
; VARIANT 4
; TASK 1 - FAMILY RELATIONSHIPS
; ============================================

; Templates
(deftemplate person
   (slot name)
   (slot gender)
   (slot role)
)

(deftemplate parent
   (slot parent)
   (slot child)
   (slot relation)
)

; Initial facts
(deffacts family-facts
   (person (name Tom) (gender male) (role father))
   (person (name Susan) (gender female) (role mother))
   (person (name John) (gender male) (role son))

   (parent (parent Tom) (child John) (relation father))
   (parent (parent Susan) (child John) (relation mother))
)

; User-defined functions

(deffunction print-parent (?parent ?child ?relation)
   (printout t ?parent " is the " ?relation
      " of " ?child "." crlf)
)

(deffunction print-parents (?father ?mother ?child)
   (printout t ?father " and " ?mother
      " are the parents of " ?child "." crlf)
)

(deffunction print-role (?name ?role)
   (printout t ?name " is a " ?role "." crlf)
)

(deffunction print-gender (?name ?gender)
   (printout t ?name " is " ?gender "." crlf)
)

; Rules

(defrule father-of-john
   (parent (parent Tom) (child John) (relation father))
   =>
   (print-parent Tom John father)
)

(defrule mother-of-john
   (parent (parent Susan) (child John) (relation mother))
   =>
   (print-parent Susan John mother)
)

(defrule parents-of-john
   (parent (parent ?father) (child John) (relation father))
   (parent (parent ?mother) (child John) (relation mother))
   =>
   (print-parents ?father ?mother John)
)

(defrule tom-role
   (person (name Tom) (role father))
   =>
   (print-role Tom father)
)

(defrule susan-role
   (person (name Susan) (role mother))
   =>
   (print-role Susan mother)
)

(defrule john-role
   (person (name John) (role son))
   =>
   (print-role John son)
)

(defrule tom-gender
   (person (name Tom) (gender male))
   =>
   (print-gender Tom male)
)

(defrule susan-gender
   (person (name Susan) (gender female))
   =>
   (print-gender Susan female)
)

(defrule john-gender
   (person (name John) (gender male))
   =>
   (print-gender John male)
)
