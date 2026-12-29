local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local LocalizationService = game:GetService("LocalizationService")

local LocalPlayer = Players.LocalPlayer
local CaptchaModule = {}

local LocalePack = {
	en = {
		cap_title = "SYSTEM VERIFICATION",
		winter_cap_title = "❄  WINTER VERIFICATION  ❄",
		captcha_prefix = "CAPTCHA: ",
		enter_captcha = "Enter Captcha...",
		paste_key = "Paste Key...",
		verify_prompt = "Verify to continue",
		key_copied = "Key copied! Paste it below.",
		success = "SUCCESS!",
		welcome = "Welcome, ",
		initializing = "System Initializing...",
		authorized = "Authorized!",
	},
	ru = {
		cap_title = "ПРОВЕРКА СИСТЕМЫ",
		winter_cap_title = "❄  ЗИМНЯЯ ПРОВЕРКА  ❄",
		captcha_prefix = "КАПЧА: ",
		enter_captcha = "Введите капчу...",
		paste_key = "Вставьте ключ...",
		verify_prompt = "Пройдите проверку",
		key_copied = "Ключ скопирован! Вставьте ниже.",
		success = "УСПЕШНО!",
		welcome = "Добро пожаловать, ",
		initializing = "Запуск системы...",
		authorized = "Доступ разрешён!",
	},
	uk = {
		cap_title = "ПЕРЕВІРКА СИСТЕМИ",
		winter_cap_title = "❄  ЗИМОВА ПЕРЕВІРКА  ❄",
		captcha_prefix = "КАПЧА: ",
		enter_captcha = "Введіть капчу...",
		paste_key = "Вставте ключ...",
		verify_prompt = "Пройдіть перевірку",
		key_copied = "Ключ скопійовано! Вставте нижче.",
		success = "УСПІШНО!",
		welcome = "Вітаємо, ",
		initializing = "Запуск системи...",
		authorized = "Доступ надано!",
	},
}

local function detectLang()
	local raw = ""
	pcall(function()
		raw = LocalizationService.RobloxLocaleId
	end)
	raw = string.lower(tostring(raw))
	if string.sub(raw, 1, 2) == "ru" then return "ru" end
	if string.sub(raw, 1, 2) == "uk" then return "uk" end
	return "en"
end

local function safeClipboard(text)
	pcall(function()
		if setclipboard then setclipboard(text) end
	end)
end

local function normalizeInput(s)
	s = tostring(s or "")
	s = string.gsub(s, "%s+", "")
	return string.upper(s)
end

