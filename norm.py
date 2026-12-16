"""Tougher target: published answers with trivial steps removed, then shortened by LLVM -O3 if that helps. Writes data/<set>.best (one cost per line)."""
import sys,subprocess,ex
from sumr import rdp
def simp(e):
    if e[0] in 'vc' and len(e)==2 and not isinstance(e[1],tuple): return e
    k=[simp(x) for x in e[1:]]; o=e[0]
    if o=='*':
        if k[0]==('c',1): return k[1]
        if k[1]==('c',1): return k[0]
    return (o,*k)
def out(e): return e[1] if e[0]=='v' else 'c%d'%e[1] if e[0]=='c' else e[0]+' '+' '.join(map(out,e[1:]))
for s in sys.argv[1:]:
    A=[simp(rdp(l.split())) for l in open(f'data/{s}.ans')]; open('dev/_n','w').write(''.join(out(a)+'\n' for a in A)); print(subprocess.run([sys.executable,'llvm.py','dev/_n','dev/_l'],capture_output=True,text=True).stdout.strip())
    B=[rdp(l.split()) for l in open('dev/_l')]; R=[rdp(l.split()) for l in open(f'data/{s}.ans')]; c=[min(ex.cost(a),ex.cost(b)) for a,b in zip(A,B)]; open(f'data/{s}.best','w').write(''.join(f'{x}\n' for x in c)); print(s,'published %.2f, tightened %.2f'%(sum(map(ex.cost,R))/len(R),sum(c)/len(c)))
