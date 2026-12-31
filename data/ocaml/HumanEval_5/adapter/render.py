def render(case, args, expected):
    def int_list(values):
        return "[" + "; ".join(L.int(v) for v in values) + "]"

    numbers, delimiter = args
    # Parentheses keep a negative literal from parsing as a subtraction.
    return "check %s %s (%s) %s" % (
        L.int(case),
        int_list(numbers),
        L.int(delimiter),
        int_list(expected),
    )
