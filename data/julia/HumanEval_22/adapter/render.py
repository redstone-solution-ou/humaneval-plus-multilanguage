def render(case, args, expected) -> str:
    def integer(v):
        if -(2 ** 63) <= v < 2 ** 63:
            return L.int(v)
        return L.bigint(v)

    def value(v):
        if v is None:
            return L.nothing()
        if isinstance(v, bool):
            return L.bool(v)
        if isinstance(v, int):
            return integer(v)
        if isinstance(v, float):
            return L.float(v)
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, list):
            return "Any[" + ", ".join(value(x) for x in v) + "]"
        if isinstance(v, tuple):
            if len(v) == 1:
                return "(" + value(v[0]) + ",)"
            return "(" + ", ".join(value(x) for x in v) + ")"
        if isinstance(v, dict):
            pairs = ", ".join(value(k) + " => " + value(x) for k, x in v.items())
            return "Dict{Any,Any}(" + pairs + ")"
        raise TypeError("unsupported value: " + repr(v))

    result = "Integer[" + ", ".join(integer(x) for x in expected) + "]"
    return "check(" + str(case) + ", " + value(list(args[0])) + ", " + result + ")"
