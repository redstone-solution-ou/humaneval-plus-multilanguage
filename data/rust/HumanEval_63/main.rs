#![allow(unused, dead_code)]
mod solution;
#[allow(unused_imports)]
use solution::*;

fn check(c: usize, n: i64, expected: i128) {
    let got = fibfib(n);
    assert_eq!(got, expected, "case {c}:");
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn chunk_0000() {
        check(0, 2, 1i128);
        println!("ok 0 HEP_OK_TOKEN");
        check(1, 1, 0i128);
        println!("ok 1 HEP_OK_TOKEN");
        check(2, 5, 4i128);
        println!("ok 2 HEP_OK_TOKEN");
        check(3, 8, 24i128);
        println!("ok 3 HEP_OK_TOKEN");
        check(4, 10, 81i128);
        println!("ok 4 HEP_OK_TOKEN");
        check(5, 12, 274i128);
        println!("ok 5 HEP_OK_TOKEN");
        check(6, 14, 927i128);
        println!("ok 6 HEP_OK_TOKEN");
        check(7, 20, 35890i128);
        println!("ok 7 HEP_OK_TOKEN");
        check(8, 0, 0i128);
        println!("ok 8 HEP_OK_TOKEN");
        check(9, 15, 1705i128);
        println!("ok 9 HEP_OK_TOKEN");
        check(10, 23, 223317i128);
        println!("ok 10 HEP_OK_TOKEN");
        check(11, 21, 66012i128);
        println!("ok 11 HEP_OK_TOKEN");
        check(12, 25, 755476i128);
        println!("ok 12 HEP_OK_TOKEN");
        check(13, 13, 504i128);
        println!("ok 13 HEP_OK_TOKEN");
        check(14, 19, 19513i128);
        println!("ok 14 HEP_OK_TOKEN");
        check(15, 57, 222332455004452i128);
        println!("ok 15 HEP_OK_TOKEN");
        check(16, 22, 121415i128);
        println!("ok 16 HEP_OK_TOKEN");
        check(17, 24, 410744i128);
        println!("ok 17 HEP_OK_TOKEN");
        check(18, 56, 120879712950776i128);
        println!("ok 18 HEP_OK_TOKEN");
        check(19, 18, 10609i128);
        println!("ok 19 HEP_OK_TOKEN");
        check(20, 0, 0i128);
        println!("ok 20 HEP_OK_TOKEN");
        check(21, 1, 0i128);
        println!("ok 21 HEP_OK_TOKEN");
        check(22, 58, 408933139743937i128);
        println!("ok 22 HEP_OK_TOKEN");
        check(23, 11, 149i128);
        println!("ok 23 HEP_OK_TOKEN");
        check(24, 26, 1389537i128);
        println!("ok 24 HEP_OK_TOKEN");
        check(25, 60, 1383410902447554i128);
        println!("ok 25 HEP_OK_TOKEN");
        check(26, 4, 2i128);
        println!("ok 26 HEP_OK_TOKEN");
        check(27, 59, 752145307699165i128);
        println!("ok 27 HEP_OK_TOKEN");
        check(28, 16, 3136i128);
        println!("ok 28 HEP_OK_TOKEN");
        check(29, 27, 2555757i128);
        println!("ok 29 HEP_OK_TOKEN");
        check(30, 28, 4700770i128);
        println!("ok 30 HEP_OK_TOKEN");
        check(31, 3, 1i128);
        println!("ok 31 HEP_OK_TOKEN");
        check(32, 17, 5768i128);
        println!("ok 32 HEP_OK_TOKEN");
        check(33, 61, 2544489349890656i128);
        println!("ok 33 HEP_OK_TOKEN");
        check(34, 62, 4680045560037375i128);
        println!("ok 34 HEP_OK_TOKEN");
        check(35, 29, 8646064i128);
        println!("ok 35 HEP_OK_TOKEN");
        check(36, 30, 15902591i128);
        println!("ok 36 HEP_OK_TOKEN");
        check(37, 31, 29249425i128);
        println!("ok 37 HEP_OK_TOKEN");
        check(38, 32, 53798080i128);
        println!("ok 38 HEP_OK_TOKEN");
        check(39, 48, 922906855808i128);
        println!("ok 39 HEP_OK_TOKEN");
        check(40, 47, 501774317241i128);
        println!("ok 40 HEP_OK_TOKEN");
        check(41, 46, 272809183135i128);
        println!("ok 41 HEP_OK_TOKEN");
        check(42, 55, 65720971788709i128);
        println!("ok 42 HEP_OK_TOKEN");
        check(43, 49, 1697490356184i128);
        println!("ok 43 HEP_OK_TOKEN");
        check(44, 50, 3122171529233i128);
        println!("ok 44 HEP_OK_TOKEN");
        check(45, 51, 5742568741225i128);
        println!("ok 45 HEP_OK_TOKEN");
        check(46, 52, 10562230626642i128);
        println!("ok 46 HEP_OK_TOKEN");
        check(47, 53, 19426970897100i128);
        println!("ok 47 HEP_OK_TOKEN");
        check(48, 54, 35731770264967i128);
        println!("ok 48 HEP_OK_TOKEN");
        check(49, 33, 98950096i128);
        println!("ok 49 HEP_OK_TOKEN");
    }

    #[test]
    fn chunk_0001() {
        check(50, 73, 3814116544533214284i128);
        println!("ok 50 HEP_OK_TOKEN");
        check(51, 34, 181997601i128);
        println!("ok 51 HEP_OK_TOKEN");
        check(52, 63, 8607945812375585i128);
        println!("ok 52 HEP_OK_TOKEN");
        check(53, 45, 148323355432i128);
        println!("ok 53 HEP_OK_TOKEN");
        check(54, 72, 2073693258389777176i128);
        println!("ok 54 HEP_OK_TOKEN");
        check(55, 98, 15762679542071167858843489i128);
        println!("ok 55 HEP_OK_TOKEN");
        check(56, 100, 53324762928098149064722658i128);
        println!("ok 56 HEP_OK_TOKEN");
        check(57, 97, 8569995677610263592944752i128);
        println!("ok 57 HEP_OK_TOKEN");
        check(58, 71, 1127444240280152749i128);
        println!("ok 58 HEP_OK_TOKEN");
        check(59, 43, 43844049029i128);
        println!("ok 59 HEP_OK_TOKEN");
        check(60, 9, 44i128);
        println!("ok 60 HEP_OK_TOKEN");
        check(61, 35, 334745777i128);
        println!("ok 61 HEP_OK_TOKEN");
        check(62, 44, 80641778674i128);
        println!("ok 62 HEP_OK_TOKEN");
        check(63, 99, 28992087708416717612934417i128);
        println!("ok 63 HEP_OK_TOKEN");
        check(64, 102, 180396380815100901214157639i128);
        println!("ok 64 HEP_OK_TOKEN");
    }
}

fn main() {}
