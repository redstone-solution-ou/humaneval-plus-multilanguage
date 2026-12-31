def render(case, args, expected) -> str:
    l = args[0]
    items = L.array("double", [L.double(x) for x in l])
    want = L.array("double", [L.double(x) for x in expected])
    return f"test_check({case}, {items}, {len(l)}, {want}, {len(expected)})"
