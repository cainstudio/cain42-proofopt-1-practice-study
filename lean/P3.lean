import PB
set_option linter.all false
set_option linter.deprecated false
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem bw3 (g : Bool → Bool → Bool → Bool) (f x0 x1 x2 : W) (h : ∀ i (hi : i < 64), f[i] = g x0[i] x1[i] x2[i]) : f = (if g true true true then x0 &&& x1 &&& x2 else 0) + (if g true true false then x0 &&& x1 &&& ~~~x2 else 0) + (if g true false true then x0 &&& ~~~x1 &&& x2 else 0) + (if g true false false then x0 &&& ~~~x1 &&& ~~~x2 else 0) + (if g false true true then ~~~x0 &&& x1 &&& x2 else 0) + (if g false true false then ~~~x0 &&& x1 &&& ~~~x2 else 0) + (if g false false true then ~~~x0 &&& ~~~x1 &&& x2 else 0) + (if g false false false then ~~~x0 &&& ~~~x1 &&& ~~~x2 else 0) := by
  have p0 : f &&& x0 &&& x1 &&& x2 = if g true true true then x0 &&& x1 &&& x2 else 0 := by
    ext i hi; have hh := h i hi; cases hg : g true true true <;> simp only [ite_true, ite_false, Bool.false_eq_true, BitVec.getElem_and, BitVec.getElem_not, z0] <;> rw [hh] <;> cases x0[i] <;> cases x1[i] <;> cases x2[i] <;> simp [hg]
  have p1 : f &&& x0 &&& x1 &&& ~~~x2 = if g true true false then x0 &&& x1 &&& ~~~x2 else 0 := by
    ext i hi; have hh := h i hi; cases hg : g true true false <;> simp only [ite_true, ite_false, Bool.false_eq_true, BitVec.getElem_and, BitVec.getElem_not, z0] <;> rw [hh] <;> cases x0[i] <;> cases x1[i] <;> cases x2[i] <;> simp [hg]
  have p2 : f &&& x0 &&& ~~~x1 &&& x2 = if g true false true then x0 &&& ~~~x1 &&& x2 else 0 := by
    ext i hi; have hh := h i hi; cases hg : g true false true <;> simp only [ite_true, ite_false, Bool.false_eq_true, BitVec.getElem_and, BitVec.getElem_not, z0] <;> rw [hh] <;> cases x0[i] <;> cases x1[i] <;> cases x2[i] <;> simp [hg]
  have p3 : f &&& x0 &&& ~~~x1 &&& ~~~x2 = if g true false false then x0 &&& ~~~x1 &&& ~~~x2 else 0 := by
    ext i hi; have hh := h i hi; cases hg : g true false false <;> simp only [ite_true, ite_false, Bool.false_eq_true, BitVec.getElem_and, BitVec.getElem_not, z0] <;> rw [hh] <;> cases x0[i] <;> cases x1[i] <;> cases x2[i] <;> simp [hg]
  have p4 : f &&& ~~~x0 &&& x1 &&& x2 = if g false true true then ~~~x0 &&& x1 &&& x2 else 0 := by
    ext i hi; have hh := h i hi; cases hg : g false true true <;> simp only [ite_true, ite_false, Bool.false_eq_true, BitVec.getElem_and, BitVec.getElem_not, z0] <;> rw [hh] <;> cases x0[i] <;> cases x1[i] <;> cases x2[i] <;> simp [hg]
  have p5 : f &&& ~~~x0 &&& x1 &&& ~~~x2 = if g false true false then ~~~x0 &&& x1 &&& ~~~x2 else 0 := by
    ext i hi; have hh := h i hi; cases hg : g false true false <;> simp only [ite_true, ite_false, Bool.false_eq_true, BitVec.getElem_and, BitVec.getElem_not, z0] <;> rw [hh] <;> cases x0[i] <;> cases x1[i] <;> cases x2[i] <;> simp [hg]
  have p6 : f &&& ~~~x0 &&& ~~~x1 &&& x2 = if g false false true then ~~~x0 &&& ~~~x1 &&& x2 else 0 := by
    ext i hi; have hh := h i hi; cases hg : g false false true <;> simp only [ite_true, ite_false, Bool.false_eq_true, BitVec.getElem_and, BitVec.getElem_not, z0] <;> rw [hh] <;> cases x0[i] <;> cases x1[i] <;> cases x2[i] <;> simp [hg]
  have p7 : f &&& ~~~x0 &&& ~~~x1 &&& ~~~x2 = if g false false false then ~~~x0 &&& ~~~x1 &&& ~~~x2 else 0 := by
    ext i hi; have hh := h i hi; cases hg : g false false false <;> simp only [ite_true, ite_false, Bool.false_eq_true, BitVec.getElem_and, BitVec.getElem_not, z0] <;> rw [hh] <;> cases x0[i] <;> cases x1[i] <;> cases x2[i] <;> simp [hg]
  have s0_ := sx (f) x0
  have s1_1 := sx (f &&& x0) x1
  have s1_0 := sx (f &&& ~~~x0) x1
  have s2_11 := sx (f &&& x0 &&& x1) x2
  have s2_10 := sx (f &&& x0 &&& ~~~x1) x2
  have s2_01 := sx (f &&& ~~~x0 &&& x1) x2
  have s2_00 := sx (f &&& ~~~x0 &&& ~~~x1) x2
  rw [← p0, ← p1, ← p2, ← p3, ← p4, ← p5, ← p6, ← p7]
  grind
#print axioms bw3
