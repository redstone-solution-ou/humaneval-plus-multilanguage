def render(case, args, expected) -> str:
    # The decimal text is written in chunks, because Python limits
    # str(int) to 4300 digits by default.
    size = 4000
    base = 10 ** size
    sign = "-" if expected < 0 else ""
    rest = abs(int(expected))
    chunks = []
    while rest >= base:
        rest, low = divmod(rest, base)
        chunks.append(str(low).zfill(size))
    chunks.append(str(rest))
    text = sign + "".join(reversed(chunks))
    return "check {} {} {}".format(case, L.int(args[0]), L.str(text))
