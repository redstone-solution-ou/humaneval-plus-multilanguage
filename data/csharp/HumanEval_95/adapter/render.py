def render(case, args, expected) -> str:
    def scalar(value):
        if value is None:
            return L.null()
        if isinstance(value, bool):
            return L.bool(value)
        if isinstance(value, int):
            return L.long(value)
        if isinstance(value, float):
            return L.double(value)
        if isinstance(value, str):
            return L.str(value)
        raise TypeError("unsupported value type: " + type(value).__name__)

    items = ", ".join(
        "[" + scalar(key) + "] = " + scalar(value) for key, value in args[0].items()
    )
    dictionary = "new Dictionary<object, object> { " + items + " }"
    return "Test.Check(" + str(case) + ", " + dictionary + ", " + L.bool(expected) + ")"
