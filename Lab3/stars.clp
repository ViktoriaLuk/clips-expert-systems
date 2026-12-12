
; ==========================================
; LABORATORY WORK 3
; TASK 2 - VARIANT 4
; CLASSIFICATION OF STARS
; ==========================================

; Опис зірки
(deftemplate star
   (slot name)
   (slot spectral)
   (slot magnitude)
   (slot distance)
)

; Вхідні параметри
(deftemplate query
   (slot spectral)
   (slot magnitude)
)

; База даних зірок
(deffacts stars-database

   (star (name Sirius) (spectral A) (magnitude 1) (distance 8.8))
   (star (name Canopus) (spectral F) (magnitude -3) (distance 98))
   (star (name Arcturus) (spectral K) (magnitude 0) (distance 36))
   (star (name Vega) (spectral A) (magnitude 1) (distance 26))
   (star (name Capella) (spectral G) (magnitude -1) (distance 46))
   (star (name Rigel) (spectral B) (magnitude -7) (distance 880))
   (star (name Procyon) (spectral F) (magnitude 3) (distance 11))
   (star (name Betelgeuse) (spectral M) (magnitude -5) (distance 490))
   (star (name Altair) (spectral A) (magnitude 2) (distance 16))
   (star (name Aldebaran) (spectral K) (magnitude -1) (distance 68))
   (star (name Spica) (spectral B) (magnitude -3) (distance 300))
   (star (name Antares) (spectral M) (magnitude -4) (distance 250))
   (star (name Pollux) (spectral K) (magnitude 1) (distance 35))
   (star (name Deneb) (spectral A) (magnitude -7) (distance 1630))
)

; 1. Пошук за спектральним класом
(defrule search-by-spectral
   (declare (salience 30))
   (query (spectral ?class) (magnitude ?mag))
   (star (name ?name)
         (spectral ?class)
         (magnitude ?m)
         (distance ?d))
   =>
   (printout t
      "Spectral class " ?class ": " ?name crlf)
)

; 2. Пошук за величиною
(defrule search-by-magnitude
   (declare (salience 20))
   (query (spectral ?class) (magnitude ?mag))
   (star (name ?name)
         (spectral ?s)
         (magnitude ?mag)
         (distance ?d))
   =>
   (printout t
      "Magnitude " ?mag ": " ?name crlf)
)

; 3. Пошук за двома параметрами
(defrule search-by-both
   (declare (salience 10))
   (query (spectral ?class) (magnitude ?mag))
   (star (name ?name)
         (spectral ?class)
         (magnitude ?mag)
         (distance ?d))
   =>
   (printout t
      "Matching star: " ?name
      ", spectral class: " ?class
      ", magnitude: " ?mag
      ", distance: " ?d " light years."
      crlf)
)
