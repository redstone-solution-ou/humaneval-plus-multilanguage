def render(case, args, expected) -> str:
    a, h = args
    return "check(" + ", ".join([
        L.int(case),
        L.double(a),
        L.double(h),
        L.double(expected),
    ]) + ")"
