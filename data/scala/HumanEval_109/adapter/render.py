def render(case, args, expected) -> str:
    arr = "Seq[Long](" + ", ".join(L.long(x) for x in args[0]) + ")"
    return "check(" + L.int(case) + ", " + arr + ", " + L.bool(expected) + ")"
