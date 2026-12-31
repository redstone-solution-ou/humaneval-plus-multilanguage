def render(case, args, expected):
    def real(v):
        if isinstance(v, str):
            return "(String (%s))" % L.str(v)
        if isinstance(v, float):
            return "(Float (%s))" % L.float(v)
        return "(Int (%s))" % L.int(v)

    a, b = args
    if expected is None:
        result = L.none()
    else:
        result = L.some(real(expected))
    return "check %d %s %s (%s)" % (case, real(a), real(b), result)
