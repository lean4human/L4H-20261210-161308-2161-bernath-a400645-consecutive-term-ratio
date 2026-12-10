import Mathlib

private def bernathA400645Radicand (a : ℕ → ℕ) (n : ℕ) : ℤ :=
  (a n : ℤ) ^ 2 + (a (n - 1) : ℤ) ^ 2 + (a (n - 2) : ℤ) ^ 2 -
    (a (n - 3) : ℤ) ^ 2

private def bernathA400645IsSourceSequence (a : ℕ → ℕ) : Prop :=
  a 1 = 0 ∧ a 2 = 0 ∧ a 3 = 0 ∧ a 4 = 1 ∧
    ∀ n : ℕ, 4 ≤ n →
      0 ≤ bernathA400645Radicand a n ∧
        (a (n + 1) : ℤ) = round (Real.sqrt (bernathA400645Radicand a n : ℝ))

private noncomputable def bernathA400645SquaredLimit : ℝ :=
  (1 + Real.sqrt 13 + Real.sqrt (2 * Real.sqrt 13 - 2)) / 4

private noncomputable def bernathA400645LimitingRatio : ℝ :=
  Real.sqrt bernathA400645SquaredLimit

def wishpool_target_prop : Prop :=
  (∃ a : ℕ → ℕ, bernathA400645IsSourceSequence a) ∧
    (∀ a : ℕ → ℕ, bernathA400645IsSourceSequence a →
      ∀ ε : ℝ, 0 < ε →
        ∃ N : ℕ, 4 ≤ N ∧
          ∀ n : ℕ, N ≤ n →
            0 < a n ∧
              |(a (n + 1) : ℝ) / (a n : ℝ) - bernathA400645LimitingRatio| < ε) ∧
    bernathA400645LimitingRatio ^ 8 - bernathA400645LimitingRatio ^ 6 -
      bernathA400645LimitingRatio ^ 4 - bernathA400645LimitingRatio ^ 2 + 1 = 0 ∧
    (∀ x : ℝ, x ^ 8 - x ^ 6 - x ^ 4 - x ^ 2 + 1 = 0 → x ≤ bernathA400645LimitingRatio)
