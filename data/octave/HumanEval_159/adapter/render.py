def render(case, args, expected) -> str:
    number, need, remaining = args
    return "check({}, {}, {}, {}, {})".format(
        case,
        L.num(number),
        L.num(need),
        L.num(remaining),
        L.row([L.num(x) for x in expected]),
    )
