def render(case, args, expected):
    def render_list(items):
        # A list of only bools holds atoms; a bool among numbers is the integer 0 or 1.
        all_bools = all(isinstance(v, bool) for v in items)

        def scalar(v):
            if isinstance(v, bool):
                return L.bool(v) if all_bools else L.int(int(v))
            if isinstance(v, int):
                return L.int(v)
            if isinstance(v, float):
                return L.float(v)
            if isinstance(v, str):
                return L.str(v)
            raise TypeError("unsupported value: %r" % (v,))

        return "[" + ", ".join(scalar(v) for v in items) + "]"

    return "check(%s, %s, %s)" % (L.int(case), render_list(args[0]), render_list(expected))
