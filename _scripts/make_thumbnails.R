# Μικρογραφίες (thumbnails) των άρθρων για τη λίστα άρθρων και την κοινοποίηση
# σε κοινωνικά δίκτυα (og:image). Χωρίς κείμενο σε κάποια γλώσσα, ώστε η ίδια
# εικόνα να χρησιμεύει και στο el/ και στο en/.
#
# Εκτέλεση από τη ρίζα του αποθετηρίου:   Rscript _scripts/make_thumbnails.R
# Γράφει το thumbnail.png στο el/posts/<slug>/ και στο en/posts/<slug>/.
# Για νέο άρθρο: πρόσθεσε μια συνάρτηση στη λίστα `thumbs` και ξανατρέξε.

col <- c(blue = "#4e79a7", orange = "#f28e2b", red = "#e15759", teal = "#76b7b2",
         green = "#59a14f", yellow = "#edc948", purple = "#b07aa1", grey = "#bab0ac")
ink <- "#33415c"
a <- function(x, al) grDevices::adjustcolor(x, alpha.f = al)

# μιγαδικό επίπεδο με ίσες κλίμακες (asp = 1)
plane <- function(xlim, ylim) {
  plot.new(); plot.window(xlim, ylim, asp = 1)
  abline(h = 0, v = 0, col = a(ink, 0.35), lwd = 2)
}
circ <- function(z0, r, ...) {
  t <- seq(0, 2 * pi, length.out = 300); lines(Re(z0) + r * cos(t), Im(z0) + r * sin(t), ...)
}

thumbs <- list(
  "cardano-bombelli" = function() {
    plane(c(-5.2, 5.2), c(-2.6, 2.6))
    # η καμπύλη y = x³ − 15x − 4, σε κλίμακα για να χωρά
    x <- seq(-4.4, 4.4, length.out = 400)
    lines(x, (x^3 - 15 * x - 4) / 14, col = a(col["blue"], 0.35), lwd = 5)
    u <- (2 + 1i) * exp(2i * pi * (0:2) / 3)
    circ(0, Mod(u[1]), col = a(col["blue"], 0.5), lwd = 3, lty = 2)
    for (k in 1:3) {
      segments(0, 0, Re(u[k]), Im(u[k]), col = a(ink, 0.35), lwd = 2)
      segments(Re(u[k]), Im(u[k]), Re(u[k] + Conj(u[k])), 0, col = a(ink, 0.35), lwd = 2, lty = 3)
    }
    points(Re(u), Im(u), pch = 19, cex = 3.4, col = col["blue"])
    points(Re(Conj(u)), Im(Conj(u)), pch = 19, cex = 3.4, col = col["orange"])
    points(Re(2 * Re(u)), rep(0, 3), pch = 21, cex = 3.6, bg = col["green"], col = "white", lwd = 2)
  }
)

thumbs[["from-descartes-to-hamilton"]] <- function() {
  plane(c(-3.2, 3.2), c(-1.7, 2.6))
  circ(0, 1, col = a(col["blue"], 0.5), lwd = 3, lty = 2)
  z <- 1.6 + 0.5i; w <- 0.45 + 1.1i; p <- z * w
  # γωνίες που προστίθενται
  t <- seq(0, Arg(z), length.out = 50); lines(0.55 * cos(t), 0.55 * sin(t), col = col["blue"], lwd = 5)
  t <- seq(Arg(z), Arg(p), length.out = 80); lines(0.75 * cos(t), 0.75 * sin(t), col = col["orange"], lwd = 5)
  for (v in list(list(z, col["blue"]), list(w, col["orange"]), list(p, col["green"])))
    arrows(0, 0, Re(v[[1]]), Im(v[[1]]), col = v[[2]], lwd = 7, length = 0.18)
  points(0, 1, pch = 19, cex = 2.6, col = col["purple"]); points(-1, 0, pch = 19, cex = 2.6, col = col["purple"])
}

thumbs[["complex-arithmetic"]] <- function() {
  plane(c(-3.4, 3.4), c(-2.3, 2.3))
  # ρίζες πολυωνύμων με πραγματικούς συντελεστές: ζεύγη συζυγών
  set.seed(3)
  for (k in 1:6) {
    z <- complex(real = runif(1, -3, 3), imaginary = runif(1, 0.4, 2))
    segments(Re(z), Im(z), Re(z), -Im(z), col = a(col["purple"], 0.35), lwd = 3, lty = 3)
    points(rep(Re(z), 2), c(Im(z), -Im(z)), pch = 19, cex = 3, col = col["blue"])
  }
  points(c(-2.4, 0.7, 2.6), c(0, 0, 0), pch = 19, cex = 3.2, col = col["green"])
}

thumbs[["complex-plane"]] <- function() {
  plane(c(-4.2, 4.2), c(-2.5, 2.5))
  t <- seq(0, 2 * pi, length.out = 300)
  polygon(3 * cos(t), sqrt(5) * sin(t), col = a(col["teal"], 0.18), border = col["blue"], lwd = 5)
  points(c(-2, 2), c(0, 0), pch = 19, cex = 3, col = col["orange"])
  p <- complex(real = 3 * cos(1.1), imaginary = sqrt(5) * sin(1.1))
  segments(c(-2, 2), 0, Re(p), Im(p), col = col["orange"], lwd = 4, lty = 2)
  points(Re(p), Im(p), pch = 19, cex = 3.2, col = col["green"])
}

