"""Library theorem cwN: a bitwise function = a constant combination of ANDs of inputs (and of -1). Built on bwN."""
import itertools
B=' '.join
def basis(n): return sorted((S for k in range(n+1) for S in itertools.combinations(range(n),k)),key=lambda S:(len(S),S))
def an(S,X): return ' &&& '.join(X[i] for i in S) if S else '18446744073709551615#64'
def T(n): return list(itertools.product((1,0),repeat=n))
def co(S,n): # coefficient of AND(S): sum over T inside S of (-1)^|S\T| g(T)
    return [((-1)**(len(S)-sum(t)),t) for t in T(n) if all(i in S for i in range(n) if t[i])]
def lib(n):
    X=[f'x{i}' for i in range(n)]; Ss=basis(n); g=lambda t:'g '+B('true' if b else 'false' for b in t)
    ite=lambda t:f'(if {g(t)} then (1 : W) else 0)'
    cf=lambda S,f:'0'+''.join((' + ' if s>0 else ' - ')+f(t) for s,t in co(S,n))
    o=f'theorem cw{n} (g : {"Bool → "*n}Bool) ({B(f"c{k}" for k in range(len(Ss)))} : W) (f {B(X)} : W) (h : ∀ i (hi : i < 64), f[i] = g {B(x+"[i]" for x in X)})\n  '+'\n  '.join(f'(e{k} : c{k} = {cf(S,ite)})' for k,S in enumerate(Ss))+' :\n  f = '+' + '.join(f'c{k} * ({an(S,X)})' for k,S in enumerate(Ss))+' := by\n'
    o+=f'  have hf := bw{n} g f {B(X)} h\n'
    for k,S in enumerate(Ss):
        gs='true' if not S else ' && '.join(f'b{i}' for i in S); pr='exact o1 i hi' if not S else 'simp only [BitVec.getElem_and]' if len(S)>1 else 'rfl'
        o+=f'  have a{k} := bw{n} (fun {B(f"b{i}" for i in range(n))} => {gs}) ({an(S,X)}) {B(X)} (by intro i hi; {pr})\n'
    o+='  simp only [Bool.and_true, Bool.true_and, Bool.and_false, Bool.false_and, Bool.false_eq_true, ite_true, ite_false, BitVec.add_zero, BitVec.zero_add] at '+B(f'a{k}' for k in range(len(Ss)))+'\n'
    ms=[' &&& '.join(x if b else f'~~~{x}' for x,b in zip(X,t)) for t in T(n)]
    for k,(t,m) in enumerate(zip(T(n),ms)): o+=f'  have q{k} : (if {g(t)} then {m} else 0) = {ite(t)} * ({m}) := by cases {g(t)} <;> simp\n'
    o+='  rw ['+', '.join(f'q{k}' for k in range(len(ms)))+'] at hf\n  clear '+B(f'q{k}' for k in range(len(ms)))+' h\n'
    o+=''.join(f'  generalize {ite(t)} = u{k} at *\n' for k,t in enumerate(T(n)))
    o+=''.join(f'  generalize {m} = w{k} at *\n' for k,m in enumerate(ms) if k>0 or n==1)+(f'  generalize ha : {ms[0]} = w0 at *\n' if n>1 else '')
    o+='  rw [hf]\n'+''.join(f'  subst e{k}\n' for k in range(len(Ss)))
    # name the ANDs, then replace them by their pieces
    for k,S in reversed(list(enumerate(Ss))):
        if 1<len(S)<n: o+=f'  generalize {an(S,X)} = z{k} at *\n'
    o+='  clear ha\n' if n>1 else ''
    for k,S in enumerate(Ss):
        if 1<len(S)<n: o+=f'  subst a{k}\n'
    o+='  rw [a0]\n' if 0 else ''
    for k,S in enumerate(Ss):
        if len(S)==1: o+=f'  subst a{k}\n' if n>1 else ''
    return o+'  grind (ringSteps := 5000000) only\n'+f'#print axioms cw{n}\n'
if __name__=='__main__':
    for n in range(1,6): open(f'leanlib/C{n}.lean','w').write(f'import P{n}\nset_option linter.all false\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n'+lib(n))
