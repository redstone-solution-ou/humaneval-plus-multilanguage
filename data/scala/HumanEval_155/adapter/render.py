def render(case, args, expected) -> str:
    num = L.bigint(args[0])
    exp = "(" + ", ".join(L.long(v) for v in expected) + ")"
    return "check(" + L.int(case) + ", " + num + ", " + exp + ")"
