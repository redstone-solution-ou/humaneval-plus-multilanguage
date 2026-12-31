def render(case, args, expected):
    if isinstance(expected, (list, tuple)):
        exp = "SplitResult.Words(listOf(" + ", ".join(L.str(s) for s in expected) + "))"
    else:
        exp = "SplitResult.Count(" + L.long(expected) + ")"
    return "check(" + L.int(case) + ", " + L.str(args[0]) + ", " + exp + ")"
