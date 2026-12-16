"""Expression parsing and printing. Node = ('v',name) | ('c',int) | (op,a[,b]) with op in + - * & | ^ ~ n"""
import re
M=(1<<64)-1
def parse(s):
    t=re.findall(r'\d+|[A-Za-z_]\w*|<<|>>|[-+*&|^~()]',s); assert ''.join(t)==re.sub(r'\s','',s),s; p=[0]
    pk=lambda:t[p[0]] if p[0]<len(t) else None
    def nx(): p[0]+=1; return t[p[0]-1]
    def lev(ops,sub):
        def f():
            a=sub()
            while pk() in ops: o=nx(); a=(o,a,sub())
            return a
        return f
    def un():
        x=nx()
        if x=='~': return ('~',un())
        if x=='-': a=un(); return ('c',-a[1]&M) if a[0]=='c' else ('n',a)
        if x=='(': a=bor(); assert nx()==')'; return a
        return ('c',int(x)&M) if x.isdigit() else ('v',x)
    mul=lev(('*',),un); add=lev(('+','-'),mul); sh=lev(('<<','>>'),add); band=lev(('&',),sh); bxor=lev(('^',),band); bor=lev(('|',),bxor)
    a=bor(); assert p[0]==len(t),s; return a
def vs(e,o=None):
    o=set() if o is None else o
    if e[0]=='v': o.add(e[1])
    elif e[0]!='c': [vs(x,o) for x in e[1:]]
    return o
def cost(e):
    S=set()
    def w(x):
        if x[0] in 'vc' or x in S: return
        S.add(x); [w(y) for y in x[1:]]
    w(e); return len(S)
def ev(e,env):
    o=e[0]
    if o=='v': return env[e[1]]
    if o=='c': return e[1]
    a=ev(e[1],env)
    if o=='~': return a^M
    if o=='n': return -a&M
    b=ev(e[2],env); return {'+':a+b,'-':a-b,'*':a*b,'&':a&b,'|':a|b,'^':a^b,'<<':a<<(b&63) if b<64 else 0,'>>':a>>b if b<64 else 0}[o]&M
