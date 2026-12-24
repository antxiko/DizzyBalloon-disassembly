/* Quien juega en los GIF: el paso del juego (0xDA00) escrito en C, el mismo de tools/juego.py sin la pantalla, y una busqueda que prueba
   miles de partidas a la vez y se queda con las que mejor van. Lo usa tools/jugador.py con ctypes: las teclas que salen se le dan a la
   cinta ejecutada, y cuando el azar de verdad (el registro R) no es el que aqui se ha supuesto, se vuelve a pensar. */
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
typedef uint8_t u8; typedef uint32_t u32; typedef uint64_t u64;
#define EXP __declspec(dllexport)
#define TAM 0x320
typedef struct { u8 m[TAM]; u32 az; } J;
static J *j; static u8 *m;                                                    /* la partida con la que se esta */
static int W(int a) { return m[a] | m[a + 1] << 8; }                          /* las direcciones, contadas desde 0xF000 */
static void P(int a, int v) { m[a] = v; m[a + 1] = v >> 8; }
static int S(int a) { return W(a) & 0xFFF; }                                  /* una palabra que es un sitio del tablero */
static void PS(int a, int v) { P(a, v | 0xF000); }
static int azar(void) { j->az = j->az * 1103515245u + 12345u; return m[0x1F] = j->az >> 16; }
static void bit(int b) { m[0xDD] |= 1 << b; }
static void suma(int n) { P(0x3A, W(0x3A) + n); }
static void pon(int a, u8 v) { m[a] = m[a + 1] = m[a + 32] = m[a + 33] = v; }
static int quemado(int a) { return (m[a] & 0xF0) == 0x10 || (m[a + 1] & 0xF0) == 0x10 || (m[a + 32] & 0xF0) == 0x10 || (m[a + 33] & 0xF0) == 0x10; }
static int solido(int a) { return ((m[a] | m[a + 1] | m[a + 32] | m[a + 33]) & 0xE0) != 0; }
static int de_clase(int a, int c) { return (m[a] & 0xF0) == c || (m[a + 1] & 0xF0) == c || (m[a + 32] & 0xF0) == c || (m[a + 33] & 0xF0) == c; }
static const int D[9] = {0, -32, -31, 1, 33, 32, 31, -1, -33};

