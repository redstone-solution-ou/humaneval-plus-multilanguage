def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return "(number){.kind = NUMBER_FLOAT, .as.f = " + L.double(value) + "}"
        return "(number){.kind = NUMBER_INT, .as.i = " + L.int(value) + "}"

    parts = [str(case)]
    parts.extend(number(value) for value in args)
    parts.append(L.bool(expected))
    return "test_check(" + ", ".join(parts) + ")"
