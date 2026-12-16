import P4
set_option linter.all false
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem cw4 (g : Bool → Bool → Bool → Bool → Bool) (c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 c10 c11 c12 c13 c14 c15 : W) (f x0 x1 x2 x3 : W) (h : ∀ i (hi : i < 64), f[i] = g x0[i] x1[i] x2[i] x3[i])
  (e0 : c0 = 0 + (if g false false false false then (1 : W) else 0))
  (e1 : c1 = 0 + (if g true false false false then (1 : W) else 0) - (if g false false false false then (1 : W) else 0))
  (e2 : c2 = 0 + (if g false true false false then (1 : W) else 0) - (if g false false false false then (1 : W) else 0))
  (e3 : c3 = 0 + (if g false false true false then (1 : W) else 0) - (if g false false false false then (1 : W) else 0))
  (e4 : c4 = 0 + (if g false false false true then (1 : W) else 0) - (if g false false false false then (1 : W) else 0))
  (e5 : c5 = 0 + (if g true true false false then (1 : W) else 0) - (if g true false false false then (1 : W) else 0) - (if g false true false false then (1 : W) else 0) + (if g false false false false then (1 : W) else 0))
  (e6 : c6 = 0 + (if g true false true false then (1 : W) else 0) - (if g true false false false then (1 : W) else 0) - (if g false false true false then (1 : W) else 0) + (if g false false false false then (1 : W) else 0))
  (e7 : c7 = 0 + (if g true false false true then (1 : W) else 0) - (if g true false false false then (1 : W) else 0) - (if g false false false true then (1 : W) else 0) + (if g false false false false then (1 : W) else 0))
  (e8 : c8 = 0 + (if g false true true false then (1 : W) else 0) - (if g false true false false then (1 : W) else 0) - (if g false false true false then (1 : W) else 0) + (if g false false false false then (1 : W) else 0))
  (e9 : c9 = 0 + (if g false true false true then (1 : W) else 0) - (if g false true false false then (1 : W) else 0) - (if g false false false true then (1 : W) else 0) + (if g false false false false then (1 : W) else 0))
  (e10 : c10 = 0 + (if g false false true true then (1 : W) else 0) - (if g false false true false then (1 : W) else 0) - (if g false false false true then (1 : W) else 0) + (if g false false false false then (1 : W) else 0))
  (e11 : c11 = 0 + (if g true true true false then (1 : W) else 0) - (if g true true false false then (1 : W) else 0) - (if g true false true false then (1 : W) else 0) + (if g true false false false then (1 : W) else 0) - (if g false true true false then (1 : W) else 0) + (if g false true false false then (1 : W) else 0) + (if g false false true false then (1 : W) else 0) - (if g false false false false then (1 : W) else 0))
  (e12 : c12 = 0 + (if g true true false true then (1 : W) else 0) - (if g true true false false then (1 : W) else 0) - (if g true false false true then (1 : W) else 0) + (if g true false false false then (1 : W) else 0) - (if g false true false true then (1 : W) else 0) + (if g false true false false then (1 : W) else 0) + (if g false false false true then (1 : W) else 0) - (if g false false false false then (1 : W) else 0))
  (e13 : c13 = 0 + (if g true false true true then (1 : W) else 0) - (if g true false true false then (1 : W) else 0) - (if g true false false true then (1 : W) else 0) + (if g true false false false then (1 : W) else 0) - (if g false false true true then (1 : W) else 0) + (if g false false true false then (1 : W) else 0) + (if g false false false true then (1 : W) else 0) - (if g false false false false then (1 : W) else 0))
  (e14 : c14 = 0 + (if g false true true true then (1 : W) else 0) - (if g false true true false then (1 : W) else 0) - (if g false true false true then (1 : W) else 0) + (if g false true false false then (1 : W) else 0) - (if g false false true true then (1 : W) else 0) + (if g false false true false then (1 : W) else 0) + (if g false false false true then (1 : W) else 0) - (if g false false false false then (1 : W) else 0))
  (e15 : c15 = 0 + (if g true true true true then (1 : W) else 0) - (if g true true true false then (1 : W) else 0) - (if g true true false true then (1 : W) else 0) + (if g true true false false then (1 : W) else 0) - (if g true false true true then (1 : W) else 0) + (if g true false true false then (1 : W) else 0) + (if g true false false true then (1 : W) else 0) - (if g true false false false then (1 : W) else 0) - (if g false true true true then (1 : W) else 0) + (if g false true true false then (1 : W) else 0) + (if g false true false true then (1 : W) else 0) - (if g false true false false then (1 : W) else 0) + (if g false false true true then (1 : W) else 0) - (if g false false true false then (1 : W) else 0) - (if g false false false true then (1 : W) else 0) + (if g false false false false then (1 : W) else 0)) :
  f = c0 * (18446744073709551615#64) + c1 * (x0) + c2 * (x1) + c3 * (x2) + c4 * (x3) + c5 * (x0 &&& x1) + c6 * (x0 &&& x2) + c7 * (x0 &&& x3) + c8 * (x1 &&& x2) + c9 * (x1 &&& x3) + c10 * (x2 &&& x3) + c11 * (x0 &&& x1 &&& x2) + c12 * (x0 &&& x1 &&& x3) + c13 * (x0 &&& x2 &&& x3) + c14 * (x1 &&& x2 &&& x3) + c15 * (x0 &&& x1 &&& x2 &&& x3) := by
  have hf := bw4 g f x0 x1 x2 x3 h
  have a0 := bw4 (fun b0 b1 b2 b3 => true) (18446744073709551615#64) x0 x1 x2 x3 (by intro i hi; exact o1 i hi)
  have a1 := bw4 (fun b0 b1 b2 b3 => b0) (x0) x0 x1 x2 x3 (by intro i hi; rfl)
  have a2 := bw4 (fun b0 b1 b2 b3 => b1) (x1) x0 x1 x2 x3 (by intro i hi; rfl)
  have a3 := bw4 (fun b0 b1 b2 b3 => b2) (x2) x0 x1 x2 x3 (by intro i hi; rfl)
  have a4 := bw4 (fun b0 b1 b2 b3 => b3) (x3) x0 x1 x2 x3 (by intro i hi; rfl)
  have a5 := bw4 (fun b0 b1 b2 b3 => b0 && b1) (x0 &&& x1) x0 x1 x2 x3 (by intro i hi; simp only [BitVec.getElem_and])
  have a6 := bw4 (fun b0 b1 b2 b3 => b0 && b2) (x0 &&& x2) x0 x1 x2 x3 (by intro i hi; simp only [BitVec.getElem_and])
  have a7 := bw4 (fun b0 b1 b2 b3 => b0 && b3) (x0 &&& x3) x0 x1 x2 x3 (by intro i hi; simp only [BitVec.getElem_and])
  have a8 := bw4 (fun b0 b1 b2 b3 => b1 && b2) (x1 &&& x2) x0 x1 x2 x3 (by intro i hi; simp only [BitVec.getElem_and])
  have a9 := bw4 (fun b0 b1 b2 b3 => b1 && b3) (x1 &&& x3) x0 x1 x2 x3 (by intro i hi; simp only [BitVec.getElem_and])
  have a10 := bw4 (fun b0 b1 b2 b3 => b2 && b3) (x2 &&& x3) x0 x1 x2 x3 (by intro i hi; simp only [BitVec.getElem_and])
  have a11 := bw4 (fun b0 b1 b2 b3 => b0 && b1 && b2) (x0 &&& x1 &&& x2) x0 x1 x2 x3 (by intro i hi; simp only [BitVec.getElem_and])
  have a12 := bw4 (fun b0 b1 b2 b3 => b0 && b1 && b3) (x0 &&& x1 &&& x3) x0 x1 x2 x3 (by intro i hi; simp only [BitVec.getElem_and])
  have a13 := bw4 (fun b0 b1 b2 b3 => b0 && b2 && b3) (x0 &&& x2 &&& x3) x0 x1 x2 x3 (by intro i hi; simp only [BitVec.getElem_and])
  have a14 := bw4 (fun b0 b1 b2 b3 => b1 && b2 && b3) (x1 &&& x2 &&& x3) x0 x1 x2 x3 (by intro i hi; simp only [BitVec.getElem_and])
  have a15 := bw4 (fun b0 b1 b2 b3 => b0 && b1 && b2 && b3) (x0 &&& x1 &&& x2 &&& x3) x0 x1 x2 x3 (by intro i hi; simp only [BitVec.getElem_and])
  simp only [Bool.and_true, Bool.true_and, Bool.and_false, Bool.false_and, Bool.false_eq_true, ite_true, ite_false, BitVec.add_zero, BitVec.zero_add] at a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14 a15
  have q0 : (if g true true true true then x0 &&& x1 &&& x2 &&& x3 else 0) = (if g true true true true then (1 : W) else 0) * (x0 &&& x1 &&& x2 &&& x3) := by cases g true true true true <;> simp
  have q1 : (if g true true true false then x0 &&& x1 &&& x2 &&& ~~~x3 else 0) = (if g true true true false then (1 : W) else 0) * (x0 &&& x1 &&& x2 &&& ~~~x3) := by cases g true true true false <;> simp
  have q2 : (if g true true false true then x0 &&& x1 &&& ~~~x2 &&& x3 else 0) = (if g true true false true then (1 : W) else 0) * (x0 &&& x1 &&& ~~~x2 &&& x3) := by cases g true true false true <;> simp
  have q3 : (if g true true false false then x0 &&& x1 &&& ~~~x2 &&& ~~~x3 else 0) = (if g true true false false then (1 : W) else 0) * (x0 &&& x1 &&& ~~~x2 &&& ~~~x3) := by cases g true true false false <;> simp
  have q4 : (if g true false true true then x0 &&& ~~~x1 &&& x2 &&& x3 else 0) = (if g true false true true then (1 : W) else 0) * (x0 &&& ~~~x1 &&& x2 &&& x3) := by cases g true false true true <;> simp
  have q5 : (if g true false true false then x0 &&& ~~~x1 &&& x2 &&& ~~~x3 else 0) = (if g true false true false then (1 : W) else 0) * (x0 &&& ~~~x1 &&& x2 &&& ~~~x3) := by cases g true false true false <;> simp
  have q6 : (if g true false false true then x0 &&& ~~~x1 &&& ~~~x2 &&& x3 else 0) = (if g true false false true then (1 : W) else 0) * (x0 &&& ~~~x1 &&& ~~~x2 &&& x3) := by cases g true false false true <;> simp
  have q7 : (if g true false false false then x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 else 0) = (if g true false false false then (1 : W) else 0) * (x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3) := by cases g true false false false <;> simp
  have q8 : (if g false true true true then ~~~x0 &&& x1 &&& x2 &&& x3 else 0) = (if g false true true true then (1 : W) else 0) * (~~~x0 &&& x1 &&& x2 &&& x3) := by cases g false true true true <;> simp
  have q9 : (if g false true true false then ~~~x0 &&& x1 &&& x2 &&& ~~~x3 else 0) = (if g false true true false then (1 : W) else 0) * (~~~x0 &&& x1 &&& x2 &&& ~~~x3) := by cases g false true true false <;> simp
  have q10 : (if g false true false true then ~~~x0 &&& x1 &&& ~~~x2 &&& x3 else 0) = (if g false true false true then (1 : W) else 0) * (~~~x0 &&& x1 &&& ~~~x2 &&& x3) := by cases g false true false true <;> simp
  have q11 : (if g false true false false then ~~~x0 &&& x1 &&& ~~~x2 &&& ~~~x3 else 0) = (if g false true false false then (1 : W) else 0) * (~~~x0 &&& x1 &&& ~~~x2 &&& ~~~x3) := by cases g false true false false <;> simp
  have q12 : (if g false false true true then ~~~x0 &&& ~~~x1 &&& x2 &&& x3 else 0) = (if g false false true true then (1 : W) else 0) * (~~~x0 &&& ~~~x1 &&& x2 &&& x3) := by cases g false false true true <;> simp
  have q13 : (if g false false true false then ~~~x0 &&& ~~~x1 &&& x2 &&& ~~~x3 else 0) = (if g false false true false then (1 : W) else 0) * (~~~x0 &&& ~~~x1 &&& x2 &&& ~~~x3) := by cases g false false true false <;> simp
  have q14 : (if g false false false true then ~~~x0 &&& ~~~x1 &&& ~~~x2 &&& x3 else 0) = (if g false false false true then (1 : W) else 0) * (~~~x0 &&& ~~~x1 &&& ~~~x2 &&& x3) := by cases g false false false true <;> simp
  have q15 : (if g false false false false then ~~~x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 else 0) = (if g false false false false then (1 : W) else 0) * (~~~x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3) := by cases g false false false false <;> simp
  rw [q0, q1, q2, q3, q4, q5, q6, q7, q8, q9, q10, q11, q12, q13, q14, q15] at hf
  clear q0 q1 q2 q3 q4 q5 q6 q7 q8 q9 q10 q11 q12 q13 q14 q15 h
  generalize (if g true true true true then (1 : W) else 0) = u0 at *
  generalize (if g true true true false then (1 : W) else 0) = u1 at *
  generalize (if g true true false true then (1 : W) else 0) = u2 at *
  generalize (if g true true false false then (1 : W) else 0) = u3 at *
  generalize (if g true false true true then (1 : W) else 0) = u4 at *
  generalize (if g true false true false then (1 : W) else 0) = u5 at *
  generalize (if g true false false true then (1 : W) else 0) = u6 at *
  generalize (if g true false false false then (1 : W) else 0) = u7 at *
  generalize (if g false true true true then (1 : W) else 0) = u8 at *
  generalize (if g false true true false then (1 : W) else 0) = u9 at *
  generalize (if g false true false true then (1 : W) else 0) = u10 at *
  generalize (if g false true false false then (1 : W) else 0) = u11 at *
  generalize (if g false false true true then (1 : W) else 0) = u12 at *
  generalize (if g false false true false then (1 : W) else 0) = u13 at *
  generalize (if g false false false true then (1 : W) else 0) = u14 at *
  generalize (if g false false false false then (1 : W) else 0) = u15 at *
  generalize x0 &&& x1 &&& x2 &&& ~~~x3 = w1 at *
  generalize x0 &&& x1 &&& ~~~x2 &&& x3 = w2 at *
  generalize x0 &&& x1 &&& ~~~x2 &&& ~~~x3 = w3 at *
  generalize x0 &&& ~~~x1 &&& x2 &&& x3 = w4 at *
  generalize x0 &&& ~~~x1 &&& x2 &&& ~~~x3 = w5 at *
  generalize x0 &&& ~~~x1 &&& ~~~x2 &&& x3 = w6 at *
  generalize x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 = w7 at *
  generalize ~~~x0 &&& x1 &&& x2 &&& x3 = w8 at *
  generalize ~~~x0 &&& x1 &&& x2 &&& ~~~x3 = w9 at *
  generalize ~~~x0 &&& x1 &&& ~~~x2 &&& x3 = w10 at *
  generalize ~~~x0 &&& x1 &&& ~~~x2 &&& ~~~x3 = w11 at *
  generalize ~~~x0 &&& ~~~x1 &&& x2 &&& x3 = w12 at *
  generalize ~~~x0 &&& ~~~x1 &&& x2 &&& ~~~x3 = w13 at *
  generalize ~~~x0 &&& ~~~x1 &&& ~~~x2 &&& x3 = w14 at *
  generalize ~~~x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 = w15 at *
  generalize ha : x0 &&& x1 &&& x2 &&& x3 = w0 at *
  rw [hf]
  subst e0
  subst e1
  subst e2
  subst e3
  subst e4
  subst e5
  subst e6
  subst e7
  subst e8
  subst e9
  subst e10
  subst e11
  subst e12
  subst e13
  subst e14
  subst e15
  generalize x1 &&& x2 &&& x3 = z14 at *
  generalize x0 &&& x2 &&& x3 = z13 at *
  generalize x0 &&& x1 &&& x3 = z12 at *
  generalize x0 &&& x1 &&& x2 = z11 at *
  generalize x2 &&& x3 = z10 at *
  generalize x1 &&& x3 = z9 at *
  generalize x1 &&& x2 = z8 at *
  generalize x0 &&& x3 = z7 at *
  generalize x0 &&& x2 = z6 at *
  generalize x0 &&& x1 = z5 at *
  clear ha
  subst a5
  subst a6
  subst a7
  subst a8
  subst a9
  subst a10
  subst a11
  subst a12
  subst a13
  subst a14
  subst a1
  subst a2
  subst a3
  subst a4
  grind (ringSteps := 5000000) only
#print axioms cw4
