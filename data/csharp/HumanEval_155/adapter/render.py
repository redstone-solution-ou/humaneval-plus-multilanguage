def render(case, args, expected) -> str:
    num = L.bigint(args[0])
    even = L.long(expected[0])
    odd = L.long(expected[1])
    return f"Check({case}, {num}, ({even}, {odd}))"
