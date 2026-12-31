def render(case, args, expected) -> str:
    def doubles(values):
        return "List[Double](" + ", ".join(L.double(v) for v in values) + ")"

    return "check(" + ", ".join([L.int(case), doubles(args[0]), doubles(expected)]) + ")"
