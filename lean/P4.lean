import PB
set_option linter.all false
set_option linter.deprecated false
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option autoImplicit false
theorem pc (p : W) (c : Bool) (f : W) (h : ∀ i (hi : i < 64), p[i] = true → f[i] = c) : f &&& p = if c then p else 0 := by
  ext i hi; have hh := h i hi; cases c <;> simp only [ite_true, ite_false, Bool.false_eq_true, BitVec.getElem_and, z0] <;> cases hp : p[i] <;> simp_all
theorem sy (f m y : W) : f &&& m = (f &&& (m &&& y)) + (f &&& (m &&& ~~~y)) := by
  have := sx (f &&& m) y; rw [BitVec.and_assoc, BitVec.and_assoc] at this; exact this
theorem bw4 (g : Bool → Bool → Bool → Bool → Bool) (f x0 x1 x2 x3 : W) (h : ∀ i (hi : i < 64), f[i] = g x0[i] x1[i] x2[i] x3[i]) : f = (if g true true true true then x0 &&& x1 &&& x2 &&& x3 else 0) + (if g true true true false then x0 &&& x1 &&& x2 &&& ~~~x3 else 0) + (if g true true false true then x0 &&& x1 &&& ~~~x2 &&& x3 else 0) + (if g true true false false then x0 &&& x1 &&& ~~~x2 &&& ~~~x3 else 0) + (if g true false true true then x0 &&& ~~~x1 &&& x2 &&& x3 else 0) + (if g true false true false then x0 &&& ~~~x1 &&& x2 &&& ~~~x3 else 0) + (if g true false false true then x0 &&& ~~~x1 &&& ~~~x2 &&& x3 else 0) + (if g true false false false then x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 else 0) + (if g false true true true then ~~~x0 &&& x1 &&& x2 &&& x3 else 0) + (if g false true true false then ~~~x0 &&& x1 &&& x2 &&& ~~~x3 else 0) + (if g false true false true then ~~~x0 &&& x1 &&& ~~~x2 &&& x3 else 0) + (if g false true false false then ~~~x0 &&& x1 &&& ~~~x2 &&& ~~~x3 else 0) + (if g false false true true then ~~~x0 &&& ~~~x1 &&& x2 &&& x3 else 0) + (if g false false true false then ~~~x0 &&& ~~~x1 &&& x2 &&& ~~~x3 else 0) + (if g false false false true then ~~~x0 &&& ~~~x1 &&& ~~~x2 &&& x3 else 0) + (if g false false false false then ~~~x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 else 0) := by
  have p0 := pc (x0 &&& x1 &&& x2 &&& x3) (g true true true true) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p1 := pc (x0 &&& x1 &&& x2 &&& ~~~x3) (g true true true false) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p2 := pc (x0 &&& x1 &&& ~~~x2 &&& x3) (g true true false true) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p3 := pc (x0 &&& x1 &&& ~~~x2 &&& ~~~x3) (g true true false false) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p4 := pc (x0 &&& ~~~x1 &&& x2 &&& x3) (g true false true true) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p5 := pc (x0 &&& ~~~x1 &&& x2 &&& ~~~x3) (g true false true false) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p6 := pc (x0 &&& ~~~x1 &&& ~~~x2 &&& x3) (g true false false true) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p7 := pc (x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3) (g true false false false) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p8 := pc (~~~x0 &&& x1 &&& x2 &&& x3) (g false true true true) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p9 := pc (~~~x0 &&& x1 &&& x2 &&& ~~~x3) (g false true true false) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p10 := pc (~~~x0 &&& x1 &&& ~~~x2 &&& x3) (g false true false true) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p11 := pc (~~~x0 &&& x1 &&& ~~~x2 &&& ~~~x3) (g false true false false) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p12 := pc (~~~x0 &&& ~~~x1 &&& x2 &&& x3) (g false false true true) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p13 := pc (~~~x0 &&& ~~~x1 &&& x2 &&& ~~~x3) (g false false true false) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p14 := pc (~~~x0 &&& ~~~x1 &&& ~~~x2 &&& x3) (g false false false true) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p15 := pc (~~~x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3) (g false false false false) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have s0_ := sx (f) x0
  have s1_1 := sy f (x0) x1
  have s1_0 := sy f (~~~x0) x1
  have s2_11 := sy f (x0 &&& x1) x2
  have s2_10 := sy f (x0 &&& ~~~x1) x2
  have s2_01 := sy f (~~~x0 &&& x1) x2
  have s2_00 := sy f (~~~x0 &&& ~~~x1) x2
  have s3_111 := sy f (x0 &&& x1 &&& x2) x3
  have s3_110 := sy f (x0 &&& x1 &&& ~~~x2) x3
  have s3_101 := sy f (x0 &&& ~~~x1 &&& x2) x3
  have s3_100 := sy f (x0 &&& ~~~x1 &&& ~~~x2) x3
  have s3_011 := sy f (~~~x0 &&& x1 &&& x2) x3
  have s3_010 := sy f (~~~x0 &&& x1 &&& ~~~x2) x3
  have s3_001 := sy f (~~~x0 &&& ~~~x1 &&& x2) x3
  have s3_000 := sy f (~~~x0 &&& ~~~x1 &&& ~~~x2) x3
  rw [← p0, ← p1, ← p2, ← p3, ← p4, ← p5, ← p6, ← p7, ← p8, ← p9, ← p10, ← p11, ← p12, ← p13, ← p14, ← p15]
  clear p0 p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 h
  generalize f &&& (x0 &&& x1 &&& x2 &&& x3) = w0 at *
  generalize f &&& (x0 &&& x1 &&& x2 &&& ~~~x3) = w1 at *
  generalize f &&& (x0 &&& x1 &&& ~~~x2 &&& x3) = w2 at *
  generalize f &&& (x0 &&& x1 &&& ~~~x2 &&& ~~~x3) = w3 at *
  generalize f &&& (x0 &&& ~~~x1 &&& x2 &&& x3) = w4 at *
  generalize f &&& (x0 &&& ~~~x1 &&& x2 &&& ~~~x3) = w5 at *
  generalize f &&& (x0 &&& ~~~x1 &&& ~~~x2 &&& x3) = w6 at *
  generalize f &&& (x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3) = w7 at *
  generalize f &&& (~~~x0 &&& x1 &&& x2 &&& x3) = w8 at *
  generalize f &&& (~~~x0 &&& x1 &&& x2 &&& ~~~x3) = w9 at *
  generalize f &&& (~~~x0 &&& x1 &&& ~~~x2 &&& x3) = w10 at *
  generalize f &&& (~~~x0 &&& x1 &&& ~~~x2 &&& ~~~x3) = w11 at *
  generalize f &&& (~~~x0 &&& ~~~x1 &&& x2 &&& x3) = w12 at *
  generalize f &&& (~~~x0 &&& ~~~x1 &&& x2 &&& ~~~x3) = w13 at *
  generalize f &&& (~~~x0 &&& ~~~x1 &&& ~~~x2 &&& x3) = w14 at *
  generalize f &&& (~~~x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3) = w15 at *
  generalize f &&& (x0 &&& x1 &&& x2) = w16 at *
  generalize f &&& (x0 &&& x1 &&& ~~~x2) = w17 at *
  generalize f &&& (x0 &&& ~~~x1 &&& x2) = w18 at *
  generalize f &&& (x0 &&& ~~~x1 &&& ~~~x2) = w19 at *
  generalize f &&& (~~~x0 &&& x1 &&& x2) = w20 at *
  generalize f &&& (~~~x0 &&& x1 &&& ~~~x2) = w21 at *
  generalize f &&& (~~~x0 &&& ~~~x1 &&& x2) = w22 at *
  generalize f &&& (~~~x0 &&& ~~~x1 &&& ~~~x2) = w23 at *
  generalize f &&& (x0 &&& x1) = w24 at *
  generalize f &&& (x0 &&& ~~~x1) = w25 at *
  generalize f &&& (~~~x0 &&& x1) = w26 at *
  generalize f &&& (~~~x0 &&& ~~~x1) = w27 at *
  generalize f &&& (x0) = w28 at *
  generalize f &&& (~~~x0) = w29 at *
  grind
#print axioms bw4
