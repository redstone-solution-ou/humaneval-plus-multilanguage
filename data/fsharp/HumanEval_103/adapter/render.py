def render(case, args, expected) -> str:
    n, m = args
    if isinstance(expected, str):
        want = "(" + L.some(L.str(expected)) + ")"
    elif expected == -1:
        # The Python problem writes "no result" as -1; the F# signature writes it as None.
        want = L.none()
    else:
        raise ValueError(f"unexpected result: {expected!r}")
    return f"check {case} {L.int64(n)} {L.int64(m)} {want}"
