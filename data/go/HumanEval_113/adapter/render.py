def render(case, args, expected) -> str:
    def strings(values):
        return "[]string{" + ", ".join(L.str(v) for v in values) + "}"

    return f"check(t, {L.int(case)}, {strings(args[0])}, {strings(expected)})"
