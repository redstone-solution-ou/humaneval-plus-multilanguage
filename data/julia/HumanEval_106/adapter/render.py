def render(case, args, expected) -> str:
    n = L.int(args[0])
    want = L.vector("BigInt", [L.bigint(x) for x in expected])
    return f"check({case}, {n}, {want})"
