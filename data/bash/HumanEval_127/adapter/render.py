def render(case, args, expected) -> str:
    interval1, interval2 = args
    words = ["check", L.int(case), L.str(expected)]
    words += [L.int(v) for v in interval1]
    words += [L.int(v) for v in interval2]
    return " ".join(words)
