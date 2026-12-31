def render(case, args, expected) -> str:
    arr, k = args
    return "check(%s, %s, %s, %s)" % (
        L.num(case),
        L.row([L.num(x) for x in arr]),
        L.num(k),
        L.row([L.num(x) for x in expected]),
    )
