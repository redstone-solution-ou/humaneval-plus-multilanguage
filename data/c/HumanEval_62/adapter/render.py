def render(case, args, expected) -> str:
    xs = args[0]
    xs_c = L.array("double", [L.double(x) for x in xs])
    expected_c = L.array("double", [L.double(x) for x in expected])
    return f"test_check({case}, {xs_c}, {len(xs)}, {expected_c}, {len(expected)})"
