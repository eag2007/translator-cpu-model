(set n (input))
(set result 1)

(if (< n 1)
    (set result -1)
    (if (== n 1)
        (set result 0)
        (progn
            (do
                ((i 2 (+ i 1)))
                ((> i (/ n i)))
                (if (== (% n i) 0)
                    (progn
                        (set result 0)
                        (set i n)
                    )
                )
            )
        )
    )
)

(print_smart result)