thumbs[["polar-form-euler"]] <- function() {
  plane(c(-2.6, 2.6), c(-1.6, 1.6))
  circ(0, 1, col = a(col["blue"], 0.5), lwd = 3, lty = 2)
  z <- 1.08 * exp(1i * pi / 6); p <- z^(0:11)
  t <- seq(0, 11 * pi / 6, length.out = 200); lines(1.08^(t / (pi / 6)) * cos(t), 1.08^(t / (pi / 6)) * sin(t), col = a(col["purple"], 0.6), lwd = 3)
  points(Re(p[-1]), Im(p[-1]), pch = 19, cex = 2.4, col = col["orange"])
  t <- seq(0, pi / 6, length.out = 30); lines(0.35 * cos(t), 0.35 * sin(t), col = col["blue"], lwd = 5)
  arrows(0, 0, Re(z), Im(z), col = col["blue"], lwd = 7, length = 0.16)
  points(-1, 0, pch = 19, cex = 3, col = col["green"])
}

thumbs[["roots-of-unity"]] <- function() {
  plane(c(-2.1, 2.1), c(-1.4, 1.4))
  circ(0, 1, col = a(col["blue"], 0.4), lwd = 3, lty = 2)
  for (n in c(3, 5, 8)) {
    w <- exp(2i * pi * (0:(n - 1)) / n) * c(0.45, 0.75, 1)[match(n, c(3, 5, 8))]
    polygon(Re(w), Im(w), border = c(col["orange"], col["green"], col["blue"])[match(n, c(3, 5, 8))], lwd = 4, col = NA)
    points(Re(w), Im(w), pch = 19, cex = 2.2, col = c(col["orange"], col["green"], col["blue"])[match(n, c(3, 5, 8))])
  }
}

thumbs[["complex-logarithm"]] <- function() {
  plot.new(); plot.window(c(-3.2, 3.2), c(-8, 8), asp = NA)
  rect(-3.2, -pi, 3.2, pi, col = a(col["grey"], 0.25), border = NA)
  abline(h = 0, v = 0, col = a(ink, 0.35), lwd = 2)
  abline(h = c(-pi, pi), col = a(ink, 0.3), lty = 2, lwd = 2)
  x <- log(1.6); th <- 2.4
  segments(x, -8, x, 8, col = a(col["blue"], 0.5), lwd = 3, lty = 3)
  ys <- th + 2 * pi * (-2:1)
  points(rep(x, 4), ys, pch = 19, cex = 3, col = ifelse(abs(ys) <= pi, col["green"], col["blue"]))
}

thumbs[["branch-cuts"]] <- function() {
  plane(c(-2.1, 2.1), c(-1.4, 1.4))
  segments(-2.3, 0, 0, 0, col = col["red"], lwd = 6, lty = 2)
  points(0, 0, pch = 19, cex = 2.4, col = col["red"])
  t <- seq(0.02, 2 * pi - 0.02, length.out = 300)
  r <- 0.55 + 0.5 * t / (2 * pi)
  lines(r * cos(t + pi), r * sin(t + pi), col = col["blue"], lwd = 5)
  n <- length(t); arrows(r[n - 3] * cos(t[n - 3] + pi), r[n - 3] * sin(t[n - 3] + pi), r[n] * cos(t[n] + pi), r[n] * sin(t[n] + pi), col = col["blue"], lwd = 5, length = 0.2)
  points(c(1, -1) * 0, c(1.05, -1.05), pch = 19, cex = 2.6, col = col["orange"])
}

thumbs[["complex-trig-hyperbolic"]] <- function() {
  x <- seq(-1.5 * pi, 1.5 * pi, length.out = 300); y <- seq(-pi, pi, length.out = 200)
  m <- outer(x, y, function(a, b) log10(Mod(sin(complex(real = a, imaginary = b)))))
  par(mar = c(0, 0, 0, 0))
  image(x, y, pmin(pmax(m, -1.2), 1.1), col = colorRampPalette(c("#f7fbff", "#9ecae1", "#4e79a7", "#08306b"))(60), axes = FALSE, xlab = "", ylab = "", asp = 1)
  abline(h = 0, col = a("white", 0.7), lwd = 2)
  t <- seq(0, 2 * pi, length.out = 200)
  lines(cosh(1.2) * cos(t), sinh(1.2) * sin(t), col = col["green"], lwd = 5)
  points((-1:1) * pi, rep(0, 3), pch = 19, cex = 2.4, col = col["orange"])
}

thumbs[["inverse-trig-as-logs"]] <- function() {
  plane(c(-7.5, 7.5), c(-5, 5))
  rect(-pi / 2, -6, pi / 2, 6, col = a(col["purple"], 0.15), border = NA)
  w0 <- asin(complex(real = 2, imaginary = 0.6))
  k <- -2:2
  points(Re(w0) + 2 * k * pi, rep(Im(w0), 5), pch = 19, cex = 2.6, col = col["blue"])
  points(pi - Re(w0) + 2 * k * pi, rep(-Im(w0), 5), pch = 19, cex = 2.6, col = col["blue"])
  points(Re(w0), Im(w0), pch = 19, cex = 3.6, col = col["orange"])
}

