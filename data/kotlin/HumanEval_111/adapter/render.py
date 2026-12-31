def render(case, args, expected) -> str:
    text = args[0]
    if expected:
        items = ", ".join(
            "%s to %s" % (L.str(k), L.long(v)) for k, v in expected.items()
        )
        exp = "mapOf(" + items + ")"
    else:
        exp = "emptyMap()"
    return "check(%s, %s, %s)" % (L.int(case), L.str(text), exp)
