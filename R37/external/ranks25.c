/* Audit extension of R31 for 24 and 25 output terms. Enumerate rank tables without unit-mask loops, reflected quotients,
   prescribed last contacts, a degree bound or a list of generating rays.
   This standalone C11 program only requires the C runtime. */
extern int printf(const char *, ...);
extern int atoi(const char *);
extern void exit(int);
typedef unsigned long long Count;
typedef long long Wide;
enum {L=27, LIMIT=1<<23};
static void fail(int line) { printf("STOP %d\n",line); exit(2); }
#define CHECK(t) do { if (!(t)) fail(__LINE__); } while(0)
_Static_assert(sizeof(int)==4 && sizeof(Wide)==8, "expected 32/64 bit integers");
static int R,C,cap;
static Count visits,tests,ties,swaps,emptyCuts,lowerCuts,forcedCuts,leaves;
static int peak;
static int bounded(Wide v) {
    CHECK(-LIMIT < v && v < LIMIT);
    if (v>peak) peak=(int)v;
    if (-v>peak) peak=(int)-v;
    return (int)v;
}
/* z_i = sum_j A[i][j]*gap[free_id[j]]/den.
   Every gap is constrained to be at least 1 by homogeneous rescaling.
   Each update uses a common determinantal denominator, with exact divisions. */
typedef struct {
    int n,den,free_id[L],A[L][L];
} Dict;
typedef struct {
    int done[L],x[L],y[L],ux,uy;
} Grid;
static Dict basis[L];
static Grid grid[L];
static int table[L][L];

static void pivot(Dict *t,int h,int col,int *f,int entering) {
    int a=f[col], D=t->den, sign=a>0 ? 1:-1;
    CHECK(a && D>0);
    int n=t->n, end=n-(entering==0);
    for(int i=1;i<=h;i++) {
        int *p=t->A[i];
        int b=p[col];
        if (!b && a==sign*D) {
            if (!entering) p[col]=p[n-1];
            continue;
        }
        for(int j=0;j<end;j++) {
            if (j==col && entering) continue;
            int k=(j==col ? n-1:j);
            Wide u=(Wide)a*p[k]-(Wide)b*f[k];
            Wide v=u/D;
            CHECK(v*D==u);
            p[j]=bounded(v*sign);
        }
    }
    if (entering) { CHECK(a>0); t->free_id[col]=entering; swaps++; }
    else t->free_id[col]=t->free_id[n-1];
    t->n=end; t->den=bounded(a*sign);
}
/* Solve g_i >= 1 with a dictionary for g_i - 1 >= 0.
   A deficient row with no positive coefficient is an exact obstruction.
   Replace a free coordinate by the first deficient gap. Bland index order.
   A guard exhaustion is a fatal error, never a pruning rule. */
static int strict(Dict *t,int h) {
    int f[L];
    for(int loop=0;loop<500;loop++) {
        int n=t->n, bad=0;
        for(int i=1;i<=h;i++) {
            int delta=0;
            for(int j=0;j<n;j++) delta+=t->A[i][j]-t->A[i-1][j];
            if(delta<t->den){bad=i;break;}
        }
        if (!bad) return 1;
        int k=-1;
        for(int j=0;j<n;j++) {
            f[j]=t->A[bad][j]-t->A[bad-1][j];
            if (f[j]>0 && (k<0 || t->free_id[j]<t->free_id[k])) k=j;
        }
        if(k<0) return 0;
        pivot(t,h,k,f,bad);
    }
    fail(__LINE__);return 0;
}
/* An unchosen known cell must be strictly later. Nonpositive in every
   coordinate is a sufficient certificate for rejection. */
static int later(const Dict *t,int h,int x,int y) {
    for(int k=0;k<t->n;k++)
        if(t->A[x][k]+t->A[y][k]>t->A[h][k]) return 1;
    return 0;
}
static int impose(int h,const Grid *w,int rows) {
    const Dict *s=basis+h-1;
    Dict *t=basis+h;
    int n=s->n;
    tests++;
    t->n=n;t->den=s->den;
    for(int j=0;j<n;j++) t->free_id[j]=s->free_id[j];
    for(int i=0;i<h;i++)
        for(int j=0;j<n;j++) t->A[i][j]=s->A[i][j];
    if (!rows) {
        CHECK(n<h && h<L);
        for(int i=0;i<h;i++)t->A[i][n]=0;
        for(int j=0;j<n;j++)t->A[h][j]=t->A[h-1][j];
        t->A[h][n]=t->den;t->free_id[n]=h;t->n++;
        return 1;
    }
    int r=__builtin_ctz((unsigned)rows);
    int x=w->x[r],y=w->y[w->done[r]];
    for(int j=0;j<n;j++) t->A[h][j]=bounded(t->A[x][j]+t->A[y][j]);
    for(rows&=rows-1;rows;rows&=rows-1) {
        int f[L],pos=-1,neg=-1;
        r=__builtin_ctz((unsigned)rows);
        x=w->x[r];y=w->y[w->done[r]];
        ties++;
        for(int j=0;j<t->n;j++) {
            f[j]=t->A[x][j]+t->A[y][j]-t->A[h][j];
            if(f[j]>0)pos=j;
            if(f[j]<0)neg=j;
        }
        if(pos<0 && neg<0)continue;
        if(pos<0 || neg<0)return 0;
        pivot(t,h,pos,f,0);
    }
    return strict(t,h);
}
/* Count all mandatory singleton cells plus a longest chain of other
   cells in the unfinished upset. Adding any other singleton cannot lower it. */
