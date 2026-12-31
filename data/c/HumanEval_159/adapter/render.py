def render(case, args, expected):
    params = ", ".join(L.int(a) for a in args)
    fields = ", ".join(L.int(v) for v in expected)
    return f"test_check({case}, {params}, (eat_result_t){{{fields}}})"
