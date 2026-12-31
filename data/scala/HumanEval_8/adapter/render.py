def render(case, args, expected) -> str:
    numbers = "List(" + ", ".join(L.long(x) for x in args[0]) + ")"
    result = "(" + ", ".join(L.long(x) for x in expected) + ")"
    return f"check({case}, {numbers}, {result})"
