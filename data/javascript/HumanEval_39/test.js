import { test } from "node:test";
import assert from "node:assert/strict";
import * as solution from "./solution.js";

function check(c, n, expected) {
  const show = (v) => (typeof v === "bigint" ? `${v}n` : String(v));
  const result = solution.primeFib(n);
  if (result !== expected) {
    throw new Error(`case ${c}: got ${show(result)}, expected ${show(expected)}`);
  }
}

test("cases 0000", () => {
  check(0, 1, 2n);
  console.log("ok 0 HEP_OK_TOKEN");
  check(1, 2, 3n);
  console.log("ok 1 HEP_OK_TOKEN");
  check(2, 3, 5n);
  console.log("ok 2 HEP_OK_TOKEN");
  check(3, 4, 13n);
  console.log("ok 3 HEP_OK_TOKEN");
  check(4, 5, 89n);
  console.log("ok 4 HEP_OK_TOKEN");
  check(5, 6, 233n);
  console.log("ok 5 HEP_OK_TOKEN");
  check(6, 7, 1597n);
  console.log("ok 6 HEP_OK_TOKEN");
  check(7, 8, 28657n);
  console.log("ok 7 HEP_OK_TOKEN");
  check(8, 9, 514229n);
  console.log("ok 8 HEP_OK_TOKEN");
  check(9, 10, 433494437n);
  console.log("ok 9 HEP_OK_TOKEN");
  check(10, 11, 2971215073n);
  console.log("ok 10 HEP_OK_TOKEN");
  check(11, 12, 99194853094755497n);
  console.log("ok 11 HEP_OK_TOKEN");
});
