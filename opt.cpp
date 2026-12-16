// PROOFOPT engine: finds cheaper equivalents of 64-bit integer expressions. Candidates are only tested here; Lean proves them afterwards.
// Work unit = one operation evaluated on the 8 shared test vectors. Every version pays for everything it does.
#include <cstdio>
#include <cmath>
#include <cstdlib>
#include <cstdint>
#include <cstring>
#include <array>
#include <vector>
#include <string>
#include <map>
#include <unordered_map>
#include <unordered_set>
#include <algorithm>
#include <fstream>
#include <sstream>
#include <iostream>
#include <functional>
using namespace std; typedef uint64_t u64; const int NV=8; typedef array<u64,NV> Val;
static u64 rs=88172645463325252ull; u64 rnd(){rs^=rs<<13;rs^=rs>>7;rs^=rs<<17;return rs*0x2545F4914F6CDD1Dull;}
u64 W=0; // work done
static inline u64 ap(char o,u64 a,u64 b){switch(o){case '+':return a+b;case '-':return a-b;case '*':return a*b;case '&':return a&b;case '|':return a|b;case '^':return a^b;case '~':return ~a;case 'n':return -a;}abort();}
static inline bool un(char o){return o=='~'||o=='n';}
static inline void apv(char o,const Val&a,const Val&b,Val&r){W++;switch(o){
#define C(ch,e) case ch:for(int i=0;i<NV;i++)r[i]=e;return;
C('+',a[i]+b[i])C('-',a[i]-b[i])C('*',a[i]*b[i])C('&',a[i]&b[i])C('|',a[i]|b[i])C('^',a[i]^b[i])C('~',~a[i])C('n',-a[i])}abort();}
static inline u64 hv(const Val&v){u64 h=0x9E3779B97F4A7C15ull;for(u64 x:v){h=(h^x)*0xff51afd7ed558ccdull;h^=h>>32;}return h;}
// ---- expressions being optimised: a shared graph
struct Nd{char op;int a,b;u64 c;}; // 'v' variable c, 'c' constant c
struct Win{int node,cost;array<int,3> lf;Val v;u64 h;};
struct G{map<int,vector<vector<int>>> cu;map<int,vector<Win>> wn;vector<Nd> n;map<tuple<char,int,int,u64>,int> m;int mk(char op,int a=-1,int b=-1,u64 c=0){if(op!='v'&&op!='c'&&n[a].op=='c'&&(un(op)||n[b].op=='c'))return mk('c',-1,-1,ap(op,n[a].c,un(op)?0:n[b].c));if((op=='+'||op=='*'||op=='&'||op=='|'||op=='^')&&a>b)swap(a,b);auto k=make_tuple(op,a,b,c);auto it=m.find(k);if(it!=m.end())return it->second;n.push_back({op,a,b,c});return m[k]=n.size()-1;}
 void cone(int r,unordered_set<int>&s)const{if(n[r].op=='v'||n[r].op=='c'||!s.insert(r).second)return;cone(n[r].a,s);if(n[r].b>=0)cone(n[r].b,s);}int cost(int r)const{unordered_set<int> s;cone(r,s);return s.size();}};
