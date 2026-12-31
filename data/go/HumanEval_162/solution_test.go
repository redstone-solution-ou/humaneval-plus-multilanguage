package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, text string, wantHash string, wantOK bool) {
	t.Helper()
	gotHash, gotOK := StringToMD5(text)
	if gotHash != wantHash || gotOK != wantOK {
		t.Fatalf("case %d: got (%q, %t), expected (%q, %t)", c, gotHash, gotOK, wantHash, wantOK)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "Hello world", "3e25960a79dbc69b674cd4ec67a72c62", true)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "", "", false)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "A B C", "0ef78513b0cb8cef12743f5aeb35f888", true)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "password", "5f4dcc3b5aa765d61d8327deb882cf99", true)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "5873hajsdklh", "0dbb501bb9d84c751d2cf6394d9308c0", true)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "This is a long string to hash to MD5", "68b815d9746af477c06423c983860af9", true)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, " \t \n \r \f ", "de770a3b085331041645531bd9be7d70", true)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "89704560917293019", "6af63c9a5d2e45bff1b65efa69f1a3b5", true)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "abc", "900150983cd24fb0d6963f7d28e17f72", true)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "abcd1234", "e19d5cd5af0378da05f63f891c7467af", true)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "John Doe 1234!", "878d64322e069bc4d77f3cfbf43e493e", true)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "\n\t   ", "0b7d028299b34a3eca02793c59da5e21", true)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "this is a test", "54b0c58c7ce9f2a8b551351102ee0938", true)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "test123", "cc03e747a6afbbcbf8be7668acfebee5", true)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "ab", "187ef4436122d1cc2f40dc2b92f0eba0", true)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "a89704560917293019bc", "1b7c0b20324038dddfbce74231a3f1ee", true)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "\n\t5873hajsdklh   ", "c7505bbbd6db5480f054937bee01b623", true)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "abcd12", "d57587b0f5bbb0c3fe9d8cb16e97b0fe", true)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "  \t \n \r \f ", "f400c189f1bfee27b44a83cda3575a59", true)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "  \t \n \r", "27a08a85b7c4022151f901e0ab2856ae", true)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "ab4", "d7af5d83fa0ee375faf1a386528f437d", true)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "ab4  \t \n \r \f ", "58ddca11bbb9c539afe1e7dc01f005a0", true)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "this is st", "7f6a2764f2a2a6abc11019b9044db3de", true)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, " \t \n \r", "ef60b923422832320c221c0a4354037c", true)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "this is a", "10b643f048c7b33a2e734fe583fce2c3", true)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "t his is  st", "97b62810db1c71b18a44f02090144bc8", true)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "abb", "ea01e5fd8e4d8832825acdd20eac5104", true)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "5873ha  \t \n \rjsdklh", "fc4a3d359e27890285eefcfd6827c088", true)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "athis is abcstbb", "cd154bd87a89854170746b844059943b", true)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "athiisathis is abcstbbbcstbb", "98b41b5512c5ebc21b8ce44a3c588e72", true)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "bab", "d9d7dbddc29177b121a6aa1bb09d15fd", true)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "abcd1 \tab4 \n \r2", "25a2f8f207802171a206ea295cbb9a92", true)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "897047560917293019", "e249c1d0180904739fec5234d7059737", true)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "athis iathis is aba89704560917293019bccstbbs abcstbb", "d9dde746564b34de694461e891996502", true)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "\n\t58kl5h   ", "4eee678436400d8c2bc8834bc52d88c2", true)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "Ze", "906055940fdb58b2c0b472c956d38e9c", true)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "Thhis is a long string to hash to MD5", "8cb44d7e2ea08275d429662a393019f8", true)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, " \t \n \r \f abcd12", "611b7715f7326fe0b6d0d607497fcbf1", true)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "teathabcstbbbcsbtbb123", "fa19e98ccbb261fe97d2c562b9c4afe0", true)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "89704560\n\t   917293019", "acef87348167c77dbf679514585b935d", true)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "5873ha  \t \nathis is abcstbb \rjsdklh", "1c781cb001bdcce8fba33bf2e13d3b8d", true)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "abcd1 \tabb4 \n \r2", "a427bfd388dab991687dfb4783dc1848", true)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "thiab4s iabcd1234s a", "dc4d023de0d50d95f976dc26ce035008", true)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "thish is a", "c5e683252ff720ab0159fecc2ba35768", true)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "this is s", "8870612fc398e62224702deb21797767", true)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "8970456091Ze7293019", "f9e6b50d1ea66774022dc117c0c36905", true)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "athis is habcstbb", "cdaf76ceb7e35eb33db40fd3b874f882", true)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "atis is abcstbb", "fe9e9c0329aa68825dd316fea6a8161c", true)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "5873ha  \t \n \rjsdkl\rh", "8d35e92c5f7e76d78af61b6687db17b5", true)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "89704e56091Ze7293019", "00e038c29f513dc20bbfc6167c2e28f2", true)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "ZZee", "dd0d3de17c54b059bac7609f61c310ea", true)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "baathis is abcstbbb", "921d17a03f91990fbc86d06f8a0b5488", true)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "abcd1", "c7d9eb0d2f54f8c1177976cf2e6ee6d5", true)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "this is ZZeea", "f34756860effa6411fe7f002d1020a2e", true)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "  \t \n \r\r \f ab", "18276a59fc53423767f2048cd51962fe", true)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "Johne Doe 1234!", "309888b0f94ef1da41713a93ac0d64bc", true)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "thiaabcd1 \tabb4 \n \r2b4s iabcd1234s a", "88a91ebcbb8013d81c9ab0bb677e6f1c", true)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "athis iathis is aba897045609147293019bccstbbs abcstbb", "3219c8ff65f0730545ceebf7c4b1ad5e", true)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "89704e56091Ze729301t his is  st9", "8956f1cd5c73599762b555836d878ee7", true)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "thish is aa", "c03feae8fd65cdb87a0f3e6cb8988942", true)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "rbm", "f16998c1cf44efc4b8cbb809f782caa3", true)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "ts", "4d682ec4eed27c53849758bc13b6e179", true)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "This is a long st hash to MD5", "92a3c25e648ab08f435304e2b212c370", true)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "5873ha  \t \nathis is  abcstbb \rjsdklh", "0f9489222d4843611a5103920b207898", true)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "thish is aaabc", "c7551eabdf4026c5375638ca2a9d3cf7", true)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "teathabcstbbbcteathabcstbbbcsbtbb123sbtbb123", "178927f6377a57f10ba864fc5feaedae", true)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "89704756091729athis is abcst3019", "f91e903953882ea7b407395011d85864", true)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "brbm", "fdd1cc243da059bbb9b99b46e0c79388", true)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "t his is  ", "53e2264854c1b79be0405447961823fa", true)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "897047560917293019baathis is abcstbb", "9b062f330e7729cecf3a16155792e350", true)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "tetst123", "1d14e175f6cf0bedc81bc8816a4c00e9", true)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "89704Thhis is a long string to hash to MD5560\n\t   917293019", "7329cce09d922c6278cde51251094b89", true)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, " \t \n \r \f abcda12", "9081fb76f1b470eb533fa5710cb33a71", true)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "teathabcstbbbcteathabcstbbbcsbtbbthish is a123sbtbb123", "3205d42d90e2f2755b2a7b7fdd52b82a", true)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "athiisathis iis abcstbbbcstbb", "9509b599cb0062edf2987fa3b08d7ae1", true)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "tis is s", "4784a2eb43f156843b7d6b2531e026c5", true)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "this his ha test", "5f4e36e10bd319877bb1dfd61514b2ce", true)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "teathabcstbbbct1eathabcstbbbcsbtbb123sbtbb123", "e127f58a336a994d6558fc477a4dcaff", true)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "atthi  \t \n \r \f cstbbbcstbb", "2851a4acde4154d5fd0922655ac74387", true)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "this is89704e56091Ze729301t his is  st9 a test", "6e0eb2152cc0b7474852cd9776302a5c", true)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "abcda1", "eb0e57d9a58063b0a0c0bedec37386cf", true)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "5873hateathabcstbbbcteathabcstbbbcsbtbb123sbtbb123js8dklh", "6846946f0085196c87b2c464fff5e37b", true)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "5873ha  \t \n \rjsjdkl\rh", "1bdb7e2d40d0c0a68597be6565074c5b", true)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "  8970456091Ze7293019 \t \n \r", "0a3f61f9c1d7c21c50e7d7975079116a", true)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "897047560917293089704756091729301919", "910b3b86c24e55d9454e734a3c87110c", true)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "athiisathis is abcstibbbcstbb", "a6421e1f91749915f3fae2db391874bc", true)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "a", "0cc175b9c0f1b6a831c399e269772661", true)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "\n\t\t   ", "e940ff22fadf797cc714c7355ca82012", true)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "\n\t5873hajsdklh   ab4", "c5f1bf55b0f85f285f7ab467540ba18c", true)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "this his ha itest", "f9204530b7fc8d28356c375ba08bc6cd", true)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "5873ha  \t \nathis is  abcstbbt \rjsdklh", "98e817aedfb224c20265bd10fce44990", true)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "omykzjNQ", "c06f47ab4b8c4cab77092aeddeb5364a", true)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "thish  is a", "baf05130b66a776555a64c25928ddf0e", true)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "a89704560917293019bac", "92f63f1d92b4698b2a78e277dc75033d", true)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "ab12", "749d7048edd2de31c2c7a88d4d196254", true)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "5873hateathabcstbbbcteathabcstbbbcsb \t \n \rtbb123sbtbb123js8dklh", "860721b8c9a881eebaee8d430ca7d8cf", true)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "a234", "ba52fbe2da359d675ae02fb95d7f55dd", true)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "897047560917293019baathis is abcstbtetst123b", "fff97fb2f4b085e918513248e0574b03", true)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "ab4  \t \n athiisathis is abcstibbbcstbb\r \f ", "678a520984b1c32ce55c21fd0a8b8034", true)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "89704e1Ze7293019", "99942284047d1636b28163e6e56873c7", true)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "  \t \n \r thish is aa\f ", "74ee9c3114d13201faf6aa3ff05e62e1", true)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "this sis ZZeea", "17b35518174b17c98d34b0a2a70bf5fe", true)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum eget quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "e24408ee38e3c55b40e42da7d477c809", true)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "This input string was chosen to test long inputs that are non-trivial to hash. It contains multiple sentences and punctuation marks. Additionally, it has a mix of lower and uppercase letters.", "1c2e8414d4a1743f48e1d60ef2c34809", true)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "This input contains $special@ characters that are not typically found in regular sentences. This should test the function for any limitations in encoding these characters as ASCII.", "4cce19a669a88a2dc7dbf84356dedf60", true)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "The quick brown fox jumps over the lazy dog", "9e107d9d372bb6826bd81d3542a419d6", true)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "36764563fvhhdnwjh&^*FHJD&&3q2ed65d~~+++|||\\][=-", "9f0dc6df87aa1b06d5de798ccb4ecfd1", true)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "qwertyuiopasdfghjklzxcvbnm", "e5daaa90c369adfd156862d6df632ded", true)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "1234567890", "e807f1fcf82d132f9bb018ca6738a19f", true)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, " ", "7215ee9c7d9dc229d2921a40e899ec5f", true)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "abcde!!", "298a91d3de4e0e8d32bd63fa64319fca", true)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "you_are_beautiful_t0day!123", "1a968aa5e9ec50a5659ae74027b76e65", true)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "The quick brown fox zjumps over the lazy dog", "1632b9e2ee0264e888e5122c4df047fc", true)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "lazy", "0ffe34b4e04c2b282c5a388b1ad8aa7a", true)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "elit.", "0eedc028fc779c2eb13e494a6362135c", true)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "senlongtences.", "3e3c8b93b67eeba1955a612fb47225a7", true)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "has", "3309a7a7941818e131b4dfb9a6349914", true)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "This input contains $special@ characters that are not t ypically found in regular sentences. This should test the function for any limitations in encoding these characters as ASCII.", "f6c5f2930a2776f0b24836328b22c4dd", true)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "you_arcontainotnse_beautiful_t0day!123", "5ce18fb1ec904af387d5f50cbdc71815", true)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "of", "8bf8854bebe108183caeb845c7676ae4", true)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "it", "0d149b90e7394297301c90191ae775f0", true)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum eget quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "55707948150f4ed98e13a5f65c2b2444", true)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "not1234567890", "1346f32393156f4687f695e773310cbf", true)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "eThe cosmopolisquick brown fox jumps over the lazy doglit .", "a39831aca03250e3ad69393e87f0c13f", true)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "turpis,", "c12cea12e9e2447b49eb5b133ea78bf3", true)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "9732787301759d5c929390073b986fb3", true)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "loremlorem", "f0124af82c1e6300811d98d6734002db", true)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "you_arcontainotnse_tiful_t0day!123", "a3c7a17cdce742cc00e5d413331ed243", true)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "eli.", "6aec5958cec4d865a64713c3c2e262c7", true)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "cosmopolis", "8cc007d06fc3c05d13b443a2d67edfe1", true)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "diam", "ad18a418da4e3cbf4e3e5a70710f2d85", true)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "dam", "76ca1ef9eac7ebceeb9267daffd7fe48", true)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "you_arcontainotnse_beautiful_t0daLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.y!123", "54d991eedced1798b1741f01a58ee6be", true)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "mattis,", "35c31ffc535186c311a1d6d0e18e535c", true)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "test", "098f6bcd4621d373cade4e832627b4f6", true)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "input", "a43c1b0aa53a0c908810c06ab1ff3967", true)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "dictum.", "ee85e09de4e9c513c77a3fc015c0be67", true)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "12346567890 ", "f5697b5629e2894068bcbbdf0ac23265", true)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "quis", "bb98d4e9c281b175ea84c517b59308ea", true)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuadat, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "f9b936b33c92877f0bd45ece0cc0517a", true)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "d359860e3a09b72d71fda73aa9e67a35", true)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "qwertyuiopasdfghjklzfoxxcvbnm", "b784878042c9e43054885899fc368387", true)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "qwertyuiopasdfghjklzfioxxcvbnm", "9aafe90ff3f1376427318ffc392194f1", true)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquam vitae nulla eu  lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "856cfa7e64fdcaddfab35ef2a1afc592", true)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "and", "be5d5d37542d75f93a87094459f76678", true)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "eluctusThe cosmopolisquick brown fox jumps over the lazy doglit .", "38f0bf32763270c4fd6bfb16029061e2", true)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "iinputt", "08ac0bb9c4858299605f9e7fd240f7f1", true)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "iit", "8fa985e47a9d6f1bd3bbb75427442f6b", true)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "matti,", "3df2801a081b3673956b4c41f7aad2a6", true)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "fItound", "cfcbdeb1697df5d63eaef8bf0bb7afe9", true)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "This input contains $special@ characters that are not t ypically found in regular sentences. This should test the functoion for any limitations in encoding these characte36764563fvhhdnwjh&^*FHJD&&3q2ed65d~~+++|||\\][=-rs as ASCII.", "8c6508c3aa081c0d3dbcac93be607676", true)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquama vitae nulla eu lorem convallis fermentum eletters.gelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "b98327e349f4af925afc3da4d705331c", true)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "qwertyuiopasdfghjkvitaecvbnm", "90df4ea721e37f0da43fa481c05ca592", true)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "eili.", "9e28391b57961a2bc1bcc7eb06b294fd", true)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "This input contains $special@ characters that are not t ypically found in regular sentences. This should test the function for any limitations in encoding these characters as ATSCII.", "a939fc9ea48a10dbc3c0e06766cf39a2", true)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "eluctusTethe cosmopolcharactersisquick brown fox jumps over the lazy doglit .", "a95c233611802733b6f60bdb43222de4", true)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "condimentum", "5593a9e1c77d4f919f3137578dcbe9f3", true)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "dog", "06d80eb0c50b49a509b49f2424e8c805", true)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "ei.li.", "ced3e77aeba4e35f8c77c11cdcde44f8", true)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "elLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquam vitae nulla eu  lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.uctusThe cosmopolisquick brown fox jumps over the lazy doglit .", "eb517c8e8a2cf486416b93da00115b4e", true)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "consecteturd", "d2d77ea2b5eff376064fb3e197bbabf6", true)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "mattis,vitae", "14192d8cf76686f76c3c27f28c62a37c", true)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "condimem", "81239102dd2bd8b24be684250c494e7d", true)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "condimLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquam vitae nulla eu  lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.entum", "b1c97d8926eebcceada4d96d5d7624c0", true)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "12334567890", "91ec68d3db253eb113fd3047f21f51ea", true)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "astringbcde!!", "cc4f1d7f27ad6bee07ae4c607bf7d1ae", true)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "eilifIotound.", "5b2c15894a0f73eff67ae0a54e1c28e3", true)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "123345678930", "1d4d4a3344cf836cff0232974c39080c", true)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "GQpGlX", "72d1d2b484b68d04cba6d848880e86fa", true)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "This input string was chosen to test long inputs that are non-trivial to hash. It contains multiple sentences and punctuation marks. Additionally, it has a mix of loThewer and uppercase letters.", "74b1bf7e339cdc309beee7979ef2ef4d", true)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "soLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.llicitudin", "ac30d8b2a0b6201bbb1a2b9622d05748", true)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "not", "d529e941509eb9e9b9cfaeae1fe7ca23", true)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "GQpGlGX", "79bf722d035e6ea142751abc40c44798", true)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquam vitae nul la eu lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, browneget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "bbc62af95d576dc40bf6cf1d08e9d9e9", true)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "eu", "4829322d03d1606fb09ae9af59a271d3", true)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "condimLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc teThe cosmopolisquick brown fox jumps over the lazy doglit .ristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquam vitae nulla eu  lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit aml, nec viverra nisi dui quis mi.entum", "c9c14ecf5537a5454dadd7c0fcc346a6", true)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "inpupt", "72a90666d3bb00e789ceab39e863f172", true)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "qwertyuiopasdfghyjkvitaecvbnm", "c245339a4d1cf98189d8a0662ec81f4c", true)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "36764563fvhhcondimLoremdnwjh&^*FHJD&&3lazyq2ed65d~~+++|||\\][=-", "19bec263b5fbb8e44cbd146b7ca42e01", true)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "iiLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquama vitae nulla eu lorem convallis fermentum eletters.gelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.t", "2c96f3e27a654e3ab8b3982bd663f7d2", true)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "This intheters that are not t ypically found in regular sentences. This should test the function for any limitations in encoding these characters as ATSCII.", "e3b8fa49536dba296de280dd04eed783", true)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "condimLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc teThe cosmopolisquick brown fox jumpodios over the lazy doglit .ristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquam vitae nulla eu  lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit aml, nec viverra nisi dui quis mi.entum", "76caedea61faa24f8465794e6cabcd5b", true)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "cosmsquick", "43aaf553114cf39b15b9ce12c0b61c13", true)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "lazyth", "aca9eaebe604659c25c5f6d46f310162", true)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "fordui", "1fe3c3004a20e66ac8c8b01bc7888a45", true)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "volutpat", "923b22997eabf29a2adf56e77f4d3861", true)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "Aliquama", "6da9c6e916930438cc705bfa7c8a13c0", true)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "vocontainslut", "33b67e90addf8d6e8c7ed10e8affafa6", true)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "This input contains $special@ characters that are not typically found in regular sentences. This should test the function for any limiutations in encoding these characters as ASCII.", "e787b50b0148356b7d8e515e8ff8eeeb", true)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "qwertyufghjklzxcvbnm", "afe51013312105d126f8c78d12a2911b", true)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "eluctusTethe", "f12f78170a12223223c2e366a30d2763", true)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "limiutations", "a1c931954a1417a5bb8d41d1de5e3269", true)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "Alaiquama", "c6fb1efdaccc1fabdd746ba597fbcd28", true)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "eletters.gelt", "0e6797d27cf9ba26e4c119a99a1c799f", true)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "t", "e358efa489f58062f10dd7316b65649e", true)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "fItodund", "2f400301b85872752e99f3f813de4beb", true)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "nont", "e7f19e042dbec9855fce2721e903e10d", true)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "loresitorem", "f7e24570b71b1891283cbef87f9dafe9", true)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "eilifcontainsIotound.", "cfef372e8f8eb27ae458bcbd3b21686a", true)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "GlGXX", "3c69c2132c17423a356090c225de15c5", true)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "This input contains $special@ charchosenacters that are not t ypically found in regular sentences. This should test the functoion for any limitations in encoding these characte36764563fvhhdnwjh&^*FHJD&&3q2ed65d~~+++|||\\][=-rs as ASCII.", "b470f0535c074b4942f73ecf299071d7", true)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "innppt", "e83d2c66e1434d872666057a5f6ad1e6", true)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "Lorem ipsum limiutationstudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.y!123ingilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "c51f7985f98a806c3cd72e45cb98f7cc", true)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "lorem", "d2e16e6ef52a45b7468f1da56bba1953", true)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "characters", "2593c7ce3ff937293feb1e61c152e551", true)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fuscfermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "ed1fa080f8c4c22b896fbb1687c69485", true)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a quickluctus elit elit sed elit. Avocontainslutliquam vitae nulla eu lorem convallis fermentum eget quis mauris. Ut fringilla tellus in tellus sodales, eget vestibuluqwertyuiopasdfghjklzfioxxcvbnmm diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "63c35c64dc056bdcac49b9bfee16111c", true)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "yy", "2fb1c5cf58867b5bbc9a1b145a86f3a0", true)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "contains", "857af22f119fefbfa24769ed2ad6d5e7", true)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "telit.", "4e9691b67fb9acae0b80c270cab1dbfa", true)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "36eThe764563fvhhcondimLoremdnwjh&^*FHJD&&3lazyq2edo65d~~+++|||\\][=-", "0936cf921487454daab573f622473e61", true)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "you_arcontainotnse_beautiful_t0daLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, manec viverra nisi dui quis mi.y!123", "f7591e617b2a4dc7f7060267212b9053", true)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, "function", "c1c425268e68385d1ab5074c17a94f14", true)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "ofunction", "f3b9cd2c5ed707c8d0c172b5efef2b7f", true)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "mi.entum", "4eab9cfd9af493e2206f40bb2ff1455f", true)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "This input contains $special@ charchosenacters that are not t ypically found in regular sentences. This should test the functoion for any limitations in encoding these characte36764563fvhhdnwjh&^*FHJD&&3q2ed65d~~+++|||\\][=-rs as ASCII.GQpGlGX", "a77d37be7cc96ef55c6749cbdfa22ffa", true)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "$special@", "3ed149ba7b0aad75dd217b4a8abdec31", true)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "36eThe764563fvhhcondimLoeluctusTheremdnwjh&^*FHJD&&3lazyq2edo65d~~+++|||\\][=-", "76b98ae3549a21e282666711ed04f061", true)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, "cosmopolisquick", "f6d9a070559546edd9f1258ceb79a693", true)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "GQpGGlGX", "84176ba1b9631ea4a38f3f50575b65b0", true)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, "This input cGQpGlXontains $special@ characters that are not typically found in regular sentences. This should test the function for any limihasutations in encoding these characters as ASCII.", "88c54906fb9e7d27acaadb77f6ac11e6", true)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "FusceeeluctusTethe cosmopolcharactersisquick brown fox jumps over the lazy doglit .i.li.", "a3ceb0aba83f3fded6b568d35f5e8152", true)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "eii.", "f6b1f88d7ce82c37fd6d8258ba80c17e", true)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "Lorem ipsum limiutationstudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.functoiony!123ingilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "f1b0033c9846638f2d793e3bb120859f", true)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "functoion", "c55a6cf243e729a4c48cba50f6407596", true)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, "encoding", "84bea1f0fd2ce16f7e562a9f06ef03d3", true)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, "consecquisteturd", "751b812de30aec3aa64bf3d6a3c06e6b", true)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "egelt", "1f873c6164d4698575fad61503181e83", true)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "ditheseam", "c05d3764116f00791b662bd2b7bfe68e", true)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "limiutationinputsnecs", "de016a6cdaa3feac02b119975c2564f6", true)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "inputs", "a8aff967e1649a1c82ea607c881e8091", true)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, "dofermentumrg", "7cfe1ae576699c8ee0798230807a6991", true)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "zjmattis,umps", "02cb6f21cf8c5bd1da83e2806e1a1038", true)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum eget quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesqueo gravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "eb1ab4ea1b7d36fc1c476158c67f50f2", true)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "non-trivial", "a163c8c78b197f2ae19be2f5586b2a20", true)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, "jsumps", "6c138a0750d48ce96755c99797c20322", true)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, "Plell.i.li.entesqueo", "4eb4d7882efe8decb6dd708a557b1b54", true)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, "Lorem ipsum limiutationstudin mattis, mauris enim molestie lorem, a luctus evestibuluqwertyuiopasdfghjklzfioxxcvbnmmlit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.functoiony!123ingilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "d6a02c24151df0f7d2d0e6ba22521269", true)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, "on", "ed2b5c0139cec8ad2873829dc1117d50", true)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, "forduui", "70421b9e86e12cba070eb5622ee0bbb0", true)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, "mattisi,", "a83b94f8f37c84bf2ac6d0d9d37b9e22", true)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, "This input contains $special@ charchosenacters that are not t ypically found in regular sentences. This should test the functoion for any limitations in encoding these characte3676456i3fvhhdnwjh&^*FHJD&&3q2ed65d~~+++|||\\][=-rs as ASCII.", "92dbb70290e39bf65a4838e9401b5e43", true)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, "FusceeeluctusTethe", "6f19f398e4d2ccf95cec3b3232f02408", true)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, "GQpeluctusTheGlGX", "1feb9058d8f6de0081b2d246de235264", true)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, "Fuscfermentum", "e1dc8eda837c5e9c4ceb1083c3554757", true)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, "mi.functoiony!123ingilla", "52bfc65e238467a9f82cc4b58b0ba72d", true)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, "nec", "0490b305539f9a2d4fb47a454c3a0dda", true)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, "yyyy", "71ca9079d08bfa85e1e803427d25205a", true)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, "jumps", "55947829059f255e4ba2f536a2ae99fe", true)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, "This input cGQpGlXontains $special@ characters that are noot typically found cin regular sentences. This should test the function for any limihasutations in encoding these characters as ASCII.", "a59526b4addfc1506f84de4868e80f37", true)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, "yytelit.", "82846243aca3e9ecb2e36ff41ef6f88a", true)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, "odio", "81defa8f7aec3af6ec8392bf4594be48", true)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, "fItdofermentumrgound", "d12c251d1c2feb5490e9c2b33a132286", true)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, "conseGQpGlGXcteturd", "49513a924378c1e9205ea0c3c8a59fe4", true)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, "  ", "23b58def11b45727d3351702515f86af", true)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, "volutpot", "fa03a46cfa0c4353cfd8e65901333d0f", true)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, "quickluctus", "df1f8045fec2f17b6426f642fa2732e0", true)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, "GQpeluctuusTheGlGX", "961aae98a89b33135bf756956fc1a06d", true)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, "astriingbcde!!", "84229e217109e1406d285a542189390b", true)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, "Itt", "76bb7364fdd041ad63a700bcbe8f2b80", true)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, "The quick brown fox zjump s over the lazy dog", "3aa25cbe13c1fa9c99c594705392b6a6", true)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, "teli", "9b6f203733f94f09b8284327ef4a2ca2", true)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, "sgravida,engte", "d1fdeacf87e45f65537419960e1f37b5", true)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, "you_arcontainotnse_beautiful_t0daLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.y!123", "e3e329ac23281838c39082d73f57be1d", true)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, "maeluctusTethettisi,", "986e0a29577657c38b2651bca0c1a0ae", true)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, "mattis,,vie", "3bc6c6083010e69e5ae04501a451b92b", true)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, "This input contains $special@ characters that are not t ypically found in regular sentences. This should test the functoion for any limitations in encoding these characte3al,~+++|||\\][=-rs as ASCII.", "e1615de016a129cfb187ea3935e92173", true)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, "nelower", "d7212079b5ed54cea6f1b1bf2f3c4e1b", true)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, "qwertyuiopasdfghjkjlzxcvbnm", "15954c5f3655b1184b71af5c04bb82aa", true)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, "evestibuluqwertyuiopasdfghjklzfioxxcvbnmmlit", "8ddfa20b90407d459beae24c2faf88b4", true)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, "Lorem", "db6ff2ffe2df7b8cfc0d9542bdce27dc", true)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, "This input contains  as ASCII.", "f7a9b998bc5672aba4d1fc55b23f19ff", true)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, "fordshould", "2384769833f520215cd648c3d1403195", true)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, "onot", "eb75c83f85fc853c61c68d0fa580e1d0", true)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, "eilifcontainsIPlell.i.li.entesqueootound.", "5d667ee8a41144990e27cb0e566c8037", true)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, "letters.", "03680f0bbe312c138f3be2a8d70847cc", true)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, "yyit.", "5bfc11f21594e9e40297153bee115ebf", true)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, "ot", "15773549ac72a773120e125f74b04393", true)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, "sollicitudin", "b6efac761d379404008c1a17379cd73e", true)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, "llorem", "3747928cdb88334bb1a68a2a4a3704ab", true)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquam vitae nulla eu  lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulumPlell.i.li.entesqueoavida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "bfb2844613a19e474f9c0547e40ba252", true)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, "This input coion for any limitations in encoding these characte36764563fvhhdnwjh&^*FHJD&&3q2ed65d~~+++|||\\][=-rs as ASCII.", "79973e5c8f64bfeba909d0e478f456b3", true)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. vNunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquama vitae nulla eu lorem convallis fermentum eletters.gelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "9ca6b82394981b566b8978247eb0984d", true)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, "mdofermentumrg", "992fa34647c444621d6ec191701d5429", true)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, "s", "03c7c0ace395d80182db07ae2c30f034", true)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, "36764563eilifIotound.fvhhdnwjh&^*FHJD&&3q2ed65d~~+++|||\\][=-", "4cd95e9d165ab0dede3dbee74df6e0df", true)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, "eget", "a7f8fc3f802198bbb0e2d465f6673009", true)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, "GQpeluctuusThescentences.GlGX", "f908b94aa739f751a2c56b2b6ee9b216", true)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, "you_arcontainotnse_beautiful_t0daLorem ipsum dolor sit amet, conesectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.y!123", "556a2c61fbb9b80941788ab78c047eba", true)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, "eThe", "ed8c6e0a36c936e6a1a60f96c25caebf", true)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentu,m elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mau lorem convallis fermentum egelt quis maurcis. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "7376fdd8c585e9c6cba8701388b5b589", true)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, "luctuts", "ac05d377a332dfc9d77f72deefc6f6b0", true)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Ndunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquama vitae nulla eu lorem convallis fermentum eletters.gelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "579dd23075f4bfaac833edcca11b7eef", true)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, "lit.", "8c6bc044beacc4c58c95fad8a751aaa4", true)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, "limons", "2f118e05ff2f735ba19a0b6f50f64e2e", true)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, "ASCIII.", "e73693afd103c5dc78933c5acee3e5b0", true)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc trisvocontainslutdolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "8f411bb303825c0233dc48be77c7f65f", true)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, "This intheters that are not ft ypically found in regular sentences. This should test the function for any limitations in encoding these characters as ATSCII.", "c5a21652c2e3ccd7e4caf4cce1d26af0", true)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, "amet", "7f9a983a540e00931a69382161bdd265", true)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, "litfItdofermentumrgound", "9abd9d259e40d010e8a350866de709f2", true)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, "$specaial@", "365bf927e6117397c006e54cfef9eae5", true)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, "This input cGQpGlXovolutpotntains $special@ characters that are noot typically found cin regular sentences. This should test the function for any limihasutations in encoding these characters as ASCII.", "4c7ffa5e3ade829d41d49666c1005c03", true)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, "consemarks.GQpGlGXcteturd", "21b15cc994071a20b41fbbae406fe836", true)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, "Ailaiquama", "7c6c9e4e65a9bd15f989f854aa48deed", true)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, "qwzxcvbnLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.m", "1c250c84be399fcccb70558b7b7b0658", true)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, "$spThis input contains $special@ characters that are not typically found in regular sentences. This should test the function for any limitations in encoding these characters as ASCII.ecial@", "a29f8806b0cdb885b96025e1acebc5ff", true)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristitque cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "fab987c4f7d961523411342597f653a6", true)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, "you_arcontainotnsel_t0day!123", "dcf2177d1cb77fb3e06c2660e04db5db", true)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, "elLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.uctusTethe cosmopolcharactersisquick brown fox jumps over the lazy doglit .", "8c69b7c62ac9f03fffb71ce3d2eb973d", true)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, "eilifcontainsIotouund.", "20ed33cbd254dd8f4c9eac91ca6fb50c", true)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, "cosmopolcharactersisquick", "d66b2f84b9b54887c2240da68a809d4f", true)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, "Fusce", "d7ae3621397d5975141a07e654cb1965", true)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, "The quick broown fox zjump s over the lazy dog", "f2591c8c6629c15e0265b03d2ba63482", true)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, "Lorem ipsum limiutationstudin mattis, mauris enim molestie lorem, a luctus evestibuluqwertyuiopasdfghjklzfioxxcvbnmmlit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.functoiony!123ingilla tellus in tellus sodales, eget vestibulum diam dictum. Pellenteesque gravida, dolor sit amet volutpat malesuadas, odio ipsum al, nec viverra nisi dui quis mi.", "247c935bb963833812cfac61679883dc", true)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, "fordsho", "448bfb992967e6885e3df9a0f5a75de9", true)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, "volu", "d7329f1b00e0586ae2f09317b96acc3e", true)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, "otnot", "968c7f15d43c662db0356d54ce240152", true)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, "at", "7d0db380a5b95a8ba1da0bca241abda1", true)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, "mdofermentrumrg", "b3b9b2cdbc1fbe290efe522062093991", true)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, "innulut", "a4b04352a32c1cf1e9ba38b0b014ef80", true)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, "GQpGfItodundlX", "21bdf268c782902d609b77b4afed80d1", true)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, "condimLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc teThe cosmopolisquick brown fox jumpodios over the lazy doglit .ristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquam vitae nulla eu  lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diaim dictum. Pellentesque gravida, dolor sit aml, nec viverra nisi dui quis mi.entum", "95642c428b5809f02e6e5e15bfb4577a", true)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, "amet,", "5a3e3d45a946e52ce224472c5db8b6a6", true)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, "nareec", "ab38b560a0cec0f1fa596e26c4811ed4", true)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, "This input contains $special@ characters that are not typically found in regular sentences. This should test the function for any limiutations in encodinig these characters as ASCII.", "f553f95bc62cae01b17a5cdcabe8d665", true)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, "Lorem ipsum limiutationstudin mattis, mauris enim molestie lorem, a luctus evestibuluqwertyuiopasdfghjklzfioxxcvbnmmlit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.functoiony!123ingiqwertyuiopasdfghyjkvitaecvbnmlla tellus in tellus sodales, eget vestibulum diam dictum. Pellenteesque gravida, dolor sit amet volutpat malesuadas, odio ipsum al, nec viverra nisi dui quis mi.", "0911d8bdf14e009e3370272ee0178885", true)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, "limiutationinputsnecjjsumpss", "1a139fce716c17f8342ab7edd782e8cb", true)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, "Nunciutationinputsnecs", "61477b453f0ec9286c0fa899ab79076f", true)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, "non-trivimalesuadat,", "48444a3062e494cefa55bc647854f42a", true)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattviverrais, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum eget quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "cc1fd623ce7d3e422a375841ebdd0a7f", true)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, "conseconvalliscquisteturd", "b9a9ac12012da18e97fd7f9a06193be7", true)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, "consemarks.GQpQGlGXcteturd", "0308df1da550f7823c6264817af63602", true)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, "encodning", "0385b4d695c407390231dd59cec716d4", true)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, "Nunc", "ebe95242b20ae8d56aeaaa4f35bb4de9", true)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, "quick", "1df3746a4728276afdc24f828186f73a", true)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, "12334567", "32135a337f8dc8e2bb9a9b80d86bdfd0", true)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, "odi", "95734b47c7b7d7c3be6da6d9aac3a7a1", true)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, "This input string was chosen to test long inputs that are non-trivial to hash. ItiiLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquama vitae nulla eu lorem convallis fermentum eletters.gelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.t contains multiple sentences and punctuation marks. Additionally, it has a mix of loThewer and uppercase letters.", "3be0af91f2cc329df9948401e0d18445", true)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, "mi.y!123ingilla", "a125f7a2df15fab77a1c6cd04bfd0430", true)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, "of12346567890", "b79e3d788f3d39095c80b77733c122da", true)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, "36764563fvhhcondimLoremdnwjh&^*FHJD&&3lazyq2ed65d~~+++|||\\][-", "cfede59436ffeff08a25c81eba0c92ff", true)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, "This input string was chosen to test long inputs that are non-trivial to hash. ItiiLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, ms elit elit sed elit. Aliquama vitae nulla eu lorem convallis fermentum eletters.gelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.t contains multiple sentences and punctuation marks. Additionally, it has a mix of loThewer and uppercase letters.", "5965c20d6f3fca168719a40161a51a64", true)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, "not12345n67890", "3396d5d7905a066974db4a7c98a058f6", true)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, "evestibuluqwertyuiopasdfghjklzfioxxcveilifcontainsIPlell.i.li.entesqueootound.bnmmlit", "f1b7323ae998aa2c5b9870e36176fb7f", true)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, "eilifcontainsIoThis intheters that are not ft ypically found in regular sentences. This should test the function for any limitations in encoding these characters as ATSCII.touund.", "fc216b73aeb7e13c49eaa00baebe219b", true)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, "36764563fvhhcondimLoremdnwjh&^*FHJD&&3lazyq2ed65d~~+++|||\\][Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattviverrais, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum eget quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.-", "93828771b2b93a229d4f6aaa2e7fa969", true)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, "mi.y1!123ingilla", "8149decdd0f3d9ac2cb058328ae5d7ef", true)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, "Aimlaiquama", "40f22536980bed7eb686eafec16977b1", true)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, "mi.functoiony!123ingil", "0fc2537e5e25a951f6be3aea68bee1c3", true)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, "of122346567890", "a8314555b2ca00a1374556d01f1a1c92", true)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, "Ndunc", "c116cbe7c52c0c40c17d73254e551d0c", true)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, "mdomfermentumrg", "7eceaa28b5f9064b19b6c5d489b49ea4", true)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, "qwertyuiopasdfghjklzfoxxcvmi.llicitudinbnm", "d4fcf7cc8c81fbf6f105da9d82f92e01", true)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, "36764563fvhhcondimLoremdnwjh&^*FHJD&&3lazyq2ed65d~~+++|||\\][Lorem", "64cb33a55e2f6051429f0f5e19055b2b", true)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, "conesectetur", "db65a2b312b1cec9b82e679aa338b429", true)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, "eilifcontainsIoThis intheters that are not ft ypically found in regular sentences. This should test the function for any limitations in encoding these chami.y!123TSCII.touund.", "9fe3db1585c75bb6faa86816af205479", true)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, "$spThis", "897cfece7cfc844d56e7c0e313be7ccb", true)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, "el$spThisit.", "40a096ec96c904fed728be490edb73e0", true)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, "molestie", "16b8e956f7e20230367efb963e8ac2f8", true)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, "inlut", "b9eae8734899e98ab7a035d1840b064c", true)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusace malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquam vitae nulla eu  lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulumPlell.i.li.entesqueoavida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "31a2c50e36cf05de45268d5cc094bd43", true)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, "not1234356780", "17dd63ebebee27d05c11f93b682383ab", true)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, "litfIItdofermentumrgound", "4bb4b10f58327a730bc4516a95c4eb95", true)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, "qwzxcvbnLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquam vitae nulla eu lorem coonvallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.m", "c20cc5946cf984392ddc4315d1abfb17", true)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, "forduu", "cd8b7cc87edaf22aa6c2b8a30bad5fea", true)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, "yyity.", "05e65a158d078fb934540292bfac163d", true)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, "limitations", "7984e947265cc8b94c06702adbf28865", true)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, "astriingbcdThe quick brown fox zjump s over the lazy doge!!", "7ea6cdf85ead0923d84ec9862899968b", true)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, "soLorem", "67c8919cf9e40d8572419b89ee42b942", true)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, "consemarks.GQpQGlGXctetGurdnd", "6f1741566a3b4654b081d7b878d03ea8", true)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, "you_arcontainotnse_beautiful_t0daLorem i dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.y!123", "ea0a5e48ec457fa68836f5bac50875a9", true)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, "condimLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc teThe cosmopolisquick brown fox jumpodios over the lazy doglit .ristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquam vitae nulla eu  lorem convallis fermentum egelt quis mauris. Ut froingilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit aml, nec viverra nisi dui quis mi.entum", "16db8ccff05139ed8e7d1587fd6c2355", true)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, "nfordshouldon-triinnpptvialtt", "dc3489f74acab5d5336362f9b429fb1e", true)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, "conseGQpGlurd", "b6e3a4c0dc472163e5474934de092c3a", true)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, "eilinputifcontainsIotound.", "117db74414171c97d3c04b7c6fc9b3e4", true)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, "AilaiquaAma", "6113d89fc1ca2df1bd3cbe6491fdb255", true)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, "This input cGQpGlXontains $special@ characters that are not typicallyn found in regular sentences. This should test the function for any limihasutations in encoding these characters as ASCII.", "78467e417eb2c8029fbdccf36df527fd", true)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, "1you_arcontainotnse_beautiful_t0daLorem23345678930", "f7c55a798fb436c1bd012ff15d46e36f", true)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. vNunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit.fringilla Aliquama vitae nulla eu lorem convallis fermentum eletters.gelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "a00dc30918e2e82911319f6b7c801e41", true)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, "qxwertyuiopasdfghjklzfioxxcvbnm", "aaae59a0810ba69ae04100e013f73883", true)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, "eilinputifcontainsIotoundp.", "4ce1373ccd0fa5815933d9a428fb3bc0", true)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, "qcuick", "70523b8af9234ba609893b22d88b3b29", true)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, "elucyou_are_beautiful_t0day!123tusTethe cosmopolcharactersisquick brown fox jumps over the lazy doglit .", "b6d220f5b798f829528fe1631658f341", true)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, "mdofermefntrumrg", "fa26e054541d2b811984bd993b850fef", true)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, "lazytath", "dd061d48bd689c67b43315be856c4b68", true)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, "e36eThe764563fvhhcondimLoeluctusTheremdnwjh&^*FHJD&&3lazyq2edo65d~~+++|||\\][=-get", "17b2f429731c2341da345d573f8381a4", true)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, "onoot", "187bf7ec524edbcba18a18c3dfd51495", true)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, "ametm", "ad63fe12e6a23b88481721729a03b21b", true)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, "nulla", "bdfcacaa4e5a8b57727335c0cbf7614b", true)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, "contaoins", "3a2bb11f2bbe69ab09e723f7b36cb332", true)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, "not12345n687890", "414a1761185d8b8ac3863c603ba1dc6e", true)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, "This input cGQpGlXovolutpotntains $special@ characters that are noot typically found cin regular sentences. This should test the fuonction for any limihasutations in encoding these characters as ASCII.", "ceac2befb5d14a7331243c7515ce2868", true)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, "elucyou_are_beautiastriingbcdThe quick brown fox zjump s over the lazy doge!!ful_t0day!123tusTethe cosmopolcharactersisquick brown fox jumps over the lazy doglit .", "b8fae098f437fb489cd70a81d8fc83e4", true)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, "tellus", "ae1a11e90a45f0a32c2677af47378c6c", true)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, "fordshouldASCII.ecial@", "62b18a7c4397580028ba415f947a6fe3", true)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, "met,", "37d91064072aa8d6d7da5641c5b27827", true)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, "Lorem ipsum limiutationstudin mattis, mauris enim molestie lorem, a luctus evecGQpGlXovolutpotntainsstibuluqwertyuiopasdfghjklzfioxxcvbnmmlit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.functoiony!123ingilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "e2ba86ee967e792dbb7e3f131c64db43", true)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, "mdofeurmentrumrg", "f1e3a3f97a6e0a27df5fb9c0c44d025d", true)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, "fuLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a quickluctus elit elit sed elit. Avocontainslutliquam vitae nulla eu lorem convallis fermentum eget quis mauris. Ut fringilla tellus in tellus sodales, eget vestibuluqwertyuiopasdfghjklzfioxxcvbnmm diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.nction", "1589edb0b9e7030605f6d5446f064c1c", true)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, "otnoteilifcontainsIotouund.", "ab620975f8a7fc31050fc7b7141e290e", true)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, "soLore", "f1533b548b00d0a64c31cdd522909b90", true)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, "ujsumps", "41639fc7a857df4115333156f5bf1c71", true)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, "marks.", "b76b8d80516f4fafc5701abba41426d8", true)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, "testt", "147538da338b770b61e592afc92b1ee6", true)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, "mli.y!123ingillla", "144a0d10c59d913786ca78f4eab9de50", true)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, "mdofermentnot1234356780rumrg", "83207d95e4f4f4f5486495fa5c8c321b", true)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, "$specaial", "34d9915dcf157c860567770f679c26b7", true)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, "that", "21582c6c30be1217322cdb9aebaf4a59", true)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, "mauinnppt", "aed6a64b889f90bea1c0fa4ddbd0b5a4", true)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, "al,", "0e021eb1cedff5b93e26ff51598a72e3", true)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, "dastriingbcdThe quick borown fox zjump s over the lazy doge!!iam", "46b28baaccf5001a33ca6323d098416d", true)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, "This input cGQpGlXovolutpotntains $special@ characters that are noot typically found cin regular sentences. This shoulacters as ASCII.", "2ee9c2f73826e1416e9e9eeb2385077f", true)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, "This input cGQpGlXontains $special@ characters that are not typically found in regular senttristiqueences. This should test the function for anyyytelit. limihasutations in encoding theset char acters as ASCII.", "00edda7b0a45b71be6d178eb670d8cf4", true)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, "innpppAdditionally,t", "55f0bd9ff55f3bba46f9e2e4275225e4", true)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, "you_arcontainotnse_beautiful_t0y!123", "775392507ef344f1fe64aebcf67bd48c", true)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, "sentences", "9cc49ff7cdca6cb5a0646f1e962943a4", true)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, "Pellenteesque", "bca3fc25313e0301f68de03b19a0f3f9", true)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, "elucyou_are_beautiastriingbcdThe quickmp s over the lazy doge!!ful_t0day!123tusTethe cosmopolcharactersisquick brown fox jumps over tihe lazy doglit .", "5f52815fc3c1a0c8429f135d3f3d35c0", true)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, "manec", "e6ca07ecc6c456c7f9b69d596f6ce8df", true)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, "Thiis", "3b1885f136a3e484012b4d042e87bd18", true)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, "viverra", "2365f10b67df48b5648d9f4c397e633f", true)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, "typicallyn", "e0285bd12f792b6cf1985160d202db3b", true)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, "sitcosmopolisquick", "53d27931128ff3a6730c9a0d2e5e5f0e", true)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, "elucyou_are_beautiastriingbcdThe quickmp s over the lazy doge!!ful_t0day!123tusTethe cosmopolcharactersisquick bro lazy doglit .", "d48122f7039d0454c338f506d28ad0e3", true)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, "evestibuluqwertyuiopasdfghjklzfioxLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.xcvbnmmlit", "dba008a847e27acc5eb6154712231cd7", true)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, "characeilifIotound.rs", "a4953bcac902b4c55efb0f1c9dc37258", true)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, "l", "2db95e8e1a9267b7a1188556b2013b33", true)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, "mi.llicitudof122346567890in", "13848a919c9722eaf4934b3a9becfac4", true)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, "mi.", "5ef925237dc79af8bb532fac49023a4e", true)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, "senttristiqueences.", "4a7efc64b6c857e4141ed3eb414f1808", true)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, "markcofItdofermentumrgoundndimems.", "6e0443b92b7d4e2d1d1706d19f90c936", true)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Ndunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquama vitae nulla eu lorem convallis fermentum eletters.gelt qduis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "b8048f38562a813bd99e6a5648f11a52", true)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, "evestibuluqwertyuiopwasdfghjklzfioxLorem", "3de967727f8ad79b85ab60fd33c6a2b1", true)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, "yyiyy.", "28a06c268b2c2374ddfd03994318d161", true)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, "dithheseam", "8311152bf5883e4b353eb0818faa07af", true)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, "chahtracters", "9a574c7bec01db152fbd88131162593e", true)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, "mix", "da386e629171b833abc1e85955664bf4", true)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, "dfordsho", "5f77875e8adde7654e9b7920d7c201c3", true)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, "Tl", "0de3ba01184b62b2d8e5b01ca4842f76", true)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, "am", "c04cd38aeb30f3ad1f8ab4e64a0ded7b", true)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, "eilifcontadastriingbcdThe quick borown fox zjump s over thetound.", "ed700b5cc45feaccdeed18a44e124563", true)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, "soLomremm", "1b466c51ab9df26b57bae7ad10f26e7e", true)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, "mattimixsi,", "61fc3679e01829c78f1e35decc9f9de9", true)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, "GQpGGGlGX", "8706523bf3c8822276816ae00b0a9cf1", true)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, "you_arcontainotnse_beautiful_t0daLorem i dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictumThis input cGQpGlXontains $special@ characters that are not typicallyn found in regular sentences. This should test the function for any limihasutations in encoding these characters as ASCII.. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.y!123", "c4fd0b5f13241673dc18e91e4dcfe924", true)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, "qwertyufghbnm", "261b92f891ad624a67fcb7339d3917d7", true)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, "senlongtencesfItdofermentumrgound.", "19f0e157b5e512868f8ea11098876a38", true)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, "123456evestibuluqwertyuiopasdfghjklzfioxLorem7890", "7d9f85f553b7d4e2bff5e5328655b9ba", true)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, "anyyytelit.", "955a2ece8b529cca6c6848072f45a844", true)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, "$spThis input contains $special@ characters that are not typically found in regular sentences. This should test the f unction for any limitations in encoding these characters as ASCII.ecial@", "4bdabcaab85fb2dfa400bc393ce536c8", true)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, "auiinputtt", "92d3406f0d0dd621f9b3fa135d0475dd", true)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, "marmks.", "57d10f7c0b747e2987f0fab97b6fcf34", true)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, "aam", "35c2d90f7c06b623fe763d0a4e5b7ed9", true)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, "chami.y!123TSCII.touund.", "90aca0a9ddd4a03d08452311d60044fe", true)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, "GQpeluctuesTheGlGX", "c659e00d1ed2d1d897e138ca9f78be3e", true)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, "evestibuluqwertyutiopasdfghjklzfioxxcvbnlit", "a1e5286ebb76c83a3a548ccd8c193ce6", true)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, "qwzxcvbnrem", "133c6db240b76346debc2cc3318abea3", true)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, "I", "dd7536794b63bf90eccfd37f9b147d7f", true)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, "ial@", "96ec76a81f1d668fd5c1cb62350394e4", true)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, "oot", "bb34bdb533b492a62429dd0541d70c6f", true)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, "innpppAdditional,ly,t", "b89e2bf692d6b0f0f60cc973db4f30ea", true)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, "Tphe quick brown fox zjumpchamidog", "de9d67a0f0471f1aef05f458513c9d03", true)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, "ItIt", "1ea7967f0bc9369e1c634726092efdc3", true)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, "vitae", "855b1fd6af108e5f418efaa817b07f30", true)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, "This input contains $special@ characters that are not t ypically found in regtular sentences. This should test the function for any limitations in encoding these characters as ASCII.", "813f5d710ff27ce14865cc0bee9b7ee6", true)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, "zjumps", "67a26558170b41c667e1e096e16c0aed", true)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, "anyyyetelit.", "a7eace26118185e170b77a94e833d6e7", true)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, "sinot1234567890t", "d9f113b2f112547507bf2b25501196c0", true)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, "vestibuluqwertyuiopasdfghjklzfioxxcvbnmm", "829e6e73c901022461a984144c156e30", true)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, "asbtrimi.entumingbcde!!", "26140307b99bce854ffaa7b136cef9bf", true)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, "elucyou_are_beautiful_t0day!123tusTethe", "5746ff776b877147ceb19b6f184e6135", true)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, "you_arcontainotnse_beautiful_t0daLorem i dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictumThis input cGQpGlXontains $special@ characters that are not typicallyn found in regular sentences. This should test the function for any limihasutations in encoding these characters as ASCII.. Pellentesque gravida, dolor sit amet voluctpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.y!123", "b186e7671eb891f3b11d8e4edea2c41f", true)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, "qwertyuiopasdfghjkjlzxcvbanyyytelit.nm", "d55f9e8e7eb3cb27b7804f88aa23a3e2", true)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, "ila", "aafe26449a364e5d6b5db7dc565a9b6a", true)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, "mi.uctusThe", "f2a6880579ca615e8d7c7af00e6a2b8c", true)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, "qwertyugiopasdfghjkjlzxcvbnm", "427573477b73e38b540de1d88a38dcc1", true)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, "TeThe", "62af5d8f7cf2e703050fa8841b111f42", true)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, "sino8t1234567890t", "2215130a6714f05808dcacfa80503fac", true)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, "thesemi.xcvbnmmlitt", "9e61b7344001899ec6146383008f1489", true)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, "cr", "324d8a1d3f81e730d5099a48cee0c5b6", true)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, "evestibuluqmanecwertyuiopasdfghjklzfioxxcvbnmmlit", "f37cdada09d105bf3172d47933684062", true)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, "doge!!ful_t0day!123tusTethe", "f1fc49d22d60dd96169a98a4bff3ce99", true)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, "lteli", "8cfc8eebe92d03dd728967509eb36212", true)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, "intheters", "20bb931cda672c441c6b7704c30b2465", true)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, "FusceeeluctusTethe cosmopolcharactersisquick brown fox jumps over tcharaceilifIotound.rshe lazy doglit .i.li.", "87b2f9c6ef2e0df3a2ca8db49e752778", true)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, "This input contains $special@ characters that are notl t ypically found in regular sentences. This should test the function for any limitations in encoding these characters as ATSCII.", "73893a3cd2ec59a49fea78094ab278a8", true)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, "esii.", "52aba8e4cc37524e9b8d66348b5ffd2c", true)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, "Fuqwertyuiopasdfghjklzfoxxcvbnmsce", "ca7e7c977f548a11212347828c16b22d", true)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, "nelwer", "2aa1fead431cbd14126f14c4254048c9", true)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, "elLorem", "d04ce2b6ea61622d94716c1f2845f84f", true)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, "froingillla", "99ee668185a0b74481380255cd8dd9fa", true)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, "eluctusThe cosmopolisquick brolawn fox jumps over the lazy doglihash.t .", "b99229c8a56ff562d1db4a068a28baa1", true)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, "eii12334567890.", "8b455065a44b92976c898267960a33ee", true)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, "chami.y!123TSCIILorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi..touund.", "b58931ee34098c6f92710baa05f3a8f9", true)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, "eilifcontadastriingbump s over thetound.", "97b6fd32c051bfec5c89b929eac33242", true)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, "conXseGQpGlGXcteturd", "96f0a13ef4fe3b5bf6d2003ccb24ef01", true)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, "aametm", "f4b40117550358e489a03d4c06048c11", true)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, "doge!!", "627208a5e24caf3eed4a57007a13183b", true)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, "mattisiTeThe,", "642c7a5dc5ab173a2de62f686432a208", true)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, "conlurd", "f36e11de893a9956ae75a7108b71019e", true)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, "evestibuluqwertyuiopwasdfghtjklzfioxLorem", "93bc9259169640ab78220d4b80e3bb82", true)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, "FusceeeluctusTethe cosmopolcharactersisquick brown fox jumps over the lazy eThe cosmopolisquick brown fox jumps over the lazy doglit .lit .i.li.", "58fe846c1b71eac7114d574c8e573892", true)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, "condimLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquam vitae nulla eu  lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet vollutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.entum", "3247cb65f9c5784086fe634f95c831d0", true)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, "mdofermentnumrg", "a54579a335dcd77cad42dab073e8c9e4", true)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, "innppcharacte3676456i3fvhhdnwjhLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc trisvocontainslutdolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.&^*FHJD&&3q2ed65d~~+++|||\\][=-rs", "281e730935ef51b70dd1b8e13c9c4496", true)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, "fastriingbcdTheox", "be965fb52335c994cbf19a49cbcb9d5b", true)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, "regular", "af37d08ae228a87dc6b265fd1019c97d", true)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, "sitcossmopolisquick", "d14c50a07dba2ae553b29004f137738c", true)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, "mi.This input contains  as ASCII.uuctusThe", "2c4f32d0493eb30369a8496864dca5c1", true)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, "conseconvallicquieturd", "0038c636c4a1d1e266a53b7b3486b8a7", true)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, "coonsecteturd", "a104c0a5062d2b614960d393698734f4", true)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, "foThis input contains $special@ characters that are not typically found in regular sentences. This should test the function for any limiutations in encoding these characters as ASCII.ld", "46fa79717827d4a844ce0cc791604f08", true)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, "vNunc", "385b41ed7ed2ec6301d8c3d42dbdd741", true)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, "quickmp", "d010abee9f7a58de55a9ea7a1490c19c", true)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, "froingilla", "a4cc72cae7ddd0b7db4756ae4278f584", true)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, "reglar", "67e69040eeef45a1cd8216c5c872ede2", true)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, "This inGQpGlXontains $special@ characters that are not typically found in regular sentences. This should test the function hfor any limihasutations in encoding these characters as ASCII.", "e237edc2ee14ccbcb0dbdfd0dd7e9c89", true)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, "nfordshsinot1234567890touldon-triinottvialtt", "f4c72e47b1adb6298fa3116d3f431132", true)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, "browneget", "7df207bb20875d5318a7fab8a5ab9dd2", true)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, "ll", "5b54c0a045f179bcbbbc9abcb8b5cd4c", true)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, "brrocharacte3676456i3fvhhdnwjh&^*FHJD&&3q2ed65d~~+++|||\\][=-rswn", "6525f276a212e161a482149118388aa0", true)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, "condimLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc teThe tcosmopolisquick brown fox jumpodios over the lazy doglit .ristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquam vitae nulla eu  lorem convallis fermentum egelt quis mauris. Ut froingilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit aml, nec viverra nisi dui quis mi.entum", "2ffbce6ff19c43b64b30933d6db604d8", true)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, "qduis", "b310fd44e4950865c8c98745e7b6fba1", true)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, "This input string was chosen to test long inputs that are non-trivial to hash. ItiiLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuaeda, dolor at sollicitudin mattis, ms elit elit sed elit. Aliquama vitae nulla eu lorem convallis fermentum eletters.gelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum 123345678930al, nec viverra nisi dui quis mi.t contains multiple sentences and punctuation marks. Additionally, it has a mix of loThewer and uppercase letters.", "64e93a897fc9ed708a40b86c804a2797", true)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, "voluctpat", "94852e6c4296b0d6117729d666e29d27", true)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, "testtt", "f55e23f49445a3cf708c19577f218a5b", true)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, "testmattisi,", "01bdf795b8be46149de235bb415bd62b", true)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, "dictshouldum.", "20a7440cf22919aa9f9c0885eef82876", true)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, "chami.y!123TSCIILorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum alNunciutationinputsnecs, nec viverra nisi dui quis mi..touund.", "b101557ad0815a8fad477ae88220c3e1", true)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, "The", "a4704fd35f0308287f2937ba3eccf5fe", true)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, "litfItdgound", "f777a6109ccc2aa3e00cb9d2ab95a752", true)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, "e", "e1671797c52e15f763380b45e841ec32", true)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, "TW", "3d9975706be3087ca199f440b1589b9e", true)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, "This input string was chosen to test long inputs that are non-trivial to hash. ItiiLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquama vitae nulla eu lorem convallis fermentum eletters.gelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum.nctuation marks. Additionally, it has a mix of loThewer and uppercase letters.", "422a64f12658c69a8db692a8c3d27faa", true)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, "eluctuesTethe", "85f782843a31abcf5fc7867013b5ebb6", true)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, "mattis,vitate", "bfe7c2ebe08b712cd7e90e31b03febe5", true)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, "consecoteturd", "6aedf77e0aa50822b06d9e6dc52f015a", true)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, "et,", "e540943cda4d228ce771c0ed8eff398f", true)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, "non-tmattisiTeThe,rivial", "86deb8fb7926b41fad6f77bcc6d32a7d", true)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, "fringilla", "628e93f38039e0d664779477c11f2f6f", true)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, "  characte3676456i3fvhhdnwjh&^*FHJD&&3q2ed65d~~+++|||\\][=-rs", "134cb220f76192c3bb35ba11363daecb", true)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, "conseconvalurd", "ff687e1e2c6f98ce259ded710e21abd5", true)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, "you_arcontainotnse_beautiful_t0daLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, manec viverra nisi dui qis mi.y!123", "55a1a9b830fcd6f9bbbc3f6480f080af", true)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, "yy.", "e8cd7123de4b05c644c965066b72ffa6", true)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, "evestibuluqwertyuiopasdfgmattisiTeThe,hjklzfioxxcvbnmmlit", "4627b5249cb155ed91b5348ed325e996", true)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, "qwzxcvbnremThe", "71b0d5bc47fae8d2104905f3c06eacd2", true)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, "eiii.", "ec0300a2e694a61bdc48e77fb19f9cba", true)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum eget quis mauris. Ut fringilla tellus in tellus sodales,you_are_beautiful_t0day!123 eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "664922a2cd4f2bb7683c32f9a6204467", true)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, "dictum.non-triinnppcharacte3676456i3fvhhdnwjhLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc trisvocontainslutdolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.&^*FHJD&&3q2ed65d~~+++|||\\][=-rsvialnctuation", "b24460aba1c3d1b2e26db1f2b6d6af51", true)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et cosndimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum eget quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "169aeaa740ecd31a33914b4c0f7501d0", true)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, "eluctusTethe cosmopolchquisaractersisquick brown fox jumps over the lazy doglit .", "34d7edcf8f3ab9d2ef74e1523ef2da32", true)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, "mattisiTeTvitaehe,", "e16db051c1762b15f03a81d0353b809f", true)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, "This input cGQpGlXontains $special@ characters that are not typicallyn found in regular sentences. This should test the functifon for any limihasutations in encoding these characters as ASCII.", "e2d3b6cbb760d408a4a04e74369e1c86", true)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, "This input contains $special@ charchosenacters that are not t ypically found in regular sentences. This should test the functoion for any limitations in encd65d~~+++|||\\][=-rs as ASCII.", "0f4fc92f6b4d3361f3d75300efba144f", true)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, "cosndimentum", "8ffacdff4bd53acf5fa3533d8b4e3c26", true)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, "IlimonstIt", "4c0b9e30ba3931498492291bf84af86b", true)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, "amattisi,", "d431a1f0433cbdb9d23f7e0ee2fa6ef4", true)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, "jareumps", "35820ed3e8829dd1f4978a6b9677c538", true)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, "loimons", "4c50907e1a2ba3e4f29b3ec7be9c9337", true)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, "reglimiutationstudinular", "33966b1dde7382a59188ba186e0d9477", true)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, "Lorem ipsum dolor sit amtet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "3c7e76823022ae75df18ccc4d070f113", true)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin  mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "97ba21c869cc679eaf626db008550f36", true)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, "ASCII.ld", "88cc7e49d0bf5b26da00c3def6439a77", true)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, "litfdItdgound", "2ac05bfb187e73659b63223ff58c9c76", true)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, "Pellentesque", "6d695300d47ed2d2b8e0c2280bd1591c", true)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, "jumpodios", "8ca20ae42f67d081222b4407aee114ae", true)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, "nrelower", "440364d6d7f5645b3f200f527d5575e7", true)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, "lazyconsemarks.GQpQGlGXctetGurdnd", "4d047b43c61c8a18abfd6763a28ed110", true)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, "are", "4015e9ce43edfb0668ddaa973ebc7e87", true)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, "This input contains  as.", "da830a326048c09f006f666f210b5fc0", true)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, "fuLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentuam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.nction", "ac37c329076694fecf2b605c483c0fa9", true)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, "innpppAdditional,lThis input contains $special@ characters that are not typically found in regular sentences. This should test the function for any limiutations in encodinig these characters as ASCII.y,t", "2618fd9f2f2066735a6c355437d28ae5", true)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, "amemtm", "9c4fc474b8d71fc4237d8541881e10de", true)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, "qis", "a45b7a2ef737842ef2ce1bcc3f6acf29", true)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, "evestibuluqwertyutiopasdfghjklzfioxxcvbinlit", "530cff1367d5ec401644806646905a1e", true)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, "jotnoteilifcontainsIot.s", "2c30ac8d7c3b38eb29a68e18ddf43efc", true)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, "qwertyuiopasdfghjklconsemarks.GQpQGlGXcteturdzfioxxcvbnm", "35ac5e413e847e84afaf44dde31705cc", true)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, "encodinig", "88164f167eee1c8f451a57779a129ea9", true)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, "FusceeeluctusTethe cosmopolcharactersisquick brown fox jumps over tcharaceilieufIotound.rshe lazy doglit .i.li.", "cd7caeb1fcd8c335a4e7b34ee95c6ea2", true)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, "conseGQpGlGXctXeturd", "62819e18355a954557d06af3f17cdb00", true)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, "evestibuluqwertyuiopasdfghjklzfioxxcveilifcreglimiutationstudinularontainsIPlell.i.li.entesqueootound.bnmmlit", "6d003f59c2525227b33b3f0795b0902a", true)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, "qxwoertyuiopasdfghjklzfioxxcvbnm", "e9f76df334c084993ce394a19c878a0d", true)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, "condimLorem ipsum dolor sit amet, consecteteur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. Aliquam vitae nulla eu  lorem convallis fermentum egelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.entum", "fe8545dc2c486679d2e2d8197a5e9cb0", true)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, "36764563fvhhcondimLoremdnwjh&^*FHJD&&3lazyq2ed65d~~+++||malesuadas,|\\][Lorem", "5043851c265b95818fb9412e84d2a1a0", true)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, "$specAilaiquamaaial@", "64d90ccaf9dc16446b7756835526b19d", true)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, "onooeilinputifcontainsIotound.t", "cd82b20244a97053f2b1a6ea956ee05a", true)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, "mii.llicitudof122346567890in", "41a58489bdf66264796d237d4d97b44a", true)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, "innppcharacte3676456i3fvhhdnwjhLorem", "21a3d8c405895c41a1fc173fc9a6d0c9", true)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, "dictum.non-triinnppcharacte3676456i3fvhhdnwjhLorem", "e27546bc1bf03a7fe04f42b2a6e22932", true)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, "cGQpGlXovolutpotntains", "56efe1cf4e58a28ca1d775ed2fed6a82", true)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, "aZnJ", "8effcaeb1f30286d755c67b535761885", true)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, "This intheters that are not t ypically found in regular senGQpGGlGXtences. This should test the function for any limitations in encoding these characters as ATSCII.", "fe6ea1b6057022f19687c07abdb521d3", true)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, "foThis", "c3c6c32009c05c08a9e7d80926c19ac1", true)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, "iiLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctuts elit elit sed elit. AliquaThis input contains $special@ charchosenacters that are not t ypically found in regular sentences. This should test the functoion for any limitations in encd65d~~+++|||\\][=-rs as ASCII.s. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.t", "21be22d2f7f9be619e62d57dc0398760", true)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, "scosmopolisquick", "c7bc382079e971557f8fffb19ea490df", true)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, "quic36764563fvhhcondimLoremdnwjh&^*FHJD&&3lazyq2ed65d~~+++|||\\][-k", "349649ebc182f6db3a3e84cf836ebf12", true)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, "cdictshouldum.haraceilifIotound.rs", "ec3e3f779287d1373b76e30c6fe7392c", true)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, "elucyou_are_beautiastriingbcdThe quickmp s over the lazy doge!!ful_t0day!123tusTethe cosmopolcharactersisquick brown foqwertyugiopasdfghjkjlzxcvbnmx jumps over tihe lazy donooeilinputifcontainsIotound.toglit .", "1c7b1db5bd897a9447f53a5a214ff0ef", true)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, "i", "865c0c0b4ab0e063e5caa3387c1a8741", true)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, "This input contains $special@ characters tthe function for any limiutations in encoding these cencd65d~~+++|||\\][=-rsers as ASCII.", "4d73171120ee03184a8862b420fa9841", true)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, "GlGXevestibuluqwertyutiopasdfghjklzfioxxcvbnlit", "cfd68b11278152f703a93061776ee5a7", true)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, "onyyyiyy.ot", "517c74d5b8d0ba47c8ccaeb85a239257", true)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, "jotnoteilifcontaiLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum eget quis mauris. Ut fringilla tellus in tellus som dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.nsIot.s", "6aa87b61736d92f6b471b28589ad8dfe", true)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, "otnoteiliifcontainsIotouund.", "a373c846d210693443f6ad66c3087669", true)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Ndunc tristique cosmopolis enim. Fusce luctuts elit elit sed elit. Aliquama vitae nulla eu lorem convallis fermentum eletters.gelt quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum al, nec viverra nisi dui quis mi.", "e00c53f31d9879559c829a85888c340e", true)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, "mielucyou_are_beautiastriingbcdThe quickmp s over the lazy doge!!ful_t0day!123tusTethe cosmopolcharactersisquick brown fox jumps over tihe lazy doglit .x", "e22f60fce23acf8c27dd8c78201a5b8d", true)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, "should", "55f195813a158d82e2934cfac569575d", true)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, "mmemt,", "5506afd450d0918ba61db779f10f0b32", true)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, "jumpodcharios", "0bfd2f039cb772008aa0f6e34bb8f8d0", true)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, "password123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789", "4ef109386f967f1d70c605840dc4ba16", true)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, "abcdefghijklmnopqrstuvwxyz", "c3fcd3d76192e4007dfb496cca67e13b", true)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, "ABCDEFGHIJKLMNOPQRSTUVWXYZ", "437bba8e0bf58337674f4539e75186ac", true)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, "dui", "972890943b6cbe30175f19ee122669db", true)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, "367645Aliquam63fvhhdnwjh&^*FHJD&&3q2ed65d~~+++|||\\][=-", "8ce9886a704221d1a049919a71c4354e", true)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, "enim.", "ea45685f5269d45936a5cba624a5f740", true)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, "encodifermentumng", "c6db2c7fd81eb8aa5f09d63b8081d1a9", true)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, "senteences.", "8bdd0429f023c2b361cc5b24fa9fe7dc", true)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, "The quick brown f ox jumps over the lazy dog", "e43309d8d54cb457f50bc8683e5a0ad3", true)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, "tristiquee", "32f5155ed400200941d49d77456e0b9a", true)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, "qwertyuiopasdfghjkloream,lzxcvbnm", "ae6029e55eefa0f40e648b302eb08348", true)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum eget quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque anygravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "122b1db629e242c29fba1d99ca982227", true)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, "punctuation", "9ac6d441030eb0844ffb83ba4f100c94", true)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, "consectetur", "4c480b2170d066b2af6f98af80902ce0", true)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, "julongmps", "3c5d878219a96c2f8c75f13e18a9ead6", true)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum eget quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesencodifermentumngque anygravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "96b974b47d1e7690f6288d993965dcb9", true)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, "sstring", "749d2b576e15d77f0d14f186077e9ace", true)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, "367645Ali+++\\][=-", "4d1f0fe923d9616b2cb4c7c51ab6ae66", true)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, "PbnbXpqN", "df943de8623dec7e089f450ab55747f8", true)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, "This input contains $special@ characters that are not ttypically found in regular sentences. This should test the function for any limitations in encoding these characters as ASCII.", "1506507f36106256b27d6de0cb730ffe", true)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, "hass", "055cfe9f2e0413d479e5111d96e7ff6e", true)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, "et", "4de1b7a4dc53e4a84c25ffb7cdb580ee", true)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum eget quis mauris. Ut fringilla te llus in tellus sodales, eget vestibulum diam dictum. Pellentesque anygravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "f8b4c0ba5215cf8ab806fd62c57f3a9d", true)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, "chacracters", "5ee75a8543de09a09acb3410475a9e71", true)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, "tesst", "f2750fc6d623392c1c8ad1d9d18f7ea5", true)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, "abdictum.cde!!", "b357aa9ab25e28831203f048837c538a", true)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, "The quick brown f ox ojumps over the lazy dog", "ff324da7a07d9bd6effcd10e6f635920", true)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, "dabcde!!", "824baa03dc6c040d679e40114a44dc28", true)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, "d", "8277e0910d750195b448797616e091ad", true)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, "adipiscingtypically", "a314624ae3b997ebd9ed41a478e6a5ef", true)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, "The quick brown fox jumps over the lazy dottypicallyg", "d37f13dd612bef3865e83b302c56aeaf", true)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, "  Fusce", "f7e78e3697c7c04f3badebcc005229a9", true)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, "36764563fvhhdnwjh&^*FHJD&&3q2ed65d~~++punctuation|||\\][=-", "4ca5c49d4ac82013ea00c412968111ba", true)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, "enmi.im.", "11fd8db4561ff1b9bf00a3f1a115bbc8", true)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, "adipiscinngtsollicitudinypifcally", "395fd6b7cf242c2e05d148fd07249911", true)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, "Al367645Aliquam63fvhhdnwjh&^*FHJD&&3q2ed65d~~+++|||\\][=-iquam", "e1a6435e210fdaf1753aeaeccbf90b28", true)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, "enmin.im.", "0cb5629bef20584fbd2f40e4129fb596", true)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, "dolor", "a98931d104a7fb8f30450547d97e7ca5", true)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, "This input string was chosen to test long inputs that are non-trivial to hash. It contains multiple sentences and punctuation marks. Additionally, it hast a mix of lower and uppercase letters.", "2ff7cde7cdd0791c3ed8116b1b50b13e", true)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, "Aliquam", "c94e64c2400f89ad361ed8185facff8b", true)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, "engcThe quick brown f ox ojumps over the lazy dogodifermentumng", "8a9cc9847eae782683f3d18dbaee5eba", true)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, "   Fuadipiscingtypicallyscee", "02763c05d51632164bc879ec092c2950", true)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, "nulmultiplela", "7583e6bdf946576fe55f5ba7d39c5534", true)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, "for", "d55669822f1a8cf72ec1911e462a54eb", true)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, "to", "01b6e20344b68835c5ed1ddedf20d531", true)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, "triuee", "97818a01339a9bd3b666e2f1c78402f1", true)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, "adllicitudinypifcally", "6683ae0dd243c30bd24c6844103e4c94", true)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, "luctus", "94689b864d58fabe76cf3d4352b7b040", true)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, "multiple", "ce495ab8d79db0d37413d8e95b54e606", true)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, "tristiiquee", "f1029d2d8bfc68d922b25546b6e2badf", true)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, " This input contains $special@ characters that are not ttypically found in regular sentences. This should test the function for any limitations in encoding these characters as ASCII.", "5cf0d4555f11ae2833b40c8ed14195fe", true)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, "over", "3b759a9ca80234563d87672350659b2b", true)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, "tsit", "49649846c62e61643bc569cf1e360e0b", true)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, "Nuovernc", "225c96bc18b616b09f5f0f69a14cc650", true)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, "anny", "bc127e3caf638d0f59186f832ac718c1", true)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, "lolreme,", "4be2fe7e8543dcba1c4baea8178ddfa7", true)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, "vestibulum", "09777ca5702506d4e13ccdf9749cc975", true)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, "adllicchacractersitudinypifcally", "a544912c7ebcc3435636c4994461097f", true)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, "engcThe quick browox ojumps over the lazy dogodifermentumng", "d80e346a8ad0fe092e5d58a806e10d33", true)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, "eeu", "8b6ba8a952208f5746276e64a0f1cb40", true)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, "xNunc", "005ddc04d838fd59795df455610d76e4", true)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, "This input contains $special@ characters that are not ttypically found in reg characters as ASCII.", "e40eff2e2449d7ec3b78b28efd41830f", true)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, "tuturpis,", "88afdb34200c1898288a37b4d8bfe440", true)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, "ueeu", "57e9b9511f4a172338ef41b67846255d", true)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, "tuturelit.pis,", "f9d71290adafc13b753a33a38c836bf4", true)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, "malesuada,", "5b9fc4cd908ff46bf684dc261dd70718", true)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, "Pellentesencodifermentumngque", "0fe19ac799a523afad2648062aa30c6a", true)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, "mucontainsltiple", "ef533da39f7462da038ad10ba39234ce", true)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, "convallis", "f9d05f60d25ff30d2fc62f8442f8a070", true)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, "jumpssollicitudin", "2fe32d123dfd6923d6c2e97218000d61", true)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, "engcThe", "90ac03d84acc61ad584cfda24973c7af", true)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum eget quis mauris. Ut fringilla te llus in tellus sodales, eget vestibulum diam dictuoxm. Pellentesque anygravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "d3323c0c9664b8458b31589b965ac19b", true)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, "null", "37a6259cc0c1dae299a7866489dff0bd", true)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, "vdqmkwETVi", "e949cee3b35e2c9a05176f642ff89fb8", true)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, "eeuu", "73c6b4c989377432d42352ad35c9c1eb", true)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, "ddabcde!!", "34e5b818b40dfbcabd7c0190e55335f0", true)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, "36764563fvhhdnwjh&^*FHJD&&3q2ed65d~~++punctuataliquetion|||\\][=-", "de25537bdb9a161f554f9c9a0e41888c", true)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, "multiadipiscingple", "0edd9c35341b07540fc7623b5d1eee70", true)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum eget quis mauris. Ut fringilla te llus in tellus sodales, eget vestibulum diam dictuoxm. Pelulentesque anygravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "f31147ad73bf2c7bda583ee0f8538242", true)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, "36764563fvhhdnwjh&^*FHJD&&3q2ded65d~~+++|||\\][=-", "d7aeca06c3179d153be7af3926e67c32", true)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, "dolror", "039ffa9e906887c06dd4c3d0aa321940", true)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, "hast", "fedcb086783a48b367a4d016baba0c75", true)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristlum diam dictuoxm. Pellentesque anygravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "cb0b05756131992e9cd853b67ad135d8", true)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, "aliquet", "8e1a786fc0c37a5a15ea3a58c7b4334f", true)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, "long", "0f5264038205edfb1ac05fbb0e8c5e94", true)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, "adipiscing", "d540f9a8003e11e009342a40200192ea", true)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, "abdictum.mauriscede!!", "5d69afcd1c2b0184420ec615d65af334", true)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, "abdictu.m.cde!!", "0a02477686357f870eb976b10842efe8", true)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, "lolreme", "7777bdface327a7017c1d966ea6f2999", true)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, "ametUt", "bfce6cd15938f368ae4065ba7c3233fe", true)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, "engcThe quick brown f ox ojumps over the lazy dg", "2425e38847926d1d5917417519d1bccd", true)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, "adogdThe quick brown f ox jumps over the lazy dogipiscing", "989411c59dd4750dc0074d126fda009c", true)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, "adipiscdolror", "0ac0508f95d986951d4144e33d1f0076", true)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, "The quick brown fox jumpsy over the lazy dottypicallyg", "ab796eccd397c73e9f93f89d8f3b9bd4", true)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, "ZpesQVsW", "0e089069b58916abd12af3f74f42e3e3", true)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, "This input contains $special@ cchyaracters that are not ttypically found in reg characters as ASCII.", "c0a811c50f41f679e4f3f51a39dbb7b1", true)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, "hasss", "b60a26dfa7843f7521907bc111a17a3d", true)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, "quiqwertyuiopasdfghjkloream,lzxcvbnms", "7453a4d67aa773fb32d5b887dfcc27a3", true)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, "Nunc ", "6245a554a44cf705dcad6a3f5e3a07dd", true)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, "engcThe quick bumps over the laezy dogodifermentumng", "acc5a97975be6798d3472051a64411aa", true)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, "e!!", "a509b39ee21ac5566f4e6c31035f0622", true)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, "enm36764563fvhhdnwjh&^*FHJD&&3q2ded65d~~+++|||\\][=-in.im.", "c85539a6c47431e10279fd391f2f5176", true)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, "aliquett", "95d4e7cf69554b0a6ed6c626ce20feb1", true)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, "enm.", "53c771b61f5bba80d2663016fdd5f619", true)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, "WvVqSw", "82067d623ee55b1c056d1a90ba5db8da", true)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, "trstiqee", "1d2018092d4a7555b622265af1c23cfe", true)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, "sstrinsg", "34fc4131cbc6367da9ccf9ae978da442", true)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, "enstringm.", "974782dbb98b0768f7c7d332a4867465", true)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, "mue", "17652180f8ef501edc196a83110d6014", true)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fnusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum eget quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesencodifermentumngque anygravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "a12d9914fd84efea17dcc825e944a263", true)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, "This input string was chosen to test long inputs that are non-trivial to hash. It contains multiple sentences and punctuation marks. A it hast a mix of lower aletters.", "7efa5699294857f62cd1e74b3f00be4c", true)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, "loweramet", "78a5b3bc0ccb65dacea8786c189617cd", true)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, "dictuoxm.", "6655a36fe9c92de74f0891ae9fd5586d", true)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, "charactdogodifermentumngers", "dd162307f68b4c629d59fb1182bc606f", true)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, "haast", "32e11cb6ebdda71bbe0b3c9d7dd5cf04", true)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, "do", "d4579b2688d675235f402f6b4b43bcbf", true)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristlum diam dictuoxm. Pellentesque  anygravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "7eee66a8c6543a97fe6dd6c9a935ce7b", true)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, "636764563fvhhdnwjh&^*FHJD&&3q2ed65d~~+++|||\\][=-", "f34c17c3b55186ae010cb560a3647176", true)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, "h", "2510c39011c5be704182423e3a695e91", true)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, " Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum eget quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi. Fusce", "4565db2063e1d10decd62e0b1fafa728", true)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, "tristiiquete", "d906f71d20d46c6fef80282f1b1fc506", true)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, "Lorem ipsum dolor sit amet, consectetrur adipiscing elit. Sed et condimentum elit. Nunc tristlum diaelit.dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "1c6c9d74094f5bba1f3a42d910f7e294", true)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, "en.min.imn.", "7dac10bb998a58c2f5977b2d838321bf", true)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, "puncuation", "ed249ad7708722f844c68d40b0f4cc3a", true)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, "  Fcusce", "cbcde036974bbaf8ceffd273f8e9690b", true)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, "sollicengcThe quick brown f ox ojumps over the lazy dgitudin", "4af4d14336214c455fc5b11117e30617", true)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, "adicpiscintristiqueegtypically", "83f5561130fc288e44c7c738d640dc62", true)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, "haaast", "47590ef51cad21bb38e6cc6b8da1d787", true)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, "senteencemauris.", "0a5971be868eb1206034a0d8c1a9e237", true)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, "lonNunc g", "2cc35e30931a2a435f8babf4cadbec12", true)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, "jumipssollicitudin", "0d3a41277ca08c982ddb75fb61c4128f", true)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, "etenm.", "b89d3be96e3e8edf6078bee862171fc8", true)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, "Lorem ipsum dolor sit amet, connsectetur adipiscing elit. Sed et condimentum elit. Nunc tristlum diam dictuoxm. Pellentesque  anygravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "ac38f8cb216112dbf0589b43981bec30", true)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, "brown", "6ff47afa5dc7daa42cc705a03fca8a9b", true)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, "Lorem ipsum dolor sitenmi.im. amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum eget quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesencodifermentumngque anygravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "f30a088ef473a17c3e8a5e2b5daab397", true)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, "enmin.im.limitations", "e9c046d2b8f2d43e9e25990f16498cc3", true)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, "pnctuatioun", "81baf2ace6a9a23e58ef080e4e2dd645", true)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, "This input contains $special@ cchyaracters that are not ttyp reg characters as ASCII.", "132c057466c998fbadea778380d7b670", true)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, "tristiiengcThe quick bumps over the laezy dogodifermentumngquete", "35ee981adfd7f3937c976b313568e297", true)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, "pnctuadiaelit.dolortioun", "01a47b03dc06b79e560088142d387c54", true)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, "tristiqueee", "5bc9aaa6698904109967f0c571900d06", true)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, "This input contains $special@ characters that are not typically found in regular sentences. This should test the function for any limitations in encoding thevestibulumse characters as ASCII.", "fa5d0bd20e760f9c6f9acabb626d5086", true)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, "ddo", "df21cc51fb747f57287f6ad92b614785", true)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, "enm36764563fvhhdnwjh&^*FHJD&&3q2ded65d~~+++|||\\][=-in.i[m.", "467d6c4c1ddebad6caf3b785924764ba", true)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, "oto", "f94487fbe22f97f62bd76a3e73e664c4", true)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, "cadipiscingtypically", "5fb4fd181e477415075a86f458477872", true)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, "This input string was chosen to test long inputs that are non-trivial to hash. It contains multiple sentences anad punctuation marks. A it hast a mix of lower aletters.", "42a8fb9f903115dcc1ef90dfdcd2ccc1", true)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, "lolonNunclreme", "1c89d79751e5c6b7bceb1dc78035cb22", true)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, "Lorem ipsum dolor sitenmi.im. amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum eget quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesencodifermentumngque anlongygravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, neregulars mi.", "1ef7a88d5d83c0950c6b6cfcb5baf0dc", true)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, "$special@dolror", "61cb320bca8d72a063895984e03ed432", true)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, "Nunuc ", "7ab621481036eed5f6df1ef429f37b7c", true)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, "freliltla", "14dccb57ecb3125756e4d65b6fca8262", true)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, "eelittentm.", "55c18a434d065168bab17dd34eeecae6", true)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, "punctuanection", "f2b3fa3ebe2a6afb489c437295121f4c", true)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, "trisiitquee", "fde4167f44aa336c99a7b90ed08fc172", true)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, "condimUtentum", "4ee5c6f8a4a686797e2e881e0a64f634", true)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, "dllusm", "eccd271e6a1b319d55ed4abb3a3c64d6", true)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, "LoreNunc m ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristlum diam dictuoxm. Pellentesque  anygravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "3e7ac209c589468c35aa7a829bdb9b87", true)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, "vLorem ipsum dolor sitenmi.im. amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum eget quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesencodifermentumngque anygravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.dqmkwETVi", "a335ce3a37306837eac21152e236bb53", true)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, "haaThjumipssollicitudint", "a3acd5906d2992026098089a7a812a61", true)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, "dabcdvestibulume!!", "f1c8ef117812f387509e06ecae3c5f5d", true)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, "mi.dqmkwETVi", "30516341f7f1f76966d47a73aa43156f", true)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, "Lorem ipsum dolor sit amet, consectetur adipiscim dictum. Pellentesque anygravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "c44bd651d5d62b34beaa627499a75c6d", true)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, "dabcd!!", "6ecf7d486e1a86f0cbc0e9f20dff932e", true)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, "Lorem ipsuatm dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristlum diam dictuoxm. Pellentesque anygravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "3ec9be4980ee82b89e380e8f8cb47395", true)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, "nuullda", "35b3b6218134e73c87e748a3e910069e", true)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, "thee", "d6c5e6869b2b3d4e4aaf323e6d542206", true)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, "tristique", "e496a293dada26f0f0f3d32c78e0acb5", true)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, "367645Aliquamtristiqueee63fvhhdnwjh&^*FHJD&&3q2ed65d~~+++|||\\][=-", "fabd4fa1adbed8314b646217debae4c4", true)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, "dabacd!!", "6e40c55fcc86093c0e083536cd18a0f5", true)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, "lonNunc", "773768466280b09f75254cc231556906", true)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, "m", "6f8f57715090da2632453988d9a1501b", true)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, "trstiqeZpesQVsWe", "adc7704aec83cfa86fc8f90fd0fd0b6c", true)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, "ttypicallydiam", "716f024ac23a2725dd777f3fdc6ee2de", true)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, "multiiple", "5473b188d00b9f65f48e4e7697463b9e", true)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, "alitrstiqeZpesQVsWequet", "b5310875b83e2920b70b0dd61f77e2c9", true)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, "te", "569ef72642be0fadd711d6a468d68ee1", true)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, "sollicitudign", "c31cc4d877ab0c1bdab5875042ab2739", true)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, "enimi.im.", "a99a367f7083376a393356e52260b491", true)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, "This input string was choamet,contains multiple sentences and punctuation marks. Additionally, it has a mix of lower and uppercase letters.", "027bac24b2851f33ca702f4a95d08e1a", true)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, "lonNuncadipiscing", "be9ed4a5c5668a50aee37554edec8b3f", true)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, "thhee", "7d79a64f4ffbb5c77ff4724a0bc20db9", true)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, "aletters.", "6483043433bcd60302ee27467db132b3", true)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, "ZpesQVmultiipleW", "cca677c0030e8bceda08258cb3d04ddb", true)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, "xNuxnc", "fa90938e57020a4e81c6f0e3bf930555", true)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, "3676645Aliquam63fvhhdnwjh&^*FHJD&&3q2ed65d~~+++|||\\][=-", "c5475721537ee7c1ea555363759ff2e5", true)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristlum diam dictuoxm. Pellentesque aerra nisi dui quis mi.", "4d8a53c242673177ff64a763c7339d06", true)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, "browox", "04fd647b094d19caa32efe9d8aa04ec5", true)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, "xNuncPbnbXpqN", "f4dc389edfb0a248577d124bf1e72e76", true)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, "apdogdThe quick brown f ox jumps over the Fuscelazy dogipiscing", "b434406da7b6ff58db669df183df532c", true)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, "Lorem ipsuatm dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristlum diam dictuoxm. Pellentesque anygravida, dolor sit aemet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "94002e305f30321a8225cadb8ec6e66d", true)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, "dogodifermentumngquete", "e6259b8694fff4a1ecd7c4a1615520ae", true)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, "dabcd!!dgitudin", "b52c98c835a53fee778b63bf4347b237", true)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, "voluatpat", "b92d4a9d197bd030b12d50426f54e9e5", true)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, "limitatiosns", "96f698915178b813f7c812fff421676f", true)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, "This input contains $special@ characcadipiscingtypicallyters that are not typically found in regular sentences. This should test the function for any limitations in encoding thevestibulumse characters as ASCII.", "2698c350c4ca92a294d6b89ec369e1e9", true)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, "nnuullda", "e16b4f6c5335e8ae887e249823413d80", true)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, "12345567890", "f9d64442454993887828555c55dcf613", true)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, "dabcd!!dgitaudin", "9ef5e39e6df3008e940827181b3648b2", true)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, "367664nwjh&^*FHJD&&3q2ed65d~~+++|=-", "c49949e70921b7e3aa0e08e4397e172d", true)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, "engcThe quick 12345567890ezy dogodifermentumng", "de3aec60ecf7be92bb2167ca6093c0af", true)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, "The quick brown fox jump lazy dog", "91a7ca88610c767b6839b24661861ed8", true)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, "judottypicallygmipssollitusdin", "870ca650ba70be2144f5cbfb30f4cd0c", true)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, "vLorem", "55bc98ebe804c8dce707ecb40230bbfd", true)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, "annny", "e8123ed10d5ac3598796c40bddb9897c", true)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, "en.m.", "dcd435bc1fd07373b8fd5a53953979bf", true)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, "Lorem ipsuatm dolor sit amet, consectetur adipiscing elit. Sed eit condimentum elit. Nunc tristlum diam dictuoxm. Pellentesque anygravida, dolor sit aemet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "f3643cba08d946b4b33277d9e5f334e9", true)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, "nuenm36764563fvhhdnwjh&^*FHJD&&3q2ded65d~~+++|||\\][=-in.im.ullda", "858a45bc942192e8c055b1c5ab6d66a5", true)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, "ttypicallydim", "5bf1c192624cf7fc9a914f025787e9c3", true)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, "ttypically", "c1b0e6c0528666d4f662761de9012eb8", true)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, "Tower and uppercase letters.", "5cb18541282558c25779485e0d389d42", true)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristlum diam dictuoxm. Pellentesque aerrau nisi dui quis mi.", "aa25247b894d684267b244f930ca8fd0", true)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, "pnctuadiaelit.dooun", "20ec9b21ec3a2ad869ccd5f5f62b42bc", true)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, "shoLorem ipsum dolor sit amet, consectetrur adipiscing elit. Sed et condimentum elit. Nunc tristlum diaelit.dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "29c7e5288875a303878dbfd1e7fcd2a6", true)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, "upuncuation", "463880efc2c5ce056199ecb43b28a6d9", true)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, "uppercase", "2e994c40ceadb76184f4d10fc617f864", true)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, "sistring", "ec43f92bafcaebe180e3cdae522a658d", true)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, "engcThe quick brown f ox ojumps ovseder the lazy dg", "586c66f9d5f5c669972db8b4a5492af1", true)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, "chaengcThe quick browox ojumps over the lazy dogodifermentumngcters", "8185dd81f57cdf9bde57411c65b6b271", true)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, "sstrinsqisg", "68214d2e41dee1ef92ba19e7bb8de1c3", true)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, "sole!!licit", "82bfd9b4168eeda7195febfcf411cfab", true)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, "chaengcThe", "187e7e2161dd55735918af7b6716d312", true)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, "quiLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristlum diam dictuoxm. Pellentesque aerrau nisi dui quis mi.s", "baed3d13df59b30981ae547a47201449", true)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, "consectetrur", "eaba69fa624565bef8828e5367f763a2", true)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, "This input string was chosen to test long inputs that are non-trivial to hash. It contains multiple sentences and punctuation marks. Additrionally, it has a mix of lower and uppercase letters.", "d291dc61700cd6bb08419d60aaea105a", true)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, "engcThe quick browox ojumps over the lazy kdogodifermentumng", "e641a6715cf4a0f964c9ae182c508a75", true)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, "reg", "33c0ee425e2c0efe834afc1aa1e33a4c", true)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sdogipiscinged elit. Aliquam vitae nulla eu lorem convallis fermentum eget quisa mengcThe quick brown f ox ojumps ovseder the lazy dgauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "c436c7b29c6f8e582956a624a24a9fdf", true)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, "mauris", "75bf68b7982d399df2c2ec675ffcd030", true)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, "pannnynctuatioun", "cadf93765384dbb0bb2e19db66643ac0", true)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, "lower", "81e073b428b50247daba38531dcf412a", true)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, "ipsuatm", "4d52101be4fe10d47949f008c014a3e1", true)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, "mi.dqtristiqueemkwETVenm.i", "821024ce5ec6c8b4d77d161d387d3855", true)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, "smattis,tritng", "5bb42ccc00ce72086afef0fe82c96bb9", true)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, "Nunnc", "0807e795eabf52cf9c6e41b760c8d404", true)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, "maupnctuadiaelit.dolortiounris", "38c17ee9f5e69485d0da0466d8becb22", true)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum selit. Nunc tristlum diam dictuoxm. Pellentesque anygravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "337bbf18f55cc2940e4467bbe1148aa3", true)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, "trstenmi.im.iqeZpesQVsWe", "105b0cf918f8507ad5be89263b62403b", true)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, "hassss", "197430ae5170876459cf3fd12f0c8481", true)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, "ejumpseu", "eb7aed87cc05fc5b6ecc8c6a80cdca53", true)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molelutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "505e122bbd35fe2031fc58cbf250e696", true)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, "multiadipiscingpl", "b425f0acbc2c6509f9c3a53d3040534b", true)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, " Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum eget quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi. Fusuce", "93ad31490a7cb7a147f9e3c080cdcd8d", true)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, ".en.min.imn.", "c20aa8957d1fbef20e502e8b56214566", true)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, "hassentencessss", "507ca46b53f1506730386666787cef58", true)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, "found", "6cfe61694ee1bb13ae719d47c2f80b7a", true)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, "Nunuc punctuanection", "f67fd899c7793c1d4141c9e37faba31c", true)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, "bMWk", "9260ebb7844ae56d4a64dea23611bc8f", true)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, "adicpiscintristiqueeically", "e626582d574d8b5d8449b86a1fddba52", true)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, "636764563fvhhdnwjodioh&^*FHJD&&3q2ed65d~~+++|||\\][=-", "84e16b48f278bd04b272b85dfbceaa47", true)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, "apannnynctuatioun", "58037b24c73aafe1e3cdfa4cf9f1852a", true)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, "jumpssollicitutsitin", "4ae63283e091437801a3cddf9270c479", true)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, "vLorem ipsum dolor sitenmi.im. amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum eget quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesencodifermentumngque anygravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpmauris.is, nec viverra nisi dui quis mi.dqmkwETVi", "1ef57b335fb9e85bc92cb331ecc8a532", true)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, "hassentencesnsss", "5fef62c9418faf1dd38ce1b32868c224", true)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, "nulabcondimentumdictu.m.cde!!l", "19a951f7d4a6ead5048c67ee34d5676d", true)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, "dgauris.", "ff4129f385e7efe6abcc105924ce90db", true)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, "dogodifermg", "8b170e8b4cc57c1fe083c785f930f7ee", true)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, "ovseder", "7057bf05bc7489d697702991da0c690a", true)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, " This input containsl $special@ characters that are not ttypically found in regular sentences. This should test the function for any limitations in encoding these characters as ASCII.", "98c8b99525299ccd871fe658f4e90b19", true)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, "dogdo", "647ed1cc671f0765dd84d96a2af319bf", true)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, "quiLorem", "73d397d60887d63e148bf1d5ebd8314a", true)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, "triinputstiqtue", "25740313bd354bd51f8df9cd1d5e1c8c", true)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, "ametnuulldaUt", "95c5cbacbfb22b2bf22a5afac9f61a86", true)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, "assollicitudignat", "bd5fe19dab827408901019a18f752062", true)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, "en.minsollicengcThe.imn..", "ad67bed3add1261b948e3668619d998e", true)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, "aKA", "f4fbb65b7057e2df19b1178404f8202c", true)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, "pnct", "55fc520425d74dfd307febc234156cbe", true)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, "fox", "2b95d1f09b8b66c5c43622a4d9ec9a04", true)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, "typically", "f917270cfd2a1249601411e01f96b073", true)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, "eet", "ba62fd6169414cfb7c2d7e4b896ef184", true)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, "To wer and uppercase letterss.", "92b63cc07a8672c32e01bd4b6c04a71b", true)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, "Al367645Aliquam63fvhhdnwjh&^*FHJD&&3q2ed65d~~+++|||\\][=-iquamipsuatm", "668bfbfdd69780105d639a085788fb06", true)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, "ttypicallmydim", "09f241d162cccaea84429e4a8f9a3695", true)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, "diiadogodifermentumngcters", "a0bc347215c374b2d0d04e202305d643", true)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, "convallisreg", "b67c37e10ff5030d6a48d751998b5031", true)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, "cosmopoliregs", "21c70d4dc52a3964461ba25b9c95872d", true)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, "TowengcThe quick browox ojumps over the lazy dogodifermentumnger and uppercase letters.", "39b19396457f8bcb610d330bddc49d99", true)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, "etenm.ametUt", "f373fd9e34cbffd55822aa5d7c65d371", true)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, "PbXpqN", "fb1346df07d1ce428b91206b094754d9", true)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, "ttypicatllmydim", "6304fd1aa49458a07b93f5b8790166cf", true)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, "p$special@", "3a524ef6e0c61bee5e1bcf4f924a8b68", true)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, "LoreNunc m ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristlum diam dictuoxm. Pellentesque  anygravida, dolor sitt amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "3892b1184fdb8949e2d6ebec5a6477cc", true)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, "fnound", "dcb481e220f16bf362855d3afe66ee52", true)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, "loweramqiset", "d682adac7be8ed55bde4746432964c45", true)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor gravida,at sollicirra nisi dui quis mi.", "3f1d240da9634f896ab78cd0638f7c96", true)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, "The quick brown f ox ojumptests over the lazy dog", "d51bdef3d9bd99bd4a1ece4dd97125d8", true)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, "mauris.", "0fd93ad7484a921d9e545dd9b367f5cf", true)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, "Pellentesquefreliltla", "434a820e0031a573a4afe1d36c538087", true)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis eniam. Fusce malesuada, dolor at sollicitudin mattenm36764563fvhhdnwjh&^*FHJD&&3q2ded65d~~+++|||\\][=-in.i[m.is, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum eget quis mauris. Ut fringilla te llus in tellus sodales, eget vestibulum diam dictuoxm. Pellentesque anygravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "bc05b336b4d91e6a1cc0d4c47dd0ca56", true)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, "maurims.", "ec9c5c45034bd9f8cd43f54d03b35e50", true)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, "Lorem ipsum dolor sit amet, consectetur adipioscing elit. Sed et condimentum selit. Nunc tristlum diam dictuoxm. Pellentesque anygravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "ee050180bc1aeb79c097fa328f9e77fc", true)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, "sistringvoluatpat", "b51966ae2e2ed07b8e7bd23a1e5ddd15", true)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, "o", "d95679752134a2d9eb61dbd7b91c4bcc", true)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor gravida,quis mi.", "d40e517a5d570a50f17fcbccd4328424", true)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, "ccosmopoliregsharactersmengcThe", "c8c61edda05f6a67e7768b9133c8845f", true)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, "dabac", "ffe5936b14c0906af41edfc97e56845a", true)
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, "Lorem ipsum dolor sit amet, consectetur adipioscing elit. Sed et condimentum selit. Nunc tristlum diam dictuoxm. Pellentesque anygravida, dolor sit oamet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "40b9af067b8fafa3c59892ce60366d2a", true)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, "alitrstiqeuet", "9e99debac68c9dbe03db05afe34b65eb", true)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, "jjulongmps", "53323ec53b05fd5a03f08ef369daf89d", true)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, "This input string was chosen to test long inputs that are non-trivial to hash. It contains multiple sentences and punctuatAl367645Aliquam63fvhhdnwjh&^*FHJD&&3q2ed65d~~+++|||\\][=-iquame letters.", "5efac0ac624bc65f13b66bf76599b3fb", true)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, "tristiiquetamet,e", "b026ba6793fd0dc1edba343f9393ea62", true)
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, "UHiy", "b626c8dc48ad1d93f95caf9609679f29", true)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, "nuulluda", "3875ff9b588e181b9b2efaa2667424f1", true)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, "ssdabcd!!dgitaudintring", "aee234f035e57ebaf28c3300b6bd7a80", true)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, "ssdabcd!!dgitaudintrin", "86248e7f9848226e2e4256396b5d0a37", true)
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sdogipiscinged elit. Aliquam vitae nulla seu lorem convallis fermentum eget quisa mengcThe quick brown f ox ojumps ovseder the lazy dgauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesque gravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "053a97a364d68e4e5b1e5f03f8b1e816", true)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, "msole!!vLorem ipsum dolor sitenmi.im. amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum eget quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesencodifermentumngque anygravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpmauris.is, nec viverra nisi dui quis mi.dqmkwETVilicitda,", "5419b327648523587265aac2b98993d4", true)
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, "ivadipiscingoluatpat", "a7e8a9cf4d8be76fad5f8e7ae21cbeb7", true)
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, "ox", "5360b37c5130191f972e0e5c0805f52d", true)
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, "636764563fvhhdnwjodioh&^*FHJD&&3q2ed65fermentum++|||\\][=-", "2f0df55f12ee90c6b8a71c833d56ff00", true)
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, "Lorem ipsum dolor sit amet, consectetur adipiscing eelit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor gravida,at sollicirra nisi dui quis mi.", "694f88960b7c092b2c97668210d7c4ff", true)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, "dabacd!!!", "a2ddcf7ad26af6edd10f76b9b17881f2", true)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, "nanny", "301c85613d4ddd27a440498fca3b3c0b", true)
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, "Lorem ipsum dolor sit amet, consectetur adipioscing elit. Sed et condimentum selit. Nunc tristlum diiam dictuoxm. Pellentesque anygravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "60ab86be3a06fe17207cd94fb3de5d02", true)
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, "adipiosng", "2946fbd53aa8d0ab2c901cec2edc2099", true)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, "dolordabcd!!dgitudin", "a1e0a8e57b9fc92527cc8c4314d5f691", true)
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, "chaePellentesquengcThe", "4c1cb10393885fe792860723fa6c75da", true)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, "lome,", "fd86241b681575ba0d40ee2e462c7540", true)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, "adllicchacractersitudcinypifcally", "947826fdbec2d0894e6eac96e362fb37", true)
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, "hassas", "41943b9a5bd00d22b39f5ef0a0873c94", true)
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, "pntct", "68710b7231d48e97d52f6b18e9e8b17e", true)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, "tuturelit.piis,", "9b5bf3aa44a1944c9d9285a2c37a81d8", true)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, "upuncuatio i Fusce", "7ea889566251b214bcd0a499472a7817", true)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, "julongmpps", "aae30821f9e680f6a6674b9c416a08d1", true)
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, "36764563fvhhdnwjh&^*FHJD&&3q2ed65d~||\\][=-", "742d44df351f81868ad350e4d2cc87a3", true)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, "vitaThe quick brown f ox jumps over the lazy doge", "5bcb908392fe659b20701bf56913a010", true)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, "charactdogodifermentumng", "fe7d8bf97f13631c96eccd0ee3030008", true)
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, "obrowox", "fd1c75c6ad7b85e2b5a90666a78cddb4", true)
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum selit. Nunc tristlum diam dictuoxm. Pellentesque anygravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi duiis mi.", "209816b68af5cb7ca8cdd4204beccc9a", true)
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, "tuturtelit.piis,", "d57c1e90261be33cf74f4dd41241d1fc", true)
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, "volutpatPbXpqN", "186bb4269bc8000e206fc71e13d79a5d", true)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, "ASCII.", "969206b90a5eae847bf10a5f9a1eddb5", true)
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, "trstenmi.im.iqeZpxNuncesQVsWe", "ec123fa394c966ddf9cce0ba04eb8171", true)
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, "tristiiquturpmauris.is,ee", "4cf83cae962904bc5328866652a0eb98", true)
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mattis, mauris enim molelutpat malesuada, odLorem ipsum dolor sit amet, consectetur adipioscing elit. Sed et condimentum selit. Nunc tristlum diiam dictuoxm. Pellentesque anygravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.io ipsum aliquet turpis, nec viverra nisi dui quis mi.", "1a22f0ace69a31bd9ca219367a0860de", true)
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, "nulabcondimentummixdictu.m.cde!!l", "a18738d241b489c5c0c1b674ff5bfeb8", true)
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, " Thins $special@ characters that are not ttypically found in regular sentences. This should test the function for any limitations in encoding these characters as ASCII.", "392edab3e607f797be353562c9e23c83", true)
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, "enmiThis input string was chosen to test long inputs that are non-trivial to hash. It contains multiple sentences anad punctuation marks. A it hast a mix of lower aletters.n.im.", "4ba060dc0e662e92e8f39d9e3424c414", true)
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, "encodifnermentumng", "9defdde0135c18eead5c0afee63b22f6", true)
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, "mengcThe", "fd87af91a579079a628e62c4d3f2cccc", true)
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, "odhaaThjumipssollicitudintio", "3f8dc75762b8730dff7d80332d36d186", true)
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, "PellentesencodNunuciferumngque", "7d4daef5e3ae355eca2a969ab4c94ea5", true)
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, "brbowox", "8a5bb223e2ab9ab69db571277e3751eb", true)
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, "mengche", "2347b3c7a324752bee436d8b5cd812aa", true)
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, "367645Aliquam63fv&&3q2ed65d~~+++|||\\][=-", "b94d2e946bd6fe458bbbfa4a64a6f028", true)
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, "Lorem ipsuatm dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristlum diam dictuoxm. Pellentesque danygravida, dolor sit aemet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "3ecb7240dc2db1583755a44b1e85c47a", true)
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, "doFccusce", "5321489b839bbe090aa79f6ad829e254", true)
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristlum diam dictuoxm. Pellentesque anygravida, dolor sit amet volutpat malesuada, odio , nec viverra nisi dui quis mi.", "d6deac56a4fe0155a3055bdc5040e3df", true)
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, "maupnctuadiaelit.dolortiounrisonoNunc g", "e8a685563a496ecf41c595c30702bdc2", true)
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, "adllicchacractersitudinypivdqmkwETVifcally", "7c0814b81866773cc90533673b27aa87", true)
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, "Lorem ipsuatm dolor sit amet, consectetur asita, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "2e2b1f90db6592ec7a75d136bc504f1e", true)
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, "chosen", "ca071943e5acd1c8bcfbe0d2ee36fec2", true)
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, "diiadogodisentencesfermentumngcters", "578f5de7d070b8e3c5d6702946792ccf", true)
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, "Lorem ipsuatm dolor sit amet, consectetur adipiscing elit. Sed eit condimentum elit. Nunc tristlum diam dictuoxm. Pellentesque anygravida, dolor sit aemet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi duis quis mi.", "4c7ad769fb6f273310305785a9774029", true)
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, "in", "13b5bfe96f3e2fe411c9f66f4a582adf", true)
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, "mucontainsltieeuuple", "4ba9a25f64c0737b431b0545116e1de5", true)
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, "cosmopoli", "af0ee4ad3975be823272664b4444352b", true)
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, "contabdictum.cde!!ainsl", "eabbcc72334de34d8e5875a3f32af35f", true)
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, "12345567890ezy", "4bc94cfd91da628a81612018ad9f4dcb", true)
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, "lonNregularunc", "b4a9ad2c2c49eb77d3f3c6ac160eeddf", true)
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, "dictuoxaemetm.", "500bb4b6f5eb18539a416c29cd4ed4bc", true)
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, "pannnynctuatabdictum.cde!!ioun", "85535dd8a4a9ddf6e5b435a7c85373da", true)
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, "ue", "31f644026e4c96dee546c228a1894c68", true)
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, "dabcd!!dgitaudianlongygravida,n", "3a3751db7e6e510c1b16fd51bfbf7d80", true)
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, "seilit.", "bf43c2101e5d4c46e6851faf5f362e94", true)
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, "loreme", "95dac2bbd65451b6df2873f448979518", true)
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, "ddo  ", "b90c599200bce27eb6a2e0a311119ae5", true)
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, "Lorem ipsum dolor sit amet, consectetur adipioscing elit. Sed et condimentum selit. Nunc tristlum diiam dictuoxm. Pellentesque anygravida, dolor sit amet volutpat malesuadea, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "54080c0066869497aea26de8093af74f", true)
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, "Loremalitrstiqeuetopolis enim. FFusce malesuada, dolor gravida,at sollicirra nisi dui quis mi.", "3c60e4e377bcb74fed840fc5b4d243b4", true)
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, "consectetetenm.ametUttrur", "af57bdf13a682559b3fa4d0c1f35fc80", true)
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, "chaePellentesquengcTTo wer and uppercase lettterss.he", "fa6569023593c289ae3d199e1e40a924", true)
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, "adipdiosng", "966531594249cf8f128fbd1f0da2a77c", true)
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, "36764u5Aliquam63fv&&3q2ed65d~~+++|||\\][=-", "b81717bb4c20341fdbbb61387ec7bb19", true)
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, "TeowengcThe", "e2aa20b1469bd8a12a9f7296e75206ab", true)
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, "string", "b45cffe084dd3d20d928bee85e7b0f21", true)
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, "ejsumpseu", "27b1bd0bd6dac4b09f548f1b006019ba", true)
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, "neregulars", "caa5a6f01619bdc7e58b95d174fcb451", true)
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, "browoox", "b6a582f487c316e8e28baeb2bd56fb5e", true)
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, "Lorem ipsum dolor sit amet, consectetur adipioscing elit. Sed et condimentum selit. Nunc utpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "2f019fb3fd81007595683b07817f84f1", true)
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, "upperLorem ipsum dolor sit amet, consectetur adipioscing elit. Sed et condimentum selit. Nunc tristlum diiam dictuoxm. Pellentesque anygravida, dolor sit amet volutpat malesuadea, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.e", "203e1e9960595affb774a1c3de82b0e5", true)
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, "engcThe quick browox ojumps over the lazy kdeogodife rmentumng", "41b4dbaf3980bf11dcb249b31216ed88", true)
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, "jumpssoullicitutsitin", "8f2e1974309742a125d38865002f6f96", true)
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, "vdqmkwETodhaaThjumipssollicitudintioVi", "32bbe64c000d3a78b2638d80f9378fd2", true)
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, "sollicirra", "f61251f92e57a7cb17ab5856d2d78e1e", true)
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc trisuis mi.", "94dfdc7b56e7faafabe123d68217f8bd", true)
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, "Nunnnc", "b8df6fadcac5f51db5b944d65af7a3dd", true)
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, "abdictbum.cde!!", "d5e0975567534cc6ac42d5e16cb9f134", true)
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, "Loremalitrstiqeuetopolis", "3da16be41c51ab0a8bac90b2ebd15a85", true)
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, "TowengcThe", "9523ff16c4a475c1f1b3aeebd7b61f83", true)
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, "haadipiscingtypicallyss", "e6bfa5cca1e2987e487f4f7c29aba585", true)
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, "lonNregularAl367645Aliquam63fvhhdnwjh&^*FHJD&&3q2ed65d~~+++|||\\][=-iquamunc", "8659fa1efc7d34819f8befe1b73f1948", true)
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1000, "ttty", "b6c56672be04c4f55fd9c39c24d78e3e", true)
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
	check(t, 1001, "Nunnc ", "d329dac19d6f6ad49e1e084ad465c360", true)
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
	check(t, 1002, "Lorem ipsum dolor sitenmi.im. amet, consectetur adipiscing elit. Sed et condimentum elit. Nunc tristique cosmopolis enim. Fusce malesuada, dolor at sollicitudin mthatattis, mauris enim molestie lorem, a luctus elit elit sed elit. Aliquam vitae nulla eu lorem convallis fermentum eget quis mauris. Ut fringilla tellus in tellus sodales, eget vestibulum diam dictum. Pellentesencodifermentumngque anygravida, dolor sit amet volutpat malesuada, odio ipsum aliquet turpis, nec viverra nisi dui quis mi.", "3162c40742f99ef6631064aa3cc618ea", true)
	if !t.Failed() { println("ok 1002 HEP_OK_TOKEN") }
}
