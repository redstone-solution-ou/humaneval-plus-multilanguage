def render(case, args, expected):
    def arr(values):
        items = [L.int(v) for v in values]
        return L.array("int64_t", items) + ", " + L.int(len(items))

    return "test_check(" + str(case) + ", " + arr(args[0]) + ", " + arr(expected) + ")"