int rd(G&g,istream&s){string t;s>>t;if(t[0]=='v')return g.mk('v',-1,-1,atoi(t.c_str()+1));if(t[0]=='c')return g.mk('c',-1,-1,strtoull(t.c_str()+1,0,10));int a=rd(g,s);if(un(t[0]))return g.mk(t[0],a);int b=rd(g,s);return g.mk(t[0],a,b);}
string wr(const G&g,int r){auto&x=g.n[r];if(x.op=='v')return "v"+to_string(x.c);if(x.op=='c')return "c"+to_string(x.c);string s(1,x.op);s+=" "+wr(g,x.a);if(x.b>=0)s+=" "+wr(g,x.b);return s;}
u64 ev(const G&g,int r,const u64*in,unordered_map<int,u64>&m){auto&x=g.n[r];if(x.op=='v')return in[x.c];if(x.op=='c')return x.c;auto it=m.find(r);if(it!=m.end())return it->second;u64 a=ev(g,x.a,in,m),b=x.b>=0?ev(g,x.b,in,m):0;return m[r]=ap(x.op,a,b);}
// ---- the book of known small functions of up to 3 inputs
struct T{u64 c;int a,b;short cost;char op;bool learned;T():c(0),a(-1),b(-1),cost(0),op(0),learned(false){}T(char o,int a,int b,u64 c,short k,bool l):c(c),a(a),b(b),cost(k),op(o),learned(l){}};
// compact hash index, plus a small overlay that is thrown away after each test expression
struct Idx{vector<u64> k;vector<int> x;size_t n=0,m=0;Idx(){sz(1<<12);}void sz(size_t c){vector<u64> ok;vector<int> ox;ok.swap(k);ox.swap(x);k.assign(c,0);x.assign(c,-1);m=c-1;for(size_t i=0;i<ok.size();i++)if(ox[i]>=0)*slot(ok[i])=ox[i];}int*slot(u64 h){size_t i=h&m;while(x[i]>=0&&k[i]!=h)i=(i+1)&m;k[i]=h;return&x[i];}int get(u64 h)const{size_t i=h&m;while(x[i]>=0){if(k[i]==h)return x[i];i=(i+1)&m;}return -1;}void set(u64 h,int v){int*p=slot(h);if(*p<0&&++n*10>m*7){sz((m+1)*2);p=slot(h);}*p=v;}};
const int VMAX=400000; // values are kept for the first terms only; others are recomputed when needed
struct Book{vector<T> t;vector<Val> vs;unordered_map<int,Val> vx;vector<int> use;Idx at;unordered_map<u64,int> ov;int get(u64 h)const{if(jr){auto i=ov.find(h);if(i!=ov.end())return i->second;}return at.get(h);}void set(u64 h,int i){if(jr)ov[h]=i;else at.set(h,i);}
 Val v(int i)const{if(i<(int)vs.size())return vs[i];auto q=vx.find(i);if(q!=vx.end())return q->second;const T&x=t[i];Val o;if(x.op=='c'){o.fill(x.c);return o;}if(x.op=='v')return leaf[x.c];Val a=v(x.a),b=x.b<0?a:v(x.b);apv(x.op,a,b,o);return o;}vector<int> order;Val leaf[3];bool jr=false;void undo(size_t z){ov.clear();vx.clear();t.resize(z);if(vs.size()>z)vs.resize(z);use.resize(z);}
 int put(const T&x,const Val&y){u64 h=hv(y);int o=get(h);if(o>=0&&t[o].cost<=x.cost)return o;int i=t.size();set(h,i);t.push_back(x);if((int)vs.size()==i&&i<VMAX)vs.push_back(y);else if(jr||x.learned)vx[i]=y;use.push_back(0);return i;}
 int add(char op,int a,int b,bool L=false){Val r;if(a<(int)vs.size()&&b<(int)vs.size())apv(op,vs[a],b<0?vs[a]:vs[b],r);else{Val p=v(a),q=b<0?p:v(b);apv(op,p,q,r);}return put({op,a,b,0,(short)(1+t[a].cost+(b<0?0:t[b].cost)),L},r);}
 int con(u64 c){Val r;r.fill(c);return put({'c',-1,-1,c,0,false},r);}
 int look(const Val&x)const{return get(hv(x));}
 void start(int K){t.reserve(6500000);use.reserve(6500000);vs.reserve(VMAX);at.sz(1<<23);for(int i=0;i<3;i++)put({'v',-1,-1,(u64)i,0,false},leaf[i]);for(u64 c:{(u64)0,(u64)1,~(u64)0,(u64)2})con(c);grow(K,~0ull);sortit(false);}
 void grow(int K,u64 lim){ // all terms in order of cost, until the work limit
  vector<vector<int>> L(K+1);for(int i=0;i<(int)t.size();i++)if(t[i].cost<=K&&get(hv(v(i)))==i)L[t[i].cost].push_back(i);
  for(int c=1;c<=K;c++){auto see=[&](int i){if(t[i].cost==c&&i==(int)t.size()-1)L[c].push_back(i);};size_t n0=0;(void)n0;for(char o:{'~','n'})for(int a:L[c-1]){if(W>=lim)return;size_t z=t.size();int i=add(o,a,-1);if(t.size()>z)see(i);}
   for(int i=0;i<c;i++)for(size_t p=0;p<L[i].size();p++)for(size_t q=0;q<L[c-1-i].size();q++){int a=L[i][p],b=L[c-1-i][q];for(char o:{'+','-','*','&','|','^'}){if(o!='-'&&(i>c-1-i||(i==c-1-i&&p>q)))continue;if(W>=lim)return;size_t z=t.size();int k=add(o,a,b);if(t.size()>z)see(k);}}}}
 void sortit(bool learned){order.clear();for(int i=0;i<(int)t.size();i++)if((i<(int)vs.size()||vx.count(i))&&get(hv(v(i)))==i)order.push_back(i);stable_sort(order.begin(),order.end(),[&](int a,int b){if(learned&&use[a]!=use[b])return use[a]>use[b];return t[a].cost<t[b].cost;});}
 int perm(int i,const int*p,unordered_map<int,int>&m){T x=t[i];if(x.op=='c')return i;if(x.op=='v')return get(hv(leaf[p[x.c]]));auto it=m.find(i);if(it!=m.end())return it->second;int a=perm(x.a,p,m),b=x.b<0?-1:perm(x.b,p,m);return m[i]=add(x.op,a,b,true);}
 void teach(int i){static const int P[5][3]={{0,2,1},{1,0,2},{1,2,0},{2,0,1},{2,1,0}};for(auto&p:P){unordered_map<int,int> m;perm(i,p,m);}}
 void mark(int i){use[i]++;if(t[i].a>=0)mark(t[i].a);if(t[i].b>=0)mark(t[i].b);}
 int build(G&g,int i,const int*lf)const{auto&x=t[i];if(x.op=='v')return lf[x.c]>=0?lf[x.c]:g.mk('c',-1,-1,0);if(x.op=='c')return g.mk('c',-1,-1,x.c);int a=build(g,x.a,lf);return x.b<0?g.mk(x.op,a):g.mk(x.op,a,build(g,x.b,lf));}
};
bool USEPRIM=true; // false: learned functions may be looked up but not used as building parts
// meet in the middle: target = outer(part1 op part2). Returns a book entry cheaper than maxc, or -1
int mitm(Book&B,const Val&f,int maxc,u64 lim){u64 end=W+lim;int best=-1;struct Tg{Val v;int wrap;u64 k;};vector<Tg> tg{{f,0,0}};u64 k=f[0];Val q;if(k){for(int i=0;i<NV;i++)q[i]=f[i]-k;W++;tg.push_back({q,1,k});}apv('~',f,f,q);tg.push_back({q,2,0});apv('n',f,f,q);tg.push_back({q,3,0});
 auto done=[&](const Tg&t,int i){if(t.wrap==1)i=B.add('+',i,B.con(t.k),true);if(t.wrap==2)i=B.add('~',i,-1,true);if(t.wrap==3)i=B.add('n',i,-1,true);return i;};
 for(auto&t:tg){int i=B.look(t.v);if(i>=0&&B.t[i].cost+(t.wrap>0)<maxc){best=done(t,i);maxc=B.t[best].cost;}}
 vector<int> sm;for(int i:B.order)if(B.t[i].cost<=1)sm.push_back(i);
 for(size_t oi=0;oi<B.order.size()&&W<end;oi++){int g=B.order[oi];if(B.t[g].cost+1>=maxc||(B.t[g].learned&&!USEPRIM))continue;Val gv=B.v(g),h;for(auto&t:tg){int ex=1+B.t[g].cost+(t.wrap>0);if(ex>=maxc)continue;
   auto tryh=[&](char op,bool gfirst){int i=B.look(h);if(i<0||(B.t[i].learned&&!USEPRIM)||ex+B.t[i].cost>=maxc)return;int j=gfirst?B.add(op,g,i,true):B.add(op,i,g,true);best=done(t,j);maxc=ex+B.t[i].cost;};
   apv('-',t.v,gv,h);tryh('+',true);apv('-',gv,t.v,h);tryh('-',true);apv('+',t.v,gv,h);tryh('-',false);apv('^',t.v,gv,h);tryh('^',true);
   bool sub=true,sup=true;for(int i=0;i<NV;i++){sub&=!(t.v[i]&~gv[i]);sup&=!(gv[i]&~t.v[i]);}W++;
   if(sub||sup)for(int s:sm){if(W>=end||ex+B.t[s].cost>=maxc)break;char op=sub?'&':'|';apv(op,gv,B.vs[s],h);if(h==t.v){int j=B.add(op,g,s,true);best=done(t,j);maxc=ex+B.t[s].cost;break;}}}}
 return best;}
