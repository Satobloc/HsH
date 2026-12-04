import os
import re
import random
from dataclasses import dataclass
from typing import Dict, List, Optional, Tuple

import numpy as np
import pyvista as pv


# ============================================================
# CONFIGURATION
# ============================================================

DROPLET_RADIUS = 12.0
PROBE_RADIUS = 0.72

# These are simulation/aesthetic controls, not fitted physical constants.
SURFACE_TENSION = 0.72
ELASTIC_MODULUS = 0.82
VOLUME_RESTORE = 1.00
LAW_GAIN = 0.88
PROBE_RESPONSE = 0.92
PROBE_DRAG = 0.72

WINDOW_SIZE = (1450, 900)
RANDOM_SEED = None

AXES = ("x", "y", "z", "w")
PLANES = ("xy", "xz", "xw", "yz", "yw", "zw")

AXIS_COLORS = {
    "x": "red",
    "y": "green",
    "z": "deepskyblue",
    "w": "gold",
}

PLANE_COLORS = {
    "xy": "magenta",
    "xz": "cyan",
    "yz": "lime",
    "xw": "orange",
    "yw": "violet",
    "zw": "white",
}

if RANDOM_SEED is not None:
    random.seed(RANDOM_SEED)
    np.random.seed(RANDOM_SEED)


# ============================================================
# PARSING
# ============================================================

def signed_symbol(value: float, positive: str, negative: str, zero: str = "·") -> str:
    if value > 0:
        return positive
    if value < 0:
        return negative
    return zero


def get_compass_label(system: dict) -> str:
    manifold = next(iter(system["manifolds"].values()))

    x_sig = signed_symbol(manifold["h"]["x"], "⁺", "⁻")
    y_sig = signed_symbol(manifold["h"]["y"], "₊", "₋")
    z_sig = signed_symbol(manifold["h"]["z"], "⁺", "⁻")
    w_sig = signed_symbol(manifold["h"]["w"], "₊", "₋")

    g_up = (
        "ˣ"
        if manifold["w"]["xz"] > 0 or manifold["w"]["xw"] > 0
        else "ᵛ"
        if manifold["w"]["zw"] < 0 or manifold["w"]["xz"] < 0
        else "·"
    )
    g_lo = (
        "ₓ"
        if manifold["w"]["xy"] > 0 or manifold["w"]["yz"] > 0
        else "ᵥ"
        if manifold["w"]["yz"] < 0 or manifold["w"]["zw"] > 0
        else "·"
    )

    return f"[{x_sig}{y_sig}[{g_up}[H]{g_lo}]{z_sig}{w_sig}]"


def extract_number(pattern: str, text: str) -> Optional[float]:
    match = re.search(pattern, text, flags=re.IGNORECASE)
    return float(match.group(1)) if match else None


def extract_manifold(text_block: str) -> Tuple[dict, dict]:
    manifold = {
        "h": {axis: 0.0 for axis in AXES},
        "w": {plane: 0.0 for plane in PLANES},
    }
    parsed = {
        "h": {axis: False for axis in AXES},
        "w": {plane: False for plane in PLANES},
    }

    number = r"([+-]?(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][+-]?\d+)?)"

    for axis in AXES:
        patterns = [
            rf"\b{axis}\s*@\s*{number}\s*h\*?",
            rf"\b{axis}\s*[:=]\s*{number}\s*(?:h\b)?",
        ]
        for pattern in patterns:
            value = extract_number(pattern, text_block)
            if value is not None:
                manifold["h"][axis] = value
                parsed["h"][axis] = True
                break

    for plane in PLANES:
        patterns = [
            rf"\b{plane}\s*@\s*{number}\s*(?:ω|omega|w)\*?",
            rf"\b{plane}\s*[:=]\s*{number}\s*(?:ω|omega|w)?",
        ]
        for pattern in patterns:
            value = extract_number(pattern, text_block)
            if value is not None:
                manifold["w"][plane] = value
                parsed["w"][plane] = True
                break

    return manifold, parsed


