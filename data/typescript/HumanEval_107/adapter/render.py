def render(case, args, expected) -> str:
    n = L.int(args[0])
    result = "[" + ", ".join(L.int(v) for v in expected) + "]"
    return f"check({L.int(case)}, {n}, {result})"
