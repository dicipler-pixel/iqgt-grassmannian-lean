# Coordinator source record for the accepted elliptic construction

Retrieved directly 2026-12-18 from NIST DLMF, **Version 1.2.9, release 2026-12-15** (as printed on the full fetched section pages):

- [§23.2, defining series (23.2.4)](https://dlmf.nist.gov/23.2.E4.tex): meromorphic Weierstrass definition;
- [periodicity (23.2.9)](https://dlmf.nist.gov/23.2.E9.tex) and [half-period derivative zeros (23.2.10)](https://dlmf.nist.gov/23.2.E10.tex);
- [§23.9, Laurent series (23.9.2)](https://dlmf.nist.gov/23.9.E2.tex): wp(z)=z^-2+sum_{n>=2}c_n z^(2n-2), giving wp(z)=z^-2(1+O(z^4)).

The exact downloaded TeX payloads are `coordinator-23.2.E4.tex`, `coordinator-23.2.E9.tex`, `coordinator-23.2.E10.tex`, and `coordinator-23.9.E2.tex`, in this directory. SHA-256:

```
876c5d85f26e4770bdd260729e188115f1e6b4b5e491cc2793509324c1da79e2  coordinator-23.2.E10.tex
ab7f6569c364a292e9ec1f73bcb6bb620f26235ccb589d5a79b83141eabae617  coordinator-23.2.E4.tex
ce21ed6705e116c864721ffdb27968aea6d0b924ba90568f0e48f9d852e6b6ea  coordinator-23.2.E9.tex
6149e16722b5638ae5b13464df177b1980a8d0258da2e1fc927c68fdbffb279e  coordinator-23.9.E2.tex
```

Full §23.2 and §23.9 pages were also successfully fetched, including the printed version/release footer. These references establish only standard Weierstrass input properties. Degree, finite/pole projector normalization, sign, QGT, gamma periodic composition and fold rank are candidate-specific arguments in `../model/MODEL.md`, checked independently in `../checks/2-read.md`. The zero/pole derivation is reproduced in that argument rather than attributed to DLMF. No broad novelty/priority search was performed and none is claimed. The narrower primary-source lane was still working when this record was written.
