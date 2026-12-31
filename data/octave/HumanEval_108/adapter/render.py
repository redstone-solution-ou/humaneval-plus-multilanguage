def render(case, args, expected) -> str:
    arr = L.row([L.num(x) for x in args[0]])
    return "check(%s, %s, %s)" % (L.num(case), arr, L.num(expected))
