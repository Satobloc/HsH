#!/usr/bin/env python3
"""Reproducible SAT dimensionless loop / Rydberg anchor / fault injection."""
from math import pi
C=299792458.0
H=6.62607015e-34
EV=1.602176634e-19
R=10973731.568157
MU=1836.15267343
DELTA=8.2e-5
Bg=3/(4*pi)
Bs=.24177
mu=lambda B:3/(2*B**5)
Breq=(3*(1+DELTA)/(2*MU))**.2
L=1/R; T=L/C; E=H*C*R; M=E/C**2; F=E/L
def pct(x,y): return 100*(x/y-1)
print("B_geom",Bg,"mu",mu(Bg),"residual %",pct(mu(Bg),MU))
print("B_stable",Bs,"mu",mu(Bs),"bridge mu",mu(Bs)*(1+DELTA),
      "bridge residual %",pct(mu(Bs)*(1+DELTA),MU))
print("B_required_given_bridge",Breq,"shift from Bg %",pct(Breq,Bg))
print("delta_required_at_Bg",MU/mu(Bg)-1)
print("delta_required_at_Bs",MU/mu(Bs)-1)
print("Rydberg scales:",{"L_m":L,"T_s":T,"E_J":E,"E_eV":E/EV,"M_kg":M,"F_N":F})
Bbad=1.01*Bg
print("B +1% fault: mu ratio",mu(Bbad)/mu(Bg),"expected",1/1.01**5)
print("R +1% fault scales:",{"L_m":L/1.01,"T_s":T/1.01,"E_J":E*1.01,"M_kg":M*1.01,"F_N":F*1.01**2})
