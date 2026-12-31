def render(case, args, expected) -> str:
    num = L.num(args[0])
    want = "c(" + ", ".join(L.int(v) for v in expected) + ")"
    return f"check({L.int(case)}, {num}, {want})"
