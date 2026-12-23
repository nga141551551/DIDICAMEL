local uis = game:GetService("UserInputService")
local players = game:GetService("Players")
local ws = game:GetService("Workspace")
local http_service = game:GetService("HttpService")
local gui_service = game:GetService("GuiService")
local run = game:GetService("RunService")
local coregui = game:GetService("CoreGui")
local tween_service = game:GetService("TweenService")

local vec2 = Vector2.new
local dim2 = UDim2.new
local dim = UDim.new
local dim_offset = UDim2.fromOffset
local rgb = Color3.fromRGB
local hex = Color3.fromHex
local hsv = Color3.fromHSV
local color = Color3.new
local rgbseq = ColorSequence.new
local rgbkey = ColorSequenceKeypoint.new
local numseq = NumberSequence.new
local numkey = NumberSequenceKeypoint.new

local lp = players.LocalPlayer
local mouse = lp:GetMouse()
local gui_offset = gui_service:GetGuiInset().Y

local floor, clamp, random = math.floor, math.clamp, math.random
local insert, find, remove, concat = table.insert, table.find, table.remove, table.concat

local quint = Enum.EasingStyle.Quint
local back = Enum.EasingStyle.Back
local expo = Enum.EasingStyle.Exponential
local out = Enum.EasingDirection.Out
local white = rgb(255, 255, 255)
local gray = rgb(170, 170, 170)

local function vp()
  return ws.CurrentCamera.ViewportSize
end

local function inset()
  return gui_service:GetGuiInset().Y
end

local function tween(obj, props, t, style, dir)
  local tw = tween_service:Create(obj, TweenInfo.new(t or 0.2, style or quint, dir or out), props)
  tw:Play()
  return tw
end

getgenv().library = {
  directory = "diggasense",
  folders = {"/fonts", "/configs", "/images"},
  flags = {},
  config_flags = {},
  connections = {},
  popup_y = 0,
}

local themes = {
  preset = {
    accent = rgb(255, 200, 69),
    text = rgb(255, 255, 255),
    text_outline = rgb(0, 0, 0),
    a = rgb(0, 0, 0),
    b = rgb(56, 56, 56),
    c = rgb(46, 46, 46),
    d = rgb(12, 12, 12),
    e = rgb(21, 21, 21),
    f = rgb(84, 84, 84),
    g = rgb(54, 54, 54),
  },
  utility = {
    accent = {BackgroundColor3 = {}, Color = {}, ScrollBarImageColor3 = {}, TextColor3 = {}},
    text = {TextColor3 = {}, BackgroundColor3 = {}},
    text_outline = {Color = {}},
    a = {BackgroundColor3 = {}, Color = {}},
    b = {BackgroundColor3 = {}, Color = {}},
    c = {BackgroundColor3 = {}, Color = {}},
    d = {BackgroundColor3 = {}, Color = {}},
    e = {BackgroundColor3 = {}, Color = {}},
    f = {BackgroundColor3 = {}, Color = {}},
    g = {BackgroundColor3 = {}, Color = {}},
  },
}

local keys = {
  [Enum.KeyCode.LeftShift] = "LS", [Enum.KeyCode.RightShift] = "RS",
  [Enum.KeyCode.LeftControl] = "LC", [Enum.KeyCode.RightControl] = "RC",
  [Enum.KeyCode.Insert] = "INS", [Enum.KeyCode.Backspace] = "BS",
  [Enum.KeyCode.Return] = "Ent", [Enum.KeyCode.LeftAlt] = "LA",
  [Enum.KeyCode.RightAlt] = "RA", [Enum.KeyCode.CapsLock] = "CAPS",
  [Enum.KeyCode.One] = "1", [Enum.KeyCode.Two] = "2", [Enum.KeyCode.Three] = "3",
  [Enum.KeyCode.Four] = "4", [Enum.KeyCode.Five] = "5", [Enum.KeyCode.Six] = "6",
  [Enum.KeyCode.Seven] = "7", [Enum.KeyCode.Eight] = "8", [Enum.KeyCode.Nine] = "9",
  [Enum.KeyCode.Zero] = "0",
  [Enum.KeyCode.KeypadOne] = "Num1", [Enum.KeyCode.KeypadTwo] = "Num2",
  [Enum.KeyCode.KeypadThree] = "Num3", [Enum.KeyCode.KeypadFour] = "Num4",
  [Enum.KeyCode.KeypadFive] = "Num5", [Enum.KeyCode.KeypadSix] = "Num6",
  [Enum.KeyCode.KeypadSeven] = "Num7", [Enum.KeyCode.KeypadEight] = "Num8",
  [Enum.KeyCode.KeypadNine] = "Num9", [Enum.KeyCode.KeypadZero] = "Num0",
  [Enum.KeyCode.Minus] = "-", [Enum.KeyCode.Equals] = "=", [Enum.KeyCode.Tilde] = "~",
  [Enum.KeyCode.LeftBracket] = "[", [Enum.KeyCode.RightBracket] = "]",
  [Enum.KeyCode.RightParenthesis] = ")", [Enum.KeyCode.LeftParenthesis] = "(",
  [Enum.KeyCode.Semicolon] = ";", [Enum.KeyCode.Quote] = "'",
  [Enum.KeyCode.BackSlash] = "\\", [Enum.KeyCode.Comma] = ",",
  [Enum.KeyCode.Period] = ".", [Enum.KeyCode.Slash] = "/",
  [Enum.KeyCode.Asterisk] = "*", [Enum.KeyCode.Plus] = "+",
  [Enum.KeyCode.Backquote] = "`",
  [Enum.UserInputType.MouseButton1] = "MB1", [Enum.UserInputType.MouseButton2] = "MB2",
  [Enum.UserInputType.MouseButton3] = "MB3",
  [Enum.KeyCode.Escape] = "ESC", [Enum.KeyCode.Space] = "SPC",
}

library.__index = library

for _, path in next, library.folders do
  makefolder(library.directory .. path)
end

local flags = library.flags
local config_flags = library.config_flags

if not isfile(library.directory .. "/fonts/main.ttf") then
  writefile(library.directory .. "/fonts/main.ttf", game:HttpGet("https://github.com/i77lhm/storage/raw/refs/heads/main/fonts/ProggyClean.ttf"))
end

local proggy_clean = {
  name = "ProggyClean",
  faces = {{
    name = "Regular",
    weight = 400,
    style = "normal",
    assetId = getcustomasset(library.directory .. "/fonts/main.ttf"),
  }},
}

if not isfile(library.directory .. "/fonts/main_encoded.ttf") then
  writefile(library.directory .. "/fonts/main_encoded.ttf", http_service:JSONEncode(proggy_clean))
end

library.font = Font.new(getcustomasset(library.directory .. "/fonts/main_encoded.ttf"), Enum.FontWeight.Regular)

function library:tween(obj, props, t, style, dir)
  return tween(obj, props, t, style, dir)
end

function library:connection(signal, callback)
  local connection = signal:Connect(callback)
  insert(library.connections, connection)
  return connection
end

function library:apply_theme(instance, theme, property)
  insert(themes.utility[theme][property], instance)
end

function library:update_theme(theme, col)
  for prop, list in themes.utility[theme] do
    for _, object in list do
      if object[prop] == themes.preset[theme] then
        object[prop] = col
      end
    end
  end
  themes.preset[theme] = col
end

function library:create(instance, options)
  local ins = Instance.new(instance)
  for prop, value in next, options do
    ins[prop] = value
  end
  if instance == "TextLabel" or instance == "TextButton" or instance == "TextBox" then
    library:apply_theme(ins, "text", "TextColor3")
  end
  return ins
end

function library:round(number, float)
  local multiplier = 1 / (float or 1)
  return floor(number * multiplier + 0.5) / multiplier
end

function library.lerp(start, finish, t)
  t = t or 1 / 8
  return start * (1 - t) + finish * t
end

function library:mouse_in_frame(obj)
  local p, s = obj.AbsolutePosition, obj.AbsoluteSize
  return p.Y <= mouse.Y and mouse.Y <= p.Y + s.Y and p.X <= mouse.X and mouse.X <= p.X + s.X
end

function library:close_current_element()
  local path = library.current_element_open
  if path then
    path.set_visible(false)
    path.open = false
  end
end

local path = library.directory .. "/images/resizify.png"
function library:resizify(frame)
  local grip = Instance.new("ImageButton")
  grip.AnchorPoint = vec2(1, 1)
  grip.Position = UDim2.new(1, -6, 1, -6)
  grip.Size = dim2(0, 10, 0, 10)
  grip.BackgroundTransparency = 1
  grip.BorderSizePixel = 0
  grip.Image = getcustomasset and isfile(path) and getcustomasset(path) or ""
  grip.ImageTransparency = 0
  grip.ZIndex = 50
  grip.Parent = frame

  local resizing, start, start_size, target = false, nil, nil, nil
  local min_x, min_y = frame.Size.X.Offset, frame.Size.Y.Offset

  grip.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
      resizing = true
      start = input.Position
      start_size = vec2(frame.Size.X.Offset, frame.Size.Y.Offset)
      target = start_size
      tween(grip, {ImageTransparency = 0}, 0.15)
    end
  end)

  grip.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
      resizing = false
      tween(grip, {ImageTransparency = 0.4}, 0.2)
    end
  end)

  grip.MouseEnter:Connect(function()
    if not resizing then
      tween(grip, {ImageTransparency = 0.15}, 0.15)
    end
  end)

  grip.MouseLeave:Connect(function()
    if not resizing then
      tween(grip, {ImageTransparency = 0.4}, 0.2)
    end
  end)

  library:connection(uis.InputChanged, function(input)
    if resizing and input.UserInputType == Enum.UserInputType.MouseMovement then
      local v = vp()
      target = vec2(
        clamp(start_size.X + (input.Position.X - start.X), min_x, math.max(min_x, math.min(v.X, 980))),
        clamp(start_size.Y + (input.Position.Y - start.Y), min_y, math.max(min_y, math.min(v.Y, 958)))
      )
    end
  end)

  local function step(c, t, a)
    local d = t - c
    if d == 0 then
      return c
    end
    local sp = d * a
    if math.abs(sp) < 1 then
      sp = d > 0 and 1 or -1
    end
    local n = c + (sp > 0 and math.ceil(sp) or math.floor(sp))
    if (d > 0 and n > t) or (d < 0 and n < t) then
      n = t
    end
    return n
  end

  library:connection(run.RenderStepped, function(dt)
    if not target then
      return
    end
    local a = 1 - math.exp(-dt * 16)
    local nx = step(frame.Size.X.Offset, target.X, a)
    local ny = step(frame.Size.Y.Offset, target.Y, a)
    frame.Size = dim2(frame.Size.X.Scale, nx, frame.Size.Y.Scale, ny)
    if not resizing and nx == target.X and ny == target.Y then
      target = nil
    end
  end)
