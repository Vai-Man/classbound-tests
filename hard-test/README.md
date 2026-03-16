# Hard Test: Interactive Draw Data Feature

**Related PR:** [#2 - Interactive Draw Data](https://github.com/natydasilva/classbound/pull/2)

## Objective
Test the **"Draw Data"** interactive tab in the explorapp, a new feature that lets users draw custom datasets by clicking on a 2D canvas and immediately visualize decision boundaries.

## What This Test Does

1. **Launches the explorapp** with a new **"Draw Data"** tab
2. **Allows interactive drawing** via mouse clicks on a canvas
3. **Provides immediate feedback** with decision boundary visualization
4. **Supports multiple classifiers** for custom data:
   - **Rpart**: Decision tree
   - **PPtree**: Projection Pursuit tree
   - **PPtreeExt**: Extended PPtree (with subsetting or multiple splits)
   - **Random Forest**: Ensemble method

## How to Run

```r
library(classbound)
explorapp(ui, server)
```

Then select the **"Draw Data"** tab.

## Interactive Workflow

1. **Select a class**: Use radio buttons to choose "sim1", "sim2", or "sim3"
2. **Click on the canvas** (left side) to place labeled points
3. **View real-time feedback**: Points appear with their class color
4. **Undo/Clear**: Remove points individually or reset the canvas
5. **Configure classifiers**:
   - Choose a **Rule** (1-8) for PPtree/Rpart split rules
   - Select **Modification** type: "Subsetting" or "Multiple splits"
6. **Click "Run Classifiers"**: Decision boundaries appear on the right
7. **Analyze**: Compare how Rpart, PPtree, PPtreeExt, and Random Forest partition your custom data

## Expected Behavior

- Before clicking: Canvas displays with a legend but no boundaries area
- After placing 5+ points in 2+ classes and clicking **Run Classifiers**: Four decision boundary plots appear below
- Different classifier methods show distinct partition styles:
  - **Rpart**: Axis-aligned rectangular regions
  - **PPtree**: Oblique, smoother boundaries
  - **PPtreeExt**: Potentially more complex due to multiple splits or subsetting
  - **Random Forest**: Smoothed ensemble boundaries