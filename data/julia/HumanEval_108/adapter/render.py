def render(case, args, expected) -> str:
    arr = L.vector("BigInt", [L.bigint(v) for v in args[0]])
    return f"check({case}, {arr}, {L.int(expected)})"
