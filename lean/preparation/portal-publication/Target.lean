import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Measure.WithDensity

open MeasureTheory

/-- Probability that the last complete two-term sum is a strict record in an iid sample. -/
noncomputable def godrecheLuckRecordProb (μ : Measure ℝ) (n : ℕ) : ℝ :=
  (Measure.pi (fun _ : Fin n => μ)
    {x | ∀ i : Fin n, 1 ≤ i.val → i.val + 2 ≤ n →
      x ⟨i.val - 1, by omega⟩ + x i <
      x ⟨n - 2, by have hi := i.isLt; omega⟩ + x ⟨n - 1, by have hi := i.isLt; omega⟩}).toReal

/-- Godrèche and Luck, arXiv:1907.07598v2, §6.6, paragraph following (6.33). -/
def wishpool_target_prop : Prop :=
  ∀ (f : ℝ → ℝ), Measurable f → (∀ x, 0 ≤ f x) →
    ∀ (μ : Measure ℝ),
      μ = volume.withDensity (fun x => ENNReal.ofReal (f x)) →
      IsProbabilityMeasure μ → μ (Set.Iic 0) = 0 →
      ∀ (n : ℕ), 3 ≤ n → godrecheLuckRecordProb μ n ≤ 3 / (2 * n)
