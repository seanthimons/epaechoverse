# After editing man/figures/logo.svg, run from the project root with xml2,
# rsvg and magick installed: Rscript --vanilla dev/build_favicons.R
out <- 'pkgdown/favicon'
dir.create(out, recursive = TRUE, showWarnings = FALSE)

# Leave the name off at tab size and centre the valley in a square viewport.
icon <- xml2::read_xml('man/figures/logo.svg')
xml2::xml_remove(xml2::xml_find_first(icon, '//*[@id="wordmark"]'))
banks <- xml2::xml_find_all(icon, '//*[@id="left-bank" or @id="right-bank"]')
xml2::xml_set_attr(banks, 'transform', 'translate(0 94)')
xml2::xml_set_attr(icon, 'width', '1236')
xml2::xml_set_attr(icon, 'viewBox', '-35 57 1236 1236')
xml2::xml_set_text(xml2::xml_find_first(icon, '//*[@id="desc"]'),
                   'A river winds between sage and turquoise hills in a navy hexagon.')
svg <- file.path(out, 'favicon.svg')
xml2::write_xml(icon, svg)

render_icon <- function(size) {
  rsvg::rsvg_png(svg, width = size, height = size)
}
writeBin(render_icon(96), file.path(out, 'favicon-96x96.png'))
writeBin(render_icon(180), file.path(out, 'apple-touch-icon.png'))
frames <- lapply(c(16, 32, 48), function(size) magick::image_read(render_icon(size)))
magick::image_write(do.call(c, frames), file.path(out, 'favicon.ico'), format = 'ico')
