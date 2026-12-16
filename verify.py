"""Checks that the locked files are unchanged: python3 verify.py"""
import hashlib,sys
bad=0; n=0
for f in ('FREEZE.sha256','DATA.sha256'):
    for l in open(f):
        h,p=l.split(maxsplit=1); p=p.strip().lstrip('*'); n+=1
        try: ok=hashlib.sha256(open(p,'rb').read()).hexdigest()==h
        except FileNotFoundError: ok=False
        if not ok: bad+=1; print('CHANGED OR MISSING',p)
print(f'{n-bad} of {n} locked files match'); sys.exit(bad>0)
