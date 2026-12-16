"""Planned analysis. usage: analyze.py runs_dir set1 set2 seeds...   set1 carries the planned tests (new functions only)."""
import sys,json,random,itertools,re
d,S1,S2=sys.argv[1:4]; seeds=sys.argv[4:]; F=json.load(open('data/functions.json')); sets=[S1,S2]; N=[len(F[s]) for s in sets]
best={s:[int(x) for x in open(f'data/{s}.best')] for s in sets}
FAIL=json.load(open(d+'/FAILS.json')) # written by check.py; these answers are scored as their source
def rows(t):
    try: R=[l.rstrip('\n').split('\t') for l in open(f'{d}/{t}.tsv')]
    except FileNotFoundError: return None
    b=set(FAIL.get(t,[])); return [(int(r[0]),int(r[0]) if i in b else int(r[1]),int(r[2]) if i not in b else 0,int(r[3])) for i,r in enumerate(R)]
def get(arm,s,k):
    if arm in('DIRECT','DIRECTB'): R=rows(f'{arm}{k+1}.{s}')
    else:
        R=rows(f'{arm}.{s}'); R=R and R[sum(N[:k]):sum(N[:k+1])]
    if R is not None: assert len(R)==N[k],(arm,s,len(R),N[k])
    return R
A=['G0','SMALL','SMALLENUM','G1','G3','G5','SAMEBOOK','READALL','FROZEN','ENUM','COUNTS','DIRECT','DIRECTB','HAND','PLAIN']
D={(a,k):{s:r for s in seeds if (r:=get(a,s,k))} for a in A for k in (0,1)}
for k in (0,1):
    s=sets[k]; new=[i for i,(_,o) in enumerate(F[s]) if not o]; print(f'\n{s}: {N[k]} expressions, {len(new)} on new functions ({len({F[s][i][0] for i in new})} different)'); print('version      seeds  new: matches%  ops left | all: matches%  ops left  shorter%  bad')
    for a in A:
        Q=D[a,k]
        if not Q: continue
        f=lambda I,g:sum(g(R[i],best[s][i]) for R in Q.values() for i in I)/len(I)/len(Q); al=range(N[k])
        print(f'{a:12} {len(Q):4}  {100*f(new,lambda r,b:r[1]<=b):10.1f} {f(new,lambda r,b:r[1]):10.2f} | {100*f(al,lambda r,b:r[1]<=b):10.1f} {f(al,lambda r,b:r[1]):10.2f} {100*f(al,lambda r,b:r[1]<b):8.1f} {sum(r[2]!=1 for R in Q.values() for r in R):4}')
def compare(a,b,k,measure,only_new=True):
    s=sets[k]; sd=[x for x in seeds if x in D[a,k] and x in D[b,k]]; I=[i for i,(_,o) in enumerate(F[s]) if not(only_new and o)]
    g=(lambda r,z:100*(r[1]<=z)) if measure=='match' else (lambda r,z:-r[1]); c={}
    for i in I: c.setdefault(F[s][i][0],[]).append(sum(g(D[a,k][x][i],best[s][i])-g(D[b,k][x][i],best[s][i]) for x in sd)/len(sd))
    T=[(sum(v),len(v)) for v in c.values()]; n=len(I); m=sum(t for t,_ in T)/n; R=random.Random(42); B=[]
    for _ in range(10000):
        q=[T[R.randrange(len(T))] for _ in T]; B.append(sum(t for t,_ in q)/sum(w for _,w in q))
    B.sort(); nz=[t for t,_ in T if abs(t)>1e-12]; hit=0; M=20000
    for _ in range(M): hit+=abs(sum(t if R.random()<.5 else -t for t in nz))>=abs(m*n)-1e-9
    sdif=[sum(g(D[a,k][x][i],best[s][i])-g(D[b,k][x][i],best[s][i]) for i in I)/n for x in sd]; e=[abs(sum(p*q for p,q in zip(sdif,sg)))>=abs(sum(sdif))-1e-9 for sg in itertools.product((1,-1),repeat=len(sd))] if len(sd)<=16 else [1]
    return dict(m=m,lo=B[250],hi=B[9749],p=(hit+1)/(M+1),up=sum(t>0 for t in nz),down=sum(t<0 for t in nz),funcs=len(T),seed_up=sum(x>0 for x in sdif),seeds=len(sd),seed_p=sum(e)/len(e))
