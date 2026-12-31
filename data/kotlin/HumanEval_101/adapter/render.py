def render(case, args, expected):
    s = L.str(args[0])
    if expected:
        words = "listOf(" + ", ".join(L.str(w) for w in expected) + ")"
    else:
        words = "emptyList<String>()"
    return f"check({case}, {s}, {words})"
