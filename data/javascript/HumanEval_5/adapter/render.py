def render(case, args, expected) -> str:
    def int_list(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    numbers, delimiter = args
    return (
        "check("
        + ", ".join(
            [
                L.int(case),
                int_list(numbers),
                L.int(delimiter),
                int_list(expected),
            ]
        )
        + ")"
    )
