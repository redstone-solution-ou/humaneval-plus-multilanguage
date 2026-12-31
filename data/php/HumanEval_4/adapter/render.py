def render(case, args, expected) -> str:
    numbers = "[" + ", ".join(L.float(x) for x in args[0]) + "]"
    return f"test_check({L.int(case)}, {numbers}, {L.float(expected)})"
