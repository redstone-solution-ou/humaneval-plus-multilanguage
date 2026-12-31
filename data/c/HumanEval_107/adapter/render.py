def render(case, args, expected):
    n = args[0]
    even, odd = expected
    return f"test_check({case}, {L.int(n)}, {L.int(even)}, {L.int(odd)})"
