def render(case, args, expected):
    n = args[0]
    even, odd = expected
    return f"check({case}, {L.long(n)}, Pair({L.long(even)}, {L.long(odd)}))"
