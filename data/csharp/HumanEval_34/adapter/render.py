def render(case, args, expected):
    items = args[0]
    values = list(items) + list(expected)
    if values and all(isinstance(v, bool) for v in values):
        name, encode = "bool", L.bool
    elif any(isinstance(v, float) for v in values):
        name, encode = "double", L.double
    elif all(-2**63 <= v < 2**63 for v in values):
        name, encode = "long", lambda v: L.long(int(v))
    else:
        name, encode = "System.Numerics.BigInteger", lambda v: L.bigint(int(v))

    def render_list(xs):
        if not xs:
            return "new List<" + name + ">()"
        return "new List<" + name + "> { " + ", ".join(encode(x) for x in xs) + " }"

    return "Check(" + str(case) + ", " + render_list(items) + ", " + render_list(expected) + ")"
