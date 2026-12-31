def render(case, args, expected) -> str:
    arr, k = args
    return "check({}, {}, {}, {})".format(
        L.num(case),
        L.row([L.num(x) for x in arr]),
        L.num(k),
        L.num(expected),
    )