local function generateCaptcha()
	local charset = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"
	local uid = (LocalPlayer and LocalPlayer.UserId) or 0
	local seed = (math.floor(os.clock() * 1e6) + uid * 97) % 2147483647
	local rng = Random.new(seed)
	local chars = {}
	for i = 1, 6 do
		local idx = rng:NextInteger(1, #charset)
		chars[i] = string.sub(charset, idx, idx)
	end
	local code = string.sub(table.concat(chars), 1, 6)
	return code, "ONYX_" .. code
end

local function loadUserAvatar(imageLabel, userId)
	if not imageLabel or not userId or userId <= 0 then
		return
	end
	local idStr = tostring(userId)
	local headShot = "rbxthumb://type=AvatarHeadShot&id=" .. idStr .. "&w=150&h=150"
	local bustShot = "rbxthumb://type=AvatarBust&id=" .. idStr .. "&w=150&h=150"
	local fullShot = "rbxthumb://type=Avatar&id=" .. idStr .. "&w=150&h=150"

	imageLabel.Image = headShot

	task.spawn(function()
		local ok, content = pcall(function()
			return Players:GetUserThumbnailAsync(
				userId,
				Enum.ThumbnailType.HeadShot,
				Enum.ThumbnailSize.Size150x150
			)
		end)
		if ok and type(content) == "string" and content ~= "" and imageLabel and imageLabel.Parent then
			imageLabel.Image = content
			return
		end

		task.wait(1.2)
		if imageLabel and imageLabel.Parent and not imageLabel.IsLoaded then
			imageLabel.Image = bustShot
		end

		task.wait(1.2)
		if imageLabel and imageLabel.Parent and not imageLabel.IsLoaded then
			imageLabel.Image = fullShot
		end
	end)
end

local function applyWinterFrameStyle(frame, flakeCount)
	frame.BackgroundColor3 = Color3.fromRGB(10, 24, 44)
	frame.BorderSizePixel = 0
	frame.ClipsDescendants = true

	local corner = frame:FindFirstChildOfClass("UICorner") or Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 16)
	corner.Parent = frame

	local grad = frame:FindFirstChild("WinterBG") or Instance.new("UIGradient")
	grad.Name = "WinterBG"
	grad.Rotation = 90
	grad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(14, 38, 68)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(7, 17, 33)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(3, 8, 18)),
	})
	grad.Parent = frame

	local stroke = frame:FindFirstChild("WinterBorder") or Instance.new("UIStroke")
	stroke.Name = "WinterBorder"
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Thickness = 2.5
	stroke.Color = Color3.fromRGB(65, 190, 255)
	stroke.Parent = frame

	local oldSnow = frame:FindFirstChild("SnowLayer")
	if oldSnow then oldSnow:Destroy() end

	local snow = Instance.new("Frame")
	snow.Name = "SnowLayer"
	snow.Size = UDim2.fromScale(1, 1)
	snow.BackgroundTransparency = 1
	snow.Active = false
	snow.ZIndex = frame.ZIndex + 1
	snow.Parent = frame

	local rng = Random.new((math.floor(os.clock() * 1e5) + flakeCount * 31) % 2147483647)
	local flakes = {}
	for i = 1, flakeCount do
		local sz = rng:NextNumber(2, 5)
		local p = Instance.new("Frame")
		p.Size = UDim2.fromOffset(sz, sz)
		p.Position = UDim2.fromScale(rng:NextNumber(), rng:NextNumber())
		p.BackgroundColor3 = Color3.fromRGB(235, 248, 255)
		p.BackgroundTransparency = rng:NextNumber(0.15, 0.55)
		p.BorderSizePixel = 0
		p.Active = false
		p.ZIndex = snow.ZIndex
		p.Parent = snow
		Instance.new("UICorner", p).CornerRadius = UDim.new(1, 0)
		table.insert(flakes, {
			Obj = p,
			X = p.Position.X.Scale,
			Y = p.Position.Y.Scale,
			Speed = rng:NextNumber(0.05, 0.14),
			Phase = rng:NextNumber(0, math.pi * 2),
		})
	end

	task.spawn(function()
		while frame.Parent and snow.Parent do
			local t = os.clock()
			for _, fl in ipairs(flakes) do
				fl.Y += fl.Speed * 0.03
				if fl.Y > 1.06 then
					fl.Y = -0.05
					fl.X = math.random()
				end
				fl.Obj.Position = UDim2.fromScale(fl.X + math.sin(t * 1.4 + fl.Phase) * 0.012, fl.Y)
			end
			task.wait(0.03)
		end
	end)
end

local function createBackdropGui(parent, winter)
	local old = parent:FindFirstChild("ONYX_BackdropGui")
	if old then old:Destroy() end

	local gui = Instance.new("ScreenGui")
	gui.Name = "ONYX_BackdropGui"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 50
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	gui.Parent = parent

	local dim = Instance.new("Frame")
	dim.Size = UDim2.fromScale(1, 1)
	dim.BackgroundColor3 = winter and Color3.fromRGB(3, 9, 18) or Color3.fromRGB(0, 0, 0)
	dim.BackgroundTransparency = 1
	dim.BorderSizePixel = 0
	dim.Active = true
	dim.Parent = gui

	TweenService:Create(dim, TweenInfo.new(0.35, Enum.EasingStyle.Quad), {
		BackgroundTransparency = winter and 0.35 or 0.5,
	}):Play()

	return gui, dim
