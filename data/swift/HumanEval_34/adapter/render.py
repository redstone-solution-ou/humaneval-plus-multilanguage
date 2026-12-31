def render(case, args, expected) -> str:
    values = list(args[0]) + list(expected)
    if any(isinstance(v, str) for v in values):
        name, encode = "String", L.str
    elif any(isinstance(v, float) for v in values):
        name, encode = "Double", L.double
    else:
        name, encode = "Int", L.int

    def array(items):
        return "[" + ", ".join(encode(v) for v in items) + "] as [" + name + "]"

    return "check(" + str(case) + ", " + array(args[0]) + ", " + array(expected) + ")"
