def render(case, args, expected):
    def value(v):
        if isinstance(v, str):
            return "(StrValue (" + L.str(v) + "))"
        if isinstance(v, float):
            return "(FloatValue (" + L.double(v) + "))"
        return "(IntValue (" + L.int(v) + "))"

    if expected is None:
        want = L.nothing()
    else:
        want = L.just(value(expected))
    return "check %d %s %s (%s)" % (case, value(args[0]), value(args[1]), want)
