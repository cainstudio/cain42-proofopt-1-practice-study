import P5
set_option linter.all false
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem cw5 (g : Bool → Bool → Bool → Bool → Bool → Bool) (c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 c10 c11 c12 c13 c14 c15 c16 c17 c18 c19 c20 c21 c22 c23 c24 c25 c26 c27 c28 c29 c30 c31 : W) (f x0 x1 x2 x3 x4 : W) (h : ∀ i (hi : i < 64), f[i] = g x0[i] x1[i] x2[i] x3[i] x4[i])
  (e0 : c0 = 0 + (if g false false false false false then (1 : W) else 0))
  (e1 : c1 = 0 + (if g true false false false false then (1 : W) else 0) - (if g false false false false false then (1 : W) else 0))
  (e2 : c2 = 0 + (if g false true false false false then (1 : W) else 0) - (if g false false false false false then (1 : W) else 0))
  (e3 : c3 = 0 + (if g false false true false false then (1 : W) else 0) - (if g false false false false false then (1 : W) else 0))
  (e4 : c4 = 0 + (if g false false false true false then (1 : W) else 0) - (if g false false false false false then (1 : W) else 0))
  (e5 : c5 = 0 + (if g false false false false true then (1 : W) else 0) - (if g false false false false false then (1 : W) else 0))
  (e6 : c6 = 0 + (if g true true false false false then (1 : W) else 0) - (if g true false false false false then (1 : W) else 0) - (if g false true false false false then (1 : W) else 0) + (if g false false false false false then (1 : W) else 0))
  (e7 : c7 = 0 + (if g true false true false false then (1 : W) else 0) - (if g true false false false false then (1 : W) else 0) - (if g false false true false false then (1 : W) else 0) + (if g false false false false false then (1 : W) else 0))
  (e8 : c8 = 0 + (if g true false false true false then (1 : W) else 0) - (if g true false false false false then (1 : W) else 0) - (if g false false false true false then (1 : W) else 0) + (if g false false false false false then (1 : W) else 0))
  (e9 : c9 = 0 + (if g true false false false true then (1 : W) else 0) - (if g true false false false false then (1 : W) else 0) - (if g false false false false true then (1 : W) else 0) + (if g false false false false false then (1 : W) else 0))
  (e10 : c10 = 0 + (if g false true true false false then (1 : W) else 0) - (if g false true false false false then (1 : W) else 0) - (if g false false true false false then (1 : W) else 0) + (if g false false false false false then (1 : W) else 0))
  (e11 : c11 = 0 + (if g false true false true false then (1 : W) else 0) - (if g false true false false false then (1 : W) else 0) - (if g false false false true false then (1 : W) else 0) + (if g false false false false false then (1 : W) else 0))
  (e12 : c12 = 0 + (if g false true false false true then (1 : W) else 0) - (if g false true false false false then (1 : W) else 0) - (if g false false false false true then (1 : W) else 0) + (if g false false false false false then (1 : W) else 0))
  (e13 : c13 = 0 + (if g false false true true false then (1 : W) else 0) - (if g false false true false false then (1 : W) else 0) - (if g false false false true false then (1 : W) else 0) + (if g false false false false false then (1 : W) else 0))
  (e14 : c14 = 0 + (if g false false true false true then (1 : W) else 0) - (if g false false true false false then (1 : W) else 0) - (if g false false false false true then (1 : W) else 0) + (if g false false false false false then (1 : W) else 0))
  (e15 : c15 = 0 + (if g false false false true true then (1 : W) else 0) - (if g false false false true false then (1 : W) else 0) - (if g false false false false true then (1 : W) else 0) + (if g false false false false false then (1 : W) else 0))
  (e16 : c16 = 0 + (if g true true true false false then (1 : W) else 0) - (if g true true false false false then (1 : W) else 0) - (if g true false true false false then (1 : W) else 0) + (if g true false false false false then (1 : W) else 0) - (if g false true true false false then (1 : W) else 0) + (if g false true false false false then (1 : W) else 0) + (if g false false true false false then (1 : W) else 0) - (if g false false false false false then (1 : W) else 0))
  (e17 : c17 = 0 + (if g true true false true false then (1 : W) else 0) - (if g true true false false false then (1 : W) else 0) - (if g true false false true false then (1 : W) else 0) + (if g true false false false false then (1 : W) else 0) - (if g false true false true false then (1 : W) else 0) + (if g false true false false false then (1 : W) else 0) + (if g false false false true false then (1 : W) else 0) - (if g false false false false false then (1 : W) else 0))
  (e18 : c18 = 0 + (if g true true false false true then (1 : W) else 0) - (if g true true false false false then (1 : W) else 0) - (if g true false false false true then (1 : W) else 0) + (if g true false false false false then (1 : W) else 0) - (if g false true false false true then (1 : W) else 0) + (if g false true false false false then (1 : W) else 0) + (if g false false false false true then (1 : W) else 0) - (if g false false false false false then (1 : W) else 0))
  (e19 : c19 = 0 + (if g true false true true false then (1 : W) else 0) - (if g true false true false false then (1 : W) else 0) - (if g true false false true false then (1 : W) else 0) + (if g true false false false false then (1 : W) else 0) - (if g false false true true false then (1 : W) else 0) + (if g false false true false false then (1 : W) else 0) + (if g false false false true false then (1 : W) else 0) - (if g false false false false false then (1 : W) else 0))
  (e20 : c20 = 0 + (if g true false true false true then (1 : W) else 0) - (if g true false true false false then (1 : W) else 0) - (if g true false false false true then (1 : W) else 0) + (if g true false false false false then (1 : W) else 0) - (if g false false true false true then (1 : W) else 0) + (if g false false true false false then (1 : W) else 0) + (if g false false false false true then (1 : W) else 0) - (if g false false false false false then (1 : W) else 0))
  (e21 : c21 = 0 + (if g true false false true true then (1 : W) else 0) - (if g true false false true false then (1 : W) else 0) - (if g true false false false true then (1 : W) else 0) + (if g true false false false false then (1 : W) else 0) - (if g false false false true true then (1 : W) else 0) + (if g false false false true false then (1 : W) else 0) + (if g false false false false true then (1 : W) else 0) - (if g false false false false false then (1 : W) else 0))
  (e22 : c22 = 0 + (if g false true true true false then (1 : W) else 0) - (if g false true true false false then (1 : W) else 0) - (if g false true false true false then (1 : W) else 0) + (if g false true false false false then (1 : W) else 0) - (if g false false true true false then (1 : W) else 0) + (if g false false true false false then (1 : W) else 0) + (if g false false false true false then (1 : W) else 0) - (if g false false false false false then (1 : W) else 0))
  (e23 : c23 = 0 + (if g false true true false true then (1 : W) else 0) - (if g false true true false false then (1 : W) else 0) - (if g false true false false true then (1 : W) else 0) + (if g false true false false false then (1 : W) else 0) - (if g false false true false true then (1 : W) else 0) + (if g false false true false false then (1 : W) else 0) + (if g false false false false true then (1 : W) else 0) - (if g false false false false false then (1 : W) else 0))
  (e24 : c24 = 0 + (if g false true false true true then (1 : W) else 0) - (if g false true false true false then (1 : W) else 0) - (if g false true false false true then (1 : W) else 0) + (if g false true false false false then (1 : W) else 0) - (if g false false false true true then (1 : W) else 0) + (if g false false false true false then (1 : W) else 0) + (if g false false false false true then (1 : W) else 0) - (if g false false false false false then (1 : W) else 0))
  (e25 : c25 = 0 + (if g false false true true true then (1 : W) else 0) - (if g false false true true false then (1 : W) else 0) - (if g false false true false true then (1 : W) else 0) + (if g false false true false false then (1 : W) else 0) - (if g false false false true true then (1 : W) else 0) + (if g false false false true false then (1 : W) else 0) + (if g false false false false true then (1 : W) else 0) - (if g false false false false false then (1 : W) else 0))
  (e26 : c26 = 0 + (if g true true true true false then (1 : W) else 0) - (if g true true true false false then (1 : W) else 0) - (if g true true false true false then (1 : W) else 0) + (if g true true false false false then (1 : W) else 0) - (if g true false true true false then (1 : W) else 0) + (if g true false true false false then (1 : W) else 0) + (if g true false false true false then (1 : W) else 0) - (if g true false false false false then (1 : W) else 0) - (if g false true true true false then (1 : W) else 0) + (if g false true true false false then (1 : W) else 0) + (if g false true false true false then (1 : W) else 0) - (if g false true false false false then (1 : W) else 0) + (if g false false true true false then (1 : W) else 0) - (if g false false true false false then (1 : W) else 0) - (if g false false false true false then (1 : W) else 0) + (if g false false false false false then (1 : W) else 0))
  (e27 : c27 = 0 + (if g true true true false true then (1 : W) else 0) - (if g true true true false false then (1 : W) else 0) - (if g true true false false true then (1 : W) else 0) + (if g true true false false false then (1 : W) else 0) - (if g true false true false true then (1 : W) else 0) + (if g true false true false false then (1 : W) else 0) + (if g true false false false true then (1 : W) else 0) - (if g true false false false false then (1 : W) else 0) - (if g false true true false true then (1 : W) else 0) + (if g false true true false false then (1 : W) else 0) + (if g false true false false true then (1 : W) else 0) - (if g false true false false false then (1 : W) else 0) + (if g false false true false true then (1 : W) else 0) - (if g false false true false false then (1 : W) else 0) - (if g false false false false true then (1 : W) else 0) + (if g false false false false false then (1 : W) else 0))
  (e28 : c28 = 0 + (if g true true false true true then (1 : W) else 0) - (if g true true false true false then (1 : W) else 0) - (if g true true false false true then (1 : W) else 0) + (if g true true false false false then (1 : W) else 0) - (if g true false false true true then (1 : W) else 0) + (if g true false false true false then (1 : W) else 0) + (if g true false false false true then (1 : W) else 0) - (if g true false false false false then (1 : W) else 0) - (if g false true false true true then (1 : W) else 0) + (if g false true false true false then (1 : W) else 0) + (if g false true false false true then (1 : W) else 0) - (if g false true false false false then (1 : W) else 0) + (if g false false false true true then (1 : W) else 0) - (if g false false false true false then (1 : W) else 0) - (if g false false false false true then (1 : W) else 0) + (if g false false false false false then (1 : W) else 0))
  (e29 : c29 = 0 + (if g true false true true true then (1 : W) else 0) - (if g true false true true false then (1 : W) else 0) - (if g true false true false true then (1 : W) else 0) + (if g true false true false false then (1 : W) else 0) - (if g true false false true true then (1 : W) else 0) + (if g true false false true false then (1 : W) else 0) + (if g true false false false true then (1 : W) else 0) - (if g true false false false false then (1 : W) else 0) - (if g false false true true true then (1 : W) else 0) + (if g false false true true false then (1 : W) else 0) + (if g false false true false true then (1 : W) else 0) - (if g false false true false false then (1 : W) else 0) + (if g false false false true true then (1 : W) else 0) - (if g false false false true false then (1 : W) else 0) - (if g false false false false true then (1 : W) else 0) + (if g false false false false false then (1 : W) else 0))
  (e30 : c30 = 0 + (if g false true true true true then (1 : W) else 0) - (if g false true true true false then (1 : W) else 0) - (if g false true true false true then (1 : W) else 0) + (if g false true true false false then (1 : W) else 0) - (if g false true false true true then (1 : W) else 0) + (if g false true false true false then (1 : W) else 0) + (if g false true false false true then (1 : W) else 0) - (if g false true false false false then (1 : W) else 0) - (if g false false true true true then (1 : W) else 0) + (if g false false true true false then (1 : W) else 0) + (if g false false true false true then (1 : W) else 0) - (if g false false true false false then (1 : W) else 0) + (if g false false false true true then (1 : W) else 0) - (if g false false false true false then (1 : W) else 0) - (if g false false false false true then (1 : W) else 0) + (if g false false false false false then (1 : W) else 0))
  (e31 : c31 = 0 + (if g true true true true true then (1 : W) else 0) - (if g true true true true false then (1 : W) else 0) - (if g true true true false true then (1 : W) else 0) + (if g true true true false false then (1 : W) else 0) - (if g true true false true true then (1 : W) else 0) + (if g true true false true false then (1 : W) else 0) + (if g true true false false true then (1 : W) else 0) - (if g true true false false false then (1 : W) else 0) - (if g true false true true true then (1 : W) else 0) + (if g true false true true false then (1 : W) else 0) + (if g true false true false true then (1 : W) else 0) - (if g true false true false false then (1 : W) else 0) + (if g true false false true true then (1 : W) else 0) - (if g true false false true false then (1 : W) else 0) - (if g true false false false true then (1 : W) else 0) + (if g true false false false false then (1 : W) else 0) - (if g false true true true true then (1 : W) else 0) + (if g false true true true false then (1 : W) else 0) + (if g false true true false true then (1 : W) else 0) - (if g false true true false false then (1 : W) else 0) + (if g false true false true true then (1 : W) else 0) - (if g false true false true false then (1 : W) else 0) - (if g false true false false true then (1 : W) else 0) + (if g false true false false false then (1 : W) else 0) + (if g false false true true true then (1 : W) else 0) - (if g false false true true false then (1 : W) else 0) - (if g false false true false true then (1 : W) else 0) + (if g false false true false false then (1 : W) else 0) - (if g false false false true true then (1 : W) else 0) + (if g false false false true false then (1 : W) else 0) + (if g false false false false true then (1 : W) else 0) - (if g false false false false false then (1 : W) else 0)) :
  f = c0 * (18446744073709551615#64) + c1 * (x0) + c2 * (x1) + c3 * (x2) + c4 * (x3) + c5 * (x4) + c6 * (x0 &&& x1) + c7 * (x0 &&& x2) + c8 * (x0 &&& x3) + c9 * (x0 &&& x4) + c10 * (x1 &&& x2) + c11 * (x1 &&& x3) + c12 * (x1 &&& x4) + c13 * (x2 &&& x3) + c14 * (x2 &&& x4) + c15 * (x3 &&& x4) + c16 * (x0 &&& x1 &&& x2) + c17 * (x0 &&& x1 &&& x3) + c18 * (x0 &&& x1 &&& x4) + c19 * (x0 &&& x2 &&& x3) + c20 * (x0 &&& x2 &&& x4) + c21 * (x0 &&& x3 &&& x4) + c22 * (x1 &&& x2 &&& x3) + c23 * (x1 &&& x2 &&& x4) + c24 * (x1 &&& x3 &&& x4) + c25 * (x2 &&& x3 &&& x4) + c26 * (x0 &&& x1 &&& x2 &&& x3) + c27 * (x0 &&& x1 &&& x2 &&& x4) + c28 * (x0 &&& x1 &&& x3 &&& x4) + c29 * (x0 &&& x2 &&& x3 &&& x4) + c30 * (x1 &&& x2 &&& x3 &&& x4) + c31 * (x0 &&& x1 &&& x2 &&& x3 &&& x4) := by
  have hf := bw5 g f x0 x1 x2 x3 x4 h
  have a0 := bw5 (fun b0 b1 b2 b3 b4 => true) (18446744073709551615#64) x0 x1 x2 x3 x4 (by intro i hi; exact o1 i hi)
  have a1 := bw5 (fun b0 b1 b2 b3 b4 => b0) (x0) x0 x1 x2 x3 x4 (by intro i hi; rfl)
  have a2 := bw5 (fun b0 b1 b2 b3 b4 => b1) (x1) x0 x1 x2 x3 x4 (by intro i hi; rfl)
  have a3 := bw5 (fun b0 b1 b2 b3 b4 => b2) (x2) x0 x1 x2 x3 x4 (by intro i hi; rfl)
  have a4 := bw5 (fun b0 b1 b2 b3 b4 => b3) (x3) x0 x1 x2 x3 x4 (by intro i hi; rfl)
  have a5 := bw5 (fun b0 b1 b2 b3 b4 => b4) (x4) x0 x1 x2 x3 x4 (by intro i hi; rfl)
  have a6 := bw5 (fun b0 b1 b2 b3 b4 => b0 && b1) (x0 &&& x1) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  have a7 := bw5 (fun b0 b1 b2 b3 b4 => b0 && b2) (x0 &&& x2) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  have a8 := bw5 (fun b0 b1 b2 b3 b4 => b0 && b3) (x0 &&& x3) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  have a9 := bw5 (fun b0 b1 b2 b3 b4 => b0 && b4) (x0 &&& x4) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  have a10 := bw5 (fun b0 b1 b2 b3 b4 => b1 && b2) (x1 &&& x2) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  have a11 := bw5 (fun b0 b1 b2 b3 b4 => b1 && b3) (x1 &&& x3) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  have a12 := bw5 (fun b0 b1 b2 b3 b4 => b1 && b4) (x1 &&& x4) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  have a13 := bw5 (fun b0 b1 b2 b3 b4 => b2 && b3) (x2 &&& x3) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  have a14 := bw5 (fun b0 b1 b2 b3 b4 => b2 && b4) (x2 &&& x4) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  have a15 := bw5 (fun b0 b1 b2 b3 b4 => b3 && b4) (x3 &&& x4) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  have a16 := bw5 (fun b0 b1 b2 b3 b4 => b0 && b1 && b2) (x0 &&& x1 &&& x2) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  have a17 := bw5 (fun b0 b1 b2 b3 b4 => b0 && b1 && b3) (x0 &&& x1 &&& x3) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  have a18 := bw5 (fun b0 b1 b2 b3 b4 => b0 && b1 && b4) (x0 &&& x1 &&& x4) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  have a19 := bw5 (fun b0 b1 b2 b3 b4 => b0 && b2 && b3) (x0 &&& x2 &&& x3) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  have a20 := bw5 (fun b0 b1 b2 b3 b4 => b0 && b2 && b4) (x0 &&& x2 &&& x4) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  have a21 := bw5 (fun b0 b1 b2 b3 b4 => b0 && b3 && b4) (x0 &&& x3 &&& x4) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  have a22 := bw5 (fun b0 b1 b2 b3 b4 => b1 && b2 && b3) (x1 &&& x2 &&& x3) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  have a23 := bw5 (fun b0 b1 b2 b3 b4 => b1 && b2 && b4) (x1 &&& x2 &&& x4) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  have a24 := bw5 (fun b0 b1 b2 b3 b4 => b1 && b3 && b4) (x1 &&& x3 &&& x4) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  have a25 := bw5 (fun b0 b1 b2 b3 b4 => b2 && b3 && b4) (x2 &&& x3 &&& x4) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  have a26 := bw5 (fun b0 b1 b2 b3 b4 => b0 && b1 && b2 && b3) (x0 &&& x1 &&& x2 &&& x3) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  have a27 := bw5 (fun b0 b1 b2 b3 b4 => b0 && b1 && b2 && b4) (x0 &&& x1 &&& x2 &&& x4) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  have a28 := bw5 (fun b0 b1 b2 b3 b4 => b0 && b1 && b3 && b4) (x0 &&& x1 &&& x3 &&& x4) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  have a29 := bw5 (fun b0 b1 b2 b3 b4 => b0 && b2 && b3 && b4) (x0 &&& x2 &&& x3 &&& x4) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  have a30 := bw5 (fun b0 b1 b2 b3 b4 => b1 && b2 && b3 && b4) (x1 &&& x2 &&& x3 &&& x4) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  have a31 := bw5 (fun b0 b1 b2 b3 b4 => b0 && b1 && b2 && b3 && b4) (x0 &&& x1 &&& x2 &&& x3 &&& x4) x0 x1 x2 x3 x4 (by intro i hi; simp only [BitVec.getElem_and])
  simp only [Bool.and_true, Bool.true_and, Bool.and_false, Bool.false_and, Bool.false_eq_true, ite_true, ite_false, BitVec.add_zero, BitVec.zero_add] at a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14 a15 a16 a17 a18 a19 a20 a21 a22 a23 a24 a25 a26 a27 a28 a29 a30 a31
  have q0 : (if g true true true true true then x0 &&& x1 &&& x2 &&& x3 &&& x4 else 0) = (if g true true true true true then (1 : W) else 0) * (x0 &&& x1 &&& x2 &&& x3 &&& x4) := by cases g true true true true true <;> simp
  have q1 : (if g true true true true false then x0 &&& x1 &&& x2 &&& x3 &&& ~~~x4 else 0) = (if g true true true true false then (1 : W) else 0) * (x0 &&& x1 &&& x2 &&& x3 &&& ~~~x4) := by cases g true true true true false <;> simp
  have q2 : (if g true true true false true then x0 &&& x1 &&& x2 &&& ~~~x3 &&& x4 else 0) = (if g true true true false true then (1 : W) else 0) * (x0 &&& x1 &&& x2 &&& ~~~x3 &&& x4) := by cases g true true true false true <;> simp
  have q3 : (if g true true true false false then x0 &&& x1 &&& x2 &&& ~~~x3 &&& ~~~x4 else 0) = (if g true true true false false then (1 : W) else 0) * (x0 &&& x1 &&& x2 &&& ~~~x3 &&& ~~~x4) := by cases g true true true false false <;> simp
  have q4 : (if g true true false true true then x0 &&& x1 &&& ~~~x2 &&& x3 &&& x4 else 0) = (if g true true false true true then (1 : W) else 0) * (x0 &&& x1 &&& ~~~x2 &&& x3 &&& x4) := by cases g true true false true true <;> simp
  have q5 : (if g true true false true false then x0 &&& x1 &&& ~~~x2 &&& x3 &&& ~~~x4 else 0) = (if g true true false true false then (1 : W) else 0) * (x0 &&& x1 &&& ~~~x2 &&& x3 &&& ~~~x4) := by cases g true true false true false <;> simp
  have q6 : (if g true true false false true then x0 &&& x1 &&& ~~~x2 &&& ~~~x3 &&& x4 else 0) = (if g true true false false true then (1 : W) else 0) * (x0 &&& x1 &&& ~~~x2 &&& ~~~x3 &&& x4) := by cases g true true false false true <;> simp
  have q7 : (if g true true false false false then x0 &&& x1 &&& ~~~x2 &&& ~~~x3 &&& ~~~x4 else 0) = (if g true true false false false then (1 : W) else 0) * (x0 &&& x1 &&& ~~~x2 &&& ~~~x3 &&& ~~~x4) := by cases g true true false false false <;> simp
  have q8 : (if g true false true true true then x0 &&& ~~~x1 &&& x2 &&& x3 &&& x4 else 0) = (if g true false true true true then (1 : W) else 0) * (x0 &&& ~~~x1 &&& x2 &&& x3 &&& x4) := by cases g true false true true true <;> simp
  have q9 : (if g true false true true false then x0 &&& ~~~x1 &&& x2 &&& x3 &&& ~~~x4 else 0) = (if g true false true true false then (1 : W) else 0) * (x0 &&& ~~~x1 &&& x2 &&& x3 &&& ~~~x4) := by cases g true false true true false <;> simp
  have q10 : (if g true false true false true then x0 &&& ~~~x1 &&& x2 &&& ~~~x3 &&& x4 else 0) = (if g true false true false true then (1 : W) else 0) * (x0 &&& ~~~x1 &&& x2 &&& ~~~x3 &&& x4) := by cases g true false true false true <;> simp
  have q11 : (if g true false true false false then x0 &&& ~~~x1 &&& x2 &&& ~~~x3 &&& ~~~x4 else 0) = (if g true false true false false then (1 : W) else 0) * (x0 &&& ~~~x1 &&& x2 &&& ~~~x3 &&& ~~~x4) := by cases g true false true false false <;> simp
  have q12 : (if g true false false true true then x0 &&& ~~~x1 &&& ~~~x2 &&& x3 &&& x4 else 0) = (if g true false false true true then (1 : W) else 0) * (x0 &&& ~~~x1 &&& ~~~x2 &&& x3 &&& x4) := by cases g true false false true true <;> simp
  have q13 : (if g true false false true false then x0 &&& ~~~x1 &&& ~~~x2 &&& x3 &&& ~~~x4 else 0) = (if g true false false true false then (1 : W) else 0) * (x0 &&& ~~~x1 &&& ~~~x2 &&& x3 &&& ~~~x4) := by cases g true false false true false <;> simp
  have q14 : (if g true false false false true then x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 &&& x4 else 0) = (if g true false false false true then (1 : W) else 0) * (x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 &&& x4) := by cases g true false false false true <;> simp
  have q15 : (if g true false false false false then x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 &&& ~~~x4 else 0) = (if g true false false false false then (1 : W) else 0) * (x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 &&& ~~~x4) := by cases g true false false false false <;> simp
  have q16 : (if g false true true true true then ~~~x0 &&& x1 &&& x2 &&& x3 &&& x4 else 0) = (if g false true true true true then (1 : W) else 0) * (~~~x0 &&& x1 &&& x2 &&& x3 &&& x4) := by cases g false true true true true <;> simp
  have q17 : (if g false true true true false then ~~~x0 &&& x1 &&& x2 &&& x3 &&& ~~~x4 else 0) = (if g false true true true false then (1 : W) else 0) * (~~~x0 &&& x1 &&& x2 &&& x3 &&& ~~~x4) := by cases g false true true true false <;> simp
  have q18 : (if g false true true false true then ~~~x0 &&& x1 &&& x2 &&& ~~~x3 &&& x4 else 0) = (if g false true true false true then (1 : W) else 0) * (~~~x0 &&& x1 &&& x2 &&& ~~~x3 &&& x4) := by cases g false true true false true <;> simp
  have q19 : (if g false true true false false then ~~~x0 &&& x1 &&& x2 &&& ~~~x3 &&& ~~~x4 else 0) = (if g false true true false false then (1 : W) else 0) * (~~~x0 &&& x1 &&& x2 &&& ~~~x3 &&& ~~~x4) := by cases g false true true false false <;> simp
  have q20 : (if g false true false true true then ~~~x0 &&& x1 &&& ~~~x2 &&& x3 &&& x4 else 0) = (if g false true false true true then (1 : W) else 0) * (~~~x0 &&& x1 &&& ~~~x2 &&& x3 &&& x4) := by cases g false true false true true <;> simp
  have q21 : (if g false true false true false then ~~~x0 &&& x1 &&& ~~~x2 &&& x3 &&& ~~~x4 else 0) = (if g false true false true false then (1 : W) else 0) * (~~~x0 &&& x1 &&& ~~~x2 &&& x3 &&& ~~~x4) := by cases g false true false true false <;> simp
  have q22 : (if g false true false false true then ~~~x0 &&& x1 &&& ~~~x2 &&& ~~~x3 &&& x4 else 0) = (if g false true false false true then (1 : W) else 0) * (~~~x0 &&& x1 &&& ~~~x2 &&& ~~~x3 &&& x4) := by cases g false true false false true <;> simp
  have q23 : (if g false true false false false then ~~~x0 &&& x1 &&& ~~~x2 &&& ~~~x3 &&& ~~~x4 else 0) = (if g false true false false false then (1 : W) else 0) * (~~~x0 &&& x1 &&& ~~~x2 &&& ~~~x3 &&& ~~~x4) := by cases g false true false false false <;> simp
  have q24 : (if g false false true true true then ~~~x0 &&& ~~~x1 &&& x2 &&& x3 &&& x4 else 0) = (if g false false true true true then (1 : W) else 0) * (~~~x0 &&& ~~~x1 &&& x2 &&& x3 &&& x4) := by cases g false false true true true <;> simp
  have q25 : (if g false false true true false then ~~~x0 &&& ~~~x1 &&& x2 &&& x3 &&& ~~~x4 else 0) = (if g false false true true false then (1 : W) else 0) * (~~~x0 &&& ~~~x1 &&& x2 &&& x3 &&& ~~~x4) := by cases g false false true true false <;> simp
  have q26 : (if g false false true false true then ~~~x0 &&& ~~~x1 &&& x2 &&& ~~~x3 &&& x4 else 0) = (if g false false true false true then (1 : W) else 0) * (~~~x0 &&& ~~~x1 &&& x2 &&& ~~~x3 &&& x4) := by cases g false false true false true <;> simp
  have q27 : (if g false false true false false then ~~~x0 &&& ~~~x1 &&& x2 &&& ~~~x3 &&& ~~~x4 else 0) = (if g false false true false false then (1 : W) else 0) * (~~~x0 &&& ~~~x1 &&& x2 &&& ~~~x3 &&& ~~~x4) := by cases g false false true false false <;> simp
  have q28 : (if g false false false true true then ~~~x0 &&& ~~~x1 &&& ~~~x2 &&& x3 &&& x4 else 0) = (if g false false false true true then (1 : W) else 0) * (~~~x0 &&& ~~~x1 &&& ~~~x2 &&& x3 &&& x4) := by cases g false false false true true <;> simp
  have q29 : (if g false false false true false then ~~~x0 &&& ~~~x1 &&& ~~~x2 &&& x3 &&& ~~~x4 else 0) = (if g false false false true false then (1 : W) else 0) * (~~~x0 &&& ~~~x1 &&& ~~~x2 &&& x3 &&& ~~~x4) := by cases g false false false true false <;> simp
  have q30 : (if g false false false false true then ~~~x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 &&& x4 else 0) = (if g false false false false true then (1 : W) else 0) * (~~~x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 &&& x4) := by cases g false false false false true <;> simp
  have q31 : (if g false false false false false then ~~~x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 &&& ~~~x4 else 0) = (if g false false false false false then (1 : W) else 0) * (~~~x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 &&& ~~~x4) := by cases g false false false false false <;> simp
  rw [q0, q1, q2, q3, q4, q5, q6, q7, q8, q9, q10, q11, q12, q13, q14, q15, q16, q17, q18, q19, q20, q21, q22, q23, q24, q25, q26, q27, q28, q29, q30, q31] at hf
  clear q0 q1 q2 q3 q4 q5 q6 q7 q8 q9 q10 q11 q12 q13 q14 q15 q16 q17 q18 q19 q20 q21 q22 q23 q24 q25 q26 q27 q28 q29 q30 q31 h
  generalize (if g true true true true true then (1 : W) else 0) = u0 at *
  generalize (if g true true true true false then (1 : W) else 0) = u1 at *
  generalize (if g true true true false true then (1 : W) else 0) = u2 at *
  generalize (if g true true true false false then (1 : W) else 0) = u3 at *
  generalize (if g true true false true true then (1 : W) else 0) = u4 at *
  generalize (if g true true false true false then (1 : W) else 0) = u5 at *
  generalize (if g true true false false true then (1 : W) else 0) = u6 at *
  generalize (if g true true false false false then (1 : W) else 0) = u7 at *
  generalize (if g true false true true true then (1 : W) else 0) = u8 at *
  generalize (if g true false true true false then (1 : W) else 0) = u9 at *
  generalize (if g true false true false true then (1 : W) else 0) = u10 at *
  generalize (if g true false true false false then (1 : W) else 0) = u11 at *
  generalize (if g true false false true true then (1 : W) else 0) = u12 at *
  generalize (if g true false false true false then (1 : W) else 0) = u13 at *
  generalize (if g true false false false true then (1 : W) else 0) = u14 at *
  generalize (if g true false false false false then (1 : W) else 0) = u15 at *
  generalize (if g false true true true true then (1 : W) else 0) = u16 at *
  generalize (if g false true true true false then (1 : W) else 0) = u17 at *
  generalize (if g false true true false true then (1 : W) else 0) = u18 at *
  generalize (if g false true true false false then (1 : W) else 0) = u19 at *
  generalize (if g false true false true true then (1 : W) else 0) = u20 at *
  generalize (if g false true false true false then (1 : W) else 0) = u21 at *
  generalize (if g false true false false true then (1 : W) else 0) = u22 at *
  generalize (if g false true false false false then (1 : W) else 0) = u23 at *
  generalize (if g false false true true true then (1 : W) else 0) = u24 at *
  generalize (if g false false true true false then (1 : W) else 0) = u25 at *
  generalize (if g false false true false true then (1 : W) else 0) = u26 at *
  generalize (if g false false true false false then (1 : W) else 0) = u27 at *
  generalize (if g false false false true true then (1 : W) else 0) = u28 at *
  generalize (if g false false false true false then (1 : W) else 0) = u29 at *
  generalize (if g false false false false true then (1 : W) else 0) = u30 at *
  generalize (if g false false false false false then (1 : W) else 0) = u31 at *
  generalize x0 &&& x1 &&& x2 &&& x3 &&& ~~~x4 = w1 at *
  generalize x0 &&& x1 &&& x2 &&& ~~~x3 &&& x4 = w2 at *
  generalize x0 &&& x1 &&& x2 &&& ~~~x3 &&& ~~~x4 = w3 at *
  generalize x0 &&& x1 &&& ~~~x2 &&& x3 &&& x4 = w4 at *
  generalize x0 &&& x1 &&& ~~~x2 &&& x3 &&& ~~~x4 = w5 at *
  generalize x0 &&& x1 &&& ~~~x2 &&& ~~~x3 &&& x4 = w6 at *
  generalize x0 &&& x1 &&& ~~~x2 &&& ~~~x3 &&& ~~~x4 = w7 at *
  generalize x0 &&& ~~~x1 &&& x2 &&& x3 &&& x4 = w8 at *
  generalize x0 &&& ~~~x1 &&& x2 &&& x3 &&& ~~~x4 = w9 at *
  generalize x0 &&& ~~~x1 &&& x2 &&& ~~~x3 &&& x4 = w10 at *
  generalize x0 &&& ~~~x1 &&& x2 &&& ~~~x3 &&& ~~~x4 = w11 at *
  generalize x0 &&& ~~~x1 &&& ~~~x2 &&& x3 &&& x4 = w12 at *
  generalize x0 &&& ~~~x1 &&& ~~~x2 &&& x3 &&& ~~~x4 = w13 at *
  generalize x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 &&& x4 = w14 at *
  generalize x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 &&& ~~~x4 = w15 at *
  generalize ~~~x0 &&& x1 &&& x2 &&& x3 &&& x4 = w16 at *
  generalize ~~~x0 &&& x1 &&& x2 &&& x3 &&& ~~~x4 = w17 at *
  generalize ~~~x0 &&& x1 &&& x2 &&& ~~~x3 &&& x4 = w18 at *
  generalize ~~~x0 &&& x1 &&& x2 &&& ~~~x3 &&& ~~~x4 = w19 at *
  generalize ~~~x0 &&& x1 &&& ~~~x2 &&& x3 &&& x4 = w20 at *
  generalize ~~~x0 &&& x1 &&& ~~~x2 &&& x3 &&& ~~~x4 = w21 at *
  generalize ~~~x0 &&& x1 &&& ~~~x2 &&& ~~~x3 &&& x4 = w22 at *
  generalize ~~~x0 &&& x1 &&& ~~~x2 &&& ~~~x3 &&& ~~~x4 = w23 at *
  generalize ~~~x0 &&& ~~~x1 &&& x2 &&& x3 &&& x4 = w24 at *
  generalize ~~~x0 &&& ~~~x1 &&& x2 &&& x3 &&& ~~~x4 = w25 at *
  generalize ~~~x0 &&& ~~~x1 &&& x2 &&& ~~~x3 &&& x4 = w26 at *
  generalize ~~~x0 &&& ~~~x1 &&& x2 &&& ~~~x3 &&& ~~~x4 = w27 at *
  generalize ~~~x0 &&& ~~~x1 &&& ~~~x2 &&& x3 &&& x4 = w28 at *
  generalize ~~~x0 &&& ~~~x1 &&& ~~~x2 &&& x3 &&& ~~~x4 = w29 at *
  generalize ~~~x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 &&& x4 = w30 at *
  generalize ~~~x0 &&& ~~~x1 &&& ~~~x2 &&& ~~~x3 &&& ~~~x4 = w31 at *
  generalize ha : x0 &&& x1 &&& x2 &&& x3 &&& x4 = w0 at *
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
  subst e16
  subst e17
  subst e18
  subst e19
  subst e20
  subst e21
  subst e22
  subst e23
  subst e24
  subst e25
  subst e26
  subst e27
  subst e28
  subst e29
  subst e30
  subst e31
  generalize x1 &&& x2 &&& x3 &&& x4 = z30 at *
  generalize x0 &&& x2 &&& x3 &&& x4 = z29 at *
  generalize x0 &&& x1 &&& x3 &&& x4 = z28 at *
  generalize x0 &&& x1 &&& x2 &&& x4 = z27 at *
  generalize x0 &&& x1 &&& x2 &&& x3 = z26 at *
  generalize x2 &&& x3 &&& x4 = z25 at *
  generalize x1 &&& x3 &&& x4 = z24 at *
  generalize x1 &&& x2 &&& x4 = z23 at *
  generalize x1 &&& x2 &&& x3 = z22 at *
  generalize x0 &&& x3 &&& x4 = z21 at *
  generalize x0 &&& x2 &&& x4 = z20 at *
  generalize x0 &&& x2 &&& x3 = z19 at *
  generalize x0 &&& x1 &&& x4 = z18 at *
  generalize x0 &&& x1 &&& x3 = z17 at *
  generalize x0 &&& x1 &&& x2 = z16 at *
  generalize x3 &&& x4 = z15 at *
  generalize x2 &&& x4 = z14 at *
  generalize x2 &&& x3 = z13 at *
  generalize x1 &&& x4 = z12 at *
  generalize x1 &&& x3 = z11 at *
  generalize x1 &&& x2 = z10 at *
  generalize x0 &&& x4 = z9 at *
  generalize x0 &&& x3 = z8 at *
  generalize x0 &&& x2 = z7 at *
  generalize x0 &&& x1 = z6 at *
  clear ha
  subst a6
  subst a7
  subst a8
  subst a9
  subst a10
  subst a11
  subst a12
  subst a13
  subst a14
  subst a15
  subst a16
  subst a17
  subst a18
  subst a19
  subst a20
  subst a21
  subst a22
  subst a23
  subst a24
  subst a25
  subst a26
  subst a27
  subst a28
  subst a29
  subst a30
  subst a1
  subst a2
  subst a3
  subst a4
  subst a5
  grind (ringSteps := 5000000) only
#print axioms cw5
