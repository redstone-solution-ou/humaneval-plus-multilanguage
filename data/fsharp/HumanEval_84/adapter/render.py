def render(case, args, expected) -> str:
    n = args[0]
    # Parentheses keep a negative literal a single argument.
    return f"check {L.int(case)} ({L.int64(n)}) {L.str(expected)}"
