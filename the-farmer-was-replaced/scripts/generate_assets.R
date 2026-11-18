# =====================================================================
#  Geração dos ativos visuais (capa, contracapa e 30 margens 16-bit)
#  Uso: Rscript scripts/generate_assets.R
# =====================================================================
suppressPackageStartupMessages({
  library(chromote)
  library(jsonlite)
})

dir.create("images/margins", recursive = TRUE, showWarnings = FALSE)

render_html <- "scripts/_render.html"
html <- '<!doctype html>
<html>
<head>
<meta charset="utf-8">
<style>
  @font-face { font-family: "IBM Plex Sans"; src: url("../fonts/IBMPlexSans-Roman.ttf"); font-weight: 400; font-style: normal; }
  @font-face { font-family: "IBM Plex Sans"; src: url("../fonts/IBMPlexSans-Roman.ttf"); font-weight: 700; font-style: normal; }
  @font-face { font-family: "IBM Plex Sans"; src: url("../fonts/IBMPlexSans-Italic.ttf"); font-weight: 400; font-style: italic; }
  @font-face { font-family: "IBM Plex Mono"; src: url("../fonts/IBMPlexMono-Regular.ttf"); font-weight: 400; font-style: normal; }
  @font-face { font-family: "IBM Plex Mono"; src: url("../fonts/IBMPlexMono-Medium.ttf"); font-weight: 500; font-style: normal; }
  @font-face { font-family: "IBM Plex Mono"; src: url("../fonts/IBMPlexMono-Bold.ttf"); font-weight: 700; font-style: normal; }
  @font-face { font-family: "IBM Plex Mono"; src: url("../fonts/IBMPlexMono-Italic.ttf"); font-weight: 400; font-style: italic; }
  @font-face { font-family: "Space Grotesk"; src: url("../fonts/SpaceGrotesk.ttf"); font-weight: 700; font-style: normal; }
</style>
</head>
<body>
<div style="font-family:\'Space Grotesk\';font-weight:700">.</div>
<div style="font-family:\'IBM Plex Sans\'">.</div>
<div style="font-family:\'IBM Plex Mono\'">.</div>
<script src="art_farmer.js"></script>
<script>
  window.addEventListener("load", () => {
    document.fonts.ready.then(() => {
      setTimeout(() => { window.run(); }, 200);
    });
  });
</script>
</body>
</html>'

writeLines(html, render_html, useBytes = TRUE)

cat("Iniciando Chrome headless e renderizando arte 16-bit da fazenda...\n")
b <- ChromoteSession$new()
url <- paste0("file:///", normalizePath(render_html, winslash = "/"))
b$Page$navigate(url)

done <- FALSE
for (k in 1:60) {
  Sys.sleep(0.5)
  res <- b$Runtime$evaluate("window.__done === true")$result$value
  if (isTRUE(res)) {
    done <- TRUE
    break
  }
}
if (!isTRUE(done)) {
  b$close()
  unlink(render_html)
  stop("Tempo esgotado aguardando a renderização.")
}

save_png <- function(key, out) {
  uri <- b$Runtime$evaluate(sprintf("window.__exports['%s']", key))$result$value
  raw <- jsonlite::base64_dec(sub("^data:image/png;base64,", "", uri))
  writeBin(raw, out)
  cat("  salvo:", out, sprintf("(%.1f KB)\n", length(raw) / 1024))
}

save_png("cover", "images/cover.png")
for (i in 1:15) {
  save_png(paste0("left_", i),  sprintf("images/margins/left_%d.png", i))
  save_png(paste0("right_", i), sprintf("images/margins/right_%d.png", i))
}

b$close()
unlink(render_html)
cat("Concluído com sucesso!\n")
