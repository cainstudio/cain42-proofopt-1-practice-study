import PB
set_option linter.all false
set_option linter.deprecated false
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem bw2 (g : Bool → Bool → Bool) (f x0 x1 : W) (h : ∀ i (hi : i < 64), f[i] = g x0[i] x1[i]) : f = (if g true true then x0 &&& x1 else 0) + (if g true false then x0 &&& ~~~x1 else 0) + (if g false true then ~~~x0 &&& x1 else 0) + (if g false false then ~~~x0 &&& ~~~x1 else 0) := by
  have p0 : f &&& x0 &&& x1 = if g true true then x0 &&& x1 else 0 := by
    ext i hi; have hh := h i hi; cases hg : g true true <;> simp only [ite_true, ite_false, Bool.false_eq_true, BitVec.getElem_and, BitVec.getElem_not, z0] <;> rw [hh] <;> cases x0[i] <;> cases x1[i] <;> simp [hg]
  have p1 : f &&& x0 &&& ~~~x1 = if g true false then x0 &&& ~~~x1 else 0 := by
    ext i hi; have hh := h i hi; cases hg : g true false <;> simp only [ite_true, ite_false, Bool.false_eq_true, BitVec.getElem_and, BitVec.getElem_not, z0] <;> rw [hh] <;> cases x0[i] <;> cases x1[i] <;> simp [hg]
  have p2 : f &&& ~~~x0 &&& x1 = if g false true then ~~~x0 &&& x1 else 0 := by
    ext i hi; have hh := h i hi; cases hg : g false true <;> simp only [ite_true, ite_false, Bool.false_eq_true, BitVec.getElem_and, BitVec.getElem_not, z0] <;> rw [hh] <;> cases x0[i] <;> cases x1[i] <;> simp [hg]
  have p3 : f &&& ~~~x0 &&& ~~~x1 = if g false false then ~~~x0 &&& ~~~x1 else 0 := by
    ext i hi; have hh := h i hi; cases hg : g false false <;> simp only [ite_true, ite_false, Bool.false_eq_true, BitVec.getElem_and, BitVec.getElem_not, z0] <;> rw [hh] <;> cases x0[i] <;> cases x1[i] <;> simp [hg]
  have s0_ := sx (f) x0
  have s1_1 := sx (f &&& x0) x1
  have s1_0 := sx (f &&& ~~~x0) x1
  rw [← p0, ← p1, ← p2, ← p3]
  grind
#print axioms bw2
