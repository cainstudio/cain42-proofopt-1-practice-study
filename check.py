"""check.py runs_dir set1 set2 : tests every answer against its source with Python integers, apart from the engine's own code, and recounts every cost.
Inputs: 150 mixes of edge values (0, 1, 2, -1, -2, the smallest and largest signed values, every single-bit value, 62, 63, 64) and 200 random 64-bit values. Failures go to runs_dir/FAILS.json and are scored as the unchanged source."""
import sys,json,glob,os,random
import ex; from sumr import rdp
d,S1,S2=sys.argv[1:4]; M=ex.M; L=[open(f'data/{s}.src').read().splitlines() for s in (S1,S2)]; r=random.Random(20261216)
E=[0,1,2,M,M-1,1<<63,(1<<63)-1,62,63,64]; V=[{f'v{i}':(1<<r.randrange(64) if r.random()<.35 else r.choice(E)) for i in range(8)} for _ in range(150)]+[{f'v{i}':r.getrandbits(64) for i in range(8)} for _ in range(200)]
V[0]={f'v{i}':0 for i in range(8)}; V[1]={f'v{i}':M for i in range(8)}; V[2]={f'v{i}':1<<63 for i in range(8)}
def val(e,v):
    m={}
    def g(x):
        if x[0]=='v': return v[x[1]]
        if x[0]=='c': return x[1]
        if x not in m:
            a=g(x[1]); b=g(x[2]) if len(x)>2 else 0; o=x[0]; m[x]=(a^M if o=='~' else -a if o=='n' else a+b if o=='+' else a-b if o=='-' else a*b if o=='*' else a&b if o=='&' else a|b if o=='|' else a^b)&M
        return m[x]
    return g(e)
def fold(e): # the engine multiplies two constants together while reading a source, so source costs are counted after that step
    if e[0] in 'vc': return e
    a=tuple(map(fold,e[1:])); return ('c',a[0][1]*a[1][1]&M) if e[0]=='*' and a[0][0]==a[1][0]=='c' else (e[0],*a)
src=[]; memo={}; fails={}; n=0; badcost=0
for s in L[0]+L[1]: e=rdp(s.split()); src.append((e,ex.cost(fold(e)),[val(e,v) for v in V]))
for f in sorted(glob.glob(d+'/*.tsv')):
    t=os.path.basename(f)[:-4]; off=len(L[0]) if t.split('.')[0] in('DIRECT2','DIRECTB2') else 0; R=open(f).read().splitlines(); assert len(R)==(len(L[0])+len(L[1]) if not t.startswith('DIRECT') else len(L[0]) if off==0 else len(L[1])),(t,len(R))
    for i,l in enumerate(R):
        q=l.split('\t'); k=(i+off,q[4]); n+=1
        if k not in memo: e=rdp(q[4].split()); memo[k]=(ex.cost(e),all(val(e,v)==w for v,w in zip(V,src[i+off][2])))
        c,ok=memo[k]; badcost+=(c!=int(q[1]))+(src[i+off][1]!=int(q[0]))
        if not ok: fails.setdefault(t,[]).append(i)
json.dump(fails,open(d+'/FAILS.json','w')); print(f'{n} answers ({len(memo)} different): {sum(map(len,fails.values()))} differ from their source on a tested input; {badcost} costs do not match'); print(fails)
