"""prove_all.py set runs/file.tsv first_line out.txt : proves every answer of one test set, one at a time, 90 CPU seconds each. Restartable.
Needs Lean 4.37.0 (set LEAN=/path/to/lean) and the compiled library (lean/build.sh). An answer counts as proved only if Lean finishes without errors and reports no axiom beyond propext, Classical.choice and Quot.sound."""
import sys,os,re,subprocess,resource,time
import ex; from prove import prove,LEAN; from sumr import rdp
s,f,off,out=sys.argv[1],sys.argv[2],int(sys.argv[3]),sys.argv[4]; A=open(f'data/{s}.src').read().splitlines(); R=open(f).read().splitlines()[off:off+len(A)]; OK={'propext','Classical.choice','Quot.sound'}
done={l.split()[0] for l in open(out)} if os.path.exists(out) else set(); lock=['flock',os.environ['LEAN_LOCK']] if os.environ.get('LEAN_LOCK') else []; cpu=lambda:sum(resource.getrusage(resource.RUSAGE_CHILDREN)[:2])
for k in range(len(A)):
    if str(k) in done: continue
    a=rdp(A[k].split()); r=rdp(R[k].split('\t')[4].split()); c=cpu(); v='outside the method'
    try: g=prove('t',a,r)
    except RecursionError: g=None
    if g:
        libs=sorted({1,*map(int,re.findall(r':= cw(\d)',g))}); txt=''.join(f'import C{n}\n' for n in libs)+'set_option linter.all false\nset_option linter.deprecated false\nset_option maxRecDepth 100000\nset_option maxHeartbeats 4000000\n'+g
        o=subprocess.run([*lock,'prlimit','--cpu=90','nice','-n','19',LEAN,'-j1','--stdin'],input=txt,capture_output=True,text=True,env=dict(os.environ,LEAN_PATH='lean')); m=re.findall(r"'t' depends on axioms: \[([^\]]*)\]",o.stdout); none="'t' does not depend on any axioms" in o.stdout
        good=o.returncode==0 and 'error' not in o.stdout and (none or len(m)==1 and {x.strip() for x in m[0].split(',')}<=OK); v='proved' if good else 'not proved: '+('time limit' if o.returncode<0 or o.returncode>128 else o.stdout.replace('\n',' ')[:120])
    with open(out,'a') as h: h.write(f'{k} {v} | cpu {cpu()-c:.1f}\n')
L=[l for l in open(out)]; print(s,'proved',sum(l.split()[1]=='proved' for l in L),'of',len(L))
