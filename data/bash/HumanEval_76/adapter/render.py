def render(case, args, expected) -> str:
    x, n = args
    want = "true" if expected else "false"
    return f"check {case} {want} {L.int(x)} {L.int(n)}"
