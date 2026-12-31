def render(case, args, expected) -> str:
    s = L.str(args[0])
    want = "[" + ", ".join(L.str(w) for w in expected) + "]"
    return f"check({L.int(case)}, {s}, {want})"
