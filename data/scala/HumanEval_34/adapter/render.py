def render(case, args, expected) -> str:
    values = list(args[0]) + list(expected)
    if values and all(isinstance(v, str) for v in values):
        name, encode = "String", L.str
    elif values and all(isinstance(v, bool) for v in values):
        name, encode = "Boolean", L.bool
    elif any(isinstance(v, float) for v in values):
        name, encode = "Double", L.double
    elif all(-2**63 <= v < 2**63 for v in values):
        name, encode = "Long", L.long
    else:
        name, encode = "BigInt", L.bigint

    def render_list(items):
        return "List[" + name + "](" + ", ".join(encode(v) for v in items) + ")"

    return f"check({case}, {render_list(args[0])}, {render_list(expected)})"
