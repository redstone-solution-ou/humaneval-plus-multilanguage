def render(case, args, expected) -> str:
    numbers = "[" + ", ".join(L.int(n) for n in args[0]) + "]"
    result = "(" + ", ".join(L.int(n) for n in expected) + ")"
    return f"check({case}, {numbers}, {result})"