end

function library:draggify(frame)
  local dragging, start, start_pos = false, nil, frame.Position

  frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
      dragging = true
      start = input.Position
      start_pos = frame.Position
    end
  end)

  frame.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
      dragging = false
    end
  end)

  library:connection(uis.InputChanged, function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
      local v = vp()
      frame.Position = dim2(
        0, clamp(start_pos.X.Offset + (input.Position.X - start.X), 0, v.X - frame.AbsoluteSize.X),
        0, clamp(start_pos.Y.Offset + (input.Position.Y - start.Y), 0, v.Y - frame.AbsoluteSize.Y)
      )
    end
  end)
end

function library:convert(str)
  local values = {}
  for value in string.gmatch(str, "[^,]+") do
    insert(values, tonumber(value))
  end
  if #values == 4 then
    return unpack(values)
  end
end

function library:convert_enum(enum)
  local parts = {}
  for part in string.gmatch(enum, "[%w_]+") do
    insert(parts, part)
  end
  local t = Enum
  for i = 2, #parts do
    t = t[parts[i]]
  end
  return t
end

function library:update_config_list()
  if not library.config_holder then
    return
  end
  local list = {}
  for _, file in next, listfiles(library.directory .. "/configs") do
    list[#list + 1] = file:match("([^/\\]+)%.cfg$") or file
  end
  library.config_holder.refresh_options(list)
end

function library:get_config()
  local Config = {}
  for k, v in flags do
    if type(v) == "table" and v.key then
      Config[k] = {active = v.active, mode = v.mode, key = tostring(v.key)}
    elseif type(v) == "table" and v["Transparency"] and v["Color"] then
      Config[k] = {Transparency = v["Transparency"], Color = v["Color"]:ToHex()}
    else
      Config[k] = v
    end
  end
  return http_service:JSONEncode(Config)
end

function library:load_config(config_json)
  local config = http_service:JSONDecode(config_json)
  for k, v in next, config do
    local set = library.config_flags[k]
    if k ~= "config_name_list" and set then
      if type(v) == "table" and v["Transparency"] and v["Color"] then
        set(hex(v["Color"]), v["Transparency"])
      else
        set(v)
      end
    end
  end
end

function library:unload_menu()
  if library.gui then
    library.gui:Destroy()
  end
  for _, connection in next, library.connections do
    connection:Disconnect()
  end
  library = nil
end

local function ring(parent, stroke_col, theme, auto)
  local f = library:create("Frame", {
    Parent = parent,
    BackgroundTransparency = 1,
    Position = dim2(0, 1, 0, 1),
    Size = dim2(1, -2, 1, -2),
    BorderSizePixel = 0,
    AutomaticSize = auto,
  })
  local stroke = library:create("UIStroke", {
    Parent = f,
    Color = stroke_col,
    LineJoinMode = Enum.LineJoinMode.Miter,
    Transparency = 0.25,
  })
  library:apply_theme(stroke, theme, "Color")
  return f
end

local function pad(parent, t, b, l, r)
  return library:create("UIPadding", {
    Parent = parent,
    PaddingTop = dim(0, t or 0),
    PaddingBottom = dim(0, b or 0),
    PaddingLeft = dim(0, l or 0),
    PaddingRight = dim(0, r or 0),
  })
end

local function fade_label(label, show)
  local my = (label:GetAttribute("tok") or 0) + 1
  label:SetAttribute("tok", my)
  if show then
    label.Visible = true
    tween(label, {TextTransparency = 0}, 0.2)
  else
    tween(label, {TextTransparency = 1}, 0.2).Completed:Connect(function()
      if label:GetAttribute("tok") == my then
        label.Visible = false
      end
    end)
  end
end

local function popup(frame, anchor, w_extra)
  local tok = 0
  local api = {}
  function api.show(bool)
    tok += 1
    local my = tok
    if bool then
      local x = anchor.AbsolutePosition.X
      local y = anchor.AbsolutePosition.Y + anchor.AbsoluteSize.Y + inset() + 4 + library.popup_y
      x = math.min(x, vp().X - (w_extra or 0) - 4)
      frame.Position = dim_offset(x, y - 6)
      frame.Visible = true
      tween(frame, {GroupTransparency = 0, Position = dim_offset(x, y)}, 0.25)
    else
      local p = frame.Position
      tween(frame, {GroupTransparency = 1, Position = dim_offset(p.X.Offset, p.Y.Offset - 4)}, 0.18).Completed:Connect(function()
        if my == tok then
          frame.Visible = false
        end
      end)
    end
  end
  return api
end

function library:window(properties)
  local cfg = {
    name = properties.name or properties.Name or "sigmaware.hackpaste",
    size = properties.size or properties.Size or dim2(0, 560, 0, 740),
  }

  library.gui = library:create("ScreenGui", {
    Parent = coregui,
    Name = "\0",
    Enabled = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    IgnoreGuiInset = true,
  })

  local v = vp()
  local root = library:create("CanvasGroup", {
    Parent = library.gui,
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Size = cfg.size,
    GroupTransparency = 1,
    Position = dim_offset(floor(v.X / 2 - cfg.size.X.Offset / 2), floor(v.Y / 2 - cfg.size.Y.Offset / 2)),
  })
  library:resizify(root)
  library:draggify(root)
  cfg.root = root

  local outer = library:create("UIStroke", {Parent = root, LineJoinMode = Enum.LineJoinMode.Miter})
  library:apply_theme(outer, "a", "Color")

  local l1 = ring(root, rgb(56, 56, 56), "b")
  local l2 = ring(l1, rgb(46, 46, 46), "c")
  local l3 = ring(l2, rgb(46, 46, 46), "c")
  local l4 = ring(l3, rgb(56, 56, 56), "b")

  local body = library:create("Frame", {
    Parent = l4,
    BackgroundTransparency = 0.35,
    Size = dim2(1, 0, 1, 0),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(0, 0, 0),
  })
  library:apply_theme(body, "a", "BackgroundColor3")

  local tab_holder = library:create("Frame", {
    Parent = body,
    BackgroundTransparency = 1,
    Position = dim2(0, 17, 0, 0),
    Size = dim2(1, -34, 0, 28),
    BorderSizePixel = 0,
  })
  cfg.tab_holder = tab_holder

  library:create("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal,
    HorizontalFlex = Enum.UIFlexAlignment.Fill,
    VerticalFlex = Enum.UIFlexAlignment.Fill,
    Parent = tab_holder,
    Padding = dim(0, 4),
    SortOrder = Enum.SortOrder.LayoutOrder,
  })

  local content = library:create("Frame", {
    Parent = body,
    Position = dim2(0, 17, 0, 31),
    Size = dim2(1, -34, 1, -46),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(0, 0, 0),
  })
  library:apply_theme(content, "a", "BackgroundColor3")

  local inline = library:create("Frame", {
    Parent = content,
    Position = dim2(0, 1, 0, 1),
    Size = dim2(1, -2, 1, -2),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(46, 46, 46),
  })
  library:apply_theme(inline, "c", "BackgroundColor3")
  cfg.inline = inline

  local XY = Enum.AutomaticSize.XY

  local keybindlist = library:create("Frame", {
    Parent = library.gui,
    BackgroundTransparency = 1,
    Position = dim2(0, 100, 0, 600),
    Size = dim2(0, 202, 0, 66),
    BorderSizePixel = 0,
    AutomaticSize = XY,
  })
  library:draggify(keybindlist)

  local kstroke = library:create("UIStroke", {Parent = keybindlist, LineJoinMode = Enum.LineJoinMode.Miter})
  library:apply_theme(kstroke, "a", "Color")

  local i1 = ring(keybindlist, rgb(56, 56, 56), "b", XY)
  local i2 = ring(i1, rgb(46, 46, 46), "c", XY)
  local i3 = ring(i2, rgb(46, 46, 46), "c", XY)
  local i4 = ring(i3, rgb(56, 56, 56), "b", XY)

  local i5 = library:create("Frame", {
    Parent = i4,
    BackgroundTransparency = 0.35,
    Size = dim2(1, 0, 1, 0),
    BorderSizePixel = 0,
    AutomaticSize = XY,
    BackgroundColor3 = rgb(0, 0, 0),
  })
  library:apply_theme(i5, "a", "BackgroundColor3")

  local ktabs = library:create("Frame", {
    Parent = i5,
    BackgroundTransparency = 1,
    Position = dim2(0, 17, 0, 0),
    Size = dim2(1, 0, 0, 28),
    BorderSizePixel = 0,
  })

  library:create("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal,
    HorizontalFlex = Enum.UIFlexAlignment.Fill,
    VerticalFlex = Enum.UIFlexAlignment.Fill,
    Parent = ktabs,
    Padding = dim(0, 4),
    SortOrder = Enum.SortOrder.LayoutOrder,
  })

  local kbutton = library:create("TextButton", {
    FontFace = library.font,
    TextColor3 = white,
    Text = "keybinds",
    Parent = ktabs,
    BackgroundTransparency = 1,
    Size = dim2(0, 200, 0, 50),
    BorderSizePixel = 0,
    TextSize = 12,
  })

  local kaccent = library:create("Frame", {
    AnchorPoint = vec2(0, 1),
    Parent = kbutton,
    Position = dim2(0, 0, 1, 0),
    Size = dim2(1, 0, 0, 4),
    BorderSizePixel = 0,
    BackgroundColor3 = themes.preset.accent,
  })
  library:apply_theme(kaccent, "accent", "BackgroundColor3")

  local ksplit = library:create("Frame", {
    AnchorPoint = vec2(0, 1),
    Parent = kaccent,
    Position = dim2(0, 0, 1, 0),
    Size = dim2(1, 0, 0, 2),
    BorderSizePixel = 0,
    BackgroundColor3 = themes.preset.accent,
  })
  library:create("UIGradient", {Color = rgbseq{rgbkey(0, rgb(167, 167, 167)), rgbkey(1, rgb(167, 167, 167))}, Parent = ksplit})

  local i6 = library:create("Frame", {
    Parent = i5,
    Size = dim2(1, -34, 0, 0),
    Position = dim2(0, 17, 0, 31),
    BorderSizePixel = 0,
    AutomaticSize = XY,
    BackgroundColor3 = rgb(0, 0, 0),
  })
  library:apply_theme(i6, "a", "BackgroundColor3")

  local i7 = library:create("Frame", {
    Parent = i6,
    Size = dim2(1, -2, 1, -2),
    Position = dim2(0, 1, 0, 1),
    BorderSizePixel = 0,
    AutomaticSize = XY,
    BackgroundColor3 = rgb(46, 46, 46),
  })
  library:apply_theme(i7, "b", "BackgroundColor3")

  local i8 = library:create("Frame", {
    Parent = i7,
    Size = dim2(1, -2, 1, -2),
    Position = dim2(0, 1, 0, 1),
    BorderSizePixel = 0,
    AutomaticSize = XY,
    BackgroundColor3 = rgb(21, 21, 21),
  })
  library:apply_theme(i8, "e", "BackgroundColor3")
  library.keybind_list = i8

  library:create("UIListLayout", {Parent = i8, Padding = dim(0, 10), SortOrder = Enum.SortOrder.LayoutOrder})
  pad(i8, 8, 8, 8, 2)
  pad(i7, 0, 2, 0, 2)
  pad(i6, 0, 2, 0, 2)
  pad(i5, 0, 10, 0, 34)
  pad(i3, 0, 2, 0, 2)
  pad(i2, 0, 2, 0, 2)
  pad(i1, 0, 2, 0, 2)
  pad(keybindlist, 0, 2, 0, 2)

  local size_label
  if properties.show_size ~= false then
    size_label = library:create("TextLabel", {
      FontFace = library.font,
      Parent = library.gui,
      TextColor3 = white,
      Text = "",
      AnchorPoint = vec2(0.5, 0),
      AutomaticSize = Enum.AutomaticSize.XY,
      BackgroundTransparency = 1,
      BorderSizePixel = 0,
      TextSize = 12,
      TextTransparency = 1,
    })
    local function place()
      local p, sz = root.Position, root.Size
      size_label.Position = dim_offset(p.X.Offset + sz.X.Offset / 2, p.Y.Offset + sz.Y.Offset + 8)
      size_label.Text = sz.X.Offset .. " x " .. sz.Y.Offset
    end
    place()
    root:GetPropertyChangedSignal("Position"):Connect(place)
    root:GetPropertyChangedSignal("Size"):Connect(place)

    local dragging = false
    root:FindFirstChildOfClass("ImageButton").InputBegan:Connect(function(input)
      if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        tween(size_label, {TextTransparency = 0}, 0.15)
      end
    end)
    library:connection(uis.InputEnded, function(input)
      if dragging and input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
        tween(size_label, {TextTransparency = 1}, 0.25)
      end
    end)
  end

  outer.Transparency = 1

  local tok = 0
  function cfg.set_open(bool)
    tok += 1
    local my = tok
    cfg.open = bool
    if bool then
      root.Visible = true
    end
    if size_label and not bool then
      tween(size_label, {TextTransparency = 1}, 0.15)
    end
    tween(outer, {Transparency = bool and 0 or 1}, 0.3)
    local tw = tween(root, {GroupTransparency = bool and 0 or 1}, 0.3)
    if not bool then
      tw.Completed:Connect(function()
        if my == tok then
          root.Visible = false
        end
      end)
    end
  end
  cfg.set_open(true)

  cfg.menu_key = properties.key or properties.menu_key or Enum.KeyCode.Insert
  library.window_cfg = cfg

  library:connection(uis.InputBegan, function(input, game_event)
    if game_event then
      return
    end
    local ref = cfg.menu_key_ref
    if ref and tick() - (ref.last_bind or 0) < 0.25 then
      return
    end
    local k = ref and ref.key or cfg.menu_key
    if input.KeyCode == k or input.UserInputType == k then
      cfg.set_open(not cfg.open)
    end
  end)

  return setmetatable(cfg, library)
