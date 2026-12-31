def render(case, args, expected):
    items = list(args[0])
    values = items + list(expected)
    if values and all(isinstance(v, bool) for v in values):
        java_type, encode = "Boolean", L.bool
    elif any(isinstance(v, str) for v in values):
        java_type, encode = "String", L.str
    elif any(isinstance(v, float) for v in values):
        java_type, encode = "Double", L.double
    elif any(not -2**63 <= v < 2**63 for v in values):
        java_type, encode = "BigInteger", L.bigint
    else:
        java_type, encode = "Long", L.long

    def java_list(vs):
        return "List.<" + java_type + ">of(" + ", ".join(encode(v) for v in vs) + ")"

    return "check(" + str(case) + ", " + java_list(items) + ", " + java_list(expected) + ")"
