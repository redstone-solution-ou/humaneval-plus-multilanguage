def render(case, args, expected):
    def int_list(values):
        return L.list([L.int(v) for v in values])

    return "check %s %s %s" % (L.int(case), int_list(args[0]), int_list(expected))
