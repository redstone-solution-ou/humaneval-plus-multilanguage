#![allow(unused, dead_code)]
mod solution;
#[allow(unused_imports)]
use solution::*;

fn check(c: usize, n: i64, expected: i64) {
    let got = prime_fib(n);
    assert_eq!(got, expected, "case {c}:");
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn chunk_0000() {
        check(0, 1, 2);
        println!("ok 0 HEP_OK_TOKEN");
        check(1, 2, 3);
        println!("ok 1 HEP_OK_TOKEN");
        check(2, 3, 5);
        println!("ok 2 HEP_OK_TOKEN");
        check(3, 4, 13);
        println!("ok 3 HEP_OK_TOKEN");
        check(4, 5, 89);
        println!("ok 4 HEP_OK_TOKEN");
        check(5, 6, 233);
        println!("ok 5 HEP_OK_TOKEN");
        check(6, 7, 1597);
        println!("ok 6 HEP_OK_TOKEN");
        check(7, 8, 28657);
        println!("ok 7 HEP_OK_TOKEN");
        check(8, 9, 514229);
        println!("ok 8 HEP_OK_TOKEN");
        check(9, 10, 433494437);
        println!("ok 9 HEP_OK_TOKEN");
        check(10, 11, 2971215073);
        println!("ok 10 HEP_OK_TOKEN");
        check(11, 12, 99194853094755497);
        println!("ok 11 HEP_OK_TOKEN");
    }
}

fn main() {}
