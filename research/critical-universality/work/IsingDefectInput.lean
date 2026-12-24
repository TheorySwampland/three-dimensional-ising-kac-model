import UniqueCFT.Comparator.Unique
import UniqueCFT.Lattice.TwoPoint.Full
import UniqueCFT.Limit.TestChange
import UniqueCFT.Lattice.BubbleFinal
import IsingI.Moments
import NonGaussianQFT.Sliding.Actual
import NonGaussianQFT.Fourier.Energy
import NonGaussianQFT.Scale.Ratio
import Mathlib.Analysis.PSeries
import NonGaussianQFT.Mirror.MMS
import NonzeroQFT.SelectionMMS
import NonzeroQFT.SelectionGibbs

/-!
Nearest-neighbor inputs to the line-defect comparison.
See ../output/line-defect.md for the pinned proof checkout and command.
These statements concern the unmodified critical state.
-/

open QFTModel.Ising3D QFTModel.Ising3D.QuantumFieldTheory
open QFTModel.Ising3D.QuantumFieldTheory.ScaleAndConformalCovariance
open ConstructiveQFT.Model.Ising3D.ScalingLimit
  (latticeRadius spinCorrelation boxSusceptibility axialCorrelation)
open UniqueCFT
open scoped Topology
set_option autoImplicit false
noncomputable section
namespace IsingDefectInput

/-- Use any positive variance probe and retain the strict scaling exponents. -/
theorem referenceField (ν : CriticalState) (p : NormalizationTest) :
    ∃ (μ : FieldLaw) (Δ : ℝ), IsFullScalingLimit ν p μ ∧
      1/2 < Δ ∧ Δ < 3/4 ∧ IsScaleCovariant μ Δ ∧
      ∀ a : ℕ → ℝ, IsVanishingMesh a → MixedMomentsConverge ν p a μ := by
  obtain ⟨_, _, _, _, h, hn, _, _⟩ := exists_unique_cft_limit ν
  obtain ⟨_, _, hl⟩ := exists_full_scaling_limit_of_weak h.1 hn.nonzero p
  obtain ⟨Δ, h1, h2, _, hs, _, _⟩ := TwoPoint.full_spin_asymptotics ν p _ hl
  refine ⟨_, Δ, hl, h1, h2, hs, fun a ha => ?_⟩
  exact (IsingI.mixed_moments_converge ν p a _ (hl.isSubsequentialScalingLimit ha)).1

/-- The radial covariance estimate at every nonzero lattice displacement. -/
theorem shellBound (ν : CriticalState) (x : Site) (hx : 0 < latticeRadius x) :
    spinCorrelation ν x ≤ 27 * boxSusceptibility ν (latticeRadius x) /
      (latticeRadius x : ℝ)^3 := by
  exact ConstructiveQFT.Model.Ising3D.ScalingLimit.SelectionMMS.radial_bound
    (ConstructiveQFT.Model.Ising3D.ScalingLimit.CriticalState.selectionMMS ν)
    (ConstructiveQFT.Model.Ising3D.ScalingLimit.CriticalState.spinCorrelation_nonneg ν) x hx

/-- Comparison of susceptibilities across radii, used for distant edges. -/
theorem susceptibilityBound (ν : CriticalState) :
    ∃ C : ℝ, 0 < C ∧ ∀ r k : ℕ, 0 < k → k ≤ r →
      boxSusceptibility ν r / (r : ℝ)^2 ≤ C * (boxSusceptibility ν k / (k : ℝ)^2) :=
  ConstructiveQFT.Model.Ising3D.ScalingLimit.CriticalState.selectionSlidingInfrared ν

