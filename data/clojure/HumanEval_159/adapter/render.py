def render(case, args, expected):
    number, need, remaining = args
    items = " ".join(L.int(x) for x in expected)
    return (
        f"(check {case} {L.int(number)} {L.int(need)} "
        f"{L.int(remaining)} [{items}])"
    )
