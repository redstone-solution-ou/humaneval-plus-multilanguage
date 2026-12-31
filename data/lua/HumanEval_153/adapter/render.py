def render(case, args, expected) -> str:
    class_name, extensions = args
    items = ", ".join(L.str(item) for item in extensions)
    return "check(%s, %s, {%s}, %s)" % (
        L.int(case),
        L.str(class_name),
        items,
        L.str(expected),
    )
