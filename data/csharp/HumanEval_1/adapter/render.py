def render(case, args, expected) -> str:
    items = ", ".join(L.str(s) for s in expected)
    if items:
        expected_code = "new List<string> { " + items + " }"
    else:
        expected_code = "new List<string>()"
    return f"Test.Check({case}, {L.str(args[0])}, {expected_code})"