def parse_record(raw_chunk: str) -> dict:
    uid_match = re.search(r"\b\d{9}\b", raw_chunk)
    uid = uid_match.group(0) if uid_match else f"UNKNOWN_{random.randint(1000, 9999)}"

    header = raw_chunk[:200]
    is_paired = bool(re.search(r"\bHH\b", header, flags=re.IGNORECASE))

    manifolds: Dict[str, dict] = {}
    parsed_fields: Dict[str, dict] = {}

    if is_paired:
        a_match = re.search(
            r"\bA\s*:(.*?)(?=\bB\s*:|$)",
            raw_chunk,
            re.DOTALL | re.IGNORECASE,
        )
        b_match = re.search(
            r"\bB\s*:(.*?)(?=\bpairing\s*:|\bcouplings?\s*:|$)",
            raw_chunk,
            re.DOTALL | re.IGNORECASE,
        )

        if a_match:
            manifolds["A"], parsed_fields["A"] = extract_manifold(a_match.group(1))
        if b_match:
            manifolds["B"], parsed_fields["B"] = extract_manifold(b_match.group(1))

    if not manifolds:
        h_match = re.search(
            r"\bH\s*:(.*?)(?=\bcouplings?\s*:|\bpairing\s*:|$)",
            raw_chunk,
            re.DOTALL | re.IGNORECASE,
        )
        source = h_match.group(1) if h_match else raw_chunk
        manifolds["H"], parsed_fields["H"] = extract_manifold(source)
        is_paired = False

    coupling_match = re.search(
        r"\bcouplings?\s*:(.*)$",
        raw_chunk,
        re.DOTALL | re.IGNORECASE,
    )
    coupling_block = coupling_match.group(1) if coupling_match else ""

    coupling_number = re.compile(
        r"\b([A-Za-z][A-Za-z0-9_\-]{1,30})\s*[:=@]\s*"
        r"([+-]?(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][+-]?\d+)?)"
    )

    couplings = {}
    for name, value_text in coupling_number.findall(coupling_block):
        lowered = name.lower()
        if lowered not in AXES and lowered not in PLANES:
            couplings[name] = float(value_text)

    parsed_count = 0
    total_count = len(manifolds) * (len(AXES) + len(PLANES))

    for key in manifolds:
        parsed_count += sum(parsed_fields[key]["h"].values())
        parsed_count += sum(parsed_fields[key]["w"].values())

    return {
        "id": uid,
        "type": "HH" if is_paired and len(manifolds) >= 2 else "H",
        "manifolds": manifolds,
        "parsed_fields": parsed_fields,
        "parsed_count": parsed_count,
        "total_count": total_count,
        "couplings": couplings,
        "raw_excerpt": raw_chunk[:500].replace("\n", " "),
    }


def split_entries(file_text: str) -> List[str]:
    by_id = [
        entry.strip()
        for entry in re.split(r"(?=\b\d{9}\b)", file_text)
        if len(entry.strip()) > 50
    ]
    if by_id:
        return by_id

    return [
        entry.strip()
        for entry in re.split(r"\n\s*\n", file_text)
        if len(entry.strip()) > 50
    ]


def get_target_file(directory: str) -> Optional[str]:
    txt_files = sorted(
        filename
        for filename in os.listdir(directory)
        if filename.lower().endswith(".txt")
    )

    if not txt_files:
        print(f"No .txt files found in:\n{directory}")
        return None

    print("\nAvailable universe-law files:\n")
    for index, filename in enumerate(txt_files, start=1):
        full_path = os.path.join(directory, filename)
        size_mb = os.path.getsize(full_path) / (1024 * 1024)
        print(f"  {index}. {filename}  ({size_mb:.2f} MB)")

    while True:
        response = input("\nEnter a file number, or press Enter to cancel: ").strip()

        if not response:
            return None

        try:
            selection = int(response)
        except ValueError:
            print("Enter a numeric file selection.")
            continue

        if 1 <= selection <= len(txt_files):
            return os.path.join(directory, txt_files[selection - 1])

        print(f"Enter a number from 1 to {len(txt_files)}.")


# ============================================================
# EFFECTIVE LAW
# ============================================================

