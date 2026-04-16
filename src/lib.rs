use std::fmt::Display;
use std::ops::{Add, AddAssign, Div, DivAssign, Mul, MulAssign, Neg, Sub, SubAssign};

#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
pub struct Ring<const N: u32>(u32);

impl<const N: u32> Ring<N> {
    pub fn new(n: u32) -> Self {
        assert!(N > 0, "N must be positive");
        Self(n % N)
    }

    pub fn base(self) -> u32 {
        N
    }

    pub fn value(self) -> u32 {
        self.0
    }

    pub fn inverse(self) -> Option<Self> {
        let mut t: i64 = 0;
        let mut new_t: i64 = 1;
        let mut r: i64 = N as i64;
        let mut new_r: i64 = self.0 as i64;

        while new_r != 0 {
            let q = r / new_r;

            let temp_t = t;
            t = new_t;
            new_t = temp_t - q * new_t;

            let temp_r = r;
            r = new_r;
            new_r = temp_r - q * new_r;
        }

        if r > 1 {
            return None;
        }

        if t < 0 {
            t += N as i64;
        }

        Some(Self::new(t as u32))
    }

    pub fn try_div(self, rhs: Self) -> Option<Self> {
        let inv = Self::inverse(rhs)?;
        Some(self * inv)
    }
}

impl<const N: u32> Neg for Ring<N> {
    type Output = Self;

    fn neg(self) -> Self::Output {
        Self::new(N - self.0)
    }
}

impl<const N: u32> Add for Ring<N> {
    type Output = Self;

    fn add(self, rhs: Self) -> Self::Output {
        if self.0 >= N - rhs.0 {
            Self(self.0 - (N - rhs.0))
        } else {
            Self(self.0 + rhs.0)
        }
    }
}

impl<const N: u32> Sub for Ring<N> {
    type Output = Self;

    fn sub(self, rhs: Self) -> Self::Output {
        self + -rhs
    }
}

impl<const N: u32> Mul for Ring<N> {
    type Output = Self;

    fn mul(self, rhs: Self) -> Self::Output {
        let mut a = self.0;
        let mut b = rhs.0;
        let mut c = 0;

        while b > 0 {
            if b%2 != 0 {
                c = (c + a) % N;
            }
            a = (a * 2) % N;
            b >>= 1;
        }

        Self(c)
    }
}

impl<const N: u32> Div for Ring<N> {
    type Output = Self;

    fn div(self, other: Self) -> Self {
        self.try_div(other)
            .expect("Division by non-invertible element")
    }
}

impl<const N: u32> AddAssign for Ring<N> {
    fn add_assign(&mut self, rhs: Self) {
        *self = *self + rhs;
    }
}

impl<const N: u32> SubAssign for Ring<N> {
    fn sub_assign(&mut self, rhs: Self) {
        *self = *self - rhs;
    }
}

impl<const N: u32> MulAssign for Ring<N> {
    fn mul_assign(&mut self, rhs: Self) {
        *self = *self * rhs;
    }
}

impl<const N: u32> DivAssign for Ring<N> {
    fn div_assign(&mut self, rhs: Self) {
        *self = *self / rhs;
    }
}

impl<const N: u32> Display for Ring<N> {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        write!(f, "{}", self.0)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test() {
        type R = Ring<7>;
        let mut x = String::new();
        let mut y = String::new();
        std::io::stdin().read_line(&mut x).unwrap();
        std::io::stdin().read_line(&mut y).unwrap();
        let a = R::new(x.trim().parse().unwrap());
        let b = R::new(y.trim().parse().unwrap());

        println!("a = {}, b = {}", a, b);

        println!("a + b = {}", a + b);
        println!("a - b = {}", a - b);
        println!("a * b = {}", a * b);
        match std::panic::catch_unwind(|| a / b) {
            Ok(c) => println!("a / b = {}", c),
            Err(_) => println!("No inverse."),
        };
        

        println!("a < b: {}", a < b);
        println!("a == b: {}", a == b);
        println!("a > b: {}", a > b);
    }
}
