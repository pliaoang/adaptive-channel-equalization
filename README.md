# ASP Term Project: Enhanced Approaches for NLMS and RLS Algorithms

> **Course:** Adaptive Signal Processing (COM5220), National Tsing Hua University, Fall 2024  |  Team of 3 (my part: NLMS and RLS baselines, shared integration and experiments)

Adaptive channel equalization for QPSK over an unknown multipath channel with AWGN. We implemented NLMS and RLS equalizers as baselines and two extensions of each — a **Decision Feedback Equalizer (DFE)** and **Data Reuse (DR)** — and compared all six on three channel types at high and low SNR.

![Problem setup](docs/figures/problem_setup.png)

## Overview

The receiver gets a known training sequence followed by data, both distorted by the channel. In **training mode** the equalizer adapts against the known sequence; in **decision-directed mode** it equalizes the data. Three channels are given:

| Channel | Training / data symbols | Character |
|---|---|---|
| 1 — static | 1,000 / 200,000 | fixed channel |
| 2 — quasi-static | 200 / 1,000 per block | changes between blocks |
| 3 — time-varying | 50 / 400 per block | changes within a short time |

## Method

- **NLMS** — LMS with the step size normalized by input power, for stable convergence.
- **RLS** — recursive least squares with forgetting factor λ; faster convergence, O(L²) per update.
- **DFE** — a feed-forward filter plus a feedback filter that cancels inter-symbol interference from past decisions; a soft decision (tanh) limits error propagation. Both filters are updated by NLMS or RLS.

  ![DFE structure](docs/figures/dfe_structure.png)

- **Data Reuse** — each block's training sequence is passed through the filter several times to converge further from the same short sequence.

  ![Data reuse](docs/figures/data_reuse_flow.jpg)

- **Parameter search** — grid search over filter length *L* and step size / λ for every channel and SNR. For RLS the best λ is 1 (keep all history) on channels 1–2 and 0.96 on the time-varying channel 3.

  ![Grid search of RLS on channel 2, high SNR](docs/figures/rls_grid_search.jpg)

## Results

BER in training mode (last 80 % of each training sequence, after convergence).

**High SNR**

| Method | Channel 1 | Channel 2 | Channel 3 |
|---|---|---|---|
| NLMS | 0.000625 | 0.020281 | 0.1086 |
| RLS | **0** | 0.0052031 | 0.03015 |
| NLMS-DFE | **0** | 0.010203 | 0.11132 |
| RLS-DFE | **0** | 0.0084062 | 0.0882 |
| DR-NLMS | 0.001 | **0.0045** | **0.0131** |
| DR-RLS | 0.002 | 0.0097 | 0.02272 |

**Low SNR**

| Method | Channel 1 | Channel 2 | Channel 3 |
|---|---|---|---|
| NLMS | 0.07125 | 0.069594 | 0.098775 |
| RLS | 0.059375 | 0.067891 | 0.07995 |
| NLMS-DFE | 0.06625 | 0.067828 | 0.099025 |
| RLS-DFE | 0.0625 | 0.065094 | 0.13005 |
| DR-NLMS | **0.06** | **0.05935** | 0.04576 |
| DR-RLS | 0.065 | 0.0607 | **0.044** |

**Training BER vs. decision-mode quality.** For NLMS and RLS, a clean constellation in training mode carries over to decision mode, so training BER is a reliable indicator:

![NLMS and RLS constellations](docs/figures/constellation_nlms_rls.png)

With DFE and Data Reuse this breaks down (“mismatch”): on channel 3 at high SNR, DR-NLMS has the lower training BER, yet DR-RLS separates the four QPSK points better on the actual data. We therefore ranked methods by **decision-mode constellation first, training BER second, complexity third**.

![DR-NLMS vs. DR-RLS on channel 3](docs/figures/constellation_dr.png)

**Complexity** (L = filter length, N = training length, R = reuse count): NLMS O(N·L), RLS O(N·L²), NLMS-DFE O(N·2L), RLS-DFE O(N·(2L)²), DR-NLMS O(R·N·L), DR-RLS O(R·N·L²).

**Final selection**

| Channel | High SNR | Low SNR |
|---|---|---|
| 1 — static | RLS | RLS-DFE |
| 2 — quasi-static | RLS | RLS-DFE |
| 3 — time-varying | DR-RLS | RLS |

## Usage

Requires MATLAB with the Communications Toolbox (`pskdemod`). The course data file `project_data2024.mat` is in `matlab/`. Run:

```matlab
cd matlab
main_Baseline   % NLMS / RLS, writes ans_static.mat, ans_qstatic.mat, ans_varying.mat
main_DFE        % NLMS-DFE / RLS-DFE (+ grid search)
main_DR         % data-reuse NLMS / RLS
```

## Project Structure

```
matlab/NLMS.m, RLS.m                          baseline equalizers (training + decision mode)
matlab/NLMS_DFE.m, RLS_DFE.m                  decision feedback equalizers
matlab/data_reused_NLMS.m, data_reused_RLS.m  data-reuse variants
matlab/main_*.m                               per-channel parameters and experiments
matlab/calculate_ser_ber.m, visualization.m   QPSK SER/BER and constellation plots
matlab/project_data2024.mat                   received training and data sequences for the three channels
docs/figures/                                 figures from the project report
```
