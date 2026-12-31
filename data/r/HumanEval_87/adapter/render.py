def render(case, args, expected) -> str:
    def vector(values):
        if len(values) == 0:
            return "numeric(0)"
        return "c(" + ", ".join(L.num(v) for v in values) + ")"

    def vectors(rows):
        return "list(" + ", ".join(vector(row) for row in rows) + ")"

    lst, x = args
    return "check(" + ", ".join([str(case), vectors(lst), L.num(x), vectors(expected)]) + ")"
