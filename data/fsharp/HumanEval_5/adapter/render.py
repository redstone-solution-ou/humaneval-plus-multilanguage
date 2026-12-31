def render(case, args, expected) -> str:
    numbers, delimiter = args

    def int_list(values):
        return L.list([L.int64(v) for v in values])

    # Negative literals are parenthesized so that they parse as arguments.
    return "check %s %s (%s) %s" % (
        L.int(case),
        int_list(numbers),
        L.int64(delimiter),
        int_list(expected),
    )
