import Foundation

func check(_ c: Int, _ n: Int, _ expected: Int) {
    let result = primeFib(n)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}

func hepChunk0000() {
    check(0, 1, 2)
    print("ok 0 HEP_OK_TOKEN"); fflush(stdout)
    check(1, 2, 3)
    print("ok 1 HEP_OK_TOKEN"); fflush(stdout)
    check(2, 3, 5)
    print("ok 2 HEP_OK_TOKEN"); fflush(stdout)
    check(3, 4, 13)
    print("ok 3 HEP_OK_TOKEN"); fflush(stdout)
    check(4, 5, 89)
    print("ok 4 HEP_OK_TOKEN"); fflush(stdout)
    check(5, 6, 233)
    print("ok 5 HEP_OK_TOKEN"); fflush(stdout)
    check(6, 7, 1597)
    print("ok 6 HEP_OK_TOKEN"); fflush(stdout)
    check(7, 8, 28657)
    print("ok 7 HEP_OK_TOKEN"); fflush(stdout)
    check(8, 9, 514229)
    print("ok 8 HEP_OK_TOKEN"); fflush(stdout)
    check(9, 10, 433494437)
    print("ok 9 HEP_OK_TOKEN"); fflush(stdout)
    check(10, 11, 2971215073)
    print("ok 10 HEP_OK_TOKEN"); fflush(stdout)
    check(11, 12, 99194853094755497)
    print("ok 11 HEP_OK_TOKEN"); fflush(stdout)
}

hepChunk0000()
print("OK")
