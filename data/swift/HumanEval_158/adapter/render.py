def render(case, args, expected) -> str:
    words = "[" + ", ".join(L.str(word) for word in args[0]) + "]"
    return f"check({L.int(case)}, {words}, {L.str(expected)})"
