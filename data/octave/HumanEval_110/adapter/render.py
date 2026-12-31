def render(case, args, expected):
    lst1, lst2 = args
    parts = [
        L.num(case),
        L.row([L.num(x) for x in lst1]),
        L.row([L.num(x) for x in lst2]),
        L.str(expected),
    ]
    return "check(" + ", ".join(parts) + ")"