thumbs[["visualizing-complex-functions"]] <- function() {
  # χρωματισμός πεδίου ορισμού της (z³ − 1)/(z² + 0,5)
  par(mar = c(0, 0, 0, 0)); plot.new(); plot.window(c(-1.95, 1.95), c(-1.3, 1.3), xaxs = "i", yaxs = "i")
  x <- seq(-1.95, 1.95, length.out = 450); y <- seq(1.3, -1.3, length.out = 300)
  z <- outer(y, x, function(y, x) complex(real = x, imaginary = y)); w <- (z^3 - 1) / (z^2 + 0.5)
  m <- Mod(w); L <- 0.5 + 0.8 / pi * atan(0.7 * log(pmax(m, 1e-300)))
  L <- L * (0.84 + 0.16 * (log2(pmax(m, 1e-300)) %% 1))
  cl <- hsv((Arg(w) %% (2 * pi)) / (2 * pi), pmin(1, 2 * (1 - L)), pmin(1, 2 * L))
  rasterImage(as.raster(matrix(cl, nrow(z))), -1.95, -1.3, 1.95, 1.3, interpolate = TRUE)
}

thumbs[["limits-continuity"]] <- function() {
  # ημιευθείες προς το 0 (αριστερά) και οι τιμές e^{−2iθ} της z̄/z (δεξιά)
  plot.new(); plot.window(c(-4.3, 4.3), c(-2.85, 2.85), asp = 1)
  th <- seq(0, 2 * pi, length.out = 13)[-13]
  cl <- hsv((th / (2 * pi) + 0.02) %% 1, 0.75, 0.85)
  for (k in seq_along(th)) {
    segments(-2.1 + 1.9 * cos(th[k]), 1.9 * sin(th[k]), -2.1, 0, col = cl[k], lwd = 6)
    points(-2.1 + 1.9 * cos(th[k]), 1.9 * sin(th[k]), pch = 19, cex = 1.6, col = cl[k])
  }
  points(-2.1, 0, pch = 19, cex = 2.4, col = ink)
  circ(2.4 + 0i, 1.6, col = a(ink, 0.35), lwd = 3, lty = 2)
  points(2.4 + 1.6 * cos(-2 * th), 1.6 * sin(-2 * th), pch = 19, cex = 3, col = cl)
  arrows(-0.05, 0, 0.6, 0, lwd = 5, col = a(ink, 0.5), length = 0.15)
}

thumbs[["cauchy-riemann"]] <- function() {
  # ένα μικρό πλέγμα (αριστερά) και η εικόνα του μέσω ολόμορφης f: στροφή και μεγέθυνση (δεξιά)
  plot.new(); plot.window(c(-4.3, 4.3), c(-2.85, 2.85), asp = 1)
  g <- seq(-1, 1, by = 0.4)
  for (a in g) {
    segments(-2.4 + a, -1, -2.4 + a, 1, col = col["blue"], lwd = 4)
    segments(-3.4, a, -1.4, a, col = col["orange"], lwd = 4)
  }
  rot <- function(x, y) { w <- 1.35 * exp(1i * 0.55) * complex(real = x, imaginary = y); cbind(2.3 + Re(w), Im(w)) }
  for (a in g) {
    p <- rot(c(a, a), c(-1, 1)); segments(p[1, 1], p[1, 2], p[2, 1], p[2, 2], col = col["blue"], lwd = 4)
    p <- rot(c(-1, 1), c(a, a)); segments(p[1, 1], p[1, 2], p[2, 1], p[2, 2], col = col["orange"], lwd = 4)
  }
  p <- rot(1, 1); points(p[1], p[2], pch = 19, cex = 3, col = col["red"])
  points(-1.4, 1, pch = 19, cex = 3, col = col["red"])
  arrows(-1.0, 0, -0.2, 0, lwd = 6, col = a(ink, 0.5), length = 0.18)
}

thumbs[["unreasonable-effectiveness"]] <- function() {
  # η σπείρα e^{(−γ + iω)t} (αριστερά) και η φθίνουσα ταλάντωση Re z(t) (δεξιά)
  plot.new(); plot.window(c(-4.3, 4.3), c(-2.85, 2.85), asp = 1)
  t <- seq(0, 14, length.out = 800); z <- exp((-0.18 + 1.6i) * t)
  lines(-2.5 + 1.7 * Re(z), 1.7 * Im(z), col = col["purple"], lwd = 5)
  points(-2.5 + 1.7, 0, pch = 19, cex = 2.6, col = col["orange"])
  abline(h = 0, col = a(ink, 0.25), lwd = 2)
  tt <- seq(0, 14, length.out = 800)
  lines(-0.2 + 4.3 * tt / 14, 1.7 * exp(-0.18 * tt) * cos(1.6 * tt), col = col["blue"], lwd = 5)
  lines(-0.2 + 4.3 * tt / 14, 1.7 * exp(-0.18 * tt), col = a(col["blue"], 0.4), lwd = 3, lty = 2)
  lines(-0.2 + 4.3 * tt / 14, -1.7 * exp(-0.18 * tt), col = a(col["blue"], 0.4), lwd = 3, lty = 2)
}