@dataclass
class EffectiveLaw:
    raw_h: np.ndarray
    raw_planes: Dict[str, float]

    h: np.ndarray
    planes: Dict[str, float]

    h_contrast: np.ndarray
    plane_contrast: Dict[str, float]

    normalization_scale: float
    coupling_raw: float
    coupling: float
    source_count: int


def _normalized_value(value: float, scale: float) -> float:
    if abs(value) < 1e-15:
        return 0.0
    return float(np.tanh(value / scale))


def build_effective_law(system: dict) -> EffectiveLaw:
    sources = list(system["manifolds"].values())

    h_stack = np.asarray(
        [[source["h"][axis] for axis in AXES] for source in sources],
        dtype=float,
    )
    plane_stack = {
        plane: np.asarray([source["w"][plane] for source in sources], dtype=float)
        for plane in PLANES
    }

    raw_h = np.mean(h_stack, axis=0)
    raw_planes = {
        plane: float(np.mean(values))
        for plane, values in plane_stack.items()
    }

    h_contrast = np.std(h_stack, axis=0) if len(sources) > 1 else np.zeros(4)
    plane_contrast = {
        plane: float(np.std(values)) if len(sources) > 1 else 0.0
        for plane, values in plane_stack.items()
    }

    all_raw = list(np.abs(h_stack).ravel())
    for values in plane_stack.values():
        all_raw.extend(np.abs(values).ravel())

    nonzero = np.asarray([value for value in all_raw if value > 1e-15], dtype=float)
    if len(nonzero):
        normalization_scale = max(float(np.percentile(nonzero, 70)), 0.02)
    else:
        normalization_scale = 1.0

    h = np.asarray(
        [_normalized_value(value, normalization_scale) for value in raw_h],
        dtype=float,
    )
    planes = {
        plane: _normalized_value(value, normalization_scale)
        for plane, value in raw_planes.items()
    }

    if system["couplings"]:
        coupling_raw = float(
            np.mean([abs(value) for value in system["couplings"].values()])
        )
    elif len(sources) > 1:
        differences = list(h_contrast)
        differences.extend(plane_contrast.values())
        coupling_raw = float(np.mean(differences))
    else:
        coupling_raw = 0.0

    coupling = float(np.tanh(coupling_raw / normalization_scale))

    return EffectiveLaw(
        raw_h=raw_h,
        raw_planes=raw_planes,
        h=h,
        planes=planes,
        h_contrast=h_contrast,
        plane_contrast=plane_contrast,
        normalization_scale=normalization_scale,
        coupling_raw=coupling_raw,
        coupling=coupling,
        source_count=len(sources),
    )


# ============================================================
# DROPLET LAW RESPONSE
# ============================================================

def _safe_unit_vectors(points: np.ndarray) -> np.ndarray:
    lengths = np.linalg.norm(points, axis=1)
    lengths[lengths < 1e-12] = 1.0
    return points / lengths[:, None]


def _volume_restore(points: np.ndarray, target_radius: float) -> np.ndarray:
    radii = np.linalg.norm(points, axis=1)
    mean_cube = float(np.mean(np.maximum(radii, 1e-9) ** 3))
    if mean_cube <= 0:
        return points

    target_cube = target_radius ** 3
    scale = (target_cube / mean_cube) ** (VOLUME_RESTORE / 3.0)
    return points * scale


