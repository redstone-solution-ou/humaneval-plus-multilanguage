def render(case, args, expected) -> str:
    xs = args[0]
    items = L.array("int64_t", [L.int(v) for v in xs])
    return f"test_check({case}, {items}, {len(xs)}, {L.double(expected)})"
