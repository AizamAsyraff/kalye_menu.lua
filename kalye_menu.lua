--!nocheck
-- f society // kalye beta menu
-- place 84640130995225 · single file · executor Lua
-- sections: remotes · state · ui · combat · money · player · admin · intel

print("[fsociety] boot · place " .. tostring(game.PlaceId))

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local UIS = game:GetService("UserInputService")

local LP = Players.LocalPlayer

local PALETTE = {
	bg     = Color3.fromRGB(10, 12, 15),
	panel  = Color3.fromRGB(17, 20, 25),
	stroke = Color3.fromRGB(38, 44, 52),
	text   = Color3.fromRGB(222, 228, 235),
	dim    = Color3.fromRGB(118, 128, 140),
	accent = Color3.fromRGB(61, 255, 146),
	danger = Color3.fromRGB(255, 84, 104),
}

local function new(class, props, parent)
	local inst = Instance.new(class)
	for k, v in pairs(props or {}) do
		inst[k] = v
	end
	if parent then inst.Parent = parent end
	return inst
end

local logBox

local function log(msg)
	print("[fsociety] " .. tostring(msg))
	if not logBox then return end
	local line = Instance.new("TextLabel")
	line.Size = UDim2.new(1, -8, 0, 13)
	line.BackgroundTransparency = 1
	line.Font = Enum.Font.Code
	line.TextSize = 11
	line.TextXAlignment = Enum.TextXAlignment.Left
	line.TextColor3 = PALETTE.dim
	line.Text = "» " .. tostring(msg)
	line.Parent = logBox
	local kids = logBox:GetChildren()
	if #kids > 140 then
		for _, k in ipairs(kids) do
			if k:IsA("TextLabel") then
				k:Destroy()
				break
			end
		end
	end
	task.defer(function()
		logBox.CanvasPosition = Vector2.new(0, logBox.AbsoluteCanvasSize.Y)
	end)
end

-- ============================================================
-- remotes
-- ============================================================

local PATHS = {
	ExecuteMove        = "RemoteEvents.ExecuteMove",
	HitReport          = "RemoteEvents.HitReport",
	ToggleBlocking     = "RemoteEvents.ToggleBlocking",
	GrabBreak          = "RemoteEvents.GrabBreak",
	GrabStarted        = "RemoteEvents.GrabStarted",
	DodgeVfx           = "RemoteEvents.DodgeVfx",
	Parry              = "RemoteEvents.Parry",
	GuardBreak         = "RemoteEvents.GuardBreak",
	Stun               = "RemoteEvents.Stun",
	Knockback          = "RemoteEvents.Knockback",
	RagdollThrow       = "RemoteEvents.RagdollThrow",
	RagdollImpact      = "RemoteEvents.RagdollImpact",
	ItemBreak          = "RemoteEvents.ItemBreak",
	AddCash            = "RemoteEvents.AddCash",
	GiveMoney          = "RemoteEvents.GiveMoney",
	Atm                = "RemoteEvents.Atm",
	DropItem           = "RemoteEvents.DropItem",
	GiveItem           = "RemoteEvents.GiveItem",
	ItemPickup         = "RemoteEvents.ItemPickup",
	RepPopup           = "RemoteEvents.RepPopup",
	MasteryLevelUp     = "RemoteEvents.MasteryLevelUp",
	MasteryAura        = "RemoteEvents.MasteryAura",
	AnalyticsMilestone = "RemoteEvents.AnalyticsMilestone",
	TerritoryClaimed   = "RemoteEvents.TerritoryClaimed",
	AuraPop            = "RemoteEvents.AuraPop",
	EquipFightingStyle = "RemoteEvents.EquipFightingStyle",
	EquipTitle         = "RemoteEvents.EquipTitle",
	RerollWithRobux    = "RemoteEvents.RerollWithRobux",
	SetSetting         = "RemoteEvents.SetSetting",
	SetKeybind         = "RemoteEvents.SetKeybind",
	SetRank            = "RemoteEvents.SetRank",
	AdminCommand       = "RemoteEvents.AdminCommand",
	AdminAction        = "RemoteEvents.AdminAction",
	AdminChatLog       = "RemoteEvents.AdminChatLog",
	CommandList        = "RemoteEvents.CommandList",
	CallCops           = "RemoteEvents.CallCops",
	Bike               = "RemoteEvents.Bike",
	Rambulan           = "RemoteEvents.Rambulan",
	Vault              = "RemoteEvents.Vault",
	Unstick            = "RemoteEvents.Unstick",
	Race               = "RemoteEvents.Race",
	CameraReport       = "RemoteEvents.CameraReport",
	ClientState        = "RemoteEvents.ClientState",
	MemoryReport       = "RemoteEvents.MemoryReport",
	ReportDevice       = "RemoteEvents.ReportDevice",
	ReportAlert        = "RemoteEvents.ReportAlert",
	HintSeen           = "RemoteEvents.HintSeen",
	SetMovementStyle   = "RemoteFunctions.SetMovementStyle",
	PhoneMessage       = "Phone.Remotes.Message",
	ChatAccess         = "Phone.Remotes.ChatAccess",
	Hold               = "Phone.Remotes.Hold",
	QCash              = "Phone.Remotes.QCash",
	Eat                = "Food.Remotes.Eat",
	Carinderia         = "Food.Remotes.Carinderia",
	GangsAction        = "Gangs.Remotes.Action",
	JobsAction         = "Jobs.Remotes.Action",
	Dialogue           = "NPC.Remotes.DialogueAction",
	ShopBuy            = "Shop.Buy",
	ShopCatalog        = "Shop.GetCatalog",
	GiftSend           = "RemoteFunctions.GiftSend",
	GiftLookup         = "RemoteFunctions.GiftLookup",
	GiftRecipients     = "RemoteFunctions.GiftRecipients",
	GiftNotices        = "RemoteFunctions.GiftNotices",
	RedeemCode         = "RemoteFunctions.RedeemCode",
	RerollStyle        = "RemoteFunctions.RerollStyle",
	RerollLastName     = "RemoteFunctions.RerollLastName",
	ChangeFirstName    = "RemoteFunctions.ChangeFirstName",
	SetCustomLastName  = "RemoteFunctions.SetCustomLastName",
	SetBodyType        = "RemoteFunctions.SetBodyType",
	SurgeryRequest     = "Surgery.Request",
	WardrobeRequest    = "Wardrobe.Request",
	WardrobeOpen       = "Wardrobe.Open",
	GetCareerStats     = "RemoteFunctions.GetCareerStats",
	GuideRoute         = "RemoteFunctions.GuideRoute",
	ServerBrowser      = "RemoteFunctions.ServerBrowser",
	TestProbe          = "RemoteFunctions.TestProbe",
	RaceGhost          = "RemoteFunctions.RaceGhost",
	RingRequest        = "RemoteFunctions.RingRequest",
	SceneAction        = "RemoteFunctions.SceneAction",
	Onboarding         = "RemoteFunctions.Onboarding",
	SubmitFeedback     = "RemoteFunctions.SubmitFeedback",
	RefreshAvatar      = "RemoteFunctions.RefreshAvatar",
}

