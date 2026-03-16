## Test Solutions

### 1. [Easy Test](easy-test/)
**Goal:** Verify that the explorapp UI renders correctly and existing simulation tabs work as expected.

- Tests the basic functionality of the app interface
- Validates that the "Basic-Sim", "SIM-Outliers", and "MixSim" tabs are functional
- Ensures decision boundaries and classifiers render without errors

### 2. [Medium Test](medium-test/)
**Goal:** Demonstrate advanced visualization using tour methods to explore classification boundaries.

- Uses the `tourr` package to create animated tours of high-dimensional decision surfaces
- Compares PPtree and Rpart classifiers dynamically
- Generates GIF animations of classifier behavior in action
- Useful for understanding how classifiers partition complex decision spaces

### 3. [Hard Test](hard-test/)
**Goal:** Validate the interactive "Draw Data" feature for custom dataset visualization.

- Allows users to click and draw custom datasets in the `explorapp` interface
- Computes decision boundaries in real-time for user-drawn data
- Tests interactivity, legend rendering, and responsive UI behavior
- Demonstrates the utility of custom data exploration for understanding classifier behavior