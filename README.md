# A factorial sum for unsigned Stirling numbers

## Original statement

For all natural $n,k$, does $\left|s(n+k+1,k+1)\right|=\sum_{j=0}^{n}\left|s(k+j,k)\right|(n+k)!/(k+j)!$ hold?

## Source or original work

Mikhail Kurkov, OEIS entry A396981, revision 45 of June 19, 2026.

## Definitions and assumptions

The indices are natural numbers. Use unsigned Stirling numbers of the first kind. The sum includes zero and the last index, and factorials are cast to the rationals before division.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Recurrences, Stirling numbers and harmonic columns in OEIS A396981

https://raw.githubusercontent.com/oeis/oeisdata/a127d46de33c653c365bc87c6eea87620fd4dba7/seq/A396/A396981.seq

File SHA-256: 70ab30cae0ec41e3eac39faf58f06fcf5e23635591b90876392184c09bf37e88

Formula, Stirling identity preceding Conjecture 1, line 8

|Stirling1(n+k+1, k+1)| = Sum_{j=0..n} |Stirling1(k+j, k)| * (n + k)! / (k + j)!
