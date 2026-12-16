import PB
set_option linter.all false
set_option linter.deprecated false
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem bw1 (g : Bool → Bool) (f x0 : W) (h : ∀ i (hi : i < 64), f[i] = g x0[i]) : f = (if g true then x0 else 0) + (if g false then ~~~x0 else 0) := by
  have p0 : f &&& x0 = if g true then x0 else 0 := by
    ext i hi; have hh := h i hi; cases hg : g true <;> simp only [ite_true, ite_false, Bool.false_eq_true, BitVec.getElem_and, BitVec.getElem_not, z0] <;> rw [hh] <;> cases x0[i] <;> simp [hg]
  have p1 : f &&& ~~~x0 = if g false then ~~~x0 else 0 := by
    ext i hi; have hh := h i hi; cases hg : g false <;> simp only [ite_true, ite_false, Bool.false_eq_true, BitVec.getElem_and, BitVec.getElem_not, z0] <;> rw [hh] <;> cases x0[i] <;> simp [hg]
  have s0_ := sx (f) x0
  rw [← p0, ← p1]
  grind
#print axioms bw1
