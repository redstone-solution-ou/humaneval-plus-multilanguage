use std::cmp::Ordering;

/// Given two slices, `operator` and `operand`, where the first holds basic
/// algebra operations and the second holds integers, builds the algebraic
/// expression from them and returns the value of this expression.
///
/// The basic algebra operations:
///
/// - Addition (`+`)
/// - Subtraction (`-`)
/// - Multiplication (`*`)
/// - Floor division (`//`)
/// - Exponentiation (`**`)
///
/// The usual precedence applies: `**` binds tightest and is right-associative,
/// then come `*` and `//`, then `+` and `-`, which are left-associative.
///
/// # Examples
///
/// ```
/// // 2 + 3 * 4 - 5 = 9
/// assert_eq!(do_algebra(&["+", "*", "-"], &[2, 3, 4, 5]), 9);
/// ```
///
/// # Notes
///
/// - The length of `operator` is equal to the length of `operand` minus one.
/// - `operand` holds non-negative integers.
/// - `operator` has at least one operator, and `operand` has at least two
///   operands.
/// - The expression never divides by zero.
/// - The final result fits in an `i64`, but intermediate values may not fit in
///   any primitive integer type.
pub fn do_algebra(operator: &[&str], operand: &[i64]) -> i64 {
    // Every term is non-negative, so the added and the subtracted terms are
    // summed separately and only the final difference has a sign.
    let mut pos = 0;
    let mut added = term(operator, operand, &mut pos);
    let mut subtracted = Nat::from_u64(0);
    while let Some(&op) = operator.get(pos) {
        pos += 1;
        let value = term(operator, operand, &mut pos);
        match op {
            "+" => added = added.add(&value),
            "-" => subtracted = subtracted.add(&value),
            _ => panic!("unknown operator: {op}"),
        }
    }

    let result = if added.compare(&subtracted) == Ordering::Less {
        -i128::from(subtracted.sub(&added).to_u64())
    } else {
        i128::from(added.sub(&subtracted).to_u64())
    };
    i64::try_from(result).expect("the result fits in an i64")
}

/// Evaluates a chain of `*` and `//`, from left to right.
fn term(operator: &[&str], operand: &[i64], pos: &mut usize) -> Nat {
    let mut acc = power(operator, operand, pos);
    loop {
        match operator.get(*pos).copied() {
            Some("*") => {
                *pos += 1;
                acc = acc.mul(&power(operator, operand, pos));
            }
            Some("//") => {
                *pos += 1;
                acc = acc.div(&power(operator, operand, pos));
            }
            _ => return acc,
        }
    }
}

/// Evaluates a chain of `**`, from right to left.
fn power(operator: &[&str], operand: &[i64], pos: &mut usize) -> Nat {
    let value = u64::try_from(operand[*pos]).expect("operands are non-negative");
    let base = Nat::from_u64(value);
    if operator.get(*pos).copied() == Some("**") {
        *pos += 1;
        let exponent = power(operator, operand, pos);
        base.pow(&exponent)
    } else {
        base
    }
}

/// An arbitrary-precision natural number: little-endian 32-bit limbs, without
/// zero limbs at the most significant end.
#[derive(Clone)]
struct Nat(Vec<u32>);

impl Nat {
    fn from_limbs(mut limbs: Vec<u32>) -> Nat {
        while limbs.last() == Some(&0) {
            limbs.pop();
        }
        Nat(limbs)
    }

    fn from_u64(value: u64) -> Nat {
        Nat::from_limbs(vec![value as u32, (value >> 32) as u32])
    }

    fn to_u64(&self) -> u64 {
        assert!(self.0.len() <= 2, "the value fits in 64 bits");
        self.0
            .iter()
            .rev()
            .fold(0, |acc, &limb| (acc << 32) | u64::from(limb))
    }

    fn compare(&self, other: &Nat) -> Ordering {
        self.0
            .len()
            .cmp(&other.0.len())
            .then_with(|| self.0.iter().rev().cmp(other.0.iter().rev()))
    }

    fn add(&self, other: &Nat) -> Nat {
        let len = self.0.len().max(other.0.len());
        let mut limbs = Vec::with_capacity(len + 1);
        let mut carry = 0u64;
        for i in 0..len {
            let a = self.0.get(i).copied().unwrap_or(0);
            let b = other.0.get(i).copied().unwrap_or(0);
            let sum = u64::from(a) + u64::from(b) + carry;
            limbs.push(sum as u32);
            carry = sum >> 32;
        }
        limbs.push(carry as u32);
        Nat::from_limbs(limbs)
    }

    /// Computes `self - other`, for `self >= other`.
    fn sub(&self, other: &Nat) -> Nat {
        let mut limbs = Vec::with_capacity(self.0.len());
        let mut borrow = false;
        for (i, &a) in self.0.iter().enumerate() {
            let b = other.0.get(i).copied().unwrap_or(0);
            let (diff, under1) = a.overflowing_sub(b);
            let (diff, under2) = diff.overflowing_sub(u32::from(borrow));
            limbs.push(diff);
            borrow = under1 || under2;
        }
        Nat::from_limbs(limbs)
    }

    fn mul(&self, other: &Nat) -> Nat {
        let mut limbs = vec![0u32; self.0.len() + other.0.len()];
        for (i, &a) in self.0.iter().enumerate() {
            let mut carry = 0u64;
            for (j, &b) in other.0.iter().enumerate() {
                let cur = u64::from(a) * u64::from(b) + u64::from(limbs[i + j]) + carry;
                limbs[i + j] = cur as u32;
                carry = cur >> 32;
            }
            limbs[i + other.0.len()] = carry as u32;
        }
        Nat::from_limbs(limbs)
    }

    fn div(&self, divisor: &Nat) -> Nat {
        assert!(!divisor.0.is_empty(), "division by zero");
        if self.compare(divisor) == Ordering::Less {
            return Nat(Vec::new());
        }

        let mut quotient = vec![0u32; self.0.len()];
        if let [d] = divisor.0[..] {
            let d = u64::from(d);
            let mut rem = 0u64;
            for i in (0..self.0.len()).rev() {
                let cur = (rem << 32) | u64::from(self.0[i]);
                quotient[i] = (cur / d) as u32;
                rem = cur % d;
            }
        } else {
            // Binary long division.
            let mut rem = Nat(Vec::new());
            for i in (0..self.0.len()).rev() {
                for bit in (0..32).rev() {
                    rem.push_bit((self.0[i] >> bit) & 1);
                    if rem.compare(divisor) != Ordering::Less {
                        rem = rem.sub(divisor);
                        quotient[i] |= 1 << bit;
                    }
                }
            }
        }
        Nat::from_limbs(quotient)
    }

    /// Replaces `self` with `2 * self + bit`.
    fn push_bit(&mut self, bit: u32) {
        let mut carry = bit;
        for limb in &mut self.0 {
            let next = *limb >> 31;
            *limb = (*limb << 1) | carry;
            carry = next;
        }
        if carry != 0 {
            self.0.push(carry);
        }
    }

    fn pow(&self, exponent: &Nat) -> Nat {
        if exponent.0.is_empty() {
            return Nat::from_u64(1);
        }
        // 0 and 1 stay the same for every positive exponent, however large.
        if self.0.is_empty() || self.0[..] == [1] {
            return self.clone();
        }
        let mut exp = exponent.to_u64();
        let mut base = self.clone();
        let mut result = Nat::from_u64(1);
        loop {
            if exp & 1 == 1 {
                result = result.mul(&base);
            }
            exp >>= 1;
            if exp == 0 {
                return result;
            }
            base = base.mul(&base);
        }
    }
}
