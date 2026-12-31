def render(case, args, expected) -> str:
    def nested(rows):
        return "[" + ", ".join(
            "[" + ", ".join(L.int(v) for v in row) + "]" for row in rows
        ) + "]"

    lst, x = args
    return "check(%d, %s, %s, %s)" % (case, nested(lst), L.int(x), nested(expected))
