let check (c: int) (grades: float list) (expected: string list) : unit =
    let result = numericalLetterGrade grades
    if result <> expected then
        failwithf "case %d: got %A, expected %A" c result expected