/-- On a coordinate ray, the strict sliding power gives a summable majorant. -/
theorem axialSummable (ν : CriticalState) : Summable (axialCorrelation ν) := by
  obtain ⟨p, _, A, hp, _, _, _, h⟩ := TwoPoint.axial_sliding_power ν
  have hpos := (ConstructiveQFT.Model.Ising3D.ScalingLimit.CriticalState.hasEnergyBound ν).axial_pos
    (ConstructiveQFT.Model.Ising3D.ScalingLimit.CriticalState.selectionMMS ν)
  have hs := (summable_nat_add_iff 1).mpr (Real.summable_one_div_nat_rpow.mpr hp)
  apply (summable_nat_add_iff 1).mp
  refine Summable.of_nonneg_of_le (fun n => (hpos (n + 1)).le) ?_
    (hs.mul_left (A * axialCorrelation ν 1))
  intro n
  have hr : (1 : ℝ) ≤ ((n + 1 : ℕ) : ℝ) := by exact_mod_cast Nat.succ_pos n
  have hu := (h 1 ((n + 1 : ℕ) : ℝ) le_rfl hr).2
  rw [Nat.floor_natCast, Nat.floor_one, div_le_iff₀ (hpos 1),
    Real.div_rpow (by norm_num) (by positivity), Real.one_rpow] at hu
  exact hu.trans_eq (mul_right_comm _ _ _)

/-- The full susceptibility on a straight line is finite at criticality. -/
theorem lineSummable (ν : CriticalState) :
    Summable (fun n : ℤ => spinCorrelation ν (Pi.single 0 n)) := by
  apply summable_int_iff_summable_nat_and_neg.mpr
  refine ⟨axialSummable ν, (axialSummable ν).congr fun n => ?_⟩
  have he : (fun i => |(Pi.single 0 (-(n : ℤ)) : Site) i|) =
      (Pi.single 0 (n : ℤ) : Site) := by
    funext i
    by_cases hi : i = 0 <;> simp [hi]
  have h := ConstructiveQFT.Model.Ising3D.ScalingLimit.CriticalState.spinCorrelation_abs
    ν (Pi.single 0 (-(n : ℤ)))
  rw [he] at h
  exact h

/-- Each of the four endpoint pairs sums over a translate of the same line.
The upper bound is uniform in the finite set of strengthened bonds. -/
theorem lineRowBound (ν : CriticalState) (i : ℤ) (B : Finset ℤ) :
    (∑ j ∈ B, ∑ u ∈ ({0, 1} : Finset ℤ), ∑ v ∈ ({0, 1} : Finset ℤ),
      spinCorrelation ν (Pi.single 0 (j + v - (i + u)))) ≤
      4 * ∑' n : ℤ, spinCorrelation ν (Pi.single 0 n) := by
  let g := fun n : ℤ => spinCorrelation ν (Pi.single 0 n)
  let U : Finset ℤ := {0, 1}
  have ht (u v : ℤ) : ∑ j ∈ B, g (j + v - (i + u)) ≤ ∑' n : ℤ, g n := by
    have hi : Set.InjOn (fun j : ℤ => j + v - (i + u)) ↑B := by
      intro x _ y _ h
      dsimp at h
      omega
    rw [← Finset.sum_image (f := g) hi]
    exact (lineSummable ν).sum_le_tsum _ (fun _ _ =>
      ConstructiveQFT.Model.Ising3D.ScalingLimit.CriticalState.spinCorrelation_nonneg ν _)
  rw [Finset.sum_comm]
  refine le_trans (b := ∑ _u ∈ U, ∑ _v ∈ U, ∑' n : ℤ, g n) ?_ ?_
  · refine Finset.sum_le_sum fun u _ => ?_
    rw [Finset.sum_comm]
    exact Finset.sum_le_sum fun v _ => ht u v
  · change (∑ _u ∈ U, ∑ _v ∈ U, ∑' n : ℤ, g n) ≤ 4 * ∑' n : ℤ, g n
    have hU : U.card = 2 := by decide
    rw [Finset.sum_const, Finset.sum_const, hU]
    simp only [nsmul_eq_mul, Nat.cast_ofNat]
    exact le_of_eq (by ring)

end IsingDefectInput
end
#print axioms QFTModel.Ising3D.QuantumFieldTheory.ScaleAndConformalCovariance.exists_unique_cft_limit
#print axioms IsingDefectInput.referenceField
#print axioms IsingDefectInput.shellBound
#print axioms IsingDefectInput.susceptibilityBound
#print axioms IsingDefectInput.lineSummable
#print axioms IsingDefectInput.lineRowBound
