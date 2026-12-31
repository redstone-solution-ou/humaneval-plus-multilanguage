def render(case, args, expected) -> str:
    numbers = "[" + ", ".join(L.float(x) for x in args[0]) + "]"
    result = "{" + ", ".join(L.float(x) for x in expected) + "}"
    return f"check({L.int(case)}, {numbers}, {result})"
