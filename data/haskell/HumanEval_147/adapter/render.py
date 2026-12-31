def render(case, args, expected) -> str:
    (n,) = args
    return f"check {L.int(case)} {L.int(n)} {L.int(int(expected))}"
