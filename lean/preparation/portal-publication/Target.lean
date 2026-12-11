import Mathlib

-- Source eq. (a): a(n) = ∑_{d ∣ n} F_{2d-1}, positive divisors (OEIS A130095, Bala's formula).
-- For d ∈ n.divisors we have d ≥ 1, so the natural subtraction 2*d - 1 is exact.
def a130095 (n : ℕ) : ℕ := ∑ d ∈ n.divisors, Nat.fib (2 * d - 1)

-- Theorem 1 (thm:main).
def wishpool_target_prop : Prop :=
  (∀ n : ℕ, 1 ≤ n →
      Nat.fib (2 * n - 1) ≤ a130095 n ∧
      a130095 n - Nat.fib (2 * n - 1) ≤ Nat.fib (2 * (n / 2)) ∧
      Nat.fib (2 * (n / 2)) ≤ Nat.fib n ∧
      (0 : ℝ) ≤ (a130095 n : ℝ) / (Nat.fib (2 * n - 1) : ℝ) - 1 ∧
      (a130095 n : ℝ) / (Nat.fib (2 * n - 1) : ℝ) - 1 ≤ 1 / (Nat.fib n : ℝ)) ∧
  Asymptotics.IsEquivalent Filter.atTop
      (fun n : ℕ => (a130095 n : ℝ))
      (fun n : ℕ => Real.goldenRatio ^ ((2 * (n : ℤ)) - 1) / Real.sqrt 5) ∧
  Filter.Tendsto (fun n : ℕ => (a130095 n : ℝ) / (a130095 (n - 1) : ℝ))
      Filter.atTop (nhds (Real.goldenRatio ^ 2)) ∧
  (∀ n : ℕ, 2 ≤ n → (a130095 (n - 1) : ℝ) ≠ 0) ∧
  (∀ ε : ℝ, 0 < ε → ∃ N : ℕ, 2 ≤ N ∧ ∀ n : ℕ, N ≤ n →
      |(a130095 n : ℝ) / (a130095 (n - 1) : ℝ) - Real.goldenRatio ^ 2| < ε)
