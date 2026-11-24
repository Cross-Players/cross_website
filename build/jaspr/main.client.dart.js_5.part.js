((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var B,H,D,I,E,A={
lz(d,e){return new A.aF(d,e,null)},
aF:function aF(d,e,f){this.c=d
this.d=e
this.a=f},
eB:function eB(){this.d=!1
this.c=this.a=null},
hn:function hn(d){this.a=d},
hr:function hr(d){this.a=d},
hs:function hs(d){this.a=d},
hp:function hp(d){this.a=d},
hq:function hq(d){this.a=d},
ho:function ho(d){this.a=d},
bH:function bH(d){this.a=d},
e4:function e4(){this.d=!1
this.c=this.a=null},
fK:function fK(d){this.a=d},
fJ:function fJ(d){this.a=d},
kd(d,e,f,g){return new A.eQ(d,g,e,f,null)},
eP:function eP(d,e,f){this.d=d
this.w=e
this.a=f},
eT:function eT(d,e,f,g,h){var _=this
_.c=d
_.d=e
_.f=f
_.w=g
_.a=h},
eQ:function eQ(d,e,f,g,h){var _=this
_.c=d
_.e=e
_.f=f
_.w=g
_.a=h},
eV:function eV(d,e){this.w=d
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
A.aF.prototype={
aG(){return new A.eB()}}
A.eB.prototype={
cn(){if(this.d)this.a_(new A.hn(this))},
v(a0){var x,w,v,u,t,s,r,q=this,p=null,o=q.a.c,n=new A.hr(o),m=new A.hs(o),l=n.$1(C.a0),k=m.$1("/about"),j=n.$1(C.a5),i=m.$1("/#services"),h=n.$1(C.a3),g=m.$1("/#work"),f=n.$1(C.a6),e=m.$1("/products"),d=C.N.n(0,o)
if(d==null)d="Blog"
x=o==="vi"?"https://www.crosstechedu.com/blog/":"https://www.crosstechedu.com/en/blog/"
w=[new B.aM(k,l),new B.aM(i,j),new B.aM(g,h),new B.aM(e,f),new B.aM(x,d)]
l=q.d?"x-header is-open":"x-header"
k=y.c
j=E.db(B.b([new B.v(n.$1(C.V),p)],k),p,"x-skip",p,"#main")
i=m.$1("/")
h=y.g
g=B.u(["aria-label",n.$1(C.a1)],h,h)
i=E.db(B.b([A.kd("",40,"/images/x_cross_240.webp",40),new A.eV(B.b([new B.v("Cross Tech Edu",p)],k),p)],k),g,"x-brand",p,i)
g=B.u(["aria-label","Main"],h,h)
f=B.b([],k)
for(e=y.a,v=0;v<5;++v){u=w[v]
d=B.u(["click",new A.hp(q)],h,e)
f.push(E.db(B.b([new B.v(u.b,p)],k),p,p,d,u.a))}e=B.u(["role","group","aria-label",n.$1(C.X)],h,h)
d=B.b([],k)
for(v=0;v<4;++v){t=G.L[v]
x=D.iW(q.a.d,t)
s=B.K(h,h)
s.j(0,"hreflang",t)
s.j(0,"lang",t)
if(t===o)s.j(0,"aria-current","true")
r=C.O.n(0,t)
r.toString
s.j(0,"title",r)
d.push(E.db(B.b([new B.v(t.toUpperCase(),p)],k),s,p,p,x))}e=D.ad(d,e,"x-langs",p)
d=m.$1("/#contact")
d=E.db(B.b([new B.v(n.$1(C.Y),p)],k),p,"x-btn x-btn-primary x-cta",p,d)
h=B.u(["aria-label",n.$1(C.a7),"aria-expanded",""+q.d,"aria-controls","site-nav"],h,h)
return new A.eP(l,B.b([j,D.ad(B.b([i,new A.eT("site-nav","x-nav",g,f,p),D.ad(B.b([e,C.aa,d,D.eJ(B.b([new F.dR(q.d?'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" aria-hidden="true"><path d="M6 6l12 12M18 6L6 18"/></svg>':'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" aria-hidden="true"><path d="M4 7h16M4 12h16M4 17h16"/></svg>',p)],k),h,"x-menu-btn",p,new A.hq(q),p)],k),p,"x-tools",p)],k),p,"x-bar",p)],k),p)}}
A.bH.prototype={
aG(){return new A.e4()}}
A.e4.prototype={
aJ(){this.bp()
this.d=B.x(B.r(B.i(b.G.document).documentElement).className)==="dark"},
v(d){var x=null,w=y.c,v=B.b([],w),u=this.d?"dark":"light",t=y.g
v.push(new F.b6(G.m,B.u(["class",u],t,t),I.k,x))
t=B.u(["aria-label","Theme Toggle"],t,t)
u=F.br(x,new F.a9("px",30),x,x,x,x,x,x)
v.push(D.eJ(B.b([A.kd("",24,this.d?"/images/moon.svg":"/images/sun.svg",24)],w),t,"theme-toggle",x,new A.fK(this),u))
return new D.aW(v,x)}}
A.eP.prototype={
v(d){var x=null
return new B.G("header",x,this.d,x,x,x,this.w,x)}}
A.eT.prototype={
v(d){var x=this
return new B.G("nav",x.c,x.d,null,x.f,null,x.w,null)}}
A.eQ.prototype={
v(d){var x,w=this,v=null,u=y.g
u=B.K(u,u)
u.j(0,"alt",w.c)
x=H.i.i(w.e)
u.j(0,"width",x)
x=H.i.i(w.f)
u.j(0,"height",x)
u.j(0,"src",w.w)
return new B.G("img",v,v,v,u,v,v,v)}}
A.eV.prototype={
v(d){var x=null
return new B.G("span",x,x,x,x,x,this.w,x)}}
var z=a.updateTypes([])
A.hn.prototype={
$0(){return this.a.d=!1},
$S:0}
A.hr.prototype={
$1(d){return D.km(d,this.a)},
$S:10}
A.hs.prototype={
$1(d){return D.iW(d,this.a)},
$S:39}
A.hp.prototype={
$1(d){B.i(d)
return this.a.cn()},
$S:3}
A.hq.prototype={
$0(){var x=this.a
return x.a_(new A.ho(x))},
$S:0}
A.ho.prototype={
$0(){var x=this.a
return x.d=!x.d},
$S:0}
A.fK.prototype={
$0(){var x,w=this.a
w.a_(new A.fJ(w))
x=B.i(b.G.document)
x.cookie="active-theme="+(w.d?"dark":"light")+"; path=/; max-age=31536000"},
$S:0}
A.fJ.prototype={
$0(){var x=this.a
x.d=!x.d},
$S:0};(function inheritance(){var x=a.inheritMany
x(D.a1,[A.aF,A.bH])
x(D.R,[A.eB,A.e4])
x(B.aU,[A.hn,A.hq,A.ho,A.fK,A.fJ])
x(B.ae,[A.hr,A.hs,A.hp])
x(D.A,[A.eP,A.eT,A.eQ,A.eV])})()
B.bs(b.typeUniverse,JSON.parse('{"aF":{"a1":[],"h":[]},"eB":{"R":["aF"],"R.T":"aF"},"bH":{"a1":[],"h":[]},"e4":{"R":["bH"],"R.T":"bH"},"eP":{"A":[],"h":[]},"eT":{"A":[],"h":[]},"eQ":{"A":[],"h":[]},"eV":{"A":[],"h":[]}}'))
var y={p:B.D("ax<a,a>"),c:B.D("p<h>"),g:B.D("a"),a:B.D("~(l)")};(function constants(){C.Q={en:0,vi:1,ko:2,ja:3}
C.N=new B.ax(C.Q,["Blog","Blog","\ube14\ub85c\uadf8","\u30d6\u30ed\u30b0"],y.p)
C.O=new B.ax(G.T,["English","Ti\u1ebfng Vi\u1ec7t","\u65e5\u672c\u8a9e","\ud55c\uad6d\uc5b4"],y.p)
C.V=new B.P(["Skip to content","\u672c\u6587\u3078\u30b9\u30ad\u30c3\u30d7","\ubcf8\ubb38\uc73c\ub85c \uac74\ub108\ub6f0\uae30","B\u1ecf qua t\u1edbi n\u1ed9i dung"])
C.X=new B.P(["Language","\u8a00\u8a9e","\uc5b8\uc5b4","Ng\xf4n ng\u1eef"])
C.Y=new B.P(["Get a quote","\u898b\u7a4d\u3082\u308a\u4f9d\u983c","\uacac\uc801 \uc694\uccad","Nh\u1eadn b\xe1o gi\xe1"])
C.a0=new B.P(["About","\u4f1a\u793e\u6982\u8981","\ud68c\uc0ac \uc18c\uac1c","V\u1ec1 ch\xfang t\xf4i"])
C.a1=new B.P(["Cross Tech Edu home","Cross Tech Edu \u30db\u30fc\u30e0","Cross Tech Edu \ud648","Trang ch\u1ee7 Cross Tech Edu"])
C.a3=new B.P(["Work","\u5b9f\u7e3e","\ud3ec\ud2b8\ud3f4\ub9ac\uc624","D\u1ef1 \xe1n"])
C.a5=new B.P(["Services","\u30b5\u30fc\u30d3\u30b9","\uc11c\ube44\uc2a4","D\u1ecbch v\u1ee5"])
C.a6=new B.P(["Products","\u81ea\u793e\u88fd\u54c1","\uc790\uccb4 \uc81c\ud488","S\u1ea3n ph\u1ea9m"])
C.a7=new B.P(["Menu","\u30e1\u30cb\u30e5\u30fc","\uba54\ub274","Menu"])
C.aa=new A.bH(null)})()};
(a=>{a["sf2HAmHj/9U5E95Ce61rG0Yeruw="]=a.current})($__dart_deferred_initializers__);
//# sourceMappingURL=main.client.dart.js_5.part.js.map
