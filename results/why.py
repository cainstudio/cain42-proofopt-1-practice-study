"""Exploratory, after the result: where does practice (G5) lose to blind search (ENUM)? QSynth, functions absent from practice, 10 seeds."""
import sys,collections
sys.path.insert(0,'results/rescore'); import rescore as r
D='data/'; s='sealed_qsynth'; S=[r.parse(l) for l in r.lines(D+s+'.src')]; A=[r.parse(l) for l in r.lines(D+s+'.ans')]; best=list(map(int,r.lines(D+s+'.best')))
P=[r.parse(l) for l in r.lines(D+'practice.src')]; PA=[r.parse(l) for l in r.lines(D+'practice.ans')]; prac={r.canon(p) for p in P}; new=[i for i in range(500) if r.canon(S[i]) not in prac]
nv=lambda p:len({t[1] for t in p[0] if t[0]=='v'}); ops=lambda p:collections.Counter(t[0] for t in p[0] if t[0] not in 'vc')
def mix(L): c=sum((ops(p) for p in L),collections.Counter()); n=sum(c.values()); return ' '.join(f'{k}:{100*c[k]/n:.0f}%' for k in '+-*&|^~n')
print('published answers, operator mix  practice',mix(PA)); print('                                 QSynth  ',mix([A[i] for i in new]))
print('variables  practice',sorted(collections.Counter(map(nv,PA)).items()),'QSynth',sorted(collections.Counter(nv(A[i]) for i in new).items())); print('answer cost  practice mean %.2f, QSynth %.2f'%(sum(map(r.cost,PA))/len(PA),sum(r.cost(A[i]) for i in new)/len(new)))
R={a:[[l.split('\t') for l in open(f'runs/sealed/{a}.{x}.tsv')][:500] for x in range(101,111)] for a in ('G5','ENUM','G0','SMALL','SMALLENUM')}
ok=lambda a,i:100*sum(int(q[i][1])<=best[i] for q in R[a])/10
def tab(name,f):
    g=collections.defaultdict(list); [g[f(i)].append(i) for i in new]; print('\nby',name,'| n | G0 | ENUM | G5 | G5-ENUM')
    for k,v in sorted(g.items()): m=lambda a:sum(ok(a,i) for i in v)/len(v); print(f"  {k}: {len(v):3d} {m('G0'):6.1f} {m('ENUM'):6.1f} {m('G5'):6.1f} {m('G5')-m('ENUM'):+6.1f}")
tab('cost of the target',lambda i:min(best[i],8)); tab('variables',lambda i:nv(A[i])); tab('answer uses multiplication',lambda i:'*' in ops(A[i])); tab('multiplication and variables',lambda i:('*' in ops(A[i]),nv(A[i])))
