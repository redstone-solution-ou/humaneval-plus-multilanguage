def render(case, args, expected):
    items = ", ".join(L.bigint(x) for x in args[0])
    arr = "new BigInteger[] { " + items + " }"
    return "Check(" + L.int(case) + ", " + arr + ", " + L.long(expected) + ")"
