import java.util.List;

public class Solution {

    private static final List<String> PLANETS = List.of(
            "Mercury", "Venus", "Earth", "Mars", "Jupiter", "Saturn", "Uranus", "Neptune");

    /**
     * Returns the planets whose orbits lie strictly between the orbits of two given planets.
     *
     * <p>There are eight planets in our solar system: the closest to the Sun is Mercury, the next
     * one is Venus, then Earth, Mars, Jupiter, Saturn, Uranus, Neptune.
     *
     * <p>The two planets can be given in any order. The result never contains {@code planet1} or
     * {@code planet2}, and it is always sorted by proximity to the Sun, the closest planet first.
     *
     * <p>Examples:
     * <pre>{@code
     * planetsBetween("Jupiter", "Neptune") // returns ["Saturn", "Uranus"]
     * planetsBetween("Earth", "Mercury")   // returns ["Venus"]
     * planetsBetween("Mercury", "Uranus")  // returns ["Venus", "Earth", "Mars", "Jupiter", "Saturn"]
     * }</pre>
     *
     * @param planet1 the name of the first planet
     * @param planet2 the name of the second planet
     * @return the names of the planets between the two orbits, or an empty list if {@code planet1}
     *     or {@code planet2} is not a correct planet name
     */
    public static List<String> planetsBetween(String planet1, String planet2) {
        int index1 = PLANETS.indexOf(planet1);
        int index2 = PLANETS.indexOf(planet2);
        if (index1 < 0 || index2 < 0 || index1 == index2) {
            return List.of();
        }
        return PLANETS.subList(Math.min(index1, index2) + 1, Math.max(index1, index2));
    }
}
