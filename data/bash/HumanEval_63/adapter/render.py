def render(case, args, expected) -> str:
    # The result can exceed 64 bits, so it is written as a word of its decimal digits.
    return f"check {L.int(case)} {L.int(args[0])} {L.str(str(expected))}"
