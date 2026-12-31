def render(case, args, expected) -> str:
    nums = "[" + ", ".join(L.bigint(int(x)) for x in args[0]) + "]"
    return "check(" + L.int(case) + ", " + nums + ", " + L.bigint(int(expected)) + ")"
