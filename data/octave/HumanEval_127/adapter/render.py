def render(case, args, expected) -> str:
    interval1, interval2 = args
    first = L.row([L.num(x) for x in interval1])
    second = L.row([L.num(x) for x in interval2])
    return f"check({case}, {first}, {second}, {L.str(expected)})"