def droplet_deformation(
    base_points: np.ndarray,
    law: EffectiveLaw,
    time_step: float,
) -> Tuple[np.ndarray, np.ndarray, dict]:
    """
    Convert the hidden law coefficients into a single cohesive droplet.

    Surface tension suppresses high-frequency modes.
    Elastic modulus suppresses total deformation.
    Volume restoration keeps the body from simply inflating or collapsing.
    """
    t_fraction = float(np.clip(time_step / 100.0, 0.0, 1.0))
    tau = 4.0 * np.pi * t_fraction

    directions = _safe_unit_vectors(base_points)
    x = directions[:, 0]
    y = directions[:, 1]
    z = directions[:, 2]

    h_xyz = law.h[:3]
    h_w = law.h[3]
    p = law.planes

    activation = 0.34 + 0.66 * np.sin(0.5 * np.pi * t_fraction)
    elastic_response = 1.0 / (1.0 + 0.90 * ELASTIC_MODULUS)
    surface_filter = 1.0 / (1.0 + 4.5 * SURFACE_TENSION)

    # Low-order directional morphology.
    directional = x * h_xyz[0] + y * h_xyz[1] + z * h_xyz[2]

    # Visible 3D plane couplings become quadrupole-like shape terms.
    quadrupole = (
        p["xy"] * (2.0 * x * y)
        + p["xz"] * (2.0 * x * z)
        + p["yz"] * (2.0 * y * z)
    )

    # W-plane terms become phase-linked surface waves.
    hidden_wave = (
        p["xw"] * np.sin(np.pi * x + tau)
        + p["yw"] * np.sin(np.pi * y + 0.73 * tau + 1.7)
        + p["zw"] * np.sin(np.pi * z + 1.21 * tau + 3.1)
    ) / 3.0

    # Paired-law contrast creates a restrained lopsided mode.
    contrast_size = float(
        np.tanh(
            (
                np.mean(np.abs(law.h_contrast))
                + np.mean(list(law.plane_contrast.values()))
            )
            / max(law.normalization_scale, 1e-9)
        )
    )
    tri_lobe = (
        x ** 3
        - 3.0 * x * y ** 2
    ) * np.cos(0.63 * tau)

    # Coupling can produce a waist without splitting the body.
    waist = -(1.0 - z ** 2) * law.coupling * np.cos(0.47 * tau + 0.4)

    pulse = h_w * np.sin(tau + 0.5)

    low_modes = (
        0.24 * directional
        + 0.10 * pulse
        + 0.11 * waist
    )
    high_modes = (
        0.19 * quadrupole
        + 0.18 * hidden_wave
        + 0.10 * contrast_size * tri_lobe
    )

    radial_response = (
        elastic_response * low_modes
        + surface_filter * high_modes
    )

    radial_factor = 1.0 + activation * LAW_GAIN * radial_response
    radial_factor = np.clip(radial_factor, 0.48, 1.65)

    points = directions * (DROPLET_RADIUS * radial_factor)[:, None]

    # Axis-law anisotropy acts through the medium, not as a separate manifold mesh.
    axis_scale = 1.0 + (
        activation
        * LAW_GAIN
        * elastic_response
        * 0.18
        * h_xyz
    )
    axis_scale = np.clip(axis_scale, 0.72, 1.32)
    points *= axis_scale[None, :]

    # Rotational law values create nonuniform tangential drag within the fabric.
    omega = np.asarray(
        [p["yz"], -p["xz"], p["xy"]],
        dtype=float,
    )
    omega_field = np.broadcast_to(omega, directions.shape)
    swirl = np.cross(omega_field, directions)
    swirl_modulation = (
        0.55
        + 0.45 * np.sin(
            2.0 * np.pi * (0.37 * x + 0.51 * y - 0.29 * z) + tau
        )
    )

    points += (
        DROPLET_RADIUS
        * activation
        * 0.18
        * elastic_response
        * swirl
        * swirl_modulation[:, None]
    )

    # Hidden-plane shear is deliberately visible but strongly tension-filtered.
    hidden_shear = np.column_stack(
        (
            p["xw"] * np.sin(np.pi * z + tau),
            p["yw"] * np.sin(np.pi * x + 0.8 * tau),
            p["zw"] * np.sin(np.pi * y + 1.2 * tau),
        )
    )
    points += (
        DROPLET_RADIUS
        * activation
        * 0.10
        * surface_filter
        * hidden_shear
    )

    points = _volume_restore(points, DROPLET_RADIUS)

    radii = np.linalg.norm(points, axis=1)
    radial_strain = np.abs(radii / DROPLET_RADIUS - 1.0)
    tangential_strength = np.linalg.norm(swirl, axis=1)
    local_law_load = np.abs(quadrupole) + 0.7 * np.abs(hidden_wave)

    stress = (
        2.3 * radial_strain
        + 0.25 * tangential_strength
        + 0.16 * local_law_load
    )
    stress_scale = max(float(np.percentile(stress, 95)), 1e-9)
    stress = np.clip(stress / stress_scale, 0.0, 1.0)

    metrics = {
        "activation": activation,
        "elastic_response": elastic_response,
        "surface_filter": surface_filter,
        "contrast": contrast_size,
        "minimum_radius": float(np.min(radii)),
        "maximum_radius": float(np.max(radii)),
        "mean_radius": float(np.mean(radii)),
        "deformation_ratio": float(np.max(radii) / max(np.min(radii), 1e-9)),
        "mean_stress": float(np.mean(stress)),
        "peak_stress": float(np.max(stress)),
    }

    return points, stress, metrics


