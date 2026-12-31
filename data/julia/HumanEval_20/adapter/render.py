def render(case, args, expected) -> str:
    numbers = L.vector("Float64", [L.float(x) for x in args[0]])
    pair = "(" + ", ".join(L.float(x) for x in expected) + ")"
    return f"check({case}, {numbers}, {pair})"
