def render(case, args, expected) -> str:
    lst = L.array("const char *", [L.str(s) for s in args[0]])
    return f"test_check({case}, {lst}, {L.str(expected)})"