// windows: parts of an expression seen as functions of at most 3 inputs
void windows(G&g,int root,const Book&B,vector<Win>&out){auto&cu=g.cu;unordered_set<int> vis;function<void(int)> f=[&](int r){if(!vis.insert(r).second)return;Nd x=g.n[r];if(cu.count(r)){if(x.a>=0)f(x.a);if(x.b>=0)f(x.b);auto q=g.wn.find(r);if(q!=g.wn.end())out.insert(out.end(),q->second.begin(),q->second.end());return;}vector<vector<int>> c;if(x.op=='c'){cu[r]={{}};return;}if(x.op=='v'){cu[r]={{r}};return;}f(x.a);if(x.b>=0)f(x.b);static const vector<vector<int>> E{{}};for(auto&p:cu[x.a])for(auto&q:x.b>=0?cu[x.b]:E){vector<int> m;set_union(p.begin(),p.end(),q.begin(),q.end(),back_inserter(m));if(m.size()<=3)c.push_back(m);}
   sort(c.begin(),c.end());c.erase(unique(c.begin(),c.end()),c.end());vector<pair<int,vector<int>>> sc;for(auto&m:c){unordered_set<int> s;function<void(int)> w=[&](int y){if(binary_search(m.begin(),m.end(),y)||g.n[y].op=='c'||!s.insert(y).second)return;w(g.n[y].a);if(g.n[y].b>=0)w(g.n[y].b);};w(r);sc.push_back({-(int)s.size(),m});}sort(sc.begin(),sc.end());if(sc.size()>12)sc.resize(12);c.clear();
   for(auto&p:sc){c.push_back(p.second);if(-p.first<2&&p.second.size())continue;Win w;w.node=r;w.cost=-p.first;w.lf={-1,-1,-1};map<int,Val> vm;for(size_t i=0;i<p.second.size();i++){w.lf[i]=p.second[i];vm[p.second[i]]=B.leaf[i];}function<const Val&(int)> e=[&](int y)->const Val&{auto it=vm.find(y);if(it!=vm.end())return it->second;auto&z=g.n[y];Val o;if(z.op=='c')o.fill(z.c);else{Val a=e(z.a);Val b=z.b>=0?e(z.b):a;apv(z.op,a,b,o);}return vm[y]=o;};w.v=e(r);w.h=hv(w.v);out.push_back(w);g.wn[r].push_back(w);}
   c.push_back({r});cu[r]=c;};f(root);}
