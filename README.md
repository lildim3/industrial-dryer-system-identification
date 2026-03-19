# Industrial Dryer System Identification

This repository presents a system identification study of an industrial dryer based on experimentally recorded input-output data. The project was developed in the context of process modeling and identification, with the goal of selecting suitable measurements, preprocessing the signals, identifying mathematical models of the system, and comparing model quality under different excitation signals. :contentReference[oaicite:2]{index=2}

## Project Overview

The analyzed process is an industrial dryer consisting of an air tunnel, a fan, and a heater. The heater controls air temperature, while the fan controls airflow through the tunnel. The available measurements include time, heater voltage, fan voltage, output temperature, and airflow. The focus of this project is on identifying models that describe the temperature dynamics of the system. :contentReference[oaicite:3]{index=3}

Three types of excitation signals are analyzed:

- **step excitation**
- **PRBS (Pseudo-Random Binary Sequence)**
- **bipolar quarter-wave sequence**

For each case, the most suitable recorded experiment is selected, the sampling period is chosen, and the corresponding model is identified and validated. :contentReference[oaicite:4]{index=4}

## Main Objectives

The project aims to:

- analyze recorded measurements of an industrial thermal process
- select the most informative excitation signals for identification
- preprocess noisy experimental data
- determine an appropriate sampling period
- identify first- and second-order ARX models
- derive continuous-time equivalents of identified discrete models
- compare model accuracy under different excitation types
- study recursive least squares estimation with different forgetting factors :contentReference[oaicite:5]{index=5}

## System Description

The industrial dryer is a laboratory setup designed for studying dynamic temperature processes and applying system identification methods. It consists of:

- a closed air tunnel
- a fan and heater at one end
- temperature and airflow sensors inside the tunnel
- computer- or PLC-based actuation of the heater and fan voltages

The heater and fan voltages vary in the range from 0 to 10 V and are mapped to corresponding physical process quantities. The data used in this project were collected directly from the laboratory setup. :contentReference[oaicite:6]{index=6}

## Available Signals

The recorded datasets contain the following variables:

- `Time` – measurement time axis
- `Uheater` – heater input voltage
- `Ufan` – fan input voltage
- `Tout` – temperature inside the dryer tunnel
- `Qflow` – measured airflow rate

The airflow signal was recorded but was not the main focus of the identification procedure. :contentReference[oaicite:7]{index=7}

## Methodology

### 1. Data Selection
Several recorded experiments were available for each excitation type. The first step was to select the measurement that was most suitable for identification, based on criteria such as:

- separation of heater and fan influence
- sufficient excitation richness
- visibility of steady-state behavior
- reduced ambiguity between input effects
- acceptable noise level :contentReference[oaicite:8]{index=8}

### 2. Preprocessing
The selected signals were preprocessed before identification. This included:

- filtering using MATLAB's `movmean`
- downsampling / subsampling
- removing uninformative signal segments when needed

This step improved numerical conditioning and reduced the effect of measurement noise. :contentReference[oaicite:9]{index=9}

### 3. Sampling Period Selection
The original measurements were sampled with a period of **0.01 s**, but coarser sampling periods were adopted for identification based on system rise time and practical identifiability. For example:

- **Ts = 0.5 s** for step and PRBS analysis
- **Ts = 0.48 s** for the bipolar excitation case :contentReference[oaicite:10]{index=10}

### 4. Step Response Modeling
For the step excitation case, the system was approximated by a first-order transfer function with delay:

\[
G(s) = \frac{K}{\tau s + 1} e^{-Ls}
\]

The identified parameters were extracted from the response graph, resulting in:

- **K = 0.24**
- **τ = 2.55 s**
- **L = 0.95 s**

An equivalent first-order discrete ARX model was then derived. :contentReference[oaicite:11]{index=11}

### 5. ARX Identification
For PRBS and bipolar excitation data, first- and second-order ARX models were estimated using the **least squares method**. Since both heater and fan voltages influence the output temperature, the identified models were treated as **MISO systems** with:

- heater voltage as one input
- fan voltage as the second input
- outlet temperature as the output :contentReference[oaicite:12]{index=12}

### 6. Recursive Least Squares
The identification procedure was repeated using **exponentially weighted recursive least squares**, and the effect of different forgetting factors was analyzed in terms of:

- parameter convergence speed
- parameter stability
- prediction error evolution :contentReference[oaicite:13]{index=13}

## Key Results

### Step Excitation
For the step-response experiment, the third recorded measurement was selected because it clearly separated the effect of the heater and the fan and allowed meaningful analysis of the heater influence. The equivalent first-order ARX model obtained was:

\[
y(k) - 0.822y(k-1) = 0.043u(k-3) + e(k)
\]

This model was derived from the identified continuous-time parameters and the chosen sampling period. :contentReference[oaicite:14]{index=14}

### PRBS Excitation
For PRBS excitation, the third measurement was selected as the most informative, because it contained sufficiently long constant intervals and better separation between heater and fan influence. First- and second-order ARX models were identified and validated. The first-order model achieved a validation fit of **81.74%**, while the second-order model achieved **73.29%**, indicating that the simpler model already captured most of the dominant system dynamics. :contentReference[oaicite:15]{index=15}

The results also showed that the heater has a dominant effect on the system, while the fan influence is much smaller and slightly negative in steady-state gain, meaning fan activation can slightly reduce the measured temperature. :contentReference[oaicite:16]{index=16}

### Bipolar Excitation
For the bipolar quarter-wave input, the third recording was selected because it showed clearer excitation intervals and observable steady-state behavior. The identified models again showed consistency between first- and second-order structures. In this case, the second-order ARX model slightly outperformed the first-order one, with validation fits of **71.81%** versus **66.8%**. :contentReference[oaicite:17]{index=17}

## Interpretation

A key conclusion of the project is that the **heater input is the dominant driver of output temperature**, while the fan has a much weaker effect. For some identified models, the fan gain is negative, which is physically consistent with the idea that increased airflow can redistribute heat and slightly reduce local measured temperature. :contentReference[oaicite:18]{index=18}

The report also shows that increasing model order does not always produce a substantial improvement. In the PRBS case, the first-order model was already sufficiently expressive, while in the bipolar excitation case the second-order model gave a modest improvement. :contentReference[oaicite:19]{index=19}

## Tools and Technologies

- **MATLAB**
- system identification techniques
- least squares estimation
- recursive least squares
- ARX modeling
- transfer-function approximation
- signal preprocessing and filtering :contentReference[oaicite:20]{index=20}

## Suggested Repository Structure

```text
.
├── data/
│   ├── step_response_data.mat
│   ├── prbs_data.mat
│   └── bipolar_data.mat
├── src/
│   ├── preprocessing.m
│   ├── step_identification.m
│   ├── prbs_identification.m
│   ├── bipolar_identification.m
│   ├── arx_estimation.m
│   ├── recursive_ls.m
│   └── validation_plots.m
├── reports/
│   └── MIP_Projekat_Izvestaj.pdf
└── README.md# industrial-dryer-system-identification
System identification and modeling of an industrial dryer using step, PRBS, and bipolar excitation data, with ARX estimation, recursive least squares, and model validation in MATLAB.