# ============================================================
# PROBE BODY
# ============================================================

def law_force_at(
    position: np.ndarray,
    velocity: np.ndarray,
    law: EffectiveLaw,
    tau: float,
) -> np.ndarray:
    position_scaled = position / DROPLET_RADIUS

    h_xyz = law.h[:3]
    p = law.planes

    omega = np.asarray(
        [p["yz"], -p["xz"], p["xy"]],
        dtype=float,
    )

    directional = 0.42 * h_xyz
    rotational = 0.82 * np.cross(omega, position_scaled)

    hidden = 0.34 * np.asarray(
        [
            p["xw"] * np.sin(tau + position_scaled[2] * np.pi),
            p["yw"] * np.sin(0.81 * tau + position_scaled[0] * np.pi),
            p["zw"] * np.sin(1.19 * tau + position_scaled[1] * np.pi),
        ],
        dtype=float,
    )

    coupled = 0.24 * law.coupling * np.asarray(
        [
            np.sin(0.67 * tau),
            np.cos(0.53 * tau + 0.8),
            np.sin(0.41 * tau + 2.1),
        ],
        dtype=float,
    )

    cohesive_return = -0.22 * position_scaled
    drag = -PROBE_DRAG * velocity

    return PROBE_RESPONSE * (
        directional
        + rotational
        + hidden
        + coupled
        + cohesive_return
    ) + drag


def simulate_probe(
    law: EffectiveLaw,
    time_step: float,
    safe_radius: float,
) -> Tuple[np.ndarray, np.ndarray, np.ndarray]:
    """
    Re-simulate from the same initial state on each slider update.

    This makes slider movement deterministic even when the user drags backward.
    """
    t_fraction = float(np.clip(time_step / 100.0, 0.0, 1.0))
    total_time = 0.15 + 9.0 * t_fraction
    steps = max(6, int(30 + 170 * t_fraction))
    dt = total_time / steps

    position = np.asarray(
        [-0.18 * DROPLET_RADIUS, 0.08 * DROPLET_RADIUS, 0.05 * DROPLET_RADIUS],
        dtype=float,
    )
    velocity = np.zeros(3, dtype=float)

    trail = [position.copy()]

    boundary_radius = max(
        PROBE_RADIUS * 2.5,
        safe_radius - PROBE_RADIUS * 1.8,
    )

    for index in range(steps):
        tau = 4.0 * np.pi * (index / max(steps - 1, 1))
        acceleration = law_force_at(position, velocity, law, tau)

        velocity += acceleration * dt
        position += velocity * dt

        distance = float(np.linalg.norm(position))
        if distance > boundary_radius:
            normal = position / max(distance, 1e-9)
            position = normal * boundary_radius

            normal_velocity = float(np.dot(velocity, normal))
            if normal_velocity > 0:
                velocity -= 1.55 * normal_velocity * normal

            velocity *= 0.78

        trail.append(position.copy())

    final_tau = 4.0 * np.pi * t_fraction
    final_force = law_force_at(position, velocity, law, final_tau)

    return position, np.asarray(trail), final_force


# ============================================================
# GRID AND VIEW
# ============================================================

def nice_grid_step(full_span: float, target_intervals: int = 12) -> float:
    raw_step = max(full_span / max(target_intervals, 1), 1e-6)
    power = 10.0 ** np.floor(np.log10(raw_step))
    normalized = raw_step / power

    if normalized <= 1.0:
        multiplier = 1.0
    elif normalized <= 2.0:
        multiplier = 2.0
    elif normalized <= 5.0:
        multiplier = 5.0
    else:
        multiplier = 10.0

    return float(multiplier * power)


