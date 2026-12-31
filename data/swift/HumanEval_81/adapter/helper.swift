func check(_ c: Int, _ grades: [Double], _ expected: [String]) {
    let result = numericalLetterGrade(grades)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
