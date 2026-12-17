library(tidyverse)
library(rgl)   # install.packages("rgl") se precisar

# ---- dados -------------------------------------------------------------
x <- c(1, 2, 3)
y <- c(1, 3, 2)

X    <- cbind(1, x)                              # matriz de delineamento, 3 x 2
H    <- X %*% solve(t(X) %*% X) %*% t(X)         # projeção sobre C(X)
bhat <- solve(t(X) %*% X) %*% t(X) %*% y         # coordenadas
yhat <- as.vector(H %*% y)                       # a projeção em si
e    <- y - yhat

bhat   # (1, 0.5)
yhat   # (1.5, 2, 2.5)
e      # (-0.5, 1, -0.5)

tibble(x = x, y = y, yhat = yhat) |>
  ggplot(aes(x, y)) +
  geom_abline(intercept = bhat[1], slope = bhat[2],
              colour = "steelblue", linewidth = 1) +
  geom_segment(aes(xend = x, yend = yhat),
               linetype = "dashed", colour = "grey40") +
  geom_point(size = 3) +
  geom_point(aes(y = yhat), shape = 21, fill = "white", size = 3) +
  coord_equal() +
  labs(title = "Quadro 1: n pontos em R^(p+1)",
       subtitle = "a reta é o objeto; os resíduos são segmentos verticais")

um <- c(1, 1, 1)          # primeira coluna de X
xv <- x                   # segunda coluna de X

open3d()
# o plano C(X): normal = produto vetorial das duas colunas
nrm <- c(um[2]*xv[3] - um[3]*xv[2],
         um[3]*xv[1] - um[1]*xv[3],
         um[1]*xv[2] - um[2]*xv[1])          # = (1, -2, 1)
planes3d(nrm[1], nrm[2], nrm[3], d = 0, alpha = 0.25, color = "steelblue")

# geradores do subespaço
arrow3d(c(0,0,0), um, col = "grey30", type = "rotation", s = 0.05)
arrow3d(c(0,0,0), xv, col = "grey30", type = "rotation", s = 0.05)

# y (fora do plano) e sua projeção
arrow3d(c(0,0,0), y,    col = "black",     type = "rotation", s = 0.05)
arrow3d(c(0,0,0), yhat, col = "firebrick", type = "rotation", s = 0.05)

# o resíduo: liga yhat a y, perpendicular ao plano
segments3d(rbind(yhat, y), col = "firebrick", lwd = 3)

axes3d(); title3d(xlab = "obs 1", ylab = "obs 2", zlab = "obs 3")