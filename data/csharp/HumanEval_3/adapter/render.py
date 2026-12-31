def render(case, args, expected) -> str:
    operations = ", ".join(L.long(x) for x in args[0])
    return f"Test.Check({L.int(case)}, [{operations}], {L.bool(expected)})"
