def render(case, args, expected) -> str:
    def lit(value):
        if value is None:
            return L.null()
        if isinstance(value, bool):
            return L.bool(value)
        if isinstance(value, int):
            return L.bigint(value)
        if isinstance(value, float):
            return L.float(value)
        if isinstance(value, str):
            return L.str(value)
        if isinstance(value, (list, tuple)):
            return "[" + ", ".join(lit(item) for item in value) + "]"
        if isinstance(value, dict):
            if all(isinstance(key, str) for key in value):
                return "{" + ", ".join(
                    "[" + L.str(key) + "]: " + lit(item) for key, item in value.items()
                ) + "}"
            return "new Map([" + ", ".join(
                "[" + lit(key) + ", " + lit(item) + "]" for key, item in value.items()
            ) + "])"
        raise TypeError("unsupported value: %r" % (value,))

    return "check(" + ", ".join([L.int(case), lit(args[0]), lit(expected)]) + ")"
