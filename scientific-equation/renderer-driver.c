/* Independent fixture driver: calls actual pinned SURFER, not an image generator.
 * OLD_API selects the exact parser/probe revision from IB #160.
 * Without OLD_API, use the current native OG_1X1 quality entry.
 * The C bootstrap parser is NOT the installed Idric semantic front end.
 */
#include "formula.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

enum { N = 65 };

static int same(surfer_sparse_polynomial p, const surfer_term *want, size_t n)
{
    if (p.term_count != n) return 0;
    for (size_t i = 0; i < n; ++i) {
        size_t count = 0;
        for (size_t j = 0; j < n; ++j) {
            surfer_term a = p.terms[j], b = want[i];
            if (a.coefficient == b.coefficient && a.x_exponent == b.x_exponent &&
                a.y_exponent == b.y_exponent && a.z_exponent == b.z_exponent) ++count;
        }
        if (count != 1) return 0;
    }
    return 1;
}

static int exact(const surfer_prepared_surface *p)
{
    const surfer_term f[] = {{1,4,0,0},{-1,1,3,0},{-1,0,0,4},{1,0,0,1}};
    const surfer_term dx[] = {{4,3,0,0},{-1,0,3,0}};
    const surfer_term dy[] = {{-3,1,2,0}};
    const surfer_term dz[] = {{-4,0,0,3},{1,0,0,0}};
    return p->family_degree == 4 && same(p->surface,f,4) &&
        same(p->gradient_x,dx,2) && same(p->gradient_y,dy,1) &&
        same(p->gradient_z,dz,2);
}

int main(int argc, char **argv)
{
    if (argc != 5 || (strcmp(argv[2],"1") && strcmp(argv[2],"1.5")) ||
        (strcmp(argv[4],"exact") && strcmp(argv[4],"control"))) return 64;
    double zoom = strcmp(argv[2],"1") ? 1.5 : 1.0;
    ave_formula formula;
    char error[256] = {0};
    if (!ave_formula_compile(argv[1], &formula, error, sizeof error)) {
        fprintf(stderr,"compile refused: %s\n",error);
        return 2;
    }
    if (!strcmp(argv[4],"exact") && !exact(&formula.surface)) {
        fprintf(stderr,"exact sparse/gradient mismatch\n");
        return 3;
    }
    surfer_scene scene = surfer_default_scene(&formula.surface);
    uint32_t pixels[N*N];
    for (size_t i=0; i<N*N; ++i) pixels[i]=0xdeadbeef;
#ifdef OLD_API
    if (!surfer_render_orthographic(&scene,N,N,2.0,0.0,0.0,zoom,pixels)) return 4;
    const char *api = "legacy-single-sample";
#else
    surfer_render_quality quality = {SURFER_AA_OG_1X1,0.3f};
    if (surfer_render_orthographic_quality(&scene,N,N,2.0,0.0,0.0,zoom,
                                           quality,pixels,N*N) != SURFER_OK) return 4;
    const char *api = "quality-OG_1X1";
#endif
    FILE *out=fopen(argv[3],"wb");
    if (!out) return 5;
    /* Canonical unsigned ARGB bytes, independent of host endianness.
       Mathematical row order: y increases from bottom to top. */
    for (size_t i=0; i<N*N; ++i) {
        uint32_t p=pixels[i];
        unsigned char b[4]={(unsigned char)(p>>24),(unsigned char)(p>>16),
                           (unsigned char)(p>>8),(unsigned char)p};
        if (fwrite(b,1,sizeof b,out)!=sizeof b) { fclose(out); return 6; }
    }
    if (fclose(out)) return 6;
    printf("%s\t65\t65\t2\t0\t0\t%s\tunit-sphere-clip\tmath-bottom-up\tdefault-scene\n",
           api,argv[2]);
    return 0;
}
