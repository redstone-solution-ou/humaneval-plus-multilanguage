let check (c: int) (nums: int64 list) (expected: int64) : unit =
    let result = minSubArraySum nums
    if result <> expected then
        failwithf "case %d: minSubArraySum %A returned %d, expected %d" c nums result expected
