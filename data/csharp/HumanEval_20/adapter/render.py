def render(case, args, expected) -> str:
    numbers = ", ".join(L.double(x) for x in args[0])
    pair = ", ".join(L.double(x) for x in expected)
    return f"Check({case}, new double[] {{ {numbers} }}, ({pair}))"
