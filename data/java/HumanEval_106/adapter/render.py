def render(case, args, expected) -> str:
    items = ", ".join(L.bigint(x) for x in expected)
    return f"check({L.int(case)}, {L.long(args[0])}, List.<BigInteger>of({items}))"
