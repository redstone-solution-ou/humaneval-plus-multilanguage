/**
 * Returns the string encoded by cycling groups of three characters:
 * the first character of each full group moves to the end of the group.
 * A last group with fewer than three characters is left unchanged.
 *
 * @param {string} s
 * @returns {string}
 */
export function encodeCyclic(s) {
  // Split the string into groups, each of length 3 (the last may be shorter).
  const groups = [];
  for (let i = 0; i < s.length; i += 3) {
    groups.push(s.slice(i, i + 3));
  }
  // Cycle the characters in each group, unless the group is shorter than 3.
  return groups
    .map((group) => (group.length === 3 ? group.slice(1) + group[0] : group))
    .join("");
}

/**
 * Takes as input a string encoded with the encodeCyclic function.
 * Returns the decoded string.
 *
 * @param {string} s
 * @returns {string}
 */
export function decodeCyclic(s) {
  const groups = [];
  for (let i = 0; i < s.length; i += 3) {
    const group = s.slice(i, i + 3);
    groups.push(group.length === 3 ? group[2] + group.slice(0, 2) : group);
  }
  return groups.join("");
}
