-- Gives the template a path to the site root and marks the current menu item.
function Meta(m)
  local o = quarto.project.offset or "."
  m.root = o
  local f = pandoc.path.split_extension(pandoc.path.filename(quarto.doc.input_file))
  m["at-" .. (o == "." and f or "people")] = true
  if o ~= "." then m.person = true end
  return m
end
