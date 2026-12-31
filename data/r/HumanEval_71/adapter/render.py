def render(case, args, expected) -> str:
    values = [L.float(float(v)) for v in args]
    values.append(L.float(float(expected)))
    return "check(" + ", ".join([str(case)] + values) + ")"
