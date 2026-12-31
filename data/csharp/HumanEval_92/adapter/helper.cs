static void Check(int c, object x, object y, object z, bool expected)
{
    bool result = Solution.AnyInt(x, y, z);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
