def render(case, args, expected) -> str:
    # A bool stands for the integer 0 or 1 here.
    n = L.int(int(args[0]))
    return f"(check {L.int(case)} {n} {L.int(int(expected))})"
