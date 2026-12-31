import Foundation

func check(_ c: Int, _ n: Int, _ expected: Int) {
    let result = startsOneEnds(n)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}

func hepChunk0000() {
    check(0, 1, 1)
    print("ok 0 HEP_OK_TOKEN"); fflush(stdout)
    check(1, 2, 18)
    print("ok 1 HEP_OK_TOKEN"); fflush(stdout)
    check(2, 3, 180)
    print("ok 2 HEP_OK_TOKEN"); fflush(stdout)
    check(3, 4, 1800)
    print("ok 3 HEP_OK_TOKEN"); fflush(stdout)
    check(4, 5, 18000)
    print("ok 4 HEP_OK_TOKEN"); fflush(stdout)
    check(5, 6, 180000)
    print("ok 5 HEP_OK_TOKEN"); fflush(stdout)
    check(6, 10, 1800000000)
    print("ok 6 HEP_OK_TOKEN"); fflush(stdout)
    check(7, 12, 180000000000)
    print("ok 7 HEP_OK_TOKEN"); fflush(stdout)
    check(8, 15, 180000000000000)
    print("ok 8 HEP_OK_TOKEN"); fflush(stdout)
    check(11, 8, 18000000)
    print("ok 11 HEP_OK_TOKEN"); fflush(stdout)
    check(16, 14, 18000000000000)
    print("ok 16 HEP_OK_TOKEN"); fflush(stdout)
    check(18, 19, 1800000000000000000)
    print("ok 18 HEP_OK_TOKEN"); fflush(stdout)
    check(19, 13, 1800000000000)
    print("ok 19 HEP_OK_TOKEN"); fflush(stdout)
    check(20, 9, 180000000)
    print("ok 20 HEP_OK_TOKEN"); fflush(stdout)
    check(25, 7, 1800000)
    print("ok 25 HEP_OK_TOKEN"); fflush(stdout)
    check(28, 16, 1800000000000000)
    print("ok 28 HEP_OK_TOKEN"); fflush(stdout)
    check(30, 17, 18000000000000000)
    print("ok 30 HEP_OK_TOKEN"); fflush(stdout)
    check(33, 11, 18000000000)
    print("ok 33 HEP_OK_TOKEN"); fflush(stdout)
}

hepChunk0000()
print("OK")
