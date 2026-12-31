def render(case, args, expected) -> str:
    number = args[0]
    return f"check {L.int(case)} ({L.bigint(number)}) {L.str(expected)}"
