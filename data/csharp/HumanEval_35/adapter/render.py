def render(case, args, expected) -> str:
    numbers = ", ".join(L.double(v) for v in args[0])
    return f"Test.Check({case}, new List<double> {{ {numbers} }}, {L.double(expected)})"
