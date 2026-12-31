def render(case, args, expected) -> str:
    numbers = L.vector("Int64", [L.int(x) for x in args[0]])
    result = "(" + ", ".join(L.int(x) for x in expected) + ")"
    return f"check({case}, {numbers}, {result})"
