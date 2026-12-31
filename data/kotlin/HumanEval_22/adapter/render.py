def render(case, args, expected) -> str:
    def value(v):
        if v is None:
            return L.null()
        if isinstance(v, bool):
            return L.bool(v)
        if isinstance(v, int):
            return L.bigint(v)
        if isinstance(v, float):
            return L.double(v)
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, (list, tuple)):
            return "listOf<Any?>(" + ", ".join(value(x) for x in v) + ")"
        if isinstance(v, dict):
            items = ", ".join(
                "Pair(" + value(k) + ", " + value(x) + ")" for k, x in v.items()
            )
            return "mapOf<Any?, Any?>(" + items + ")"
        raise TypeError("unsupported value type: " + type(v).__name__)

    result = "listOf<BigInteger>(" + ", ".join(L.bigint(x) for x in expected) + ")"
    return "check(" + str(case) + ", " + value(args[0]) + ", " + result + ")"
