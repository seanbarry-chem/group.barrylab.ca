-- Adds the PNG icon fallbacks with a path that is right at any folder depth.
function Meta(m)
  local o = quarto.project.offset or "."
  quarto.doc.include_text("in-header",
    '<link rel="alternate icon" type="image/png" sizes="32x32" href="' .. o .. '/assets/brand/favicon-32.png">\n' ..
    '<link rel="apple-touch-icon" href="' .. o .. '/assets/brand/apple-touch-icon.png">')
end
