local hyper = { "cmd", "alt", "ctrl"}

hs.window.animationDuration = 0;

hs.hotkey.bind(hyper, "l", function()
  local win = hs.window.focusedWindow();
  if not win then return end

  win:moveToUnit(hs.layout.left50)
end)

hs.hotkey.bind(hyper, "r", function()
  local win = hs.window.focusedWindow();
  if not win then return end

  win:moveToUnit(hs.layout.right50)
end)

hs.hotkey.bind(hyper, "1", function()
  local win = hs.window.focusedWindow();
  if not win then return end

  win:moveToUnit'[0,0,50,50]'
end)

hs.hotkey.bind(hyper, "m", function()
  local win = hs.window.focusedWindow();
  if not win then return end

  win:moveToUnit(hs.layout.maximized)
end)

hs.hotkey.bind(hyper, "3", function()
  local win = hs.window.focusedWindow();
  if not win then return end

  win:moveToUnit'[0,50,50,100]'
end)


hs.hotkey.bind(hyper, "2", function()
  local win = hs.window.focusedWindow();
  if not win then return end

  win:moveToUnit'[50,0,100,50]'
end)

hs.hotkey.bind(hyper, "4", function()
  local win = hs.window.focusedWindow();
  if not win then return end

  win:moveToUnit'[50,50,100,100]'
end)

hs.hotkey.bind(hyper, "0", function()
  hs.reload()
end)

hs.hotkey.bind(hyper, "n", function()
  local win = hs.window.focusedWindow();
  if not win then return end

  win:moveToScreen(win:screen():next())
end)



hs.notify.new({title="Hammerspoon", informativeText="Config loaded"}):send():release()


