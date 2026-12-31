let check (c: int) (s: string) (expected: string) : unit =
    let result = decodeCyclic s
    if result <> expected then
        failwithf "case %d: got \"%s\", expected \"%s\"" c result expected
