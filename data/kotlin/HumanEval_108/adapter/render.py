def render(case, args, expected) -> str:
    numbers = "listOf<BigInteger>(" + ", ".join(L.bigint(x) for x in args[0]) + ")"
    return f"check({L.int(case)}, {numbers}, {L.long(expected)})"
