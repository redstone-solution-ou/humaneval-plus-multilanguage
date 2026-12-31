def render(case, args, expected) -> str:
    values = [L.double(v) for v in args] + [L.double(expected)]
    return f"Test.Check({case}, {', '.join(values)})"
