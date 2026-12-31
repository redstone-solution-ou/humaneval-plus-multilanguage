def render(case, args, expected):
    side, height = args
    return "check({}, {}, {}, {})".format(
        L.int(case), L.double(side), L.double(height), L.double(expected)
    )
