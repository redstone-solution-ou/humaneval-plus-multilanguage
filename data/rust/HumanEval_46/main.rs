#![allow(unused, dead_code)]
mod solution;
#[allow(unused_imports)]
use solution::*;

fn check(c: usize, n: i64, expected: i128) {
    let got = fib4(n);
    assert_eq!(got, expected, "case {c}:");
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn chunk_0000() {
        check(0, 5, 4i128);
        println!("ok 0 HEP_OK_TOKEN");
        check(1, 8, 28i128);
        println!("ok 1 HEP_OK_TOKEN");
        check(2, 10, 104i128);
        println!("ok 2 HEP_OK_TOKEN");
        check(3, 12, 386i128);
        println!("ok 3 HEP_OK_TOKEN");
        check(4, 1, 0i128);
        println!("ok 4 HEP_OK_TOKEN");
        check(5, 2, 2i128);
        println!("ok 5 HEP_OK_TOKEN");
        check(6, 3, 0i128);
        println!("ok 6 HEP_OK_TOKEN");
        check(7, 4, 2i128);
        println!("ok 7 HEP_OK_TOKEN");
        check(8, 6, 8i128);
        println!("ok 8 HEP_OK_TOKEN");
        check(9, 7, 14i128);
        println!("ok 9 HEP_OK_TOKEN");
        check(10, 9, 54i128);
        println!("ok 10 HEP_OK_TOKEN");
        check(11, 11, 200i128);
        println!("ok 11 HEP_OK_TOKEN");
        check(12, 15, 2764i128);
        println!("ok 12 HEP_OK_TOKEN");
        check(13, 20, 73552i128);
        println!("ok 13 HEP_OK_TOKEN");
        check(14, 19, 38158i128);
        println!("ok 14 HEP_OK_TOKEN");
        check(15, 21, 141776i128);
        println!("ok 15 HEP_OK_TOKEN");
        check(16, 16, 5328i128);
        println!("ok 16 HEP_OK_TOKEN");
        check(17, 17, 10270i128);
        println!("ok 17 HEP_OK_TOKEN");
        check(18, 14, 1434i128);
        println!("ok 18 HEP_OK_TOKEN");
        check(19, 18, 19796i128);
        println!("ok 19 HEP_OK_TOKEN");
        check(20, 22, 273282i128);
        println!("ok 20 HEP_OK_TOKEN");
        check(21, 0, 0i128);
        println!("ok 21 HEP_OK_TOKEN");
        check(22, 13, 744i128);
        println!("ok 22 HEP_OK_TOKEN");
        check(23, 23, 526768i128);
        println!("ok 23 HEP_OK_TOKEN");
        check(24, 24, 1015378i128);
        println!("ok 24 HEP_OK_TOKEN");
        check(25, 41, 71083647136i128);
        println!("ok 25 HEP_OK_TOKEN");
        check(26, 25, 1957204i128);
        println!("ok 26 HEP_OK_TOKEN");
        check(27, 98, 1250966502919879120640717716i128);
        println!("ok 27 HEP_OK_TOKEN");
        check(28, 26, 3772632i128);
        println!("ok 28 HEP_OK_TOKEN");
        check(29, 27, 7271982i128);
        println!("ok 29 HEP_OK_TOKEN");
        check(30, 82, 34443880418283540493826i128);
        println!("ok 30 HEP_OK_TOKEN");
        check(31, 81, 17869142915445859640640i128);
        println!("ok 31 HEP_OK_TOKEN");
        check(32, 80, 9270333790937632951616i128);
        println!("ok 32 HEP_OK_TOKEN");
        check(33, 40, 36877489824i128);
        println!("ok 33 HEP_OK_TOKEN");
        check(34, 99, 2411315463631208843587520078i128);
        println!("ok 34 HEP_OK_TOKEN");
        check(35, 83, 66392714182364268855232i128);
        println!("ok 35 HEP_OK_TOKEN");
        check(36, 84, 127976071307031301941314i128);
        println!("ok 36 HEP_OK_TOKEN");
        check(37, 39, 19131675294i128);
        println!("ok 37 HEP_OK_TOKEN");
        check(38, 100, 4647959998589498844128566416i128);
        println!("ok 38 HEP_OK_TOKEN");
        check(39, 28, 14017196i128);
        println!("ok 39 HEP_OK_TOKEN");
        check(40, 29, 27019014i128);
        println!("ok 40 HEP_OK_TOKEN");
        check(41, 97, 648988991706202294407873694i128);
        println!("ok 41 HEP_OK_TOKEN");
        check(42, 85, 246681808823124970931012i128);
        println!("ok 42 HEP_OK_TOKEN");
        check(43, 86, 475494474730804082221384i128);
        println!("ok 43 HEP_OK_TOKEN");
        check(44, 30, 52080824i128);
        println!("ok 44 HEP_OK_TOKEN");
        check(45, 95, 174670928672918843046473740i128);
        println!("ok 45 HEP_OK_TOKEN");
        check(46, 87, 916545069043324623948942i128);
        println!("ok 46 HEP_OK_TOKEN");
        check(47, 31, 100389016i128);
        println!("ok 47 HEP_OK_TOKEN");
        check(48, 32, 193506050i128);
        println!("ok 48 HEP_OK_TOKEN");
        check(49, 33, 372994904i128);
        println!("ok 49 HEP_OK_TOKEN");
    }

    #[test]
    fn chunk_0001() {
        check(50, 34, 718970794i128);
        println!("ok 50 HEP_OK_TOKEN");
        check(51, 42, 137018135298i128);
        println!("ok 51 HEP_OK_TOKEN");
        check(52, 43, 264110947552i128);
        println!("ok 52 HEP_OK_TOKEN");
        check(53, 101, 8959230956846789102764677904i128);
        println!("ok 53 HEP_OK_TOKEN");
        check(54, 79, 4809357057697235769150i128);
        println!("ok 54 HEP_OK_TOKEN");
        check(55, 88, 1766697423904284979042652i128);
        println!("ok 55 HEP_OK_TOKEN");
        check(56, 96, 336689040332208585492454928i128);
        println!("ok 56 HEP_OK_TOKEN");
        check(57, 38, 9925323044i128);
        println!("ok 57 HEP_OK_TOKEN");
        check(58, 94, 90617542208549397693915354i128);
        println!("ok 58 HEP_OK_TOKEN");
        check(59, 93, 47011480492525468175029672i128);
        println!("ok 59 HEP_OK_TOKEN");
        check(60, 89, 3405418776501538656143990i128);
        println!("ok 60 HEP_OK_TOKEN");
        check(61, 92, 24389088958214876577036162i128);
        println!("ok 61 HEP_OK_TOKEN");
        check(62, 37, 5149158974i128);
        println!("ok 62 HEP_OK_TOKEN");
        check(63, 44, 509090219810i128);
        println!("ok 63 HEP_OK_TOKEN");
        check(64, 35, 1385860764i128);
        println!("ok 64 HEP_OK_TOKEN");
        check(65, 45, 981302949796i128);
        println!("ok 65 HEP_OK_TOKEN");
        check(66, 102, 17269472921987375911121482114i128);
        println!("ok 66 HEP_OK_TOKEN");
        check(67, 103, 33287979341054872701602246512i128);
        println!("ok 67 HEP_OK_TOKEN");
        check(68, 36, 2671332512i128);
        println!("ok 68 HEP_OK_TOKEN");
        check(69, 91, 12652817013629100600492552i128);
        println!("ok 69 HEP_OK_TOKEN");
        check(70, 105, 123681326438367574275105379476i128);
        println!("ok 70 HEP_OK_TOKEN");
        check(71, 104, 64164643218478536559616972946i128);
        println!("ok 71 HEP_OK_TOKEN");
        check(72, 106, 238403421919888359447446081048i128);
        println!("ok 72 HEP_OK_TOKEN");
        check(73, 90, 6564155744179952341356968i128);
        println!("ok 73 HEP_OK_TOKEN");
        check(74, 50, 26112283777288i128);
        println!("ok 74 HEP_OK_TOKEN");
        check(75, 46, 1891522252456i128);
        println!("ok 75 HEP_OK_TOKEN");
        check(76, 49, 13546793363542i128);
        println!("ok 76 HEP_OK_TOKEN");
        check(77, 51, 50333045302120i128);
        println!("ok 77 HEP_OK_TOKEN");
        check(78, 47, 3646026369614i128);
        println!("ok 78 HEP_OK_TOKEN");
        check(79, 78, 2495046654202812132420i128);
        println!("ok 79 HEP_OK_TOKEN");
        check(80, 77, 1294405412608178787454i128);
        println!("ok 80 HEP_OK_TOKEN");
        check(81, 52, 97020064234626i128);
        println!("ok 81 HEP_OK_TOKEN");
        check(82, 48, 7027941791676i128);
        println!("ok 82 HEP_OK_TOKEN");
        check(83, 53, 187012186677576i128);
        println!("ok 83 HEP_OK_TOKEN");
        check(84, 76, 671524666429406262592i128);
        println!("ok 84 HEP_OK_TOKEN");
        check(85, 107, 459537370917789342983770679982i128);
        println!("ok 85 HEP_OK_TOKEN");
        check(86, 54, 360477579991610i128);
        println!("ok 86 HEP_OK_TOKEN");
        check(87, 108, 885786762494523813265939113452i128);
        println!("ok 87 HEP_OK_TOKEN");
        check(88, 109, 1707408881770569089972261253958i128);
        println!("ok 88 HEP_OK_TOKEN");
        check(89, 72, 48643920250633737730i128);
        println!("ok 89 HEP_OK_TOKEN");
        check(90, 73, 93764171013545442488i128);
        println!("ok 90 HEP_OK_TOKEN");
        check(91, 71, 25235982484270910776i128);
        println!("ok 91 HEP_OK_TOKEN");
        check(92, 74, 180736250708388495690i128);
        println!("ok 92 HEP_OK_TOKEN");
        check(93, 68, 3523669487722032972i128);
        println!("ok 93 HEP_OK_TOKEN");
        check(94, 67, 1828044717908083822i128);
        println!("ok 94 HEP_OK_TOKEN");
        check(95, 110, 3291136437102770605669417128440i128);
        println!("ok 95 HEP_OK_TOKEN");
        check(96, 70, 13092176959938404696i128);
        println!("ok 96 HEP_OK_TOKEN");
        check(97, 55, 694842876205932i128);
        println!("ok 97 HEP_OK_TOKEN");
        check(112, 75, 348380324456838586684i128);
        println!("ok 112 HEP_OK_TOKEN");
        check(113, 61, 35639919326849136i128);
        println!("ok 113 HEP_OK_TOKEN");
    }

    #[test]
    fn chunk_0002() {
        check(114, 62, 68698153303713410i128);
        println!("ok 114 HEP_OK_TOKEN");
        check(115, 63, 132419948094134672i128);
        println!("ok 115 HEP_OK_TOKEN");
        check(116, 64, 255247656741676658i128);
        println!("ok 116 HEP_OK_TOKEN");
        check(122, 66, 948371435605898616i128);
        println!("ok 122 HEP_OK_TOKEN");
        check(123, 65, 492005677466373876i128);
        println!("ok 123 HEP_OK_TOKEN");
    }
}

fn main() {}