static void plantas(void) {
    if (m[0x1B] & 63) return;
    for (int a = 0x2C1; a < 0x2D9; a += 2) { int v = m[a] | m[a + 1];
        if (v == 0xF0) m[a] = m[a + 1] = 0xA3; else if (v >= 0xA0 && v <= 0xA3) pon(a - 32, v == 0xA0 ? 1 : v - 1); }
}
static void cascotes(void) {
    if (m[0x1B] & 1) return;
    for (int f = 21; f > 0; f--) for (int a = 0x18 + 32 * f; a > 32 * f; a--) if (m[a] == 0xF0) { m[a] = 1; m[m[a + 32] ? a : a + 32] = 0xF0; }
}
static void muere(int a, int puntos) {
    int t = 0x20 | (a & 31);
    if (m[t]) { if (--m[t] == 0xF0) m[t] = 1; m[t + 32] = 0xF0; }
    pon(a, 2); bit(7); m[0x7E] = 1; suma(puntos);
}
static void bola(void) {
    if (!m[0x11C]) return; m[0x11C] = 0x90 | (m[0x1B] & 1); if (m[0x1B] & 1) return;
    int a = S(0x11A); if (quemado(a)) { m[0x11C] = 0; muere(a, 5); return; }
    pon(a, 1); u8 n = m[0x11D] - 1;
    if (n) { m[0x11D] = n; int h = a + D[m[0x11F] & 15];
        if (h >= 0x100 && h < 0x2A0 && m[h] != 255 && m[h + 1] != 255 && m[h + 32] != 255 && m[h + 33] != 255) PS(0x11A, h); else m[0x11F] = (azar() & 7) + 1; }
    else if (!--m[0x11E]) { m[0x11E] = 3; m[0x11D] = azar() & 3; }
    pon(S(0x11A), m[0x11C]);
}
static void llena(u8 v) { int a = S(0x15A), n = ((m[0x15C] - m[0x15A]) & 255) + 1; for (int i = 0; i < n && a + 32 + i < TAM; i++) m[a + i] = m[a + 32 + i] = v; }
static int escurre(int a) {
    int b = m[a + 63] & 0xE0, c = m[a + 64] & 0xE0, d = m[a + 65] & 0xE0, e = m[a + 66] & 0xE0;
    if (c) return d || e ? a : a + 1; return !d || b ? a : a - 1;
}
static void huevo(void) {
    if (!m[0x13D]) return;
    if (m[0x13D] == 1) { int a = S(0x15A);
        if (!m[0x15E]) { m[0x13D] = 0; llena(1); return; }
        if (m[0x15E] != 1 || !(a & 1)) { if (a - 1 & 31) PS(0x15A, a - 1); int b = S(0x15C) + 1; if ((b & 31) != 25) PS(0x15C, b); }
        llena(0x14 | (m[0x1B] & 1)); m[0x15E]--; bit(5); return; }
    int a = S(0x13A);
    if (quemado(a)) { m[0x13D] = 1; pon(a, 2); bit(7); }
    else { pon(a, 1); if ((m[a + 64] | m[a + 65]) & 0xE0) a = escurre(a); else { m[0x13C] = 8; a += 32; }
        PS(0x13A, a); m[0x13E] = (m[0x13D] - 2) | 0x60; pon(a, m[0x13E]); if (--m[0x13C]) return; m[0x13C] = 8; if (--m[0x13D] != 1) return; }
    a = S(0x13A); PS(0x15A, a); PS(0x15C, a + 1); m[0x15E] = 7;
}
static void dramin(void) {
    if (m[0x17C]) { int a = S(0x17A), t = m[0x1B];
        if (quemado(a)) { m[0x17C] = 0; muere(a, 50); }
        else { if (!(t & 1)) m[0x17C] = !(t & 2) ? 0x51 : !(t & 4) ? 0x50 : 0x52;
            if (!(t & 7)) { if (!(azar() & 3)) { pon(a, 1); a += m[0x17D] ? 1 : -1; if ((a & 31) == 1 || (a & 31) == 23) m[0x17D] = ~m[0x17D] & 1; } PS(0x17A, a); pon(a, m[0x17C]); }
            else if ((t & 0x3E) == 0x3E && a & 1 && !(m[a + 64] & m[a + 65]) && !m[0x13D] && !m[0x15E]) { PS(0x13A, a + 64); m[0x13C] = 3; m[0x13D] = 4; m[0x13E] = 0x62; m[0x17C] = 0x53; } } }
    if (m[0x13D] == 4 && S(0x13A) < 0xFF) m[0x17C] = 0x54;
}
static int rebota(int a, int e) {
    int x[4] = {(m[a] & 0xF0) != 0, (m[a + 1] & 0xF0) != 0, (m[a + 33] & 0xF0) != 0, (m[a + 32] & 0xF0) != 0}, k = e < 3 ? 0 : e < 5 ? 1 : e < 7 ? 2 : 3, q[4], b = 0;
    for (int i = 0; i < 4; i++) q[i] = x[(i + k) & 3];
    int n = q[0] << 3 | q[1] << 2 | q[2] << 1 | q[3]; m[0x7F] = n;
    if (n) b = e & 1 ? (q[0] ? (q[1] ? 2 : 1) : 3) : !(n & 11) ? 2 : !q[0] ? 3 : q[2] ? 2 : 1;
    int d = e + 2 * b; if (d >= 9) d -= 8;
    if (a < 0xA0) { m[0x7F] = d; int r = azar() & 3; d = !(r & 1) ? 5 : r & 2 ? 4 : 6; }
    if (m[0x7F]) bit(0); return d;
}
static void gyolon(void) {
    if (m[0x3E] & 3) return;
    if (!m[0x1BC]) { if (W(0x1BE)) { P(0x1BE, W(0x1BE) - 1); return; }
        int l = azar() & 1, a = l ? 0xB7 : 0xA1; PS(0x1BA, a); m[0x1BD] = l ? 2 : 8; if (!solido(a)) { m[0x1BC] = 0x81; P(0x1BE, 0x180); } return; }
    int a = S(0x1BA), t = m[0x1B]; if (quemado(a)) { m[0x1BC] = 0; muere(a, 5); return; }
    if (!(t & 1)) m[0x1BC] = !(t & 4) ? 0x81 : !(t & 8) ? 0x80 : 0x82;
    pon(a, 1); int h = a + D[m[0x1BD]]; m[0x1BD] = rebota(h, m[0x1BD]); if (m[0x7F]) m[0x1BC] = 0x83; else PS(0x1BA, h); pon(S(0x1BA), m[0x1BC]);
}
static void bokepin(int f) {
    if (!m[f + 2]) { if (W(f + 4)) { P(f + 4, W(f + 4) - 1); return; }
        int a = azar() & 1 ? 0xD6 : 0xC2; PS(f, a); m[f + 3] = (azar() & 2) + 2; if (!solido(a)) { m[f + 2] = 0x81; P(f + 4, 32); } return; }
    int a = S(f), t = m[0x1B]; if (quemado(a)) { m[f + 2] = 0; muere(a, 1); return; } if (t & 1) return;
    m[f + 2] = !(t & 2) ? 0x71 : !(t & 4) ? 0x70 : 0x72; pon(a, 1);
    int h = a + D[m[f + 3]], d = m[f + 3] = rebota(h, m[f + 3]);
    if (m[0x7F]) { m[f + 2] = 0x73; if (d == 3 || d == 7) { h += d == 3 ? 65 : 63; if (!(m[h] | m[h + 1])) PS(f, h - 32); } } else PS(f, h);
    pon(S(f), m[f + 2]);
}
static void flatter(int f) {
    if ((m[0x3E] & 3) != 3) return;
    if (!m[f + 2]) { if (W(f + 4)) { P(f + 4, W(f + 4) - 1); return; }
        int l = azar() & 1, a = l ? 0xB6 : 0xA2; PS(f, a); m[f + 3] = !l; if (!solido(a)) { m[f + 2] = 0x41; P(f + 4, 0x300); } return; }
    int a = S(f), t = m[0x1B]; if (quemado(a)) { m[f + 2] = 0; muere(a, 1); return; }
    m[f + 2] = 0x40 | (t & 3); if (!(t & 8) && !(t & 1)) return;
    pon(a, 1); if ((a & 31) == 1 || (a & 31) == 23) { m[f + 3] ^= 255; a += 32; }
    a += m[f + 3] & 1 ? 1 : -1; if (a >= 0x2C0) a -= 32; PS(f, a); pon(a, m[f + 2]);
}
static void globo(void) {
    if (!m[0x21C]) return; int a = S(0x21A);
    if (quemado(a) || de_clase(a, 0x90)) { m[0x21C] = 0; pon(a, 2); bit(7); return; } if (m[0x1B] & 1) return;
    pon(a, 1); int h = a + D[m[0x21D] & 15]; m[0x21D] = rebota(h, m[0x21D]); if (!m[0x7F]) PS(0x21A, h); pon(S(0x21A), m[0x21C]);
}
static void apoya(int f) {
    int a = S(f); pon(a, 1); m[f + 5] = 0;
    for (int h = 0x1BA; h < 0x27A; h += 32) if (m[h + 2] && S(h) == a + 64) { PS(f + 4, h); return; }
}
static void bomba(void) {
    if (!m[0x27C]) return; int sube = 0, a = S(0x27A); bit(4);
    if (m[0x29E]) { m[0x29F]--; if (m[0x29F] && a >= 0x80) { int v = m[a - 32] | m[a - 31]; sube = 1; PS(0x27A, a - 64);
            if (v & 0xF0) { m[0x29C] = 4; m[0x27C] = m[0x7E] = m[0x29B] = 0; pon(a - 64, 0); return; } } else m[0x29E] = 0; }
    if (!sube && (quemado(a) || de_clase(a, 0x90))) m[0x27D] = 0;
    m[0x27C] = m[0x27D] | 0x30;
    if (!(m[0x1B] & 3)) { if (!m[0x27D]) { m[0x29C] = 4; m[0x27C] = m[0x7E] = m[0x29B] = 0; pon(0x27D, 0); return; } m[0x27D]--; }
    int h; if (!m[0x27F]) { h = S(0x27A); if (!((m[h + 64] | m[h + 65]) & 0xE0)) h += 32; } else { h = S(S(0x27E)) - 64; if (solido(h)) bit(0); }
    if (!solido(h)) PS(0x27A, h); else if (!solido(h + 1)) PS(0x27A, h + 1); else if (!solido(h - 1)) PS(0x27A, h - 1);
    a = S(0x27A); if (m[a] & 0xE0 && m[a + 1] & 0xE0 && m[a + 32] & 0xE0 && m[a + 33] & 0xE0) m[0x27D] = 0;
    if (m[0x29B]) pon(a, m[0x27C]);
}
static void explosion(void) {
    int q = m[0x29C]; if (!q) return; bit(6); int lado = 10 - 2 * (q < 2 ? 2 : q), a = W(0x29A), b = S(0x27A);
    if (!(a >> 8)) a = b; else a &= 0xFFF;
    for (int f = 0; f < lado; f++) for (int c = 0; c < lado; c++) { int h = a + 32 * f + c, k = h & 31; if (h < 0x40 || h >= 0x2E0 || k == 0 || k > 24) continue;
        m[h] = q == 1 ? 1 : 0x10 | (k > (b & 31) ? 2 : 0) | (h >= (b | 31)); }
    PS(0x29A, q != 2 ? a - 33 : a); if (--m[0x29C]) return;
    if (m[0x7E]) { if (m[0x27F]) suma(20); } else pon(b, 0xFF);
}
static void aparta(void) {
    int a = S(0x2BA), q0 = m[a] & 0xE0, q1 = m[a + 1] & 0xE0, q2 = m[a + 32] & 0xE0, q3 = m[a + 33] & 0xE0;
    int d = q0 ? (q1 ? 5 : 3) : q1 ? 7 : q2 ? (q3 ? 1 : 3) : q3 ? 7 : 0; if (d) { m[0x2BC] = 0x21; m[0x2DA] = 0; }
    if (!solido(a + D[d])) PS(0x2BA, a + D[d]);
}
static void pone_bomba(void) {
    int a = S(0x2BA); if (m[0x27C] | m[0x29C] || solido(a - 64)) return;
    if (!m[0xDB]) { PS(0x27A, a); m[0x27C] = 0x38; m[0x27D] = 8; m[0x29E] = 0; PS(0x2BA, a - 64); return; }
    if (m[0x2BF] || !(m[a + 64] & m[a + 65] & 0xE0) || !m[0x2DF]) return;
    m[0x2DF]--; PS(0x27A, a - 64); m[0x27C] = 0x38; m[0x27D] = (azar() & 3) + 3; m[0x29E] = 1; m[0x29F] = 10; m[0x2BC] |= 1;
}
static void hombre(void) {
    if (!m[0x2BC]) return;
    if (m[0x2BF]) { int h = S(S(0x2BE)) - 64; if (!solido(h)) PS(0x2BA, h); }
    aparta(); int a = S(0x2BA), d = -1;
    if (quemado(a) || de_clase(a, 0x50) || de_clase(a, 0x70) || de_clase(a, 0x80) || de_clase(a, 0x90)) { m[0x1A] |= 64; return; }
    if (m[0x2DA]) { int n = --m[0x2DA] << !m[0x2DC], e = m[0x2DB]; d = n >= 6 ? 1 : n >= 4 ? e : n >= 2 ? (e == 1 ? 0 : e == 2 ? 3 : 7) : e == 1 ? 5 : e == 2 ? 4 : 6; }
    else if (((m[a + 64] | m[a + 65]) & 0xF0) < 0x20) d = 5;
    else if ((m[0x2BC] & 15) == 3 || (m[0x2BC] & 15) == 5) { m[0x2BC] = ((m[0x2BC] & 15) - 1) | 0x20; bit(2); d = 0; }
    if (d >= 0) { int h = a + D[d]; if (de_clase(h, 0xF0)) { m[0x2BC] = 0x21; m[0x2DA] = 0; } else PS(0x2BA, h); }
    else {
        if (m[0x2BC] == 0x21) m[0x2BC] = 0x20; int e = m[0xDC];
        if (m[0xDB]) pone_bomba();
        else if (e == 5) { int x = m[a + 64], y = m[a + 65]; if (x & y & 0xE0) { if (a & 1 && a < 0x280 && x == 0xA1 && y == 0xA1) {
                    if (m[0x21C]) { bit(1); pon(S(0x21A), 0xFF); } m[0x21C] = 0xB0; m[0x21D] = 5; PS(0x21A, a + 64); } else pone_bomba(); } }
        else if (e == 3 || e == 7) { int k = 1; if (m[0x2BC] == (e == 3 ? 0x22 : 0x24)) { m[0x2BC] = 0x20; k = 0; } else m[0x2BC] = e == 3 ? 0x25 : 0x23;
            int h = k ? a + D[e] : a; if (!solido(h)) PS(0x2BA, h); bit(3); }
        else if (e == 1 || e == 2 || e == 8) { int v = m[0x2BC]; if (!solido(a - 32) && !(v != 0x20 && e == (v == 0x22 ? 2 : 8))) { m[0x2DB] = e; m[0x2DC] = m[0x2BD] != 0; m[0x2DA] = m[0x2BD] ? 10 : 5; bit(1); } }
        PS(0x2BA, escurre(S(0x2BA)));
    }
    aparta(); a = S(0x2BA); if (solido(a)) { m[0x1A] |= 64; return; } pon(a, m[0x2BC]); if (a < 0x40) m[0x1A] |= 128;
}
static int paso(J *k, int disparo, int dir) {
    j = k; m = k->m; m[0xDD] = m[0x1A] = 0; P(0x1B, W(0x1B) - 1); m[0x2BD] = m[0xDC]; m[0xDC] = dir; m[0xDB] = disparo ? 255 : 0;
    cascotes(); if (m[0x27C]) apoya(0x27A); huevo(); if (m[0x2BC]) { if (quemado(S(0x2BA))) m[0x1A] |= 64; else apoya(0x2BA); }
    if (!(m[0x1A] & 64)) {
        plantas(); bola(); dramin(); globo(); gyolon(); bokepin(0x1DA); bokepin(0x1FA); flatter(0x23A); flatter(0x25A); bomba(); explosion(); hombre();
        if (!m[0x1A] && !(m[0x1B] & 63) && m[0x3E] < 25 && !(m[0x3E] >= 9 && m[0x1B])) { for (int i = 0x21; i < 0x39; i++) if (!m[i]) m[i] = 1; u8 p = m[0x21]; memmove(m + 0x21, m + 0x22, 23); m[0x38] = p; }
        if ((m[0x3E] & 3) == 2 && m[0x1C] & 1 && m[0x1B] & 128 && !m[0x11C]) { if (m[0xFF]) m[0xFF]--; else { int a = azar() & 1 ? 0x177 : 0x161; if (!solido(a)) { PS(0x11A, a); m[0x11C] = 0x90; m[0x11D] = m[0x11E] = m[0x11F] = 3; m[0xFF] = 16; } } }
        if (!(m[0x1DC] | m[0x1FC]) && m[0x1DE] >= 0x12) m[0x1DE] = 0x10;
        if (m[0x3E] < 17 && m[0x2BF] && m[0xDB] && m[0xDC]) { int h = S(0x2BE); if ((m[h + 2] & 0xF0) == 0xB0) m[h + 3] = m[0xDC]; }
        if ((m[0xDD] & 255) == 1) azar();
    }
    for (int f = 1; f < 23; f++) for (int a = 32 * f + 1; a < 32 * f + 25; a++) if (m[a] == 1 || m[a] == 2) m[a]--;
    return m[0x1A];
}
/* un paso sobre la memoria de quien llama, para comprobar que es el mismo que el de juego.py */
EXP int un_paso(u8 *mem, u32 *az, int disparo, int dir) { J k; memcpy(k.m, mem, TAM); k.az = *az; int r = paso(&k, disparo, dir); memcpy(mem, k.m, TAM); *az = k.az; return r; }

