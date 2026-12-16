"""Real-code test set: integer slices of C projects after clang -O3. A slice = a tree of + - * & | ^ ~ and constant shifts-left with 3 to 30 operations and at most 5 inputs (any other value is an input).
i32 slices are read as 64-bit ones: these operations only carry upwards, so an identity at 64 bits also holds at 32. real.py project out.src cflags... -- files..."""
import sys,subprocess,re,os
CL=os.environ.get('CLANG','clang'); OP={'add':'+','sub':'-','mul':'*','and':'&','or':'|','xor':'^'}; M=(1<<64)-1
i=sys.argv.index('--'); out=sys.argv[2]; fl=sys.argv[3:i]; S={}; nf=bad=ops=0
for f in sys.argv[i+1:]:
    p=subprocess.run(['nice','-n','19',CL,'-O3','-fno-vectorize','-fno-slp-vectorize','-fno-unroll-loops','-S','-emit-llvm','-w',*(['-idirafter',os.environ['CLANG_INC']] if 'CLANG_INC' in os.environ else []),'-I/usr/include','-I/usr/include/x86_64-linux-gnu',*fl,'-o','-',f],capture_output=True,text=True)
    if p.returncode: bad+=1; print('no compile',f,p.stderr[:150].replace('\n',' ')); continue
    nf+=1
    for fn in re.findall(r'^define[^\n]*\{\n(.*?)^\}',p.stdout,re.S|re.M):
        d={}; use={}
        for l in fn.split('\n'):
            for u in re.findall(r'%[\w.]+',l.split(' = ',1)[-1]): use.setdefault(u,[]).append(l)
            q=re.match(r'\s+(%\S+) = (add|sub|mul|and|or|xor|shl)((?: \w+)*?) (i32|i64) ([^,]+), ([^,\s]+)',l)
            if q and (q[2]!='shl' or re.fullmatch(r'\d+',q[6])): d[q[1]]=(q[2],q[4],q[5],q[6]); ops+=1
        for r,(o,t,_,_) in d.items():
            if any(re.match(r'\s+(%\S+) = ',u) and re.match(r'\s+(%\S+) = ',u)[1] in d for u in use.get(r,[])): continue # only the top of a tree
            names={}; cnt=set()
            def g(a):
                if a[0]!='%': return 'c%d'%(int(a)&M) if re.fullmatch(r'-?\d+',a) else 'c0'
                if a not in d or d[a][1]!=t: return 'v%d'%names.setdefault(a,len(names))
                cnt.add(a); o,_,x,y=d[a]
                if o=='shl': return f'* {g(x)} c{1<<int(y)}'
                if o=='xor' and y=='-1': return '~ '+g(x)
                return f'{OP[o]} {g(x)} {g(y)}'
            e=g(r)
            if len(cnt)>=3 and len(cnt)<=30 and 1<=len(names)<=5 and len(e)<3000: S.setdefault(e,len(cnt))
open(out,'w').write(''.join(e+'\n' for e in S)); print(sys.argv[1],'files',nf,'not compiled',bad,'integer ops',ops,'distinct slices',len(S),'mean ops %.1f'%(sum(S.values())/max(1,len(S))))
