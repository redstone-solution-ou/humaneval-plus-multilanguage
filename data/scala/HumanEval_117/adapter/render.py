def render(case, args, expected):
    s, n = args
    words = "List(" + ", ".join(L.str(w) for w in expected) + ")"
    return "check(" + ", ".join([L.int(case), L.str(s), L.long(n), words]) + ")"
