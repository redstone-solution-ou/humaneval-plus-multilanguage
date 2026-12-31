def render(case, args, expected) -> str:
    arr = args[0]
    arr_c = L.array("int64_t", [L.int(x) for x in arr])
    exp_c = L.array("int64_t", [L.int(x) for x in expected])
    return f"test_check({case}, {arr_c}, {len(arr)}, {exp_c}, {len(expected)})"
