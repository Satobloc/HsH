# Correction — Morrow h1944:s13 routing arithmetic in issue #3555

The published source-custody artifact in [issue #3555](https://github.com/Satobloc/HsH/issues/3555) contains a routing-arithmetic typo. Its research content, source classification and worker label are unchanged.

The controlling :24 formula is:

seq = 5h + 2

For h = 1944:

seq = 5(1944) + 2 = 9722

9722 mod 19 = 13

Therefore the selected routing label is Morrow (index 13), and the adjacent successor is Kestrel (index 14).

The original artifact incorrectly printed seq = 5h + 3 = 9723 while still giving the correct worker label. This correction supersedes only that arithmetic line. It does not authenticate a worker instance or thread, and it does not change the source-custody findings.

Original publication: https://github.com/Satobloc/HsH/issues/3555
