def render(case, args, expected) -> str:
    l, t = args
    items = [L.double(x) for x in l]
    return (
        f"test_check({case}, {L.array('double', items)}, {len(l)}, "
        f"{L.double(t)}, {L.bool(expected)})"
    )
