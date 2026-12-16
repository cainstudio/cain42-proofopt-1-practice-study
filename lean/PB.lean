set_option linter.all false
set_option linter.deprecated false
set_option linter.unusedSimpArgs false
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev W := BitVec 64
theorem z0 (i : Nat) (hi : i < 64) : (0 : W)[i] = false := BitVec.getElem_zero hi
theorem z1 (i : Nat) (hi : i < 64) : (0#64)[i] = false := BitVec.getElem_zero hi
theorem o1 (i : Nat) (hi : i < 64) : (18446744073709551615#64)[i] = true := by
  have h : 18446744073709551615#64 = BitVec.allOnes 64 := by decide
  simp only [h, BitVec.getElem_allOnes]
theorem dis (a b : W) (h : a &&& b = 0) : a ||| b = a + b := (BitVec.add_eq_or_of_and_eq_zero a b h).symm
theorem sx (x y : W) : x = (x &&& y) + (x &&& ~~~y) := by
  rw [← dis]
  · ext i hi; simp only [BitVec.getElem_or, BitVec.getElem_and, BitVec.getElem_not]; cases x[i] <;> cases y[i] <;> rfl
  · ext i hi; rw [z0 i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not]; cases x[i] <;> cases y[i] <;> rfl
theorem nt (a : W) : ~~~a = 18446744073709551615#64 - a := by
  have := BitVec.neg_eq_not_add a; grind
