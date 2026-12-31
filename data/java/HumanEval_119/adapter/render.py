def render(case, args, expected) -> str:
    parts = "List.of(" + ", ".join(L.str(s) for s in args[0]) + ")"
    return f"check({L.int(case)}, {parts}, {L.str(expected)})"
