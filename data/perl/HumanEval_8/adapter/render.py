def render(case, args, expected) -> str:
    numbers = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    result = "[" + ", ".join(L.int(x) for x in expected) + "]"
    return f"check({case}, {numbers}, {result})"
