def render(case, args, expected):
    def value(v):
        if isinstance(v, str):
            return "{.type = VALUE_STRING, .as = {.s = " + L.str(v) + "}}"
        if isinstance(v, float):
            return "{.type = VALUE_DOUBLE, .as = {.d = " + L.double(v) + "}}"
        return "{.type = VALUE_INT, .as = {.i = " + L.int(v) + "}}"

    d = args[0]
    items = ["{.key = " + value(k) + ", .value = " + value(v) + "}" for k, v in d.items()]
    return "test_check(%d, %s, %d, %s)" % (case, L.array("dict_entry", items), len(items), L.bool(expected))