thumbs[["harmonic-functions"]] <- function() {
  # ροή γύρω από κύλινδρο: γραμμές ροής Im(z + 1/z) και ισοδυναμικές Re(z + 1/z)
  par(mar = c(0, 0, 0, 0)); plot.new(); plot.window(c(-3, 3), c(-2, 2), xaxs = "i", yaxs = "i")
  x <- seq(-3, 3, length.out = 361); y <- seq(-2, 2, length.out = 241)
  z <- outer(x, y, function(x, y) complex(real = x, imaginary = y)); w <- z + 1 / z
  w[Mod(z) < 1] <- NA
  contour(x, y, Re(w), levels = seq(-5, 5, by = 0.5), drawlabels = FALSE, add = TRUE, col = col["blue"], lwd = 3)
  contour(x, y, Im(w), levels = seq(-2.4, 2.4, by = 0.3), drawlabels = FALSE, add = TRUE, col = col["orange"], lwd = 3)
  symbols(0, 0, circles = 1, inches = FALSE, add = TRUE, bg = "#e8e6ef", fg = a(ink, 0.4), lwd = 3)
}

thumbs[["conformal-maps"]] <- function() {
  # δύο ευθείες που τέμνονται υπό 60° (αριστερά) και οι εικόνες τους μέσω της z², με την ίδια γωνία (δεξιά)
  plot.new(); plot.window(c(-4.3, 4.3), c(-2.85, 2.85), asp = 1)
  z0 <- 1 + 0.5i; t <- seq(-0.9, 0.9, length.out = 200)
  l1 <- z0 + t; l2 <- z0 + t * exp(1i * pi / 3)
  sh <- function(z, dx, s) cbind(dx + s * Re(z - z0), s * Im(z - z0))
  for (l in list(list(l1, col["blue"]), list(l2, col["orange"]))) lines(sh(l[[1]], -2.3, 1.7), col = l[[2]], lwd = 6)
  w0 <- z0^2
  for (l in list(list(l1, col["blue"]), list(l2, col["orange"]))) { w <- l[[1]]^2; lines(2.3 + 0.75 * Re(w - w0), 0.75 * Im(w - w0), col = l[[2]], lwd = 6) }
  a <- seq(0, pi / 3, length.out = 40); lines(-2.3 + 0.5 * cos(a), 0.5 * sin(a), col = ink, lwd = 4)
  ph <- Arg(2 * z0); lines(2.3 + 0.5 * cos(a + ph), 0.5 * sin(a + ph), col = ink, lwd = 4)
  points(c(-2.3, 2.3), c(0, 0), pch = 19, cex = 2.4, col = ink)
  arrows(-0.35, 0, 0.45, 0, lwd = 5, col = a(ink, 0.5), length = 0.15)
}

thumbs[["mobius-transformations"]] <- function() {
  # οριζόντιες ευθείες y = k (αριστερά) και οι εικόνες τους μέσω της 1/z: κύκλοι που εφάπτονται στο 0 (δεξιά)
  plot.new(); plot.window(c(-4.3, 4.3), c(-2.85, 2.85), asp = 1)
  ks <- c(-1.5, -1, -0.75, -0.5, 0, 0.5, 0.75, 1, 1.5)
  pal <- grDevices::colorRampPalette(c(col["blue"], col["teal"], col["orange"]))(length(ks))
  for (j in seq_along(ks)) {
    k <- ks[j]
    segments(-4.1, k * 1.5, -0.6, k * 1.5, col = pal[j], lwd = 6)
    if (k == 0) segments(0.6, 0, 4.1, 0, col = pal[j], lwd = 6)
    else { t <- seq(0, 2 * pi, length.out = 300); cen <- -1i / (2 * k); r <- 1 / (2 * abs(k))
      w <- cen + r * exp(1i * t); lines(2.35 + 1.5 * Re(w), 1.5 * Im(w), col = pal[j], lwd = 6) }
  }
  points(2.35, 0, pch = 19, cex = 2.2, col = ink)
  arrows(-0.45, 2.45, 0.45, 2.45, lwd = 5, col = a(ink, 0.5), length = 0.15)
}

thumbs[["contour-integrals"]] <- function() {
  # κλειστή καμπύλη με διαμέριση (αριστερά) και η «διαδρομή» των μερικών αθροισμάτων Riemann της z̄³ (δεξιά)
  plot.new(); plot.window(c(-4.3, 4.3), c(-2.85, 2.85), asp = 1)
  g <- function(t) (1 + 0.25 * cos(3 * t)) * exp(1i * t)
  n <- 22; tk <- 2 * pi * (0:n) / n; zk <- g(tk); fine <- g(seq(0, 2 * pi, length.out = 400))
  pal <- grDevices::colorRampPalette(c(col["blue"], col["teal"], col["orange"]))(n)
  lines(-2.2 + 1.7 * Re(fine), 1.7 * Im(fine), col = a(col["blue"], 0.35), lwd = 10)
  for (k in 1:n) segments(-2.2 + 1.7 * Re(zk[k]), 1.7 * Im(zk[k]), -2.2 + 1.7 * Re(zk[k + 1]), 1.7 * Im(zk[k + 1]), col = pal[k], lwd = 5)
  points(-2.2 + 1.7 * Re(zk[-1]), 1.7 * Im(zk[-1]), pch = 19, cex = 1.3, col = ink)
  w <- c(0, cumsum(Conj(zk[1:n])^3 * diff(zk)))
  s <- 3.6 / max(diff(range(Re(w))), diff(range(Im(w))))
  x0 <- 2.35 - s * mean(range(Re(w))); y0 <- -s * mean(range(Im(w)))
  for (k in 1:n) segments(x0 + s * Re(w[k]), y0 + s * Im(w[k]), x0 + s * Re(w[k + 1]), y0 + s * Im(w[k + 1]), col = pal[k], lwd = 7)
  points(x0, y0, pch = 19, cex = 2, col = ink)
  circ(complex(real = x0 + s * Re(w[n + 1]), imaginary = y0 + s * Im(w[n + 1])), 0.16, col = col["red"], lwd = 5)
}

