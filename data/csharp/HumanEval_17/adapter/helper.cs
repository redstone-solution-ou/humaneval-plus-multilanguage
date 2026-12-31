static void Check(int c, string musicString, long[] expected)
{
    List<long> result = Solution.ParseMusic(musicString);
    if (result is null || !result.SequenceEqual(expected))
    {
        string shown = result is null ? "null" : "[" + string.Join(", ", result) + "]";
        throw new Exception($"case {c}: got {shown}, expected [{string.Join(", ", expected)}]");
    }
}
