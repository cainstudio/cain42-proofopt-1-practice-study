import P1
set_option linter.all false
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem cw1 (g : Bool → Bool) (c0 c1 : W) (f x0 : W) (h : ∀ i (hi : i < 64), f[i] = g x0[i])
  (e0 : c0 = 0 + (if g false then (1 : W) else 0))
  (e1 : c1 = 0 + (if g true then (1 : W) else 0) - (if g false then (1 : W) else 0)) :
  f = c0 * (18446744073709551615#64) + c1 * (x0) := by
  have hf := bw1 g f x0 h
  have a0 := bw1 (fun b0 => true) (18446744073709551615#64) x0 (by intro i hi; exact o1 i hi)
  have a1 := bw1 (fun b0 => b0) (x0) x0 (by intro i hi; rfl)
  simp only [Bool.and_true, Bool.true_and, Bool.and_false, Bool.false_and, Bool.false_eq_true, ite_true, ite_false, BitVec.add_zero, BitVec.zero_add] at a0 a1
  have q0 : (if g true then x0 else 0) = (if g true then (1 : W) else 0) * (x0) := by cases g true <;> simp
  have q1 : (if g false then ~~~x0 else 0) = (if g false then (1 : W) else 0) * (~~~x0) := by cases g false <;> simp
  rw [q0, q1] at hf
  clear q0 q1 h
  generalize (if g true then (1 : W) else 0) = u0 at *
  generalize (if g false then (1 : W) else 0) = u1 at *
  generalize x0 = w0 at *
  generalize ~~~x0 = w1 at *
  rw [hf]
  subst e0
  subst e1
  grind (ringSteps := 5000000) only
#print axioms cw1
