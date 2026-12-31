let check (c: int) (words: string list) (expected: string) : unit =
    let result = findMax words
    if result <> expected then
        failwithf "case %d: findMax returned %A, expected %A" c result expected
