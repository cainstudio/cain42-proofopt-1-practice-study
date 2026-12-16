import P2
set_option linter.all false
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem cw2 (g : Bool → Bool → Bool) (c0 c1 c2 c3 : W) (f x0 x1 : W) (h : ∀ i (hi : i < 64), f[i] = g x0[i] x1[i])
  (e0 : c0 = 0 + (if g false false then (1 : W) else 0))
  (e1 : c1 = 0 + (if g true false then (1 : W) else 0) - (if g false false then (1 : W) else 0))
  (e2 : c2 = 0 + (if g false true then (1 : W) else 0) - (if g false false then (1 : W) else 0))
  (e3 : c3 = 0 + (if g true true then (1 : W) else 0) - (if g true false then (1 : W) else 0) - (if g false true then (1 : W) else 0) + (if g false false then (1 : W) else 0)) :
  f = c0 * (18446744073709551615#64) + c1 * (x0) + c2 * (x1) + c3 * (x0 &&& x1) := by
  have hf := bw2 g f x0 x1 h
  have a0 := bw2 (fun b0 b1 => true) (18446744073709551615#64) x0 x1 (by intro i hi; exact o1 i hi)
  have a1 := bw2 (fun b0 b1 => b0) (x0) x0 x1 (by intro i hi; rfl)
  have a2 := bw2 (fun b0 b1 => b1) (x1) x0 x1 (by intro i hi; rfl)
  have a3 := bw2 (fun b0 b1 => b0 && b1) (x0 &&& x1) x0 x1 (by intro i hi; simp only [BitVec.getElem_and])
  simp only [Bool.and_true, Bool.true_and, Bool.and_false, Bool.false_and, Bool.false_eq_true, ite_true, ite_false, BitVec.add_zero, BitVec.zero_add] at a0 a1 a2 a3
  have q0 : (if g true true then x0 &&& x1 else 0) = (if g true true then (1 : W) else 0) * (x0 &&& x1) := by cases g true true <;> simp
  have q1 : (if g true false then x0 &&& ~~~x1 else 0) = (if g true false then (1 : W) else 0) * (x0 &&& ~~~x1) := by cases g true false <;> simp
  have q2 : (if g false true then ~~~x0 &&& x1 else 0) = (if g false true then (1 : W) else 0) * (~~~x0 &&& x1) := by cases g false true <;> simp
  have q3 : (if g false false then ~~~x0 &&& ~~~x1 else 0) = (if g false false then (1 : W) else 0) * (~~~x0 &&& ~~~x1) := by cases g false false <;> simp
  rw [q0, q1, q2, q3] at hf
  clear q0 q1 q2 q3 h
  generalize (if g true true then (1 : W) else 0) = u0 at *
  generalize (if g true false then (1 : W) else 0) = u1 at *
  generalize (if g false true then (1 : W) else 0) = u2 at *
  generalize (if g false false then (1 : W) else 0) = u3 at *
  generalize x0 &&& ~~~x1 = w1 at *
  generalize ~~~x0 &&& x1 = w2 at *
  generalize ~~~x0 &&& ~~~x1 = w3 at *
  generalize ha : x0 &&& x1 = w0 at *
  rw [hf]
  subst e0
  subst e1
  subst e2
  subst e3
  clear ha
  subst a1
  subst a2
  grind (ringSteps := 5000000) only
#print axioms cw2
