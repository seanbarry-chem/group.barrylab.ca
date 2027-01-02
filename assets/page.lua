-- Stamps the stylesheet links with the build time, so a browser never pairs a new page with an old copy.
-- Gives the template a path to the site root and marks the current menu item.
function Meta(m)
  local o = quarto.project.offset or "."
  m.root = o
  m.stamp = os.date("!%Y%m%d%H%M")
  local f = pandoc.path.split_extension(pandoc.path.filename(quarto.doc.input_file))
  m["at-" .. (o == "." and f or "people")] = true
  if o ~= "." then m.person = true end
  return m
end
