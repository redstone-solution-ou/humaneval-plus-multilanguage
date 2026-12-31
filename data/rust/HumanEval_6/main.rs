#![allow(unused, dead_code)]
mod solution;
#[allow(unused_imports)]
use solution::*;

fn check(c: usize, paren_string: &str, expected: Vec<i64>) {
    let got = parse_nested_parens(paren_string);
    assert_eq!(got, expected, "case {c}:");
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn chunk_0000() {
        check(0, "(()()) ((())) () ((())()())", vec![2, 3, 1, 3]);
        println!("ok 0 HEP_OK_TOKEN");
        check(1, "() (()) ((())) (((())))", vec![1, 2, 3, 4]);
        println!("ok 1 HEP_OK_TOKEN");
        check(2, "(()(())((())))", vec![4]);
        println!("ok 2 HEP_OK_TOKEN");
        check(3, "", vec![]);
        println!("ok 3 HEP_OK_TOKEN");
        check(4, "((()))", vec![3]);
        println!("ok 4 HEP_OK_TOKEN");
        check(5, "(())(()())", vec![2]);
        println!("ok 5 HEP_OK_TOKEN");
        check(6, "(())(()(()))((()()))", vec![3]);
        println!("ok 6 HEP_OK_TOKEN");
        check(7, "(()()(((())))(()(())))()", vec![5]);
        println!("ok 7 HEP_OK_TOKEN");
        check(8, "()((()))", vec![3]);
        println!("ok 8 HEP_OK_TOKEN");
        check(9, "(())", vec![2]);
        println!("ok 9 HEP_OK_TOKEN");
        check(10, "()()()", vec![1]);
        println!("ok 10 HEP_OK_TOKEN");
        check(11, "()(())", vec![2]);
        println!("ok 11 HEP_OK_TOKEN");
        check(12, "(((())(()(()))((()()))))(()(()))((()()))", vec![5]);
        println!("ok 12 HEP_OK_TOKEN");
        check(13, "(()()(()(())((()()(((())))(()(())))())(((()))))(()(())))()", vec![8]);
        println!("ok 13 HEP_OK_TOKEN");
        check(14, "((()(())(()(()))((()()))))", vec![5]);
        println!("ok 14 HEP_OK_TOKEN");
        check(15, "(()()(((())))(()(())(((())(()(()))((()()))))(()(()))((()()))))()", vec![7]);
        println!("ok 15 HEP_OK_TOKEN");
        check(16, "((()()(((())))(()(())))())((()()))", vec![6]);
        println!("ok 16 HEP_OK_TOKEN");
        check(17, "(()()(((())((()()(((())))(()(())))())(((()))))(()(()))))()", vec![9]);
        println!("ok 17 HEP_OK_TOKEN");
        check(18, "()(()()(((())))(()(())(((())(()(()))((()()))))(()(()))((()()))))()((()))", vec![7]);
        println!("ok 18 HEP_OK_TOKEN");
        check(19, "((()(())((()(()))((()())))))", vec![6]);
        println!("ok 19 HEP_OK_TOKEN");
        check(20, "((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))", vec![11]);
        println!("ok 20 HEP_OK_TOKEN");
        check(21, "((((((())(())))())((()()()(()(((()(()))))))))()(((())(()(()))((()()()))()))((()))()(()))()", vec![10]);
        println!("ok 21 HEP_OK_TOKEN");
        check(22, "()()()()()()", vec![1]);
        println!("ok 22 HEP_OK_TOKEN");
        check(23, "((((((()))(()()((()))))(()))))", vec![8]);
        println!("ok 23 HEP_OK_TOKEN");
        check(24, "(((())))", vec![4]);
        println!("ok 24 HEP_OK_TOKEN");
        check(25, "((()())()())", vec![3]);
        println!("ok 25 HEP_OK_TOKEN");
        check(26, "()()()()()", vec![1]);
        println!("ok 26 HEP_OK_TOKEN");
        check(27, "((((())()))()(()))(())", vec![5]);
        println!("ok 27 HEP_OK_TOKEN");
        check(28, "((())()()()((((())(())))))", vec![6]);
        println!("ok 28 HEP_OK_TOKEN");
        check(29, "(((((((()()()((()))(())()((()))((()())(())))))))()())()())", vec![10]);
        println!("ok 29 HEP_OK_TOKEN");
        check(30, "((((())())))(())(())", vec![5]);
        println!("ok 30 HEP_OK_TOKEN");
        check(31, "()(((())))", vec![4]);
        println!("ok 31 HEP_OK_TOKEN");
        check(32, "(((((((())))))))", vec![8]);
        println!("ok 32 HEP_OK_TOKEN");
        check(33, "(((((()(((()))))(()))()()())(())))()(())(())", vec![9]);
        println!("ok 33 HEP_OK_TOKEN");
        check(34, "((())())()()", vec![3]);
        println!("ok 34 HEP_OK_TOKEN");
        check(35, "((())()()((((())(())))))", vec![6]);
        println!("ok 35 HEP_OK_TOKEN");
        check(36, "(()(())()())", vec![3]);
        println!("ok 36 HEP_OK_TOKEN");
        check(37, "((((())(())))()()())((()))(())", vec![5]);
        println!("ok 37 HEP_OK_TOKEN");
        check(38, "((()))()()()", vec![3]);
        println!("ok 38 HEP_OK_TOKEN");
        check(39, "((((())())))(())", vec![5]);
        println!("ok 39 HEP_OK_TOKEN");
        check(40, "(((((((((((((((())))))))))))))))", vec![16]);
        println!("ok 40 HEP_OK_TOKEN");
        check(41, "((((((((((((())()()()))()))))(()))(())))))", vec![13]);
        println!("ok 41 HEP_OK_TOKEN");
        check(42, "(((((((())((((())(())))))))())))()", vec![11]);
        println!("ok 42 HEP_OK_TOKEN");
        check(43, "((((())((())))()(())))", vec![6]);
        println!("ok 43 HEP_OK_TOKEN");
        check(44, "((((((((((()))))))((()))()))))", vec![11]);
        println!("ok 44 HEP_OK_TOKEN");
        check(45, "(()(())())", vec![3]);
        println!("ok 45 HEP_OK_TOKEN");
        check(46, "()", vec![1]);
        println!("ok 46 HEP_OK_TOKEN");
        check(47, "((((((((((())))))))((()))((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((())))))))))))", vec![22]);
        println!("ok 47 HEP_OK_TOKEN");
        check(48, "((((((((()(()))))))(((()))()))))", vec![10]);
        println!("ok 48 HEP_OK_TOKEN");
        check(49, "((((((((((((((()))))))((()))()))))))))", vec![15]);
        println!("ok 49 HEP_OK_TOKEN");
    }

    #[test]
    fn chunk_0001() {
        check(50, "((((((((((((((()))))))((()))())((((((((()(()))))))(((()))())))))))))))", vec![17]);
        println!("ok 50 HEP_OK_TOKEN");
        check(51, "((((())())(((((((())((((())(()))))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((()))))))))(())(())", vec![19]);
        println!("ok 51 HEP_OK_TOKEN");
        check(52, "((((())((()))())(())))", vec![6]);
        println!("ok 52 HEP_OK_TOKEN");
        check(53, "((())()())", vec![3]);
        println!("ok 53 HEP_OK_TOKEN");
        check(54, "()()()()()((((((((((()))))))((()))()))))()", vec![11]);
        println!("ok 54 HEP_OK_TOKEN");
        check(55, "((((((((((())))))((()))))(()))))", vec![11]);
        println!("ok 55 HEP_OK_TOKEN");
        check(56, "((((((((((())))))))((()))((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((()))))((()(((((((())))))))))())))))()((((())))))))))))", vec![22]);
        println!("ok 56 HEP_OK_TOKEN");
        check(57, "((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()(((((())))))))))))", vec![12]);
        println!("ok 57 HEP_OK_TOKEN");
        check(58, "(((((()()()((()))(())()((()))())))))(()((((((((((()))))))((())))))))", vec![12]);
        println!("ok 58 HEP_OK_TOKEN");
        check(59, "((((((()))(()()((())))))))", vec![8]);
        println!("ok 59 HEP_OK_TOKEN");
        check(60, "(((((((()))))(()))))", vec![8]);
        println!("ok 60 HEP_OK_TOKEN");
        check(61, "()()()()", vec![1]);
        println!("ok 61 HEP_OK_TOKEN");
        check(62, "(((((()()()((()))(())()((()))((()())((((((()))(()()((()))))(()))))(())))))))", vec![14]);
        println!("ok 62 HEP_OK_TOKEN");
        check(63, "((((((()))(()()((())(((((()()()((()))(())()((()))((()())(())))))))))))))", vec![14]);
        println!("ok 63 HEP_OK_TOKEN");
        check(64, "(((())((((((()(()))))))((((((((((((()))))))((())(()))())))((()))))))((()))))", vec![16]);
        println!("ok 64 HEP_OK_TOKEN");
        check(65, "((((((((()(())))()))(((())))()))))", vec![10]);
        println!("ok 65 HEP_OK_TOKEN");
        check(66, "((((((((((()))))))((()))())))((())()()))", vec![11]);
        println!("ok 66 HEP_OK_TOKEN");
        check(67, "(((((((())((((())(())))(((()()((())((()))(()(((((()))()())))))))((((())))((()((((((())))))))))())))))())((((()))))))", vec![18]);
        println!("ok 67 HEP_OK_TOKEN");
        check(68, "(((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((()))))))((((())())))(())(())((((((((()))))))((())))())))((())()()))", vec![20]);
        println!("ok 68 HEP_OK_TOKEN");
    }
}

fn main() {}
