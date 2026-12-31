def render(case, args, expected):
    def number(value):
        if isinstance(value, float):
            return L.double(value)
        return L.int(value)

    q, w = args
    items = " ".join(number(x) for x in q)
    return "(check {} [{}] {} {})".format(case, items, L.int(w), L.bool(expected))
