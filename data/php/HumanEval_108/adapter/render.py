def render(case, args, expected) -> str:
    numbers = "[" + ", ".join(L.int(v) for v in args[0]) + "]"
    return f"test_check({L.int(case)}, {numbers}, {L.int(expected)})"
