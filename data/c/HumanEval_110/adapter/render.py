def render(case, args, expected):
    lst1, lst2 = args
    parts = [str(case)]
    for lst in (lst1, lst2):
        parts.append(L.array("int64_t", [L.int(x) for x in lst]))
        parts.append(str(len(lst)))
    parts.append(L.str(expected))
    return "test_check(" + ", ".join(parts) + ")"
