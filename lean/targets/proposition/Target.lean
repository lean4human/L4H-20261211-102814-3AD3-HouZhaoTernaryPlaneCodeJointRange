import Mathlib

open scoped BigOperators

private instance houZhaoTernaryPlanePrime : Fact (Nat.Prime 3) := ⟨by decide⟩

abbrev HouZhaoTernaryPlane.Point := Fin 2 → ZMod 3

def HouZhaoTernaryPlane.SumFree (h : HouZhaoTernaryPlane.Point → HouZhaoTernaryPlane.Point) :
    Prop :=
  ∀ (a : HouZhaoTernaryPlane.Point) (u : Fin 1 → HouZhaoTernaryPlane.Point),
    LinearIndependent (ZMod 3) u →
      (∑ c : Fin 1 → ZMod 3, h (a + ∑ i, c i • u i)) ≠ 0

abbrev HouZhaoTernaryPlane.Monomials := {e : Fin 2 → Fin 3 // ∑ i, (e i).val ≤ 1}

def HouZhaoTernaryPlane.parityMatrix
    (h : HouZhaoTernaryPlane.Point → HouZhaoTernaryPlane.Point) :
    Matrix (HouZhaoTernaryPlane.Monomials ⊕ Fin 2) HouZhaoTernaryPlane.Point (ZMod 3) :=
  fun r x => match r with
  | .inl e => ∏ i, x i ^ (e.val i).val
  | .inr i => h x i

def HouZhaoTernaryPlane.parityCheck
    (h : HouZhaoTernaryPlane.Point → HouZhaoTernaryPlane.Point) :
    (HouZhaoTernaryPlane.Point → ZMod 3) →ₗ[ZMod 3]
      ((HouZhaoTernaryPlane.Monomials ⊕ Fin 2) → ZMod 3) :=
  (HouZhaoTernaryPlane.parityMatrix h).mulVecLin

noncomputable def HouZhaoTernaryPlane.codeDim
    (h : HouZhaoTernaryPlane.Point → HouZhaoTernaryPlane.Point) : ℕ :=
  Module.finrank (ZMod 3) (HouZhaoTernaryPlane.parityCheck h).ker

noncomputable def HouZhaoTernaryPlane.minimumWeight
    (h : HouZhaoTernaryPlane.Point → HouZhaoTernaryPlane.Point) : ℕ∞ :=
  sInf {d | ∃ w : HouZhaoTernaryPlane.Point → ZMod 3,
    w ≠ 0 ∧ HouZhaoTernaryPlane.parityCheck h w = 0 ∧ (hammingNorm w : ℕ∞) = d}

def wishpool_target_prop : Prop :=
  ∀ (k : ℕ) (d : ℕ∞),
    (∃ h : HouZhaoTernaryPlane.Point → HouZhaoTernaryPlane.Point,
      HouZhaoTernaryPlane.SumFree h ∧
        HouZhaoTernaryPlane.codeDim h = k ∧ HouZhaoTernaryPlane.minimumWeight h = d) ↔
      (k, d) = (4, 4) ∨ (k, d) = (4, 5) ∨ (k, d) = (5, 4)
