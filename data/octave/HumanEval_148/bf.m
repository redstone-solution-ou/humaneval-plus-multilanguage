function planets = bf(planet1, planet2)
%BF Planets whose orbits lie between the orbits of two given planets.
%   There are eight planets in our solar system: the closest to the Sun
%   is Mercury, the next one is Venus, then Earth, Mars, Jupiter, Saturn,
%   Uranus, Neptune.
%
%   PLANETS = BF(PLANET1, PLANET2) takes two planet names as char row
%   vectors and returns a row cell array of char vectors with all planets
%   whose orbits are located between the orbit of PLANET1 and the orbit of
%   PLANET2 (both excluded), sorted by the proximity to the Sun.
%
%   The result is an empty cell array, cell(1, 0), if PLANET1 or PLANET2
%   is not a correct planet name, or if there is no planet between them.
%
%   Examples:
%       bf('Jupiter', 'Neptune')  % returns {'Saturn', 'Uranus'}
%       bf('Earth', 'Mercury')    % returns {'Venus'}
%       bf('Mercury', 'Uranus')   % returns {'Venus', 'Earth', 'Mars', 'Jupiter', 'Saturn'}
    names = {'Mercury', 'Venus', 'Earth', 'Mars', ...
             'Jupiter', 'Saturn', 'Uranus', 'Neptune'};
    i1 = find(strcmp(planet1, names));
    i2 = find(strcmp(planet2, names));
    planets = cell(1, 0);
    if isempty(i1) || isempty(i2)
        return;
    end
    first = min(i1, i2) + 1;
    last = max(i1, i2) - 1;
    if first <= last
        planets = names(first:last);
    end
end
