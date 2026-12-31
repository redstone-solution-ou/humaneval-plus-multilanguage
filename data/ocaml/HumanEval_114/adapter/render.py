def render(case, args, expected):
    nums = L.array([L.int(x) for x in args[0]])
    return f"check {case} {nums} {L.int(expected)}"