thumbs[["cauchy-theorem"]] <- function() {
  # αριστερά: δύο καμπύλες γύρω από ανώμαλο σημείο (ίδιο ολοκλήρωμα, παραμόρφωση)· δεξιά: καμπύλη χωρίς ανώμαλο σημείο μέσα (0)
  plot.new(); plot.window(c(-4.3, 4.3), c(-2.85, 2.85), asp = 1)
  t <- seq(0, 2 * pi, length.out = 400)
  arrow_on <- function(z, k, cl) arrows(Re(z[k]), Im(z[k]), Re(z[k + 6]), Im(z[k + 6]), col = cl, lwd = 6, length = 0.18)
  b1 <- -1.9 + (1.9 + 0.35 * cos(3 * t) + 0.2 * sin(2 * t)) * exp(1i * t)
  b2 <- -1.9 + 0.75 * exp(1i * t)
  for (b in list(list(b1, col["orange"]), list(b2, a(col["orange"], 0.6)))) { lines(Re(b[[1]]), Im(b[[1]]), col = b[[2]], lwd = 6); arrow_on(b[[1]], 100, b[[2]]); arrow_on(b[[1]], 300, b[[2]]) }
  x0 <- -1.9; segments(x0 - 0.22, -0.22, x0 + 0.22, 0.22, col = col["red"], lwd = 7); segments(x0 - 0.22, 0.22, x0 + 0.22, -0.22, col = col["red"], lwd = 7)
  b3 <- 2.6 + 0.35i + (1.05 + 0.25 * cos(2 * t + 1)) * exp(1i * t)
  polygon(Re(b3), Im(b3), col = a(col["green"], 0.15), border = NA)
  lines(Re(b3), Im(b3), col = col["green"], lwd = 6); arrow_on(b3, 100, col["green"]); arrow_on(b3, 300, col["green"])
  x1 <- 2.3; y1 <- -1.75; segments(x1 - 0.22, y1 - 0.22, x1 + 0.22, y1 + 0.22, col = col["red"], lwd = 7); segments(x1 - 0.22, y1 + 0.22, x1 + 0.22, y1 - 0.22, col = col["red"], lwd = 7)
}

thumbs[["cauchy-integral-formula"]] <- function() {
  # αριστερά η f(z) = z³ − 0,4 με χρωματισμό πεδίου ορισμού· δεξιά ό,τι δίνει ο τύπος του Cauchy από τις τιμές στον κύκλο (0 έξω)
  plot.new(); plot.window(c(-4.3, 4.3), c(-2.85, 2.85), asp = 1)
  dc <- function(w) { m <- Mod(w); L <- 0.5 + 0.8 / pi * atan(0.7 * log(pmax(m, 1e-300)))
    L <- L * (0.84 + 0.16 * (log2(pmax(m, 1e-300)) %% 1))
    hsv((Arg(w) %% (2 * pi)) / (2 * pi), pmin(1, 2 * (1 - L)), pmin(1, 2 * L)) }
  x <- seq(-1.5, 1.5, length.out = 300); z <- outer(rev(x), x, function(y, x) complex(real = x, imaginary = y))
  w <- z^3 - 0.4; r <- 1.05
  rasterImage(as.raster(matrix(dc(w), nrow(z))), -4.1, -1.8, -0.5, 1.8, interpolate = TRUE)
  cl2 <- ifelse(Mod(z) < r, dc(w), "#241f35")
  rasterImage(as.raster(matrix(cl2, nrow(z))), 0.5, -1.8, 4.1, 1.8, interpolate = TRUE)
  for (cx in c(-2.3, 2.3)) circ(complex(real = cx), r * 1.2, col = "white", lwd = 5)
}

thumbs[["taylor-series"]] <- function() {
  # αριστερά η 1/(1 + x²) και ένα μερικό άθροισμα της σειράς της που απειρίζεται για |x| > 1· δεξιά ο δίσκος σύγκλισης και οι πόλοι ±i
  plot.new(); plot.window(c(-4.3, 4.3), c(-2.85, 2.85), asp = 1)
  sx <- 0.95; ox <- -2.25; oy <- -1.4; sy <- 2.6
  x <- seq(-1.9, 1.9, length.out = 500)
  segments(ox - 1.9 * sx, oy, ox + 1.9 * sx, oy, col = a(ink, 0.35), lwd = 2)
  lines(ox + sx * x, oy + sy / (1 + x^2), col = col["blue"], lwd = 6)
  S <- sapply(x, function(t) sum((-1)^(0:12) * t^(2 * (0:12))))
  ok <- abs(oy + sy * S) < 2.8
  lines(ox + sx * x[ok & x < 0], (oy + sy * S)[ok & x < 0], col = col["orange"], lwd = 5)
  lines(ox + sx * x[ok & x > 0], (oy + sy * S)[ok & x > 0], col = col["orange"], lwd = 5)
  abline(v = ox + c(-1, 1) * sx, col = a(ink, 0.3), lwd = 2, lty = 2)
  cx <- 2.4; s2 <- 1.25
  segments(cx - 1.7, 0, cx + 1.7, 0, col = a(ink, 0.35), lwd = 2); segments(cx, -1.75, cx, 1.75, col = a(ink, 0.35), lwd = 2)
  polygon(cx + s2 * cos(seq(0, 2 * pi, length.out = 200)), s2 * sin(seq(0, 2 * pi, length.out = 200)), col = a(col["green"], 0.15), border = NA)
  circ(complex(real = cx), s2, col = col["green"], lwd = 5, lty = 2)
  segments(cx - s2, 0, cx + s2, 0, col = col["blue"], lwd = 7)
  for (y in c(-1, 1)) { segments(cx - 0.17, y * s2 - 0.17, cx + 0.17, y * s2 + 0.17, col = col["red"], lwd = 7); segments(cx - 0.17, y * s2 + 0.17, cx + 0.17, y * s2 - 0.17, col = col["red"], lwd = 7) }
}

