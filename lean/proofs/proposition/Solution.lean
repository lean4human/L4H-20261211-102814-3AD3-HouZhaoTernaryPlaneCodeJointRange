-- trureturing-ref: f7c2f48026105a329611df25814a5d605b252a93
import Target
import D5.S3.Arith.Additive.HouZhaoTernaryPlaneRange

open D5.S3.Arith.SumFreeCodeDimensionRefutation (codeDim)
open D5.S3.Arith.SumFreeCodeMinimumWeightRefutation
  (SumFree minimumWeight parityCheck_eq_ternary)

private theorem sumFree_eq (h : HouZhaoTernaryPlane.Point → HouZhaoTernaryPlane.Point) :
    HouZhaoTernaryPlane.SumFree h ↔ SumFree (ZMod 3) 1 h := Iff.rfl

private theorem codeDim_eq (h : HouZhaoTernaryPlane.Point → HouZhaoTernaryPlane.Point) :
    HouZhaoTernaryPlane.codeDim h = codeDim 2 1 h := rfl

private theorem minimumWeight_eq
    (h : HouZhaoTernaryPlane.Point → HouZhaoTernaryPlane.Point) :
    HouZhaoTernaryPlane.minimumWeight h = minimumWeight (ZMod 3) 2 1 h := by
  unfold HouZhaoTernaryPlane.minimumWeight minimumWeight
  rw [parityCheck_eq_ternary] <;> rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro k d
  simpa only [sumFree_eq, codeDim_eq, minimumWeight_eq] using
    D5.S3.Arith.Additive.HouZhaoTernaryPlaneRange.ternary_plane_range k d
