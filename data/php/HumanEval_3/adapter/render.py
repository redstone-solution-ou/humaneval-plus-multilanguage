def render(case, args, expected) -> str:
    operations = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    return f"test_check({L.int(case)}, {operations}, {L.bool(expected)})"
