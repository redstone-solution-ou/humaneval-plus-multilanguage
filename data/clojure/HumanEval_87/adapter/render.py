def render(case, args, expected) -> str:
    def number(v):
        return L.double(v) if isinstance(v, float) else L.int(v)

    def numbers(values):
        return "[" + " ".join(number(v) for v in values) + "]"

    def nested(rows):
        return "[" + " ".join(numbers(row) for row in rows) + "]"

    lst, x = args
    return "(check {} {} {} {})".format(
        case, nested(lst), L.int(x), nested(expected)
    )
