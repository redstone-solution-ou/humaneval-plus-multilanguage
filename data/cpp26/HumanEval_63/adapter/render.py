def render(case, args, expected):
    n = L.int(int(args[0]))
    want = L.str(str(int(expected)))
    return f"test_check({case}, {n}, {want})"
