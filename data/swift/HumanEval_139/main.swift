import Foundation

func check(_ c: Int, _ n: Int, _ expected: Int) {
    let result = specialFactorial(n)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}

func hepChunk0000() {
    check(0, 4, 288)
    print("ok 0 HEP_OK_TOKEN"); fflush(stdout)
    check(1, 5, 34560)
    print("ok 1 HEP_OK_TOKEN"); fflush(stdout)
    check(2, 7, 125411328000)
    print("ok 2 HEP_OK_TOKEN"); fflush(stdout)
    check(3, 1, 1)
    print("ok 3 HEP_OK_TOKEN"); fflush(stdout)
    check(4, 2, 2)
    print("ok 4 HEP_OK_TOKEN"); fflush(stdout)
    check(5, 3, 12)
    print("ok 5 HEP_OK_TOKEN"); fflush(stdout)
    check(6, 6, 24883200)
    print("ok 6 HEP_OK_TOKEN"); fflush(stdout)
    check(7, 8, 5056584744960000)
    print("ok 7 HEP_OK_TOKEN"); fflush(stdout)
}

hepChunk0000()
print("OK")
