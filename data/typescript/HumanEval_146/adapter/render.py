def render(case, args, expected):
    nums = "[" + ", ".join(L.int(n) for n in args[0]) + "]"
    return "check(" + ", ".join([L.int(case), nums, L.int(expected)]) + ")"
