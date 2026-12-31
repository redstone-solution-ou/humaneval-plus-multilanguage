def render(case, args, expected) -> str:
    def value(v):
        if v is None:
            return "(Object) " + L.null()
        if isinstance(v, bool):
            return L.bool(v)
        if isinstance(v, int):
            return L.long(v)
        if isinstance(v, float):
            return L.double(v)
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, (list, tuple)):
            return "Arrays.<Object>asList(" + ", ".join(value(x) for x in v) + ")"
        if isinstance(v, dict):
            parts = []
            for k, x in v.items():
                parts.append(value(k))
                parts.append(value(x))
            return "mapOf(" + ", ".join(parts) + ")"
        raise TypeError("unsupported value type: " + type(v).__name__)

    result = "List.<Long>of(" + ", ".join(L.long(x) for x in expected) + ")"
    return "check(" + str(case) + ", " + value(args[0]) + ", " + result + ")"
