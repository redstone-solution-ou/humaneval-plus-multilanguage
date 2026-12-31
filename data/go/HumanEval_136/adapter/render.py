def render(case, args, expected) -> str:
    def opt(value):
        if value is None:
            return L.nil()
        return "checkPtr(" + L.int(value) + ")"

    nums = "[]int{" + ", ".join(L.int(x) for x in args[0]) + "}"
    neg, pos = expected
    return "check(t, " + L.int(case) + ", " + nums + ", " + opt(neg) + ", " + opt(pos) + ")"
