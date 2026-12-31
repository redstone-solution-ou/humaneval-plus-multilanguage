def render(case, args, expected) -> str:
    numbers = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    names = "[" + ", ".join(L.str(s) for s in expected) + "]"
    return f"check({L.int(case)}, {numbers}, {names})"
