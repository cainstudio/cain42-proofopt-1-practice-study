"""Independent blind rescore of PROOFOPT-1. Uses none of the study's code. usage: rescore.py RUNS DATA [--dev]
Written 16 Dec 2026 before the sealed runs finished. Differences from the study: own parser, evaluator, cost counter, inputs, function grouping and statistics."""
import sys,os,json,random,collections,itertools,re,hashlib
M=(1<<64)-1
def parse(text):                      # prefix form -> hash-consed node table; returns (nodes, root). Equal subtrees share one node.
    tok=text.split(); pos=0; nodes=[]; ix={}
    def node(t):
        if t not in ix: ix[t]=len(nodes); nodes.append(t)
        return ix[t]
    out=[]                            # parse right to left with a stack, so deep expressions need no recursion
    for t in reversed(tok):
        if t in '+-*&|^' and len(t)==1: a=out.pop(); b=out.pop(); out.append(node((t,a,b)))
        elif t in('~','n'): out.append(node((t,out.pop())))
        elif re.fullmatch(r'v\d+',t): out.append(node(('v',int(t[1:]))))
        elif re.fullmatch(r'c-?\d+',t): out.append(node(('c',int(t[1:])&M)))
        else: raise ValueError(t)
    assert len(out)==1; return nodes,out[0]
def cost(p,fold=False):               # different operator nodes reachable from the root
    nodes,root=p
    if fold:                          # the engine multiplies constant*constant while reading a source
        new=[];ix={};mp=[]
        for t in nodes:
            u=(t[0],*(mp[x] for x in t[1:])) if t[0] not in 'vc' else t
            if u[0]=='*' and new[u[1]][0]=='c'==new[u[2]][0]: u=('c',new[u[1]][1]*new[u[2]][1]&M)
            if u not in ix: ix[u]=len(new); new.append(u)
            mp.append(ix[u])
        nodes,root=new,mp[root]
    seen=set();st=[root]
    while st:
        x=st.pop()
        if x in seen: continue
        seen.add(x); t=nodes[x]
        if t[0] not in 'vc': st+=t[1:]
    return sum(nodes[x][0] not in 'vc' for x in seen)
def run(p,X):                         # X: {var: [values]} ; children always precede parents in the table
    nodes,root=p; n=len(next(iter(X.values()))); V=[]
    for t in nodes:
        o=t[0]
        if o=='v': V.append(X[t[1]]);continue
        if o=='c': V.append([t[1]]*n);continue
        a=V[t[1]]
        if o=='~': r=[x^M for x in a]
        elif o=='n': r=[-x&M for x in a]
        else:
            b=V[t[2]]
            r=[(x+y)&M for x,y in zip(a,b)] if o=='+' else [(x-y)&M for x,y in zip(a,b)] if o=='-' else [x*y&M for x,y in zip(a,b)] if o=='*' else [x&y for x,y in zip(a,b)] if o=='&' else [x|y for x,y in zip(a,b)] if o=='|' else [x^y for x,y in zip(a,b)]
        V.append(r)
    return V[root]
rg=random.Random('cain42 proofopt rescore 70bf43'); NV=8
EDGE=[0,1,2,3,M,M-1,M-2,1<<63,(1<<63)-1,(1<<63)+1,(1<<62),62,63,64,65,0x5555555555555555,0xAAAAAAAAAAAAAAAA,0xFFFFFFFF,1<<32]
def vec(k):
    if k<len(EDGE): return [EDGE[k]]*NV
    if k<260: return [rg.choice(EDGE) if rg.random()<.6 else 1<<rg.randrange(64) for _ in range(NV)]
    if k<360: return [rg.getrandbits(64)&rg.getrandbits(64)&rg.getrandbits(64) if rg.random()<.5 else rg.getrandbits(6) for _ in range(NV)]
    return [rg.getrandbits(64) for _ in range(NV)]
