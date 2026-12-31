def render(case, args, expected) -> str:
    numbers = ", ".join(L.double(x) for x in args[0])
    return f"Test.Check({case}, new double[] {{ {numbers} }}, {L.double(expected)})"
