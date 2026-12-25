(defunc factorial (n) (
    (if (<= n 1) (
        (set result 1)
    )
    (else (
        (set result (* n (factorial (- n 1))))
    )))

    result
))

(set number (input))
(set answer (factorial number))

(print_smart answer)