def render(case, args, expected):
    def value(v):
        if v is None:
            return "(value_t){.kind = VALUE_NONE}"
        if isinstance(v, str):
            return "(value_t){.kind = VALUE_STRING, .as.s = " + L.str(v) + "}"
        if isinstance(v, float):
            return "(value_t){.kind = VALUE_FLOAT, .as.d = " + L.double(v) + "}"
        return "(value_t){.kind = VALUE_INT, .as.i = " + L.int(v) + "}"

    a, b = args
    return "test_check(%d, %s, %s, %s)" % (case, value(a), value(b), value(expected))
