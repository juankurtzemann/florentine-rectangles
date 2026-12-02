/* check_literal.c - literal checker for large Florentine rectangles.
 * Definition: r rows, each a permutation of 0..N-1; for every ordered pair (a, b), a != b,
 * and every m in 1..N-1, at most ONE row has b exactly m positions to the right of a.
 * Method: for each a and each m, walk over the rows; if a sits at position p and p+m < N,
 * the symbol b = row[p+m] is "m to the right of a". If the same b already appeared for the
 * same (a, m) in another row, FAIL. Time O(r N^2), memory O(r N).
 * Input (stdin): "N r" followed by r lines of N integers. Output "OK r x N" or "FAIL ...".
 * Build: cc -O2 -o check_literal check_literal.c
 * Run on a certificate file:  ./run_c.sh FILE   (strips comments and adds the "N r" header)
 */
#include <stdio.h>
#include <stdlib.h>

int main(void) {
    int N, r;
    if (scanf("%d %d", &N, &r) != 2 || N < 1 || r < 1) { printf("FAIL bad input\n"); return 1; }
    int *X = malloc(sizeof(int) * (size_t)N * r), *pos = malloc(sizeof(int) * (size_t)N * r);
    for (long t = 0; t < (long)N * r; t++) if (scanf("%d", &X[t]) != 1) { printf("FAIL truncated input\n"); return 1; }
    for (int x = 0; x < r; x++) {
        for (int s = 0; s < N; s++) pos[(long)x * N + s] = -1;
        for (int p = 0; p < N; p++) {
            int s = X[(long)x * N + p];
            if (s < 0 || s >= N || pos[(long)x * N + s] != -1) { printf("FAIL row %d is not a permutation of 0..%d\n", x, N - 1); return 1; }
            pos[(long)x * N + s] = p;
        }
    }
    long long *stamp = malloc(sizeof(long long) * N);
    for (int s = 0; s < N; s++) stamp[s] = -1;
    for (int a = 0; a < N; a++)
        for (int m = 1; m < N; m++) {
            long long key = (long long)a * N + m;
            for (int x = 0; x < r; x++) {
                int p = pos[(long)x * N + a];
                if (p + m >= N) continue;
                int b = X[(long)x * N + p + m];
                if (stamp[b] == key) { printf("FAIL triple (a=%d, b=%d, m=%d) repeated\n", a, b, m); return 1; }
                stamp[b] = key;
            }
        }
    printf("OK %d x %d\n", r, N);
    return 0;
}
