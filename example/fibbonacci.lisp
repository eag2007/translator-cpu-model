(defunc fib (n) (
    (if (<= n 1) (
        n
    )
    (else (
        (+
            (fib (- n 1))
            (fib (- n 2))
        )
    )))
))

(print_smart (fib 10))