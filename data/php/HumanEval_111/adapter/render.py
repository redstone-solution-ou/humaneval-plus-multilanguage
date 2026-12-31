def render(case, args, expected) -> str:
    items = ", ".join(L.str(k) + " => " + L.int(v) for k, v in expected.items())
    return "test_check(" + L.int(case) + ", " + L.str(args[0]) + ", [" + items + "])"
