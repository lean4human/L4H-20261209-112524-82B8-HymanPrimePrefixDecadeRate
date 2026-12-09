import Mathlib.Analysis.Asymptotics.AsymptoticEquivalent
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Nat.Digits.Lemmas
import Mathlib.NumberTheory.PrimeCounting

open scoped Classical Asymptotics

/-- Keep the two most significant base-ten digits, when both exist. -/
def hymanHasPrefix (a p : ℕ) : Prop :=
  2 ≤ (Nat.digits 10 p).length ∧
    Nat.ofDigits 10 ((Nat.digits 10 p).drop ((Nat.digits 10 p).length - 2)) = a

/-- Count matching primes through the cutoff and divide by the count of all primes there. -/
noncomputable def hymanPrefixRatio (a : ℕ) (N : ℝ) : ℝ :=
  (((Nat.primesLE ⌊N⌋₊).filter (hymanHasPrefix a)).card : ℝ) /
    (Nat.primeCounting ⌊N⌋₊ : ℝ)

noncomputable def hymanPrefixCoefficient (a : ℕ) : ℝ :=
  (1 / 90) * (2 + 1 / 9 -
    (((a : ℝ) + 1) * Real.log ((a : ℝ) + 1) - (a : ℝ) * Real.log a) / Real.log 10)

def wishpool_target_prop : Prop :=
  ∀ a : ℕ, 10 ≤ a → a < 100 →
    hymanPrefixCoefficient a ≠ 0 ∧
      (fun j : ℕ ↦ |hymanPrefixRatio a ((10 : ℝ) ^ j) - 1 / 90|) ~[Filter.atTop]
        (fun j : ℕ ↦ |hymanPrefixCoefficient a| / (j : ℝ))
