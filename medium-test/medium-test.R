# ---- Libraries ----
library(tourr)
library(rpart)
library(PPtreeExt)
library(classbound)

set.seed(123)

# ---- Load + Prepare Data ----
data("data69_1", package = "classbound")
df <- as.data.frame(data69_1)
df$Y <- factor(df$Y)

X <- df[, -1]
y <- df$Y
p <- ncol(X)

# ---- Train Models ----
cart_model <- rpart(Y ~ ., data = df)

pp_model <- PPtreeExtclass(
  Y ~ ., 
  data = df,
  PPmethod = "LDA"
)

# ---- Guided Projection Path ----
tour_path <- save_history(
  X,
  guided_tour(lda_pp(y)),
  max_bases = 80
)

# ---- Generate Points Near Data ----
n_sim <- 40000

idx <- sample(seq_len(nrow(X)), n_sim, replace = TRUE)
base_pts <- X[idx, ]

scale_vec <- apply(X, 2, sd)
noise_mat <- matrix(rnorm(n_sim * p), ncol = p)

# scale noise per dimension and shrink magnitude
noise_mat <- noise_mat * matrix(rep(scale_vec, each = n_sim), ncol = p)
noise_mat <- noise_mat * 0.22

sim_pts <- as.data.frame(as.matrix(base_pts) + noise_mat)
colnames(sim_pts) <- colnames(X)

# ---- Predictions ----
cart_pred <- predict(cart_model, sim_pts, type = "class")

pp_raw <- predict(pp_model, sim_pts)
pp_pred <- if (is.list(pp_raw)) pp_raw[[2]] else pp_raw

# ensure consistent factor levels
pp_pred <- factor(pp_pred, levels = levels(y))

# ---- Color Encoding ----
palette <- c("#1f77b4", "#d62728", "#ffbf00")

data_cols <- palette[as.integer(y)]
cart_cols <- palette[as.integer(cart_pred)]
pp_cols   <- palette[as.integer(pp_pred)]

# ---- Disagreement Detection ----
diff_flag <- cart_pred != pp_pred
cat("Model disagreement points:", sum(diff_flag), "out of", n_sim, "\n")

# highlight disagreement explicitly
diff_cols <- ifelse(diff_flag, "black", "grey80")

# ---- Guided Tour: Original Data ----
render_gif(
  X,
  planned_tour(tour_path),
  display_xy(
    col = data_cols,
    pch = 16,
    cex = 0.7,
    axes = "bottomleft"
  ),
  gif_file = "data_projection.gif",
  frames = 180
)

# ---- Slice Tour: PPtreeExt Boundaries ----
render_gif(
  sim_pts,
  planned_tour(tour_path),
  display_slice(
    col = pp_cols,
    v_rel = 0.045,
    axes = "bottomleft"
  ),
  gif_file = "pptree_tour.gif",
  frames = 180
)

# ---- Slice Tour: rpart Boundaries ----
render_gif(
  sim_pts,
  planned_tour(tour_path),
  display_slice(
    col = cart_cols,
    v_rel = 0.045,
    axes = "bottomleft"
  ),
  gif_file = "rpart_tour.gif",
  frames = 180
)

# ---- Slice Tour: Disagreement Regions ----
render_gif(
  sim_pts,
  planned_tour(tour_path),
  display_slice(
    col = diff_cols,
    v_rel = 0.045,
    axes = "bottomleft"
  ),
  gif_file = "disagreement_tour.gif",
  frames = 180
)

# ---- Static Projection Snapshot ----
nb <- dim(tour_path)[3]
final_basis <- matrix(tour_path[, , nb], ncol = 2)

proj_data <- as.matrix(X) %*% final_basis
proj_sim  <- as.matrix(sim_pts) %*% final_basis

par(mfrow = c(1, 4), mar = c(4, 4, 2, 1))

# (a) Data
plot(
  proj_data[,1], proj_data[,2],
  col = data_cols,
  pch = 16,
  cex = 0.6,
  main = "Data",
  xlab = "Comp 1", ylab = "Comp 2"
)

# (b) PPtreeExt
plot(
  proj_sim[,1], proj_sim[,2],
  col = pp_cols,
  pch = 16,
  cex = 0.3,
  main = "PPtreeExt",
  xlab = "Comp 1", ylab = "Comp 2"
)

# (c) rpart
plot(
  proj_sim[,1], proj_sim[,2],
  col = cart_cols,
  pch = 16,
  cex = 0.3,
  main = "rpart",
  xlab = "Comp 1", ylab = "Comp 2"
)

# (d) Disagreement
plot(
  proj_sim[,1], proj_sim[,2],
  col = diff_cols,
  pch = 16,
  cex = 0.3,
  main = "Disagreement",
  xlab = "Comp 1", ylab = "Comp 2"
)

par(mfrow = c(1,1))