int repl(G&g,int r,int node,int by,unordered_map<int,int>&m){if(r==node)return by;Nd x=g.n[r];if(x.op=='v'||x.op=='c')return r;auto it=m.find(r);if(it!=m.end())return it->second;int a=repl(g,x.a,node,by,m),b=x.b>=0?repl(g,x.b,node,by,m):-1;return m[r]=g.mk(x.op,a,b);}
int apply1(G&g,int root,const Book&B,const Win&w,int i){int by=B.build(g,i,w.lf.data());unordered_map<int,int> m;return repl(g,root,w.node,by,m);}
// use the book until nothing gets cheaper
int rewrite(G&g,int root,Book&B,bool mark=false){while(true){vector<Win> ws;windows(g,root,B,ws);int c=g.cost(root),bc=c,br=root,bi=-1;for(auto&w:ws){int i=B.look(w.v);if(i<0&&w.v[0]){Val q;bool k=true;for(int j=0;j<NV;j++)k&=w.v[j]==w.v[0];if(k)i=B.con(w.v[0]);}if(i<0||B.t[i].cost>=w.cost)continue;int r=apply1(g,root,B,w,i),d=g.cost(r);if(d<bc){bc=d;br=r;bi=i;}}if(br==root)return root;if(mark&&bi>=0)B.mark(bi);root=br;}}
int improve(G&g,int root,Book&B,u64 budget,u64 per){u64 end=W+budget;unordered_set<u64> seen;root=rewrite(g,root,B);while(W<end){vector<Win> ws;windows(g,root,B,ws);stable_sort(ws.begin(),ws.end(),[](const Win&a,const Win&b){return a.cost>b.cost;});bool ch=false;for(auto&w:ws){if(W>=end)break;if(w.cost<3||!seen.insert(w.h).second)continue;int i=mitm(B,w.v,w.cost,min(per,end-W));if(i<0)continue;int r=apply1(g,root,B,w,i);if(g.cost(r)<g.cost(root)){root=rewrite(g,r,B);ch=true;break;}}if(!ch)break;}return root;}
// DIRECT with growth: combine the functions seen in this test expression (then small ones), best first, with the work that is left; look again after each half
int own(G&g,int root,Book&B,u64 budget,u64 per){u64 end=W+budget;root=improve(g,root,B,budget/2,per);for(int pass=0;pass<4&&W+300<end;pass++){u64 stop=W+(end-W)*3/4;vector<Win> ws;windows(g,root,B,ws);map<int,int> sc;
  for(auto&w:ws){int j=B.look(w.v);if(j<0&&w.cost<=8){unordered_map<int,int> m;for(int q=0;q<3;q++)if(w.lf[q]>=0)m[w.lf[q]]=B.get(hv(B.leaf[q]));function<int(int)> cp=[&](int y)->int{auto it=m.find(y);if(it!=m.end())return it->second;auto&z=g.n[y];if(z.op=='c')return m[y]=B.con(z.c);int p=cp(z.a),q=z.b<0?-1:cp(z.b);return m[y]=B.add(z.op,p,q,true);};j=cp(w.node);}if(j>=0)sc[j]++;}
  vector<pair<int,int>> q;for(auto&z:sc)q.push_back({-z.second,z.first});sort(q.begin(),q.end());vector<int> rk;unordered_set<int> in;auto ad=[&](int i){if(in.insert(i).second)rk.push_back(i);};for(int i:B.order){if(B.t[i].cost)break;ad(i);}for(auto&x:q)ad(x.second);for(int i:B.order){if(B.t[i].cost>2||rk.size()>3000)break;ad(i);}
  for(size_t k=0;k<rk.size()&&W<stop;k++)for(size_t j=0;j<=k&&W<stop;j++){int x=rk[k],y=rk[j];for(char o:{'+','-','*','&','|','^'})B.add(o,x,y);B.add('-',y,x);}
  int r=improve(g,root,B,end-W,per);root=r;}
 return root;}
