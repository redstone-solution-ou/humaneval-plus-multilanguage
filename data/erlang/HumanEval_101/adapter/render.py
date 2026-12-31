def render(case, args, expected):
    words = ", ".join(L.str(word) for word in expected)
    return f"check({L.int(case)}, {L.str(args[0])}, [{words}])"
