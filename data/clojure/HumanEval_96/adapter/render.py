def render(case, args, expected):
    # The vector is quoted so that the compiler emits it as a single constant,
    # which keeps the bytecode of the long lists small.
    items = " ".join(L.int(x) for x in expected)
    return "(check " + L.int(case) + " " + L.int(args[0]) + " '[" + items + "])"
