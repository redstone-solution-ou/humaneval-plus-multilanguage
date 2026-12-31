def render(case, args, expected) -> str:
    operations = args[0]
    if operations:
        vector = "c(" + ", ".join(L.num(x) for x in operations) + ")"
    else:
        vector = "numeric(0)"
    return "check(" + L.int(case) + ", " + vector + ", " + L.bool(expected) + ")"
