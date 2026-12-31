def render(case, args, expected) -> str:
    items = ", ".join(L.bigint(v) for v in expected)
    return f"Check({case}, {L.long(args[0])}, new List<BigInteger> {{ {items} }})"
