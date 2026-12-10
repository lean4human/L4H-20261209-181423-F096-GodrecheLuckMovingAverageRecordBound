-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.StatisticalMechanics.Records.MovingAverageRecordBound

open MeasureTheory

theorem wishpool_solution : wishpool_target_prop := by
  intro f _hf _hf_nonneg μ hμ hprob _hpositive n hn
  letI := hprob
  have hAtomless : NoAtoms μ := by
    rw [hμ]
    exact nullSingletonClass_withDensity _
  change D5.S3.StatisticalMechanics.Records.MovingAverageRecordBound.recordProb μ n ≤ 3 / (2 * n)
  exact D5.S3.StatisticalMechanics.Records.MovingAverageRecordBound.movingAverage_record_bound μ hAtomless n hn
