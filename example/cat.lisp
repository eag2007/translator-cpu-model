# (set symbol (input))

# (while (!= symbol 0)
#    (print_char symbol)
#    (set symbol (input))
# )

(do
    ((symbol (input) (input)))
    ((== symbol 0))
    (print_char symbol)
)