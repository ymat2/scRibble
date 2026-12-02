library(conflicted)
library(tidyverse)


## Linetype --------------------------------------------------------------------

lty = c("solid", "dashed", "dotted", "dotdash", "longdash", "twodash",
        "11", "18", "1f", "81", "88", "8f", "f1", "f8", "ff")
linetypes = data.frame(
  y = seq_along(lty),
  lty = lty
)
ggplot(linetypes, aes(0, y)) +
  geom_segment(aes(xend = 5, yend = y, linetype = lty)) +
  scale_linetype_identity() +
  geom_label(aes(label = lty), hjust = 0) +
  scale_x_continuous(NULL, breaks = NULL) +
  scale_y_reverse(NULL, breaks = NULL)


## Linewidth -------------------------------------------------------------------

df = data.frame(x = 1:3, y = c(4, 1, 9))
base = ggplot(df, aes(x, y)) + xlim(0.5, 3.5) + ylim(0, 10)
base +
  geom_path(linewidth = 10) +
  geom_path(linewidth = 1, colour = "red") +
  labs(title = 'Default')

base +
  geom_path(linewidth = 10, lineend = "round", linejoin = "mitre") +
  geom_path(linewidth = 1, colour = "red") +
  labs(title = 'lineend = "round", linejoin = "mitre"')

base +
  geom_path(linewidth = 10, lineend = "square", linejoin = "bevel") +
  geom_path(linewidth = 1, colour = "red") +
  labs(title = 'lineend = "square", linejoin = "bevel"')


## Shape -----------------------------------------------------------------------

shapes = data.frame(
  shape = c(0:64),
  x = 0:64 %/% 6,
  y = -(0:64 %% 6)
)
ggplot(shapes, aes(x, y)) +
  geom_point(aes(shape = shape), size = 5, fill = "red") +
  geom_text(aes(label = shape), hjust = 0, nudge_x = 0.15) +
  scale_shape_identity() +
  expand_limits(x = 4.1) +
  theme_void

## Size ------------------------------------------------------------------------

sizes <- expand.grid(size = (0:3) * 2, stroke = (0:3) * 2)
ggplot(sizes, aes(size, stroke, size = size, stroke = stroke)) +
  geom_abline(slope = -1, intercept = 6, colour = "white", linewidth = 6) +
  geom_point(shape = 21, fill = "red") +
  scale_size_identity()


## Fonts -----------------------------------------------------------------------

df <- data.frame(x = 1, y = 3:1, family = c("sans", "serif", "mono"))
ggplot(df, aes(x, y)) +
  geom_text(aes(label = family, family = family))

df <- data.frame(x = 1:4, fontface = c("plain", "bold", "italic", "bold.italic"))
ggplot(df, aes(1, x)) +
  geom_text(aes(label = fontface, fontface = fontface))

ggplot(df) +
  geom_text(x = 1, y = 1, label = "This is a default text") +
  geom_text(x = 1, y = 2, label = "size ~= 3.87 mm by default", size = 3.87) +
  geom_text(x = 1, y = 3, label = "size = 11 * 0.35 (pt, 1mm = 0.35pt)", size = 11*0.35) +
  geom_text(x = 1, y = 4, label = "size = 11, size.unit = 'pt'", size = 11, size.unit = "pt") +
  geom_text(x = 1, y = 5, label = "size = 11 / .pt", size = 11/.pt) +
  coord_cartesian(xlim = c(0, 2), ylim = c(0, 6)) +
  theme_void()


## Justification ---------------------------------------------------------------

just <- expand.grid(hjust = c(0, 0.5, 1), vjust = c(0, 0.5, 1))
just$label <- paste0(just$hjust, ", ", just$vjust)

ggplot(just, aes(hjust, vjust)) +
  geom_point(colour = "grey70", size = 5) +
  geom_text(aes(label = label, hjust = hjust, vjust = vjust))
