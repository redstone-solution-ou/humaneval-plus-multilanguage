def render(case, args, expected) -> str:
    n = L.int(args[0])
    items = L.array("int64_t", [L.int(x) for x in expected])
    return f"test_check({case}, {n}, {items}, {len(expected)})"
