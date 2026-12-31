def render(case, args, expected) -> str:
    number, need, remaining = args
    items = ", ".join(L.long(value) for value in expected)
    return (
        f"check({L.int(case)}, {L.long(number)}, {L.long(need)}, "
        f"{L.long(remaining)}, listOf<Long>({items}))"
    )
