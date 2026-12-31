def render(case, args, expected) -> str:
    n, m = args
    # The Python problem uses the integer -1 for "no result": it is None in Rust.
    if isinstance(expected, str):
        want = "Some(" + L.str(expected) + ")"
    elif expected == -1:
        want = L.none()
    else:
        raise ValueError(f"unexpected result: {expected!r}")
    return f"check({case}, {L.int(n)}, {L.int(m)}, {want})"
