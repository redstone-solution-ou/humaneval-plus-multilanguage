def render(case, args, expected) -> str:
    strings = ", ".join(L.str(s) for s in args[0])
    return f"Test.Check({L.int(case)}, [{strings}], {L.str(expected)})"
