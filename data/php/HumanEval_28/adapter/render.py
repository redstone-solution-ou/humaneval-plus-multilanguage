def render(case, args, expected) -> str:
    strings = "[" + ", ".join(L.str(s) for s in args[0]) + "]"
    return f"test_check({L.int(case)}, {strings}, {L.str(expected)})"
