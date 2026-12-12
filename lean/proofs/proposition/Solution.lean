-- trureturing-ref: 0af74ea226fea981c85ace7f359bb25456b68058
import Target
import D5.S3.Arith.Additive.HouZhaoTernaryPlaneRange

open D5.S3.Arith

private instance houZhaoPrime : Fact (Nat.Prime 3) := ⟨by decide⟩

private theorem sumFree_eq (h : HouZhaoTernaryPlane.Point → HouZhaoTernaryPlane.Point) :
    HouZhaoTernaryPlane.SumFree h ↔ SumFreeCodeMinimumWeightRefutation.SumFree (ZMod 3) 1 h := by
  rfl

private theorem parity_eq (h : HouZhaoTernaryPlane.Point → HouZhaoTernaryPlane.Point) :
    HouZhaoTernaryPlane.parityCheck h = SumFreeCodeDimensionRefutation.parityCheck 2 1 h := by
  ext w r
  cases r <;> rfl

private theorem dim_eq (h : HouZhaoTernaryPlane.Point → HouZhaoTernaryPlane.Point) :
    HouZhaoTernaryPlane.codeDim h = SumFreeCodeDimensionRefutation.codeDim 2 1 h := by
  unfold HouZhaoTernaryPlane.codeDim SumFreeCodeDimensionRefutation.codeDim
  rw [parity_eq h]

private theorem weight_eq (h : HouZhaoTernaryPlane.Point → HouZhaoTernaryPlane.Point) :
    HouZhaoTernaryPlane.minimumWeight h =
      SumFreeCodeMinimumWeightRefutation.minimumWeight (ZMod 3) 2 1 h := by
  unfold HouZhaoTernaryPlane.minimumWeight SumFreeCodeMinimumWeightRefutation.minimumWeight
  rw [SumFreeCodeMinimumWeightRefutation.parityCheck_eq_ternary h, parity_eq h]
  congr 1

theorem wishpool_solution : wishpool_target_prop := by
  intro k d
  simp only [sumFree_eq, dim_eq, weight_eq]
  exact Additive.HouZhaoTernaryPlaneRange.ternary_plane_range k d
