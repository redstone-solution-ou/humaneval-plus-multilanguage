def render(case, args, expected):
    items = ", ".join(L.bigint(x) for x in expected)
    values = "new List<BigInteger> { " + items + " }" if items else "new List<BigInteger>()"
    return f"Test.Check({case}, {L.bigint(args[0])}, {values})"
