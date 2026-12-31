def render(case, args, expected) -> str:
    n = args[0]
    items = ", ".join(L.bigint(x) for x in expected)
    return f"check({L.int(case)}, {L.bigint(n)}, listOf<BigInteger>({items}))"
