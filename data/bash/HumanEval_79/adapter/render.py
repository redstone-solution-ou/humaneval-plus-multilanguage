def render(case, args, expected) -> str:
    # The argument can exceed 64 bits, so it is written as a word of decimal digits.
    return f"check {case} {L.str(str(args[0]))} {L.str(expected)}"
