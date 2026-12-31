public static class Test
{
    static void Check(int c, long n, System.Numerics.BigInteger expected)
    {
        System.Numerics.BigInteger result = Solution.FibFib(n);
        if (result != expected)
        {
            throw new Exception($"case {c}: FibFib({n}) returned {result}, expected {expected}");
        }
    }

    static class Chunk0000
    {
        public static void Run()
        {
            Check(0, 2L, System.Numerics.BigInteger.Parse("1"));
            System.Console.WriteLine("ok 0 HEP_OK_TOKEN");
            Check(1, 1L, System.Numerics.BigInteger.Parse("0"));
            System.Console.WriteLine("ok 1 HEP_OK_TOKEN");
            Check(2, 5L, System.Numerics.BigInteger.Parse("4"));
            System.Console.WriteLine("ok 2 HEP_OK_TOKEN");
            Check(3, 8L, System.Numerics.BigInteger.Parse("24"));
            System.Console.WriteLine("ok 3 HEP_OK_TOKEN");
            Check(4, 10L, System.Numerics.BigInteger.Parse("81"));
            System.Console.WriteLine("ok 4 HEP_OK_TOKEN");
            Check(5, 12L, System.Numerics.BigInteger.Parse("274"));
            System.Console.WriteLine("ok 5 HEP_OK_TOKEN");
            Check(6, 14L, System.Numerics.BigInteger.Parse("927"));
            System.Console.WriteLine("ok 6 HEP_OK_TOKEN");
            Check(7, 20L, System.Numerics.BigInteger.Parse("35890"));
            System.Console.WriteLine("ok 7 HEP_OK_TOKEN");
            Check(8, 0L, System.Numerics.BigInteger.Parse("0"));
            System.Console.WriteLine("ok 8 HEP_OK_TOKEN");
            Check(9, 15L, System.Numerics.BigInteger.Parse("1705"));
            System.Console.WriteLine("ok 9 HEP_OK_TOKEN");
            Check(10, 23L, System.Numerics.BigInteger.Parse("223317"));
            System.Console.WriteLine("ok 10 HEP_OK_TOKEN");
            Check(11, 21L, System.Numerics.BigInteger.Parse("66012"));
            System.Console.WriteLine("ok 11 HEP_OK_TOKEN");
            Check(12, 25L, System.Numerics.BigInteger.Parse("755476"));
            System.Console.WriteLine("ok 12 HEP_OK_TOKEN");
            Check(13, 13L, System.Numerics.BigInteger.Parse("504"));
            System.Console.WriteLine("ok 13 HEP_OK_TOKEN");
            Check(14, 19L, System.Numerics.BigInteger.Parse("19513"));
            System.Console.WriteLine("ok 14 HEP_OK_TOKEN");
            Check(15, 57L, System.Numerics.BigInteger.Parse("222332455004452"));
            System.Console.WriteLine("ok 15 HEP_OK_TOKEN");
            Check(16, 22L, System.Numerics.BigInteger.Parse("121415"));
            System.Console.WriteLine("ok 16 HEP_OK_TOKEN");
            Check(17, 24L, System.Numerics.BigInteger.Parse("410744"));
            System.Console.WriteLine("ok 17 HEP_OK_TOKEN");
            Check(18, 56L, System.Numerics.BigInteger.Parse("120879712950776"));
            System.Console.WriteLine("ok 18 HEP_OK_TOKEN");
            Check(19, 18L, System.Numerics.BigInteger.Parse("10609"));
            System.Console.WriteLine("ok 19 HEP_OK_TOKEN");
            Check(20, 0L, System.Numerics.BigInteger.Parse("0"));
            System.Console.WriteLine("ok 20 HEP_OK_TOKEN");
            Check(21, 1L, System.Numerics.BigInteger.Parse("0"));
            System.Console.WriteLine("ok 21 HEP_OK_TOKEN");
            Check(22, 58L, System.Numerics.BigInteger.Parse("408933139743937"));
            System.Console.WriteLine("ok 22 HEP_OK_TOKEN");
            Check(23, 11L, System.Numerics.BigInteger.Parse("149"));
            System.Console.WriteLine("ok 23 HEP_OK_TOKEN");
            Check(24, 26L, System.Numerics.BigInteger.Parse("1389537"));
            System.Console.WriteLine("ok 24 HEP_OK_TOKEN");
            Check(25, 60L, System.Numerics.BigInteger.Parse("1383410902447554"));
            System.Console.WriteLine("ok 25 HEP_OK_TOKEN");
            Check(26, 4L, System.Numerics.BigInteger.Parse("2"));
            System.Console.WriteLine("ok 26 HEP_OK_TOKEN");
            Check(27, 59L, System.Numerics.BigInteger.Parse("752145307699165"));
            System.Console.WriteLine("ok 27 HEP_OK_TOKEN");
            Check(28, 16L, System.Numerics.BigInteger.Parse("3136"));
            System.Console.WriteLine("ok 28 HEP_OK_TOKEN");
            Check(29, 27L, System.Numerics.BigInteger.Parse("2555757"));
            System.Console.WriteLine("ok 29 HEP_OK_TOKEN");
            Check(30, 28L, System.Numerics.BigInteger.Parse("4700770"));
            System.Console.WriteLine("ok 30 HEP_OK_TOKEN");
            Check(31, 3L, System.Numerics.BigInteger.Parse("1"));
            System.Console.WriteLine("ok 31 HEP_OK_TOKEN");
            Check(32, 17L, System.Numerics.BigInteger.Parse("5768"));
            System.Console.WriteLine("ok 32 HEP_OK_TOKEN");
            Check(33, 61L, System.Numerics.BigInteger.Parse("2544489349890656"));
            System.Console.WriteLine("ok 33 HEP_OK_TOKEN");
            Check(34, 62L, System.Numerics.BigInteger.Parse("4680045560037375"));
            System.Console.WriteLine("ok 34 HEP_OK_TOKEN");
            Check(35, 29L, System.Numerics.BigInteger.Parse("8646064"));
            System.Console.WriteLine("ok 35 HEP_OK_TOKEN");
            Check(36, 30L, System.Numerics.BigInteger.Parse("15902591"));
            System.Console.WriteLine("ok 36 HEP_OK_TOKEN");
            Check(37, 31L, System.Numerics.BigInteger.Parse("29249425"));
            System.Console.WriteLine("ok 37 HEP_OK_TOKEN");
            Check(38, 32L, System.Numerics.BigInteger.Parse("53798080"));
            System.Console.WriteLine("ok 38 HEP_OK_TOKEN");
            Check(39, 48L, System.Numerics.BigInteger.Parse("922906855808"));
            System.Console.WriteLine("ok 39 HEP_OK_TOKEN");
            Check(40, 47L, System.Numerics.BigInteger.Parse("501774317241"));
            System.Console.WriteLine("ok 40 HEP_OK_TOKEN");
            Check(41, 46L, System.Numerics.BigInteger.Parse("272809183135"));
            System.Console.WriteLine("ok 41 HEP_OK_TOKEN");
            Check(42, 55L, System.Numerics.BigInteger.Parse("65720971788709"));
            System.Console.WriteLine("ok 42 HEP_OK_TOKEN");
            Check(43, 49L, System.Numerics.BigInteger.Parse("1697490356184"));
            System.Console.WriteLine("ok 43 HEP_OK_TOKEN");
            Check(44, 50L, System.Numerics.BigInteger.Parse("3122171529233"));
            System.Console.WriteLine("ok 44 HEP_OK_TOKEN");
            Check(45, 51L, System.Numerics.BigInteger.Parse("5742568741225"));
            System.Console.WriteLine("ok 45 HEP_OK_TOKEN");
            Check(46, 52L, System.Numerics.BigInteger.Parse("10562230626642"));
            System.Console.WriteLine("ok 46 HEP_OK_TOKEN");
            Check(47, 53L, System.Numerics.BigInteger.Parse("19426970897100"));
            System.Console.WriteLine("ok 47 HEP_OK_TOKEN");
            Check(48, 54L, System.Numerics.BigInteger.Parse("35731770264967"));
            System.Console.WriteLine("ok 48 HEP_OK_TOKEN");
            Check(49, 33L, System.Numerics.BigInteger.Parse("98950096"));
            System.Console.WriteLine("ok 49 HEP_OK_TOKEN");
        }
    }

    static class Chunk0001
    {
        public static void Run()
        {
            Check(50, 73L, System.Numerics.BigInteger.Parse("3814116544533214284"));
            System.Console.WriteLine("ok 50 HEP_OK_TOKEN");
            Check(51, 34L, System.Numerics.BigInteger.Parse("181997601"));
            System.Console.WriteLine("ok 51 HEP_OK_TOKEN");
            Check(52, 63L, System.Numerics.BigInteger.Parse("8607945812375585"));
            System.Console.WriteLine("ok 52 HEP_OK_TOKEN");
            Check(53, 45L, System.Numerics.BigInteger.Parse("148323355432"));
            System.Console.WriteLine("ok 53 HEP_OK_TOKEN");
            Check(54, 72L, System.Numerics.BigInteger.Parse("2073693258389777176"));
            System.Console.WriteLine("ok 54 HEP_OK_TOKEN");
            Check(55, 98L, System.Numerics.BigInteger.Parse("15762679542071167858843489"));
            System.Console.WriteLine("ok 55 HEP_OK_TOKEN");
            Check(56, 100L, System.Numerics.BigInteger.Parse("53324762928098149064722658"));
            System.Console.WriteLine("ok 56 HEP_OK_TOKEN");
            Check(57, 97L, System.Numerics.BigInteger.Parse("8569995677610263592944752"));
            System.Console.WriteLine("ok 57 HEP_OK_TOKEN");
            Check(58, 71L, System.Numerics.BigInteger.Parse("1127444240280152749"));
            System.Console.WriteLine("ok 58 HEP_OK_TOKEN");
            Check(59, 43L, System.Numerics.BigInteger.Parse("43844049029"));
            System.Console.WriteLine("ok 59 HEP_OK_TOKEN");
            Check(60, 9L, System.Numerics.BigInteger.Parse("44"));
            System.Console.WriteLine("ok 60 HEP_OK_TOKEN");
            Check(61, 35L, System.Numerics.BigInteger.Parse("334745777"));
            System.Console.WriteLine("ok 61 HEP_OK_TOKEN");
            Check(62, 44L, System.Numerics.BigInteger.Parse("80641778674"));
            System.Console.WriteLine("ok 62 HEP_OK_TOKEN");
            Check(63, 99L, System.Numerics.BigInteger.Parse("28992087708416717612934417"));
            System.Console.WriteLine("ok 63 HEP_OK_TOKEN");
            Check(64, 102L, System.Numerics.BigInteger.Parse("180396380815100901214157639"));
            System.Console.WriteLine("ok 64 HEP_OK_TOKEN");
        }
    }

    public static void Main()
    {
        Chunk0000.Run();
        Chunk0001.Run();
        Console.WriteLine("OK");
    }
}
