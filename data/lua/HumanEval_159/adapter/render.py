def render(case, args, expected) -> str:
    number, need, remaining = args
    items = ", ".join(L.int(x) for x in expected)
    return "check(%s, %s, %s, %s, {%s})" % (
        L.int(case),
        L.int(number),
        L.int(need),
        L.int(remaining),
        items,
    )
