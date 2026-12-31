public static class Solution
{
    private static readonly string[] Planets =
    [
        "Mercury", "Venus", "Earth", "Mars", "Jupiter", "Saturn", "Uranus", "Neptune",
    ];

    /// <summary>
    /// There are eight planets in our solar system: the closest to the Sun
    /// is Mercury, the next one is Venus, then Earth, Mars, Jupiter, Saturn,
    /// Uranus, Neptune.
    /// Write a method that takes two planet names as strings, <paramref name="planet1"/>
    /// and <paramref name="planet2"/>.
    /// The method should return an array containing all planets whose orbits are
    /// located between the orbit of <paramref name="planet1"/> and the orbit of
    /// <paramref name="planet2"/>, sorted by the proximity to the Sun.
    /// The method should return an empty array if <paramref name="planet1"/> or
    /// <paramref name="planet2"/> is not a correct planet name.
    /// </summary>
    /// <example>
    /// <code>
    /// Bf("Jupiter", "Neptune") // returns ["Saturn", "Uranus"]
    /// Bf("Earth", "Mercury")   // returns ["Venus"]
    /// Bf("Mercury", "Uranus")  // returns ["Venus", "Earth", "Mars", "Jupiter", "Saturn"]
    /// </code>
    /// </example>
    public static string[] Bf(string planet1, string planet2)
    {
        int index1 = Array.IndexOf(Planets, planet1);
        int index2 = Array.IndexOf(Planets, planet2);
        if (index1 < 0 || index2 < 0 || index1 == index2)
        {
            return [];
        }

        int start = Math.Min(index1, index2) + 1;
        int end = Math.Max(index1, index2);
        return Planets[start..end];
    }
}
