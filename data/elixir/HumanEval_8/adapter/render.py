def render(case, args, expected) -> str:
    numbers = "[" + ", ".join(L.int(int(n)) for n in args[0]) + "]"
    result = "{" + ", ".join(L.int(int(v)) for v in expected) + "}"
    return f"check({L.int(case)}, {numbers}, {result})"
