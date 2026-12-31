def render(case, args, expected) -> str:
    def int_list(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    def nested(rows):
        return "[" + ", ".join(int_list(row) for row in rows) + "]"

    lst, x = args
    return f"check({case}, {nested(lst)}, {L.int(x)}, {nested(expected)})"
