-- trureturing-ref: e8bd6db8a211dcdeabcfcf3273bb7386c014808d
import Target
import D5.S3.Combinatorics.FairDivision.PMMSSurplusSix

open D5.S3.Combinatorics.FairDivision.PMMSSurplusSix (allocationScore surplus_six_family weight)

theorem wishpool_solution : wishpool_target_prop := by
  refine ⟨fun k => weight (k := k), 226, by decide, ?_⟩
  intro k
  obtain ⟨hdim, hweight, _, hmax, hstrict, horders, hrank, hscore, _⟩ :=
    surplus_six_family k
  refine ⟨hdim, ?_, hstrict, horders, hrank, ?_⟩
  · intro i g
    obtain ⟨hpos, hle⟩ := hweight i g
    refine ⟨hpos, hle.trans ((Nat.le_of_lt hmax).trans ?_)⟩
    exact Nat.mul_le_mul_left 226 (by omega)
  · intro f
    change allocationScore f ≤ (78 : ℚ) / 79
    exact hscore f
