def render(case, args, expected) -> str:
    lst = args[0]
    lst_c = L.array("const char *", [L.str(s) for s in lst])
    exp_c = L.array("const char *", [L.str(s) for s in expected])
    return f"test_check({case}, {lst_c}, {len(lst)}, {exp_c}, {len(expected)})"
