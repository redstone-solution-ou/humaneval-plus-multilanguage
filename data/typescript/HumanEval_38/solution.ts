/**
 * Returns the string encoded by cycling groups of three characters
 * (Unicode code points).
 */
export function encodeCyclic(s: string): string {
  const chars = Array.from(s);
  let result = "";
  for (let i = 0; i < chars.length; i += 3) {
    // Split the string into groups, each of length 3.
    const group = chars.slice(i, i + 3);
    // Cycle the elements in each group, unless the group has fewer than 3 elements.
    result +=
      group.length === 3
        ? group.slice(1).join("") + group.slice(0, 1).join("")
        : group.join("");
  }
  return result;
}

/**
 * Takes as input a string encoded with the `encodeCyclic` function.
 * Returns the decoded string.
 */
export function decodeCyclic(s: string): string {
  const chars = Array.from(s);
  let result = "";
  for (let i = 0; i < chars.length; i += 3) {
    const group = chars.slice(i, i + 3);
    result +=
      group.length === 3
        ? group.slice(2).join("") + group.slice(0, 2).join("")
        : group.join("");
  }
  return result;
}
