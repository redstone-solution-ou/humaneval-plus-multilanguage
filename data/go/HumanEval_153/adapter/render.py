def render(case, args, expected):
    class_name, extensions = args
    items = ", ".join(L.str(e) for e in extensions)
    return "check(t, %s, %s, []string{%s}, %s)" % (
        L.int(case),
        L.str(class_name),
        items,
        L.str(expected),
    )
