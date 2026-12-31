def render(case, args, expected) -> str:
    nums = "[" + ", ".join(L.int(int(x)) for x in args[0]) + "]"
    return f"test_check({L.int(case)}, {nums}, {L.int(int(expected))})"