local CACHE = {}

local function resolvePath(path)
	local node = RS
	for seg in string.gmatch(path, "[^%.]+") do
		if seg ~= "ReplicatedStorage" then
			node = node:FindFirstChild(seg)
			if not node then return nil end
		end
	end
	return node
end

local function remote(key)
	local r = CACHE[key]
	if r and r.Parent then return r end
	r = resolvePath(PATHS[key] or "")
	CACHE[key] = r
	return r
end

local function fire(key, ...)
	local r = remote(key)
	if not r then
		log("missing remote: " .. key)
		return
	end
	local args = { ... }
	local argc = select("#", ...)
	local ok, err = pcall(function()
		if r:IsA("RemoteFunction") then
			r:InvokeServer(table.unpack(args, 1, argc))
		else
			r:FireServer(table.unpack(args, 1, argc))
		end
	end)
	if not ok then
		log(key .. " fire: " .. tostring(err))
	end
end

local function invoke(key, ...)
	local r = remote(key)
	if not r then
		log("missing remote: " .. key)
		return nil
	end
	local args = { ... }
	local argc = select("#", ...)
	if not r:IsA("RemoteFunction") then
		local ok, err = pcall(function()
			r:FireServer(table.unpack(args, 1, argc))
		end)
		if not ok then
			log(key .. " fire: " .. tostring(err))
		end
		return nil
	end
	local ok, result = pcall(function()
		return r:InvokeServer(table.unpack(args, 1, argc))
	end)
	if not ok then
		log(key .. " invoke: " .. tostring(result))
		return nil
	end
	return result
end