thumbs[["laurent-singularities"]] <- function() {
  # τα τρία είδη ανωμαλίας στο 0 με χρωματισμό πεδίου ορισμού: απαλείψιμη (sin z / z), πόλος τάξης 3 (cos z / z³), ουσιώδης (e^(1/z))
  plot.new(); plot.window(c(-4.3, 4.3), c(-2.85, 2.85), asp = 1)
  dc <- function(w) { m <- Mod(w); m[!is.finite(m)] <- 1e300; L <- 0.5 + 0.8 / pi * atan(0.7 * log(pmax(m, 1e-300)))
    L <- L * (0.84 + 0.16 * (log2(pmax(m, 1e-300)) %% 1))
    hsv((Arg(w) %% (2 * pi)) / (2 * pi), pmin(1, 2 * (1 - L)), pmin(1, 2 * L)) }
  panel <- function(f, h, cx) {
    x <- seq(-h, h, length.out = 260); z <- outer(rev(x), x, function(y, x) complex(real = x, imaginary = y))
    rasterImage(as.raster(matrix(dc(f(z)), nrow(z))), cx - 1.3, -1.3, cx + 1.3, 1.3, interpolate = TRUE)
  }
  panel(function(z) sin(z) / z, 3, -2.85)
  panel(function(z) cos(z) / z^3, 1.2, 0)
  panel(function(z) exp(1 / z), 0.35, 2.85)
}

thumbs[["residue-theorem"]] <- function() {
  # καμπύλη γύρω από τρεις πόλους, με μικρό κύκλο γύρω από τον καθένα· ένας πόλος έξω (γκρι)
  plot.new(); plot.window(c(-4.3, 4.3), c(-2.85, 2.85), asp = 1)
  t <- seq(0, 2 * pi, length.out = 400)
  b <- -0.4 + 0.1i + (2.6 + 0.3 * cos(3 * t + 0.5) + 0.15 * sin(2 * t)) * exp(1i * t) * complex(real = 1, imaginary = 0) * (1 + 0i)
  b <- complex(real = Re(b) * 1.15, imaginary = Im(b) * 0.85)
  polygon(Re(b), Im(b), col = a(col["orange"], 0.10), border = NA)
  lines(Re(b), Im(b), col = col["orange"], lwd = 6)
  for (k in c(60, 260)) arrows(Re(b[k]), Im(b[k]), Re(b[k + 6]), Im(b[k + 6]), col = col["orange"], lwd = 6, length = 0.18)
  xx <- function(z, cl) { segments(Re(z) - 0.2, Im(z) - 0.2, Re(z) + 0.2, Im(z) + 0.2, col = cl, lwd = 7); segments(Re(z) - 0.2, Im(z) + 0.2, Re(z) + 0.2, Im(z) - 0.2, col = cl, lwd = 7) }
  for (p in c(-1.7 + 0.6i, 0.3 - 0.8i, 0.9 + 1i)) { circ(p, 0.5, col = col["red"], lwd = 4); xx(p, col["red"]) }
  xx(3.6 - 1.9i, a(ink, 0.45))
}

thumbs[["real-integrals-residues-1"]] <- function() {
  # ημικυκλικό μονοπάτι με τους δύο πόλους της 1/(1 + z⁴) στο άνω ημιεπίπεδο (κόκκινοι) και τους δύο στο κάτω (γκρι)
  plot.new(); plot.window(c(-4.3, 4.3), c(-2.85, 2.85), asp = 1)
  oy <- -1.1; R <- 3.2; s <- 1.6
  segments(-4.2, oy, 4.2, oy, col = a(ink, 0.35), lwd = 2); segments(0, oy - 1.6, 0, oy + 3.7, col = a(ink, 0.35), lwd = 2)
  t <- seq(0, pi, length.out = 300)
  polygon(c(R * cos(t), -R), c(oy + R * sin(t), oy), col = a(col["orange"], 0.12), border = NA)
  lines(R * cos(t), oy + R * sin(t), col = col["orange"], lwd = 6); segments(-R, oy, R, oy, col = col["orange"], lwd = 6)
  arrows(1.2, oy, 1.7, oy, col = col["orange"], lwd = 6, length = 0.18)
  arrows(0.25, oy + R, -0.25, oy + R, col = col["orange"], lwd = 6, length = 0.18)
  xx <- function(x, y, cl) { segments(x - 0.2, y - 0.2, x + 0.2, y + 0.2, col = cl, lwd = 7); segments(x - 0.2, y + 0.2, x + 0.2, y - 0.2, col = cl, lwd = 7) }
  for (k in c(1, 3)) xx(s * cos(k * pi / 4), oy + s * sin(k * pi / 4), col["red"])
  for (k in c(5, 7)) xx(s * cos(k * pi / 4), oy + s * sin(k * pi / 4), a(ink, 0.4))
}

