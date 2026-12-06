"""Reproducible, scale-free audit of the archived S3 l(l+2) hydrogen mapping.
Inputs are measured hydrogen frequencies transcribed from NIST CODATA 2022 Table XI.
No fitted radius or arbitrary physical parameter is introduced.
"""
import math

# CODATA 2022 Table XI; kHz. Parentheses are standard uncertainties in final digits.
nu_1s3s = 2_922_743_278_665.79
nu_1s3s_u = 0.72
nu_2s8d = 770_649_561_570.9
nu_2s8d_u = 2.0

# Ratio is chosen so all global scale factors cancel.
measured_ratio = nu_1s3s / nu_2s8d
# The CODATA Table XI values are reported separately. Use uncorrelated propagation
# only as a diagnostic; this is not the full CODATA covariance treatment.
ratio_u_uncorrelated = measured_ratio * math.sqrt(
    (nu_1s3s_u / nu_1s3s) ** 2 + (nu_2s8d_u / nu_2s8d) ** 2
)

# Archived SAT BACKBONE: lambda_l = l(l+2)/R^2 and E_n proportional to lambda_l.
# Under n=l+1, lambda_n is proportional to n^2-1.
# For transitions (1S->3S): (3^2-1)-(1^2-1)=8.
# For transitions (2S->8D): (8^2-1)-(2^2-1)=60.
s3_ratio = 8 / 60

# Standard Coulomb/Rydberg level dependence is proportional to -1/n^2.
# These two transition magnitudes are 1-1/9 and 1/4-1/64.
coulomb_ratio = (1 - 1 / 9) / (1 / 4 - 1 / 64)

# Independent reported measurements consistency checks, naive quadrature.
nu_1s3s_fleurbaey = 2_922_743_278_671.5
nu_1s3s_fleurbaey_u = 2.6
z_1s3s = (nu_1s3s - nu_1s3s_fleurbaey) / math.hypot(nu_1s3s_u, nu_1s3s_fleurbaey_u)

nu_2s8d_debeauvoir = 770_649_561_584.2
nu_2s8d_debeauvoir_u = 6.4
z_2s8d = (nu_2s8d - nu_2s8d_debeauvoir) / math.hypot(nu_2s8d_u, nu_2s8d_debeauvoir_u)

print(f"Measured ratio nu(1S-3S)/nu(2S-8D5/2): {measured_ratio:.15g}")
print(f"Naive uncorrelated standard uncertainty: {ratio_u_uncorrelated:.6g}")
print(f"S3 direct l(l+2) mapping ratio: {s3_ratio:.15g}")
print(f"S3 relative model-minus-measurement residual: {(s3_ratio/measured_ratio-1):.12%}")
print(f"Measured/S3 ratio: {measured_ratio/s3_ratio:.12g}")
print(f"Coulomb 1/n^2 comparator ratio: {coulomb_ratio:.15g}")
print(f"Measured/Coulomb ratio: {measured_ratio/coulomb_ratio:.12g}")
print(f"Naive z, Grinin 2020 vs Fleurbaey 2018 (1S-3S): {z_1s3s:.6g}")
print(f"Naive z, Brandt 2022 vs de Beauvoir 1997 (2S-8D5/2): {z_2s8d:.6g}")
print(f"Predicted S3 nu(2S-8D)/nu(1S-3S): {1/s3_ratio:.12g}")
print(f"Measured nu(2S-8D)/nu(1S-3S): {1/measured_ratio:.12g}")
