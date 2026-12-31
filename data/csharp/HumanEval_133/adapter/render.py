def render(case, args, expected):
    numbers = ", ".join(L.double(x) for x in args[0])
    return f"Test.Check({case}, [{numbers}], {L.long(expected)})"
