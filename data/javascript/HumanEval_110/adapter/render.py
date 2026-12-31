def render(case, args, expected) -> str:
    lst1, lst2 = args

    def int_list(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    return "check(" + ", ".join([
        L.int(case),
        int_list(lst1),
        int_list(lst2),
        L.str(expected),
    ]) + ")"
