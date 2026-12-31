def render(case, args, expected) -> str:
    numbers, threshold = args
    words = ["check", str(case), "true" if expected else "false"]
    words.extend(L.float(x) for x in numbers)
    words.append(L.float(threshold))
    return " ".join(words)
