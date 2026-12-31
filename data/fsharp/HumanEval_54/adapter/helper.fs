let check (c: int) (s0: string) (s1: string) (expected: bool) : unit =
    let result = sameChars s0 s1
    if result <> expected then
        failwithf "case %d: sameChars %A %A returned %b, expected %b" c s0 s1 result expected
