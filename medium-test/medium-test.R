library(rpart)
library(PPtreeExt)
library(tourr)
library(RColorBrewer)
library(classbound)
library(FNN)

data(data69_1, package = "classbound")
data69_1 <- as.data.frame(data69_1)
data69_1$Y <- as.factor(data69_1$Y)

real_data <- data69_1[, -1]

rpart_mod <- rpart(Y ~ ., data = data69_1)
pptree_mod <- PPtreeExtclass(Y ~ ., data = data69_1, PPmethod = "LDA")

set.seed(42)
grid_size <- floor(0.25 * nrow(real_data))

grid_data <- as.data.frame(
  lapply(real_data, function(x)
    runif(grid_size, min(x), max(x)))
)

pred_rpart <- predict(rpart_mod, grid_data, type = "class")

pred_pptree <- predict(pptree_mod, grid_data)
if (is.list(pred_pptree)) pred_pptree <- pred_pptree[[2]]

cls <- brewer.pal(length(levels(data69_1$Y)), "Dark2")

col_real <- cls[as.integer(data69_1$Y)]
col_grid_rpart <- adjustcolor(cls[as.integer(pred_rpart)], alpha.f = 0.3)
col_grid_pptree <- adjustcolor(cls[as.integer(pred_pptree)], alpha.f = 0.3)

nn <- get.knn(grid_data, k = 3)

boundary_rpart <- sapply(1:nrow(grid_data), function(i) {
  mean(pred_rpart[nn$nn.index[i, ]] != pred_rpart[i]) > 0.4
})

boundary_pptree <- sapply(1:nrow(grid_data), function(i) {
  mean(pred_pptree[nn$nn.index[i, ]] != pred_pptree[i]) > 0.4
})

grid_rpart <- grid_data[boundary_rpart, ]
grid_pptree <- grid_data[boundary_pptree, ]

col_rpart <- col_grid_rpart[boundary_rpart]
col_pptree <- col_grid_pptree[boundary_pptree]

combined_rpart <- as.matrix(rbind(real_data, grid_rpart))
combined_pptree <- as.matrix(rbind(real_data, grid_pptree))
combined_full <- as.matrix(rbind(real_data, grid_data))

pch_rpart <- c(rep(16, nrow(real_data)), rep(20, nrow(grid_rpart)))
cex_rpart <- c(rep(1.2, nrow(real_data)), rep(0.12, nrow(grid_rpart)))

pch_pptree <- c(rep(16, nrow(real_data)), rep(20, nrow(grid_pptree)))
cex_pptree <- c(rep(1.2, nrow(real_data)), rep(0.12, nrow(grid_pptree)))

path <- save_history(combined_full, grand_tour(), max_bases = 50)

render_gif(
  combined_rpart,
  planned_tour(path),
  display_xy(
    col = c(col_real, col_rpart),
    pch = pch_rpart,
    cex = cex_rpart,
    axes = "off"
  ),
  "rpart_tour.gif"
)

render_gif(
  combined_pptree,
  planned_tour(path),
  display_xy(
    col = c(col_real, col_pptree),
    pch = pch_pptree,
    cex = cex_pptree,
    axes = "off"
  ),
  "pptree_tour.gif"
)