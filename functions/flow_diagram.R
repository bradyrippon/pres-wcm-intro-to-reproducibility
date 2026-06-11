
flow_diagram_red <- function(
    steps,
    box_class = "flow-box-red",
    row_class = "flow-row",
    arrow_class = "flow-arrow",
    arrow = "⟶"
) {
  stopifnot(is.character(steps), length(steps) >= 1)
  
  pieces <- purrr::imap(
    steps,
    \(step, i) {
      list(
        htmltools::div(
          class = box_class,
          htmltools::HTML(step)
        ),
        if (i < length(steps)) {
          htmltools::div(
            class = arrow_class,
            arrow
          )
        }
      )
    }
  )
  
  htmltools::div(
    class = row_class,
    pieces
  )
}

flow_diagram_orange <- function(
    steps,
    box_class = "flow-box-orange",
    row_class = "flow-row",
    arrow_class = "flow-arrow",
    arrow = "⟶"
) {
  stopifnot(is.character(steps), length(steps) >= 1)
  
  pieces <- purrr::imap(
    steps,
    \(step, i) {
      list(
        htmltools::div(
          class = box_class,
          htmltools::HTML(step)
        ),
        if (i < length(steps)) {
          htmltools::div(
            class = arrow_class,
            arrow
          )
        }
      )
    }
  )
  
  htmltools::div(
    class = row_class,
    pieces
  )
}

flow_diagram_grey <- function(
    steps,
    box_class = "flow-box-grey",
    row_class = "flow-row",
    arrow_class = "flow-arrow",
    arrow = "⟶"
) {
  stopifnot(is.character(steps), length(steps) >= 1)
  
  pieces <- purrr::imap(
    steps,
    \(step, i) {
      list(
        htmltools::div(
          class = box_class,
          htmltools::HTML(step)
        ),
        if (i < length(steps)) {
          htmltools::div(
            class = arrow_class,
            arrow
          )
        }
      )
    }
  )
  
  htmltools::div(
    class = row_class,
    pieces
  )
}