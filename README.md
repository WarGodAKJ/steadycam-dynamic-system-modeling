# Dynamic Modeling & Vibration Isolation of a 2-DOF Steady-Cam System

This academic modeling and simulation project investigates a passive 2-DOF camera-isolation mechanism intended to reduce vertical motion transmitted from a moving base to a camera. I derived the nonlinear equations of motion, linearized the velocity-dependent friction model about the nominal operating point, implemented both models in Simulink, and compared their responses under the same sinusoidal disturbance.

_Penn State ME 450 - Modeling of Dynamic Systems Computer Project_

## Project Overview

The platform and guide assembly are represented by mass $m_1$, while the camera and roller assembly are represented by mass $m_2$. Spring $k_2$ couples the camera to the platform, and a spring-damper suspension supports the platform. Vertical base motion $d(t)$ is the disturbance input, camera displacement $x_2(t)$ is the output, and relative motion between the masses produces a nonlinear viscous-friction force.

<p align="center">
  <img src="figures/free_body_platform.jpg" width="49%" alt="Free-body diagram of the platform mass">
  <img src="figures/free_body_camera.jpg" width="49%" alt="Free-body diagram of the camera mass">
</p>

## Engineering Objectives

- Derive the equations of motion and a nonlinear state-variable model.
- Linearize the nonlinear dynamics about the nominal operating point.
- Express the linearized system in numerical state-space form.
- Build linear and nonlinear Simulink implementations under identical excitation.
- Evaluate the linear approximation and quantify disturbance transmission.
- Test a mechanical parameter modification for improved vibration isolation.

## System Parameters

| Parameter | Value | Description |
|---|---:|---|
| $m_1$ | 0.5 kg | Platform and guide assembly |
| $m_2$ | 0.3 kg | Camera and roller assembly |
| $k_1$ | 10 N/m | Suspension stiffness |
| $k_2$ | 10 N/m | Camera-platform coupling stiffness |
| $b_1$ | 5 N·s/m | Suspension damping coefficient |
| $b_2$ | 1 N·s/m | Nonlinear friction coefficient |
| $v^{\ast}$ | 1 m/s | Friction-model reference velocity |

The nonlinear friction model is

$$
F_{NLD}=b_2\left[(v_2-v_1)+v^{\ast}\sin\left(\frac{v_2-v_1}{v^{\ast}}\right)\right].
$$

With $v^{\ast}=1\ \text{m/s}$, the implemented expression becomes $F_{NLD}=b_2[(v_2-v_1)+\sin(v_2-v_1)]$.

## Nonlinear Dynamic Model

Applying Newton's second law to each mass gives

$$
m_1\ddot{x}_1=-k_1(x_1-d)-b_1(\dot{x}_1-\dot{d})+k_2(x_2-x_1)+F_{NLD},
$$

$$
m_2\ddot{x}_2=-k_2(x_2-x_1)-F_{NLD}.
$$

The nonlinear behavior enters through the relative-velocity term in $F_{NLD}$.

## Linearization

The friction force was linearized about

$$x_1=x_2=v_1=v_2=0.$$

A first-order Taylor expansion gives

$$F_{NLD}\approx 2b_2(v_2-v_1),$$

which converts the local model into a linear system suitable for state-space simulation. This approximation is evaluated only for the tested operating condition and excitation.

## State-Space Model

Using the implemented state order and disturbance vector

$$
\mathbf{x}=\begin{bmatrix}x_1&v_1&x_2&v_2\end{bmatrix}^{T},\qquad
\mathbf{u}=\begin{bmatrix}d&\dot d\end{bmatrix}^{T},
$$

the numerical model is

$$
\dot{\mathbf{x}}=
\begin{bmatrix}
0&1&0&0\\
-40&-14&20&4\\
0&0&0&1\\
33.333&6.667&-33.333&-6.667
\end{bmatrix}\mathbf{x}
+
\begin{bmatrix}
0&0\\
20&10\\
0&0\\
0&0
\end{bmatrix}\mathbf{u},
$$

$$
y=\begin{bmatrix}0&0&1&0\end{bmatrix}\mathbf{x}=x_2.
$$

The full derivation is available in the [technical report](report/Project_Solution.pdf).

## Simulink Implementation

The linearized and original nonlinear equations were implemented in the same Simulink model and evaluated with the same 10-second input. The disturbance was a sine wave with amplitude 1 and frequency 2 Hz:

$$d(t)=\sin(4\pi t).$$

The model also supplies the corresponding derivative $\dot d(t)=4\pi\cos(4\pi t)$. The archived model was saved with MATLAB/Simulink R2024a.

![Combined linear and nonlinear Simulink model](figures/linear_nonlinear_simulink_model.png)

## Linear vs Nonlinear Comparison

![Input disturbance with linear and nonlinear camera responses](figures/linear_vs_nonlinear_response.png)

For the tested 2 Hz input, the linearized and nonlinear camera responses remained close in amplitude and phase. The linear model therefore provided a reasonable local approximation for this condition; the remaining discrepancy reflects the first-order approximation of the nonlinear friction term.

## Vibration Isolation Performance

For the baseline linear model, the reported ratios were

- overall peak output/input ratio: $R=0.5460$;
- steady-state ratio after the initial transient: $R_{ss}=0.3226$.

The peak ratio compares the largest camera displacement with the largest imposed base displacement over the full simulation. The steady-state ratio uses the response from $t\geq2$ s. In both cases, the modeled camera motion is lower than the base disturbance amplitude.

## Design Modification

A parameter modification was evaluated by reducing the coupling stiffness from $k_2=10$ N/m to $k_2=5$ N/m. The reported peak ratio decreased to $R_{new}=0.4820$, indicating lower peak disturbance transmission than the baseline case. This value was evaluated as one design change; it was not presented as a global optimum.

![Response after reducing the coupling stiffness](figures/reduced_stiffness_response.png)

## Key Results

| Metric | Baseline | Modified |
|---|---:|---:|
| Coupling stiffness $k_2$ | 10 N/m | 5 N/m |
| Peak output/input ratio | 0.5460 | 0.4820 |

Additional findings:

- Baseline steady-state output/input ratio: 0.3226.
- The linearized response was a close approximation of the nonlinear response for the tested 2 Hz disturbance.

## Engineering Takeaways

- First-order linearization provided a useful local approximation of the modeled nonlinear mechanical system.
- State-space form organized the coupled dynamics for numerical implementation and simulation.
- A shared Simulink excitation enabled direct comparison of the linear and nonlinear responses.
- Disturbance transmission in this modeled system was sensitive to the camera-platform coupling stiffness.
- The accuracy of the linear approximation depends on the operating region and excitation.

## Tools & Methods

MATLAB · Simulink · Newtonian mechanics · Nonlinear dynamics · First-order linearization · State-space modeling · Dynamic simulation · Vibration isolation

## Repository Contents

- [`simulink/`](simulink/) - combined linear and nonlinear Simulink implementation.
- [`matlab/`](matlab/) - response plotting and transmission-ratio calculations for logged simulation output.
- [`figures/`](figures/) - free-body diagrams, model view, and response comparisons.
- [`report/`](report/) - complete technical report with derivations and analysis.

## Full Technical Report

The complete derivations, state-space formulation, Simulink implementation, and analysis are available in the [technical report](report/Project_Solution.pdf).

## Author

Atharva Joshi  
B.S. Mechanical Engineering - Pennsylvania State University
