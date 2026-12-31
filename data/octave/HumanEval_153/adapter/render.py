def render(case, args, expected):
    class_name, extensions = args
    return "check({}, {}, {}, {})".format(
        L.num(case),
        L.str(class_name),
        L.cell([L.str(e) for e in extensions]),
        L.str(expected),
    )
