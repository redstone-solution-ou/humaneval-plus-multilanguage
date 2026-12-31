def render(case, args, expected) -> str:
    n = L.int(int(args[0]))
    want = L.int(int(expected))
    return f"test_check({case}, {n}, {want})"