end

function library:watermark(options)
  local cfg = {name = options.name or "nebulahax"}

  local outline = library:create("Frame", {
    Parent = library.gui,
    Size = dim2(0, 0, 0, 18),
    Position = dim2(0, 50, 0, 50),
    BorderSizePixel = 0,
    AutomaticSize = Enum.AutomaticSize.XY,
    BackgroundColor3 = rgb(46, 46, 46),
  })
  library:apply_theme(outline, "c", "BackgroundColor3")
  library:draggify(outline)

  local inline = library:create("Frame", {
    Parent = outline,
    Position = dim2(0, 1, 0, 1),
    BorderSizePixel = 0,
    AutomaticSize = Enum.AutomaticSize.XY,
    BackgroundColor3 = rgb(21, 21, 21),
  })
  library:apply_theme(inline, "e", "BackgroundColor3")

  local function label(text)
    return library:create("TextLabel", {
      FontFace = library.font,
      Parent = inline,
      TextColor3 = white,
      Text = text,
      AutomaticSize = Enum.AutomaticSize.XY,
      Size = dim2(1, -4, 1, 0),
      Position = dim2(0, 4, 0, -2),
      BackgroundTransparency = 1,
      TextXAlignment = Enum.TextXAlignment.Left,
      BorderSizePixel = 0,
      ZIndex = 2,
      TextSize = 12,
    })
  end

  local menu_title = label("[ ] ")
  local uigradient = library:create("UIGradient", {
    Color = rgbseq{rgbkey(0, rgb(255, 0, 0)), rgbkey(0.17, rgb(255, 255, 0)), rgbkey(0.33, rgb(0, 255, 0)), rgbkey(0.5, rgb(0, 255, 255)), rgbkey(0.67, rgb(0, 0, 255)), rgbkey(0.83, rgb(255, 0, 255)), rgbkey(1, rgb(255, 0, 0))},
    Transparency = numseq{numkey(0, -1), numkey(1, -1)},
    Parent = menu_title,
  })

  pad(inline, 7, 6, 4, 8)
  local misc_text = label("")
  pad(outline, 0, 1, 0, 1)

  function cfg.update_text(suffix)
    misc_text.Text = "[ " .. string.rep(" ", #cfg.name) .. " ] " .. (suffix or "fps: 1000 objects rendeed: 1000")
    menu_title.Text = "[ " .. cfg.name .. " ]"
  end
  cfg.update_text()

  library:connection(run.RenderStepped, function()
    local offset = tick() * 0.2
    local keypoints = {}
    for i = 0, 6 do
      local p = i == 6 and 1 or i / 6
      keypoints[#keypoints + 1] = rgbkey(p, hsv((offset + p) % 1, 1, 1))
    end
    uigradient.Color = rgbseq(keypoints)
  end)

  return setmetatable(cfg, library)
end

local notifications = {notifs = {}}

local sgui = library:create("ScreenGui", {Name = "Hi", Parent = gethui and gethui() or coregui})

function notifications:refresh_notifs()
  for i, v in next, notifications.notifs do
    tween(v, {Position = dim_offset(20, 20 + (i - 1) * 30)}, 0.7, expo)
  end
end

function notifications:fade(path, hide, t)
  local goal = hide and 1 or 0
  local function apply(obj, prop)
    if t == 0 then
      obj[prop] = goal
    else
      tween(obj, {[prop] = goal}, t or 0.5)
    end
  end
  apply(path, "BackgroundTransparency")
  for _, ins in next, path:GetDescendants() do
    if ins:IsA("UIStroke") then
      apply(ins, "Transparency")
    elseif ins:IsA("TextLabel") then
      apply(ins, "TextTransparency")
    elseif ins:IsA("Frame") then
      apply(ins, "BackgroundTransparency")
    end
  end
end

function notifications:create_notification(options)
  local cfg = {
    name = options.name or "Hit: q3sm (finobe) in the Head for 100 Damage!",
    time = options.time or 3,
  }

  local index = #notifications.notifs + 1

  local outline = library:create("Frame", {
    Parent = sgui,
    Size = dim2(0, 0, 0, 0),
    Position = dim_offset(-40, 20 + (index - 1) * 30),
    BorderSizePixel = 0,
    AutomaticSize = Enum.AutomaticSize.XY,
    BackgroundColor3 = rgb(46, 46, 46),
  })
  library:apply_theme(outline, "c", "BackgroundColor3")

  local inline = library:create("Frame", {
    Parent = outline,
    Position = dim2(0, 1, 0, 1),
    BorderSizePixel = 0,
    AutomaticSize = Enum.AutomaticSize.XY,
    BackgroundColor3 = rgb(21, 21, 21),
  })
  library:apply_theme(inline, "e", "BackgroundColor3")

  pad(inline, 7, 6, 4, 8)

  library:create("TextLabel", {
    FontFace = library.font,
    Parent = inline,
    TextColor3 = white,
    Text = cfg.name,
    AutomaticSize = Enum.AutomaticSize.XY,
    Size = dim2(1, -4, 1, 0),
    Position = dim2(0, 4, 0, -2),
    BackgroundTransparency = 1,
    TextXAlignment = Enum.TextXAlignment.Left,
    BorderSizePixel = 0,
    ZIndex = 2,
    TextSize = 12,
  })

  pad(outline, 0, 1, 0, 1)

  notifications:fade(outline, true, 0)
  notifications.notifs[index] = outline
  notifications:refresh_notifs()
  notifications:fade(outline, false, 0.5)

  task.delay(cfg.time, function()
    local i = find(notifications.notifs, outline)
    if i then
      remove(notifications.notifs, i)
    end
    tween(outline, {Position = dim_offset(-40, outline.Position.Y.Offset)}, 0.6, expo)
    notifications:fade(outline, true, 0.5)
    notifications:refresh_notifs()
    task.wait(0.7)
    outline:Destroy()
  end)
end

function library:tab(properties)
  local cfg = {name = properties.name or "visuals"}

  local button = library:create("TextButton", {
    FontFace = library.font,
    TextColor3 = gray,
    Parent = self.tab_holder,
    BackgroundTransparency = 1,
    Size = dim2(0, 200, 0, 50),
    BorderSizePixel = 0,
    TextSize = 12,
    Text = cfg.name,
  })

  local accent = library:create("Frame", {
    AnchorPoint = vec2(0, 1),
    Parent = button,
    Position = dim2(0, 0, 1, 0),
    Size = dim2(1, 0, 0, 4),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(84, 84, 84),
  })
  library:apply_theme(accent, "f", "BackgroundColor3")

  local split = library:create("Frame", {
    AnchorPoint = vec2(0, 1),
    Parent = accent,
    Position = dim2(0, 0, 1, 0),
    Size = dim2(1, 0, 0, 2),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(84, 84, 84),
  })
  library:apply_theme(split, "f", "BackgroundColor3")
  library:create("UIGradient", {Color = rgbseq{rgbkey(0, rgb(167, 167, 167)), rgbkey(1, rgb(167, 167, 167))}, Parent = split})

  local fill = library:create("Frame", {
    AnchorPoint = vec2(0.5, 0.5),
    Parent = accent,
    Position = dim2(0.5, 0, 0.5, 0),
    Size = dim2(0, 0, 1, 0),
    BorderSizePixel = 0,
    BackgroundColor3 = themes.preset.accent,
    ZIndex = 2,
  })
  library:apply_theme(fill, "accent", "BackgroundColor3")

  local fill_split = library:create("Frame", {
    AnchorPoint = vec2(0, 1),
    Parent = fill,
    Position = dim2(0, 0, 1, 0),
    Size = dim2(1, 0, 0, 2),
    BorderSizePixel = 0,
    BackgroundColor3 = themes.preset.accent,
    ZIndex = 2,
  })
  library:apply_theme(fill_split, "accent", "BackgroundColor3")
  library:create("UIGradient", {Color = rgbseq{rgbkey(0, rgb(167, 167, 167)), rgbkey(1, rgb(167, 167, 167))}, Parent = fill_split})

  local page = library:create("CanvasGroup", {
    Parent = self.inline,
    Position = dim2(0, 1, 0, 1),
    Size = dim2(1, -2, 1, -2),
    Visible = false,
    GroupTransparency = 1,
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(21, 21, 21),
  })
  library:apply_theme(page, "e", "BackgroundColor3")
  cfg.page_holder = page

  library:create("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal,
    HorizontalFlex = Enum.UIFlexAlignment.Fill,
    VerticalFlex = Enum.UIFlexAlignment.Fill,
    Parent = page,
    Padding = dim(0, 12),
    SortOrder = Enum.SortOrder.LayoutOrder,
  })
  pad(page, 22, 22, 22, 22)

  local function column()
    local frame = library:create("Frame", {
      BackgroundTransparency = 1,
      Parent = page,
      BorderSizePixel = 0,
    })
    library:create("UIListLayout", {
      Parent = frame,
      Padding = dim(0, 12),
      SortOrder = Enum.SortOrder.LayoutOrder,
      HorizontalFlex = Enum.UIFlexAlignment.Fill,
      VerticalFlex = Enum.UIFlexAlignment.Fill,
    })
    return frame
  end
  cfg.left = column()
  cfg.right = column()

  local window = self
  local show_token = 0

  function cfg.show(instant)
    show_token += 1
    window.page_z = (window.page_z or 1) + 1
    page.ZIndex = window.page_z
    page.Visible = true
    page.Position = dim2(0, 1, 0, 1)
    if instant then
      page.GroupTransparency = 0
      fill.Size = dim2(1, 0, 1, 0)
      button.TextColor3 = white
    else
      page.GroupTransparency = 1
      tween(page, {GroupTransparency = 0}, 0.3, Enum.EasingStyle.Sine)
      tween(fill, {Size = dim2(1, 0, 1, 0)}, 0.3, Enum.EasingStyle.Quad)
      tween(button, {TextColor3 = white}, 0.25)
    end
  end

  function cfg.hide()
    local my = show_token
    tween(fill, {Size = dim2(0, 0, 1, 0)}, 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    tween(button, {TextColor3 = gray}, 0.25)
    task.delay(0.35, function()
      if my == show_token and window.selected_tab ~= cfg then
        page.Visible = false
      end
    end)
  end

  function cfg.open_tab(instant)
    local current = window.selected_tab
    if current == cfg then
      return
    end
    if current then
      current.hide()
    end
    window.selected_tab = cfg
    cfg.show(instant)
  end

  button.MouseButton1Down:Connect(function()
    cfg.open_tab()
  end)

  button.MouseEnter:Connect(function()
    if window.selected_tab ~= cfg then
      tween(button, {TextColor3 = rgb(215, 215, 215)}, 0.15)
    end
  end)

  button.MouseLeave:Connect(function()
    if window.selected_tab ~= cfg then
      tween(button, {TextColor3 = gray}, 0.15)
    end
  end)

  if not window.selected_tab then
    cfg.open_tab(true)
  end

  return setmetatable(cfg, library)
end

function library:section(properties)
  local cfg = {
    name = properties.name or properties.Name or "section",
    side = properties.side or "left",
    fill = properties.fill or 0.01,
  }

  local section = library:create("Frame", {
    Parent = self[cfg.side],
    BackgroundTransparency = 1,
    Size = dim2(0, 0, cfg.fill, 0),
    BorderSizePixel = 0,
  })

  library:create("UIListLayout", {
    SortOrder = Enum.SortOrder.LayoutOrder,
    HorizontalFlex = Enum.UIFlexAlignment.Fill,
    VerticalFlex = Enum.UIFlexAlignment.Fill,
    Parent = section,
    Padding = dim(0, 12),
  })

  local a = library:create("Frame", {Parent = section, BorderSizePixel = 0, BackgroundColor3 = rgb(0, 0, 0)})

  local c = library:create("Frame", {
    Parent = a,
    Position = dim2(0, 1, 0, 1),
    Size = dim2(1, -2, 1, -2),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(46, 46, 46),
  })
  library:apply_theme(c, "c", "BackgroundColor3")

  local e = library:create("Frame", {
    Parent = c,
    Position = dim2(0, 1, 0, 1),
    Size = dim2(1, -2, 1, -2),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(21, 21, 21),
  })
  library:apply_theme(e, "e", "BackgroundColor3")

  library:create("TextLabel", {
    FontFace = library.font,
    Parent = e,
    TextColor3 = white,
    Text = cfg.name,
    AutomaticSize = Enum.AutomaticSize.Y,
    Size = dim2(1, -10, 0, 0),
    Position = dim2(0, 10, 0, -7),
    BackgroundTransparency = 1,
    TextXAlignment = Enum.TextXAlignment.Left,
    BorderSizePixel = 0,
    ZIndex = 2,
    TextSize = 12,
  })

  local scrolling_frame = library:create("ScrollingFrame", {
    ScrollBarImageColor3 = themes.preset.accent,
    MidImage = "rbxassetid://72824869889812",
    Parent = e,
    Active = true,
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollBarThickness = 2,
    ZIndex = 2,
    Size = dim2(1, 0, 1, 0),
    TopImage = "rbxassetid://85156243582367",
    BackgroundTransparency = 1,
    BottomImage = "rbxassetid://139338441481766",
    BorderSizePixel = 0,
    CanvasSize = dim2(0, 0, 0, 0),
  })
  library:apply_theme(scrolling_frame, "accent", "ScrollBarImageColor3")

  local elements = library:create("Frame", {
    Parent = scrolling_frame,
    BackgroundTransparency = 1,
    Position = dim2(0, 8, 0, 10),
    AutomaticSize = Enum.AutomaticSize.Y,
    Size = dim2(1, -12, 0, 0),
    BorderSizePixel = 0,
  })
  cfg.elements = elements

  library:create("UIListLayout", {Parent = elements, Padding = dim(0, 5), SortOrder = Enum.SortOrder.LayoutOrder})

  local scrollbar_fill = library:create("Frame", {
    AnchorPoint = vec2(1, 0),
    Position = dim2(1, 0, 0, 0),
    Parent = e,
    Size = dim2(0, 3, 1, 0),
    BorderSizePixel = 0,
    ZIndex = -1,
    BackgroundColor3 = rgb(46, 46, 46),
  })
  library:apply_theme(scrollbar_fill, "c", "BackgroundColor3")

  pad(scrolling_frame, 0, 15, 0, 0)

  scrolling_frame:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(function()
    scrollbar_fill.Visible = scrolling_frame.AbsoluteCanvasSize.Y < elements.AbsoluteSize.Y + 26
  end)

  return setmetatable(cfg, library)
end

function library:label(options)
  local cfg = {name = options.name or "This is a textlabel"}

  local label = library:create("TextButton", {
    FontFace = library.font,
    Text = "",
    Parent = self.elements,
    BackgroundTransparency = 1,
    Size = dim2(1, 0, 0, 10),
    BorderSizePixel = 0,
    TextSize = 14,
  })

  library:create("TextLabel", {
    FontFace = library.font,
    TextColor3 = white,
    Text = cfg.name,
    Parent = label,
    AutomaticSize = Enum.AutomaticSize.XY,
    Position = dim2(0, 9, 0, -1),
    BackgroundTransparency = 1,
    TextXAlignment = Enum.TextXAlignment.Left,
    BorderSizePixel = 0,
    ZIndex = 2,
    TextSize = 12,
  })

  local right_components = library:create("Frame", {
    Parent = label,
    Position = dim2(1, -7, 0, 0),
    Size = dim2(0, 0, 1, 0),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
  })
  cfg.right_components = right_components

  library:create("UIListLayout", {
    Parent = right_components,
    Padding = dim(0, 4),
    FillDirection = Enum.FillDirection.Horizontal,
    HorizontalAlignment = Enum.HorizontalAlignment.Right,
    SortOrder = Enum.SortOrder.LayoutOrder,
  })

  return setmetatable(cfg, library)
end

function library:toggle(options)
  local cfg = {
    name = options.name or "Toggle",
    flag = options.flag or tostring(random(1, 9999999)),
    default = options.value or options.default or options.enabled or false,
    folding = options.folding or false,
    callback = options.callback or function() end,
  }

  local toggle = library:create("TextButton", {
    FontFace = library.font,
    Text = "",
    Parent = self.elements,
    BackgroundTransparency = 1,
    Size = dim2(1, 0, 0, 10),
    BorderSizePixel = 0,
    TextSize = 14,
  })

  local d = library:create("Frame", {
    Parent = toggle,
    Position = dim2(0, -1, 0, 0),
    Size = dim2(0, 10, 0, 10),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(12, 12, 12),
  })
  library:apply_theme(d, "d", "BackgroundColor3")

  local f = library:create("Frame", {
    Parent = d,
    Position = dim2(0, 1, 0, 1),
    Size = dim2(1, -2, 1, -2),
    BorderSizePixel = 0,
    ClipsDescendants = true,
    BackgroundColor3 = rgb(84, 84, 84),
  })
  library:apply_theme(f, "f", "BackgroundColor3")

  local fill = library:create("Frame", {
    AnchorPoint = vec2(0.5, 0.5),
    Parent = f,
    Position = dim2(0.5, 0, 0.5, 0),
    Size = dim2(0, 0, 0, 0),
    BorderSizePixel = 0,
    BackgroundColor3 = themes.preset.accent,
  })
  library:apply_theme(fill, "accent", "BackgroundColor3")

  local toggle_text = library:create("TextLabel", {
    FontFace = library.font,
    TextColor3 = gray,
    Text = cfg.name,
    Parent = toggle,
    AutomaticSize = Enum.AutomaticSize.XY,
    Position = dim2(0, 15, 0, -1),
    BackgroundTransparency = 1,
    TextXAlignment = Enum.TextXAlignment.Left,
    BorderSizePixel = 0,
    ZIndex = 2,
    TextSize = 12,
  })

  local right_components = library:create("Frame", {
    Parent = toggle,
    Position = dim2(1, -7, 0, 0),
    Size = dim2(0, 0, 1, 0),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
  })
  cfg.right_components = right_components

  library:create("UIListLayout", {
    Parent = right_components,
    Padding = dim(0, 4),
    FillDirection = Enum.FillDirection.Horizontal,
    HorizontalAlignment = Enum.HorizontalAlignment.Right,
    SortOrder = Enum.SortOrder.LayoutOrder,
  })

  local elements
  local fold_tok = 0
  if cfg.folding then
    elements = library:create("CanvasGroup", {
      Parent = self.elements,
      BackgroundTransparency = 1,
      Size = dim2(1, 0, 0, 0),
      BorderSizePixel = 0,
      AutomaticSize = Enum.AutomaticSize.Y,
    })
    cfg.elements = elements
    library:create("UIListLayout", {
      Parent = elements,
      Padding = dim(0, 7),
      HorizontalAlignment = Enum.HorizontalAlignment.Right,
      SortOrder = Enum.SortOrder.LayoutOrder,
    })
  end

  function cfg.set(bool, instant)
    bool = bool and true or false
    cfg.enabled = bool
    flags[cfg.flag] = bool

    local size = bool and dim2(1, 0, 1, 0) or dim2(0, 0, 0, 0)
    local col = bool and white or gray
    if instant then
      fill.Size = size
      toggle_text.TextColor3 = col
    else
      tween(fill, {Size = size}, bool and 0.3 or 0.18, bool and back or Enum.EasingStyle.Quad, bool and out or Enum.EasingDirection.In)
      tween(toggle_text, {TextColor3 = col}, 0.2)
    end

    if elements then
      fold_tok += 1
      local my = fold_tok
      if bool then
        elements.Visible = true
        if instant then
          elements.GroupTransparency = 0
        else
          elements.GroupTransparency = 1
          tween(elements, {GroupTransparency = 0}, 0.3)
        end
      elseif instant then
        elements.Visible = false
      else
        tween(elements, {GroupTransparency = 1}, 0.15).Completed:Connect(function()
          if my == fold_tok then
            elements.Visible = false
          end
        end)
      end
    end

    cfg.callback(bool)
  end

  cfg.set(cfg.default, true)
  config_flags[cfg.flag] = cfg.set

  toggle.MouseButton1Click:Connect(function()
    cfg.set(not cfg.enabled)
  end)

  toggle.MouseEnter:Connect(function()
    if not cfg.enabled then
      tween(toggle_text, {TextColor3 = rgb(215, 215, 215)}, 0.15)
    end
  end)

  toggle.MouseLeave:Connect(function()
    if not cfg.enabled then
      tween(toggle_text, {TextColor3 = gray}, 0.15)
    end
  end)

  return setmetatable(cfg, library)
end

function library:slider(options)
  local cfg = {
    name = options.name,
    suffix = options.suffix or "",
    flag = options.flag or tostring(random(1, 9999999)),
    callback = options.callback or function() end,
    min = options.min or options.minimum or 0,
    max = options.max or options.maximum or 100,
    intervals = options.interval or options.decimal or 1,
    default = options.value or options.default or 10,
    dragging = false,
  }

  local object = library:create("TextButton", {
    FontFace = library.font,
    Text = "",
    Parent = self.elements,
    BackgroundTransparency = 1,
    Size = dim2(1, 0, 0, 32),
    BorderSizePixel = 0,
    TextSize = 14,
  })

  local title = library:create("TextLabel", {
    FontFace = library.font,
    TextColor3 = white,
    Text = cfg.name,
    Parent = object,
    AutomaticSize = Enum.AutomaticSize.XY,
    Position = dim2(0, 8, 0, 0),
    BackgroundTransparency = 1,
    TextXAlignment = Enum.TextXAlignment.Left,
    BorderSizePixel = 0,
    ZIndex = 2,
    TextSize = 12,
  })

  local slider_frame = library:create("TextButton", {
    Parent = object,
    Position = dim2(0, 8, 0, 16),
    Size = dim2(1, -14, 0, 8),
    AutoButtonColor = false,
    Text = "",
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(12, 12, 12),
  })
  library:apply_theme(slider_frame, "d", "BackgroundColor3")

  local background = library:create("Frame", {
    Parent = slider_frame,
    Position = dim2(0, 1, 0, 1),
    Size = dim2(1, -2, 1, -2),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(56, 56, 56),
  })
  library:apply_theme(background, "b", "BackgroundColor3")

  local fill = library:create("Frame", {
    Parent = background,
    Size = dim2(0, 0, 1, 0),
    BorderSizePixel = 0,
    BackgroundColor3 = themes.preset.accent,
  })
  library:apply_theme(fill, "accent", "BackgroundColor3")

  local output = library:create("TextLabel", {
    FontFace = library.font,
    Parent = fill,
    TextColor3 = white,
    Text = "",
    AutomaticSize = Enum.AutomaticSize.XY,
    AnchorPoint = vec2(0.5, 0),
    Position = dim2(1, 0, 1, -1),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ZIndex = 2,
    TextSize = 12,
  })

  local plus = library:create("ImageButton", {
    Parent = slider_frame,
    Image = "rbxassetid://126987373762224",
    BackgroundTransparency = 1,
    Position = dim2(1, -3, 0, 2),
    Size = dim2(0, 5, 0, 5),
    BorderSizePixel = 0,
  })

  local minus = library:create("ImageButton", {
    AnchorPoint = vec2(1, 0),
    Parent = slider_frame,
    Position = dim2(0, -3, 0, 4),
    Size = dim2(0, 5, 0, 1),
    BorderSizePixel = 0,
    BackgroundColor3 = white,
  })
  library:apply_theme(minus, "text", "BackgroundColor3")

  function cfg.set(value, instant)
    local n = tonumber(value)
    if n == nil then
      return
    end
    cfg.value = clamp(library:round(n, cfg.intervals), cfg.min, cfg.max)
    local size = dim2((cfg.value - cfg.min) / (cfg.max - cfg.min), 0, 1, 0)
    if instant then
      fill.Size = size
    else
      tween(fill, {Size = size}, cfg.dragging and 0.08 or 0.25)
    end
    output.Text = tostring(cfg.value) .. cfg.suffix
    flags[cfg.flag] = cfg.value
    cfg.callback(cfg.value)
  end

  local function from_mouse()
    local x = uis:GetMouseLocation().X
    local frac = clamp((x - slider_frame.AbsolutePosition.X) / slider_frame.AbsoluteSize.X, 0, 1)
    cfg.set(((cfg.max - cfg.min) * frac) + cfg.min)
  end

  cfg.set(cfg.default, true)
  config_flags[cfg.flag] = cfg.set

  slider_frame.MouseButton1Down:Connect(function()
    cfg.dragging = true
    from_mouse()
  end)

  minus.MouseButton1Down:Connect(function()
    cfg.set(cfg.value - cfg.intervals)
  end)

  plus.MouseButton1Down:Connect(function()
    cfg.set(cfg.value + cfg.intervals)
  end)

  library:connection(uis.InputChanged, function(input)
    if cfg.dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
      from_mouse()
    end
  end)

  library:connection(uis.InputEnded, function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
      cfg.dragging = false
    end
  end)

  object.MouseEnter:Connect(function()
    tween(output, {TextColor3 = themes.preset.accent}, 0.15)
  end)

  object.MouseLeave:Connect(function()
    tween(output, {TextColor3 = white}, 0.15)
  end)

  return setmetatable(cfg, library)
end

function library:dropdown(options)
  local cfg = {
    name = options.name,
    flag = options.flag or tostring(random(1, 9999999)),
    items = options.items or {""},
    callback = options.callback or function() end,
    multi = options.multi or false,
    open = false,
    option_instances = {},
    multi_items = {},
  }

  cfg.default = options.value or options.default or (cfg.multi and {cfg.items[1]}) or cfg.items[1] or "None"
  flags[cfg.flag] = {}

  local object = library:create("TextButton", {
    FontFace = library.font,
    Text = "",
    Parent = self.elements,
    BackgroundTransparency = 1,
    Size = dim2(1, 0, 0, 35),
    BorderSizePixel = 0,
    TextSize = 14,
  })

  library:create("TextLabel", {
    FontFace = library.font,
    TextColor3 = white,
    Text = cfg.name,
    Parent = object,
    AutomaticSize = Enum.AutomaticSize.XY,
    Position = dim2(0, 8, 0, 2),
    BackgroundTransparency = 1,
    TextXAlignment = Enum.TextXAlignment.Left,
    BorderSizePixel = 0,
    ZIndex = 2,
    TextSize = 12,
  })

  local dropdown_holder = library:create("TextButton", {
    Parent = object,
    Text = "",
    AutoButtonColor = false,
    Position = dim2(0, 8, 0, 17),
    Size = dim2(1, -14, 0, 18),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(12, 12, 12),
  })
  library:apply_theme(dropdown_holder, "d", "BackgroundColor3")

  local inline = library:create("Frame", {
    Parent = dropdown_holder,
    Position = dim2(0, 1, 0, 1),
    Size = dim2(1, -2, 1, -2),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(46, 46, 46),
  })
  library:apply_theme(inline, "c", "BackgroundColor3")

  local text = library:create("TextLabel", {
    FontFace = library.font,
    Parent = inline,
    TextColor3 = white,
    Text = "",
    AutomaticSize = Enum.AutomaticSize.XY,
    Size = dim2(1, -4, 1, 0),
    Position = dim2(0, 4, 0, -1),
    BackgroundTransparency = 1,
    TextXAlignment = Enum.TextXAlignment.Left,
    BorderSizePixel = 0,
    ZIndex = 2,
    TextSize = 12,
  })

  local plus = library:create("ImageLabel", {
    AnchorPoint = vec2(1, 0),
    Image = "rbxassetid://126987373762224",
    BackgroundTransparency = 1,
    Position = dim2(1, -4, 0, 6),
    Parent = inline,
    Size = dim2(0, 5, 0, 5),
    BorderSizePixel = 0,
  })

  local bar = library:create("Frame", {
    AnchorPoint = vec2(1, 0),
    Parent = inline,
    Position = dim2(1, -4, 0, 8),
    Size = dim2(0, 5, 0, 1),
    BorderSizePixel = 0,
    BackgroundTransparency = 1,
    BackgroundColor3 = white,
  })
  library:apply_theme(bar, "text", "BackgroundColor3")

  local items = library:create("CanvasGroup", {
    Parent = library.gui,
    Visible = false,
    GroupTransparency = 1,
    Size = dim2(0, 100, 0, 0),
    Position = dim2(0, 500, 0, 100),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(12, 12, 12),
  })
  library:apply_theme(items, "d", "BackgroundColor3")

  local holder_items = library:create("Frame", {
    Parent = items,
    Size = dim2(1, -2, 0, 0),
    Position = dim2(0, 1, 0, 1),
    BorderSizePixel = 0,
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundColor3 = rgb(46, 46, 46),
  })
  library:apply_theme(holder_items, "c", "BackgroundColor3")

  local layout = library:create("UIListLayout", {Parent = holder_items, Padding = dim(0, 6), SortOrder = Enum.SortOrder.LayoutOrder})
  pad(holder_items, 5, 6, 6, 6)

  local tok = 0

  function cfg.set_visible(bool)
    tok += 1
    local my = tok
    cfg.open = bool

    tween(plus, {ImageTransparency = bool and 1 or 0, Rotation = bool and 90 or 0}, 0.25)
    tween(bar, {BackgroundTransparency = bool and 0 or 1}, 0.25)

    local w = dropdown_holder.AbsoluteSize.X
    local x = dropdown_holder.AbsolutePosition.X
    local y = dropdown_holder.AbsolutePosition.Y + dropdown_holder.AbsoluteSize.Y + inset() + 2 + library.popup_y

    if bool then
      items.Size = dim_offset(w, 0)
      items.Position = dim_offset(x, y - 6)
      items.Visible = true
      tween(items, {GroupTransparency = 0, Position = dim_offset(x, y)}, 0.25)
      task.spawn(function()
        run.Heartbeat:Wait()
        if my == tok then
          tween(items, {Size = dim_offset(w, layout.AbsoluteContentSize.Y + 14)}, 0.35)
        end
      end)
    else
      tween(items, {GroupTransparency = 1, Size = dim_offset(items.Size.X.Offset, 0)}, 0.22).Completed:Connect(function()
        if my == tok then
          items.Visible = false
        end
      end)
    end
  end

  local function paint(option, on, instant)
    option:SetAttribute("on", on)
    local col = on and themes.preset.accent or gray
    if instant then
      option.TextColor3 = col
    else
      tween(option, {TextColor3 = col}, 0.2)
    end
  end

  function cfg.render_option(label_text)
    local option = library:create("TextButton", {
      FontFace = library.font,
      TextColor3 = gray,
      Text = label_text,
      Parent = holder_items,
      Size = dim2(1, 0, 0, 0),
      BackgroundTransparency = 1,
      TextXAlignment = Enum.TextXAlignment.Left,
      BorderSizePixel = 0,
      AutomaticSize = Enum.AutomaticSize.Y,
      TextSize = 12,
    })
    option.MouseEnter:Connect(function()
      if not option:GetAttribute("on") then
        tween(option, {TextColor3 = white}, 0.12)
      end
    end)
    option.MouseLeave:Connect(function()
      if not option:GetAttribute("on") then
        tween(option, {TextColor3 = gray}, 0.12)
      end
    end)
    return option
  end

  function cfg.set(value, instant)
    if value == nil then
      return
    end
    local is_table = type(value) == "table"
    local selected = {}
    for _, option in next, cfg.option_instances do
      local on = option.Text == value or (is_table and find(value, option.Text) ~= nil)
      if on then
        insert(selected, option.Text)
      end
      paint(option, on, instant)
    end
    cfg.multi_items = selected
    text.Text = is_table and concat(selected, ", ") or selected[1] or ""
    flags[cfg.flag] = is_table and selected or selected[1]
    cfg.callback(flags[cfg.flag])
  end

  function cfg.refresh_options(list)
    for _, option in next, cfg.option_instances do
      option:Destroy()
    end
    cfg.option_instances = {}

    for _, name in next, list do
      local button = cfg.render_option(name)
      insert(cfg.option_instances, button)

      button.MouseButton1Down:Connect(function()
        if cfg.multi then
          local i = find(cfg.multi_items, button.Text)
          if i then
            remove(cfg.multi_items, i)
          else
            insert(cfg.multi_items, button.Text)
          end
          cfg.set(cfg.multi_items)
        else
          cfg.set_visible(false)
          cfg.set(button.Text)
        end
      end)
    end
  end

  cfg.refresh_options(cfg.items)
  cfg.set(cfg.default, true)
  config_flags[cfg.flag] = cfg.set

  dropdown_holder.MouseButton1Click:Connect(function()
    cfg.set_visible(not cfg.open)
  end)

  dropdown_holder.MouseEnter:Connect(function()
    tween(inline, {BackgroundColor3 = themes.preset.b}, 0.15)
  end)

  dropdown_holder.MouseLeave:Connect(function()
    tween(inline, {BackgroundColor3 = themes.preset.c}, 0.15)
  end)

  library:connection(uis.InputEnded, function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 and cfg.open then
      if not (library:mouse_in_frame(items) or library:mouse_in_frame(dropdown_holder)) then
        cfg.set_visible(false)
      end
    end
  end)

  return setmetatable(cfg, library)
end

function library:colorpicker(options)
  local cfg = {
    name = options.name or "Color",
    flag = options.flag or tostring(random(1, 9999999)),
    color = options.color or color(1, 1, 1),
    alpha = options.alpha and 1 - options.alpha or 0,
    open = false,
    callback = options.callback or function() end,
  }

  if not self.right_components then
    cfg.label = self:label({name = cfg.name})
  end

  local colorpicker_element = library:create("TextButton", {
    Parent = self.right_components or cfg.label.right_components,
    Size = dim2(0, 24, 0, 12),
    Text = "",
    AutoButtonColor = false,
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(12, 12, 12),
  })
  library:apply_theme(colorpicker_element, "d", "BackgroundColor3")

  local colorpicker_element_color = library:create("Frame", {
    Parent = colorpicker_element,
    Position = dim2(0, 1, 0, 1),
    Size = dim2(1, -2, 1, -2),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(255, 194, 11),
  })
  library:create("UIGradient", {Rotation = 90, Parent = colorpicker_element_color, Color = rgbseq{rgbkey(0, rgb(255, 255, 255)), rgbkey(1, rgb(182, 182, 182))}})
  library:create("UIGradient", {Color = rgbseq{rgbkey(0, rgb(99, 99, 99)), rgbkey(1, rgb(99, 99, 99))}, Parent = colorpicker_element})

  local colorpicker = library:create("CanvasGroup", {
    Parent = library.gui,
    Visible = false,
    GroupTransparency = 1,
    Size = dim2(0, 231, 0, 209),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(46, 46, 46),
  })
  library:apply_theme(colorpicker, "c", "BackgroundColor3")

  local e = library:create("Frame", {
    Parent = colorpicker,
    Position = dim2(0, 1, 0, 1),
    Size = dim2(1, -2, 1, -2),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(21, 21, 21),
  })
  library:apply_theme(e, "e", "BackgroundColor3")
  pad(e, 7, -13, 7, 6)

  local textbox_frame = library:create("Frame", {
    Parent = e,
    Position = dim2(0, 0, 1, -36),
    Size = dim2(1, -1, 0, 16),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(12, 12, 12),
  })
  library:apply_theme(textbox_frame, "d", "BackgroundColor3")

  local b = library:create("Frame", {
    Parent = textbox_frame,
    Position = dim2(0, 1, 0, 1),
    Size = dim2(1, -2, 1, -2),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(56, 56, 56),
  })
  library:apply_theme(b, "b", "BackgroundColor3")

  local textbox = library:create("TextBox", {
    FontFace = library.font,
    TextColor3 = white,
    Text = "",
    Parent = b,
    BackgroundTransparency = 1,
    ClearTextOnFocus = false,
    Size = dim2(1, 0, 1, 0),
    BorderSizePixel = 0,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Center,
  })

  local hue_button = library:create("TextButton", {
    AnchorPoint = vec2(1, 0),
    Text = "",
    AutoButtonColor = false,
    Parent = e,
    Position = dim2(1, -1, 0, 0),
    Size = dim2(0, 14, 1, -60),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(12, 12, 12),
  })
  library:apply_theme(hue_button, "d", "BackgroundColor3")

  local hue_drag = library:create("Frame", {
    Parent = hue_button,
    Position = dim2(0, 1, 0, 1),
    Size = dim2(1, -2, 1, -2),
    BorderSizePixel = 0,
    BackgroundColor3 = white,
  })
  library:create("UIGradient", {
    Rotation = 90,
    Parent = hue_drag,
    Color = rgbseq{rgbkey(0, rgb(255, 0, 0)), rgbkey(0.17, rgb(255, 255, 0)), rgbkey(0.33, rgb(0, 255, 0)), rgbkey(0.5, rgb(0, 255, 255)), rgbkey(0.67, rgb(0, 0, 255)), rgbkey(0.83, rgb(255, 0, 255)), rgbkey(1, rgb(255, 0, 0))},
  })

  local hue_picker = library:create("Frame", {
    Parent = hue_drag,
    BorderMode = Enum.BorderMode.Inset,
    Size = dim2(1, 2, 0, 3),
    Position = dim2(0, -1, 0, -1),
    BackgroundColor3 = white,
  })

  local alpha_button = library:create("TextButton", {
    AnchorPoint = vec2(0, 0.5),
    Text = "",
    AutoButtonColor = false,
    Parent = e,
    Position = dim2(0, 0, 1, -48),
    Size = dim2(1, -1, 0, 14),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(12, 12, 12),
  })
  library:apply_theme(alpha_button, "d", "BackgroundColor3")

  local alpha_color = library:create("Frame", {
    Parent = alpha_button,
    Position = dim2(0, 1, 0, 1),
    Size = dim2(1, -2, 1, -2),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(0, 221, 255),
  })

  local alphaind = library:create("ImageLabel", {
    ScaleType = Enum.ScaleType.Tile,
    Parent = alpha_color,
    Image = "rbxassetid://18274452449",
    BackgroundTransparency = 1,
    Size = dim2(1, 0, 1, 0),
    TileSize = dim2(0, 4, 0, 4),
    BorderSizePixel = 0,
  })
  library:create("UIGradient", {Parent = alphaind, Transparency = numseq{numkey(0, 0), numkey(1, 1)}})

  local alpha_picker = library:create("Frame", {
    Parent = alpha_color,
    BorderMode = Enum.BorderMode.Inset,
    Size = dim2(0, 3, 1, 2),
    Position = dim2(0, -1, 0, -1),
    BackgroundColor3 = white,
  })

  local saturation_value_button = library:create("TextButton", {
    Parent = e,
    Size = dim2(1, -20, 1, -60),
    Text = "",
    AutoButtonColor = false,
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(12, 12, 12),
  })
  library:apply_theme(saturation_value_button, "d", "BackgroundColor3")

  local colorpicker_color = library:create("Frame", {
    Parent = saturation_value_button,
    Position = dim2(0, 1, 0, 1),
    Size = dim2(1, -2, 1, -2),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(0, 221, 255),
  })

  local val = library:create("TextButton", {
    Parent = colorpicker_color,
    Text = "",
    AutoButtonColor = false,
    Size = dim2(1, 0, 1, 0),
    BorderSizePixel = 0,
    BackgroundColor3 = white,
  })
  library:create("UIGradient", {Parent = val, Transparency = numseq{numkey(0, 0), numkey(1, 1)}})

  local saturation_value_picker = library:create("Frame", {
    Parent = colorpicker_color,
    Size = dim2(0, 3, 0, 3),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(0, 0, 0),
  })
  library:create("Frame", {
    Parent = saturation_value_picker,
    Position = dim2(0, 1, 0, 1),
    Size = dim2(1, -2, 1, -2),
    BorderSizePixel = 0,
    BackgroundColor3 = white,
  })

  local saturation_button = library:create("TextButton", {
    Parent = colorpicker_color,
    Text = "",
    AutoButtonColor = false,
    Size = dim2(1, 0, 1, 0),
    ZIndex = 2,
    BorderSizePixel = 0,
    BackgroundColor3 = white,
  })
  library:create("UIGradient", {
    Rotation = 270,
    Transparency = numseq{numkey(0, 0), numkey(1, 1)},
    Parent = saturation_button,
    Color = rgbseq{rgbkey(0, rgb(0, 0, 0)), rgbkey(1, rgb(0, 0, 0))},
  })

  local dragging_sat, dragging_hue, dragging_alpha = false, false, false
  local h, s, v = cfg.color:ToHSV()
  local a = cfg.alpha
  flags[cfg.flag] = {}

  local pop = popup(colorpicker, colorpicker_element, 231)

  function cfg.set_visible(bool)
    cfg.open = bool
    pop.show(bool)
  end

  function cfg.set(col, alpha)
    if col then
      h, s, v = col:ToHSV()
    end
    if alpha then
      a = alpha
    end

    local Color = Color3.fromHSV(h, s, v)

    hue_picker.Position = dim2(0, -1, 1 - h, -1)
    alpha_picker.Position = dim2(1 - a, -1, 0, -1)
    saturation_value_picker.Position = dim2(s, -1, 1 - v, -1)

    alpha_color.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
    colorpicker_element_color.BackgroundColor3 = Color
    colorpicker_color.BackgroundColor3 = Color3.fromHSV(h, 1, 1)

    flags[cfg.flag] = {Color = Color, Transparency = a}

    textbox.Text = string.format("%s, %s, %s, %s", library:round(Color.R * 255), library:round(Color.G * 255), library:round(Color.B * 255), library:round(1 - a, 0.01))

    cfg.callback(Color, a)
  end

  function cfg.update_color()
    local m = uis:GetMouseLocation()
    local offset = vec2(m.X, m.Y - gui_offset)

    if dragging_sat then
      s = clamp((offset - saturation_value_button.AbsolutePosition).X / saturation_value_button.AbsoluteSize.X, 0, 1)
      v = 1 - clamp((offset - saturation_value_button.AbsolutePosition).Y / saturation_value_button.AbsoluteSize.Y, 0, 1)
    elseif dragging_hue then
      h = 1 - clamp((offset - hue_button.AbsolutePosition).Y / hue_button.AbsoluteSize.Y, 0, 1)
    elseif dragging_alpha then
      a = 1 - clamp((offset - alpha_button.AbsolutePosition).X / alpha_button.AbsoluteSize.X, 0, 1)
    end

    cfg.set()
  end

  cfg.set(cfg.color, cfg.alpha)
  config_flags[cfg.flag] = cfg.set

  colorpicker_element.MouseButton1Click:Connect(function()
    cfg.set_visible(not cfg.open)
  end)

  colorpicker_element.MouseEnter:Connect(function()
    tween(colorpicker_element, {BackgroundColor3 = themes.preset.accent}, 0.15)
  end)

  colorpicker_element.MouseLeave:Connect(function()
    tween(colorpicker_element, {BackgroundColor3 = themes.preset.d}, 0.15)
  end)

  library:connection(uis.InputChanged, function(input)
    if (dragging_sat or dragging_hue or dragging_alpha) and input.UserInputType == Enum.UserInputType.MouseMovement then
      cfg.update_color()
    end
  end)

  library:connection(uis.InputEnded, function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
      dragging_sat, dragging_hue, dragging_alpha = false, false, false
      if cfg.open and not (library:mouse_in_frame(colorpicker_element) or library:mouse_in_frame(colorpicker)) then
        cfg.set_visible(false)
      end
    end
  end)

  alpha_button.MouseButton1Down:Connect(function()
    dragging_alpha = true
    cfg.update_color()
  end)

  hue_button.MouseButton1Down:Connect(function()
    dragging_hue = true
    cfg.update_color()
  end)

  saturation_button.MouseButton1Down:Connect(function()
    dragging_sat = true
    cfg.update_color()
  end)

  textbox.FocusLost:Connect(function()
    local r, g, bl, al = library:convert(textbox.Text)
    if r and g and bl and al then
      cfg.set(rgb(r, g, bl), 1 - al)
    end
  end)

  return setmetatable(cfg, library)
end

function library:textbox(options)
  local cfg = {
    name = options.name or "TextBox",
    placeholder = options.placeholder or options.placeholdertext or options.holder or options.holdertext or "type here...",
    default = options.value or options.default,
    flag = options.flag or tostring(random(1, 9999999)),
    callback = options.callback or function() end,
  }

  local holder = library:create("Frame", {
    Parent = self.elements,
    Size = dim2(1, 0, 0, 20),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
  })

  local outer = library:create("Frame", {
    Parent = holder,
    Position = dim2(0, 8, 0, 0),
    Size = dim2(1, -14, 1, 0),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(12, 12, 12),
  })
  library:apply_theme(outer, "d", "BackgroundColor3")

  local inline = library:create("Frame", {
    Parent = outer,
    Position = dim2(0, 1, 0, 1),
    Size = dim2(1, -2, 1, -2),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(46, 46, 46),
  })
  library:apply_theme(inline, "c", "BackgroundColor3")

  local input = library:create("TextBox", {
    FontFace = library.font,
    TextColor3 = gray,
    Text = "",
    PlaceholderText = cfg.placeholder,
    Parent = inline,
    BackgroundTransparency = 1,
    ClearTextOnFocus = false,
    PlaceholderColor3 = rgb(120, 120, 120),
    Size = dim2(1, -8, 1, 0),
    Position = dim2(0, 4, 0, 0),
    BorderSizePixel = 0,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Left,
  })

  function cfg.set(text)
    flags[cfg.flag] = text
    input.Text = text
    cfg.callback(text)
  end

  config_flags[cfg.flag] = cfg.set

  if cfg.default then
    cfg.set(cfg.default)
  end

  input:GetPropertyChangedSignal("Text"):Connect(function()
    flags[cfg.flag] = input.Text
    cfg.callback(input.Text)
  end)

  input.Focused:Connect(function()
    tween(inline, {BackgroundColor3 = themes.preset.b}, 0.2)
    tween(input, {TextColor3 = white}, 0.2)
    tween(outer, {BackgroundColor3 = themes.preset.accent}, 0.2)
  end)

  input.FocusLost:Connect(function()
    tween(inline, {BackgroundColor3 = themes.preset.c}, 0.2)
    tween(input, {TextColor3 = gray}, 0.2)
    tween(outer, {BackgroundColor3 = themes.preset.d}, 0.2)
  end)

  return setmetatable(cfg, library)
end

function library:keybind(options)
  local cfg = {
    flag = options.flag or tostring(random(1, 9999999)),
    callback = options.callback or function() end,
    name = options.name,
    key = options.key,
    mode = options.mode or "Hold",
    active = options.default or false,
    hold_instances = {},
    open = false,
  }

  flags[cfg.flag] = {}

  if not self.right_components then
    cfg.label = self:label({name = cfg.name or "Keybind"})
  end

  local keybind_element = library:create("TextButton", {
    Parent = self.right_components or cfg.label.right_components,
    Size = dim2(0, 40, 0, 16),
    Text = "",
    AutoButtonColor = false,
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(0, 0, 0),
  })
  library:apply_theme(keybind_element, "a", "BackgroundColor3")

  local b = library:create("Frame", {
    Parent = keybind_element,
    Size = dim2(1, -2, 1, -2),
    Position = dim2(0, 1, 0, 1),
    BorderSizePixel = 0,
    AutomaticSize = Enum.AutomaticSize.X,
    BackgroundColor3 = rgb(46, 46, 46),
  })
  library:apply_theme(b, "c", "BackgroundColor3")
  pad(b, 4, 2, 8, 2)

  local toggle_text = library:create("TextLabel", {
    FontFace = library.font,
    TextColor3 = white,
    Text = "",
    Parent = b,
    Position = dim2(0, 0, 0, -1),
    BackgroundTransparency = 1,
    TextXAlignment = Enum.TextXAlignment.Left,
    BorderSizePixel = 0,
    ZIndex = 2,
    Size = dim2(1, 0, 1, 0),
    TextSize = 12,
  })
  pad(keybind_element, 0, 0, 0, 2)

  local items = library:create("CanvasGroup", {
    Parent = library.gui,
    Visible = false,
    GroupTransparency = 1,
    Position = dim2(0, 500, 0, 100),
    BorderSizePixel = 0,
    AutomaticSize = Enum.AutomaticSize.XY,
    BackgroundColor3 = rgb(12, 12, 12),
  })
  library:apply_theme(items, "d", "BackgroundColor3")
  pad(items, 0, 1, 0, 1)

  local item_holder = library:create("Frame", {
    Parent = items,
    Size = dim2(0, 0, 0, 0),
    Position = dim2(0, 1, 0, 1),
    BorderSizePixel = 0,
    AutomaticSize = Enum.AutomaticSize.XY,
    BackgroundColor3 = rgb(56, 56, 56),
  })
  library:apply_theme(item_holder, "b", "BackgroundColor3")

  library:create("UIListLayout", {Parent = item_holder, Padding = dim(0, 6), SortOrder = Enum.SortOrder.LayoutOrder})
  pad(item_holder, 5, 5, 6, 6)

  for _, v in {"Hold", "Toggle", "Always"} do
    local option = library:create("TextButton", {
      FontFace = library.font,
      TextColor3 = gray,
      Text = v,
      Parent = item_holder,
      Size = dim2(0, 54, 0, 0),
      BackgroundTransparency = 1,
      TextXAlignment = Enum.TextXAlignment.Left,
      BorderSizePixel = 0,
      AutomaticSize = Enum.AutomaticSize.Y,
      TextSize = 12,
    })
    cfg.hold_instances[v] = option

    option.MouseButton1Click:Connect(function()
      cfg.set(v)
      cfg.set_visible(false)
    end)

    option.MouseEnter:Connect(function()
      if cfg.mode ~= v then
        tween(option, {TextColor3 = white}, 0.12)
      end
    end)

    option.MouseLeave:Connect(function()
      if cfg.mode ~= v then
        tween(option, {TextColor3 = gray}, 0.12)
      end
    end)
  end

  local keybind_list_text, shown
  if cfg.name and not options.no_list and library.keybind_list then
    keybind_list_text = library:create("TextLabel", {
      FontFace = library.font,
      TextColor3 = white,
      Text = "",
      Parent = library.keybind_list,
      AutomaticSize = Enum.AutomaticSize.XY,
      Position = dim2(0, 18, 0, -3),
      BackgroundTransparency = 1,
      TextTransparency = 1,
      Visible = false,
      TextXAlignment = Enum.TextXAlignment.Left,
      BorderSizePixel = 0,
      ZIndex = 2,
      TextSize = 12,
    })
    shown = false
  end

  local pop = popup(items, keybind_element, 70)

  function cfg.modify_mode_color(mode)
    for name, option in next, cfg.hold_instances do
      tween(option, {TextColor3 = name == mode and themes.preset.accent or gray}, 0.2)
    end
  end

  function cfg.set_mode(mode)
    cfg.mode = mode
    if mode == "Always" then
      cfg.set(true)
    elseif mode == "Hold" then
      cfg.set(false)
    end
    flags[cfg.flag]["mode"] = mode
    cfg.modify_mode_color(mode)
  end

  function cfg.set(input)
    if type(input) == "boolean" then
      local cached = input
      if cfg.mode == "Always" then
        cached = true
      end
      cfg.active = cached
      cfg.callback(cached)
    elseif typeof(input) == "EnumItem" then
      cfg.key = input == Enum.KeyCode.Escape and "..." or input
      cfg.callback(cfg.active or false)
    elseif type(input) == "string" and find({"Toggle", "Hold", "Always"}, input) then
      cfg.set_mode(input)
      if input == "Always" then
        cfg.active = true
      end
      cfg.callback(cfg.active or false)
    elseif type(input) == "table" then
      local k = input.key
      if type(k) == "string" and k ~= "..." then
        k = library:convert_enum(k)
      end
      if k == Enum.KeyCode.Escape then
        k = "..."
      end
      cfg.key = k or "..."
      cfg.mode = input.mode or cfg.mode
      cfg.set_mode(cfg.mode)
      if input.active ~= nil then
        cfg.active = input.active
      end
    end

    flags[cfg.flag] = {mode = cfg.mode, key = cfg.key, active = cfg.active}

    local text = keys[cfg.key] or tostring(cfg.key):gsub("Enum%.", "")
    local label = tostring(text):gsub("KeyCode%.", ""):gsub("UserInputType%.", "")
    toggle_text.Text = " " .. label .. " "

    if keybind_list_text then
      keybind_list_text.Text = "[ " .. label .. " ] " .. cfg.name .. ":" .. string.lower(cfg.mode)
      if cfg.active ~= shown then
        shown = cfg.active
        fade_label(keybind_list_text, shown)
      end
    end
  end

  function cfg.set_visible(bool)
    cfg.open = bool
    pop.show(bool)
  end

  local function input_key(input)
    return input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode or input.UserInputType
  end

  keybind_element.MouseButton1Down:Connect(function()
    task.wait()
    toggle_text.Text = "..."
    cfg.binding = library:connection(uis.InputBegan, function(input)
      if input.UserInputType == Enum.UserInputType.MouseMovement then
        return
      end
      cfg.set(input_key(input))
      cfg.last_bind = tick()
      cfg.binding:Disconnect()
      cfg.binding = nil
    end)
  end)

  keybind_element.MouseButton2Down:Connect(function()
    cfg.set_visible(not cfg.open)
  end)

  keybind_element.MouseEnter:Connect(function()
    tween(b, {BackgroundColor3 = themes.preset.b}, 0.15)
  end)

  keybind_element.MouseLeave:Connect(function()
    tween(b, {BackgroundColor3 = themes.preset.c}, 0.15)
  end)

  library:connection(uis.InputBegan, function(input, game_event)
    if not game_event and input_key(input) == cfg.key then
      if cfg.mode == "Toggle" then
        cfg.set(not cfg.active)
      elseif cfg.mode == "Hold" then
        cfg.set(true)
      end
    end
  end)

  library:connection(uis.InputEnded, function(input, game_event)
    if game_event then
      return
    end
    if input_key(input) == cfg.key and cfg.mode == "Hold" then
      cfg.set(false)
    end
    if input.UserInputType == Enum.UserInputType.MouseButton1 and cfg.open then
      if not (library:mouse_in_frame(keybind_element) or library:mouse_in_frame(items)) then
        cfg.set_visible(false)
      end
    end
  end)

  config_flags[cfg.flag] = cfg.set
  cfg.set({mode = cfg.mode, active = cfg.active, key = cfg.key})

  return setmetatable(cfg, library)
end

function library:menu_keybind(options)
  options = options or {}
  local w = library.window_cfg
  local kb = self:keybind({
    name = options.name or "menu key",
    flag = options.flag or "menu_key",
    mode = "Toggle",
    key = w.menu_key,
    no_list = true,
  })
  w.menu_key_ref = kb
  return kb
end

function library:button(options)
  local cfg = {
    name = options.name or "Button",
    callback = options.callback or function() end,
  }

  local holder = library:create("Frame", {
    Parent = self.elements,
    Size = dim2(1, 0, 0, 20),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
  })

  local outer = library:create("Frame", {
    Parent = holder,
    Position = dim2(0, 8, 0, 0),
    Size = dim2(1, -14, 1, 0),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(12, 12, 12),
  })
  library:apply_theme(outer, "d", "BackgroundColor3")

  local inline = library:create("Frame", {
    Parent = outer,
    Position = dim2(0, 1, 0, 1),
    Size = dim2(1, -2, 1, -2),
    BorderSizePixel = 0,
    BackgroundColor3 = rgb(46, 46, 46),
  })
  library:apply_theme(inline, "c", "BackgroundColor3")

  local text = library:create("TextButton", {
    FontFace = library.font,
    TextColor3 = white,
    Text = cfg.name,
    Parent = inline,
    BackgroundTransparency = 1,
    AutoButtonColor = false,
    Size = dim2(1, 0, 1, 0),
    BorderSizePixel = 0,
    TextSize = 12,
  })

  local hovering = false

  text.MouseEnter:Connect(function()
    hovering = true
    tween(inline, {BackgroundColor3 = themes.preset.b}, 0.15)
  end)

  text.MouseLeave:Connect(function()
    hovering = false
    tween(inline, {BackgroundColor3 = themes.preset.c}, 0.2)
  end)

  text.MouseButton1Down:Connect(function()
    tween(inline, {BackgroundColor3 = themes.preset.accent}, 0.08)
  end)

  text.MouseButton1Up:Connect(function()
    tween(inline, {BackgroundColor3 = hovering and themes.preset.b or themes.preset.c}, 0.25)
  end)

  text.MouseButton1Click:Connect(function()
    cfg.callback()
  end)

  return setmetatable(cfg, library)
end

return library, notifications
