def render(case, args, expected) -> str:
    def number(v):
        if isinstance(v, float):
            return L.float(v)
        return L.int(int(v))

    def array(values):
        return "[" + ", ".join(number(v) for v in values) + "]"

    approx = any(isinstance(v, float) for v in expected)
    return "check(%s, %s, %s, %s)" % (
        L.int(case),
        array(args[0]),
        array(expected),
        L.bool(approx),
    )
