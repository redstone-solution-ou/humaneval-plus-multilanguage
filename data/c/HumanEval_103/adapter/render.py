def render(case, args, expected) -> str:
    n, m = args
    # The C function returns NULL where the Python function returns -1.
    want = L.str(expected) if isinstance(expected, str) else L.null()
    return f"test_check({case}, {L.int(n)}, {L.int(m)}, {want})"