thumbs[["real-integrals-residues-2"]] <- function() {
  # μονοπάτι με μικρή παράκαμψη στο 0· το μεγάλο τόξο ξεθωριάζει όσο μικραίνει το |e^{iz}| = e^{-y}
  plot.new(); plot.window(c(-4.3, 4.3), c(-2.85, 2.85), asp = 1)
  oy <- -1.6; R <- 3.4; e <- 0.55
  segments(-4.2, oy, 4.2, oy, col = a(ink, 0.35), lwd = 2); segments(0, oy - 1.1, 0, oy + 4.2, col = a(ink, 0.35), lwd = 2)
  t <- seq(0, pi, length.out = 300); te <- seq(pi, 0, length.out = 100)
  polygon(c(R * cos(t), -R, -e, e * cos(te)), c(oy + R * sin(t), oy, oy, oy + e * sin(te)), col = a(col["orange"], 0.12), border = NA)
  segments(-R, oy, -e, oy, col = col["orange"], lwd = 6); segments(e, oy, R, oy, col = col["orange"], lwd = 6)
  lines(e * cos(te), oy + e * sin(te), col = col["orange"], lwd = 6)
  for (j in 1:299) segments(R * cos(t[j]), oy + R * sin(t[j]), R * cos(t[j + 1]), oy + R * sin(t[j + 1]),
                            col = a(col["orange"], 0.15 + 0.85 * exp(-1.6 * sin(t[j]))), lwd = 6)
  arrows(1.6, oy, 2.1, oy, col = col["orange"], lwd = 6, length = 0.18)
  segments(-0.2, oy - 0.2, 0.2, oy + 0.2, col = col["red"], lwd = 7); segments(-0.2, oy + 0.2, 0.2, oy - 0.2, col = col["red"], lwd = 7)
}

thumbs[["fourier-series"]] <- function() {
  # τετραγωνικός παλμός (μπλε) και μερικό άθροισμα Fourier με το φαινόμενο Gibbs (πορτοκαλί)
  plot.new(); plot.window(c(-2.2 * pi, 2.2 * pi), c(-1.6, 1.6))
  x <- seq(-2.1 * pi, 2.1 * pi, length.out = 2000)
  segments(-2.15 * pi, 0, 2.15 * pi, 0, col = a(ink, 0.35), lwd = 2)
  for (k in -2:1) segments(k * pi, ifelse(k %% 2 == 0, 1, -1), (k + 1) * pi, ifelse(k %% 2 == 0, 1, -1), col = col["blue"], lwd = 7)
  S <- 4 / pi * colSums(sin(outer(2 * (0:11) + 1, x)) / (2 * (0:11) + 1))
  lines(x, S, col = col["orange"], lwd = 5)
}

thumbs[["parseval"]] <- function() {
  # ορθογώνιο τρίγωνο με τα τετράγωνα των πλευρών· το τετράγωνο της υποτείνουσας χωρισμένο σε λωρίδες ∝ 1/n² (Parseval)
  plot.new(); plot.window(c(-3.4, 3.4), c(-2.3, 2.55), asp = 1)
  A <- c(-1, -0.5); B <- c(0.7, -0.5); C <- c(-1, 0.75)
  sq <- function(P, Q, cl) { d <- Q - P; n <- c(-d[2], d[1]); polygon(rbind(P, Q, Q + n, P + n), col = a(cl, 0.85), border = "white", lwd = 3) }
  sq(B, A, col["orange"]); sq(A, C, col["green"])
  # υποτείνουσα C→B, τετράγωνο προς τα έξω, σε λωρίδες
  d <- B - C; nrm <- c(d[2], -d[1]); w <- 1 / (1:30)^2; w <- cumsum(c(0, w / sum(w)))
  cls <- c(col["blue"], col["teal"])
  for (k in 1:30) { P1 <- C + w[k] * d; P2 <- C + w[k + 1] * d
    polygon(rbind(P1, P2, P2 - nrm, P1 - nrm), col = a(cls[(k - 1) %% 2 + 1], 0.9), border = "white", lwd = 1.5) }
  polygon(rbind(A, B, C), col = "white", border = ink, lwd = 4)
}

thumbs[["fourier-transform"]] <- function() {
  # γραμμές 2L|c_n| που γεμίζουν την καμπύλη |2 sin ω / ω| (από τη σειρά στο ολοκλήρωμα)
  plot.new(); plot.window(c(-16, 16), c(-0.25, 2.25))
  w <- seq(-15.5, 15.5, length.out = 1500); sinc <- function(w) ifelse(w == 0, 2, 2 * sin(w) / w)
  L <- 6; wn <- pi * (-29:29) / L
  segments(wn, 0, wn, abs(sinc(wn)), col = col["blue"], lwd = 5, lend = 1)
  lines(w, abs(sinc(w)), col = col["orange"], lwd = 6)
  segments(-16, 0, 16, 0, col = a(ink, 0.35), lwd = 2)
}