def make_reference_grid(extent: float, step: float, z_level: float) -> pv.PolyData:
    extent = max(float(extent), float(step))
    count = int(np.ceil(extent / step))
    coordinates = np.arange(-count, count + 1, dtype=float) * step
    actual_extent = count * step

    points = []
    lines = []

    for coordinate in coordinates:
        start_index = len(points)
        points.extend(
            [
                (coordinate, -actual_extent, z_level),
                (coordinate, actual_extent, z_level),
            ]
        )
        lines.extend([2, start_index, start_index + 1])

        start_index = len(points)
        points.extend(
            [
                (-actual_extent, coordinate, z_level),
                (actual_extent, coordinate, z_level),
            ]
        )
        lines.extend([2, start_index, start_index + 1])

    mesh = pv.PolyData(np.asarray(points, dtype=float))
    mesh.lines = np.asarray(lines, dtype=np.int64)
    return mesh


# ============================================================
# DISPLAY HELPERS
# ============================================================

def direction_glyph(value: float) -> str:
    if value > 0:
        return "→"
    if value < 0:
        return "←"
    return "·"


def rotation_glyph(value: float, time_step: float) -> str:
    if abs(value) < 1e-12:
        return "·"

    frames = ("◐", "◓", "◑", "◒")
    frame = frames[int(abs(value) * time_step * 1.5) % len(frames)]
    return ("↻" if value > 0 else "↺") + frame


def coupling_color(value: float) -> str:
    magnitude = abs(value)
    if magnitude < 0.05:
        return "gray"
    if magnitude < 0.35:
        return "cyan"
    if magnitude < 0.75:
        return "yellow"
    return "red"


# ============================================================
# RENDERER
# ============================================================

