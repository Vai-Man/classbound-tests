## Test Solutions

### 1. [Easy Test](easy-test/)
**Goal:** Verify that the explorapp UI renders correctly and existing simulation tabs work as expected.

- Tests the basic functionality of the app interface
- Validates that the "Basic-Sim", "SIM-Outliers", and "MixSim" tabs are functional
- Ensures decision boundaries and classifiers render without errors

### 2. [Medium Test](medium-test/)
**Goal:** Using a grand tour, compare the boundaries from the `rpart` and `PPtreeExt` models on the `data69-1` dataset.

- Uses the `tourr` package (guided tours and slice displays) to visualize high-dimensional decision surfaces.
- Compares `PPtreeExt` and `rpart` classifiers dynamically, referencing visualizations from Figure 11 in *Interactively exploring high-dimensional data and models in R*.
- Generates multiple GIF animations of classifier behavior, including original data paths, individual model slices, and explicit disagreement regions.
- Includes static 1x4 diagnostic plots snapshots summarizing prediction differences.

### 3. [Hard Test](hard-test/)
**Goal:** Validate the interactive "Draw Data" feature for custom dataset visualization.

- Allows users to click and draw custom datasets in the `explorapp` interface
- Computes decision boundaries in real-time for user-drawn data
- Tests interactivity, legend rendering, and responsive UI behavior
- Demonstrates the utility of custom data exploration for understanding classifier behavior