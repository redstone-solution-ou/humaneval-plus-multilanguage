def render(case, args, expected):
    numbers = ", ".join(L.long(x) for x in args[0])
    return f"Test.Check({case}, [{numbers}], {L.bool(expected)})"
