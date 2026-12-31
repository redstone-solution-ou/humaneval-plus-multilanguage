def render(case, args, expected) -> str:
    arr = "[" + ", ".join(L.int(v) for v in args[0]) + "]"
    exp = "[" + ", ".join(L.str(s) for s in expected) + "]"
    return f"check({case}, {arr}, {exp})"
