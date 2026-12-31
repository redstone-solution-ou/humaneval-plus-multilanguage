def render(case, args, expected):
    numbers, delimiter = args
    return "check(%s, %s, %s, %s)" % (
        L.num(case),
        L.row([L.num(x) for x in numbers]),
        L.num(delimiter),
        L.row([L.num(x) for x in expected]),
    )
