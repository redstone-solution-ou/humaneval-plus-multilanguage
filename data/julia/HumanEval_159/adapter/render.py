def render(case, args, expected) -> str:
    number, need, remaining = args
    items = [L.int(v) for v in expected]
    return "check({}, {}, {}, {}, {})".format(
        case,
        L.int(number),
        L.int(need),
        L.int(remaining),
        L.vector("Int64", items),
    )