PL=[('T1','G5','ENUM'),('T2','G5','DIRECT'),('T3','G5','SAMEBOOK'),('T4','G5','COUNTS'),('T5','G5','G3'),('T6','SMALL','DIRECTB')]; R=[(t,a,b,compare(a,b,0,'match')) for t,a,b in PL]
o=sorted(range(6),key=lambda i:R[i][3]['p']); run=0
for j,i in enumerate(o): run=max(run,min(1,(6-j)*R[i][3]['p'])); R[i][3]['holm']=run
print(f'\nPLANNED TESTS, {S1}, new functions, share matching the tightened published answer (points; interval and p over functions)')
for t,a,b,r in R:
    v='SUPPORTED' if r['m']>=3 and r['lo']>0 and r['holm']<.05 else 'NOT SUPPORTED, gain of 3 points ruled out' if r['hi']<3 else 'NOT SUPPORTED, undecided'
    print(f"{t} {a} - {b}: {r['m']:+.2f} [{r['lo']:+.2f}, {r['hi']:+.2f}] functions {r['up']} up {r['down']} down of {r['funcs']}, Holm p {r['holm']:.2g}; seeds {r['seed_up']} of {r['seeds']} up, exact p {r['seed_p']:.2g} => {v}")
print('\nSECONDARY, no verdicts (points matched; operations saved, + is better)')
for k,nw in((0,True),(0,False),(1,True),(1,False)):
    for a,b in [(a,b) for _,a,b in PL]+[('SMALL','SMALLENUM'),('G5','READALL'),('G5','FROZEN'),('G5','G1'),('G5','HAND'),('G5','PLAIN'),('G5','G0')]:
        if not D[a,k] or not D[b,k]: continue
        x,y=compare(a,b,k,'match',nw),compare(a,b,k,'ops',nw); print(f"{sets[k]} {'new' if nw else 'all'} {a} - {b}: match {x['m']:+.2f} [{x['lo']:+.2f}, {x['hi']:+.2f}]; ops {y['m']:+.2f} [{y['lo']:+.2f}, {y['hi']:+.2f}]")

# work and CPU time actually used, and break-even points
def use(t):
    try: e=open(f'{d}/{t}.err').read()
    except FileNotFoundError: return None
    w=re.search(r'practice work (\d+), test work (\d+)',e); c=re.search(r'cpu start \S+ practice (\S+) test (\S+)',e); m=re.search(r'peak memory (\d+) kB',e)
    return [int(w[1]),int(w[2]),float(c[1]),float(c[2]),int(m[1])/1024 if m else 0] if w and c else None
def total(a,s):
    q=[use(f'{a}{k}.{s}') for k in (1,2)] if a in('DIRECT','DIRECTB') else [use(f'{a}.{s}')]
    return None if None in q else [sum(x[i] for x in q) for i in range(4)]+[max(x[4] for x in q)]
print('\nWORK USED, mean over seeds, both sets together\nversion     practice operations  operations per task  practice CPU s  CPU ms per task  peak memory MB'); U={}
for a in A:
    q=[u for s in seeds if (u:=total(a,s))]
    if q: x=U[a]=[sum(u[i] for u in q)/len(q) for i in range(5)]; print(f'{a:10} {x[0]:20.0f} {x[1]/sum(N):20.0f} {x[2]:15.2f} {1000*x[3]/sum(N):16.2f} {x[4]:15.0f}')
if 'SMALL' in U and 'DIRECTB' in U:
    f=lambda p,n:f'{p/n:.1f} tasks' if n>0 else 'never'; a,b=U['SMALL'],U['DIRECTB']
    print('BREAK-EVEN, SMALL against DIRECTB: allowance 15 tasks | operations used',f(a[0],(b[1]-a[1])/sum(N)),'| CPU time',f(a[2],(b[3]-a[3])/sum(N)))
    if D['SMALL',0] and D['SMALLENUM',0]:
        t6=next(r for t,_,_,r in R if t=='T6'); ok=t6['m']>=3 and t6['lo']>0 and t6['holm']<.05; z=compare('SMALL','SMALLENUM',0,'match')
        print(f"READING OF T6: SMALL - SMALLENUM {z['m']:+.2f} [{z['lo']:+.2f}, {z['hi']:+.2f}] =>",'practice was repaid in counted operations' if ok and z['lo']>0 else 'a shared book was repaid; practice itself is not shown to be' if ok else 'repayment not shown')
