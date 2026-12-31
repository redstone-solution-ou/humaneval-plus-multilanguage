def render(case, args, expected) -> str:
    items = args[0]
    if any(isinstance(x, float) for x in items):
        l = L.vector("Float64", [L.float(x) for x in items])
    else:
        l = L.vector("Int64", [L.int(x) for x in items])
    if isinstance(expected, float):
        e = L.float(expected)
    else:
        e = L.int(expected)
    return f"check({case}, {l}, {e})"
