def render(case, args, expected) -> str:
    def big_list(values):
        return "[" + ", ".join(L.bigint(v) for v in values) + "]"

    return "check(" + ", ".join([L.int(case), big_list(args[0]), big_list(expected)]) + ")"
