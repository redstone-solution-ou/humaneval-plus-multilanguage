package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, number float64, expected float64) {
	t.Helper()
	result := TruncateNumber(number)
	if !(math.Abs(result-expected) <= 1e-06+1e-7*math.Abs(expected)) {
		t.Fatalf("case %d: TruncateNumber(%v) = %v, expected %v", c, number, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 3.5, 0.5)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 1.33, 0.33000000000000007)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 123.456, 0.45600000000000307)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 999.99999, 0.9999900000000252)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 0.3333333, 0.3333333)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 1.0, 0.0)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 1.5, 0.5)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 0.5, 0.5)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 0.999999, 0.999999)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 500.00678, 0.006779999999992015)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 11.11, 0.10999999999999943)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 0.25, 0.25)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, 5.99, 0.9900000000000002)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, 1.284163165748358, 0.2841631657483581)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, 1.8517611088029418, 0.8517611088029418)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 0.7713842427275083, 0.7713842427275083)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 3.1842364304976463, 0.18423643049764626)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 1.0738831860229472, 0.07388318602294719)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 0.04320870526393539, 0.04320870526393539)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, 1.1369261836552624, 0.13692618365526243)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 1.0630407193724771, 0.06304071937247713)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, 10.291122396192739, 0.2911223961927387)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 1.7558893686701653, 0.7558893686701653)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 0.9650030856354603, 0.9650030856354603)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 0.984438743601213, 0.984438743601213)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, 10.488539525905054, 0.488539525905054)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 1.4874349659668864, 0.4874349659668864)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 0.7636841418734611, 0.7636841418734611)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 1.0550866750250807, 0.05508667502508069)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 2.333802704974898, 0.33380270497489795)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, 0.05907618779899971, 0.05907618779899971)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, 10.340562837282636, 0.34056283728263637)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 14.594425286718018, 0.5944252867180175)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 2.0662932553410105, 0.06629325534101049)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 0.31915096006147237, 0.31915096006147237)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 0.18237813427406302, 0.18237813427406302)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, 1.3346032282437121, 0.33460322824371214)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, 1.8553603762907702, 0.8553603762907702)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 2.332961000883547, 0.3329610008835471)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, 0.021680163914408097, 0.021680163914408097)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 3.5819493135932516, 0.5819493135932516)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, 0.8694186154267374, 0.8694186154267374)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, 11.915419340683165, 0.9154193406831652)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, 1.261530828471214, 0.2615308284712139)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, 4.563415501784793, 0.5634155017847933)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, 2.6876956198100403, 0.6876956198100403)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, 0.6637488925155729, 0.6637488925155729)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, 11.020840370441608, 0.020840370441607803)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, 1.2298279240135677, 0.22982792401356766)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, 3.111878426342652, 0.11187842634265222)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, 1.3280193020046864, 0.32801930200468643)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, 3.33346058589665, 0.33346058589664995)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, 4.216338505526772, 0.21633850552677192)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, 1.8986838916527826, 0.8986838916527826)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, 0.9469650857716427, 0.9469650857716427)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, 0.9128948300399008, 0.9128948300399008)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, 1.2816583458068265, 0.28165834580682647)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, 6.174933571987024, 0.1749335719870242)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, 2.609939684332363, 0.609939684332363)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, 0.8754599167744213, 0.8754599167744213)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, 8.9080357328357, 0.9080357328356996)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, 0.2010885708651687, 0.2010885708651687)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, 6.274114559041777, 0.2741145590417773)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, 12.855609011975265, 0.8556090119752646)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, 11.056395819673522, 0.05639581967352214)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, 16.92988868999689, 0.9298886899968899)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, 1.1490031104601102, 0.14900311046011017)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, 0.7385135848830934, 0.7385135848830934)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, 2.9996633588901283, 0.9996633588901283)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, 1.4811920749857561, 0.4811920749857561)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, 0.5472841211344637, 0.5472841211344637)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, 2.136405572849686, 0.1364055728496858)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, 4.989795959151301, 0.9897959591513006)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, 8.24642675895752, 0.24642675895752042)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, 9.79035608010344, 0.7903560801034395)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, 5.8588962106051605, 0.8588962106051605)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, 17.731635169844186, 0.7316351698441856)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, 11.808291888432494, 0.8082918884324943)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, 1.1526994290821804, 0.15269942908218037)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, 11.765894737711209, 0.7658947377112089)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, 13.527786959840032, 0.5277869598400322)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, 9.628578465053991, 0.628578465053991)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, 0.32946796610280166, 0.32946796610280166)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, 15.352967268085987, 0.3529672680859868)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, 0.1928538004835197, 0.1928538004835197)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, 3.3212272614517486, 0.3212272614517486)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, 2.558921334743221, 0.5589213347432209)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, 0.3421343646351933, 0.3421343646351933)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, 7.7128061250419595, 0.7128061250419595)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, 10.960003695431494, 0.9600036954314941)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, 2.1718244416613808, 0.17182444166138078)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, 3.509772867652324, 0.5097728676523241)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, 3.2870936824597337, 0.28709368245973366)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, 3.6727514187220556, 0.6727514187220556)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, 0.8116446061258343, 0.8116446061258343)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, 16.517704921540986, 0.5177049215409859)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, 67.49215499058909, 0.49215499058908563)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, 0.21854770645681287, 0.21854770645681287)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, 1.0064607362588194, 0.006460736258819377)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, 0.999, 0.999)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, 123456789.87654321, 0.8765432089567184)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, 1000000000.0, 0.0)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, 9.32911434557313e-14, 9.32911434557313e-14)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, 2.5e-323, 2.5e-323)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, 3.3333333333333335, 0.3333333333333335)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, 4.999999999999999, 0.9999999999999991)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, 1.01, 0.010000000000000009)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, 2.445784998329154, 0.4457849983291542)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, 123456789.87035146, 0.8703514635562897)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, 2.8826600356459733, 0.8826600356459733)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, 1.8115841500661258, 0.8115841500661258)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, 18.135161889053037, 0.1351618890530375)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, 160272523.20529267, 0.20529267191886902)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, 1000000000.8877808, 0.8877807855606079)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, 999999999.6010063, 0.601006269454956)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, 3.7123298892113925, 0.7123298892113925)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, 1.5e-323, 1.5e-323)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, 999999999.519752, 0.519752025604248)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, 2.9804922690972266, 0.9804922690972266)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, 150436029.01193357, 0.011933565139770508)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, 3.652484424146342, 0.6524844241463419)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, 1.5152518396359669, 0.5152518396359669)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, 72999331.16870269, 0.16870269179344177)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, 72999331.86348532, 0.8634853214025497)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, 0.6634754089111754, 0.6634754089111754)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, 4.198779002134755, 0.19877900213475463)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, 123456790.81811383, 0.8181138336658478)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, 4.794679851869683, 0.7946798518696827)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, 123456791.1152048, 0.11520479619503021)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, 71715158.05022265, 0.05022265017032623)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, 3.462709133028266, 0.462709133028266)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, 3.2625298014230917, 0.2625298014230917)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, 1e-323, 1e-323)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, 1010925072.8576772, 0.8576772212982178)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, 999999999.8689998, 0.8689998388290405)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, 1.319625895008866e-13, 1.319625895008866e-13)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, 5.555526127930596, 0.5555261279305963)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, 1.8635392957700825, 0.8635392957700825)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, 1010925073.2121989, 0.21219885349273682)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, 1.1564571336470584, 0.15645713364705838)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, 3.390954965157863, 0.3909549651578632)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, 3.638855399123406, 0.6388553991234058)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, 3.140436236372345, 0.14043623637234504)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, 3.7740143753811126, 0.7740143753811126)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, 1.8059703311001947, 0.8059703311001947)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, 3e-323, 3e-323)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, 9.781312122101996e-14, 9.781312122101996e-14)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, 160272524.5457365, 0.5457364916801453)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, 72999330.90505825, 0.9050582498311996)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, 1.1470423298796195, 0.14704232987961952)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, 0.1744922651011397, 0.1744922651011397)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, 3.4439317935136886, 0.4439317935136886)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, 26349039.586728778, 0.5867287777364254)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, 2.8469364005316296, 0.8469364005316296)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, 1.2895798371355272, 0.28957983713552715)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, 4.481216180561204, 0.4812161805612041)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, 3.0189582579378045, 0.01895825793780448)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, 4.98664449195926, 0.9866444919592601)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, 1.528436995804495, 0.528436995804495)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, 1000000001.6386046, 0.6386046409606934)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, 1000000001.7050426, 0.7050426006317139)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, 1.5627036513731054, 0.5627036513731054)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, 2.1677039780515606, 0.16770397805156056)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, 1.4742532194314457, 0.4742532194314457)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, 0.8581470553539504, 0.8581470553539504)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, 5.131177828251349, 0.13117782825134938)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, 1.1492742792268493, 0.14927427922684933)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, 4.661848359779834, 0.6618483597798344)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, 152212563.68798697, 0.6879869699478149)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, 79568565.64931653, 0.6493165343999863)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, 0.923400716022232, 0.923400716022232)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, 0.05498959935514458, 0.05498959935514458)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, 2.3533781303390207, 0.35337813033902066)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, 2.2882017614066665, 0.28820176140666653)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, 3.0184889018907777, 0.018488901890777676)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, 3.1164878710091473, 0.11648787100914726)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, 2.573743299302671, 0.573743299302671)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, 2.4581802475578987, 0.45818024755789866)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, 189986233.7046723, 0.7046723067760468)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, 3.7007225844395357, 0.7007225844395357)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, 3.1061366811606566, 0.10613668116065655)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, 1.8886991860707234, 0.8886991860707234)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, 28893008.920844864, 0.9208448641002178)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, 79568564.67553371, 0.6755337119102478)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, 3.682182097150205, 0.6821820971502048)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, 705714765.5983905, 0.5983904600143433)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, 4.020030702454516, 0.020030702454516103)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, 1.8770064465964318, 0.8770064465964318)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, 1.1028338481604116, 0.10283384816041163)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, 175809246.64348242, 0.6434824168682098)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, 0.42431661518684255, 0.42431661518684255)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, 2.5212216746997607, 0.5212216746997607)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, 146587325.7356192, 0.7356191873550415)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, 58831087.84316938, 0.8431693837046623)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, 0.746116762482217, 0.746116762482217)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, 2.6615496692061957, 0.6615496692061957)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, 100916720.7695719, 0.7695719003677368)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, 1.9883294846441752, 0.9883294846441752)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, 1.093286483400629, 0.09328648340062906)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, 1.721059134675138, 0.721059134675138)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, 2.2866591259050346, 0.2866591259050346)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, 72999331.37231973, 0.3723197281360626)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, 1.47664467032008, 0.47664467032007996)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, 103901647.0025852, 0.00258520245552063)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, 0.36098338371786576, 0.36098338371786576)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, 3.699074502248208, 0.6990745022482079)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, 4.375013030132074, 0.37501303013207377)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, 2.126642953202345, 0.12664295320234498)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, 1.167194630611698, 0.16719463061169804)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, 1.9795677856345728, 0.9795677856345728)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, 4.515003762223958, 0.5150037622239578)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, 0.9852820814421548, 0.9852820814421548)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, 2.0497478677533256, 0.049747867753325625)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, 150436029.84275985, 0.8427598476409912)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, 845428263.2293222, 0.22932219505310059)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, 3.0801520003341434, 0.08015200033414338)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, 1.1822887609936412, 0.18228876099364122)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, 152212564.19843605, 0.19843605160713196)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, 16.41610969370442, 0.41610969370442064)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, 2.743780512834984, 0.7437805128349839)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, 1416555648.7581606, 0.7581605911254883)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, 1430360274.6746924, 0.6746923923492432)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, 3.25278928738271, 0.25278928738271)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, 152212564.225985, 0.22598499059677124)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, 3.4273719838780847, 0.4273719838780847)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, 1429680774.7930136, 0.7930135726928711)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, 1.502679753494202, 0.502679753494202)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, 1772324322.377769, 0.37776899337768555)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, 176775780.85323083, 0.8532308340072632)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, 109416178.07148522, 0.07148522138595581)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, 2.183769011641052, 0.18376901164105197)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, 4.598412908644545, 0.5984129086445451)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, 17.696529964211166, 0.696529964211166)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, 2.3743582109102555, 0.37435821091025545)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, 4.296055697325035, 0.296055697325035)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, 3.3373269509519523, 0.3373269509519523)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, 2.092571488216962, 0.09257148821696193)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, 0.9542994114102682, 0.9542994114102682)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, 23.309569638807375, 0.30956963880737476)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, 4.270821859833556, 0.2708218598335561)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, 3.4493396583498814, 0.44933965834988143)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, 3.287966209433857, 0.28796620943385687)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, 2.121560215176112, 0.12156021517611215)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, 0.6868909655876363, 0.6868909655876363)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, 2.2274787597855052, 0.22747875978550525)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, 4.037809217353667, 0.037809217353666824)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, 1416555647.9186053, 0.9186053276062012)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, 113584240.95728153, 0.9572815299034119)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, 3.0276883364808933, 0.027688336480893305)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, 123456791.7281209, 0.728120893239975)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, 2.044017685681736, 0.04401768568173603)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, 72.19764766807585, 0.19764766807584522)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, 160272524.23746663, 0.23746663331985474)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, 100196200.36723432, 0.36723431944847107)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, 2.471148414375479, 0.47114841437547916)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, 1.8139484014112275, 0.8139484014112275)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, 705714765.592123, 0.5921230316162109)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, 152212563.88458076, 0.8845807611942291)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, 71715158.2886888, 0.2886887937784195)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, 3.5e-323, 3.5e-323)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, 146587324.07966906, 0.0796690583229065)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, 92961559.50287504, 0.5028750449419022)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, 1.8706867818100157, 0.8706867818100157)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, 2.0151226303017156, 0.015122630301715567)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, 160272524.58134723, 0.5813472270965576)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, 89154878.08467923, 0.08467923104763031)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, 4.565318084602408, 0.5653180846024082)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, 3.7376876373326633, 0.7376876373326633)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, 58831087.29625991, 0.29625990986824036)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, 6.173935356919032, 0.17393535691903228)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, 144827239.0827088, 0.08270880579948425)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, 3.415679198582467, 0.4156791985824668)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, 71715157.39441195, 0.39441195130348206)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, 7.767620085001745, 0.7676200850017452)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, 1.223325224215468, 0.22332522421546797)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, 2.975879108505155, 0.975879108505155)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, 215268867.56871042, 0.5687104165554047)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, 1.3629991859337562, 0.36299918593375624)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, 2.709243484253177, 0.709243484253177)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, 71821597.18352589, 0.18352589011192322)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, 18.56087651129403, 0.5608765112940297)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, 0.6710473395901302, 0.6710473395901302)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, 144827239.27426428, 0.27426427602767944)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, 103901647.80268791, 0.8026879131793976)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, 1000000002.5168852, 0.5168851613998413)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, 128052923.01911041, 0.019110411405563354)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, 152212563.36466226, 0.3646622598171234)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, 24.13926203132389, 0.13926203132389148)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, 0.39283584267023075, 0.39283584267023075)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, 47988184.00313117, 0.003131173551082611)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, 72999331.87087576, 0.8708757609128952)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, 4.012209582716504, 0.012209582716503853)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, 103901646.1691807, 0.1691807061433792)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, 1.3559182448146114, 0.35591824481461143)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, 0.4221837138732041, 0.4221837138732041)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, 1512952485.078303, 0.07830309867858887)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, 0.25089200550351454, 0.25089200550351454)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, 69917173.22005546, 0.2200554609298706)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, 1228590802.0046532, 0.004653215408325195)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, 5.349677271986964, 0.3496772719869643)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, 4.609799651351639, 0.609799651351639)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, 2.476009903386441, 0.4760099033864411)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, 80305785.4798553, 0.4798552989959717)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, 1.4728421701590824, 0.47284217015908236)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, 0.9939766983739273, 0.9939766983739273)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, 152461650.27579722, 0.2757972180843353)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, 3.5606325284153026, 0.5606325284153026)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, 1000000002.8530337, 0.8530336618423462)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, 215268868.40989217, 0.40989217162132263)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, 1.9742180497747979, 0.9742180497747979)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, 155037879.86268485, 0.8626848459243774)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, 88793517.62025908, 0.6202590763568878)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, 0.546851013145387, 0.546851013145387)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, 89154879.02236004, 0.022360041737556458)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, 3.8525081365857305, 0.8525081365857305)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, 1.233022921730213, 0.2330229217302131)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, 0.09177851810771813, 0.09177851810771813)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, 40688055.09062066, 0.09062065929174423)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, 2.0187950874808553, 0.018795087480855344)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, 2.6729098096852857, 0.6729098096852857)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, 80305786.21000707, 0.21000707149505615)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, 1.583364427685972, 0.583364427685972)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, 1.3882366317393324, 0.3882366317393324)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, 1.5999246693081488, 0.5999246693081488)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, 1.6249727914321912, 0.6249727914321912)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, 91840506.80673286, 0.8067328631877899)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, 71715158.26413897, 0.26413896679878235)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, 189986234.65180102, 0.6518010199069977)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, 176775780.43807706, 0.43807706236839294)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, 1.151812980720573, 0.15181298072057303)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, 127955426.5559983, 0.555998295545578)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, 107008190.53202428, 0.5320242792367935)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, 0.8589476213311955, 0.8589476213311955)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, 3.564636488056597, 0.564636488056597)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, 3.1218687093490485, 0.12186870934904848)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, 1048312218.6730692, 0.6730692386627197)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, 965667185.13778, 0.13777995109558105)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, 0.4093526665411484, 0.4093526665411484)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, 71165575.44037801, 0.44037801027297974)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, 4.57693416302272, 0.5769341630227203)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, 85122396.02909544, 0.029095441102981567)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, 4.648330024224058, 0.6483300242240579)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, 1.7012984266073585, 0.7012984266073585)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, 4.120412984697993, 0.12041298469799333)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, 48.76043540586227, 0.7604354058622675)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, 3.495658562592636, 0.4956585625926362)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, 85122395.2268395, 0.22683949768543243)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, 4.229419046594004, 0.22941904659400425)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, 1.6015085003001182, 0.6015085003001182)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, 1.6760536585910413, 0.6760536585910413)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, 1.1994982296458598, 0.19949822964585984)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, 1010794396.6547742, 0.6547741889953613)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, 1010794396.5098057, 0.5098056793212891)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, 153417089.22221673, 0.22221672534942627)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, 3.152002360329047, 0.15200236032904701)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, 2.712429362421401, 0.7124293624214011)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, 0.9093160669630782, 0.9093160669630782)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, 3.348024683214573, 0.348024683214573)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, 122248764.23259409, 0.2325940877199173)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, 1.6831800572808668, 0.6831800572808668)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, 1.069206395097386, 0.06920639509738602)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, 1.5064737221142537, 0.5064737221142537)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, 8.716948583581814e-14, 8.716948583581814e-14)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, 17.083075994086023, 0.08307599408602329)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, 0.5474916306192323, 0.5474916306192323)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, 1.7401173651453745, 0.7401173651453745)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, 2.8203059263006383, 0.8203059263006383)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, 1512622500.0805044, 0.0805044174194336)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, 40688055.04662351, 0.04662351310253143)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, 205488600.18597928, 0.18597927689552307)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, 3.309032201672641, 0.309032201672641)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, 4.47392908520534, 0.4739290852053397)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, 142058308.98699012, 0.9869901239871979)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, 130875471.0380795, 0.03807950019836426)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, 169879620.11764595, 0.11764594912528992)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, 1772324322.6225414, 0.6225414276123047)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, 0.9489519908683832, 0.9489519908683832)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, 118822195.34540734, 0.3454073369503021)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, 0.6166567697365697, 0.6166567697365697)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, 0.42200967993559446, 0.42200967993559446)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, 1.9686456768812532, 0.9686456768812532)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, 1.9490759201830523, 0.9490759201830523)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, 1.644413686677947, 0.6444136866779471)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, 71715158.9129067, 0.9129067063331604)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, 1.7068113811262728, 0.7068113811262728)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, 4.761746961832214, 0.7617469618322144)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, 47988184.879423074, 0.8794230744242668)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, 3.2016192110889325, 0.20161921108893255)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, 0.5676786659028618, 0.5676786659028618)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, 1.6722419214137425, 0.6722419214137425)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, 2.45149133525133, 0.4514913352513301)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, 1.3821641614499425, 0.3821641614499425)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, 1.386700109446696, 0.38670010944669597)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, 2.768930147758783, 0.7689301477587831)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, 2.224494581929987, 0.22449458192998684)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, 99041047.65530457, 0.655304566025734)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, 3.814440085327677, 0.8144400853276772)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, 105087143.66257249, 0.6625724881887436)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, 1.4234977580164692, 0.42349775801646916)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, 102623306.32845166, 0.32845166325569153)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, 1.2180564967147436, 0.2180564967147436)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, 4.001913132962167, 0.0019131329621666637)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, 995853919.9248793, 0.9248793125152588)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, 71715157.65491812, 0.6549181193113327)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, 5.09900222436262, 0.09900222436261963)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, 1.489932912077975, 0.48993291207797496)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, 3.2455493017228814, 0.24554930172288136)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, 40.02980804497223, 0.029808044972227776)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, 123456789.98564644, 0.985646441578865)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, 1.8294531741784663, 0.8294531741784663)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, 169879619.64555934, 0.6455593407154083)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, 0.6682922961154265, 0.6682922961154265)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, 71715158.73092033, 0.7309203296899796)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, 4.721008758225073, 0.7210087582250733)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, 85970027.61167794, 0.6116779446601868)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, 165731002.61921397, 0.6192139685153961)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, 146587324.8043661, 0.8043661117553711)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, 2.7416064141531233, 0.7416064141531233)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, 0.9694645596990121, 0.9694645596990121)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, 1.65966097146055, 0.6596609714605499)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, 4.451042494689095, 0.4510424946890952)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, 140576362.14362016, 0.14362016320228577)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, 1.2818545061065951, 0.2818545061065951)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, 64159799.84253342, 0.8425334170460701)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, 210871829.56473884, 0.5647388398647308)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, 108867285.86630318, 0.8663031756877899)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, 165791438.08694223, 0.08694222569465637)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, 85970026.85145691, 0.8514569103717804)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, 3.776088612171603, 0.7760886121716029)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, 152212563.7637076, 0.7637076079845428)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, 2.214941422324843, 0.21494142232484315)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, 1.161199139427915, 0.16119913942791508)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, 1.0475619115628318, 0.04756191156283185)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, 1.5779607786881473, 0.5779607786881473)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, 1.2040606417384176, 0.20406064173841765)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, 3.4998813553652672, 0.49988135536526723)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, 99708119.1405163, 0.14051629602909088)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, 1228590800.8463624, 0.8463623523712158)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, 4.859807299707288, 0.8598072997072883)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, 129986732.71872947, 0.7187294661998749)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, 123456790.11626266, 0.11626265943050385)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, 885732378.0342572, 0.03425717353820801)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, 79568565.74741061, 0.7474106103181839)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, 2.9407057242361816, 0.9407057242361816)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, 1.0059321549355131, 0.005932154935513134)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, 69917173.82070811, 0.8207081109285355)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, 934904600.7262503, 0.7262502908706665)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, 103901647.25244018, 0.2524401843547821)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, 23.432625867237217, 0.43262586723721697)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, 1.480894212667249, 0.4808942126672491)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, 892327399.9821093, 0.9821093082427979)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, 103901647.30333556, 0.3033355623483658)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, 1.2078713925069458, 0.20787139250694575)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, 70256740.2708059, 0.27080589532852173)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, 3.111801410410773, 0.11180141041077318)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, 3.0024908730502404, 0.0024908730502404275)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, 127955427.22776476, 0.22776475548744202)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, 0.9644723056729113, 0.9644723056729113)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, 45.875209692352264, 0.8752096923522643)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, 2.6854038711548482, 0.6854038711548482)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, 2.2456616395979863, 0.24566163959798626)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, 2.366129592374307, 0.36612959237430687)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, 0.37881257655771333, 0.37881257655771333)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, 5.239730326375177, 0.23973032637517733)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, 1.3707080934579263, 0.3707080934579263)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, 4.101448150667928, 0.10144815066792834)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, 152212564.2426438, 0.242643803358078)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, 3.8948495863461208, 0.8948495863461208)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, 2.861144501035589, 0.8611445010355889)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, 0.5217863769612878, 0.5217863769612878)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, 1.2335573494964835, 0.23355734949648355)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, 2.1637751440827753, 0.16377514408277527)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, 2.9583607736879247, 0.9583607736879247)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, 6.469435978678375, 0.4694359786783746)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, 0.053575469383812815, 0.053575469383812815)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, 1.2457203775539736, 0.24572037755397358)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, 1000000001.1321005, 0.13210046291351318)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, 1006089875.076846, 0.07684600353240967)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, 0.6918541917840608, 0.6918541917840608)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, 5.8249905652306655, 0.8249905652306655)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, 1419776056.1154466, 0.11544656753540039)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, 4.972050090752265, 0.9720500907522647)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, 20.715983391477206, 0.7159833914772058)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, 3.048089164041137, 0.04808916404113717)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, 1.7699747638540608, 0.7699747638540608)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, 6.365129904599676, 0.36512990459967565)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, 1.8137937849121724, 0.8137937849121724)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, 971773012.8434243, 0.8434243202209473)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, 199068786.95279548, 0.9527954757213593)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, 1.153995756077129e-13, 1.153995756077129e-13)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, 2.068560265473651, 0.0685602654736508)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, 72999332.77292487, 0.7729248702526093)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, 47988185.35787119, 0.3578711897134781)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, 4.497244651150888, 0.4972446511508881)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, 2.841018813581627, 0.841018813581627)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, 5.368990519330397, 0.3689905193303966)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, 0.7253931749442393, 0.7253931749442393)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, 1.2648775379699755, 0.2648775379699755)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, 102291146.47871837, 0.4787183701992035)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, 31.054544691235577, 0.05454469123557715)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, 1006089874.537642, 0.5376420021057129)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, 4.161195098170445, 0.1611950981704453)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, 0.7672173921458424, 0.7672173921458424)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, 2.6406030996885343, 0.6406030996885343)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, 675898762.3700281, 0.37002813816070557)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, 0.62883132667762, 0.62883132667762)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, 1.2325502630134941, 0.23255026301349413)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, 2.2074957652265406, 0.20749576522654056)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, 2.7129793793402177, 0.7129793793402177)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, 2.0638686802658897, 0.06386868026588965)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, 0.6986394779433207, 0.6986394779433207)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, 4.422285596119231, 0.4222855961192309)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, 3.0721490595114784, 0.07214905951147843)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, 968285411.0685716, 0.06857156753540039)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, 3.919223367045232, 0.9192233670452321)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, 2.7383829748041504, 0.7383829748041504)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, 155869812.6985208, 0.6985208094120026)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, 81657494.91447921, 0.914479210972786)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, 1.4483390412564068, 0.4483390412564068)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, 3.352304895642353, 0.3523048956423529)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, 3.2425326639458927, 0.24253266394589268)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, 6.508136123839446, 0.5081361238394457)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, 17.515612451054224, 0.5156124510542242)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, 88744064.45841798, 0.45841798186302185)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, 2.5993867182527106, 0.5993867182527106)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, 0.3634036476711005, 0.3634036476711005)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, 4.14818330198331, 0.14818330198330987)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, 956527934.9385203, 0.9385203123092651)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, 3.520793864750637, 0.5207938647506372)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, 4.3465154691927355, 0.34651546919273546)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, 5.938402206005644, 0.9384022060056436)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, 4.100089638676446, 0.1000896386764456)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, 129544293.13352145, 0.1335214525461197)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, 2.498703317680476, 0.49870331768047604)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, 1.6740097750362195, 0.6740097750362195)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, 653027733.8232279, 0.8232278823852539)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, 72999331.19192737, 0.19192737340927124)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, 4.117955701746306, 0.11795570174630576)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, 2.1553211647796764, 0.1553211647796764)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, 3.784136858006861, 0.7841368580068608)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, 2.4633944828628183, 0.46339448286281826)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, 129986733.69689786, 0.6968978643417358)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, 26.3955133855236, 0.39551338552359994)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, 4.91336531977808, 0.9133653197780802)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, 3.8502862235693445, 0.8502862235693445)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, 15.62693992992976, 0.62693992992976)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, 3.7533150174835392, 0.7533150174835392)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, 0.9610188874754886, 0.9610188874754886)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, 2.815451273906486, 0.8154512739064859)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, 26349040.00178345, 0.0017834492027759552)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, 4.159352773362228, 0.15935277336222775)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, 6.84118054093856, 0.8411805409385602)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, 2.466728180588806, 0.46672818058880594)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, 37.89588753091561, 0.8958875309156085)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, 4.2311497474524185, 0.23114974745241845)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, 1.897335852598901, 0.897335852598901)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, 2.155529397249772, 0.15552939724977222)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, 279633266.0636109, 0.06361091136932373)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, 2.8903640353980733, 0.8903640353980733)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, 1.5879028870350205, 0.5879028870350205)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, 5.231583142692421, 0.23158314269242108)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, 598109094.097449, 0.09744894504547119)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, 1000000001.1951027, 0.19510269165039062)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, 118822194.39709312, 0.39709311723709106)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, 0.05286469170150809, 0.05286469170150809)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, 4.40758048479924, 0.40758048479924014)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, 756590995.0195402, 0.01954019069671631)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, 5.7700156573715375, 0.7700156573715375)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, 1254747452.6117423, 0.6117422580718994)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, 102623305.64383408, 0.6438340842723846)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, 1.4074156499067956, 0.4074156499067956)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, 3.8432429867195856, 0.8432429867195856)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, 96369038.43482052, 0.4348205178976059)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, 187560222.0893026, 0.08930259943008423)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, 893866957.0346322, 0.034632205963134766)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, 93513771.27305332, 0.2730533182621002)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, 2.8693321925653903, 0.8693321925653903)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, 1.6417216683966669, 0.6417216683966669)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, 3.504896352869404, 0.5048963528694039)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, 5.147499120792044, 0.14749912079204375)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, 1654142220.5871673, 0.5871672630310059)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, 0.46534713541301165, 0.46534713541301165)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, 830688231.8381917, 0.8381917476654053)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, 1.4492363814309515, 0.44923638143095146)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, 4.715051244372558, 0.7150512443725576)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, 71715158.4868071, 0.48680709302425385)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, 266427705.23481366, 0.2348136603832245)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, 2.0309799207968124, 0.030979920796812443)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, 3.3059891919832824, 0.30598919198328245)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, 159707685.35819337, 0.35819336771965027)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, 2.912160789111475, 0.9121607891114749)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, 149951713.40640524, 0.4064052402973175)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, 6.674305171441476e-14, 6.674305171441476e-14)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, 103901646.3240433, 0.32404330372810364)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, 85987202.98388521, 0.9838852137327194)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, 0.033376509981014824, 0.033376509981014824)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, 0.7918273056198739, 0.7918273056198739)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, 73240795.29430585, 0.29430584609508514)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, 2.3929459872882646, 0.3929459872882646)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, 2.882135001101608, 0.882135001101608)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, 4.911444862890861, 0.9114448628908614)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, 73240795.29440881, 0.29440881311893463)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, 1229229865.1402571, 0.1402571201324463)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, 123456789.61373438, 0.6137343794107437)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, 2.917257871868941, 0.9172578718689408)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, 4.858923580280865, 0.858923580280865)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, 1.6635554426074395, 0.6635554426074395)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, 999999999.4860209, 0.48602092266082764)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, 1.9023534234967674, 0.9023534234967674)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, 1.5029843859651806, 0.5029843859651806)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, 1229229865.8553157, 0.8553156852722168)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, 99566554.9084163, 0.9084163010120392)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, 1294654307.9610417, 0.9610416889190674)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, 999999999.4891675, 0.4891674518585205)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, 5.2660866082683056e-14, 5.2660866082683056e-14)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, 2.083491531346205, 0.0834915313462048)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, 4.978377459089754, 0.9783774590897538)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, 2.1038044479035123, 0.10380444790351229)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, 1.9555841616563527, 0.9555841616563527)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, 6.8641990896352985, 0.8641990896352985)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, 1229229865.7012644, 0.7012643814086914)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, 4.930922427236803, 0.9309224272368031)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, 123456788.97332755, 0.9733275473117828)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, 3.4928323623182234, 0.49283236231822336)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, 3.45809496103848, 0.4580949610384799)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, 1384580558.1315536, 0.13155364990234375)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, 3.680356945912665, 0.6803569459126648)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, 1000000000.1642697, 0.16426968574523926)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, 62.873852229672735, 0.8738522296727353)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, 4.71212428116326, 0.71212428116326)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, 7.065170574106334, 0.0651705741063342)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, 123456788.26121484, 0.26121483743190765)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, 1.6786620763518647, 0.6786620763518647)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, 1000000000.7742487, 0.7742487192153931)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, 2.856367834411976, 0.8563678344119761)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, 3.6258154191137786, 0.6258154191137786)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, 73240794.75702275, 0.7570227533578873)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, 45923672.20052228, 0.200522281229496)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, 123456790.4923905, 0.4923904985189438)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, 4.161976498149151, 0.16197649814915138)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, 1.3773504063015731, 0.3773504063015731)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, 1073429520.4802737, 0.4802737236022949)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, 5.238183291805815, 0.23818329180581532)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, 0.9475445651677811, 0.9475445651677811)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, 123456789.10631168, 0.10631167888641357)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, 123456787.87268664, 0.8726866394281387)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, 2.8514903094717257, 0.8514903094717257)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, 3.8038161366236887, 0.8038161366236887)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, 2.9052295641745283, 0.9052295641745283)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, 4.738055552597417, 0.7380555525974168)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, 2.028791238220267, 0.02879123822026708)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, 4.499479890100028, 0.49947989010002836)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, 2.5893494745632624, 0.5893494745632624)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, 1229229866.5380485, 0.538048505783081)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, 4.2883691790192975, 0.2883691790192975)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, 0.5428356289955849, 0.5428356289955849)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, 0.7969820102774821, 0.7969820102774821)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, 1351125324.1225882, 0.1225881576538086)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, 1384580558.5685396, 0.5685396194458008)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, 3.1487079034789054, 0.1487079034789054)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, 1.289558971354532, 0.2895589713545319)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, 1.8877400816707917, 0.8877400816707917)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, 3.7686475879605545, 0.7686475879605545)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, 0.8227768192473903, 0.8227768192473903)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, 36.78671574816508, 0.7867157481650793)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, 5.0767468183802, 0.07674681838020003)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, 2.88240710280967, 0.8824071028096698)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, 0.48715763260143174, 0.48715763260143174)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, 677528898.3094705, 0.309470534324646)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, 766121920.3722042, 0.3722041845321655)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, 1.3170331660745653, 0.31703316607456533)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, 1229229865.5798495, 0.5798494815826416)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, 0.5642363472800015, 0.5642363472800015)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, 2.645141870039688, 0.645141870039688)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, 5.393461110547214e-14, 5.393461110547214e-14)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, 3.793313274865695, 0.793313274865695)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, 0.891071920894634, 0.891071920894634)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, 2.2625579729956993, 0.2625579729956993)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, 1206157407.981305, 0.9813048839569092)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, 163531743.5166275, 0.5166274905204773)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, 1.8771727402721947, 0.8771727402721947)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, 5.003320969221821, 0.003320969221820569)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, 4.9501672901725, 0.9501672901724998)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, 1229229866.7411385, 0.7411384582519531)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, 5.695637034282437, 0.695637034282437)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, 1.913474123234836, 0.913474123234836)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, 102453751.13899957, 0.1389995664358139)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, 1.9374816253115514, 0.9374816253115514)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, 1723108271.3807466, 0.38074660301208496)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, 0.5756305324119158, 0.5756305324119158)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, 73240794.13624364, 0.13624364137649536)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, 0.6120323388811058, 0.6120323388811058)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, 2.5865912499383046, 0.5865912499383046)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, 1.2318752365430112, 0.23187523654301123)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, 4.641693936199377, 0.6416939361993768)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, 2.222873397249589, 0.2228733972495891)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, 1.6488359107293853, 0.6488359107293853)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, 848961777.5784919, 0.5784919261932373)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, 1.7967012601226822, 0.7967012601226822)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, 2.5146304716490455, 0.5146304716490455)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, 5.391052425043679, 0.39105242504367865)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, 5.470615312555069, 0.4706153125550694)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, 6.271747588894711, 0.2717475888947112)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, 5.5908134764808763e-14, 5.5908134764808763e-14)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, 1000000000.1863974, 0.18639743328094482)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, 3.090319354363427, 0.09031935436342708)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, 0.7909611825056085, 0.7909611825056085)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, 123456789.38177297, 0.3817729651927948)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, 1000000000.3212856, 0.321285605430603)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, 1.979308639514864, 0.979308639514864)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, 1471360913.9633186, 0.9633185863494873)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, 1723108272.2679431, 0.2679431438446045)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, 2.1970917246863646, 0.1970917246863646)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, 3.9812582314541087, 0.9812582314541087)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, 5.930447499556583, 0.9304474995565828)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, 2.0735815716701733, 0.07358157167017332)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, 0.42683101686930675, 0.42683101686930675)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, 134973157.7987596, 0.7987596094608307)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, 893339812.558286, 0.5582859516143799)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, 123456788.06590854, 0.0659085363149643)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, 1.0738715197476145, 0.07387151974761452)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, 0.664689946018536, 0.664689946018536)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, 3.161413122862707, 0.16141312286270715)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, 182374052.988497, 0.9884969890117645)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, 60.30615572770495, 0.30615572770494737)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, 1229229866.966963, 0.9669630527496338)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, 5.22494631007442, 0.22494631007441956)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, 65070291.11403904, 0.11403904110193253)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, 782547117.4665667, 0.46656668186187744)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, 114214533.70884219, 0.7088421881198883)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, 2.70653481653552, 0.7065348165355201)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, 2.015066579785924, 0.015066579785924183)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, 1.90607317872839, 0.90607317872839)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, 6.140503686609774, 0.1405036866097742)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, 2.1577322113695923, 0.15773221136959226)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, 3.856020528177181, 0.8560205281771811)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, 919744840.2478453, 0.24784529209136963)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, 4.484794293586382, 0.4847942935863818)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, 4.7022843729355105e-14, 4.7022843729355105e-14)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, 1229229865.6592944, 0.6592943668365479)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, 4.981009430076146, 0.9810094300761456)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, 1986418289.245226, 0.2452259063720703)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, 93455188.34470399, 0.3447039872407913)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, 2.646553880806146, 0.6465538808061462)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, 2.8345638414414873, 0.8345638414414873)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, 2.419818942563205, 0.41981894256320507)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, 2.941482764434534, 0.941482764434534)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, 5.219269860085964, 0.21926986008596394)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, 1.8795690386551904, 0.8795690386551904)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, 6.898984246287797, 0.8989842462877968)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, 182374053.50176996, 0.5017699599266052)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, 1723108270.4858537, 0.4858536720275879)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, 3.4883455940739276, 0.48834559407392764)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, 1.8445209035218229, 0.8445209035218229)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, 664163512.9412829, 0.9412828683853149)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, 1597262695.0750153, 0.07501530647277832)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, 73240793.9346574, 0.9346573948860168)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, 2.0340432845946337, 0.03404328459463368)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, 4.875955692732683, 0.875955692732683)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, 1.598922505520863, 0.5989225055208629)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, 3.3827333214216395, 0.3827333214216395)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, 999999999.8264782, 0.8264782428741455)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, 1384580557.4301362, 0.43013620376586914)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, 3.768732537605109, 0.7687325376051088)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, 4.884604642638587, 0.8846046426385872)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, 0.7845732144390045, 0.7845732144390045)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, 36.904156632137365, 0.9041566321373651)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, 999999999.5414175, 0.5414174795150757)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, 4.993941384643309, 0.9939413846433087)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, 3.2742165774045446, 0.27421657740454464)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, 140801122.81218356, 0.8121835589408875)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, 2.8816191596252043, 0.8816191596252043)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, 3.4457258268165862, 0.44572582681658623)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, 1.587041111338507, 0.587041111338507)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, 1.8308791886637201, 0.8308791886637201)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, 3.642286004919871, 0.6422860049198711)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, 0.7994421867451703, 0.7994421867451703)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, 2.8029589290534256, 0.8029589290534256)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, 2.978127229268625, 0.9781272292686252)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, 2.4923104995186036, 0.4923104995186036)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, 1.5130749528156522, 0.5130749528156522)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, 6.253385239670681, 0.2533852396706813)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, 134973157.61863142, 0.6186314225196838)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, 1.205395249404691, 0.2053952494046909)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, 2.329278726033276, 0.3292787260332761)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, 21.805294850523033, 0.8052948505230333)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, 4.536211190094444, 0.536211190094444)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, 1.344458939951214, 0.3444589399512139)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, 3.045168224231271, 0.0451682242312712)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, 4.783168993031427, 0.7831689930314267)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, 66999503.12475923, 0.12475922703742981)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, 5.259950864919679, 0.2599508649196789)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, 2.987133584995163, 0.987133584995163)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, 4.240960218327359, 0.24096021832735914)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, 4.476288945408861, 0.4762889454088608)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, 2.2992400809298648, 0.29924008092986476)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, 996636660.2874261, 0.2874261140823364)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, 73240794.58909574, 0.5890957415103912)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, 5.417040590811407, 0.417040590811407)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, 152513631.04137567, 0.04137566685676575)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, 4.106908186223707, 0.10690818622370735)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, 3.19262408857043, 0.19262408857043)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, 1464633345.0109391, 0.01093912124633789)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, 55.28382817708639, 0.2838281770863915)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, 1597262694.838057, 0.8380570411682129)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, 90469854.40398492, 0.4039849191904068)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, 3.4589981582660956, 0.4589981582660956)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, 1082927605.9870417, 0.987041711807251)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, 0.460697474629477, 0.460697474629477)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, 1.113554753828084, 0.11355475382808411)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, 2.9075883242759875, 0.9075883242759875)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, 263758492.4909119, 0.49091190099716187)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, 1.6674154758282402, 0.6674154758282402)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, 0.36168293045779254, 0.36168293045779254)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, 999999999.993297, 0.9932969808578491)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, 152513630.9948088, 0.9948087930679321)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, 1.322218141624517, 0.3222181416245169)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, 105172788.75918725, 0.759187251329422)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, 4.357294426031714, 0.35729442603171435)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, 0.7290579755459562, 0.7290579755459562)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, 3.0238454764740426, 0.02384547647404256)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, 2.562591235912451, 0.5625912359124512)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, 664163512.7971014, 0.7971013784408569)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, 123456789.41458373, 0.4145837277173996)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, 1.1058781831112812, 0.10587818311128117)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, 3.2017580671284946, 0.20175806712849464)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, 175328559.43259108, 0.4325910806655884)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, 3.6110351775233362, 0.6110351775233362)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, 1082927605.3966713, 0.3966712951660156)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, 646662589.8603498, 0.8603497743606567)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, 4.742272044774383, 0.7422720447743831)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, 877967248.8858345, 0.8858344554901123)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, 2.6769913144945825, 0.6769913144945825)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, 50.65164625410452, 0.65164625410452)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, 664163512.6699505, 0.6699504852294922)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, 2.1449768367173228, 0.14497683671732275)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, 4.033550771948594, 0.033550771948593905)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, 3.721355448381416, 0.721355448381416)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, 1082927604.9299798, 0.9299798011779785)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, 4.824840553345343e-14, 4.824840553345343e-14)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, 3.354644497379619, 0.3546444973796188)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, 669622968.063163, 0.06316304206848145)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, 1351125323.9961414, 0.9961414337158203)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, 2.4896160061839256, 0.48961600618392564)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, 217573194.43245178, 0.4324517846107483)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, 1.2543890394826862, 0.2543890394826862)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, 5.515391008083752, 0.5153910080837516)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, 1066526832.6733472, 0.6733472347259521)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, 1229229868.049613, 0.049612998962402344)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, 1.1694988007610359, 0.16949880076103585)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, 650832530.1513349, 0.15133488178253174)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, 1000000000.9718553, 0.9718552827835083)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, 2.707236543333476, 0.707236543333476)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, 1.7604539677470585, 0.7604539677470585)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, 6.655667101588029, 0.6556671015880289)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, 6.047621464467575, 0.04762146446757498)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, 0.05189920542536752, 0.05189920542536752)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, 4.08794494741007, 0.08794494741006975)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, 1.1316361401991273, 0.13163614019912728)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, 1.4226493680879435, 0.4226493680879435)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, 893339812.0990623, 0.09906232357025146)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, 5.400497895714986, 0.4004978957149863)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, 615338120.6687125, 0.6687124967575073)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, 5.918216465127125, 0.9182164651271254)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, 7.733865634033387, 0.7338656340333873)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, 1.6605424612703235, 0.6605424612703235)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, 999999999.9461185, 0.9461184740066528)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, 1.4445597938419295, 0.44455979384192945)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, 0.9778365407795, 0.9778365407795)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, 217573193.43526092, 0.43526092171669006)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, 9.332627907064017, 0.33262790706401724)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, 1090935584.7609901, 0.7609901428222656)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, 123456788.29602514, 0.2960251420736313)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, 0.10379882677787544, 0.10379882677787544)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, 1723108271.1351836, 0.13518357276916504)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, 7.842178058670941, 0.8421780586709406)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, 4.20266307434997, 0.20266307434997)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, 1106424669.9524183, 0.952418327331543)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, 5.02354472078337, 0.02354472078337011)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, 48.950870844883234, 0.9508708448832337)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, 0.001758005350385459, 0.001758005350385459)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, 1294654307.112075, 0.1120750904083252)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, 1.994706057525245, 0.9947060575252451)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, 2.131745598483911, 0.13174559848391088)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, 3.3627566701346625, 0.3627566701346625)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, 105378469.94508764, 0.9450876414775848)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, 0.6681010016576117, 0.6681010016576117)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, 1.5676599004053826, 0.5676599004053826)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, 1000000000.0058513, 0.005851268768310547)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, 5.539906358401206, 0.5399063584012058)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, 2.27672862118226, 0.27672862118226016)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, 1085302460.3708425, 0.37084245681762695)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, 7.340157564283577, 0.3401575642835768)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, 6.996964342868165, 0.9969643428681652)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, 1.018546268805337, 0.01854626880533705)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, 1.8619790591779233, 0.8619790591779233)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, 0.3728951180799692, 0.3728951180799692)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, 0.3991957218297122, 0.3991957218297122)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, 5.155487976218455e-14, 5.155487976218455e-14)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, 2.036226004256484, 0.036226004256484146)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, 0.6970123381373079, 0.6970123381373079)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, 3.2249590188964707, 0.22495901889647074)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, 123456787.18552905, 0.18552905321121216)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, 2.1618409124840974, 0.16184091248409738)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, 1723108271.997475, 0.9974749088287354)
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, 3.9734819465815625, 0.9734819465815625)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, 6.920473543790961, 0.920473543790961)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, 3.8435920626367714, 0.8435920626367714)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, 158917689.95124128, 0.9512412846088409)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, 1.9372025694972956, 0.9372025694972956)
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, 4.807212242209201, 0.807212242209201)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, 4.510902988096851, 0.5109029880968512)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, 3.5449533855060036, 0.5449533855060036)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, 5.089361995862452, 0.0893619958624523)
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, 7.004599772858476, 0.004599772858475681)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, 5.814742635418957, 0.8147426354189573)
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, 2.0668427642834204, 0.0668427642834204)
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, 4.915669717009991, 0.9156697170099912)
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, 2.152398561613328, 0.1523985616133281)
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, 275643913.27707875, 0.2770787477493286)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, 1986418288.2958624, 0.29586243629455566)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, 2.9177989873931445, 0.9177989873931445)
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, 1.460649663167366, 0.460649663167366)
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, 5.217885299187503, 0.2178852991875031)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, 114214534.04054706, 0.04054705798625946)
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, 2917273460.883358, 0.8833580017089844)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, 1085302459.7894087, 0.7894086837768555)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, 5.48766061926811, 0.48766061926810966)
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, 0.79072365937356, 0.79072365937356)
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, 0.7619332487651943, 0.7619332487651943)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, 5.7666482426650125, 0.7666482426650125)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, 35.92522727463808, 0.9252272746380825)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, 70.02074193640142, 0.020741936401421412)
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, 823684455.4438579, 0.44385790824890137)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, 3.006426926531699, 0.006426926531699184)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, 4.040047572999139, 0.04004757299913919)
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, 8.687515297580886, 0.6875152975808856)
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, 5.182106381147949, 0.18210638114794886)
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, 824766492.7477044, 0.7477043867111206)
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, 73240794.35596104, 0.35596103966236115)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, 10.89462555210993, 0.8946255521099307)
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, 9.574326072968619, 0.5743260729686188)
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, 0.23875095618413633, 0.23875095618413633)
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, 2.6408912697708957, 0.6408912697708957)
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, 1.0756313214858582, 0.07563132148585816)
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, 4.55391467984184, 0.5539146798418404)
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, 0.6252488281656963, 0.6252488281656963)
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, 123456791.2361226, 0.23612259328365326)
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, 1.2408641519411558, 0.24086415194115585)
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, 1229229867.5450604, 0.545060396194458)
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, 114214535.35449347, 0.35449346899986267)
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, 2.85239108523822, 0.8523910852382199)
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, 0.9379060141393113, 0.9379060141393113)
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, 0.018399968753522344, 0.018399968753522344)
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, 0.36196762181635134, 0.36196762181635134)
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, 1.2149144302339392, 0.2149144302339392)
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, 1.0293132231308781, 0.02931322313087814)
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, 2.4602748862251587e-14, 2.4602748862251587e-14)
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, 1.6545550268805593, 0.6545550268805593)
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, 4.6600822358584795, 0.6600822358584795)
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, 1.8813790109677413, 0.8813790109677413)
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, 4.869263033194584, 0.8692630331945841)
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, 774025829.4255886, 0.42558860778808594)
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, 182374053.9140266, 0.9140265882015228)
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, 7.122831784956886e-14, 7.122831784956886e-14)
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, 2.998720971722422, 0.9987209717224221)
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, 1723108272.3818932, 0.3818931579589844)
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, 2172041431.581541, 0.5815410614013672)
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, 123456788.98954034, 0.9895403385162354)
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, 5.995693783949557, 0.995693783949557)
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, 6.990901192878196, 0.9909011928781961)
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, 85459139.52462885, 0.5246288478374481)
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, 9.93444512586173, 0.9344451258617301)
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, 1915434693.6848624, 0.6848623752593994)
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
}