/* ---------------------------------------------------------------- la busqueda */
typedef struct { J k; float nota; int padre, cubo; u8 tecla; u64 h; } N;
#define TOPE 1500
static u32 ruido = 1;
/* meta 0: salir por el techo. 1: sacar el globo de una flor, montarse y llevarlo arriba. Mayor nota, mejor */
EXP int meta = 0;
static float valora_globo(const u8 *t) {
    int a = (t[0x2BA] | t[0x2BB] << 8) & 0xFFF, f = a >> 5, c = a & 31; float s = 0;
    if (t[0x21C]) s = 2000 + (t[0x2BF] && (t[0x2BE] | t[0x2BF] << 8) == 0xF21A ? 400 + (22 - f) * 10 : 0);
    else for (int x = 1; x < 25; x += 2) { int v = t[0x2C0 + x]; float n = v == 0xA1 ? 600 : v == 0xA2 ? 400 : v == 0xA3 ? 250 : 0; if (!n) continue; n += 60 - abs(x - c) * 5 + (v == 0xA1 && x == c && f == 19 ? 150 : 0); if (n > s) s = n; }
    for (int i = 0x40; i < 0x2E0; i++) if (t[i] == 0xF0) s += 20;
    ruido = ruido * 1664525u + 1013904223u; return s + (ruido >> 24) * 0.03f;
}
static int cumplida(const u8 *t, int v) {
    if (!meta) return v & 128;
    return t[0x21C] && (t[0x2BE] | t[0x2BF] << 8) == 0xF21A && t[0xDB] && t[0xDC] && ((t[0x2BA] | t[0x2BB] << 8) & 0xFFF) < 0x140;
}
static float valora(const J *k) {
    if (meta) return valora_globo(k->m);
    const u8 *t = k->m; int a = (t[0x2BA] | t[0x2BB] << 8) & 0xFFF, f = a >> 5, c = a & 31, par = 0, mejor = 99, suma = 0, tope = -1;
    int g[26]; for (int x = 1; x <= 24; x++) { int v = t[0x20 + x]; g[x] = v < 0x20 ? 2 : v == 0xF1 ? 1 : 0; suma += g[x]; }    /* golpes dados a cada ladrillo */
    int dobles = t[0x3E] - 1 & 8; if (!dobles) for (int x = 1; x <= 24; x++) g[x] = g[x] == 2 ? 2 : 0;
    for (int x = 1; x < 24; x++) { if (g[x] + g[x + 1] == 4) { par = 1; int d = abs(x - c); if (d < mejor) mejor = d; }
        if (g[x] + g[x + 1] > tope) tope = g[x] + g[x + 1]; }
    float s = 0;
    if (par) { int monta = t[0x2BF] != 0; s = 1000 + (22 - f) * 14 - mejor * (f < 12 ? 4 : 1.5f) + monta * 25; }
    else { s = tope * 130 + suma * (dobles ? 6 : 4) + (22 - f) * 1.0f;
        /* para romper hacen falta bichos cerca de la bomba, y mejor en la columna que toca */
        for (int q = 0x1BA; q <= 0x25A; q += 32) if (q != 0x21A && t[q + 2]) { int e = (t[q] | t[q + 1] << 8) & 0xFFF, l = e & 31, bien = 0;
                for (int x = 1; x < 24; x++) if (g[x] + g[x + 1] == tope && ((l == x && g[x] < 2) || (l == x + 1 && g[x + 1] < 2))) bien = 1;
                if (t[0x27C]) { int b = (t[0x27A] | t[0x27B] << 8) & 0xFFF, dx = abs(l - (b & 31)), dy = abs((e >> 5) - (b >> 5)), d = dx > dy ? dx : dy; if (d < 4) s += (4 - d) * (bien ? 12 : 4); }
                else if (tope && !bien) s -= 1; }
        if (t[0x27C] && t[0x27F]) s += 15; }
    s += t[0x2DF] * 0.7f; s += t[0x21C] ? 4 : 0;
    ruido = ruido * 1664525u + 1013904223u; return s + (ruido >> 24) * 0.03f;
}
static int compara(const void *a, const void *b) { float x = ((const N *)a)->nota, y = ((const N *)b)->nota; return x < y ? 1 : x > y ? -1 : 0; }
static u64 firma(const u8 *t) { u64 h = 1469598103934665603ull; for (int i = 0x20; i < 0x2E0; i++) { if (i == 0xDD || i == 0x3A || i == 0x3B || (i >= 0x5A && i < 0x60)) continue; h = (h ^ t[i]) * 1099511628211ull; } return h; }

