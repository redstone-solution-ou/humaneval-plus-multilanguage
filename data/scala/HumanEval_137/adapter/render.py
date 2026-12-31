def render(case, args, expected):
    def real(value):
        if isinstance(value, str):
            return L.str(value)
        if isinstance(value, float):
            return L.double(value)
        return L.bigint(value)

    a, b = args
    if expected is None:
        want = L.none()
    else:
        want = "Some(" + real(expected) + ")"
    return "check(" + ", ".join([L.int(case), real(a), real(b), want]) + ")"
