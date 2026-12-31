static void Check(int c, double side1, double side2, double side3, bool expected)
{
    bool result = Solution.RightAngleTriangle(side1, side2, side3);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
