def render(case, args, expected):
    params = ", ".join(L.int(a) for a in args)
    result = ", ".join(L.int(e) for e in expected)
    return f"test_check({case}, {params}, {{{result}}})"
