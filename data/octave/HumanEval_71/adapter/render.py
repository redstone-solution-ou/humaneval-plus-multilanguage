def render(case, args, expected):
    values = [L.float(float(v)) for v in args]
    values.append(L.float(float(expected)))
    return "check(" + ", ".join([L.num(case)] + values) + ")"
