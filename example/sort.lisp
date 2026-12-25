(set numbers (array 64))
(set count 0)

# Считываем числа до нулевого терминатора.
(do
    ((number (input) (input)))
    ((== number 0))
    (if (< count 64)
        (progn
            (aset numbers count number)
            (set count (+ count 1))
        )
    )
)

# Сортировка пузырьком.
(do
    ((i 0 (+ i 1)))
    ((>= i count))
    (do
        ((j 0 (+ j 1)))
        ((>= (+ j 1) (- count i)))
        (set left (aget numbers j))
        (set right (aget numbers (+ j 1)))

        (if (> left right)
            (progn
                (aset numbers j right)
                (aset numbers (+ j 1) left)
            )
        )
    )
)

# print_smart системная функция в compiler/system.lisp.
(do
    ((i 0 (+ i 1)))
    ((>= i count))
    (print_smart (aget numbers i))
)