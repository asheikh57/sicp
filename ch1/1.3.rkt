#lang sicp
(define (sum-of-squares a b)
    (+ (* a a) (* b b))
)

(define (sum-of-largest-two-squares a b c)
   (cond ((and (< c a) (< c b)) (sum-of-squares a b))
         ((and (< b a) (< b c)) (sum-of-squares a c))
         (else (sum-of-squares b c))
   )
)

(display (sum-of-largest-two-squares 1 2 3))
(newline)

(display (sum-of-largest-two-squares 2 1 3))
(newline)

(display (sum-of-largest-two-squares 3 2 1))
(newline)

(display (sum-of-largest-two-squares 1 3 2))
(newline)

(display (sum-of-largest-two-squares 4 3 2))
(newline)