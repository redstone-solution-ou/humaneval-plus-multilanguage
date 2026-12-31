def render(case, args, expected):
    nums = args[0]
    if nums:
        vector = "c(" + ", ".join(L.num(x) for x in nums) + ")"
    else:
        vector = "numeric(0)"
    return "check(" + L.int(case) + ", " + vector + ", " + L.num(expected) + ")"
