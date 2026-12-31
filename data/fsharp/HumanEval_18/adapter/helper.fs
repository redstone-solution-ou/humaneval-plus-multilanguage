let check (c: int) (text: string) (substring: string) (expected: int64) : unit =
    let result = howManyTimes text substring
    if result <> expected then
        failwithf "case %d: howManyTimes %A %A returned %d, expected %d" c text substring result expected
