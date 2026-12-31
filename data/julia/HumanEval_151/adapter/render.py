def render(case, args, expected) -> str:
    items = [L.float(x) if isinstance(x, float) else L.int(x) for x in args[0]]
    numbers = "Real[" + ", ".join(items) + "]"
    return f"check({case}, {numbers}, {L.int(expected)})"
