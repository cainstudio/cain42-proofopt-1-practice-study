"""LLVM as the outside rival. llvm.py in.src|in.tsv out.src : runs clang -O3 on each expression (i64) and writes the optimised expression back in our format."""
import sys,re,subprocess,os
CL=os.environ.get('CLANG','clang'); OP={'+':'add','-':'sub','*':'mul','&':'and','|':'or','^':'xor'}; M=(1<<64)-1
def toir(l,k):
    t=l.split(); b=[]; memo={}
    def g():
        x=t.pop(0)
        if x[0]=='v': return '%v'+x[1:]
        if x[0]=='c': v=int(x[1:]); return str(v-(1<<64) if v>>63 else v)
        a=g(); c=(x,a) if x in '~n' else (x,a,g())
        if c not in memo: memo[c]='%%t%d'%len(memo); b.append(f'  {memo[c]} = '+(f'xor i64 {a}, -1' if x=='~' else f'sub i64 0, {a}' if x=='n' else f'{OP[x]} i64 {a}, {c[2]}'))
        return memo[c]
    r=g(); return f'define i64 @f{k}(i64 %v0, i64 %v1, i64 %v2, i64 %v3, i64 %v4) {{\n'+'\n'.join(b)+f'\n  ret i64 {r}\n}}\n'
def back(txt):
    out={}
    for m in re.finditer(r'define[^@]*@f(\d+)\([^{]*\{(.*?)\n\}',txt,re.S):
        d={}; n=0; ret=None
        def o(a): a=a.strip(); return 'v'+a[2:] if re.fullmatch(r'%v\d',a) else d[a] if a[0]=='%' else 'c%d'%(int(a)&M)
        try:
            for l in m[2].split('\n'):
                l=l.split(';')[0].strip()
                if not l or l.endswith(':'): continue
                if l.startswith('ret'): ret=o(l.split()[-1]); continue
                q=re.fullmatch(r'(%\S+) = (\w+)((?: nsw| nuw| disjoint| exact| samesign| nneg)*) i64 ([^,]+), (\S+)',l)
                if not q: raise KeyError(l)
                a,b=o(q[4]),o(q[5]); op=q[2]
                if op=='shl': e=f'* {a} c{1<<int(b[1:])}'
                else: e={'add':'+','sub':'-','mul':'*','and':'&','or':'|','xor':'^'}[op]+f' {a} {b}'
                if op=='xor' and b=='c%d'%M: e='~ '+a
                if op=='sub' and a=='c0': e='n '+b
                d[q[1]]=e; n+=1
            out[int(m[1])]=(n,ret)
        except (KeyError,ValueError) as e: out[int(m[1])]=(None,str(e))
    return out
if __name__=='__main__':
    L=[l.rstrip('\n').split('\t')[-1] for l in open(sys.argv[1])]; p=subprocess.run(['nice','-n','19',CL,'-O3','-S','-emit-llvm','-x','ir','-','-o','-'],input='\n'.join(toir(l,k) for k,l in enumerate(L)),capture_output=True,text=True); assert p.returncode==0,p.stderr[:500]
    r=back(p.stdout); bad=[r[k][1] for k in range(len(L)) if r[k][0] is None]; print(len(L),'expressions; not readable:',len(bad),bad[:3],'| mean instructions %.2f'%(sum(v[0] for v in r.values() if v[0] is not None)/(len(L)-len(bad))))
    open(sys.argv[2],'w').write(''.join((r[k][1] if r[k][0] is not None else L[k])+'\n' for k in range(len(L))))
