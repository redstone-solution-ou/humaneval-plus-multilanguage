def render(case, args, expected) -> str:
    lst = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    return f"check({L.int(case)}, {lst}, {L.bool(expected)})"
