"""Gives every test expression a function number (same number = same function after renaming variables) and marks those that practice also contains. Reads sources only, never answers or scores."""
import json; from sumr import rdp
import re
src=open('overlap.py').read().split("P={key(e)")[0]; exec(src)   # the same key as the overlap count
P={key(e) for e in load('practice')}; out={}
for s in ('dev_near','dev_far','sealed_syntia','sealed_qsynth'):
    ids={}; K=[key(e) for e in load(s)]; out[s]=[[ids.setdefault(k,len(ids)),int(k in P)] for k in K]
    new=[a for a,b in out[s] if not b]; print(s,len(K),'expressions;',len(new),'on functions absent from practice,',len(set(new)),'different functions')
json.dump(out,open('data/functions.json','w'))
