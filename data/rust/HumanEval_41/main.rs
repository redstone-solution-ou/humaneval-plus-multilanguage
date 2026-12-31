#![allow(unused, dead_code)]
mod solution;
#[allow(unused_imports)]
use solution::*;

fn check(c: usize, n: i64, expected: i64) {
    let got = car_race_collision(n);
    assert_eq!(got, expected, "case {c}:");
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn chunk_0000() {
        check(0, 2, 4);
        println!("ok 0 HEP_OK_TOKEN");
        check(1, 3, 9);
        println!("ok 1 HEP_OK_TOKEN");
        check(2, 4, 16);
        println!("ok 2 HEP_OK_TOKEN");
        check(3, 8, 64);
        println!("ok 3 HEP_OK_TOKEN");
        check(4, 10, 100);
        println!("ok 4 HEP_OK_TOKEN");
        check(5, 5, 25);
        println!("ok 5 HEP_OK_TOKEN");
        check(6, 6, 36);
        println!("ok 6 HEP_OK_TOKEN");
        check(7, 12, 144);
        println!("ok 7 HEP_OK_TOKEN");
        check(8, 15, 225);
        println!("ok 8 HEP_OK_TOKEN");
        check(9, 20, 400);
        println!("ok 9 HEP_OK_TOKEN");
        check(10, 1, 1);
        println!("ok 10 HEP_OK_TOKEN");
        check(11, 25, 625);
        println!("ok 11 HEP_OK_TOKEN");
        check(12, 7, 49);
        println!("ok 12 HEP_OK_TOKEN");
        check(13, 100, 10000);
        println!("ok 13 HEP_OK_TOKEN");
        check(14, 500, 250000);
        println!("ok 14 HEP_OK_TOKEN");
        check(15, 24, 576);
        println!("ok 15 HEP_OK_TOKEN");
        check(16, 101, 10201);
        println!("ok 16 HEP_OK_TOKEN");
        check(17, 14, 196);
        println!("ok 17 HEP_OK_TOKEN");
        check(18, 99, 9801);
        println!("ok 18 HEP_OK_TOKEN");
        check(19, 23, 529);
        println!("ok 19 HEP_OK_TOKEN");
        check(20, 19, 361);
        println!("ok 20 HEP_OK_TOKEN");
        check(21, 47, 2209);
        println!("ok 21 HEP_OK_TOKEN");
        check(22, 48, 2304);
        println!("ok 22 HEP_OK_TOKEN");
        check(23, 46, 2116);
        println!("ok 23 HEP_OK_TOKEN");
        check(24, 26, 676);
        println!("ok 24 HEP_OK_TOKEN");
        check(25, 499, 249001);
        println!("ok 25 HEP_OK_TOKEN");
        check(26, 27, 729);
        println!("ok 26 HEP_OK_TOKEN");
        check(27, 98, 9604);
        println!("ok 27 HEP_OK_TOKEN");
        check(28, 28, 784);
        println!("ok 28 HEP_OK_TOKEN");
        check(29, 18, 324);
        println!("ok 29 HEP_OK_TOKEN");
        check(30, 45, 2025);
        println!("ok 30 HEP_OK_TOKEN");
        check(31, 498, 248004);
        println!("ok 31 HEP_OK_TOKEN");
        check(32, 13, 169);
        println!("ok 32 HEP_OK_TOKEN");
        check(33, 102, 10404);
        println!("ok 33 HEP_OK_TOKEN");
        check(34, 11, 121);
        println!("ok 34 HEP_OK_TOKEN");
        check(35, 17, 289);
        println!("ok 35 HEP_OK_TOKEN");
        check(36, 501, 251001);
        println!("ok 36 HEP_OK_TOKEN");
        check(37, 68, 4624);
        println!("ok 37 HEP_OK_TOKEN");
        check(38, 21, 441);
        println!("ok 38 HEP_OK_TOKEN");
        check(39, 30, 900);
        println!("ok 39 HEP_OK_TOKEN");
        check(40, 10000, 100000000);
        println!("ok 40 HEP_OK_TOKEN");
        check(41, 987654, 975460423716);
        println!("ok 41 HEP_OK_TOKEN");
        check(42, 1000, 1000000);
        println!("ok 42 HEP_OK_TOKEN");
        check(43, 1002, 1004004);
        println!("ok 43 HEP_OK_TOKEN");
        check(44, 97, 9409);
        println!("ok 44 HEP_OK_TOKEN");
        check(45, 9999, 99980001);
        println!("ok 45 HEP_OK_TOKEN");
        check(46, 987653, 975458448409);
        println!("ok 46 HEP_OK_TOKEN");
        check(47, 22, 484);
        println!("ok 47 HEP_OK_TOKEN");
        check(48, 29, 841);
        println!("ok 48 HEP_OK_TOKEN");
        check(49, 10001, 100020001);
        println!("ok 49 HEP_OK_TOKEN");
    }

    #[test]
    fn chunk_0001() {
        check(50, 16, 256);
        println!("ok 50 HEP_OK_TOKEN");
        check(51, 31, 961);
        println!("ok 51 HEP_OK_TOKEN");
        check(52, 9998, 99960004);
        println!("ok 52 HEP_OK_TOKEN");
        check(53, 89, 7921);
        println!("ok 53 HEP_OK_TOKEN");
        check(54, 44, 1936);
        println!("ok 54 HEP_OK_TOKEN");
        check(55, 9997, 99940009);
        println!("ok 55 HEP_OK_TOKEN");
        check(56, 1003, 1006009);
        println!("ok 56 HEP_OK_TOKEN");
        check(57, 83, 6889);
        println!("ok 57 HEP_OK_TOKEN");
        check(58, 43, 1849);
        println!("ok 58 HEP_OK_TOKEN");
        check(59, 84, 7056);
        println!("ok 59 HEP_OK_TOKEN");
        check(60, 100000, 10000000000);
        println!("ok 60 HEP_OK_TOKEN");
        check(61, 1000000000, 1000000000000000000);
        println!("ok 61 HEP_OK_TOKEN");
        check(62, 59, 3481);
        println!("ok 62 HEP_OK_TOKEN");
        check(63, 58, 3364);
        println!("ok 63 HEP_OK_TOKEN");
        check(64, 999, 998001);
        println!("ok 64 HEP_OK_TOKEN");
        check(65, 987652, 975456473104);
        println!("ok 65 HEP_OK_TOKEN");
        check(66, 998, 996004);
        println!("ok 66 HEP_OK_TOKEN");
        check(67, 57, 3249);
        println!("ok 67 HEP_OK_TOKEN");
        check(68, 997, 994009);
        println!("ok 68 HEP_OK_TOKEN");
        check(69, 996, 992016);
        println!("ok 69 HEP_OK_TOKEN");
        check(70, 56, 3136);
        println!("ok 70 HEP_OK_TOKEN");
        check(71, 9, 81);
        println!("ok 71 HEP_OK_TOKEN");
        check(72, 55, 3025);
        println!("ok 72 HEP_OK_TOKEN");
        check(73, 92, 8464);
        println!("ok 73 HEP_OK_TOKEN");
        check(74, 50, 2500);
        println!("ok 74 HEP_OK_TOKEN");
        check(75, 42, 1764);
        println!("ok 75 HEP_OK_TOKEN");
        check(76, 54, 2916);
        println!("ok 76 HEP_OK_TOKEN");
        check(77, 53, 2809);
        println!("ok 77 HEP_OK_TOKEN");
        check(78, 87, 7569);
        println!("ok 78 HEP_OK_TOKEN");
    }
}

fn main() {}
