library(tidyverse)
library(readxl)

data <- read_excel("TableauxEtResultats.xlsx")

data <- data |>
mutate(across(where(is.character), as.numeric)) |>
pivot_longer(
    cols = -Jour,
    names_to = "Variables",
    values_to = "Values"
)

ggplot(data, 
aes(x = Jour, y = Values)) +
geom_point()+
geom_smooth(method = "lm", se = FALSE, color = "red")+
facet_wrap(~Variables, scales = "free_y") +
theme_bw()
