# Queuing Systems - ECE NTUA

This repository contains six labs on probability, queues, Markov models and forecasting as part of the lab assignments of the Queueing Systems course at the 6th semester of ECE NTUA.

Most work is documented in jupyter notebooks, with supporting Octave/MATLAB scripts where necessary.

## Repository Structure

- `lab1/`: foundational probability models and Poisson processes
- `lab2/`: M/M/1 and M/M/1/K queue analysis (theory + Octave simulation)
- `lab3/`: custom simulation framework for finite-capacity queues
- `lab4/`: teletraffic dimensioning (Erlang-B) and heterogeneous servers
- `lab5/`: queueing networks (routing split and open Jackson network)
- `lab6/`: period detection and time-series forecasting on a real dataset

---

## Lab 1 

### Main topics
- Poisson distribution behavior and interpretation of parameter `lambda`
- Binomial-to-Poisson convergence under fixed `n*p`
- Poisson splitting/thinning properties
- Exponential distribution and minimum of independent exponential random variables
- Conditional tail probability with exponential memorylessness
- Poisson counting process and event-count statistics over time windows

### What was done
- Theoretical derivations and qualitative interpretation of distribution behavior.
- Experimental checks for sample mean/variance trends and convergence claims.
- Probability computations for call/event scenarios using Binomial and Poisson formulas.
- Verification of counting-process expectations for different observation windows.

### Main deliverable
- Notebook report with answers per question and supporting plots/calculations.

---

## Lab 2 

### Main topics
- M/M/1 steady-state theory
- Performance metrics from Little's law
- Finite-capacity birth-death queue M/M/1/3
- Transient-to-steady behavior of CTMC probabilities

### What was done
- Derived M/M/1 ergodicity condition (`rho < 1`) and stationary probabilities (`P_k = rho^k P_0`).
- Computed delay/waiting metrics and state tail probabilities analytically.
- Studied service-rate sensitivity for fixed arrival rate (`lambda = 10`) and interpreted utilization, delay, queue length, and throughput behavior.
- Built and analyzed an M/M/1/3 model with state-dependent arrivals (`lambda_i = lambda/(i+2)`), including blocking probability and average customers.
- Simulated transient probabilities for multiple service rates and compared convergence speed.

### Code and outputs
- `octave/MM1.m`: computes M/M/1 metrics over a range of `mu` and generates figures.
- `octave/MM1_3.m`: builds CTMC model (`ctmcbd`, `ctmc`), computes ergodic/transient probabilities, and plots.
- `solutions.ipynb` : full write-up with formulas, diagrams, and generated plots.

---

## Lab 3 

### Main topics
- Discrete-event style simulation of finite-capacity queues
- Convergence detection in Monte Carlo queue simulations
- Impact of load and service-policy dynamics

### What was done
- Designed a reusable queue simulation class (`MM1K_queue`) with shared functionality:
  - state tracking,
  - probability estimation,
  - average-customer evolution plotting,
  - convergence reporting.
- Implemented a first simulation variant for M/M/1/10:
  - random-number-driven transition logic,
  - optional warm-up exclusion (`first_arrivals`),
  - convergence criterion based on successive mean-customer estimates,
  - estimation of blocking probability and average delay via Little's law.
- Ran experiments for `lambda in {1, 5, 10}` with fixed `mu = 5` and interpreted convergence speed differences.
- Implemented a second variant with dynamic service-rate degradation/recovery policy:
  - service rate decays by 2% after departures until a minimum,
  - remains at minimum for a fixed number of services,
  - resets to a maximum value afterward.

### Main deliverables
- Detailed notebook + exported report describing class architecture, simulation logic, and findings.

---

## Lab 4 

### Main topics
- Telephone-center design and dimensioning
- Erlang-B blocking model (`M/M/c/c`)
- Numerical implementation tradeoffs (factorial vs iterative recursion)
- Queueing system with two heterogeneous servers and finite capacity

### What was done
- Derived steady-state probabilities for `M/M/c/c`, blocking probability, and blocking-rate expression.
- Implemented Erlang-B in two ways:
  - direct factorial formula,
  - stable iterative recursion.
- Compared numerical behavior and identified overflow/precision issues in direct evaluation for large parameters.
- Solved practical dimensioning scenarios:
  - required lines/trunks for target Grade of Service,
  - behavior under traffic growth,
  - sensitivity across offered-load assumptions.
- Modeled and analyzed a two-server non-identical system:
  - solved global balance equations analytically,
  - estimated blocking and average customers,
  - validated with simulation and convergence threshold tuning.

### Code and outputs
- `demo4.m`: simulation of the heterogeneous two-server finite-capacity system.
- `ex1-5.m`: iterative search for required trunks under Erlang-B target.
- `solutions.ipynb`: derivations, simulation evidence, and plots.

---

## Lab 5 

### Main topics
- Network with alternative routing and split traffic optimization
- Open queueing network analysis under Jackson assumptions

### What was done
- Stated modeling assumptions required to treat links as M/M/1 queues.
- Converted link capacities to service rates in packets/sec and formed split flows (`lambda_1`, `lambda_2`) via routing parameter `alpha`.
- Formulated end-to-end delay as a weighted queueing-delay objective and identified the split minimizing expected delay.
- Defined/used node-intensity calculations for a 5-node open network.
- Computed per-node utilization and checked ergodicity.
- Identified bottleneck queue (max utilization).
- Estimated maximal admissible input rate before ergodicity breaks.
- Produced delay-vs-input trend and interpreted divergence near stability boundary.

### Main deliverable
- Notebook report with assumptions, derivations, computations, and interpretation.

---

## Lab 6 

### Main topics
- Time-series periodicity detection
- Forecasting with seasonal differencing/filter models
- Harmonic regression forecasting with uncertainty estimates
- Forecast-quality assessment with CRPS

### What was done
- Loaded and analyzed `dataset.mat` (`NumberOfTasks`, 1505 samples; 1200 training points).
- Implemented FFT-based dominant-period estimation:
  - `find_period_fft.m`: extracts strongest non-DC spectral component and converts to period.
  - `find_period.m`: runs period detection on training data.
- Implemented filter-based forecasting (`filter_forecasting.m`):
  - differencing at lag 1 and seasonal lag `T=24`,
  - recursive prediction using inverse-filter impulse response,
  - time-varying prediction intervals,
  - median CRPS computation.
- Implemented harmonic regression forecasting (`regression_forecasting.m`):
  - linear model with polynomial baseline (`d=0`) and seasonal harmonics (`T_A=24`, `T_B=168`),
  - in-sample fit and out-of-sample forecast,
  - prediction interval and MSE,
  - median CRPS computation for test horizon.

### Code and outputs
- `find_period.m`, `find_period_fft.m`: period estimation pipeline.
- `filter_forecasting.m`: seasonal-filter forecast + intervals + CRPS.
- `regression_forecasting.m`: harmonic regression forecast + intervals + MSE/CRPS.
- `dataset.mat`: source time-series data.

---

## Notes

- The project combines theory proofs, simulation, and practical engineering interpretation.
- Where applicable, results are cross-validated between analytical derivations and simulation outputs.
