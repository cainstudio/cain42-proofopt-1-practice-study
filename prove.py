"""Writes Lean 4 proofs that a source equals its answer for all 64-bit inputs, without a SAT solver: every bitwise part becomes a constant combination of ANDs of inputs (theorem cwN in lean/), and the rest is ring algebra (grind)."""
import os,re,itertools
from sumr import rdp
LEAN=os.environ.get('LEAN','lean')
def lt(e):
    if e[0]=='v' : return e[1].replace('v','x')
    if e[0]=='c': return f'{e[1]}#64'
    if e[0]=='~': return f'(~~~{lt(e[1])})'
    if e[0]=='n': return f'(-{lt(e[1])})'
    return f"({lt(e[1])} {dict(zip('+-*&|^',['+','-','*','&&&','|||','^^^']))[e[0]]} {lt(e[2])})"
import ex
from mkcw import basis,co
M=ex.M; BW='&|^'; OK={'propext','Classical.choice','Quot.sound'}; B=' '.join
def lib(n):
    X=[f'x{i}' for i in range(n)]; T=list(itertools.product((1,0),repeat=n))
    pc=lambda h,t:h+''.join(f' &&& {x}' if b else f' &&& ~~~{x}' for x,b in zip(X,t))
    mt=lambda t:pc('',t)[5:]
    g=lambda t:'g '+B('true' if b else 'false' for b in t)
    s=f'theorem bw{n} (g : {"Bool → "*n}Bool) (f {B(X)} : W) (h : ∀ i (hi : i < 64), f[i] = g {B(x+"[i]" for x in X)}) : f = '+' + '.join(f'(if {g(t)} then {mt(t)} else 0)' for t in T)+' := by\n'
    for k,t in enumerate(T):
        s+=f'  have p{k} : {pc("f",t)} = if {g(t)} then {mt(t)} else 0 := by\n    ext i hi; have hh := h i hi; cases hg : {g(t)} <;> simp only [ite_true, ite_false, Bool.false_eq_true, BitVec.getElem_and, BitVec.getElem_not, z0] <;> rw [hh] <;> '+' <;> '.join(f'cases {x}[i]' for x in X)+' <;> simp [hg]\n'
    pre=['f']
    for j,x in enumerate(X):
        for q in itertools.product((1,0),repeat=j):
            a=pc('f',q); s+=f'  have s{j}_{"".join(map(str,q))} := sx ({a}) {x}\n'
    s+='  rw ['+', '.join(f'← p{k}' for k in range(len(T)))+']\n  grind\n'
    return s
HEAD='''set_option linter.all false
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
'''
def bwc(e): return e[0]=='v' or e[0]=='c' and e[1] in (0,M) or e[0]=='~' and bwc(e[1]) or e[0] in BW and all(map(bwc,e[1:]))
def gen(name,A,R):
    vs=sorted(ex.vs(A)|ex.vs(R)); at=[]; nt=[]; parts=[]  # parts: maximal bitwise terms
    def atoms(e):
        if e[0]=='v' or e[0]=='c' and e[1] in (0,M): return
        if e[0]=='~' or e[0] in BW: [atoms(x) for x in e[1:]]
        elif e not in at: at.append(e)
    def isbw(e): return e[0]=='v' or e[0] in BW or e[0]=='~' and isbw(e[1])
    def walk(e):
        if e[0]=='c': return lt(e)
        if isbw(e):
            if e not in parts: parts.append(e); atoms(e)
            return f't{parts.index(e)}'
        if e[0]=='~':
            w=walk(e[1]); q=(lt(e),w,lt(e[1]))
            if q not in nt: nt.append(q)
            return f'u{nt.index(q)}'
        if e[0]=='n': return f'(-{walk(e[1])})'
        return f'({walk(e[1])} {e[0]} {walk(e[2])})'
    a,b=walk(A),walk(R)
    j=0; av=[]
    while j<len(at): av.append(walk(at[j])); j+=1
    V=[('v',v) for v in vs]+at; n=len(V)
    if n>5: return None
    ix={v:i for i,v in enumerate(V)}
    def gb(e):
        if e in ix: return f'b{ix[e]}'
        if e[0]=='c': return 'true' if e[1] else 'false'
        if e[0]=='~': return f'(!{gb(e[1])})'
        return f"({gb(e[1])} {dict(zip(BW,['&&','||','^^']))[e[0]]} {gb(e[2])})"
    def gv(e,t):
        if e in ix: return t[ix[e]]
        if e[0]=='c': return int(e[1]>0)
        if e[0]=='~': return 1-gv(e[1],t)
        x,y=gv(e[1],t),gv(e[2],t); return x&y if e[0]=='&' else x|y if e[0]=='|' else x^y
    Ss=basis(n); N=len(Ss)
    def cof(e): return [sum(sg*gv(e,t) for sg,t in co(S,n))&M for S in Ss]
    def su(e): return ' + '.join(f'{c}#64 * '+('18446744073709551615#64' if k==0 else f'm{k}') for k,c in enumerate(cof(e)))
    mt=['('+' &&& '.join('('+lt(V[i])+')' for i in S)+')' for S in Ss[1:]]
    ts=B(f't{i}' for i in range(len(parts))); ms=B(f'm{k}' for k in range(1,N)); us=B(f'u{i}' for i in range(len(nt)))
    av_k=[next(k for k,S in enumerate(Ss) if list(S)==[len(vs)+j]) for j in range(len(at))]
    o=f'theorem {name}k ({ts} {us} {ms} : W) '+B([f'(h{i} : t{i} = {su(e)})' for i,e in enumerate(parts)]+[f'(g{i} : u{i} = 18446744073709551615#64 - {q[1]})' for i,q in enumerate(nt)]+[f'(a{j} : m{av_k[j]} = {w})' for j,w in enumerate(av)])+f' : {a} = {b} := by\n  '+'; '.join([f'subst g{i}' for i in reversed(range(len(nt)))]+[f'subst h{i}' for i in range(len(parts))])+'\n  grind (ringSteps := 2000000) only\n'
    bl='fun '+B(f'b{i}' for i in range(n))+' => '; args=B(f'({lt(v)})' for v in V)
    sm='by intro i hi; simp only [BitVec.getElem_and, BitVec.getElem_or, BitVec.getElem_xor, BitVec.getElem_not, z1, o1]'
    o+=f'theorem {name} ({B(v.replace("v","x") for v in vs)} : W) : {lt(A)} = {lt(R)} := by\n'
    for i,e in enumerate(parts):
        o+=f'  have h{i} := cw{n} ({bl}{gb(e)}) {B(f"{c}#64" for c in cof(e))} ({lt(e)}) {args} ({sm if e[0]!="v" else "by intro i hi; rfl"}) '+B('(by decide)' for _ in Ss)+'\n'
    o+=f'  exact {name}k {B("("+lt(e)+")" for e in parts)} {B(f"({q[0]})" for q in nt)} {B(mt)} {B(f"h{i}" for i in range(len(parts)))} '+B(f'(nt ({q[2]}))' for q in nt)+' '+B('rfl' for _ in at)+'\n'
    return o+f'#print axioms {name}\n'
