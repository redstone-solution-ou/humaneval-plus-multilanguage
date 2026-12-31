def render(case, args, expected) -> str:
    xs = "[" + "; ".join(L.float(float(v)) for v in args[0]) + "]"
    return f"check {case} {xs} ({L.float(float(expected))})"
