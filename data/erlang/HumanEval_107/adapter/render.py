def render(case, args, expected):
    n = L.int(args[0])
    want = "{" + ", ".join(L.int(v) for v in expected) + "}"
    return f"check({L.int(case)}, {n}, {want})"