import random
_r=random.Random(7); VEC=[{f'v{i}':_r.getrandbits(64) if k%3 else _r.getrandbits(64)&_r.getrandbits(64) for i in range(8)} for k in range(10)]
def sig(e): return tuple(ex.ev(e,v)&M for v in VEC)
def prove(name,A,R):
    """Lean text proving A = R. Arithmetic parts inside bitwise ones that equal something simpler are proved equal to it first, innermost first."""
    vs=[('v',v) for v in sorted(ex.vs(A)|ex.vs(R))]; C=[('c',0),('c',M),('c',1)]+vs+[('~',v) for v in vs]+[('n',v) for v in vs]+[(o,v,('c',1)) for v in vs for o in '+-']+[(o,a,b) for i,a in enumerate(vs) for b in vs[i+1:] for o in '&|^+']+[('-',a,b) for a in vs for b in vs if a!=b]+[('~',(o,a,b)) for i,a in enumerate(vs) for b in vs[i+1:] for o in '&|^']+[('*',a,b) for i,a in enumerate(vs) for b in vs[i:]]
    P={}
    for c in C: P.setdefault(sig(c),c)
    out=[]; memo={}
    def go(e,inb):
        if (e,inb) in memo: return memo[e,inb]
        if e[0] in 'vc': return e
        bw=e[0] in BW or e[0]=='~'; f=(e[0],*(go(x,bw) for x in e[1:])); g=f
        if inb and f[0] not in BW and f[0]!='~' and f[0] not in 'vc':
            s=sig(f); c=P.setdefault(s,f)
            if c!=f and ex.cost(c)<=ex.cost(f): out.append((f,c)); g=c
        memo[e,inb]=g; return g
    A2=go(A,False); R2=go(R,False); s=''; seen=[]
    for f,c in out:
        if (f,c) in seen: continue
        seen.append((f,c)); q=gen(f'{name}_{len(seen)}',f,c)
        if q is None: return None
        s+=q.replace(f'#print axioms {name}_{len(seen)}\n','')
    q=gen(name+'m' if seen else name,A2,R2)
    if q is None: return None
    if not seen: return q
    X=B(v[1].replace('v','x') for v in vs); w=lambda e:B(v.replace('v','x') for v in sorted(ex.vs(e)))
    hs=''.join(f'  have e{i} := {name}_{i} {B(v.replace("v","x") for v in sorted(ex.vs(f)|ex.vs(c)))}\n' for i,(f,c) in enumerate(seen,1))
    L=', '.join(f'e{i}' for i in range(1,len(seen)+1))
    return s+q.replace(f'#print axioms {name}m\n','')+f'theorem {name} ({X} : W) : {lt(A)} = {lt(R)} := by\n{hs}  have z := {name}m {B(v.replace("v","x") for v in sorted(ex.vs(A2)|ex.vs(R2)))}\n  simp only [{L}]; first | exact z | (simp only [{L}] at z; exact z)\n#print axioms {name}\n'
