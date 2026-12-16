import P3
set_option linter.all false
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem cw3 (g : Bool → Bool → Bool → Bool) (c0 c1 c2 c3 c4 c5 c6 c7 : W) (f x0 x1 x2 : W) (h : ∀ i (hi : i < 64), f[i] = g x0[i] x1[i] x2[i])
  (e0 : c0 = 0 + (if g false false false then (1 : W) else 0))
  (e1 : c1 = 0 + (if g true false false then (1 : W) else 0) - (if g false false false then (1 : W) else 0))
  (e2 : c2 = 0 + (if g false true false then (1 : W) else 0) - (if g false false false then (1 : W) else 0))
  (e3 : c3 = 0 + (if g false false true then (1 : W) else 0) - (if g false false false then (1 : W) else 0))
  (e4 : c4 = 0 + (if g true true false then (1 : W) else 0) - (if g true false false then (1 : W) else 0) - (if g false true false then (1 : W) else 0) + (if g false false false then (1 : W) else 0))
  (e5 : c5 = 0 + (if g true false true then (1 : W) else 0) - (if g true false false then (1 : W) else 0) - (if g false false true then (1 : W) else 0) + (if g false false false then (1 : W) else 0))
  (e6 : c6 = 0 + (if g false true true then (1 : W) else 0) - (if g false true false then (1 : W) else 0) - (if g false false true then (1 : W) else 0) + (if g false false false then (1 : W) else 0))
  (e7 : c7 = 0 + (if g true true true then (1 : W) else 0) - (if g true true false then (1 : W) else 0) - (if g true false true then (1 : W) else 0) + (if g true false false then (1 : W) else 0) - (if g false true true then (1 : W) else 0) + (if g false true false then (1 : W) else 0) + (if g false false true then (1 : W) else 0) - (if g false false false then (1 : W) else 0)) :
  f = c0 * (18446744073709551615#64) + c1 * (x0) + c2 * (x1) + c3 * (x2) + c4 * (x0 &&& x1) + c5 * (x0 &&& x2) + c6 * (x1 &&& x2) + c7 * (x0 &&& x1 &&& x2) := by
  have hf := bw3 g f x0 x1 x2 h
  have a0 := bw3 (fun b0 b1 b2 => true) (18446744073709551615#64) x0 x1 x2 (by intro i hi; exact o1 i hi)
  have a1 := bw3 (fun b0 b1 b2 => b0) (x0) x0 x1 x2 (by intro i hi; rfl)
  have a2 := bw3 (fun b0 b1 b2 => b1) (x1) x0 x1 x2 (by intro i hi; rfl)
  have a3 := bw3 (fun b0 b1 b2 => b2) (x2) x0 x1 x2 (by intro i hi; rfl)
  have a4 := bw3 (fun b0 b1 b2 => b0 && b1) (x0 &&& x1) x0 x1 x2 (by intro i hi; simp only [BitVec.getElem_and])
  have a5 := bw3 (fun b0 b1 b2 => b0 && b2) (x0 &&& x2) x0 x1 x2 (by intro i hi; simp only [BitVec.getElem_and])
  have a6 := bw3 (fun b0 b1 b2 => b1 && b2) (x1 &&& x2) x0 x1 x2 (by intro i hi; simp only [BitVec.getElem_and])
  have a7 := bw3 (fun b0 b1 b2 => b0 && b1 && b2) (x0 &&& x1 &&& x2) x0 x1 x2 (by intro i hi; simp only [BitVec.getElem_and])
  simp only [Bool.and_true, Bool.true_and, Bool.and_false, Bool.false_and, Bool.false_eq_true, ite_true, ite_false, BitVec.add_zero, BitVec.zero_add] at a0 a1 a2 a3 a4 a5 a6 a7
  have q0 : (if g true true true then x0 &&& x1 &&& x2 else 0) = (if g true true true then (1 : W) else 0) * (x0 &&& x1 &&& x2) := by cases g true true true <;> simp
  have q1 : (if g true true false then x0 &&& x1 &&& ~~~x2 else 0) = (if g true true false then (1 : W) else 0) * (x0 &&& x1 &&& ~~~x2) := by cases g true true false <;> simp
  have q2 : (if g true false true then x0 &&& ~~~x1 &&& x2 else 0) = (if g true false true then (1 : W) else 0) * (x0 &&& ~~~x1 &&& x2) := by cases g true false true <;> simp
  have q3 : (if g true false false then x0 &&& ~~~x1 &&& ~~~x2 else 0) = (if g true false false then (1 : W) else 0) * (x0 &&& ~~~x1 &&& ~~~x2) := by cases g true false false <;> simp
  have q4 : (if g false true true then ~~~x0 &&& x1 &&& x2 else 0) = (if g false true true then (1 : W) else 0) * (~~~x0 &&& x1 &&& x2) := by cases g false true true <;> simp
  have q5 : (if g false true false then ~~~x0 &&& x1 &&& ~~~x2 else 0) = (if g false true false then (1 : W) else 0) * (~~~x0 &&& x1 &&& ~~~x2) := by cases g false true false <;> simp
  have q6 : (if g false false true then ~~~x0 &&& ~~~x1 &&& x2 else 0) = (if g false false true then (1 : W) else 0) * (~~~x0 &&& ~~~x1 &&& x2) := by cases g false false true <;> simp
  have q7 : (if g false false false then ~~~x0 &&& ~~~x1 &&& ~~~x2 else 0) = (if g false false false then (1 : W) else 0) * (~~~x0 &&& ~~~x1 &&& ~~~x2) := by cases g false false false <;> simp
  rw [q0, q1, q2, q3, q4, q5, q6, q7] at hf
  clear q0 q1 q2 q3 q4 q5 q6 q7 h
  generalize (if g true true true then (1 : W) else 0) = u0 at *
  generalize (if g true true false then (1 : W) else 0) = u1 at *
  generalize (if g true false true then (1 : W) else 0) = u2 at *
  generalize (if g true false false then (1 : W) else 0) = u3 at *
  generalize (if g false true true then (1 : W) else 0) = u4 at *
  generalize (if g false true false then (1 : W) else 0) = u5 at *
  generalize (if g false false true then (1 : W) else 0) = u6 at *
  generalize (if g false false false then (1 : W) else 0) = u7 at *
  generalize x0 &&& x1 &&& ~~~x2 = w1 at *
  generalize x0 &&& ~~~x1 &&& x2 = w2 at *
  generalize x0 &&& ~~~x1 &&& ~~~x2 = w3 at *
  generalize ~~~x0 &&& x1 &&& x2 = w4 at *
  generalize ~~~x0 &&& x1 &&& ~~~x2 = w5 at *
  generalize ~~~x0 &&& ~~~x1 &&& x2 = w6 at *
  generalize ~~~x0 &&& ~~~x1 &&& ~~~x2 = w7 at *
  generalize ha : x0 &&& x1 &&& x2 = w0 at *
  rw [hf]
  subst e0
  subst e1
  subst e2
  subst e3
  subst e4
  subst e5
  subst e6
  subst e7
  generalize x1 &&& x2 = z6 at *
  generalize x0 &&& x2 = z5 at *
  generalize x0 &&& x1 = z4 at *
  clear ha
  subst a4
  subst a5
  subst a6
  subst a1
  subst a2
  subst a3
  grind (ringSteps := 5000000) only
#print axioms cw3