int main(int ac,char**av){map<string,string> a;for(int i=1;i+1<ac;i+=2)a[av[i]]=av[i+1];auto N=[&](const char*k,double d){return a.count(k)?atof(a[k].c_str()):d;};string arm=a["arm"];u64 P=N("P",0),Bt=N("B",20000),per=N("per",5000);int R=N("rounds",4);USEPRIM=N("prim",1);bool ord=N("order",1);rs^=(u64)N("seed",1)*0x9E3779B97F4A7C15ull;
 Book B;for(auto&l:B.leaf)for(int i=0;i<NV;i++){u64 x=rnd();l[i]=i==0?0:i==1?x>>60:i==2?x&rnd()&rnd():i==3?x|rnd()|rnd():x;}B.start(N("K",2));fprintf(stderr,"start book %zu, work %llu\n",B.order.size(),(unsigned long long)W);
 auto load=[&](string f){vector<string> v;ifstream i(f);string l;while(getline(i,l))if(l.size())v.push_back(l);return v;};
 const clock_t C0=clock();W=0;if(arm=="ENUM"){B.grow(9,P);B.sortit(false);}
 if(arm=="REC"||arm=="ONCE"||arm=="NOFB"){auto pr=load(a["practice"]);for(size_t i=pr.size();i>1;i--)swap(pr[i-1],pr[rnd()%i]);unordered_map<u64,int> tried;Book F;bool frozen=false;
  for(int r=0;r<R;r++){u64 end=P*(r+1)/R;Book*U=&B;Book S;if(arm=="NOFB"||(arm=="ONCE"&&r>0)){if(!frozen){S=B;}} // which book simplifies and searches practice
   if(arm=="NOFB"&&r==0){F=B;frozen=true;}if(arm=="ONCE"&&r==1){F=B;frozen=true;}if(frozen)U=&F;
   size_t lo=pr.size()*r/R,hi=pr.size()*(r+1)/R;struct Wd{Val v;int cost;double n;};unordered_map<u64,Wd> want;const u64 rdcap=W+(end-W)*2/5;for(size_t i=lo;i<hi&&W<rdcap;i++){G g;istringstream s(pr[i]);int root=rd(g,s);root=rewrite(g,root,*U,U==&B);vector<Win> ws;windows(g,root,*U,ws);for(auto&w:ws){if(w.cost<3||tried.count(w.h))continue;auto&z=want[w.h];z.v=w.v;z.cost=w.cost;z.n+=1;}}
   vector<pair<double,u64>> q;for(auto&w:want)q.push_back({-w.second.n*w.second.cost,w.first});sort(q.begin(),q.end());int ok=0,tr=0;
   for(auto&x:q){if(W>=end)break;Wd&w=want[x.second];tr++;tried[x.second]=1;int i=mitm(*U,w.v,w.cost,min<u64>(per,end-W));if(i<0)continue;ok++;if(U!=&B){ // copy the find into the book that will be tested
      unordered_map<int,int> m;function<int(int)> cp=[&](int j)->int{T t=U->t[j];if(t.op=='v')return B.get(hv(B.leaf[t.c]));if(t.op=='c')return B.con(t.c);auto it=m.find(j);if(it!=m.end())return it->second;int a=cp(t.a),b=t.b<0?-1:cp(t.b);return m[j]=B.add(t.op,a,b,true);};i=cp(i);}
     B.mark(i);B.teach(i);}
   B.sortit(ord);if(U!=&B)U->sortit(false);fprintf(stderr,"round %d: wanted %zu tried %d found %d book %zu work %llu\n",r+1,q.size(),tr,ok,B.order.size(),(unsigned long long)W);}}
// GUIDE: practice decides which known functions are combined next; everything that is built is kept.
 // fb=2: the useful set is re-chosen every round with the newest book. fb=1: chosen after round 1, then frozen. fb=0: chosen by cost only (no practice signal).
 if(arm=="GUIDE"){int fb=N("fb",2);Book S0;if(fb==6){S0.t=B.t;S0.vs=B.vs;S0.vx=B.vx;S0.use=B.use;S0.order=B.order;for(int i=0;i<3;i++)S0.leaf[i]=B.leaf[i];for(int i:B.order)S0.at.set(hv(B.v(i)),i);} // fb=6: practice is always simplified with the start book
  double rf=N("read",0.2);auto pr=load(a["practice"]);for(size_t i=pr.size();i>1;i--)swap(pr[i-1],pr[rnd()%i]);vector<uint8_t> mask;unordered_map<int,double> sc;vector<int> rank;
  const int GEN=N("gen",R);for(int r=0;r<R&&r<GEN;r++){u64 beg=W,end=P*(r+1)/R;if(fb==2||fb==6||(fb==1&&r==0)){u64 cap=beg+(u64)((end-beg)*rf);size_t lo=pr.size()*r/R,hi=pr.size()*(r+1)/R,nr=0;sc.clear();
     for(size_t i=lo;i<hi&&W<cap;i++,nr++){G g;istringstream s(pr[i]);int root=rd(g,s);root=rewrite(g,root,fb==6?S0:B);vector<Win> ws;windows(g,root,B,ws);unordered_set<int> one;for(auto&w:ws){int j=B.look(w.v);if(j<0&&w.cost<=8)j=[&]{unordered_map<int,int> m;for(int q=0;q<3;q++)if(w.lf[q]>=0)m[w.lf[q]]=B.get(hv(B.leaf[q]));function<int(int)> cp=[&](int y)->int{auto it=m.find(y);if(it!=m.end())return it->second;auto&z=g.n[y];if(z.op=='c')return m[y]=B.con(z.c);int p=cp(z.a),q=z.b<0?-1:cp(z.b);return m[y]=B.add(z.op,p,q,true);};return cp(w.node);}();if(j>=0&&one.insert(j).second){sc[j]+=1;}}}
     vector<pair<double,int>> q;for(auto&z:sc)q.push_back({-z.second,z.first});sort(q.begin(),q.end());rank.clear();unordered_set<int> in;auto ad=[&](int i){if(in.insert(i).second)rank.push_back(i);};for(int i:B.order)if(B.t[i].cost==0)ad(i);static const int PM[5][3]={{0,2,1},{1,0,2},{1,2,0},{2,0,1},{2,1,0}};for(auto&x:q){if(rank.size()>6000||W>cap+(end-cap)/10)break;ad(x.second);B.use[x.second]+=(int)sc[x.second];for(auto&p:PM){unordered_map<int,int> m;int k=B.perm(x.second,p,m);ad(k);B.use[k]+=(int)sc[x.second];}}for(int i:B.order)if(B.t[i].cost<=2)ad(i);fprintf(stderr,"  read %zu, scored %zu\n",nr,q.size());}
   else if(fb==0){rank=B.order;}
   // controls. fb=3: practice only supplies how often each operator occurs; terms are ranked by those counts. fb=4: a fixed preference written by hand.
   else if(fb==3||fb==4){static map<char,double> oc;u64 cap=beg+(u64)((end-beg)*rf);if(fb==3)for(size_t i=pr.size()*r/R;i<pr.size()*(r+1)/R&&W<cap;i++){G g;istringstream s(pr[i]);int root=rd(g,s);root=rewrite(g,root,B);unordered_set<int> c;g.cone(root,c);for(int y:c)oc[g.n[y].op]+=1;}
    double tot=8;for(auto&z:oc)tot+=z.second;vector<float> sc3(B.t.size());vector<char> bw(B.t.size());for(size_t i=0;i<B.t.size();i++){auto&x=B.t[i];if(x.op=='v'||x.op=='c'){bw[i]=1;continue;}bw[i]=(x.op=='&'||x.op=='|'||x.op=='^'||x.op=='~')&&bw[x.a]&&(x.b<0||bw[x.b]);sc3[i]=sc3[x.a]+(x.b<0?0:sc3[x.b])+(fb==3?-log((oc[x.op]+1)/tot):1);}
    if(fb==4)for(size_t i=0;i<B.t.size();i++)if(bw[i])sc3[i]*=0.5f;rank=B.order;stable_sort(rank.begin(),rank.end(),[&](int a,int b){return sc3[a]<sc3[b];});}
   // combine members of the useful set with each other, best first, skipping pairs already combined in an earlier round
   size_t z0=B.t.size();size_t k=0;for(;k<rank.size()&&W<end;k++){int x=rank[k];if(mask.size()<B.t.size())mask.resize(max(B.t.size()+1,(size_t)7000000),0);bool old=mask[x];mask[x]|=1u<<r;if(!old){B.add('~',x,-1);B.add('n',x,-1);}for(size_t j=0;j<=k&&W<end;j++){int y=rank[j];if(old&&(mask[x]&mask[y]&((1u<<r)-1)))continue;for(char o:{'+','-','*','&','|','^'})B.add(o,x,y);B.add('-',y,x);}}
   B.sortit(ord&&fb>0);int mc=0;for(auto&t:B.t)mc=max(mc,(int)t.cost);fprintf(stderr,"round %d: combined %zu of %zu, new %zu, book %zu, deepest %d, work %llu\n",r+1,k,rank.size(),B.t.size()-z0,B.t.size(),mc,(unsigned long long)W);}}
 const clock_t C1=clock();u64 used=W;auto te=load(a["test"]);u64 b=Bt+(arm=="DIRECT"?P/te.size():0);if(arm=="DIRECT")per=max<u64>(per,b/4);
 B.jr=true;const size_t z0=B.t.size();for(auto&l:te){B.undo(z0);G g;istringstream s(l);int root=rd(g,s);u64 w0=W;int r=N("own",0)?own(g,root,B,b,per):improve(g,root,B,b,per);bool ok=true;for(int k=0;k<200&&ok;k++){u64 in[16];for(auto&x:in)x=k%4?rnd():rnd()>>(rnd()&63);unordered_map<int,u64> m,n;ok=ev(g,root,in,m)==ev(g,r,in,n);}if(!ok)r=root;printf("%d\t%d\t%d\t%llu\t%s\n",g.cost(root),g.cost(r),(int)ok,(unsigned long long)(W-w0),wr(g,r).c_str());}
 fprintf(stderr,"practice work %llu, test work %llu\n",(unsigned long long)used,(unsigned long long)(W-used));fprintf(stderr,"cpu start %.2f practice %.2f test %.2f\n",(double)C0/CLOCKS_PER_SEC,(double)(C1-C0)/CLOCKS_PER_SEC,(double)(clock()-C1)/CLOCKS_PER_SEC);}
