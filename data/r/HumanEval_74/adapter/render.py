def render(case, args, expected) -> str:
    def strs(items):
        if not items:
            return "character(0)"
        return "c(" + ", ".join(L.str(s) for s in items) + ")"

    lst1, lst2 = args
    return "check(" + ", ".join(
        [L.int(case), strs(lst1), strs(lst2), strs(expected)]
    ) + ")"
