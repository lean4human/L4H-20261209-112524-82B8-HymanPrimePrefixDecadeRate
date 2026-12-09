-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Analytic.Asymptotics.PrimeDigits.DecimalPrefixCutoffs
import Mathlib.Tactic.NormNum

open scoped Classical

theorem wishpool_solution : wishpool_target_prop := by
  intro a ha₁ ha₂
  let b : Hyman.DecimalBlock := ⟨1, a, by simpa using ha₁, by simpa using ha₂⟩
  have hBaseline : b.δ / 9 = (1 : ℝ) / 90 := by
    norm_num [b, Hyman.DecimalBlock.δ]
  have hCoefficient : b.prefixCoefficient 1 = hymanPrefixCoefficient a := by
    rw [b.coefficient_one, hBaseline] <;> norm_num [b, Hyman.A, hymanPrefixCoefficient]
  constructor
  · rw [← hCoefficient]
    exact b.coefficient_one_ne_zero
  · have hRate := b.primeRatio_absolute_decade_equivalent
    rw [hBaseline, hCoefficient] at hRate
    simpa only [Hyman.DecimalBlock.primeRatio, Hyman.DecimalBlock.primeCount,
      Hyman.DecimalBlock.HasPrefix, b, hymanPrefixRatio, hymanHasPrefix] using hRate
