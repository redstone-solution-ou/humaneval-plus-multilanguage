def render(case, args, expected) -> str:
    words = "[" + ", ".join(L.str(w) for w in expected) + "]"
    return f"check({L.int(case)}, {L.str(args[0])}, {words})"
