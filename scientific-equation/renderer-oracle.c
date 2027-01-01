/* Independent quartic silhouette oracle. Never produces candidate evidence. */
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
enum { N = 65, BYTES = 4*N*N };
static const unsigned char bg[4] = {255,19,23,29}, fg[4] = {255,200,100,50};
static double fourth(double z) { double t = z*z; return t*t; }
static int mask(double x, double y, int sign)
{
    double r2 = 1-x*x-y*y;
    if (r2 < -0.005) return 0;
    if (r2 < 0.005) return -1;
    double r = sqrt(r2), a = cbrt(0.25), A = fourth(x)-x*y*y*y;
    double v = A+sign*fourth(r), lo = v-r, hi = v+r;
    if (r > a) {
        double z = -sign*a, f = A+sign*fourth(z)+z;
        if (f < lo) lo = f;
        if (f > hi) hi = f;
    }
    if (fmin(fabs(lo),fabs(hi)) < 0.005) return -1;
    return lo < 0 && hi > 0;
}
static int classify(int i, int sign, double zoom)
{
    return mask((2.0*(i%N)/(N-1)-1)/zoom,(2.0*(i/N)/(N-1)-1)/zoom,sign);
}
static int verify(const unsigned char *p, int sign, double zoom)
{
    int counts[3] = {0}, errors = 0;
    for (int i=0; i<N*N; ++i) {
        int h = classify(i,sign,zoom), actual = memcmp(p+4*i,bg,4)!=0;
        ++counts[h+1];
        if (p[4*i]!=255 || (h>=0 && h!=actual)) {
            if (!errors) fprintf(stderr,"first geometric/alpha mismatch: %d,%d\n",i%N,i/N);
            ++errors;
        }
    }
    if (errors) { fprintf(stderr,"%d pixel mismatches\n",errors); return 1; }
    if (sign==-1 && zoom==1 && (counts[2]!=2843 || counts[1]!=1334 || counts[0]!=48)) {
        fprintf(stderr,"unexpected canonical grid\n"); return 2;
    }
    printf("definite_hits=%d definite_misses=%d excluded=%d\n",counts[2],counts[1],counts[0]);
    return 0;
}
static void synthetic(unsigned char *p, int sign, double zoom)
{
    for (int i=0; i<N*N; ++i) memcpy(p+4*i,classify(i,sign,zoom)==1?fg:bg,4);
}
static void reflect(unsigned char *dest,const unsigned char *p)
{
    for(int j=0;j<N;++j) memcpy(dest+4*N*j,p+4*N*(N-1-j),4*N);
}
static int load(const char *path,unsigned char *p)
{
    FILE *f=fopen(path,"rb");
    if (!f) { perror(path); return 2; }
    size_t n=fread(p,1,BYTES,f); int extra=fgetc(f), bad=ferror(f);
    if (fclose(f)!=0 || bad) return 2;
    if (n!=BYTES || extra!=EOF) { fprintf(stderr,"wrong byte count\n"); return 1; }
    return 0;
}
static int selftest(void)
{
    unsigned char p[BYTES], q[BYTES];
    synthetic(p,-1,1);
    if (verify(p,-1,1)) return 2;
    synthetic(q,1,1); if (verify(q,1,1) || verify(q,-1,1)!=1) return 2;
    synthetic(q,-1,1.5); if (verify(q,-1,1.5) || verify(q,-1,1)!=1) return 2;
    reflect(q,p); if (verify(q,-1,1)!=1) return 2;
    for(int i=0;i<N*N;++i) memcpy(q+4*i,bg,4);
    if (verify(q,-1,1)!=1) return 2;
    memcpy(q,p,BYTES); q[0]=0; if (verify(q,-1,1)!=1) return 2;
    puts("PASS: analytical oracle self-test (synthetic only)"); return 0;
}
int main(int argc,char **argv)
{
    unsigned char p[BYTES], q[BYTES];
    if (argc==2 && !strcmp(argv[1],"selftest")) return selftest();
    if (argc==3 && !strcmp(argv[1],"controls")) {
        int rc=load(argv[2],p); if (rc) return rc;
        if (verify(p,-1,1)) return 2;
        reflect(q,p); if (verify(q,-1,1)!=1) return 2;
        for(int i=0;i<N*N;++i) memcpy(q+4*i,bg,4);
        if (verify(q,-1,1)!=1) return 2;
        puts("REFUSED row reflection and blank frame"); return 0;
    }
    if (argc==5 && !strcmp(argv[1],"verify")) {
        int sign;
        double zoom;
        if (!strcmp(argv[3],"-1")) sign=-1;
        else if (!strcmp(argv[3],"1")) sign=1; else return 2;
        if (!strcmp(argv[4],"1")) zoom=1;
        else if (!strcmp(argv[4],"1.5")) zoom=1.5; else return 2;
        int rc=load(argv[2],p); return rc ? rc : verify(p,sign,zoom);
    }
    fprintf(stderr,"usage: %s selftest | verify FILE SIGN ZOOM | controls FILE\n",argv[0]); return 2;
}
