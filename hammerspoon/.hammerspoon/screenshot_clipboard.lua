local dir = hs.fs.pathToAbsolute("~/Desktop")
local seen = {}

local function copy(path)
  local img = hs.image.imageFromPath(path)
  if img then
    hs.pasteboard.writeObjects(img)
  end
end

screenshotWatcher = hs.pathwatcher.new(dir, function(paths)
  for _, path in ipairs(paths) do
    local name = path:match("([^/]+)$")
    if name:match("^Screenshot.*%.png$") and not seen[path] then
      local attrs = hs.fs.attributes(path)
      if attrs and os.time() - attrs.creation < 5 then
        seen[path] = true
        hs.timer.doAfter(0.2, function() copy(path) end)
      end
    end
  end
end):start()
