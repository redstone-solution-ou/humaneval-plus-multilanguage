def render(case, args, expected) -> str:
    def strings(values):
        return "[]string{" + ", ".join(L.str(v) for v in values) + "}"

    lst1, lst2 = args
    parts = ["t", L.int(case), strings(lst1), strings(lst2), strings(expected)]
    return "check(" + ", ".join(parts) + ")"
