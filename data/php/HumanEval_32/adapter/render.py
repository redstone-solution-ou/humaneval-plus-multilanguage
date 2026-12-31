def render(case, args, expected) -> str:
    xs = "[" + ", ".join(L.int(v) for v in args[0]) + "]"
    return f"test_check({L.int(case)}, {xs}, {L.float(expected)})"
