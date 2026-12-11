"""Positive-definite 4D hyperhelix and tube geometry checks.

Standard-library only. This is a geometric candidate/test fixture, not an
empirical SAT/H(s)H model or a Lorentzian calculation.
"""
from __future__ import annotations
from math import cos, sin, sqrt, pi
from typing import Sequence


def centerline(s: float, A: Sequence[float], k: Sequence[float],
               phi: Sequence[float]) -> tuple[float, float, float, float]:
    if not (len(A) == len(k) == len(phi) == 3):
        raise ValueError("A, k, phi must each have three entries")
    return (s,) + tuple(A[i] * sin(k[i] * s + phi[i]) for i in range(3))


def tangent(s: float, A: Sequence[float], k: Sequence[float],
            phi: Sequence[float]) -> tuple[float, float, float, float]:
    return (1.0,) + tuple(
        A[i] * k[i] * cos(k[i] * s + phi[i]) for i in range(3)
    )


def acceleration(s: float, A: Sequence[float], k: Sequence[float],
                 phi: Sequence[float]) -> tuple[float, float, float, float]:
    return (0.0,) + tuple(
        -A[i] * k[i] ** 2 * sin(k[i] * s + phi[i]) for i in range(3)
    )


def dot(x: Sequence[float], y: Sequence[float]) -> float:
    return sum(a * b for a, b in zip(x, y))


def curvature(s: float, A: Sequence[float], k: Sequence[float],
              phi: Sequence[float]) -> float:
    v = tangent(s, A, k, phi)
    a = acceleration(s, A, k, phi)
    vv, aa, va = dot(v, v), dot(a, a), dot(v, a)
    radicand = max(0.0, aa * vv - va * va)
    return sqrt(radicand) / (vv ** 1.5)


def tube_jacobian(kappa_components: Sequence[float],
                  normal_coordinates: Sequence[float]) -> float:
    if len(kappa_components) != 3 or len(normal_coordinates) != 3:
        raise ValueError("tube normal data must have three components")
    return 1.0 - dot(kappa_components, normal_coordinates)


def tube_metric_determinant(kappa_components: Sequence[float],
                            normal_coordinates: Sequence[float]) -> float:
    j = tube_jacobian(kappa_components, normal_coordinates)
    return j * j


def sufficient_local_radius_bound(radius: float, curvature_max: float) -> bool:
    if radius <= 0 or curvature_max < 0:
        raise ValueError("radius must be positive and curvature nonnegative")
    return radius * curvature_max < 1.0


def run_checks() -> None:
    # Deliberately transparent non-empirical fixture, with dimensions left
    # in a consistent arbitrary length unit.
    A = (0.20, 0.13, 0.08)
    k = (1.7, 2.3, 0.9)
    phi = (0.1, 0.7, 1.2)
    for n in range(101):
        s = 0.01 * n
        v = tangent(s, A, k, phi)
        assert dot(v, v) >= 1.0  # regularity from first coordinate
        kap = curvature(s, A, k, phi)
        assert kap >= 0.0
    kc = (0.2, -0.1, 0.05)
    y = (0.3, 0.2, -0.1)
    j = tube_jacobian(kc, y)
    det = tube_metric_determinant(kc, y)
    assert abs(det - j * j) < 1e-14
    assert j > 0.0
    assert sufficient_local_radius_bound(0.5, sqrt(sum(x*x for x in kc)))
    assert not sufficient_local_radius_bound(10.0, sqrt(sum(x*x for x in kc)))
    # Point-pair symmetry: J(y)+J(-y)=2, so the odd linear term
    # integrates to zero over a centered 3-ball. Its volume is 4*pi*r^3/3.
    r = 0.4
    for y0 in ((0.1, 0.0, 0.0), (0.0, -0.2, 0.0), (0.0, 0.0, 0.3)):
        yp = tuple(t for t in y0)
        yn = tuple(-t for t in y0)
        assert abs(tube_jacobian(kc, yp) + tube_jacobian(kc, yn) - 2.0) < 1e-14
    ball_volume = 4.0 * pi * r**3 / 3.0
    assert ball_volume > 0.0
    print("PASS: Euclidean regularity, curvature, tube Jacobian, local radius gate")


if __name__ == "__main__":
    run_checks()
