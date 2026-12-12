
; ============================================
; LABORATORY WORK 4
; VARIANT 4
; TASK 2 - STAR CLASSIFICATION
; ============================================

; Template for stars
(deftemplate star
   (slot name)
   (slot spectral)
   (slot magnitude)
   (slot distance)
)

; Template for search parameters
(deftemplate query
   (slot spectral)
   (slot magnitude)
)

; Initial star database and search parameters
(deffacts star-data

   (star (name Sirius) (spectral A)
         (magnitude 1) (distance 8.8))

   (star (name Canopus) (spectral F)
         (magnitude -3) (distance 98))

   (star (name Arcturus) (spectral K)
         (magnitude 0) (distance 36))

   (star (name Vega) (spectral A)
         (magnitude 1) (distance 26))

   (star (name Capella) (spectral G)
         (magnitude -1) (distance 46))

   (star (name Rigel) (spectral B)
         (magnitude -7) (distance 880))

   (star (name Procyon) (spectral F)
         (magnitude 3) (distance 11))

   (star (name Betelgeuse) (spectral M)
         (magnitude -5) (distance 490))

   (star (name Altair) (spectral A)
         (magnitude 2) (distance 16))

   (star (name Aldebaran) (spectral K)
         (magnitude -1) (distance 68))

   (star (name Spica) (spectral B)
         (magnitude -3) (distance 300))

   (star (name Antares) (spectral M)
         (magnitude -4) (distance 250))

   (star (name Pollux) (spectral K)
         (magnitude 1) (distance 35))

   (star (name Deneb) (spectral A)
         (magnitude -7) (distance 1630))

   ; Search: spectral class A and magnitude 1
   (query (spectral A) (magnitude 1))
)

; ============================================
; USER-DEFINED FUNCTIONS
; ============================================

; Function 1: Search by spectral class
(deffunction find-by-spectral (?class)

   (printout t crlf
      "STARS WITH SPECTRAL CLASS " ?class ":" crlf)

   (do-for-all-facts ((?s star))
      (eq ?s:spectral ?class)

      (printout t "Star: " ?s:name
         ", Magnitude: " ?s:magnitude
         ", Distance: " ?s:distance " ly" crlf)
   )
)

; Function 2: Search by absolute magnitude
(deffunction find-by-magnitude (?mag)

   (printout t crlf
      "STARS WITH ABSOLUTE MAGNITUDE " ?mag ":" crlf)

   (do-for-all-facts ((?s star))
      (= ?s:magnitude ?mag)

      (printout t "Star: " ?s:name
         ", Spectral class: " ?s:spectral
         ", Distance: " ?s:distance " ly" crlf)
   )
)

; Function 3: Search by both parameters
(deffunction find-by-both (?class ?mag)

   (printout t crlf
      "STARS MATCHING BOTH PARAMETERS:" crlf)

   (do-for-all-facts ((?s star))
      (and
         (eq ?s:spectral ?class)
         (= ?s:magnitude ?mag)
      )

      (printout t "Star: " ?s:name
         ", Spectral class: " ?s:spectral
         ", Magnitude: " ?s:magnitude
         ", Distance from Earth: " ?s:distance " ly" crlf)
   )
)

; ============================================
; RULES
; ============================================

(defrule classify-stars

   (query (spectral ?class)
          (magnitude ?mag))

   =>

   (printout t crlf
      "==================================" crlf
      "       STAR CLASSIFICATION       " crlf
      "==================================" crlf)

   (find-by-spectral ?class)

   (find-by-magnitude ?mag)

   (find-by-both ?class ?mag)

   (printout t crlf
      "SEARCH COMPLETED." crlf)
)
