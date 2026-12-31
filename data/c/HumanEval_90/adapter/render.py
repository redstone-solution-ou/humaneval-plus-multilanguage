def render(case, args, expected):
    lst = args[0]
    items = L.array("int64_t", [L.int(x) for x in lst])
    found = L.bool(expected is not None)
    value = L.int(0 if expected is None else expected)
    return f"test_check({case}, {items}, {len(lst)}, {found}, {value})"
