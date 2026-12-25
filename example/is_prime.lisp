(set n (input))
(set result 1)

(if (< n 1)
    (set result -1)
    (if (== n 1)
        (set result 0)
        (progn
            (set i 2)

            (while (<= i (/ n i)) (
                (if (== (% n i) 0)
                    (progn
                        (set result 0)
                        (set i n)
                    )
                    (set i (+ i 1))
                )
            ))
        )
    )
)

(print_smart result)