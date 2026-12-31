def render(case, args, expected) -> str:
    return f"check {L.int(case)} {L.int64(args[0])} {L.int64(int(expected))}"
