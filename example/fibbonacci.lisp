(defunc fib (n) (
    (if (<= n 1) (
        n
    )
    (else (
        (+
            (funcall fib ((- n 1)))
            (funcall fib ((- n 2)))
        )
    )))
))

(funcall print_smart ((funcall fib (10))))