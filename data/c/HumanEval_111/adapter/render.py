def render(case, args, expected):
    letters = L.array("const char *", [L.str(k) for k in expected.keys()])
    counts = L.array("int64_t", [L.int(v) for v in expected.values()])
    return f"test_check({case}, {L.str(args[0])}, {letters}, {counts}, {len(expected)})"