static int needed(const Grid *w) {
    int dp[L]={0},num=0;
    for(int i=R-1;i>=0;i--) {
        int a=(w->ux>>i)&1;
        for(int j=C-1;j>=w->done[i];j--) {
            int unit=a & (w->uy>>j);
            num+=unit;
            dp[j]=(dp[j]>dp[j+1]?dp[j]:dp[j+1])+1-unit;
        }
        for(int j=w->done[i]-1;j>=0;j--)
            if(dp[j]<dp[j+1])dp[j]=dp[j+1];
    }
    return num+dp[0];
}
static void output(const Grid *w,int h) {
    if (h<24 || R+C>h-1) return;
    if (w->ux==(1<<R)-1 || w->uy==(1<<C)-1)return;
    const Dict *t=basis+h-1;
    int z[L]={0};
    for(int i=1;i<h;i++) {
        for(int j=0;j<t->n;j++) z[i]+=t->A[i][j];
        CHECK(z[i]>z[i-1]);
    }
    printf("T %d %d %d %d",h,t->n,w->ux,w->uy);
    for(int i=0;i<R;i++)for(int j=0;j<C;j++){
        int k=table[i][j];
        CHECK(k>=0 && k<h && z[k]==z[w->x[i]]+z[w->y[j]]);
        printf(" %d",k);
    }
    for(int i=0;i<h;i++)printf(" %d",z[i]);
    printf("\n");leaves++;
}
static void walk(int h) {
    Grid *w=grid+h;
    visits++;
    if(w->done[R-1]==C) { output(w,h); return; }
    if(h>=cap || needed(w)>cap-h){lowerCuts++;return;}
    int any=0,nonunit=0,axis=0;
    int mx=0;
    for(int i=0;i<R;i++){
        int j=w->done[i];
        if(j>=C || (i && j>=w->done[i-1]))continue;
        int k=1<<i;
        if(!i || !j)axis|=k;
        else if(!later(basis+h-1,h-1,w->x[i],w->y[j])){forcedCuts++;return;}
        if(!i || !j || ((w->ux>>i)&(w->uy>>j)&1))any|=k;
        if(!((w->ux>>i)&(w->uy>>j)&1))nonunit|=k;
        mx|=k;
    }
    CHECK(mx!=0);
    int choices=nonunit;
    while(any || choices) {
        int set;
        if(any){set=any & (-any);any^=set;}
        else {
            set=choices; choices=(choices-1)&nonunit;
            if(!(set&(set-1)))continue;
        }
        int inner=set & ~axis;
        if(!impose(h,w,inner)){emptyCuts++;continue;}
        Grid *v=grid+h+1;
        *v=*w;
        int single=!(set&(set-1));
        for(int selected=set;selected;selected&=selected-1){
            int i=__builtin_ctz((unsigned)selected);
            int j=v->done[i]++;
            if(!i){v->y[j]=h;if(single)v->uy|=1<<j;}
            if(!j){v->x[i]=h;if(single)v->ux|=1<<i;}
            table[i][j]=h;
        }
        walk(h+1);
    }
}
int main(int argc,char **argv) {
    CHECK(argc==4);
    R=atoi(argv[1]);C=atoi(argv[2]);cap=atoi(argv[3]);
    CHECK(3<=R && R<=C && C<=19 && 24<=cap && cap<=25 && R+C<cap);
    Grid *s=grid+1;
    s->done[0]=1;s->ux=1|(1<<(R-1));s->uy=1|(1<<(C-1));
    basis[0].den=1;
    walk(1);
    printf("S %d %d %d %llu %llu %llu %llu %llu %llu %llu %llu %d\n",
           R,C,cap,visits,tests,ties,swaps,emptyCuts,lowerCuts,forcedCuts,leaves,peak);
    return 0;
}
