(* Natural numbers of any size: little-endian lists of 24-bit limbs, with no
   leading zero limb. Zero is the empty list. *)
let limb_bits = 24
let limb_mask = (1 lsl limb_bits) - 1

let mul_small n k =
  let rec go carry = function
    | [] ->
      if carry = 0 then []
      else (carry land limb_mask) :: go (carry lsr limb_bits) []
    | d :: rest ->
      let v = (d * k) + carry in
      (v land limb_mask) :: go (v lsr limb_bits) rest
  in
  if k = 0 then [] else go 0 n

let div_small n k =
  let step d (quotient, r) =
    let v = (r lsl limb_bits) lor d in
    let q = v / k in
    let quotient = if q = 0 && quotient = [] then [] else q :: quotient in
    (quotient, v mod k)
  in
  fst (List.fold_right step n ([], 0))

(* The value modulo 2^63. Sums of such values are exact when the final result
   fits in an int. *)
let to_int n = List.fold_right (fun d acc -> (acc lsl limb_bits) lor d) n 0

let rec repeat f n times =
  if times = 0 || n = [] then n else repeat f (f n) (times - 1)

(* n * a^e *)
let mul_pow n a e =
  if e = 0 || a = 1 then n
  else if a = 0 then []
  else repeat (fun n -> mul_small n a) n e

(* n / a^e: dividing e times by a gives the same floor. *)
let div_pow n a e =
  if e = 0 || a = 1 then n
  else if a = 0 then raise Division_by_zero
  else repeat (fun n -> div_small n a) n e

(* a^e, saturated at max_int. It is only used for exponents. *)
let saturated_pow a e =
  if e = 0 || a = 1 then 1
  else if a = 0 then 0
  else
    let rec go acc e =
      if e = 0 then acc
      else if acc > max_int / a then max_int
      else go (acc * a) (e - 1)
    in
    go 1 e

(* Reads a chain of powers as (base, exponent, other operators, other
   operands). *)
let rec parse_power ops nums =
  match ops, nums with
  | "**" :: ops, a :: nums ->
    let b, e, ops, nums = parse_power ops nums in
    (a, saturated_pow b e, ops, nums)
  | _, a :: nums -> (a, 1, ops, nums)
  | _, [] -> invalid_arg "do_algebra: missing operand"

(* Reads a chain of products and divisions. *)
let parse_term ops nums =
  let rec go acc ops nums =
    match ops with
    | "*" :: ops ->
      let a, e, ops, nums = parse_power ops nums in
      go (mul_pow acc a e) ops nums
    | "//" :: ops ->
      let a, e, ops, nums = parse_power ops nums in
      go (div_pow acc a e) ops nums
    | _ -> (to_int acc, ops, nums)
  in
  let a, e, ops, nums = parse_power ops nums in
  go (mul_pow [1] a e) ops nums

(** [do_algebra operators operands] builds the algebraic expression obtained by
    placing each operator of [operators] between the consecutive integers of
    [operands], and returns the value of this expression.

    The basic algebra operations are:
    - ["+"]: addition
    - ["-"]: subtraction
    - ["*"]: multiplication
    - ["//"]: floor division
    - ["**"]: exponentiation

    The usual precedence rules apply: ["**"] binds tightest and is right
    associative, then come ["*"] and ["//"], then ["+"] and ["-"], which are
    all left associative. Any number to the power 0 is 1, including 0.

    Example:
    {[
      do_algebra ["+"; "*"; "-"] [2; 3; 4; 5] = 9
      (* 2 + 3 * 4 - 5 = 9 *)
    ]}

    Notes:
    - The length of [operators] is equal to the length of [operands] minus one.
    - [operands] is a list of non-negative integers, each less than 2^30.
    - [operators] has at least one operator, and [operands] has at least two
      operands.
    - The final result fits in an [int], but intermediate values (for example a
      large power that is then divided) may not. *)
let do_algebra (operators : string list) (operands : int list) : int =
  let rec sum acc ops nums =
    match ops with
    | [] -> acc
    | "+" :: ops ->
      let t, ops, nums = parse_term ops nums in
      sum (acc + t) ops nums
    | "-" :: ops ->
      let t, ops, nums = parse_term ops nums in
      sum (acc - t) ops nums
    | op :: _ -> invalid_arg ("do_algebra: unknown operator " ^ op)
  in
  let first, ops, nums = parse_term operators operands in
  sum first ops nums
