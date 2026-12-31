def render(case, args, expected) -> str:
    def int_list(items):
        return "[" + ", ".join(L.int(x) for x in items) + "]"

    numbers, delimiter = args
    return "check(%s, %s, %s, %s)" % (
        L.int(case),
        int_list(numbers),
        L.int(delimiter),
        int_list(expected),
    )
