Satellite Thruster Bracket: 3D Force-Moment & Stress Tensor Analysis
​A pure vector and matrix algebra script developed in MATLAB to evaluate 3D static equilibrium and structural failure criteria for a spacecraft thruster mounting bracket.
​Engineering Scope
​3D Vector Statics: Computes resultant thrust force (F_net) and magnitude from multi-axis thruster inputs. Calculates mounting point reaction moments (M = r x F) via cross products and thrust alignment angles relative to the spacecraft's principal axis.
​3D Stress Tensor & Failure Criteria: Constructs the 3x3 symmetric Cauchy stress tensor at the critical cross-section. Solves for principal stresses (sigma_1, sigma_2, sigma_3) via eigenvalue decomposition (eig). Evaluates maximum shear stress (tau_max) using the Tresca criterion, hydrostatic stress via matrix trace, and equivalent stress (sigma_vm) using the 3D Von Mises distortion energy criterion.
​Sample Output
​Resultant Thrust Magnitude: 282.13 N
​Resultant Moment Magnitude: 2.53 N·m
​Principal Axis Deviation Angle: 12.91 deg
​Principal Stresses (sigma_1, sigma_2, sigma_3): 91.56 MPa, 40.07 MPa, -27.03 MPa
​Max Shear Stress (tau_max): 59.30 MPa
​Von Mises Equivalent Stress (sigma_vm): 103.00 MPa
​Repository Contents
​bracket_stress_analysis.m: Main MATLAB script executing vector statics and stress tensor eigenvalue calculations.