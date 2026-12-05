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
