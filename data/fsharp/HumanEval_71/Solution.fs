module Solution

/// <summary>
/// Given the lengths of the three sides of a triangle, returns the area of
/// the triangle rounded to 2 decimal places if the three sides form a valid
/// triangle. Otherwise returns -1.0.
/// Three sides make a valid triangle when the sum of any two sides is greater
/// than the third side.
/// </summary>
/// <example>
/// <code>
/// triangleArea 3.0 4.0 5.0  = 6.0
/// triangleArea 1.0 2.0 10.0 = -1.0
/// </code>
/// </example>
let triangleArea (a: float) (b: float) (c: float) : float =
    if a + b <= c || a + c <= b || b + c <= a then
        -1.0
    else
        // Heron's formula
        let s = (a + b + c) / 2.0
        let area = sqrt (s * (s - a) * (s - b) * (s - c))
        System.Math.Round(area, 2)
