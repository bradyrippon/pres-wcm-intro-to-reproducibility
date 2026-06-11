
# ---------- render html from sas ----------

library(here)
library(purrr)
library(webshot2)

htmls  <- here("outputs/html") |> list.files()
output <- sub("\\.html$", ".png", htmls)

map2(
  htmls, output,
  \(x, y) {
    html <- here("outputs/html") |> file.path(x) |> normalizePath(winslash = "/")
    png  <- here("outputs/rendered") |> file.path(y)
    
    webshot(
      url  = paste0("file:///", html),
      file = png,
      selector = "table.table",
      zoom = 3,
      expand = c(2, 2, 2, 2)
    )
  }
)

