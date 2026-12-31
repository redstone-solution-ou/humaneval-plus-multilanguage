def render(case, args, expected) -> str:
    s = L.str(args[0])
    want = L.vector("String", [L.str(word) for word in expected])
    return f"check({case}, {s}, {want})"
