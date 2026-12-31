def render(case, args, expected) -> str:
    num = L.bigint(args[0])
    counts = "[" + ", ".join(L.int(v) for v in expected) + "]"
    return f"check({case}, {num}, {counts})"
