CE-QUAL-W2 v3.72 FPV Figure 7 package

WHAT THIS PACKAGE DOES
This is a source-level FPV surface heat-balance extension for W2 v3.72. It reads monthly Brazil forcing and the validated Figs 4-6 simulated inclined radiation/module-temperature series, then adds the paper's FPV surface fluxes to the W2 surface temperature calculation. It writes model temperatures through the normal W2 output system. This package is a calibrated reconstruction, not the authors' original source/model.

PACKAGE LAYOUT
source_fpv/v3.72/        Modified copy of the v3.72 Fortran source and Visual Fortran project.
run_case/                Passauna W2 case input files plus monthly FPV forcing and parameter CSVs.
validation/              Brazil validation workbook, Figs4_6_simulated.csv, and MATLAB plot/metrics script.

INPUT FILES
run_case/fpv_monthly_forcing.csv contains source-reported monthly RH/air temperature/wind/horizontal radiation, plus HT/Tpv simulation results from the earlier Figs 4-6 model. Its water-temperature column is retained only as a comparison reference and is not used as a model input. The Brazil source paper says some missing water-temperature records were estimated by regression, so these values should not be described as wholly independent direct observations. Day-of-year values are the workbook’s approximate month indices. The FPV source linearly interpolates the monthly series, including a December-to-January wrap, and scales the W2 shortwave profile to the monthly horizontal-radiation mean so radiation follows the model day/night cycle.
run_case/fpv_parameters.csv contains the calibrated/published constants used by the added surface-flux equations. LD=0.733 is calculated from the paper’s row-spacing equation using module length 1.9 m, tilt 15 degrees, and absolute latitude 25.51 degrees. gamma=0.30 is an initial assumption and must be calibrated; the paper does not provide a numeric value. Keep LD tied to the stated geometry; adjust gamma only as an explicitly documented calibration, and rerun W2 to compare error metrics.

WINDOWS BUILD AND RUN
1. Use a Windows x64 computer with Visual Studio and a compatible Intel Visual Fortran integration. The W2 v3.72 executable and its source project are Windows software.
2. Open source_fpv/v3.72/W2 model/W2 model_PAR.sln. Choose Release and x64, then Build. The project includes fpv_coupling.F90 and the modified temperature.F90. If the build fails, keep the untouched original v372 source and resolve compiler-version/project issues before replacing any executable.
3. Copy the rebuilt executable into run_case and name it w2_ivf64_FPV_v372.exe. Do not replace the original executable in the main v372 installation.
4. Open run_case and double-click Run_FPV_W2.bat. The case is set to warm up from Julian day 213 in 2017 through Julian day 730 (end of 2018). The January-December 2018 output is the comparison year. Check the console for “FPV surface coupling enabled”; if absent, stop because the run is not using the FPV extension.
5. A fresh W2Linkage1.w2l is created by the run. Open it in W2_Post/W2_Tools. Choose Time Series, select the water-temperature variable, then the surface layer and the segment nearest the measurement/FPV location. Export the time-series values to CSV. If the measured segment is unknown, export several nearby surface cells and document which one you compare.
6. In Excel, reduce the exported time series to two columns named Day and Tw_sim. Keep only the 2018 dates; convert them to day-of-year 1-365. Save as validation/w2_surface_temperature.csv. Do not use the 2017 warm-up points for the comparison. Compare against the source-reported monthly water-temperature reference values, which may include estimated missing records; do not describe this as an independent all-measured validation.
7. In MATLAB, set the current folder to validation and run plot_figure7.m. It writes FPV_Figure7_comparison.csv and Figure7_reproduced.png and prints ARE and relative RMSE. The source-reported reference values come from the workbook's Monthly_Data sheet and the metrics use (simulated-measured)/measured and the mean squared relative error.

LIMITS AND ASSUMPTIONS
- The supplied Brazil inputs are monthly summaries, not the high-frequency forcing used by the paper's 5-second run. The water-temperature reference series may include values estimated from the regression described in Rahaman et al. (2023). This package interpolates monthly means and uses the archived 2017-2019 flow/geometry case for hydrodynamics. Treat the result as an approximate reconstruction.
- The waterbody geometry/depth comes from the archived Passauna W2 case. Coverage LD is calculated from the paper geometry; transmitted fraction gamma is an assumption/fit parameter. The first parameter row is only a starting point.
- Figure 7's measured/simulated target metrics in the paper are ARE about 0.0006 and relative RMSE about 0.07. Use the same 12 monthly points for both metrics.
- This source package has not been built or run on this Mac. Build and model execution must be completed on Windows. The plotting script can be run in MATLAB after exporting the W2 time series.
