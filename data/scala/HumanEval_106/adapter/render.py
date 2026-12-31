def render(case, args, expected) -> str:
    items = ", ".join(L.bigint(v) for v in expected)
    return f"check({L.int(case)}, {L.int(args[0])}, List[BigInt]({items}))"
