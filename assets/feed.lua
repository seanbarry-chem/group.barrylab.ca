-- Turns a {.feed} block of {.post} blocks into the home page news feed.
-- {.feed .box} draws its own outline, for a single post on another page.
-- Each post takes name, date, photo and page; without a photo it shows the Barry Lab icon.
-- Only the newest posts show. Older ones stay in index.qmd but are left off the page. Pinned posts always show.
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
  if when ~= "" then when = " <span>" .. when .. "</span>" end
  local out = pandoc.Blocks{pandoc.RawBlock("html",
    '<article class="post"><img class="face" src="' .. esc(a.photo or "assets/brand/icon.svg") ..
    '" alt="" width="52" height="52"><div class="said"><p class="by"><strong>' .. name ..
    '</strong>' .. when .. "</p>")}
  out:extend(d.content)
  out:insert(pandoc.RawBlock("html", "</div></article>"))
  return out
end

function Div(d)
  if not d.classes:includes("feed") then return nil end
  local top, n = pandoc.Blocks{}, 0
  for _, b in ipairs(d.content) do
    if b.t == "Div" and b.classes:includes("post") then
      local pinned = b.classes:includes("pinned")
      if not pinned then n = n + 1 end
      if pinned or n <= SHOWN then top:extend(post(b)) end
    else
      top:insert(b)
    end
  end
  d.content = top
  return d
end
