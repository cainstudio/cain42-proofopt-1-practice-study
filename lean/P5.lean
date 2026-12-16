import PB
set_option linter.all false
set_option linter.deprecated false
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option autoImplicit false
theorem pc5 (p : W) (c : Bool) (f : W) (h : ∀ i (hi : i < 64), p[i] = true → f[i] = c) : f &&& p = if c then p else 0 := by
  ext i hi; have hh := h i hi; cases c <;> simp only [ite_true, ite_false, Bool.false_eq_true, BitVec.getElem_and, z0] <;> cases hp : p[i] <;> simp_all
theorem sy5 (f m y : W) : f &&& m = (f &&& (m &&& y)) + (f &&& (m &&& ~~~y)) := by
  have := sx (f &&& m) y; rw [BitVec.and_assoc, BitVec.and_assoc] at this; exact this
theorem bw5 (g : Bool → Bool → Bool → Bool → Bool → Bool) (f x0 x1 x2 x3 x4 : W) (h : ∀ i (hi : i < 64), f[i] = g x0[i] x1[i] x2[i] x3[i] x4[i]) : f = (if g true true true true true then x0 &&& x1 &&& x2 &&& x3 &&& x4 else 0) + (if g true true true true false then x0 &&& x1 &&& x2 &&& x3 &&& ~~~x4 else 0) + (if g true true true false true then x0 &&& x1 &&& x2 &&& ~~~x3 &&& x4 else 0) + (if g true true true false false then x0 &&& x1 &&& x2 &&& ~~~x3 &&& ~~~x4 else 0) + (if g true true false true true then x0 &&& x1 &&& ~~~x2 &&& x3 &&& x4 else 0) + (if g true true false true false then x0 &&& x1 &&& ~~~x2 &&& x3 &&& ~~~x4 else 0) + (if g true true false false true then x0 &&& x1 &&& ~~~x2 &&& ~~~x3 &&& x4 else 0) + (if g true true false false false then x0 &&& x1 &&& ~~~x2 &&& ~~~x3 &&& ~~~x4 else 0) + (if g true false true true true then x0 &&& ~~~x1 &&& x2 &&& x3 &&& x4 else 0) + (if g true false true true false then x0 &&& ~~~x1 &&& x2 &&& x3 &&& ~~~x4 else 0) + (if g true false true false true then x0 &&& ~~~x1 &&& x2 &&& ~~~x3 &&& x4 else 0) + (if g true false true false false then x0 &&& ~~~x1 &&& x2 &&& ~~~x3 &&& ~~~x4 else 0) + (if g true false false true true then x0 &&& ~~~x1 &&& ~~~x2 &&& x3 &&& x4 else 0) + (if g true false false true false then x0 &&& ~~~x1 &&& ~~~x2 &&& x3 &&& ~~~x4 else 0) + (if g true false false false true then x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 &&& x4 else 0) + (if g true false false false false then x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 &&& ~~~x4 else 0) + (if g false true true true true then ~~~x0 &&& x1 &&& x2 &&& x3 &&& x4 else 0) + (if g false true true true false then ~~~x0 &&& x1 &&& x2 &&& x3 &&& ~~~x4 else 0) + (if g false true true false true then ~~~x0 &&& x1 &&& x2 &&& ~~~x3 &&& x4 else 0) + (if g false true true false false then ~~~x0 &&& x1 &&& x2 &&& ~~~x3 &&& ~~~x4 else 0) + (if g false true false true true then ~~~x0 &&& x1 &&& ~~~x2 &&& x3 &&& x4 else 0) + (if g false true false true false then ~~~x0 &&& x1 &&& ~~~x2 &&& x3 &&& ~~~x4 else 0) + (if g false true false false true then ~~~x0 &&& x1 &&& ~~~x2 &&& ~~~x3 &&& x4 else 0) + (if g false true false false false then ~~~x0 &&& x1 &&& ~~~x2 &&& ~~~x3 &&& ~~~x4 else 0) + (if g false false true true true then ~~~x0 &&& ~~~x1 &&& x2 &&& x3 &&& x4 else 0) + (if g false false true true false then ~~~x0 &&& ~~~x1 &&& x2 &&& x3 &&& ~~~x4 else 0) + (if g false false true false true then ~~~x0 &&& ~~~x1 &&& x2 &&& ~~~x3 &&& x4 else 0) + (if g false false true false false then ~~~x0 &&& ~~~x1 &&& x2 &&& ~~~x3 &&& ~~~x4 else 0) + (if g false false false true true then ~~~x0 &&& ~~~x1 &&& ~~~x2 &&& x3 &&& x4 else 0) + (if g false false false true false then ~~~x0 &&& ~~~x1 &&& ~~~x2 &&& x3 &&& ~~~x4 else 0) + (if g false false false false true then ~~~x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 &&& x4 else 0) + (if g false false false false false then ~~~x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 &&& ~~~x4 else 0) := by
  have p0 := pc5 (x0 &&& x1 &&& x2 &&& x3 &&& x4) (g true true true true true) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p1 := pc5 (x0 &&& x1 &&& x2 &&& x3 &&& ~~~x4) (g true true true true false) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p2 := pc5 (x0 &&& x1 &&& x2 &&& ~~~x3 &&& x4) (g true true true false true) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p3 := pc5 (x0 &&& x1 &&& x2 &&& ~~~x3 &&& ~~~x4) (g true true true false false) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p4 := pc5 (x0 &&& x1 &&& ~~~x2 &&& x3 &&& x4) (g true true false true true) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p5 := pc5 (x0 &&& x1 &&& ~~~x2 &&& x3 &&& ~~~x4) (g true true false true false) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p6 := pc5 (x0 &&& x1 &&& ~~~x2 &&& ~~~x3 &&& x4) (g true true false false true) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p7 := pc5 (x0 &&& x1 &&& ~~~x2 &&& ~~~x3 &&& ~~~x4) (g true true false false false) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p8 := pc5 (x0 &&& ~~~x1 &&& x2 &&& x3 &&& x4) (g true false true true true) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p9 := pc5 (x0 &&& ~~~x1 &&& x2 &&& x3 &&& ~~~x4) (g true false true true false) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p10 := pc5 (x0 &&& ~~~x1 &&& x2 &&& ~~~x3 &&& x4) (g true false true false true) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p11 := pc5 (x0 &&& ~~~x1 &&& x2 &&& ~~~x3 &&& ~~~x4) (g true false true false false) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p12 := pc5 (x0 &&& ~~~x1 &&& ~~~x2 &&& x3 &&& x4) (g true false false true true) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p13 := pc5 (x0 &&& ~~~x1 &&& ~~~x2 &&& x3 &&& ~~~x4) (g true false false true false) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p14 := pc5 (x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 &&& x4) (g true false false false true) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p15 := pc5 (x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 &&& ~~~x4) (g true false false false false) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p16 := pc5 (~~~x0 &&& x1 &&& x2 &&& x3 &&& x4) (g false true true true true) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p17 := pc5 (~~~x0 &&& x1 &&& x2 &&& x3 &&& ~~~x4) (g false true true true false) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p18 := pc5 (~~~x0 &&& x1 &&& x2 &&& ~~~x3 &&& x4) (g false true true false true) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p19 := pc5 (~~~x0 &&& x1 &&& x2 &&& ~~~x3 &&& ~~~x4) (g false true true false false) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p20 := pc5 (~~~x0 &&& x1 &&& ~~~x2 &&& x3 &&& x4) (g false true false true true) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p21 := pc5 (~~~x0 &&& x1 &&& ~~~x2 &&& x3 &&& ~~~x4) (g false true false true false) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p22 := pc5 (~~~x0 &&& x1 &&& ~~~x2 &&& ~~~x3 &&& x4) (g false true false false true) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p23 := pc5 (~~~x0 &&& x1 &&& ~~~x2 &&& ~~~x3 &&& ~~~x4) (g false true false false false) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p24 := pc5 (~~~x0 &&& ~~~x1 &&& x2 &&& x3 &&& x4) (g false false true true true) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p25 := pc5 (~~~x0 &&& ~~~x1 &&& x2 &&& x3 &&& ~~~x4) (g false false true true false) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p26 := pc5 (~~~x0 &&& ~~~x1 &&& x2 &&& ~~~x3 &&& x4) (g false false true false true) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p27 := pc5 (~~~x0 &&& ~~~x1 &&& x2 &&& ~~~x3 &&& ~~~x4) (g false false true false false) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p28 := pc5 (~~~x0 &&& ~~~x1 &&& ~~~x2 &&& x3 &&& x4) (g false false false true true) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p29 := pc5 (~~~x0 &&& ~~~x1 &&& ~~~x2 &&& x3 &&& ~~~x4) (g false false false true false) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p30 := pc5 (~~~x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 &&& x4) (g false false false false true) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have p31 := pc5 (~~~x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 &&& ~~~x4) (g false false false false false) f (by
    intro i hi hp; rw [h i hi]; simp only [BitVec.getElem_and, BitVec.getElem_not, Bool.and_eq_true, Bool.not_eq_true'] at hp; simp only [hp])
  have s0_ := sx (f) x0
  have s1_1 := sy5 f (x0) x1
  have s1_0 := sy5 f (~~~x0) x1
  have s2_11 := sy5 f (x0 &&& x1) x2
  have s2_10 := sy5 f (x0 &&& ~~~x1) x2
  have s2_01 := sy5 f (~~~x0 &&& x1) x2
  have s2_00 := sy5 f (~~~x0 &&& ~~~x1) x2
  have s3_111 := sy5 f (x0 &&& x1 &&& x2) x3
  have s3_110 := sy5 f (x0 &&& x1 &&& ~~~x2) x3
  have s3_101 := sy5 f (x0 &&& ~~~x1 &&& x2) x3
  have s3_100 := sy5 f (x0 &&& ~~~x1 &&& ~~~x2) x3
  have s3_011 := sy5 f (~~~x0 &&& x1 &&& x2) x3
  have s3_010 := sy5 f (~~~x0 &&& x1 &&& ~~~x2) x3
  have s3_001 := sy5 f (~~~x0 &&& ~~~x1 &&& x2) x3
  have s3_000 := sy5 f (~~~x0 &&& ~~~x1 &&& ~~~x2) x3
  have s4_1111 := sy5 f (x0 &&& x1 &&& x2 &&& x3) x4
  have s4_1110 := sy5 f (x0 &&& x1 &&& x2 &&& ~~~x3) x4
  have s4_1101 := sy5 f (x0 &&& x1 &&& ~~~x2 &&& x3) x4
  have s4_1100 := sy5 f (x0 &&& x1 &&& ~~~x2 &&& ~~~x3) x4
  have s4_1011 := sy5 f (x0 &&& ~~~x1 &&& x2 &&& x3) x4
  have s4_1010 := sy5 f (x0 &&& ~~~x1 &&& x2 &&& ~~~x3) x4
  have s4_1001 := sy5 f (x0 &&& ~~~x1 &&& ~~~x2 &&& x3) x4
  have s4_1000 := sy5 f (x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3) x4
  have s4_0111 := sy5 f (~~~x0 &&& x1 &&& x2 &&& x3) x4
  have s4_0110 := sy5 f (~~~x0 &&& x1 &&& x2 &&& ~~~x3) x4
  have s4_0101 := sy5 f (~~~x0 &&& x1 &&& ~~~x2 &&& x3) x4
  have s4_0100 := sy5 f (~~~x0 &&& x1 &&& ~~~x2 &&& ~~~x3) x4
  have s4_0011 := sy5 f (~~~x0 &&& ~~~x1 &&& x2 &&& x3) x4
  have s4_0010 := sy5 f (~~~x0 &&& ~~~x1 &&& x2 &&& ~~~x3) x4
  have s4_0001 := sy5 f (~~~x0 &&& ~~~x1 &&& ~~~x2 &&& x3) x4
  have s4_0000 := sy5 f (~~~x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3) x4
  rw [← p0, ← p1, ← p2, ← p3, ← p4, ← p5, ← p6, ← p7, ← p8, ← p9, ← p10, ← p11, ← p12, ← p13, ← p14, ← p15, ← p16, ← p17, ← p18, ← p19, ← p20, ← p21, ← p22, ← p23, ← p24, ← p25, ← p26, ← p27, ← p28, ← p29, ← p30, ← p31]
  clear p0 p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 p16 p17 p18 p19 p20 p21 p22 p23 p24 p25 p26 p27 p28 p29 p30 p31 h
  generalize f &&& (x0 &&& x1 &&& x2 &&& x3 &&& x4) = w0 at *
  generalize f &&& (x0 &&& x1 &&& x2 &&& x3 &&& ~~~x4) = w1 at *
  generalize f &&& (x0 &&& x1 &&& x2 &&& ~~~x3 &&& x4) = w2 at *
  generalize f &&& (x0 &&& x1 &&& x2 &&& ~~~x3 &&& ~~~x4) = w3 at *
  generalize f &&& (x0 &&& x1 &&& ~~~x2 &&& x3 &&& x4) = w4 at *
  generalize f &&& (x0 &&& x1 &&& ~~~x2 &&& x3 &&& ~~~x4) = w5 at *
  generalize f &&& (x0 &&& x1 &&& ~~~x2 &&& ~~~x3 &&& x4) = w6 at *
  generalize f &&& (x0 &&& x1 &&& ~~~x2 &&& ~~~x3 &&& ~~~x4) = w7 at *
  generalize f &&& (x0 &&& ~~~x1 &&& x2 &&& x3 &&& x4) = w8 at *
  generalize f &&& (x0 &&& ~~~x1 &&& x2 &&& x3 &&& ~~~x4) = w9 at *
  generalize f &&& (x0 &&& ~~~x1 &&& x2 &&& ~~~x3 &&& x4) = w10 at *
  generalize f &&& (x0 &&& ~~~x1 &&& x2 &&& ~~~x3 &&& ~~~x4) = w11 at *
  generalize f &&& (x0 &&& ~~~x1 &&& ~~~x2 &&& x3 &&& x4) = w12 at *
  generalize f &&& (x0 &&& ~~~x1 &&& ~~~x2 &&& x3 &&& ~~~x4) = w13 at *
  generalize f &&& (x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 &&& x4) = w14 at *
  generalize f &&& (x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 &&& ~~~x4) = w15 at *
  generalize f &&& (~~~x0 &&& x1 &&& x2 &&& x3 &&& x4) = w16 at *
  generalize f &&& (~~~x0 &&& x1 &&& x2 &&& x3 &&& ~~~x4) = w17 at *
  generalize f &&& (~~~x0 &&& x1 &&& x2 &&& ~~~x3 &&& x4) = w18 at *
  generalize f &&& (~~~x0 &&& x1 &&& x2 &&& ~~~x3 &&& ~~~x4) = w19 at *
  generalize f &&& (~~~x0 &&& x1 &&& ~~~x2 &&& x3 &&& x4) = w20 at *
  generalize f &&& (~~~x0 &&& x1 &&& ~~~x2 &&& x3 &&& ~~~x4) = w21 at *
  generalize f &&& (~~~x0 &&& x1 &&& ~~~x2 &&& ~~~x3 &&& x4) = w22 at *
  generalize f &&& (~~~x0 &&& x1 &&& ~~~x2 &&& ~~~x3 &&& ~~~x4) = w23 at *
  generalize f &&& (~~~x0 &&& ~~~x1 &&& x2 &&& x3 &&& x4) = w24 at *
  generalize f &&& (~~~x0 &&& ~~~x1 &&& x2 &&& x3 &&& ~~~x4) = w25 at *
  generalize f &&& (~~~x0 &&& ~~~x1 &&& x2 &&& ~~~x3 &&& x4) = w26 at *
  generalize f &&& (~~~x0 &&& ~~~x1 &&& x2 &&& ~~~x3 &&& ~~~x4) = w27 at *
  generalize f &&& (~~~x0 &&& ~~~x1 &&& ~~~x2 &&& x3 &&& x4) = w28 at *
  generalize f &&& (~~~x0 &&& ~~~x1 &&& ~~~x2 &&& x3 &&& ~~~x4) = w29 at *
  generalize f &&& (~~~x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 &&& x4) = w30 at *
  generalize f &&& (~~~x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 &&& ~~~x4) = w31 at *
  generalize f &&& (x0 &&& x1 &&& x2 &&& x3) = w32 at *
  generalize f &&& (x0 &&& x1 &&& x2 &&& ~~~x3) = w33 at *
  generalize f &&& (x0 &&& x1 &&& ~~~x2 &&& x3) = w34 at *
  generalize f &&& (x0 &&& x1 &&& ~~~x2 &&& ~~~x3) = w35 at *
  generalize f &&& (x0 &&& ~~~x1 &&& x2 &&& x3) = w36 at *
  generalize f &&& (x0 &&& ~~~x1 &&& x2 &&& ~~~x3) = w37 at *
  generalize f &&& (x0 &&& ~~~x1 &&& ~~~x2 &&& x3) = w38 at *
  generalize f &&& (x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3) = w39 at *
  generalize f &&& (~~~x0 &&& x1 &&& x2 &&& x3) = w40 at *
  generalize f &&& (~~~x0 &&& x1 &&& x2 &&& ~~~x3) = w41 at *
  generalize f &&& (~~~x0 &&& x1 &&& ~~~x2 &&& x3) = w42 at *
  generalize f &&& (~~~x0 &&& x1 &&& ~~~x2 &&& ~~~x3) = w43 at *
  generalize f &&& (~~~x0 &&& ~~~x1 &&& x2 &&& x3) = w44 at *
  generalize f &&& (~~~x0 &&& ~~~x1 &&& x2 &&& ~~~x3) = w45 at *
  generalize f &&& (~~~x0 &&& ~~~x1 &&& ~~~x2 &&& x3) = w46 at *
  generalize f &&& (~~~x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3) = w47 at *
  generalize f &&& (x0 &&& x1 &&& x2) = w48 at *
  generalize f &&& (x0 &&& x1 &&& ~~~x2) = w49 at *
  generalize f &&& (x0 &&& ~~~x1 &&& x2) = w50 at *
  generalize f &&& (x0 &&& ~~~x1 &&& ~~~x2) = w51 at *
  generalize f &&& (~~~x0 &&& x1 &&& x2) = w52 at *
  generalize f &&& (~~~x0 &&& x1 &&& ~~~x2) = w53 at *
  generalize f &&& (~~~x0 &&& ~~~x1 &&& x2) = w54 at *
  generalize f &&& (~~~x0 &&& ~~~x1 &&& ~~~x2) = w55 at *
  generalize f &&& (x0 &&& x1) = w56 at *
  generalize f &&& (x0 &&& ~~~x1) = w57 at *
  generalize f &&& (~~~x0 &&& x1) = w58 at *
  generalize f &&& (~~~x0 &&& ~~~x1) = w59 at *
  generalize f &&& (x0) = w60 at *
  generalize f &&& (~~~x0) = w61 at *
  grind
#print axioms bw5
