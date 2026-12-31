def render(case, args, expected) -> str:
    if isinstance(expected, (list, tuple)):
        exp = "[" + ", ".join(L.str(word) for word in expected) + "]"
    else:
        exp = L.int(expected)
    return "test_check(" + ", ".join([L.int(case), L.str(args[0]), exp]) + ")"
