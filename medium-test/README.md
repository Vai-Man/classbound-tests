# Medium Test: Classifier Boundary Comparison via Grand Tour

## Objective
Using a grand tour, compare the boundaries from the `rpart` and `PPtreeExt` models on the `data69-1` dataset available in the `classbound` package. This test reproduces the visual comparisons of model boundaries similar to Figure 11 (subplots b and c) in [Interactively exploring high-dimensional data and models in R](https://arxiv.org/abs/2602.21130) (and Chapter 15 of the corresponding [mulgar book](https://dicook.github.io/mulgar_book/15-forests.html)).

## What This Test Does

1. **Trains two classifiers** on the built-in `data69_1` dataset:
   - **Rpart**: Classic decision tree classifier
   - **PPtreeExt**: Projection Pursuit tree classifier

2. **Generates synthetic points near data**: Samples 40,000 points based on the actual data with added scaled noise, populating the space near the observed values.

3. **Computes predictions** for both classifiers across the entire simulated data.

4. **Creates animated GIFs** using the `tourr` package (guided tours and slice displays):
   - Tours smoothly rotate through the high-dimensional space
   - Colors represent classifier predictions
   - Allows visual comparison of how classifiers partition the feature space

5. **Generates static projection snapshots**: A 1x4 comparative plot showing the Original Data, PPtreeExt predicted classes, rpart predicted classes, and an explicitly highlighted Disagreement region.

## Animations

The script generates four `.gif` files:

### Data Projection Tour
![Data Projection via Grand Tour](data_projection.gif)  
Animation of the original `data69_1` dataset over a guided tour path.

### Rpart Tour
![Rpart Decision Boundaries via Grand Tour](rpart_tour.gif)  
Slice display animation of `rpart` boundaries, showing typical axis-aligned or rectangular regions.

### PPtreeExt Tour
![PPtreeExt Decision Boundaries via Grand Tour](pptree_tour.gif)  
Slice display animation of `PPtreeExt` boundaries, showing its oblique projection-based splits.

### Disagreement Tour
![Disagreement Regions via Grand Tour](disagreement_tour.gif)  
A dedicated slice visualization highlighting the exact areas where `rpart` and `PPtreeExt` yield different predictions.

## How to Run

```r
source("Tests/medium-test/medium-test.R")
```

This generates:
- `data_projection.gif`
- `rpart_tour.gif`
- `pptree_tour.gif`
- `disagreement_tour.gif`

## Insights

By comparing the two GIFs, you can visually appreciate:
- **Rpart's simplicity**: Axis-aligned splits create angular boundaries
- **PPtree's flexibility**: Oblique projections create smoother decision regions
- **Region overlap**: Areas of agreement vs. disagreement between methods