Q=[vec(k) for k in range(700)]; X={i:[q[i] for q in Q] for i in range(NV)}
def lines(f): return open(f).read().splitlines()
def canon(p):                         # the function, up to renaming variables (for grouping)
    FV=[[int.from_bytes(hashlib.sha256(f'{k},{i}'.encode()).digest()[:8],'big') for k in range(10)] for i in range(NV)]
    used=sorted({t[1] for t in p[0] if t[0]=='v'}); base=run(p,{i:FV[i] for i in range(NV)}); real=[]
    for v in used:
        Y={i:FV[i] for i in range(NV)}; Y[v]=[x*3+1&M for x in FV[v]]
        if run(p,Y)!=base: real.append(v)
    best=None
    for pm in itertools.permutations(range(len(real))):
        Y={i:[0]*10 for i in range(NV)}
        for j,v in zip(pm,real): Y[v]=FV[j]
        r=tuple(run(p,Y)); best=r if best is None or r<best else best
    return best
def main():
    runs,data=sys.argv[1:3]; dev='--dev' in sys.argv; sets=['dev_near','dev_far'] if dev else ['sealed_qsynth','sealed_syntia']
    S={s:[parse(l) for l in lines(f'{data}/{s}.src')] for s in sets}; T={s:[run(p,X) for p in S[s]] for s in sets}; C={s:[cost(p,True) for p in S[s]] for s in sets}
    prac={canon(parse(l)) for l in lines(f'{data}/practice.src')}; K={s:[canon(p) for p in S[s]] for s in sets}; new={s:[i for i,k in enumerate(K[s]) if k not in prac] for s in sets}
    F=json.load(open(f'{data}/functions.json'))
    for s in sets:
        mine=[int(i not in set(new[s])) for i in range(len(S[s]))]; his=[int(o) for _,o in F[s]]; g=lambda L:sorted(sorted(v) for v in L.values())
        a=collections.defaultdict(list);b=collections.defaultdict(list); [a[k].append(i) for i,k in enumerate(K[s])]; [b[f].append(i) for i,(f,_) in enumerate(F[s])]
        print(s,len(S[s]),'expressions,',len(new[s]),'new,',len({K[s][i] for i in new[s]}),'different new functions | overlap flags agree',mine==his,'| grouping agrees',g(a)==g(b))
    best={s:[int(x) for x in lines(f'{data}/{s}.best')] for s in sets}; pub={s:[cost(parse(l)) for l in lines(f'{data}/{s}.ans')] for s in sets}
    for s in sets: print(s,'target never above the published cost:',all(x<=y for x,y in zip(best[s],pub[s])),'| published answers that differ from their source:',sum(run(parse(l),X)!=t for l,t in zip(lines(f'{data}/{s}.ans'),T[s])))
    memo={};bad=[];cb=cs=tot=0; D={}; used=collections.defaultdict(list)
    files=sorted(os.listdir(runs)) 
    for f in files:
        if dev: m=re.fullmatch(r'n(\d+)\.(\w+)\.(dev_near|dev_far)',f); t=m and (m[2],int(m[1]),[m[3]])
        else: m=re.fullmatch(r'(\w+?)([12]?)\.(\d+)\.tsv',f) if f.startswith('DIRECT') else re.fullmatch(r'(\w+)()\.(\d+)\.tsv',f); t=m and (m[1],int(m[3]),[sets[int(m[2])-1]] if m[2] else sets)
        if not t: continue
        arm,seed,ss=t; R=[l.split('\t') for l in lines(f'{runs}/{f}')]; assert len(R)==sum(len(S[s]) for s in ss),(f,len(R)); o=0
        for s in ss:
            col=[]
            for i in range(len(S[s])):
                r=R[o+i]; ans=r[4]; k=(s,i,ans); tot+=1
                if k not in memo: p=parse(ans); memo[k]=(cost(p),run(p,X)==T[s][i])
                c,ok=memo[k]; cb+=c!=int(r[1]); cs+=C[s][i]!=int(r[0])
                if not ok: bad.append((f,s,i))
                col.append((c if ok else C[s][i])); used[arm,s].append(int(r[3]))
            D[arm,seed,s]=col; o+=len(S[s])
    print(f'{tot} answers, {len(memo)} different; {len(bad)} differ from their source on my {len(Q)} inputs; answer costs that disagree {cb}; source costs that disagree {cs}'); print('differ:',bad[:40])
    arms=sorted({a for a,_,_ in D}); seeds=lambda a,s:{x for b,x,y in D if b==a and y==s}
    for s in sets:
        print('\n'+s,'new functions: % matched | mean cost | mean operations used per expression')
        for a in arms:
            z=sorted(seeds(a,s)); print(f"  {a:11s} seeds {len(z):2d}  {100*sum(D[a,x,s][i]<=best[s][i] for x in z for i in new[s])/len(z)/len(new[s]):6.2f}  {sum(D[a,x,s][i] for x in z for i in new[s])/len(z)/len(new[s]):6.2f}  {sum(used[a,s])/len(used[a,s]):9.0f}")
    import numpy as np; G=np.random.default_rng(700043)
    def test(a,b,target):
        s=sets[0]; z=sorted(seeds(a,s)&seeds(b,s)); g=collections.defaultdict(list)
        for i in new[s]: g[K[s][i]].append(100*sum((D[a,x,s][i]<=target[i])-(D[b,x,s][i]<=target[i]) for x in z)/len(z))
        t=np.array([sum(v) for v in g.values()],float); w=np.array([len(v) for v in g.values()],float); n=len(t); q=G.integers(0,n,(20000,n)); bs=t[q].sum(1)/w[q].sum(1); lo,hi=np.percentile(bs,[2.5,97.5]); nz=t[abs(t)>1e-9]
        h=0
        for _ in range(10): h+=int((abs((G.integers(0,2,(10000,len(nz)))*2-1)@nz)>=abs(t.sum())-1e-6).sum())
        return dict(m=t.sum()/w.sum(),lo=lo,hi=hi,p=(h+1)/100001,seeds=len(z),up=sum(sum((D[a,x,s][i]<=target[i])-(D[b,x,s][i]<=target[i]) for i in new[s])>0 for x in z))
    PL=[('T1','G5','ENUM'),('T2','G5','DIRECT'),('T3','G5','SAMEBOOK'),('T4','G5','COUNTS'),('T5','G5','G3'),('T6','SMALL','DIRECTB')]
    if dev: PL=[('x1','G5','DIRECTOWN'),('x2','G5','READALL'),('x3','G5','SAMEBOOK')]
    for nm,tg in (('PLANNED (tightened target)',best[sets[0]]),('sensitivity: published answers as they are',pub[sets[0]])):
        R=[(t,a,b,test(a,b,tg)) for t,a,b in PL]; run_=0
        for j,r in enumerate(sorted(R,key=lambda r:r[3]['p'])): run_=max(run_,min(1,(len(R)-j)*r[3]['p'])); r[3]['holm']=run_
        print('\n'+nm)
        for t,a,b,r in R: print(f"  {t} {a} - {b}: {r['m']:+.2f} [{r['lo']:+.2f}, {r['hi']:+.2f}] Holm p {r['holm']:.2g} seeds up {r['up']}/{r['seeds']} =>",'SUPPORTED' if r['m']>=3 and r['lo']>0 and r['holm']<.05 else 'NOT SUPPORTED, gain of 3 ruled out' if r['hi']<3 else 'NOT SUPPORTED, undecided')
        if not dev: r=test('SMALL','SMALLENUM',tg); print(f"  reading rule for T6, SMALL - SMALLENUM: {r['m']:+.2f} [{r['lo']:+.2f}, {r['hi']:+.2f}] => 'practice was repaid' allowed only if T6 supported:",bool(r['lo']>0))
if __name__=='__main__': main()
