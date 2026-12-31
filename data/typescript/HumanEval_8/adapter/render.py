def render(case, args, expected) -> str:
    numbers = "[" + ", ".join(L.bigint(n) for n in args[0]) + "]"
    result = "[" + ", ".join(L.bigint(n) for n in expected) + "]"
    return f"check({L.int(case)}, {numbers}, {result})"
