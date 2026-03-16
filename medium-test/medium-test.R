library(rpart)
library(PPtreeExt)
library(tourr)
library(RColorBrewer)

data(data69_1, package = "classbound")
data69_1$Y <- as.factor(data69_1$Y)

# Training the two classifiers
rpart_mod <- rpart(Y ~ ., data = data69_1)
pptree_mod <- PPtreeExtclass(Y ~ ., data = data69_1, PPmethod = "LDA")

set.seed(42)
grid_data <- as.data.frame(lapply(data69_1[,-1], function(x) runif(10000, min(x), max(x))))

# resulting classifications
c_rpart <- predict(rpart_mod, grid_data, type = "class")
c_pptree <- predict(pptree_mod, grid_data)
if (is.list(c_pptree)) c_pptree <- c_pptree[[2]]

cls <- brewer.pal(3, "Dark2")
c_pptree <- factor(c_pptree, levels = levels(c_rpart))
col_rpart <- cls[as.integer(c_rpart)]
col_pptree <- cls[as.integer(c_pptree)]

tour_data <- as.matrix(grid_data)
path <- save_history(tour_data, grand_tour(), max_bases = 50)

# output animations
render_gif(tour_data, planned_tour(path), display_xy(col=col_rpart, axes="bottomleft"), "rpart_tour.gif")
render_gif(tour_data, planned_tour(path), display_xy(col=col_pptree, axes="bottomleft"), "pptree_tour.gif")

