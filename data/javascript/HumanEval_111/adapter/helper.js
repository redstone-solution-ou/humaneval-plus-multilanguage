function show(value) {
  if (value instanceof Map) {
    const entries = [...value].map(([k, v]) => `${show(k)} => ${show(v)}`);
    return `Map {${entries.join(", ")}}`;
  }
  if (typeof value === "bigint") return `${value}n`;
  if (typeof value === "number") return String(value);
  try {
    return String(JSON.stringify(value));
  } catch {
    return Object.prototype.toString.call(value);
  }
}

function check(c, text, expected) {
  const result = solution.histogram(text);
  const ok =
    result instanceof Map &&
    result.size === expected.size &&
    [...expected].every(([letter, count]) => result.get(letter) === count);
  if (!ok) {
    throw new Error(`case ${c}: got ${show(result)}, expected ${show(expected)}`);
  }
}
