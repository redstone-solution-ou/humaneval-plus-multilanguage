def render(case, args, expected) -> str:
    class_name, extensions = args
    words = ["check", str(case), L.str(expected), L.str(class_name)]
    words.extend(L.str(ext) for ext in extensions)
    return " ".join(words)
