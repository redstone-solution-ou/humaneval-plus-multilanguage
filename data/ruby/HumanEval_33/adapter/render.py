def render(case, args, expected) -> str:
    def lit(v):
        if v is None:
            return L.nil()
        if isinstance(v, (list, tuple)):
            return "[" + ", ".join(lit(x) for x in v) + "]"
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, float):
            return L.float(v)
        # The types have no bool: a bool is the integer 0 or 1.
        return L.int(int(v))

    return "check(" + ", ".join([L.int(case), lit(args[0]), lit(expected)]) + ")"