thumbs[["fourier-convolution-ode"]] <- function() {
  # εξίσωση θερμότητας: δύο παλμοί που λειαίνονται και ενώνονται (G_t * u0 για διάφορα t)
  plot.new(); plot.window(c(-4, 4), c(-0.08, 1.1))
  x <- seq(-4, 4, length.out = 1200)
  u <- function(x, t) 0.5 * (pnorm((x + 1.25) / sqrt(2 * t)) - pnorm((x + 0.75) / sqrt(2 * t)) + pnorm((x - 0.75) / sqrt(2 * t)) - pnorm((x - 1.25) / sqrt(2 * t))) * 2
  segments(-4, 0, 4, 0, col = a(ink, 0.35), lwd = 2)
  lines(c(-4, -1.25, -1.25, -0.75, -0.75, 0.75, 0.75, 1.25, 1.25, 4), c(0, 0, 1, 1, 0, 0, 1, 1, 0, 0), col = a(ink, 0.3), lwd = 4)
  ts <- c(0.01, 0.05, 0.15, 0.5); cl <- c(col["blue"], col["teal"], col["green"], col["orange"])
  for (k in seq_along(ts)) lines(x, u(x, ts[k]), col = cl[k], lwd = 6)
}

thumbs[["laplace-transform"]] <- function() {
  # επίπεδο του s: ημιεπίπεδο σύγκλισης δεξιά από τον πιο δεξιό πόλο, και πόλοι του F(s)
  plot.new(); plot.window(c(-4.3, 4.3), c(-2.85, 2.85), asp = 1)
  rect(0.6, -2.85, 4.3, 2.85, col = a(col["green"], 0.18), border = NA)
  segments(0.6, -2.85, 0.6, 2.85, col = col["green"], lwd = 4, lty = 2)
  segments(-4.2, 0, 4.2, 0, col = a(ink, 0.35), lwd = 2); segments(0, -2.8, 0, 2.8, col = a(ink, 0.35), lwd = 2)
  xx <- function(x, y) { segments(x - 0.22, y - 0.22, x + 0.22, y + 0.22, col = col["red"], lwd = 8); segments(x - 0.22, y + 0.22, x + 0.22, y - 0.22, col = col["red"], lwd = 8) }
  xx(0.6, 0); xx(-1.2, 1.8); xx(-1.2, -1.8); xx(-2.6, 0)
  points(2.3, 0, pch = 21, bg = col["orange"], col = "white", cex = 4.5, lwd = 3)
}

thumbs[["inverse-laplace"]] <- function() {
  # ευθεία του Bromwich κλεισμένη με ημικύκλιο προς τα αριστερά, που περικλείει τους πόλους
  plot.new(); plot.window(c(-4.3, 4.3), c(-2.85, 2.85), asp = 1)
  g <- 1.4; R <- 2.6; t <- seq(pi / 2, 3 * pi / 2, length.out = 300)
  polygon(c(g + R * cos(t), g), c(R * sin(t), -R), col = a(col["orange"], 0.12), border = NA)
  segments(-4.2, 0, 4.2, 0, col = a(ink, 0.35), lwd = 2); segments(0, -2.8, 0, 2.8, col = a(ink, 0.35), lwd = 2)
  lines(g + R * cos(t), R * sin(t), col = col["orange"], lwd = 6); segments(g, -R, g, R, col = col["orange"], lwd = 6)
  arrows(g, -0.3, g, 0.5, col = col["orange"], lwd = 6, length = 0.18)
  xx <- function(x, y) { segments(x - 0.2, y - 0.2, x + 0.2, y + 0.2, col = col["red"], lwd = 7); segments(x - 0.2, y + 0.2, x + 0.2, y - 0.2, col = col["red"], lwd = 7) }
  xx(-0.3, 1.2); xx(-0.3, -1.2); xx(-0.8, 0); xx(0.6, 0)
}

thumbs[["laplace-applications"]] <- function() {
  # φορτίο Q(t) σε κύκλωμα RLC: υποκρίσιμη, κρίσιμη και υπερκρίσιμη απόσβεση
  plot.new(); plot.window(c(0, 6), c(-0.1, 1.55))
  t <- seq(0, 6, length.out = 800)
  segments(0, 0, 6, 0, col = a(ink, 0.35), lwd = 2); segments(0, 1, 6, 1, col = a(col["green"], 0.6), lwd = 3, lty = 2)
  under <- 1 - exp(-0.6 * t) * (cos(3 * t) + 0.2 * sin(3 * t))
  crit <- 1 - (1 + 2 * t) * exp(-2 * t)
  over <- 1 + (-6 * exp(-0.6 * t) + 0.6 * exp(-6 * t)) / 5.4
  lines(t, over, col = col["blue"], lwd = 6); lines(t, crit, col = col["teal"], lwd = 6); lines(t, under, col = col["orange"], lwd = 6)
}

slugs <- basename(list.dirs("el/posts", recursive = FALSE))
missing <- setdiff(slugs, names(thumbs))
if (length(missing)) message("Χωρίς μικρογραφία: ", paste(missing, collapse = ", "))
for (s in intersect(names(thumbs), slugs)) {
  f <- file.path("el/posts", s, "thumbnail.png")
  png(f, width = 900, height = 600, res = 110, bg = "white")
  par(mar = c(0.6, 0.6, 0.6, 0.6))
  thumbs[[s]]()
  dev.off()
  file.copy(f, file.path("en/posts", s, "thumbnail.png"), overwrite = TRUE)
}
cat("OK:", length(intersect(names(thumbs), slugs)), "μικρογραφίες\n")
