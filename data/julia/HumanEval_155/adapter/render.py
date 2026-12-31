def render(case, args, expected) -> str:
    num = L.bigint(args[0])
    result = "(" + ", ".join(L.int(value) for value in expected) + ")"
    return f"check({case}, {num}, {result})"
