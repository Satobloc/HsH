"""Exact Euclidean overlap of two 4-balls; standard library only."""
from math import acos, sin, pi, sqrt


def ball4_volume(R: float) -> float:
    if R < 0:
        raise ValueError("radius must be nonnegative")
    return 0.5 * pi**2 * R**4


def cap4_volume(R: float, a: float) -> float:
    if R <= 0:
        if R == 0:
            return 0.0
        raise ValueError("radius must be nonnegative")
    if a <= -R:
        return ball4_volume(R)
    if a >= R:
        return 0.0
    theta = acos(a / R)
    primitive = 3.0 * theta / 8.0 - sin(2.0 * theta) / 4.0 + sin(4.0 * theta) / 32.0
    return (4.0 * pi * R**4 / 3.0) * primitive


def overlap4_volume(d: float, R1: float, R2: float) -> float:
    if d < 0 or R1 < 0 or R2 < 0:
        raise ValueError("distance and radii must be nonnegative")
    if d >= R1 + R2:
        return 0.0
    if d <= abs(R1 - R2):
        return ball4_volume(min(R1, R2))
    x0 = (d*d + R1*R1 - R2*R2) / (2.0*d)
    return cap4_volume(R1, x0) + cap4_volume(R2, d - x0)


def overlap4_derivative(d: float, R1: float, R2: float) -> float:
    if not (abs(R1 - R2) < d < R1 + R2):
        raise ValueError("derivative formula applies only to partial overlap")
    x0 = (d*d + R1*R1 - R2*R2) / (2.0*d)
    rho2 = R1*R1 - x0*x0
    return -(4.0*pi/3.0) * max(0.0, rho2)**1.5


def run_checks() -> None:
    R = 2.0
    full = ball4_volume(R)
    assert abs(overlap4_volume(0.0, R, R) - full) < 1e-12
    assert overlap4_volume(2.0*R, R, R) == 0.0
    assert abs(overlap4_volume(0.5, 1.0, 3.0) - ball4_volume(1.0)) < 1e-12
    assert overlap4_volume(4.0, 1.0, 3.0) == 0.0
    # Radius-swap symmetry in a genuinely partial-overlap case.
    a = overlap4_volume(2.1, 1.7, 2.4)
    b = overlap4_volume(2.1, 2.4, 1.7)
    assert abs(a-b) < 1e-12
    # Compare the analytic derivative with a centered finite difference.
    d, r1, r2, h = 2.1, 1.7, 2.4, 1e-5
    numeric = (overlap4_volume(d+h, r1, r2)-overlap4_volume(d-h, r1, r2))/(2*h)
    analytic = overlap4_derivative(d, r1, r2)
    assert abs(numeric-analytic) < 1e-7
    print("PASS: 4-ball overlap limits, containment, symmetry, derivative")


if __name__ == "__main__":
    run_checks()
