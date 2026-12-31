let check (c: int) (strings: string list) (prefix: string) (expected: string list) : unit =
    let result = filterByPrefix strings prefix
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
