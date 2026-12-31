#![allow(unused, dead_code)]
mod solution;
#[allow(unused_imports)]
use solution::*;

fn check(c: usize, n: i64, expected: i128) {
    let got = special_factorial(n);
    assert_eq!(got, expected, "case {c}:");
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn chunk_0000() {
        check(0, 4, 288i128);
        println!("ok 0 HEP_OK_TOKEN");
        check(1, 5, 34560i128);
        println!("ok 1 HEP_OK_TOKEN");
        check(2, 7, 125411328000i128);
        println!("ok 2 HEP_OK_TOKEN");
        check(3, 1, 1i128);
        println!("ok 3 HEP_OK_TOKEN");
        check(4, 2, 2i128);
        println!("ok 4 HEP_OK_TOKEN");
        check(5, 3, 12i128);
        println!("ok 5 HEP_OK_TOKEN");
        check(6, 6, 24883200i128);
        println!("ok 6 HEP_OK_TOKEN");
        check(7, 8, 5056584744960000i128);
        println!("ok 7 HEP_OK_TOKEN");
        check(8, 10, 6658606584104736522240000000i128);
        println!("ok 8 HEP_OK_TOKEN");
        check(14, 11, 265790267296391946810949632000000000i128);
        println!("ok 14 HEP_OK_TOKEN");
        check(17, 9, 1834933472251084800000i128);
        println!("ok 17 HEP_OK_TOKEN");
    }
}

fn main() {}
