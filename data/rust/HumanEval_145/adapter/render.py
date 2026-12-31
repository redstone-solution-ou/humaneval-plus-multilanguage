def render(case, args, expected):
    nums = ", ".join(L.int(x) for x in args[0])
    want = ", ".join(L.int(x) for x in expected)
    return f"check({case}, &[{nums}], &[{want}])"
