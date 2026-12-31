def render(case, args, expected) -> str:
    nums = ", ".join(L.long(x) for x in args[0])
    return f"Test.Check({L.int(case)}, [{nums}], {L.long(expected)})"
