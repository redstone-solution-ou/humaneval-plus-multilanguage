def render(case, args, expected) -> str:
    want = L.nullopt() if expected is None else L.str(expected)
    return f"test_check({case}, {L.str(args[0])}, {want})"
