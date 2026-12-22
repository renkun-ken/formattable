#' Generic function to create an htmlwidget
#'
#' This function is a generic function to create an `htmlwidget`
#' to allow HTML/JS from R in multiple contexts.
#'
#' @param x an object.
#' @param ... arguments to be passed to [DT::datatable()]
#' @export
#' @return a [DT::datatable()] object
as.datatable <- function(x, ...) {
  UseMethod("as.datatable")
}

#' Convert `formattable` to a [DT::datatable()] htmlwidget
#'
#' @param x a `formattable` object to convert
#' @param escape `logical` to escape `HTML`. The default is
#'          `FALSE` since it is expected that `formatters` from
#'          `formattable` will produce `HTML` tags.
#' @param ... additional arguments passed to to [DT::datatable()]
#' @return a [DT::datatable()] object
#' @details
#' Formatted cells contain HTML strings. In Shiny, the default server-side
#' processing can sort these strings by their markup, which can give the wrong
#' order for numbers displayed with differently colored bars. For small tables
#' where the displayed text is numeric, use [DT::renderDT()] with
#' `server = FALSE` to sort by the displayed numbers in the browser. This sends
#' the entire table to the browser, so only use this for data that viewers may
#' access in full.
#'
#' @examples
#' \dontrun{
#' values <- data.frame(value = c(10, -2, 2, -11, 0, 100, -1))
#' bars <- formatter("span", style = function(x) style(
#'   display = "inline-block",
#'   "background-color" = ifelse(x > 0, "#B7D1DA", "#D38591"),
#'   width = sprintf("%.2f%%", 100 * abs(x) / max(abs(x)))
#' ))
#' table <- formattable(values, list(value = bars))
#'
#' shiny::shinyApp(
#'   ui = shiny::fluidPage(DT::DTOutput("numbers")),
#'   server = function(input, output) {
#'     output$numbers <- DT::renderDT(
#'       as.datatable(table, rownames = FALSE),
#'       server = FALSE
#'     )
#'   }
#' )
#' }
#' @export
as.datatable.formattable <- function(x, escape = FALSE, ...) {
  stopifnot(is.formattable(x), requireNamespace("DT"))
  DT::datatable(
    render_html_matrix.formattable(x),
    escape = escape,
    ...
  )
}