def render_system(file_path: str) -> None:
    with open(file_path, "r", encoding="utf-8", errors="ignore") as handle:
        file_text = handle.read()

    entries = split_entries(file_text)
    if not entries:
        raise ValueError("No usable law records were found in the selected file.")

    chosen_index = random.randrange(len(entries))
    system = parse_record(entries[chosen_index])
    law = build_effective_law(system)

    print(f"\nLoaded: {os.path.basename(file_path)}")
    print(f"Detected records: {len(entries)}")
    print(f"Selected record: {chosen_index + 1}")
    print(f"Universe-law ID: {system['id']}")
    print(f"Law sources: {law.source_count}")
    print(f"Parsed fields: {system['parsed_count']} / {system['total_count']}")
    print(f"Normalization scale: {law.normalization_scale:.6g}")
    print(f"Coupling score: {law.coupling:.6f}")

    plotter = pv.Plotter(window_size=WINDOW_SIZE)
    plotter.set_background("black")
    plotter.enable_anti_aliasing()
    plotter.enable_parallel_projection()

    # Hidden law manifolds are not rendered.
    # Their coefficients drive this one visible cohesive medium.
    base_droplet = pv.Sphere(
        radius=DROPLET_RADIUS,
        phi_resolution=82,
        theta_resolution=82,
    )
    active_droplet = base_droplet.copy(deep=True)
    active_droplet.point_data["law_stress"] = np.zeros(active_droplet.n_points)

    plotter.add_mesh(
        active_droplet,
        scalars="law_stress",
        clim=(0.0, 1.0),
        cmap="turbo",
        opacity=0.84,
        smooth_shading=True,
        show_scalar_bar=False,
        name="universe_droplet",
    )

    # A faint wire skin suggests a continuous elastic fabric without dominating.
    plotter.add_mesh(
        active_droplet,
        style="wireframe",
        color="white",
        opacity=0.075,
        line_width=1,
        name="universe_fabric",
        reset_camera=False,
    )

    base_probe = pv.Sphere(
        radius=PROBE_RADIUS,
        phi_resolution=30,
        theta_resolution=30,
    )
    active_probe = base_probe.copy(deep=True)

    plotter.add_mesh(
        active_probe,
        color="white",
        smooth_shading=True,
        opacity=0.98,
        name="probe_body",
        reset_camera=False,
    )

    origin = np.zeros(3)
    grid_z_level = -DROPLET_RADIUS * 1.42
    grid_state = {"signature": None}

    plotter.camera_position = [
        (48.0, -70.0, 43.0),
        (0.0, 0.0, 0.0),
        (0.0, 0.0, 1.0),
    ]

    def update_reference_frame(
        droplet_points: np.ndarray,
        probe_position: np.ndarray,
    ) -> Tuple[float, float, float]:
        combined = np.vstack((droplet_points, probe_position[None, :]))

        maximum_radius = float(
            np.max(np.linalg.norm(combined - origin, axis=1))
        )
        xy_extent = float(
            max(
                np.max(np.abs(combined[:, 0])),
                np.max(np.abs(combined[:, 1])),
                DROPLET_RADIUS,
            )
        )

        plotter.camera.parallel_scale = max(16.0, maximum_radius * 1.34)
        plotter.camera.focal_point = tuple(origin)

        desired_grid_extent = max(16.0, xy_extent * 1.30)
        grid_step = nice_grid_step(desired_grid_extent * 2.0)
        grid_extent = float(
            np.ceil(desired_grid_extent / grid_step) * grid_step
        )

        signature = (round(grid_extent, 8), round(grid_step, 8))
        if signature != grid_state["signature"]:
            grid = make_reference_grid(
                extent=grid_extent,
                step=grid_step,
                z_level=grid_z_level,
            )

            plotter.add_mesh(
                grid,
                color="gray",
                line_width=1,
                opacity=0.25,
                lighting=False,
                name="adaptive_reference_grid",
                reset_camera=False,
            )

            x_axis = pv.Line(
                (-grid_extent, 0.0, grid_z_level),
                (grid_extent, 0.0, grid_z_level),
            )
            y_axis = pv.Line(
                (0.0, -grid_extent, grid_z_level),
                (0.0, grid_extent, grid_z_level),
            )

            plotter.add_mesh(
                x_axis,
                color="red",
                opacity=0.42,
                line_width=2,
                lighting=False,
                name="grid_x_axis",
                reset_camera=False,
            )
            plotter.add_mesh(
                y_axis,
                color="green",
                opacity=0.42,
                line_width=2,
                lighting=False,
                name="grid_y_axis",
                reset_camera=False,
            )

            grid_state["signature"] = signature

        plotter.reset_camera_clipping_range()
        return maximum_radius, grid_extent, grid_step

    def draw_law_indicator(time_step: float) -> None:
        x_position = 1175
        top = 850
        line_gap = 19

        plotter.add_text(
            "HIDDEN LAW SOURCE",
            position=(x_position, top),
            font_size=9,
            color="white",
            name="law_indicator_title",
            shadow=True,
        )

        for row, (axis, color) in enumerate(
            [
                ("x", "red"),
                ("y", "green"),
                ("z", "deepskyblue"),
                ("w", "gold"),
            ],
            start=1,
        ):
            value = law.h[AXES.index(axis)]
            plotter.add_text(
                f"{axis.upper()} {direction_glyph(value)} {value:+.3f}",
                position=(x_position, top - row * line_gap),
                font_size=8,
                color=color,
                name=f"law_axis_{axis}",
                shadow=True,
            )

        plane_top = top - 5 * line_gap
        for row, (plane, color) in enumerate(
            [
                ("xy", "magenta"),
                ("xz", "cyan"),
                ("yz", "lime"),
                ("xw", "orange"),
                ("yw", "violet"),
                ("zw", "white"),
            ]
        ):
            value = law.planes[plane]
            plotter.add_text(
                f"{plane.upper()} {rotation_glyph(value, time_step)} {value:+.3f}",
                position=(x_position, plane_top - row * line_gap),
                font_size=7,
                color=color,
                name=f"law_plane_{plane}",
                shadow=True,
            )

        plotter.add_text(
            f"COUPLING {law.coupling:.4f}",
            position=(x_position, plane_top - 6.5 * line_gap),
            font_size=8,
            color=coupling_color(law.coupling),
            name="law_coupling",
            shadow=True,
        )

    def update_time(time_step: float) -> None:
        droplet_points, stress, metrics = droplet_deformation(
            base_droplet.points.copy(),
            law,
            time_step,
        )

        # Surface tension gets one final geometric smoothing pass.
        smoothing_iterations = max(2, int(3 + SURFACE_TENSION * 9))
        smoothing_mesh = base_droplet.copy(deep=True)
        smoothing_mesh.points = droplet_points

        smoothed = smoothing_mesh.smooth_taubin(
            n_iter=smoothing_iterations,
            pass_band=max(0.045, 0.18 - 0.10 * SURFACE_TENSION),
        )
        droplet_points = _volume_restore(
            smoothed.points,
            DROPLET_RADIUS,
        )

        active_droplet.points = droplet_points
        active_droplet.point_data["law_stress"] = stress

        final_radii = np.linalg.norm(droplet_points, axis=1)
        safe_radius = float(np.min(final_radii))

        probe_position, trail, probe_force = simulate_probe(
            law,
            time_step,
            safe_radius=safe_radius,
        )

        active_probe.points = base_probe.points + probe_position

        if len(trail) >= 2:
            trail_curve = pv.Spline(trail, min(max(len(trail), 2), 250))
            plotter.add_mesh(
                trail_curve,
                color="white",
                opacity=0.42,
                line_width=2,
                name="probe_trail",
                reset_camera=False,
            )

        force_norm = float(np.linalg.norm(probe_force))
        if force_norm > 1e-9:
            force_arrow = pv.Arrow(
                start=probe_position,
                direction=probe_force / force_norm,
                scale=min(3.0, 0.8 + force_norm),
                tip_length=0.22,
                tip_radius=0.08,
                shaft_radius=0.025,
            )
            plotter.add_mesh(
                force_arrow,
                color="gold",
                opacity=0.75,
                name="probe_force_arrow",
                reset_camera=False,
            )

        view_radius, grid_extent, grid_step = update_reference_frame(
            droplet_points,
            probe_position,
        )

        draw_law_indicator(time_step)

        parsed_fraction = (
            system["parsed_count"] / system["total_count"]
            if system["total_count"]
            else 0.0
        )

        hud_lines = [
            f"DROPLET UNIVERSE   LAW ID {system['id']}",
            f"RECORD {chosen_index + 1}/{len(entries)}   SOURCES {law.source_count}",
            f"COMPASS {get_compass_label(system)}",
            f"PARSED {system['parsed_count']}/{system['total_count']} ({parsed_fraction:.0%})",
            f"SURFACE TENSION {SURFACE_TENSION:.3f}",
            f"ELASTIC MODULUS {ELASTIC_MODULUS:.3f}",
            f"MEAN RADIUS {metrics['mean_radius']:.3f}",
            f"RADIUS RANGE {metrics['minimum_radius']:.3f}–{metrics['maximum_radius']:.3f}",
            f"DEFORMATION RATIO {metrics['deformation_ratio']:.3f}",
            f"MEAN LAW STRESS {metrics['mean_stress']:.3f}",
            f"PROBE |F| {force_norm:.3f}",
            f"VIEW {view_radius:.3f}   GRID ±{grid_extent:.1f}/{grid_step:.1f}",
            "SURFACE COLOR: LOW → HIGH LAW LOAD",
        ]

        plotter.add_text(
            "\n".join(hud_lines),
            position="upper_left",
            font_size=8,
            color="white",
            name="droplet_hud",
            shadow=True,
        )

        plotter.render()

    plotter.add_slider_widget(
        update_time,
        rng=[0.0, 100.0],
        value=0.0,
        title="Law Evolution / Time",
        pointa=(0.32, 0.06),
        pointb=(0.68, 0.06),
        style="modern",
    )

    update_time(0.0)
    plotter.show()


# ============================================================
# STARTUP
# ============================================================

if __name__ == "__main__":
    script_directory = os.path.dirname(os.path.abspath(__file__))
    target = get_target_file(script_directory)

    if target:
        try:
            render_system(target)
        except Exception as exc:
            print("\nThe droplet renderer stopped with an error:")
            print(f"{type(exc).__name__}: {exc}")
            raise
