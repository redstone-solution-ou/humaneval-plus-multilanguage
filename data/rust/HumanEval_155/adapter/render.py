def render(case, args, expected) -> str:
    num = L.int(args[0])
    even, odd = expected
    return f"check({case}, {num}, ({L.int(even)}, {L.int(odd)}))"
