import Mathlib.NumberTheory.Padics.PadicVal.Basic

open scoped BigOperators

/-- The value of the ordinary Laguerre polynomial of degree n at four. -/
def israelLaguerreAtFour (n : ℕ) : ℚ :=
  ∑ k ∈ Finset.range (n + 1),
    (Nat.choose n k : ℚ) * (-4 : ℚ) ^ k / (Nat.factorial k : ℚ)

/-- Oddness of both reduced components for every degree. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, Odd (israelLaguerreAtFour n).num ∧ Odd (israelLaguerreAtFour n).den
