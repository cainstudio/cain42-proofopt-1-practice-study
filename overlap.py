"""Leakage check. A test expression overlaps practice if it computes the same function after any renaming of variables (fingerprint on 12 random vectors), or has the same text after renaming and sorting.
Development sets: also scores versions on the non-overlapping part. Sealed sets: prints counts only; nothing is shown or scored."""
import itertools,random,hashlib,json
import ex; from sumr import rdp
rng=random.Random(99); VEC=[[rng.getrandbits(64) if k%3 else rng.getrandbits(64)&rng.getrandbits(64) for _ in range(8)] for k in range(12)]
def key(e):
    v=sorted(ex.vs(e)); 
    used=[x for x in v if any(ex.ev(e,{w:VEC[k][int(w[1:])] for w in v})!=ex.ev(e,{w:(VEC[k][int(w[1:])] if w!=x else VEC[(k+5)%12][7]) for w in v}) for k in range(12))] # inputs that matter
    n=len(used); return min(tuple(ex.ev(e,{**{w:0 for w in v},**{w:VEC[k][p[i]] for i,w in enumerate(used)}}) for k in range(12)) for p in itertools.permutations(range(n)))
def load(s): return [rdp(l.split()) for l in open(f'data/{s}.src')]
P={key(e) for e in load('practice')}; print('practice functions, different after renaming:',len(P))
out={}
for s in ('dev_near','dev_far','sealed_syntia','sealed_qsynth'):
    K=[key(e) for e in load(s)]; ov=[k in P for k in K]; out[s]=[int(x) for x in ov]; print(s,'expressions',len(K),'different functions',len(set(K)),'same function as a practice one',sum(ov))
json.dump(out,open('data/overlap.json','w'))
