def render(case, args, expected):
    arr = args[0]
    if arr:
        arr_code = "c(" + ", ".join(L.num(x) for x in arr) + ")"
    else:
        arr_code = "numeric(0)"
    if expected:
        expected_code = "c(" + ", ".join(L.str(s) for s in expected) + ")"
    else:
        expected_code = "character(0)"
    return f"check({L.int(case)}, {arr_code}, {expected_code})"
