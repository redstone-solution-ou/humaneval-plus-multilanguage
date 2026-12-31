def render(case, args, expected) -> str:
    num = "(" + L.bigint(args[0]) + ")"
    result = "(" + ", ".join(L.int64(value) for value in expected) + ")"
    return "check " + L.int(case) + " " + num + " " + result
