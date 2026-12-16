/* Audit side independent chamber traversal, R33-R37. Standard C11, no solver.
   Axis cells fix support ranks. Dynamic program uses ONLY the order of rows,
   singleton flags and two endpoint contacts, with no linear feasibility test.
   The second pass tests linear feasibility by the generators of a cone. */
extern int scanf(const char *,...);
extern int printf(const char *,...);
extern void *calloc(unsigned long long,unsigned long long);
extern void exit(int);
typedef unsigned long long W;
typedef long long I;
typedef unsigned int B;
enum {RMAX=9,CMAX=19,DEP=25,MASK=7,VERT=384,SAFE=1<<24};
#define MUST(q) do {if(!(q)){printf("Fail at %d\n",__LINE__);exit(2);}}while(0)
_Static_assert(sizeof(int)==4 && sizeof(I)==8, "32-64");
static int r,c,npat,words,peak,verts;
static W visits,transitions,cuts,late,leaves,shapes;
typedef struct {W x[MASK];} Bit;
typedef struct {B gaps;int z[DEP];} Ray;
typedef struct {int n;Ray a[VERT];} Cone;
typedef struct {int rem,done[RMAX],idx;} Shape;
typedef struct {int rows; Shape to; Bit permitted;} Edge;
typedef struct {B seen;Bit good[DEP+1];Edge *e;int count;} Cache;
static Bit all,one[RMAX][CMAX],special[RMAX][CMAX],contact[RMAX][CMAX],lastPair[RMAX][CMAX];
static int um[64*MASK],vm[64*MASK],choose[32][32],xr[RMAX],yr[CMAX];
static Cache *q;
static Cone pool[DEP+1][2];
static int idx(const Shape *s){
    int h=0;
    for(int i=0;i<r;i++)h+=choose[s->done[i]+r-1-i][r-i];
    return h;
}
static int nonempty(const Bit *b){
    for(int j=0;j<words;j++)if(b->x[j])return 1;
    return 0;
}
static void mark(Bit *b,int id){b->x[id/64]|=1ULL<<(id%64);}
static void edges(const Shape *s,Cache *v){
    int cells=0,w=1;
    for(int i=0;i<r;i++)if(s->done[i]<c&&(!i||s->done[i]<s->done[i-1])){
        cells|=1<<i;w*=2;
    }
    v->e=calloc(w,sizeof(Edge));MUST(v->e);shapes++;
    for(int g=cells;g;g=(g-1)&cells){
        int lone=!(g&(g-1));
        Edge *e=v->e+v->count;
        e->rows=g;e->to=*s;e->permitted=all;
        int u=-1,b=-1;
        for(int bits=g;bits;bits&=bits-1){
            int i=__builtin_ctz((B)bits),j=e->to.done[i]++;
            e->to.rem--;
            if(i==0)b=j;
            if(!j)u=i;
            for(int k=0;k<words;k++){
                W mask=one[i][j].x[k];
                e->permitted.x[k]&=(lone?mask:~mask)&~special[i][j].x[k];
            }
        }
        /* Exceptional contacts must be taken in exactly their two-cell block. */
        if(__builtin_popcount((B)g)==2){
            if(u>=0&&b>=0)for(int k=0;k<words;k++)e->permitted.x[k]|=contact[u][b].x[k];
            if((g>>(r-1))&1){
                int i=__builtin_ctz((B)g),j=s->done[r-1];
                if(s->done[i]==c-1)for(int k=0;k<words;k++)
                    e->permitted.x[k]|=lastPair[i][j].x[k];
            }
        }
        if(nonempty(&e->permitted)){
            e->to.idx=idx(&e->to);
            v->count++;
        }
    }
}
static const Bit *suffix(const Shape *s,int left){
    Cache *v=q+s->idx;
    Bit *ans=v->good+left;
    if((v->seen>>left)&1)return ans;
    v->seen|=1u<<left;
    if(!left){if(!s->rem)*ans=all;return ans;}
    if(left>s->rem)return ans;
    for(int i=0;i<r;i++)if(s->done[i]<c&&r-i+c-s->done[i]-1>left)return ans;
    if(!v->e)edges(s,v);
    for(int h=0;h<v->count;h++){
        Edge *e=v->e+h;
        const Bit *b=suffix(&e->to,left-1);
        for(int k=0;k<words;k++)ans->x[k]|=b->x[k]&e->permitted.x[k];
    }
    return ans;
}
static int gcd(int a,int b){while(b){int x=a%b;a=b;b=x;}return a;}
static I gcd64(I a,I b){while(b){I x=a%b;a=b;b=x;}return a;}
static void add(Cone *d,const Ray *u){
    for(int i=0;i<d->n;){
        B a=d->a[i].gaps,b=u->gaps;
        if((a&b)==a)return;
        if((a&b)==b)d->a[i]=d->a[--d->n];else i++;
    }
    MUST(d->n<VERT);
    d->a[d->n++]=*u;
    if(d->n>verts)verts=d->n;
}
static int meet(const Cone *s,Cone *d,int h,int x,int y,int append){
    int a[VERT],b[VERT],na=0,nb=0,delta[VERT];
    int last=h-append;
    B allbits=0;
    d->n=0;
    for(int k=0;k<s->n;k++){
        const Ray *u=s->a+k;
        int t=u->z[x]+u->z[y]-u->z[last];
        delta[k]=t;
        if(t>0)a[na++]=k;
        if(t<0)b[nb++]=k;
        if(!t||(t>0&&append)){
            Ray *v=d->a+d->n++;
            *v=*u;
            if(append){
                v->z[h]=u->z[last]+t;MUST(v->z[h]<SAFE);
                if(v->z[h]>peak)peak=v->z[h];
                if(t)v->gaps|=1u<<(h-1);
            }
            allbits|=v->gaps;
        }
    }
    if(append&&!na)return 0;
    for(int i=0;i<na;i++)for(int j=0;j<nb;j++){
        const Ray *u=&s->a[a[i]],*v=&s->a[b[j]];
        I m=-delta[b[j]],n=delta[a[i]],g=0,w[DEP];
        Ray z={0};
        z.gaps=u->gaps|v->gaps;allbits|=z.gaps;
        for(int k=0;k<=last;k++){
            w[k]=m*u->z[k]+n*v->z[k];g=gcd64(g,w[k]);
        }
        MUST(g>0);
        for(int k=0;k<=last;k++){
            I val=w[k]/g;MUST(val>=0&&val<SAFE);z.z[k]=(int)val;
        }
        if(append)z.z[h]=z.z[last];
        if(z.z[h]>peak)peak=z.z[h];
        add(d,&z);
    }
    return allbits==(1u<<h)-1;
}
static const Cone *advance(int h,const Shape *s,const Cone *p,int inner){
    Cone *d=&pool[h][0];
    if(!inner){
        MUST(p->n<VERT);
        d->n=p->n+1;
        for(int i=0;i<p->n;i++){
            d->a[i]=p->a[i];d->a[i].z[h]=d->a[i].z[h-1];
        }
        d->a[p->n]=(Ray){.gaps=1u<<(h-1)};d->a[p->n].z[h]=1;
        return d;
    }
    int append=1;
    for(int g=inner;g;g&=g-1){
        int i=__builtin_ctz((B)g);
        if(!meet(p,d,h,xr[i],yr[s->done[i]],append))return 0;
        p=d;d=(d==&pool[h][0]?&pool[h][1]:&pool[h][0]);append=0;
    }
    return p;
}
static void walk(int h,int size,const Shape *s,const Cone *p,Bit allow){
    visits++;
    if(size==h){
        MUST(s->rem==0&&p->n>0);
        int id=-1;
        for(int i=0;i<npat;i++)if((allow.x[i/64]>>(i%64))&1){MUST(id<0);id=i;}
        MUST(id>=0);
        int z[DEP]={0},fac=0;
        for(int i=0;i<h;i++){
            I tot=0;
            for(int k=0;k<p->n;k++)tot+=p->a[k].z[i];
            MUST(tot<2147483647);z[i]=(int)tot;
            if(i)MUST(z[i]>z[i-1]);
            fac=gcd(fac,z[i]);
        }
        MUST(fac>0);
        printf("T %d %d %d %d",size,p->n,um[id],vm[id]);
        for(int i=0;i<r;i++)printf(" %d",z[xr[i]]/fac);
        for(int j=0;j<c;j++)printf(" %d",z[yr[j]]/fac);
        printf("\n");leaves++;return;
    }
    for(int i=1;i<r;i++){
        int j=s->done[i];
        if(!j||j>=c||j>=s->done[i-1])continue;
        int ok=0;
        for(int k=0;k<p->n;k++){
            const int *z=p->a[k].z;
            if(z[xr[i]]+z[yr[j]]>z[h-1]){ok=1;break;}
        }
        if(!ok){late++;return;}
    }
    const Cache *v=&q[s->idx];
    for(int i=0;i<v->count;i++){
        Edge *e=v->e+i;
        Bit permitted={{0}};
        const Bit *b=suffix(&e->to,size-h-1);
        W flag=0;
        for(int k=0;k<words;k++){
            permitted.x[k]=allow.x[k]&e->permitted.x[k]&b->x[k]; flag|=permitted.x[k];
        }
        if(!flag)continue;
        int inner=e->rows;
        for(int g=inner;g;g&=g-1){
            int a=__builtin_ctz((B)g),j=s->done[a];
            if(!a){yr[j]=h;inner&=~1;}
            if(!j){xr[a]=h;inner&=~(1<<a);}
        }
        transitions++;
        const Cone *t=advance(h,s,p,inner);
        if(t)walk(h+1,size,&e->to,t,permitted);else cuts++;
    }
}
int main(void){
    MUST(scanf("%d%d%d",&r,&c,&npat)==3&&r>=4&&r<=RMAX&&c>=r&&c<=CMAX&&npat>=0&&npat<=64*MASK);
    words=(npat+63)/64;
    for(int k=0;k<npat;k++){
        MUST(scanf("%d%d",um+k,vm+k)==2);
        mark(&all,k);
        int f=0,l=r-1,g=0,t=c-1;
        for(int i=0;i<r;i++)for(int j=0;j<c;j++)if((um[k]>>i)&(vm[k]>>j)&1)mark(&one[i][j],k);
        while(f<r&&((um[k]>>f)&1))f++;
        while(l>=0&&((um[k]>>l)&1))l--;
        while(g<c&&((vm[k]>>g)&1))g++;
        while(t>=0&&((vm[k]>>t)&1))t--;
        MUST(0<f&&f<l&&l<r-1&&0<g&&g<t&&t<c-1);
        mark(&special[f][0],k);mark(&special[0][g],k);
        mark(&special[l][c-1],k);mark(&special[r-1][t],k);
        mark(&contact[f][g],k);mark(&lastPair[l][t],k);
    }
    for(int i=0;i<32;i++){choose[i][0]=1;for(int j=1;j<=i;j++)choose[i][j]=choose[i-1][j-1]+choose[i-1][j];}
    q=calloc(choose[r+c][r],sizeof(Cache));MUST(q);
    Shape s={.rem=r*c-1,.done={1}};s.idx=idx(&s);
    Cone z={0};
    for(int size=24;size<=25;size++){
        if(2*r+c>size+2)continue;
        const Bit *x=suffix(&s,size-1);
        if(nonempty(x))walk(1,size,&s,&z,*x);
    }
    printf("S %d %d %d %llu %llu %llu %llu %llu %llu %d %d\n",r,c,npat,visits,transitions,cuts,late,leaves,shapes,peak,verts);
    return 0;
}