local function show(v, depth)
	depth = depth or 0
	if type(v) ~= "table" then
		return tostring(v)
	end
	if depth >= 2 then return "{...}" end
	local parts = {}
	for k, val in pairs(v) do
		parts[#parts + 1] = tostring(k) .. "=" .. show(val, depth + 1)
		if #parts >= 6 then
			parts[#parts + 1] = "..."
			break
		end
	end
	return "{" .. table.concat(parts, ",") .. "}"
end

local function clip(s, n)
	s = tostring(s)
	if #s > (n or 120) then
		return string.sub(s, 1, n or 120) .. "…"
	end
	return s
end

-- ============================================================
-- state
-- ============================================================

local S = {
	radius     = 25,
	aura_rate  = 0.15,
	hit_dmg    = 1,
	move       = "One!",
	block_rate = 0.08,
	dodge_rate = 0.20,
	grabb_rate = 0.25,
	cam_rate   = 0.50,
}

local loops = {}

local function runLoop(id, fn, intervalKey, fallback)
	S[id] = true
	if loops[id] then return end
	loops[id] = task.spawn(function()
		while S[id] do
			local ok, err = pcall(fn)
			if not ok then
				log(id .. ": " .. tostring(err))
			end
			task.wait(S[intervalKey] or fallback)
		end
		loops[id] = nil
	end)
end

local function humanoid()
	local c = LP.Character
	return c and c:FindFirstChildOfClass("Humanoid") or nil
end

local function root()
	local c = LP.Character
	return c and c:FindFirstChild("HumanoidRootPart") or nil
end

local function targets(radius)
	local list = {}
	local myRoot = root()
	if not myRoot then return list end
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LP then
			local c = plr.Character
			local h = c and c:FindFirstChildOfClass("Humanoid")
			local hrp = c and c:FindFirstChild("HumanoidRootPart")
			if h and hrp and h.Health > 0 then
				if not radius or (hrp.Position - myRoot.Position).Magnitude <= radius then
					list[#list + 1] = { plr = plr, char = c, hum = h, hrp = hrp }
				end
			end
		end
	end
	return list
end

-- ============================================================
-- ui shell
-- ============================================================

local function menuParent()
	local ok, hui = pcall(function()
		return gethui and gethui()
	end)
	if ok and hui then return hui end
	local ok2, core = pcall(function()
		return game:GetService("CoreGui")
	end)
	if ok2 and core then return core end
	return LP:WaitForChild("PlayerGui")
end

local pg = menuParent()
local oldGui = pg:FindFirstChild("fsociety_menu")
if oldGui then oldGui:Destroy() end
local oldPlayerGui = LP:FindFirstChild("PlayerGui")
if oldPlayerGui then
	local stale = oldPlayerGui:FindFirstChild("fsociety_menu")
	if stale then stale:Destroy() end
end

local gui = new("ScreenGui", {
	Name = "fsociety_menu",
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, pg)

gui.DisplayOrder = 9999
if protectgui then pcall(protectgui, gui) end
if syn and syn.protect_gui then pcall(syn.protect_gui, gui) end

log("stage 1/3 ui shell · parent " .. tostring(pg))
log("executor: " .. tostring((identifyexecutor and identifyexecutor()) or "unknown"))

task.spawn(function()
	while gui and (gui.Parent ~= nil or gui:IsDescendantOf(game)) do
		if gui.Parent == nil then
			pcall(function()
				gui.Parent = pg
			end)
		end
		task.wait(2)
	end
end)

local main = new("Frame", {
	Size = UDim2.fromOffset(580, 470),
	Position = UDim2.new(0.5, -290, 0.5, -235),
	BackgroundColor3 = PALETTE.bg,
	BorderSizePixel = 0,
}, gui)
new("UICorner", { CornerRadius = UDim.new(0, 8) }, main)
new("UIStroke", { Color = PALETTE.stroke, Thickness = 1 }, main)

local titleBar = new("Frame", {
	Size = UDim2.new(1, 0, 0, 30),
	BackgroundColor3 = PALETTE.panel,
	BorderSizePixel = 0,
	Active = true,
}, main)
new("UICorner", { CornerRadius = UDim.new(0, 8) }, titleBar)

new("TextLabel", {
	Size = UDim2.new(1, -60, 1, 0),
	Position = UDim2.new(0, 12, 0, 0),
	BackgroundTransparency = 1,
	Font = Enum.Font.Code,
	TextSize = 12,
	TextColor3 = PALETTE.accent,
	TextXAlignment = Enum.TextXAlignment.Left,
	Text = "f society // kalye beta · 84640130995225",
}, titleBar)

local closeBtn = new("TextButton", {
	Size = UDim2.fromOffset(26, 20),
	Position = UDim2.new(1, -32, 0, 5),
	BackgroundColor3 = PALETTE.bg,
	Text = "×",
	TextColor3 = PALETTE.dim,
	TextSize = 16,
	Font = Enum.Font.Code,
	AutoButtonColor = false,
}, titleBar)
new("UICorner", { CornerRadius = UDim.new(0, 4) }, closeBtn)
closeBtn.MouseButton1Click:Connect(function()
	gui.Enabled = false
end)

local tabBar = new("Frame", {
	Size = UDim2.new(1, -16, 0, 24),
	Position = UDim2.new(0, 8, 0, 36),
	BackgroundTransparency = 1,
}, main)
new("UIListLayout", {
	FillDirection = Enum.FillDirection.Horizontal,
	Padding = UDim2.fromOffset(4, 0),
	SortOrder = Enum.SortOrder.LayoutOrder,
}, tabBar)

local content = new("Frame", {
	Size = UDim2.new(1, -16, 1, -162),
	Position = UDim2.new(0, 8, 0, 66),
	BackgroundTransparency = 1,
}, main)

local logFrame = new("Frame", {
	Size = UDim2.new(1, -16, 0, 86),
	Position = UDim2.new(0, 8, 1, -94),
	BackgroundColor3 = PALETTE.panel,
	BorderSizePixel = 0,
}, main)
new("UICorner", { CornerRadius = UDim.new(0, 6) }, logFrame)
new("UIStroke", { Color = PALETTE.stroke }, logFrame)

logBox = new("ScrollingFrame", {
	Size = UDim2.new(1, -12, 1, -8),
	Position = UDim2.new(0, 6, 0, 4),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 3,
	CanvasSize = UDim2.new(0, 0, 0, 0),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	ScrollingDirection = Enum.ScrollingDirection.Y,
}, logFrame)
new("UIListLayout", {
	Padding = UDim2.fromOffset(0, 1),
	SortOrder = Enum.SortOrder.LayoutOrder,
}, logBox)

-- drag
local dragging = false
local dragStart
local startPos
titleBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = main.Position
	end
end)
UIS.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
		or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - dragStart
		main.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end
end)
UIS.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		dragging = false
	end
end)

UIS.InputBegan:Connect(function(input, processed)
	if processed then return end
	if input.KeyCode == Enum.KeyCode.RightShift then
		gui.Enabled = not gui.Enabled
	end
end)

-- ============================================================
-- tabs
-- ============================================================

local TABS = { "combat", "money", "player", "admin", "intel" }
local pages = {}
local tabButtons = {}

local function selectTab(name)
	for n, page in pairs(pages) do
		page.Visible = (n == name)
	end
	for n, btn in pairs(tabButtons) do
		btn.BackgroundColor3 = (n == name) and PALETTE.accent or PALETTE.panel
		btn.TextColor3 = (n == name) and PALETTE.bg or PALETTE.dim
	end
end

for i, name in ipairs(TABS) do
	local btn = new("TextButton", {
		Size = UDim2.new(0.2, -4, 1, 0),
		BackgroundColor3 = PALETTE.panel,
		BorderSizePixel = 0,
		Font = Enum.Font.Code,
		TextSize = 12,
		Text = name,
		TextColor3 = PALETTE.dim,
		AutoButtonColor = false,
		LayoutOrder = i,
	}, tabBar)
	new("UICorner", { CornerRadius = UDim.new(0, 4) }, btn)
	tabButtons[name] = btn
	btn.MouseButton1Click:Connect(function()
		selectTab(name)
	end)

	local page = new("ScrollingFrame", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 3,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		Visible = false,
	}, content)
	new("UIListLayout", {
		Padding = UDim2.fromOffset(0, 5),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, page)
	new("UIPadding", {
		PaddingLeft = UDim.new(0, 2),
		PaddingRight = UDim.new(0, 8),
		PaddingTop = UDim.new(0, 2),
	}, page)
	pages[name] = page
end

log("stage 2/3 tabs built · " .. tostring(#TABS) .. " pages")

-- ============================================================
-- row builders
-- ============================================================

local function section(parent, text)
	new("TextLabel", {
		Size = UDim2.new(1, -6, 0, 18),
		BackgroundTransparency = 1,
		Font = Enum.Font.Code,
		TextSize = 11,
		TextColor3 = PALETTE.accent,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = string.upper(text),
	}, parent)
end

local function toggleRow(parent, label, id, callback)
	local btn = new("TextButton", {
		Size = UDim2.new(1, -6, 0, 26),
		BackgroundColor3 = PALETTE.panel,
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
	}, parent)
	new("UICorner", { CornerRadius = UDim.new(0, 5) }, btn)
	new("UIStroke", { Color = PALETTE.stroke }, btn)
	local dot = new("Frame", {
		Size = UDim2.fromOffset(7, 7),
		Position = UDim2.new(0, 10, 0.5, -3),
		BackgroundColor3 = PALETTE.dim,
	}, btn)
	new("UICorner", { CornerRadius = UDim.new(1, 0) }, dot)
	local lab = new("TextLabel", {
		Size = UDim2.new(1, -32, 1, 0),
		Position = UDim2.new(0, 24, 0, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.Code,
		TextSize = 12,
		TextColor3 = PALETTE.dim,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = label,
	}, btn)
	local function paint()
		local on = S[id] and true or false
		dot.BackgroundColor3 = on and PALETTE.accent or PALETTE.dim
		lab.TextColor3 = on and PALETTE.text or PALETTE.dim
		lab.Text = (on and "● " or "○ ") .. label
	end
	btn.MouseButton1Click:Connect(function()
		S[id] = not S[id]
		paint()
		if callback then
			task.spawn(callback, S[id])
		end
	end)
	paint()
	return btn
end

local function actionRow(parent, label, fn)
	local btn = new("TextButton", {
		Size = UDim2.new(1, -6, 0, 24),
		BackgroundColor3 = PALETTE.panel,
		BorderSizePixel = 0,
		Font = Enum.Font.Code,
		TextSize = 12,
		Text = label,
		TextColor3 = PALETTE.text,
		AutoButtonColor = false,
	}, parent)
	new("UICorner", { CornerRadius = UDim.new(0, 5) }, btn)
	new("UIStroke", { Color = PALETTE.stroke }, btn)
	btn.MouseButton1Click:Connect(function()
		task.spawn(fn)
	end)
	return btn
end

local function textBoxProps(extra)
	local props = {
		BackgroundColor3 = PALETTE.bg,
		BorderSizePixel = 0,
		Font = Enum.Font.Code,
		TextSize = 12,
		TextColor3 = PALETTE.text,
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = false,
		PlaceholderColor3 = PALETTE.dim,
		TextTruncate = Enum.TextTruncate.AtEnd,
	}
	for k, v in pairs(extra or {}) do
		props[k] = v
	end
	return props
end

local function smallButton(parent, text)
	local btn = new("TextButton", {
		BackgroundColor3 = PALETTE.panel,
		BorderSizePixel = 0,
		Font = Enum.Font.Code,
		TextSize = 12,
		Text = text or "set",
		TextColor3 = PALETTE.accent,
		AutoButtonColor = false,
	}, parent)
	new("UICorner", { CornerRadius = UDim.new(0, 5) }, btn)
	new("UIStroke", { Color = PALETTE.stroke }, btn)
	return btn
end

local function inputRow(parent, label, default, onSubmit)
	local row = new("Frame", {
		Size = UDim2.new(1, -6, 0, 26),
		BackgroundTransparency = 1,
	}, parent)
	new("TextLabel", {
		Size = UDim2.new(1, -190, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.Code,
		TextSize = 12,
		TextColor3 = PALETTE.dim,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = label,
	}, row)
	local box = new("TextBox", textBoxProps({
		Size = UDim2.new(0, 130, 1, -4),
		Position = UDim2.new(1, -186, 0, 2),
		Text = tostring(default),
	}), row)
	new("UIPadding", { PaddingLeft = UDim.new(0, 6) }, box)
	local btn = smallButton(row)
	btn.Size = UDim2.new(0, 50, 1, -4)
	btn.Position = UDim2.new(1, -52, 0, 2)
	btn.MouseButton1Click:Connect(function()
		task.spawn(onSubmit, box.Text)
	end)
	return box
end

local function pairRow(parent, label, d1, d2, p1, p2, onSubmit)
	local row = new("Frame", {
		Size = UDim2.new(1, -6, 0, 46),
		BackgroundTransparency = 1,
	}, parent)
	new("TextLabel", {
		Size = UDim2.new(1, 0, 0, 17),
		BackgroundTransparency = 1,
		Font = Enum.Font.Code,
		TextSize = 11,
		TextColor3 = PALETTE.dim,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = label,
	}, row)
	local b1 = new("TextBox", textBoxProps({
		Size = UDim2.new(0.38, -3, 0, 23),
		Position = UDim2.new(0, 0, 0, 20),
		Text = d1,
		PlaceholderText = p1 or "",
	}), row)
	new("UIPadding", { PaddingLeft = UDim.new(0, 6) }, b1)
	local b2 = new("TextBox", textBoxProps({
		Size = UDim2.new(0.38, -3, 0, 23),
		Position = UDim2.new(0.38, 3, 0, 20),
		Text = d2,
		PlaceholderText = p2 or "",
	}), row)
	new("UIPadding", { PaddingLeft = UDim.new(0, 6) }, b2)
	local btn = smallButton(row, "fire")
	btn.Size = UDim2.new(0.24, -6, 0, 23)
	btn.Position = UDim2.new(0.76, 3, 0, 20)
	btn.MouseButton1Click:Connect(function()
		task.spawn(onSubmit, b1.Text, b2.Text)
	end)
	return b1, b2
end

local function tripleRow(parent, label, d1, d2, d3, onSubmit)
	local row = new("Frame", {
		Size = UDim2.new(1, -6, 0, 46),
		BackgroundTransparency = 1,
	}, parent)
	new("TextLabel", {
		Size = UDim2.new(1, 0, 0, 17),
		BackgroundTransparency = 1,
		Font = Enum.Font.Code,
		TextSize = 11,
		TextColor3 = PALETTE.dim,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = label,
	}, row)
	local defs = { d1, d2, d3 }
	local boxes = {}
	for i = 1, 3 do
		local box = new("TextBox", textBoxProps({
			Size = UDim2.new(0.28, -3, 0, 23),
			Position = UDim2.new((i - 1) * 0.28, (i - 1) * 3, 0, 20),
			Text = defs[i],
			PlaceholderText = ({"x", "y", "z"})[i],
		}), row)
		new("UIPadding", { PaddingLeft = UDim.new(0, 6) }, box)
		boxes[i] = box
	end
	local btn = smallButton(row, "go")
	btn.Size = UDim2.new(0.16, -6, 0, 23)
	btn.Position = UDim2.new(0.84, 3, 0, 20)
	btn.MouseButton1Click:Connect(function()
		task.spawn(onSubmit, boxes[1].Text, boxes[2].Text, boxes[3].Text)
	end)
	return boxes
end

-- ============================================================
-- combat runtime
-- ============================================================

local BASIC = { "One!", "Two!", "Three!", "Four!" }
local comboIndex = 0

local function auraTick()
	local myRoot = root()
	if not myRoot then return end
	local list = targets(S.radius)
	if #list == 0 then return end

	local move = S.move
	if S.aura_grab then
		move = "Russian Beatdown"
	elseif S.aura_cycle then
		comboIndex = (comboIndex % #BASIC) + 1
		move = BASIC[comboIndex]
	end

	local kind = S.aura_grab and "Grab" or "Hit"
	local damage = tonumber(S.hit_dmg) or 1
	local look = myRoot.CFrame.LookVector

	fire("ExecuteMove", move, nil, nil)
	for _, t in ipairs(list) do
		local dir = t.hrp.Position - myRoot.Position
		if not S.aura_front or dir.Magnitude < 0.5 or look:Dot(dir.Unit) > 0.2 then
			fire("HitReport", move, damage, { t.char }, kind)
		end
	end
end

local blockFlip = false
local function blockTick()
	blockFlip = not blockFlip
	fire("ToggleBlocking", blockFlip)
end

local function grabBreakTick()
	fire("GrabBreak")
end

local function dodgeTick()
	local hum = humanoid()
	if hum and hum.MoveDirection.Magnitude > 0.05 then
		local d = hum.MoveDirection
		fire("DodgeVfx", "Dash", d.X, 0, d.Z)
	end
end

local function cameraTick()
	local cam = workspace.CurrentCamera
	if not cam then return end
	local x, y, z, r00, r01, r02, r10, r11, r12, r20, r21, r22 = cam.CFrame:GetComponents()
	fire("CameraReport", x, y, z, r00, r01, r02, r10, r11, r12, r20, r21, r22,
		cam.FieldOfView, 1.816)
end

local function dupeTick()
	local bp = LP:FindFirstChildOfClass("Backpack")
	if not bp then return end
	local tool
	for _, c in ipairs(bp:GetChildren()) do
		if c:IsA("Tool") then
			tool = c
			break
		end
	end
	if tool then
		fire("DropItem", tool)
		task.wait(0.12)
		fire("ItemPickup", tool)
	end
end

-- ============================================================
-- intel helpers
-- ============================================================

local function scanRemotes()
	local total = 0
	local sample = {}
	for _, d in ipairs(RS:GetDescendants()) do
		if d:IsA("RemoteEvent") or d:IsA("UnreliableRemoteEvent") or d:IsA("RemoteFunction") then
			total = total + 1
			if #sample < 25 then
				sample[#sample + 1] = d.Name
			end
		end
	end
	log(string.format("%d client-visible remotes", total))
	log("sample: " .. table.concat(sample, ", "))
end

local function probeAll()
	local total = 0
	local hits = 0
	for _, d in ipairs(RS:GetDescendants()) do
		if d:IsA("RemoteFunction") then
			total = total + 1
			local ok, result = pcall(function()
				return d:InvokeServer()
			end)
			if ok then
				hits = hits + 1
				if result ~= nil then
					log(d.Name .. " -> " .. clip(show(result), 90))
				end
			end
		elseif d:IsA("RemoteEvent") or d:IsA("UnreliableRemoteEvent") then
			total = total + 1
			pcall(function()
				d:FireServer()
			end)
		end
		task.wait(0.03)
	end
	log(string.format("probed %d remotes · %d functions returned", total, hits))
end

local function dumpState()
	local attrs = LP:GetAttributes()
	local keys = {}
	for k in pairs(attrs) do
		keys[#keys + 1] = k
	end
	table.sort(keys)
	for _, k in ipairs(keys) do
		log(k .. " = " .. clip(show(attrs[k]), 60))
	end
	local stats = LP:FindFirstChild("leaderstats")
	if stats then
		for _, v in ipairs(stats:GetChildren()) do
			log("[stat] " .. v.Name .. " = " .. tostring(v.Value))
		end
	end
end

local function dumpCatalog()
	local catalog = invoke("ShopCatalog")
	if catalog == nil then
		log("GetCatalog returned nil")
		return
	end
	if type(catalog) == "table" then
		local n = 0
		for _ in pairs(catalog) do n = n + 1 end
		log(string.format("catalog entries: %d", n))
		log("catalog: " .. clip(show(catalog), 200))
	else
		log("catalog: " .. clip(show(catalog), 200))
	end
end

-- ============================================================
-- combat tab
-- ============================================================

local combat = pages.combat
section(combat, "targeting")
toggleRow(combat, "hit aura", "aura", function(on)
	if on then
		runLoop("aura", auraTick, "aura_rate", 0.15)
	end
end)
inputRow(combat, "radius (studs)", S.radius, function(v)
	S.radius = math.clamp(tonumber(v) or 25, 2, 500)
	log("radius = " .. S.radius)
end)
inputRow(combat, "fire rate (s)", S.aura_rate, function(v)
	S.aura_rate = math.clamp(tonumber(v) or 0.15, 0.05, 2)
	log("aura rate = " .. S.aura_rate)
end)
inputRow(combat, "damage field", S.hit_dmg, function(v)
	S.hit_dmg = tonumber(v) or 1
	log("damage field = " .. S.hit_dmg)
end)
inputRow(combat, "move string", S.move, function(v)
	if v ~= "" then
		S.move = v
		log("move = " .. v)
	end
end)
toggleRow(combat, "cycle basics (One!-Four!)", "aura_cycle")
toggleRow(combat, "grab mode (Russian Beatdown)", "aura_grab")
toggleRow(combat, "facing filter", "aura_front")

section(combat, "defense")
toggleRow(combat, "block flicker", "block", function(on)
	if on then
		runLoop("block", blockTick, "block_rate", 0.08)
	end
end)
inputRow(combat, "block flip rate (s)", S.block_rate, function(v)
	S.block_rate = math.clamp(tonumber(v) or 0.08, 0.05, 1)
	log("block rate = " .. S.block_rate)
end)
toggleRow(combat, "grab break spam", "grabb", function(on)
	if on then
		runLoop("grabb", grabBreakTick, "grabb_rate", 0.25)
	end
end)
inputRow(combat, "grab break rate (s)", S.grabb_rate, function(v)
	S.grabb_rate = math.clamp(tonumber(v) or 0.25, 0.1, 2)
	log("grab break rate = " .. S.grabb_rate)
end)

section(combat, "movement")
toggleRow(combat, "dash spam", "dodge", function(on)
	if on then
		runLoop("dodge", dodgeTick, "dodge_rate", 0.2)
	end
end)
inputRow(combat, "dash rate (s)", S.dodge_rate, function(v)
	S.dodge_rate = math.clamp(tonumber(v) or 0.2, 0.05, 1)
	log("dash rate = " .. S.dodge_rate)
end)
actionRow(combat, "fire parry (1x)", function()
	fire("Parry")
	log("parry fired")
end)
actionRow(combat, "fire guard break (1x)", function()
	fire("GuardBreak")
	log("guard break fired")
end)
actionRow(combat, "fire knockback test (1x)", function()
	fire("Knockback")
	log("knockback fired")
end)

-- ============================================================
-- money tab
-- ============================================================

local money = pages.money
section(money, "cash")
inputRow(money, "add cash (amount)", 1, function(v)
	local n = tonumber(v) or 1
	fire("AddCash", n)
	log("AddCash fired: " .. n)
end)
pairRow(money, "give money (target, amount)", "", "1", "player (blank = self)", "amount", function(t, a)
	local n = tonumber(a) or 1
	if t ~= "" then
		fire("GiveMoney", t, n)
		log("GiveMoney " .. t .. " -> " .. n)
	else
		fire("GiveMoney", n)
		log("GiveMoney -> " .. n)
	end
end)
pairRow(money, "atm (action, amount)", "Deposit", "1", "Deposit / Withdraw", "amount", function(act, a)
	local result = invoke("Atm", act, tonumber(a) or 1)
	log("Atm -> " .. clip(show(result), 90))
end)
inputRow(money, "quick cash (amount)", 1, function(v)
	local result = invoke("QCash", tonumber(v) or 1)
	log("QCash -> " .. clip(show(result), 90))
end)

section(money, "shop")
actionRow(money, "dump shop catalog", dumpCatalog)
pairRow(money, "shop buy (item, qty)", "", "1", "item id", "quantity", function(item, qty)
	if item == "" then
		log("shop buy: item empty")
		return
	end
	local result = invoke("ShopBuy", item, tonumber(qty) or 1)
	log("ShopBuy -> " .. clip(show(result), 90))
end)
inputRow(money, "redeem code", "", function(v)
	if v == "" then return end
	local result = invoke("RedeemCode", v)
	log("RedeemCode" .. v .. " -> " .. clip(show(result), 90))
end)

section(money, "gifts + dupes")
pairRow(money, "gift send (target, item)", "", "", "player", "item id", function(t, item)
	if t == "" or item == "" then
		log("gift send: need target and item")
		return
	end
	local result = invoke("GiftSend", t, item)
	log("GiftSend -> " .. clip(show(result), 90))
end)
inputRow(money, "gift lookup (player)", "", function(v)
	if v == "" then return end
	local result = invoke("GiftLookup", v)
	log("GiftLookup -> " .. clip(show(result), 120))
end)
toggleRow(money, "drop/pickup dupe loop", "dupe", function(on)
	if on then
		runLoop("dupe", dupeTick, "dupe_rate", 0.4)
	end
end)
inputRow(money, "dupe rate (s)", 0.4, function(v)
	S.dupe_rate = math.clamp(tonumber(v) or 0.4, 0.15, 3)
	log("dupe rate = " .. S.dupe_rate)
end)

section(money, "rerolls")
actionRow(money, "reroll style (free)", function()
	local result = invoke("RerollStyle")
	log("RerollStyle -> " .. clip(show(result), 90))
end)
actionRow(money, "reroll last name", function()
	local result = invoke("RerollLastName")
	log("RerollLastName -> " .. clip(show(result), 90))
end)
actionRow(money, "reroll with robux", function()
	fire("RerollWithRobux")
	log("RerollWithRobux fired")
end)

section(money, "food")
actionRow(money, "eat (fullness)", function()
	fire("Eat")
	log("Eat fired")
end)
actionRow(money, "carinderia menu", function()
	fire("Carinderia")
	log("Carinderia fired")
end)

-- ============================================================
-- player tab
-- ============================================================

local playerPage = pages.player
section(playerPage, "fighting")
inputRow(playerPage, "equip style", "Boxing", function(v)
	if v == "" then return end
	fire("EquipFightingStyle", v)
	log("style -> " .. v)
end)
inputRow(playerPage, "equip title", "Newbie", function(v)
	if v == "" then return end
	fire("EquipTitle", v)
	log("title -> " .. v)
end)

section(playerPage, "identity")
inputRow(playerPage, "body type", "Buff1", function(v)
	local result = invoke("SetBodyType", v)
	log("SetBodyType -> " .. clip(show(result), 90))
end)
inputRow(playerPage, "surgery request", "Buff1", function(v)
	local result = invoke("SurgeryRequest", v)
	log("Surgery -> " .. clip(show(result), 90))
end)
inputRow(playerPage, "first name", "Ryuu", function(v)
	if v == "" then return end
	local result = invoke("ChangeFirstName", v)
	log("ChangeFirstName -> " .. clip(show(result), 90))
end)
inputRow(playerPage, "custom last name", "Tolentino", function(v)
	if v == "" then return end
	local result = invoke("SetCustomLastName", v)
	log("SetCustomLastName -> " .. clip(show(result), 90))
end)
inputRow(playerPage, "movement style", "NormalR6", function(v)
	local result = invoke("SetMovementStyle", v)
	log("SetMovementStyle -> " .. clip(show(result), 90))
end)

section(playerPage, "movement")
inputRow(playerPage, "walkspeed (local)", 7, function(v)
	local hum = humanoid()
	if hum then
		hum.WalkSpeed = tonumber(v) or 16
		log("walkspeed = " .. hum.WalkSpeed)
	end
end)
inputRow(playerPage, "jump power (local)", 50, function(v)
	local hum = humanoid()
	if hum then
		hum.JumpPower = tonumber(v) or 50
		log("jump = " .. hum.JumpPower)
	end
end)
tripleRow(playerPage, "teleport (x y z)", "", "", "", function(xs, ys, zs)
	local x = tonumber(xs)
	local y = tonumber(ys)
	local z = tonumber(zs)
	local r = root()
	if r and x and y and z then
		r.CFrame = CFrame.new(Vector3.new(x, y, z))
		fire("Unstick", Vector3.new(x, y, z))
		log(string.format("teleport -> %.1f %.1f %.1f", x, y, z))
	else
		log("teleport: need 3 numbers")
	end
end)
actionRow(playerPage, "unstick (no args)", function()
	fire("Unstick")
	log("Unstick fired")
end)
actionRow(playerPage, "vault", function()
	fire("Vault")
	log("Vault fired")
end)
actionRow(playerPage, "bike", function()
	fire("Bike")
	log("Bike fired")
end)
actionRow(playerPage, "rambulan", function()
	fire("Rambulan")
	log("Rambulan fired")
end)

section(playerPage, "state")
actionRow(playerPage, "dump client state", dumpState)
actionRow(playerPage, "dump career stats", function()
	local result = invoke("GetCareerStats")
	log("CareerStats -> " .. clip(show(result), 160))
end)
actionRow(playerPage, "refresh avatar", function()
	local result = invoke("RefreshAvatar")
	log("RefreshAvatar -> " .. clip(show(result), 90))
end)

-- ============================================================
-- admin tab
-- ============================================================

local admin = pages.admin
section(admin, "recon")
actionRow(admin, "request command list (fire)", function()
	fire("CommandList")
	log("CommandList fired · listening for server reply")
end)
inputRow(admin, "admin chat log", "test", function(v)
	fire("AdminChatLog", v)
	log("AdminChatLog -> " .. v)
end)

section(admin, "fire")
inputRow(admin, "admin command", "help", function(v)
	if v == "" then return end
	fire("AdminCommand", v)
	log("AdminCommand -> " .. v)
end)
pairRow(admin, "admin action (cmd, arg)", "", "", "command", "arg", function(c, a)
	if c == "" then return end
	fire("AdminAction", c, a)
	log("AdminAction -> " .. c .. " / " .. a)
end)
pairRow(admin, "set rank (target, rank)", "", "", "player", "rank", function(t, r)
	if t == "" or r == "" then
		log("set rank: need target and rank")
		return
	end
	fire("SetRank", t, r)
	log("SetRank -> " .. t .. " = " .. r)
end)

section(admin, "social")
actionRow(admin, "call cops", function()
	fire("CallCops")
	log("CallCops fired")
end)
actionRow(admin, "phone message test", function()
	fire("PhoneMessage", "fsociety test")
	log("PhoneMessage fired")
end)

-- ============================================================
-- intel tab
-- ============================================================

local intel = pages.intel
section(intel, "remote surface")
actionRow(intel, "scan remotes", scanRemotes)
actionRow(intel, "probe all remotes (nil args — may kick)", probeAll)

section(intel, "heartbeat spoof")
toggleRow(intel, "camera anchor (2 hz spoof)", "cam", function(on)
	if on then
		runLoop("cam", cameraTick, "cam_rate", 0.5)
	end
end)
inputRow(intel, "camera rate (s)", S.cam_rate, function(v)
	S.cam_rate = math.clamp(tonumber(v) or 0.5, 0.2, 2)
	log("camera rate = " .. S.cam_rate)
end)
inputRow(intel, "clientstate string", "Alive", function(v)
	if v == "" then return end
	fire("ClientState", v)
	log("ClientState -> " .. v)
end)
actionRow(intel, "memory report (template)", function()
	fire("MemoryReport", { C = {}, D = "Computer", I = 120770, O = true, Q = 10, T = 3719 })
	log("MemoryReport fired")
end)

section(intel, "settings")
pairRow(intel, "setsetting (key, value)", "", "", "key", "value", function(k, v)
	if k == "" then return end
	local parsed = tonumber(v)
	if parsed == nil then
		if v == "true" then
			parsed = true
		elseif v == "false" then
			parsed = false
		else
			parsed = v
		end
	end
	fire("SetSetting", k, parsed)
	log("SetSetting " .. k .. " = " .. tostring(parsed))
end)
actionRow(intel, "report alert (self test)", function()
	fire("ReportAlert")
	log("ReportAlert fired")
end)
actionRow(intel, "hint seen (self test)", function()
	fire("HintSeen", "Recovering")
	log("HintSeen fired")
end)
actionRow(intel, "report device", function()
	fire("ReportDevice", {
		Device = "PC",
		Memory = 120770,
		Quality = 10,
		Threads = 3719,
	})
	log("ReportDevice fired")
end)

-- ============================================================
-- boot
-- ============================================================

local function tap(key, label)
	local r = remote(key)
	if r and (r:IsA("RemoteEvent") or r:IsA("UnreliableRemoteEvent")) then
		r.OnClientEvent:Connect(function(...)
			log(label .. " recv: " .. clip(show({ ... }), 160))
		end)
	end
end
tap("CommandList", "CommandList")
tap("AdminChatLog", "AdminChatLog")

selectTab("combat")

task.spawn(function()
	task.wait(1)
	local resolved = 0
	local total = 0
	for k in pairs(PATHS) do
		total = total + 1
		if remote(k) then
			resolved = resolved + 1
		end
	end
	log(string.format("remotes resolved %d/%d", resolved, total))
	log("player: " .. LP.Name .. " · place " .. game.PlaceId)
end)

log("room open · table set · RightShift hides menu")
log("hit aura -> probe radius first · damage field is a guess, walk it up")
log("stage 3/3 menu live")



