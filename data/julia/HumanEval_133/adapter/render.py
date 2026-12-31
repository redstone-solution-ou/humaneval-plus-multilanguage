def render(case, args, expected) -> str:
    (lst,) = args
    items = L.vector("Float64", [L.float(float(x)) for x in lst])
    return f"check({case}, {items}, {L.int(expected)})"
