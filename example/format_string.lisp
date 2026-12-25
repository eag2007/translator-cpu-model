(defunc is_digit (c)
    (set result 0)

    (if (>= c 48)
        (if (<= c 57)
            (set result 1)
        )
    )

    result
)

(defunc number_length (n)
    (set length 1)

    (if (< n 0)
        (set length 2)
    )

    (do
        ((n n (/ n 10)))
        ((< n 10))
        (set length (+ length 1))
    )

    (do
        ((n n (/ n 10)))
        ((> n -10))
        (set length (+ length 1))
    )

    length
)

(set fmt (input [10]))

(do
    ((i 0))
    ((== (getchar fmt i) 0))
    (set c (getchar fmt i))

    (if (== c 37)
        (progn
            (set j (+ i 1))
            (set left 0)
            (set width 0)

            (if (== (getchar fmt j) 45)
                (progn
                    (set left 1)
                    (set j (+ j 1))
                )
            )

            (do
                ((j j (+ j 1)))
                ((!= (is_digit (getchar fmt j)) 1))
                (set width (+ (* width 10) (- (getchar fmt j) 48)))
            )

            (if (== (getchar fmt j) 100)
                (progn
                    (set number (input))
                    (set length (number_length number))
                    (set spaces (- width length))

                    (if (== left 0)
                        (repeat spaces (
                            (print_char 32)
                        ))
                    )

                    (print_smart_inline number)

                    (if (== left 1)
                        (repeat spaces (
                            (print_char 32)
                        ))
                    )

                    (set i (+ j 1))
                )
                (progn
                    (print_smart_inline -1)
                    (set i 10)
                )
            )
        )
        (progn
            (print_char c)
            (set i (+ i 1))
        )
    )
)