def render(case, args, expected) -> str:
    def any_list(items):
        return "std::vector<std::any>{" + ", ".join(any_value(x) for x in items) + "}"

    def any_dict(d):
        if all(isinstance(k, str) for k in d):
            pair = "std::pair<const std::string, std::any>"
            items = ", ".join(
                pair + "(" + L.str(k) + ", " + any_value(v) + ")" for k, v in d.items()
            )
            return "std::map<std::string, std::any>{" + items + "}"
        pair = "std::pair<std::any, std::any>"
        items = ", ".join(
            pair + "(" + any_value(k) + ", " + any_value(v) + ")" for k, v in d.items()
        )
        return "std::vector<" + pair + ">{" + items + "}"

    def any_value(x):
        if x is None:
            return "std::any{}"
        if isinstance(x, bool):
            return "std::any(" + L.bool(x) + ")"
        if isinstance(x, int):
            return "std::any(std::int64_t{" + L.int(x) + "})"
        if isinstance(x, float):
            return "std::any(" + L.double(x) + ")"
        if isinstance(x, str):
            return "std::any(" + L.str(x) + ")"
        if isinstance(x, (list, tuple)):
            return "std::any(" + any_list(x) + ")"
        if isinstance(x, dict):
            return "std::any(" + any_dict(x) + ")"
        raise TypeError("unsupported value type: " + type(x).__name__)

    want = "std::vector<std::int64_t>{" + ", ".join(L.int(x) for x in expected) + "}"
    return "test_check(" + str(case) + ", " + any_list(args[0]) + ", " + want + ")"
