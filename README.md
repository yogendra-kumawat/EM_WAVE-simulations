# 📡 Electromagnetic Wave Propagation Simulator

[![Platform](https://img.shields.io/badge/Platform-MATLAB-blue.svg)]()
[![Language](https://img.shields.io/badge/Language-MATLAB-orange.svg)]()
[![Domain](https://img.shields.io/badge/Domain-Electromagnetics-purple.svg)]()
[![Visualization](https://img.shields.io/badge/Visualization-3D%20Real--Time-green.svg)]()

A MATLAB simulation of **electromagnetic wave propagation** in a medium. Given a polarization vector, propagation vector, and frequency, the program computes all key EM wave parameters and renders a **real-time 3D animation** of both the **electric field** and **magnetic field** propagating through space — along with polarization type classification.

---

## 🧭 Table of Contents

- [Project Overview](#-project-overview)
- [Physics Background](#-physics-background)
- [File Structure](#-file-structure)
- [Function Reference](#-function-reference)
- [Live Dashboard](#-live-dashboard)
- [Usage](#-usage)
- [Example Input](#-example-input)
- [Future Improvements](#-future-improvements)

---

## 📖 Project Overview

This simulator takes a user-defined **electric field polarization vector** (complex-valued, supports amplitude & phase) and a **propagation vector k**, then:

1. Classifies the **polarization type** (linear, circular, or elliptical)
2. Computes **wave parameters** — wave number, wavelength, refractive index, velocity, and relative permittivity
3. Derives the **magnetic field** from the electric field using Maxwell's relations
4. Animates both fields propagating as **3D vector arrows** in a live 4-panel dashboard

---

## 🌊 Physics Background

<details>
<summary><strong>👉 Click to expand the Physics</strong></summary>

<br>

### Electric Field

The general form of a plane wave electric field:

$$\mathbf{E} = \left(E_x\hat{x} + E_y\hat{y} + E_z\hat{z}\right) e^{i(\mathbf{k}\cdot\mathbf{r})}$$

Where each component may be complex: $E_x = |E_x|e^{i\phi_x}$, encoding both amplitude and phase.

### Wave Number & Velocity

$$|\mathbf{k}| = \frac{2\pi}{\lambda}, \qquad v = \frac{2\pi}{|\mathbf{k}|} \cdot f$$

### Refractive Index & Relative Permittivity

$$n = \frac{c}{v}, \qquad \varepsilon_r = n^2 = \left(\frac{c}{v}\right)^2$$

### Magnetic Field (from Maxwell)

$$\mathbf{B} = \frac{\mathbf{k} \times \mathbf{E}}{n \cdot |\mathbf{k}|}$$

The magnetic field is always **perpendicular** to both **E** and **k**, forming the right-hand triad.

### Polarization Types

| Type | Condition |
|------|-----------|
| **Linear** | Phase difference Δφ = 0 or π |
| **Circular** | Equal amplitudes AND Δφ = π/2 |
| **Elliptical** | All other cases |

</details>

---

## 📁 File Structure

```
em_wave_simulator/
├── main.m            # Entry point — user input, orchestration, 4-panel plot
├── namer.m           # Generates LaTeX-style field expression strings
├── data_calc.m       # Computes wave parameters (k, λ, n, εᵣ, v)
├── polarizer.m       # Generates wave path and field vector positions
├── magnetic_field.m  # Derives magnetic field vector from electric field
├── typo.m            # Classifies polarization type
├── magnetic_field.asv # MATLAB autosave backup of magnetic_field.m
└── README.md
```

---

## 🔧 Function Reference

### `main.m` — Entry Point

Orchestrates all modules. Takes user input and renders the live 4-panel dashboard.

**Inputs (interactive prompt):**
```
Polarization vector : [Ex, Ey, Ez]   (complex values supported, e.g. [1, 1i, 0])
Propagation vector  : [kx, ky, kz]   (direction and magnitude of wave travel)
Frequency           : f              (in Hz)
```

---

### `namer.m` — Field Expression Generator

Builds a human-readable LaTeX-formatted string for the electric field equation displayed as a plot title.

```matlab
[expression, input] = namer(polarised, propogation)
```

| Argument | Description |
|----------|-------------|
| `polarised` | 1×3 vector — electric field amplitudes |
| `propogation` | 1×3 vector — propagation direction k |
| `expression` | Output LaTeX string for the field |
| `input` | 2×3 matrix stacking both vectors `[E; k]` |

---

### `data_calc.m` — Wave Parameter Calculator

Computes all key physical parameters of the EM wave in the medium.

```matlab
[wave_num, wavl_med, wavl_fmed, refract_index, rela_perm, velocity] = data_calc(vector, frequency)
```

| Output | Symbol | Formula |
|--------|--------|---------|
| `wave_num` | k | `√(kx²+ky²+kz²)` |
| `wavl_med` | λ_med | `v / f` |
| `wavl_fmed` | λ₀ | `c / f` |
| `refract_index` | n | `c / v` |
| `rela_perm` | εᵣ | `(c/v)²` |
| `velocity` | v | `(2π/\|k\|)·f` |

---

### `polarizer.m` — Wave Path & Vector Generator

Generates the 3D spatial positions of the wave path and the oscillating field vectors over 3 full wavelengths (300 sample points).

```matlab
[propo, wave, wow] = polarizer(vector, frequency)
```

| Output | Description |
|--------|-------------|
| `propo` | N×3 matrix — points along the propagation path |
| `wave` | N×3 matrix — total field position (path + oscillation) |
| `wow` | N×3 matrix — pure oscillation component only |

> **Note:** `wow` is used in subplot (2,2,1) to visualize the polarization ellipse/circle/line in isolation.

---

### `magnetic_field.m` — Magnetic Field Derivation

Derives the magnetic field **B** from the electric field using the cross-product relation from Maxwell's equations.

```matlab
[field_vector] = magnetic_field(vector, resist)
```

| Argument | Description |
|----------|-------------|
| `vector` | 2×3 matrix `[E; k]` |
| `resist` | Refractive index `n` (acts as impedance scaling) |
| `field_vector` | 2×3 matrix `[B; k]` — same format as input |

**Core formula:**
```matlab
field = cross(propogation, polarised) / (resist * mag)
```

---

### `typo.m` — Polarization Type Classifier

Classifies the wave polarization by decomposing the electric field into two orthogonal basis vectors perpendicular to **k**, then comparing amplitudes and phase difference.

```matlab
[type] = typo(vector)
```

| Output | Values |
|--------|--------|
| `type` | `"linear"`, `"circular"`, or `"ellipse"` |

**Algorithm:**
1. Build two orthogonal vectors `a`, `b` perpendicular to **k** (using a cross-product trick)
2. Project **E** onto `a` and `b` to get components `pa`, `pb`
3. Compare magnitudes and phase difference Δφ to classify

---

## 📊 Live Dashboard

The simulation renders a **2×2 subplot window** that updates in real time:

```
┌─────────────────────┬─────────────────────┐
│  (1,1) Polarization │  (1,2) Parameters   │
│  3D lissajous curve │  Wave number        │
│  titled: "linear"   │  Wavelengths        │
│  "circular"         │  Refractive index   │
│  "ellipse"          │  Permittivity       │
│                     │  Velocity           │
├─────────────────────┬─────────────────────┤
│  (2,1) Electric     │  (2,2) Magnetic     │
│  Field animated     │  Field animated     │
│  3D vector arrows   │  3D vector arrows   │
│  propagating along k│  propagating along k│
└─────────────────────┴─────────────────────┘
```

- Subplots (2,1) and (2,2) animate in **real time**, drawing one vector arrow per frame
- The animation loops continuously until the script is interrupted
- Both fields share the same propagation path — confirming **E ⊥ B ⊥ k**


<img width="400" height="225" alt="bandicam 2025-09-28 23-38-24-353" src="https://github.com/user-attachments/assets/6f0a13c7-ad15-49d1-9b8b-722cdd39ab4c" />

---

## ▶️ Usage

1. Open MATLAB and navigate to the project folder.
2. Run the main script:
   ```matlab
   main
   ```
3. Enter inputs at the prompts:
   ```
   enter polarization vector and propogation vector
   input type=[a,b,c],[x,y,z]
   >> [1, 1i, 0]       ← polarization (complex ok)
   >> [0, 0, 1]        ← propagation direction
   
   enter the frequency
   >> 3e8
   ```
4. The 4-panel figure opens and begins animating.

---

## 💡 Example Inputs

### Linear Polarization (z-propagation)
```matlab
Polarization : [1, 0, 0]
Propagation  : [0, 0, 1]
Frequency    : 3e8
```
Expected output: type = `"linear"`

### Circular Polarization
```matlab
Polarization : [1, 1i, 0]
Propagation  : [0, 0, 1]
Frequency    : 3e8
```
Expected output: type = `"circular"` (equal amplitudes, 90° phase shift)

### Elliptical Polarization
```matlab
Polarization : [2, 1i, 0]
Propagation  : [0, 0, 1]
Frequency    : 3e8
```
Expected output: type = `"ellipse"` (unequal amplitudes)

---


## 📦 Requirements

| Tool | Version |
|------|---------|
| MATLAB | R2020a or later recommended |
| No additional toolboxes required | — |

---

*Built with ❤️ using MATLAB for electromagnetic wave analysis.*
