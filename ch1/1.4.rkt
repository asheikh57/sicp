#lang sicp

(define (a-plus-abs-b a b)
    ((if (> b 0) + -) a b)
)

(display (a-plus-abs-b 1 -2))
(newline)

(display (a-plus-abs-b 1 2))
(newline)

(display (a-plus-abs-b -1 -2))
(newline)

(display (a-plus-abs-b 1 0))
(newline)

(display (a-plus-abs-b 1 -0))
(newline)

;; In writing these tests, it became clear to me that the behavior is essentially selecting between
;; addition and subtraction, in a more functional sense of them being literals or first class
;; citizens
