#lang sicp

(define (p) (p))

(define (test x y)
    (if (= x 0)
         0
         y))

(display (test 0 (p)))

;; the key insight here is that normal order is actually lazy evaluation (a la haskell)
;; hence, it will throw infinite recursion because the applicative evaluation will constantly
;; try to substitute (p) for (p) before ever evaluating the if conditional in test
;; Essentially, because normal order explodes things first to get to the conditional
;; it sees the if statement with 0 == 0 and just quits while it's ahead

;; MEANWHILE, applicative on the other hand has (test 0 (p)), but will KEEP SUBSTITUTING (p)
;; for itself ad nauseum