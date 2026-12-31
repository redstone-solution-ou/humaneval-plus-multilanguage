def render(case, args, expected) -> str:
    num = L.int(args[0])
    result = "{" + ", ".join(L.int(item) for item in expected) + "}"
    return f"check({L.int(case)}, {num}, {result})"
