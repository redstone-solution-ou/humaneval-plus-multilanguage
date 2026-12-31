def render(case, args, expected):
    n, m = args
    # The Python problem returns -1 for "no average"; in OCaml this is None.
    if isinstance(expected, str):
        want = "(" + L.some(L.str(expected)) + ")"
    elif expected == -1:
        want = L.none()
    else:
        raise ValueError("unexpected result: %r" % (expected,))
    return "check %d (%s) (%s) %s" % (case, L.int(n), L.int(m), want)
