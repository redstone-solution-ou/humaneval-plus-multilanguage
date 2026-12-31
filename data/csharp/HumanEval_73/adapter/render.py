def render(case, args, expected) -> str:
    arr = ", ".join(L.long(x) for x in args[0])
    return f"Test.Check({case}, [{arr}], {L.long(expected)})"
