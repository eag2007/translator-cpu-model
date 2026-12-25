(set x (set y 13))
(print_smart x)

(set x (set y 13))

(set sum (+ (set a 7) (* 2 (set b 3))))

(set maximum
    (if (> x a) (
        x
    )
    (else (
        a
    )))
)

(defunc twice_plus_one (n) (
    (set doubled (* n 2))
    (+ doubled 1)
))

(set nested
    (+ (twice_plus_one a)
       (if (== x y) (
           100
       )
       (else (
           0
       )))
    )
)

(print_string "x, y: ")
(print_smart x)
(print_smart y)

(print_string "a, b, sum: ")
(print_smart a)
(print_smart b)
(print_smart sum)

(print_string "maximum: ")
(print_smart maximum)

(print_string "nested: ")
(print_smart nested)