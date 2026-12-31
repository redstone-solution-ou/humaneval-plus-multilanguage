def render(case, args, expected) -> str:
    s = L.str(args[0])
    words = L.cell([L.str(word) for word in expected])
    return f"check({L.num(case)}, {s}, {words})"
