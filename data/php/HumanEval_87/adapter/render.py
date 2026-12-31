def render(case, args, expected) -> str:
    def ints(items):
        return "[" + ", ".join(L.int(v) for v in items) + "]"

    def nested(rows):
        return "[" + ", ".join(ints(row) for row in rows) + "]"

    rows, x = args
    return f"test_check({L.int(case)}, {nested(rows)}, {L.int(x)}, {nested(expected)})"
