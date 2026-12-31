def render(case, args, expected) -> str:
    grades = ", ".join(L.double(x) for x in args[0])
    letters = ", ".join(L.str(s) for s in expected)
    return (
        "Check(" + str(case)
        + ", new List<double> { " + grades + " }"
        + ", new List<string> { " + letters + " })"
    )
