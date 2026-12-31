#![allow(unused, dead_code)]
mod solution;
#[allow(unused_imports)]
use solution::*;

fn check(c: usize, n: i64, expected: i128) {
    let got = starts_one_ends(n);
    assert_eq!(got, expected, "case {c}: got {got}, expected {expected}");
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn chunk_0000() {
        check(0, 1, 1i128);
        println!("ok 0 HEP_OK_TOKEN");
        check(1, 2, 18i128);
        println!("ok 1 HEP_OK_TOKEN");
        check(2, 3, 180i128);
        println!("ok 2 HEP_OK_TOKEN");
        check(3, 4, 1800i128);
        println!("ok 3 HEP_OK_TOKEN");
        check(4, 5, 18000i128);
        println!("ok 4 HEP_OK_TOKEN");
        check(5, 6, 180000i128);
        println!("ok 5 HEP_OK_TOKEN");
        check(6, 10, 1800000000i128);
        println!("ok 6 HEP_OK_TOKEN");
        check(7, 12, 180000000000i128);
        println!("ok 7 HEP_OK_TOKEN");
        check(8, 15, 180000000000000i128);
        println!("ok 8 HEP_OK_TOKEN");
        check(9, 20, 18000000000000000000i128);
        println!("ok 9 HEP_OK_TOKEN");
        check(10, 30, 180000000000000000000000000000i128);
        println!("ok 10 HEP_OK_TOKEN");
        check(11, 8, 18000000i128);
        println!("ok 11 HEP_OK_TOKEN");
        check(12, 25, 1800000000000000000000000i128);
        println!("ok 12 HEP_OK_TOKEN");
        check(15, 29, 18000000000000000000000000000i128);
        println!("ok 15 HEP_OK_TOKEN");
        check(16, 14, 18000000000000i128);
        println!("ok 16 HEP_OK_TOKEN");
        check(17, 26, 18000000000000000000000000i128);
        println!("ok 17 HEP_OK_TOKEN");
        check(18, 19, 1800000000000000000i128);
        println!("ok 18 HEP_OK_TOKEN");
        check(19, 13, 1800000000000i128);
        println!("ok 19 HEP_OK_TOKEN");
        check(20, 9, 180000000i128);
        println!("ok 20 HEP_OK_TOKEN");
        check(22, 28, 1800000000000000000000000000i128);
        println!("ok 22 HEP_OK_TOKEN");
        check(23, 21, 180000000000000000000i128);
        println!("ok 23 HEP_OK_TOKEN");
        check(24, 24, 180000000000000000000000i128);
        println!("ok 24 HEP_OK_TOKEN");
        check(25, 7, 1800000i128);
        println!("ok 25 HEP_OK_TOKEN");
        check(28, 16, 1800000000000000i128);
        println!("ok 28 HEP_OK_TOKEN");
        check(30, 17, 18000000000000000i128);
        println!("ok 30 HEP_OK_TOKEN");
        check(31, 22, 1800000000000000000000i128);
        println!("ok 31 HEP_OK_TOKEN");
        check(33, 11, 18000000000i128);
        println!("ok 33 HEP_OK_TOKEN");
        check(74, 23, 18000000000000000000000i128);
        println!("ok 74 HEP_OK_TOKEN");
        check(100, 35, 18000000000000000000000000000000000i128);
        println!("ok 100 HEP_OK_TOKEN");
        check(103, 34, 1800000000000000000000000000000000i128);
        println!("ok 103 HEP_OK_TOKEN");
        check(105, 38, 18000000000000000000000000000000000000i128);
        println!("ok 105 HEP_OK_TOKEN");
    }
}

fn main() {}
