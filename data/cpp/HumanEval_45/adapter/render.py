def render(case, args, expected) -> str:
    a, h = args
    return f"test_check({case}, {L.double(a)}, {L.double(h)}, {L.double(expected)})"
