static void Check(int c, IReadOnlyList<double> q, double w, bool expected)
{
    bool result = Solution.WillItFly(q, w);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
