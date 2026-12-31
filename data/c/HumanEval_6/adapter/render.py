def render(case, args, expected):
    items = L.array("int64_t", [L.int(x) for x in expected])
    return f"test_check({case}, {L.str(args[0])}, {items}, {len(expected)})"
