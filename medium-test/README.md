# Medium Test: Tour-Based Classifier Exploration

## Objective
Demonstrate how classifier decision boundaries behave when visualized through high-dimensional tours. This test shows the power of dynamic visualization in understanding complex classification spaces.

## What This Test Does

1. **Trains two classifiers** on the built-in `data69_1` dataset:
   - **Rpart**: Classic decision tree classifier
   - **PPtree**: Projection Pursuit tree classifier

2. **Generates synthetic grid data** within the data bounds (10,000 random points)

3. **Computes predictions** for both classifiers across the entire grid

4. **Creates animated GIFs** using the `tourr` package:
   - Tours smoothly rotate through the high-dimensional space
   - Colors represent classifier predictions
   - Allows visual comparison of how classifiers partition the feature space

## Animations

### Rpart Tour
![Rpart Decision Boundaries via Grand Tour](rpart_tour.gif)  
This animation shows how Rpart creates rectangular (axis-aligned) decision boundaries typical of tree-based methods.

### PPtree Tour
![PPtree Decision Boundaries via Grand Tour](pptree_tour.gif)  
This animation shows how PPtree creates oblique projection-based decision boundaries, often capturing more complex patterns.

## How to Run

```r
source("Tests/medium-test/medium-test.R")
```

This generates:
- `rpart_tour.gif` – Animation of Rpart boundaries
- `pptree_tour.gif` – Animation of PPtree boundaries

## Insights

By comparing the two GIFs, you can visually appreciate:
- **Rpart's simplicity**: Axis-aligned splits create angular boundaries
- **PPtree's flexibility**: Oblique projections create smoother decision regions
- **Region overlap**: Areas of agreement vs. disagreement between methods
