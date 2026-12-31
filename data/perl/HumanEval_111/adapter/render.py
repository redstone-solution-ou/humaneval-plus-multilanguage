def render(case, args, expected):
    pairs = ", ".join(L.str(k) + " => " + L.int(v) for k, v in expected.items())
    return "check(" + L.int(case) + ", " + L.str(args[0]) + ", {" + pairs + "})"
