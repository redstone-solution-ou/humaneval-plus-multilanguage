def render(case, args, expected) -> str:
    number, need, remaining = args
    total, left = expected
    return (
        f"check({L.int(case)}, {L.long(number)}, {L.long(need)}, {L.long(remaining)}, "
        f"({L.long(total)}, {L.long(left)}))"
    )
