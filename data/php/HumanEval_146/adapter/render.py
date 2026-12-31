def render(case, args, expected):
    nums = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    return f"test_check({L.int(case)}, {nums}, {L.int(expected)})"