/* busca desde mem las teclas para salir. Devuelve cuantos pasos; en teclas, disparo * 16 + direccion. seguro: cuantos pasos tiene que
   seguir vivo; si no llega a salir devuelve, con signo menos, el mejor camino que haya */
EXP int piensa(const u8 *mem, u32 az, int ancho, int junto, int tope, u8 *teclas, int *sale) {
    if (tope > TOPE) tope = TOPE;
    N *haz = malloc(sizeof(N) * ancho), *nue = malloc(sizeof(N) * ancho * 16); int *padres = malloc(sizeof(int) * (tope + 1) * ancho); u8 *tec = malloc((tope + 1) * ancho);
    u64 *tabla = malloc(sizeof(u64) * 65536 * 4); static u8 cubos[1 << 16]; int n = 1, r = 0, fin = -1, t; *sale = 0;
    memcpy(haz[0].k.m, mem, TAM); haz[0].k.az = az; ruido = az | 1;
    for (t = 0; t < tope && fin < 0; t++) {
        int c = 0; memset(tabla, 0, sizeof(u64) * 65536 * 4);
        for (int i = 0; i < n && fin < 0; i++) {
            const u8 *q = haz[i].k.m; static const u8 suelo[8] = {0, 1, 2, 3, 5, 7, 8, 16}; u8 op[16]; int no = 0;
            int a = (q[0x2BA] | q[0x2BB] << 8) & 0xFFF, aire = q[0x2DA] || ((q[a + 64] | q[a + 65]) & 0xF0) < 0x20;
            if (aire && !q[0x2BF]) { op[no++] = 0; op[no++] = 1; if (q[0x2DA] < 2) op[no++] = 3, op[no++] = 7; }
            else { for (int x = 0; x < 8; x++) op[no++] = suelo[x]; if (q[0x2BF] && q[(q[0x2BE] | q[0x2BF] << 8 & 0xF00) + 2] == 0xB0) for (int d = 1; d <= 8; d++) op[no++] = 16 + d; }
            for (int x = 0; x < no && c < ancho * 16; x++) {
                N *z = &nue[c]; z->k = haz[i].k; int v = paso(&z->k, op[x] >> 4, op[x] & 15); z->padre = i; z->tecla = op[x];
                if (v & 64) continue;
                if (cumplida(z->k.m, v)) { fin = c; break; } if (v & 128) continue;
                u64 h = firma(z->k.m); int p = h & (65536 * 4 - 1); while (tabla[p] && tabla[p] != h) p = (p + 1) & (65536 * 4 - 1); if (tabla[p]) continue; tabla[p] = h;
                z->nota = valora(&z->k); int b = (z->k.m[0x2BA] | z->k.m[0x2BB] << 8) & 0x3FF; z->cubo = b * 2 + (z->k.m[0x27C] != 0); c++;
            }
        }
        if (fin >= 0) { teclas[t] = nue[fin].tecla; int i = nue[fin].padre; for (int s = t - 1; s >= 0; s--) { teclas[s] = tec[s * ancho + i]; i = padres[s * ancho + i]; } r = t + 1; *sale = 1; break; }
        if (!c) { r = 0; break; }
        qsort(nue, c, sizeof(N), compara); memset(cubos, 0, sizeof cubos); int g = 0;
        for (int i = 0; i < c && g < ancho; i++) { int b = nue[i].cubo; if (cubos[b] >= junto) continue; cubos[b]++; haz[g] = nue[i]; padres[t * ancho + g] = nue[i].padre; tec[t * ancho + g] = nue[i].tecla; g++; }
        n = g; r = t + 1;
    }
    if (!*sale && t > 0) { int i = 0; for (int s = t - 1; s >= 0; s--) { teclas[s] = tec[s * ancho + i]; i = padres[s * ancho + i]; } r = t; }
    free(haz); free(nue); free(padres); free(tec); free(tabla); return r;
}
