def render(case, args, expected) -> str:
    def enc(v):
        if v is None:
            return L.undef()
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, float):
            return L.float(v)
        return L.int(v)

    if expected is None:
        kind = "undef"
    elif isinstance(expected, str):
        kind = "str"
    elif isinstance(expected, float):
        kind = "float"
    else:
        kind = "int"
    parts = [L.int(case), enc(args[0]), enc(args[1]), L.str(kind), enc(expected)]
    return "check(" + ", ".join(parts) + ")"
