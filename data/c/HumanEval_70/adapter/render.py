def render(case, args, expected):
    lst = args[0]
    lst_c = L.array("int64_t", [L.int(x) for x in lst])
    expected_c = L.array("int64_t", [L.int(x) for x in expected])
    return f"test_check({case}, {lst_c}, {len(lst)}, {expected_c}, {len(expected)})"
