def render(case, args, expected) -> str:
    def int_list(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    def nested(values):
        return "[" + ", ".join(int_list(v) for v in values) + "]"

    rows, x = args
    return f"check({case}, {nested(rows)}, {L.int(x)}, {nested(expected)})"
