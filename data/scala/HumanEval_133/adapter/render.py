def render(case, args, expected):
    numbers = "List[Double](" + ", ".join(L.double(x) for x in args[0]) + ")"
    return f"check({case}, {numbers}, {L.long(expected)})"
