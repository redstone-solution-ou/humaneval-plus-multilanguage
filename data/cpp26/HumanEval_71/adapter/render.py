def render(case, args, expected):
    values = [L.double(float(v)) for v in args]
    values.append(L.double(float(expected)))
    return "test_check(" + str(case) + ", " + ", ".join(values) + ")"
