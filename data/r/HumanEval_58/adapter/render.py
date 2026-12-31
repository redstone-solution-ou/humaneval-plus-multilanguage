def render(case, args, expected) -> str:
    def vec(values):
        if len(values) == 0:
            return "numeric(0)"
        return "c(" + ", ".join(L.num(v) for v in values) + ")"

    l1, l2 = args
    return f"check({L.int(case)}, {vec(l1)}, {vec(l2)}, {vec(expected)})"
