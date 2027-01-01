-- Turns a {.feed} block of {.post} blocks into the home page news feed.
-- Each post takes name, date, photo and page; without a photo it shows the Barry Lab icon.
-- The newest posts show, and the rest fold under "Older news". Pinned posts always show.
local SHOWN = 5

local function esc(s)
  return (s:gsub("[&<>\"]", {["&"]="&amp;", ["<"]="&lt;", [">"]="&gt;", ['"']="&quot;"}))
end

local function post(d)
  local a = d.attributes
  local name = esc(a.name or "Barry Lab")
  if a.page then name = '<a href="' .. esc(a.page) .. '">' .. name .. "</a>" end
  local when = esc(a.date or "")
  if d.classes:includes("pinned") then when = when .. " · Pinned" end
  local out = pandoc.Blocks{pandoc.RawBlock("html",
    '<article class="post"><img class="face" src="' .. esc(a.photo or "assets/brand/icon.svg") ..
    '" alt="" width="52" height="52"><div class="said"><p class="by"><strong>' .. name ..
    '</strong> <span>' .. when .. "</span></p>")}
  out:extend(d.content)
  out:insert(pandoc.RawBlock("html", "</div></article>"))
  return out
end

function Div(d)
  if not d.classes:includes("feed") then return nil end
  local top, older, n = pandoc.Blocks{}, pandoc.Blocks{}, 0
  for _, b in ipairs(d.content) do
    if b.t == "Div" and b.classes:includes("post") then
      if not b.classes:includes("pinned") then n = n + 1 end
      if n > SHOWN and not b.classes:includes("pinned") then older:extend(post(b)) else top:extend(post(b)) end
    else
      top:insert(b)
    end
  end
  if #older > 0 then
    top:insert(pandoc.RawBlock("html", '<details class="older"><summary>Older news</summary>'))
    top:extend(older)
    top:insert(pandoc.RawBlock("html", "</details>"))
  end
  d.content = top
  return d
end
