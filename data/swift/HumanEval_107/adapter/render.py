def render(case, args, expected):
    n = args[0]
    even, odd = expected
    return (
        "check(" + L.int(case) + ", " + L.int(n)
        + ", (even: " + L.int(even) + ", odd: " + L.int(odd) + "))"
    )
