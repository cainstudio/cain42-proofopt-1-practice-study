import sys,ex
def rdp(t):
    x=t.pop(0)
    if x[0]=='v': return('v',x)
    if x[0]=='c': return('c',int(x[1:]))
    return (x,rdp(t)) if x in '~n' else (x,rdp(t),rdp(t))
if __name__=='__main__':
  for f,s in zip(sys.argv[1::2],sys.argv[2::2]):
      A=[int(l) for l in open(f'data/{s}.best')]; R=[l.rstrip('\n').split('\t') for l in open(f)]; n=len(R)
      if not n: print(f,'NO RESULT'); continue
      print(f'{f:34s} n {n} source {sum(int(r[0]) for r in R)/n:.2f} result {sum(int(r[1]) for r in R)/n:.2f} matches tightened published {100*sum(int(r[1])<=a for r,a in zip(R,A))/n:.1f}% shorter {100*sum(int(r[1])<a for r,a in zip(R,A))/n:.1f}% bad {sum(r[2]!="1" for r in R)} work/expr {sum(int(r[3]) for r in R)/n:.0f}')
