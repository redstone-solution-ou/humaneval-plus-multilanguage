def render(case, args, expected) -> str:
    n = L.int(args[0])
    exp = "[" + ", ".join(L.int(x) for x in expected) + "]"
    return f"check({L.int(case)}, {n}, {exp})"
