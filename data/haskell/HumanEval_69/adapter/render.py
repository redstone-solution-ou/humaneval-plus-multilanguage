def render(case, args, expected) -> str:
    xs = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    return f"check {case} {xs} ({L.int(expected)})"
