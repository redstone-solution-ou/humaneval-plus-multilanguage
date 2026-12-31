#![allow(unused, dead_code)]
mod solution;
#[allow(unused_imports)]
use solution::*;

fn check(c: usize, n: i64, expected: i64) {
    let got = fib(n);
    assert_eq!(got, expected, "case {c}:");
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn chunk_0000() {
        check(0, 10, 55);
        println!("ok 0 HEP_OK_TOKEN");
        check(1, 1, 1);
        println!("ok 1 HEP_OK_TOKEN");
        check(2, 8, 21);
        println!("ok 2 HEP_OK_TOKEN");
        check(3, 11, 89);
        println!("ok 3 HEP_OK_TOKEN");
        check(4, 12, 144);
        println!("ok 4 HEP_OK_TOKEN");
        check(5, 0, 0);
        println!("ok 5 HEP_OK_TOKEN");
        check(6, 0, 0);
        println!("ok 6 HEP_OK_TOKEN");
        check(7, 1, 1);
        println!("ok 7 HEP_OK_TOKEN");
        check(8, 16, 987);
        println!("ok 8 HEP_OK_TOKEN");
        check(9, 2, 1);
        println!("ok 9 HEP_OK_TOKEN");
        check(10, 17, 1597);
        println!("ok 10 HEP_OK_TOKEN");
        check(11, 15, 610);
        println!("ok 11 HEP_OK_TOKEN");
        check(12, 14, 377);
        println!("ok 12 HEP_OK_TOKEN");
        check(13, 63, 6557470319842);
        println!("ok 13 HEP_OK_TOKEN");
        check(14, 64, 10610209857723);
        println!("ok 14 HEP_OK_TOKEN");
        check(15, 13, 233);
        println!("ok 15 HEP_OK_TOKEN");
        check(16, 3, 2);
        println!("ok 16 HEP_OK_TOKEN");
        check(17, 71, 308061521170129);
        println!("ok 17 HEP_OK_TOKEN");
        check(18, 72, 498454011879264);
        println!("ok 18 HEP_OK_TOKEN");
        check(19, 70, 190392490709135);
        println!("ok 19 HEP_OK_TOKEN");
        check(20, 35, 9227465);
        println!("ok 20 HEP_OK_TOKEN");
        check(21, 62, 4052739537881);
        println!("ok 21 HEP_OK_TOKEN");
        check(22, 69, 117669030460994);
        println!("ok 22 HEP_OK_TOKEN");
        check(23, 36, 14930352);
        println!("ok 23 HEP_OK_TOKEN");
        check(24, 34, 5702887);
        println!("ok 24 HEP_OK_TOKEN");
        check(25, 61, 2504730781961);
        println!("ok 25 HEP_OK_TOKEN");
        check(26, 67, 44945570212853);
        println!("ok 26 HEP_OK_TOKEN");
        check(27, 4, 3);
        println!("ok 27 HEP_OK_TOKEN");
        check(28, 5, 5);
        println!("ok 28 HEP_OK_TOKEN");
        check(29, 66, 27777890035288);
        println!("ok 29 HEP_OK_TOKEN");
        check(30, 65, 17167680177565);
        println!("ok 30 HEP_OK_TOKEN");
        check(31, 74, 1304969544928657);
        println!("ok 31 HEP_OK_TOKEN");
        check(32, 73, 806515533049393);
        println!("ok 32 HEP_OK_TOKEN");
        check(33, 75, 2111485077978050);
        println!("ok 33 HEP_OK_TOKEN");
        check(34, 44, 701408733);
        println!("ok 34 HEP_OK_TOKEN");
        check(35, 28, 317811);
        println!("ok 35 HEP_OK_TOKEN");
        check(36, 18, 2584);
        println!("ok 36 HEP_OK_TOKEN");
        check(37, 6, 8);
        println!("ok 37 HEP_OK_TOKEN");
        check(38, 45, 1134903170);
        println!("ok 38 HEP_OK_TOKEN");
        check(39, 68, 72723460248141);
        println!("ok 39 HEP_OK_TOKEN");
        check(40, 29, 514229);
        println!("ok 40 HEP_OK_TOKEN");
        check(41, 7, 13);
        println!("ok 41 HEP_OK_TOKEN");
        check(42, 27, 196418);
        println!("ok 42 HEP_OK_TOKEN");
        check(43, 86, 420196140727489673);
        println!("ok 43 HEP_OK_TOKEN");
        check(44, 60, 1548008755920);
        println!("ok 44 HEP_OK_TOKEN");
    }
}

fn main() {}
