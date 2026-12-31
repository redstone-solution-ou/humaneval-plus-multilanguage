def render(case, args, expected):
    items = args[0]
    if items and all(isinstance(v, bool) for v in items):
        elem, same, enc = "Bool", "(==)", L.bool
    elif items and all(isinstance(v, str) for v in items):
        elem, same, enc = "String", "(==)", L.str
    elif any(isinstance(v, float) for v in items):
        elem, same, enc = "Double", "close", L.double
    else:
        elem, same, enc = "Integer", "(==)", L.int

    def lst(values):
        return "([" + ", ".join(enc(v) for v in values) + "] :: [" + elem + "])"

    return f"check {case} {same} {lst(items)} {lst(expected)}"
