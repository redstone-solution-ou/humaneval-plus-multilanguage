def render(case, args, expected) -> str:
    lst = "{" + ", ".join(L.str(s) for s in args[0]) + "}"
    return f"check({L.int(case)}, {lst}, {L.str(expected)})"
