
; ============================================
; LABORATORY WORK 5
; VARIANT 4
; TASK 4 - GEOMETRIC FIGURES
; ============================================

; Pi constant
(defglobal ?*pi* = 3.14159265)

; Variables for totals
(defglobal ?*area-total* = 0)
(defglobal ?*perimeter-total* = 0)

; ============================================
; TEMPLATES
; ============================================

(deftemplate square
   (slot id)
   (slot side-length)
)

(deftemplate rectangle
   (slot id)
   (slot width)
   (slot height)
)

(deftemplate circle
   (slot id)
   (slot radius)
)

; ============================================
; INITIAL FACTS
; ============================================

(deffacts test-8-8

   (square (id A) (side-length 3))

   (square (id B) (side-length 5))

   (rectangle (id C) (width 5) (height 7))

   (circle (id D) (radius 2))

   (circle (id E) (radius 6))
)

; ============================================
; RULE FOR CALCULATING TOTAL AREA
; ============================================

(defrule calculate-total-area

   (calculate-area)

   =>

   (bind ?*area-total* 0)

   ; Area of squares
   (do-for-all-facts ((?f square)) TRUE
      (bind ?*area-total*
         (+ ?*area-total*
            (* ?f:side-length ?f:side-length))
      )
   )

   ; Area of rectangles
   (do-for-all-facts ((?f rectangle)) TRUE
      (bind ?*area-total*
         (+ ?*area-total*
            (* ?f:width ?f:height))
      )
   )

   ; Area of circles
   (do-for-all-facts ((?f circle)) TRUE
      (bind ?*area-total*
         (+ ?*area-total*
            (* ?*pi* ?f:radius ?f:radius))
      )
   )

   (printout t crlf
      "TOTAL AREA = " ?*area-total* crlf)
)

; ============================================
; RULE FOR CALCULATING TOTAL PERIMETER
; ============================================

(defrule calculate-total-perimeter

   (calculate-perimeter)

   =>

   (bind ?*perimeter-total* 0)

   ; Perimeter of squares
   (do-for-all-facts ((?f square)) TRUE
      (bind ?*perimeter-total*
         (+ ?*perimeter-total*
            (* 4 ?f:side-length))
      )
   )

   ; Perimeter of rectangles
   (do-for-all-facts ((?f rectangle)) TRUE
      (bind ?*perimeter-total*
         (+ ?*perimeter-total*
            (* 2 (+ ?f:width ?f:height)))
      )
   )

   ; Circumference of circles
   (do-for-all-facts ((?f circle)) TRUE
      (bind ?*perimeter-total*
         (+ ?*perimeter-total*
            (* 2 ?*pi* ?f:radius))
      )
   )

   (printout t crlf
      "TOTAL PERIMETER = " ?*perimeter-total* crlf)
)
