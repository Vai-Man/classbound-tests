# Easy Test: Basic App Functionality

**Related PR:** [#1 - Basic App Functionality](https://github.com/natydasilva/classbound/pull/1)

## Objective
Verify that the `explorapp` from the **classbound** package loads correctly and all basic simulation tabs are functional.

## What This Test Does

1. **Loads the classbound package** and the built-in dataset
2. **Launches the explorapp** interface with three default simulation scenarios:
   - **Basic-Sim**: Parameters for customizable bivariate normal distributions with different correlations
   - **SIM-Outliers**: Add outliers to existing classes and observe their effect on boundaries
   - **MixSim**: Use the MixSim method to generate overlapping mixture distributions

3. **Validates that**:
   - The Shiny app interface renders without errors
   - Each tab is accessible and responsive
   - Decision boundary plots (Rpart, PPtree, PPtreeExt, Random Forest) render correctly
   - The app responds to user inputs (rules, modifications, parameters)

## How to Run

```r
library(classbound)
explorapp(ui, server)
```

Then:
1. Switch between **Basic-Sim**, **SIM-Outliers**, and **MixSim** tabs
2. Adjust parameters in each tab (means, correlations, sample sizes, etc.)
3. Click **OK** to generate and visualize the decision boundaries
4. Verify that 4 classifier boundaries appear (Rpart, PPtree, PPtreeExt, Random Forest)

## Expected Behavior

- All tabs load without errors
- Plots are responsive and display clearly
- Decision boundaries reflect changes in input parameters
- Test error rates are displayed correctly in the plot titles
