def render(case, args, expected):
    nums = args[0]
    if nums:
        vector = "c(" + ", ".join(L.num(v) for v in nums) + ")"
    else:
        vector = "numeric(0)"
    return f"check({L.int(case)}, {vector}, {L.num(expected)})"
