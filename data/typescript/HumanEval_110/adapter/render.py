def render(case, args, expected) -> str:
    lst1, lst2 = args

    def ints(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    return "check(" + ", ".join([L.int(case), ints(lst1), ints(lst2), L.str(expected)]) + ")"
