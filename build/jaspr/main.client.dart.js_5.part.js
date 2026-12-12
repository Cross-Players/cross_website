((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var B,H,D,I,E,A={
lB(d,e){return new A.aG(d,e,null)},
aG:function aG(d,e,f){this.c=d
this.d=e
this.a=f},
eE:function eE(){this.d=!1
this.c=this.a=null},
hp:function hp(d){this.a=d},
ht:function ht(d){this.a=d},
hu:function hu(d){this.a=d},
hr:function hr(d){this.a=d},
hs:function hs(d){this.a=d},
hq:function hq(d){this.a=d},
bH:function bH(d){this.a=d},
e7:function e7(){this.d=!1
this.c=this.a=null},
fM:function fM(d){this.a=d},
fL:function fL(d){this.a=d},
kf(d,e,f,g){return new A.eT(d,g,e,f,null)},
eS:function eS(d,e,f){this.d=d
this.w=e
this.a=f},
eV:function eV(d,e,f,g,h){var _=this
_.c=d
_.d=e
_.f=f
_.w=g
_.a=h},
eT:function eT(d,e,f,g,h){var _=this
_.c=d
_.e=e
_.f=f
_.w=g
_.a=h},
eX:function eX(d,e){this.w=d
this.a=e}},C,F,G
B=c[0]
H=c[2]
D=c[9]
I=c[11]
E=c[6]
A=a.updateHolder(c[4],A)
C=c[12]
F=c[8]
G=c[13]
A.aG.prototype={
aG(){return new A.eE()}}
A.eE.prototype={
cp(){if(this.d)this.a0(new A.hp(this))},
v(a0){var x,w,v,u,t,s,r,q=this,p=null,o=q.a.c,n=new A.ht(o),m=new A.hu(o),l=n.$1(C.a2),k=m.$1("/about"),j=n.$1(C.a7),i=m.$1("/#services"),h=n.$1(C.a5),g=m.$1("/#work"),f=n.$1(C.a8),e=m.$1("/products"),d=C.R.l(0,o)
if(d==null)d="Blog"
x=[new B.aN(k,l),new B.aN(i,j),new B.aN(g,h),new B.aN(e,f),new B.aN(m.$1("/blog"),d)]
l=q.d?"x-header is-open":"x-header"
k=y.c
j=E.dd(B.b([new B.v(n.$1(C.X),p)],k),p,"x-skip",p,"#main")
i=m.$1("/")
h=y.g
g=B.t(["aria-label",n.$1(C.a3)],h,h)
i=E.dd(B.b([A.kf("",40,"/images/x_cross_240.webp",40),new A.eX(B.b([new B.v("Cross Tech Edu",p)],k),p)],k),g,"x-brand",p,i)
g=B.t(["aria-label","Main"],h,h)
f=B.b([],k)
for(e=y.a,w=0;w<5;++w){v=x[w]
d=B.t(["click",new A.hr(q)],h,e)
f.push(E.dd(B.b([new B.v(v.b,p)],k),p,p,d,v.a))}e=B.t(["role","group","aria-label",n.$1(C.Z)],h,h)
d=B.b([],k)
for(w=0;w<4;++w){u=G.P[w]
t=D.iY(q.a.d,u)
s=B.K(h,h)
s.j(0,"hreflang",u)
s.j(0,"lang",u)
if(u===o)s.j(0,"aria-current","true")
r=C.S.l(0,u)
r.toString
s.j(0,"title",r)
d.push(E.dd(B.b([new B.v(u.toUpperCase(),p)],k),s,p,p,t))}e=D.af(d,e,"x-langs",p)
d=m.$1("/#contact")
d=E.dd(B.b([new B.v(n.$1(C.a_),p)],k),p,"x-btn x-btn-primary x-cta",p,d)
h=B.t(["aria-label",n.$1(C.a9),"aria-expanded",""+q.d,"aria-controls","site-nav"],h,h)
return new A.eS(l,B.b([j,D.af(B.b([i,new A.eV("site-nav","x-nav",g,f,p),D.af(B.b([e,C.ac,d,D.eM(B.b([new F.dU(q.d?'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" aria-hidden="true"><path d="M6 6l12 12M18 6L6 18"/></svg>':'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" aria-hidden="true"><path d="M4 7h16M4 12h16M4 17h16"/></svg>',p)],k),h,"x-menu-btn",p,new A.hs(q),p)],k),p,"x-tools",p)],k),p,"x-bar",p)],k),p)}}
A.bH.prototype={
aG(){return new A.e7()}}
A.e7.prototype={
aJ(){this.bp()
this.d=B.x(B.r(B.i(b.G.document).documentElement).className)==="dark"},
v(d){var x=null,w=y.c,v=B.b([],w),u=this.d?"dark":"light",t=y.g
v.push(new F.b6(G.m,B.t(["class",u],t,t),I.k,x))
t=B.t(["aria-label","Theme Toggle"],t,t)
u=F.br(x,new F.aa("px",30),x,x,x,x,x,x)
v.push(D.eM(B.b([A.kf("",24,this.d?"/images/moon.svg":"/images/sun.svg",24)],w),t,"theme-toggle",x,new A.fM(this),u))
return new D.aW(v,x)}}
A.eS.prototype={
v(d){var x=null
return new B.H("header",x,this.d,x,x,x,this.w,x)}}
A.eV.prototype={
v(d){var x=this
return new B.H("nav",x.c,x.d,null,x.f,null,x.w,null)}}
A.eT.prototype={
v(d){var x,w=this,v=null,u=y.g
u=B.K(u,u)
u.j(0,"alt",w.c)
x=H.i.i(w.e)
u.j(0,"width",x)
x=H.i.i(w.f)
u.j(0,"height",x)
u.j(0,"src",w.w)
return new B.H("img",v,v,v,u,v,v,v)}}
A.eX.prototype={
v(d){var x=null
return new B.H("span",x,x,x,x,x,this.w,x)}}
var z=a.updateTypes([])
A.hp.prototype={
$0(){return this.a.d=!1},
$S:0}
A.ht.prototype={
$1(d){return D.ko(d,this.a)},
$S:10}
A.hu.prototype={
$1(d){return D.iY(d,this.a)},
$S:39}
A.hr.prototype={
$1(d){B.i(d)
return this.a.cp()},
$S:3}
A.hs.prototype={
$0(){var x=this.a
return x.a0(new A.hq(x))},
$S:0}
A.hq.prototype={
$0(){var x=this.a
return x.d=!x.d},
$S:0}
A.fM.prototype={
$0(){var x,w=this.a
w.a0(new A.fL(w))
x=B.i(b.G.document)
x.cookie="active-theme="+(w.d?"dark":"light")+"; path=/; max-age=31536000"},
$S:0}
A.fL.prototype={
$0(){var x=this.a
x.d=!x.d},
$S:0};(function inheritance(){var x=a.inheritMany
x(D.a1,[A.aG,A.bH])
x(D.S,[A.eE,A.e7])
x(B.aU,[A.hp,A.hs,A.hq,A.fM,A.fL])
x(B.ag,[A.ht,A.hu,A.hr])
x(D.A,[A.eS,A.eV,A.eT,A.eX])})()
B.bs(b.typeUniverse,JSON.parse('{"aG":{"a1":[],"h":[]},"eE":{"S":["aG"],"S.T":"aG"},"bH":{"a1":[],"h":[]},"e7":{"S":["bH"],"S.T":"bH"},"eS":{"A":[],"h":[]},"eV":{"A":[],"h":[]},"eT":{"A":[],"h":[]},"eX":{"A":[],"h":[]}}'))
var y={p:B.C("a8<a,a>"),c:B.C("p<h>"),g:B.C("a"),a:B.C("~(l)")};(function constants(){C.U={en:0,vi:1,ko:2,ja:3}
C.R=new B.a8(C.U,["Blog","Blog","\ube14\ub85c\uadf8","\u30d6\u30ed\u30b0"],y.p)
C.S=new B.a8(G.v,["English","Ti\u1ebfng Vi\u1ec7t","\u65e5\u672c\u8a9e","\ud55c\uad6d\uc5b4"],y.p)
C.X=new B.Q(["Skip to content","\u672c\u6587\u3078\u30b9\u30ad\u30c3\u30d7","\ubcf8\ubb38\uc73c\ub85c \uac74\ub108\ub6f0\uae30","B\u1ecf qua t\u1edbi n\u1ed9i dung"])
C.Z=new B.Q(["Language","\u8a00\u8a9e","\uc5b8\uc5b4","Ng\xf4n ng\u1eef"])
C.a_=new B.Q(["Get a quote","\u898b\u7a4d\u3082\u308a\u4f9d\u983c","\uacac\uc801 \uc694\uccad","Nh\u1eadn b\xe1o gi\xe1"])
C.a2=new B.Q(["About","\u4f1a\u793e\u6982\u8981","\ud68c\uc0ac \uc18c\uac1c","V\u1ec1 ch\xfang t\xf4i"])
C.a3=new B.Q(["Cross Tech Edu home","Cross Tech Edu \u30db\u30fc\u30e0","Cross Tech Edu \ud648","Trang ch\u1ee7 Cross Tech Edu"])
C.a5=new B.Q(["Work","\u5b9f\u7e3e","\ud3ec\ud2b8\ud3f4\ub9ac\uc624","D\u1ef1 \xe1n"])
C.a7=new B.Q(["Services","\u30b5\u30fc\u30d3\u30b9","\uc11c\ube44\uc2a4","D\u1ecbch v\u1ee5"])
C.a8=new B.Q(["Products","\u81ea\u793e\u88fd\u54c1","\uc790\uccb4 \uc81c\ud488","S\u1ea3n ph\u1ea9m"])
C.a9=new B.Q(["Menu","\u30e1\u30cb\u30e5\u30fc","\uba54\ub274","Menu"])
C.ac=new A.bH(null)})()};
(a=>{a["NVDqXLlv6Yenmg7rj5sn1hBDLAA="]=a.current})($__dart_deferred_initializers__);
//# sourceMappingURL=main.client.dart.js_5.part.js.map