end

function CaptchaModule.Run(opts)
	opts = opts or {}
	local screenGui = opts.ScreenGui
	local mainCanvas = opts.MainCanvas
	local isWinter = opts.IsWinter
	local onDone = opts.OnDone

	if not screenGui or not mainCanvas then
		if onDone then onDone() end
		return
	end

	for _, name in ipairs({ "ONYX_CaptchaFrame", "ONYX_WelcomeFrame" }) do
		local old = screenGui:FindFirstChild(name)
		if old then old:Destroy() end
	end

	local lang = detectLang()
	local function T(k)
		return (LocalePack[lang] and LocalePack[lang][k]) or LocalePack.en[k] or k
	end

	local currentCap, currentKey = generateCaptcha()
	local winter = type(isWinter) == "function" and isWinter() or false

	local backdropParent = screenGui.Parent or game:GetService("CoreGui")
	local BackdropGui, BackdropDim = createBackdropGui(backdropParent, winter)

	local CaptchaFrame = Instance.new("Frame")
	CaptchaFrame.Name = "ONYX_CaptchaFrame"
	CaptchaFrame.Size = UDim2.new(0, 360, 0, 244)
	CaptchaFrame.Position = UDim2.new(0.5, -180, 0.5, -122)
	CaptchaFrame.BackgroundColor3 = Color3.fromRGB(10, 14, 20)
	CaptchaFrame.BorderSizePixel = 0
	CaptchaFrame.ZIndex = 10
	CaptchaFrame.Parent = screenGui
	Instance.new("UICorner", CaptchaFrame).CornerRadius = UDim.new(0, 14)

	local CapTitle = Instance.new("TextLabel")
	CapTitle.Size = UDim2.new(1, -24, 0, 38)
	CapTitle.Position = UDim2.new(0, 12, 0, 10)
	CapTitle.Text = winter and T("winter_cap_title") or T("cap_title")
	CapTitle.TextColor3 = Color3.fromRGB(240, 250, 255)
	CapTitle.Font = Enum.Font.GothamBold
	CapTitle.TextSize = 15
	CapTitle.BackgroundTransparency = 1
	CapTitle.ZIndex = 14
	CapTitle.Parent = CaptchaFrame

	local DisplayCap = Instance.new("TextLabel")
	DisplayCap.Size = UDim2.new(1, -24, 0, 40)
	DisplayCap.Position = UDim2.new(0, 12, 0, 48)
	DisplayCap.Text = T("captcha_prefix") .. currentCap
	DisplayCap.TextColor3 = winter and Color3.fromRGB(175, 235, 255) or Color3.fromRGB(0, 255, 180)
	DisplayCap.Font = Enum.Font.Code
	DisplayCap.TextSize = 24
	DisplayCap.TextScaled = false
	DisplayCap.TextXAlignment = Enum.TextXAlignment.Center
	DisplayCap.BackgroundTransparency = 1
	DisplayCap.ZIndex = 14
	DisplayCap.Parent = CaptchaFrame

	local function makeBox(placeholder, y)
		local box = Instance.new("TextBox")
		box.Size = UDim2.new(1, -48, 0, 40)
		box.Position = UDim2.new(0, 24, 0, y)
		box.BackgroundColor3 = winter and Color3.fromRGB(235, 246, 255) or Color3.fromRGB(20, 20, 20)
		box.PlaceholderText = placeholder
		box.PlaceholderColor3 = winter and Color3.fromRGB(115, 142, 170) or Color3.fromRGB(140, 140, 140)
		box.Text = ""
		box.ClearTextOnFocus = false
		box.TextColor3 = winter and Color3.fromRGB(18, 40, 68) or Color3.fromRGB(255, 255, 255)
		box.Font = Enum.Font.GothamBold
		box.TextSize = 15
		box.ZIndex = 14
		box.Parent = CaptchaFrame
		Instance.new("UICorner", box).CornerRadius = UDim.new(0, 8)
		return box
	end

	local Input1 = makeBox(T("enter_captcha"), 100)
	local Input2 = makeBox(T("paste_key"), 148)

	local Status = Instance.new("TextLabel")
	Status.Size = UDim2.new(1, -24, 0, 24)
	Status.Position = UDim2.new(0, 12, 0, 198)
	Status.Text = T("verify_prompt")
	Status.TextColor3 = Color3.fromRGB(185, 212, 235)
	Status.BackgroundTransparency = 1
	Status.Font = Enum.Font.Gotham
	Status.TextSize = 12
	Status.ZIndex = 14
	Status.Parent = CaptchaFrame

	if winter then
		applyWinterFrameStyle(CaptchaFrame, 28)
	end

	local WelcomeFrame = Instance.new("Frame")
	WelcomeFrame.Name = "ONYX_WelcomeFrame"
	WelcomeFrame.Size = UDim2.new(0, 340, 0, 160)
	WelcomeFrame.Position = UDim2.new(0.5, -170, 0.5, -80)
	WelcomeFrame.BackgroundColor3 = Color3.fromRGB(8, 14, 24)
	WelcomeFrame.BackgroundTransparency = 1
	WelcomeFrame.Visible = false
	WelcomeFrame.ZIndex = 15
	WelcomeFrame.Parent = screenGui
	Instance.new("UICorner", WelcomeFrame).CornerRadius = UDim.new(0, 15)

	local AvatarHolder = Instance.new("Frame")
	AvatarHolder.Name = "AvatarHolder"
	AvatarHolder.Size = UDim2.fromOffset(68, 68)
	AvatarHolder.Position = UDim2.new(0, 18, 0, 22)
	AvatarHolder.BackgroundColor3 = Color3.fromRGB(32, 66, 106)
	AvatarHolder.BorderSizePixel = 0
	AvatarHolder.ClipsDescendants = true
	AvatarHolder.ZIndex = 18
	AvatarHolder.Parent = WelcomeFrame
	Instance.new("UICorner", AvatarHolder).CornerRadius = UDim.new(1, 0)

	local AvatarStroke = Instance.new("UIStroke")
	AvatarStroke.Color = Color3.fromRGB(115, 215, 255)
	AvatarStroke.Thickness = 2
	AvatarStroke.Parent = AvatarHolder

	local AvatarImage = Instance.new("ImageLabel")
	AvatarImage.Name = "AvatarImage"
	AvatarImage.Size = UDim2.fromScale(1, 1)
	AvatarImage.BackgroundColor3 = Color3.fromRGB(24, 48, 78)
	AvatarImage.BackgroundTransparency = 0
	AvatarImage.BorderSizePixel = 0
	AvatarImage.ScaleType = Enum.ScaleType.Crop
	AvatarImage.ZIndex = 19
	AvatarImage.Parent = AvatarHolder
	Instance.new("UICorner", AvatarImage).CornerRadius = UDim.new(1, 0)
	loadUserAvatar(AvatarImage, LocalPlayer and LocalPlayer.UserId)

	local WelText = Instance.new("TextLabel")
	WelText.Size = UDim2.new(1, -108, 0, 30)
	WelText.Position = UDim2.new(0, 96, 0, 26)
	WelText.Text = T("welcome") .. (LocalPlayer and LocalPlayer.DisplayName or "Player")
	WelText.TextColor3 = Color3.fromRGB(255, 255, 255)
	WelText.TextTransparency = 1
	WelText.TextXAlignment = Enum.TextXAlignment.Left
	WelText.TextTruncate = Enum.TextTruncate.AtEnd
	WelText.Font = Enum.Font.GothamBold
	WelText.TextSize = 17
	WelText.BackgroundTransparency = 1
	WelText.ZIndex = 18
	WelText.Parent = WelcomeFrame

	local StatusText = Instance.new("TextLabel")
	StatusText.Size = UDim2.new(1, -108, 0, 22)
	StatusText.Position = UDim2.new(0, 96, 0, 58)
	StatusText.Text = T("initializing")
	StatusText.TextColor3 = Color3.fromRGB(185, 210, 230)
	StatusText.TextTransparency = 1
	StatusText.TextXAlignment = Enum.TextXAlignment.Left
	StatusText.Font = Enum.Font.Gotham
	StatusText.TextSize = 13
	StatusText.BackgroundTransparency = 1
	StatusText.ZIndex = 18
	StatusText.Parent = WelcomeFrame

	local BarBack = Instance.new("Frame")
	BarBack.Size = UDim2.new(1, -40, 0, 4)
	BarBack.Position = UDim2.new(0, 20, 1, -30)
	BarBack.BackgroundColor3 = Color3.fromRGB(45, 65, 85)
	BarBack.BackgroundTransparency = 1
	BarBack.BorderSizePixel = 0
	BarBack.ZIndex = 18
	BarBack.Parent = WelcomeFrame

	local BarFill = Instance.new("Frame")
	BarFill.Size = UDim2.new(0, 0, 1, 0)
	BarFill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	BarFill.BorderSizePixel = 0
	BarFill.ZIndex = 19
	BarFill.Parent = BarBack

	if winter then
		applyWinterFrameStyle(WelcomeFrame, 16)
	end

	-- Поднимаем DisplayOrder основного GUI выше затемнения, чтобы окна оставались поверх него
	local prevDisplayOrder = screenGui.DisplayOrder
	screenGui.DisplayOrder = 60

	local busy, copied = false, false

	local function finish()
		if busy then return end
		busy = true
		if CaptchaFrame.Parent then CaptchaFrame:Destroy() end
		WelcomeFrame.Visible = true

		local info = TweenInfo.new(0.45)
		TweenService:Create(WelcomeFrame, info, { BackgroundTransparency = 0.08 }):Play()
		TweenService:Create(WelText, info, { TextTransparency = 0 }):Play()
		TweenService:Create(StatusText, info, { TextTransparency = 0 }):Play()
		TweenService:Create(BarBack, info, { BackgroundTransparency = 0 }):Play()

		task.wait(0.35)
		local t = TweenService:Create(BarFill, TweenInfo.new(1.5, Enum.EasingStyle.Quart), { Size = UDim2.new(1, 0, 1, 0) })
		t:Play()
		t.Completed:Wait()
		StatusText.Text = T("authorized")
		task.wait(0.3)

		if BackdropDim and BackdropDim.Parent then
			TweenService:Create(BackdropDim, TweenInfo.new(0.35, Enum.EasingStyle.Quad), { BackgroundTransparency = 1 }):Play()
		end
		WelcomeFrame:Destroy()
		screenGui.DisplayOrder = prevDisplayOrder
		task.delay(0.36, function()
			if BackdropGui and BackdropGui.Parent then
				BackdropGui:Destroy()
			end
		end)

		mainCanvas.Visible = true
		TweenService:Create(mainCanvas, TweenInfo.new(0.5), { GroupTransparency = 0 }):Play()
		if onDone then onDone() end
	end

	Input1:GetPropertyChangedSignal("Text"):Connect(function()
		if normalizeInput(Input1.Text) == currentCap and not copied then
			copied = true
			safeClipboard(currentKey)
			Status.Text = T("key_copied")
			Status.TextColor3 = Color3.fromRGB(255, 240, 120)
		end
	end)

	Input2:GetPropertyChangedSignal("Text"):Connect(function()
		if normalizeInput(Input2.Text) == currentKey then
			Status.Text = T("success")
			Status.TextColor3 = Color3.fromRGB(120, 255, 180)
			task.delay(0.2, finish)
		end
	end)
end

return CaptchaModule
