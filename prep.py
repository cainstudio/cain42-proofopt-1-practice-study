import ex,random
D='sources/GAMBA/experiments/datasets/'
def pre(e,m):
    if e[0]=='v': return 'v%d'%m[e[1]]
    if e[0]=='c': return 'c%d'%e[1]
    if e[0]=='<<': assert e[2][0]=='c'; return '* '+pre(e[1],m)+' c%d'%(1<<e[2][1])
    return e[0]+' '+' '.join(pre(x,m) for x in e[1:])
def load(f):
    o=[]
    for l in open(D+f+'.txt'):
        l=l.strip()
        if l and l[0]!='#': a,b=map(ex.parse,l.split(',')[:2]); m={v:i for i,v in enumerate(sorted(ex.vs(a)|ex.vs(b)))}; o.append((pre(a,m),pre(b,m)))
    return o
S={}
for f in('mba_flatten','neureduce','syntia','qsynth_ea'):
    x=list(dict.fromkeys(load(f))); random.Random(5).shuffle(x); S[f]=x; print(f,len(x),'distinct')
def w(n,x):
    open(f'data/{n}.src','w').write(''.join(a+'\n' for a,_ in x)); open(f'data/{n}.ans','w').write(''.join(b+'\n' for _,b in x))
w('practice',S['mba_flatten'][:2400]); w('dev_near',S['mba_flatten'][2400:2700]); w('dev_far',S['neureduce'][:300]); w('sealed_syntia',S['syntia']); w('sealed_qsynth',S['qsynth_ea'])
