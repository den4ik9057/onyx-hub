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

	local lang = detectLang()
	local function T(k)
		return (LocalePack[lang] and LocalePack[lang][k]) or LocalePack.en[k] or k
	end

	local charset = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
	local rng = Random.new(os.time())
	local captchaData = {}
	for i = 1, 500 do
		local cChars, kChars = {}, { "ONYX_" }
		for _ = 1, 6 do
			table.insert(cChars, string.sub(charset, rng:NextInteger(1, #charset), rng:NextInteger(1, #charset)))
			table.insert(kChars, string.sub(charset, rng:NextInteger(1, #charset), rng:NextInteger(1, #charset)))
		end
		captchaData[table.concat(cChars)] = table.concat(kChars) .. "_" .. i
	end

	local currentCap, currentKey = next(captchaData)
	currentCap = currentCap or "ONYX12"
	currentKey = currentKey or "ONYX_DEMO_1"
	local winter = type(isWinter) == "function" and isWinter() or false

	local CaptchaFrame = Instance.new("Frame")
	CaptchaFrame.Size = UDim2.new(0, 320, 0, 220)
	CaptchaFrame.Position = UDim2.new(0.5, -160, 0.5, -110)
	CaptchaFrame.BackgroundColor3 = winter and Color3.fromRGB(28, 49, 73) or Color3.fromRGB(12, 12, 12)
	CaptchaFrame.BorderSizePixel = 0
	CaptchaFrame.ZIndex = 10
	CaptchaFrame.Parent = screenGui
	Instance.new("UICorner", CaptchaFrame).CornerRadius = UDim.new(0, 12)

	local CapTitle = Instance.new("TextLabel")
	CapTitle.Size = UDim2.new(1, 0, 0, 40)
	CapTitle.Text = winter and T("winter_cap_title") or T("cap_title")
	CapTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
	CapTitle.Font = Enum.Font.GothamBold
	CapTitle.TextSize = 14
	CapTitle.BackgroundTransparency = 1
	CapTitle.Parent = CaptchaFrame

	local DisplayCap = Instance.new("TextLabel")
	DisplayCap.Size = UDim2.new(1, 0, 0, 40)
	DisplayCap.Position = UDim2.new(0, 0, 0, 40)
	DisplayCap.Text = T("captcha_prefix") .. currentCap
	DisplayCap.TextColor3 = Color3.fromRGB(0, 255, 180)
	DisplayCap.Font = Enum.Font.Code
	DisplayCap.TextSize = 22
	DisplayCap.BackgroundTransparency = 1
	DisplayCap.Parent = CaptchaFrame

	local function makeBox(placeholder, y)
		local box = Instance.new("TextBox")
		box.Size = UDim2.new(0, 260, 0, 35)
		box.Position = UDim2.new(0.5, -130, 0, y)
		box.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
		box.PlaceholderText = placeholder
		box.Text = ""
		box.ClearTextOnFocus = false
		box.TextColor3 = Color3.fromRGB(255, 255, 255)
		box.Font = Enum.Font.GothamMedium
		box.TextSize = 14
		box.Parent = CaptchaFrame
		Instance.new("UICorner", box).CornerRadius = UDim.new(0, 6)
		return box
	end

	local Input1 = makeBox(T("enter_captcha"), 90)
	local Input2 = makeBox(T("paste_key"), 135)

	local Status = Instance.new("TextLabel")
	Status.Size = UDim2.new(1, 0, 0, 20)
	Status.Position = UDim2.new(0, 0, 0, 180)
	Status.Text = T("verify_prompt")
	Status.TextColor3 = Color3.fromRGB(200, 220, 235)
	Status.BackgroundTransparency = 1
	Status.Font = Enum.Font.Gotham
	Status.TextSize = 11
	Status.Parent = CaptchaFrame

	local WelcomeFrame = Instance.new("CanvasGroup")
	WelcomeFrame.Size = UDim2.new(0, 320, 0, 160)
	WelcomeFrame.Position = UDim2.new(0.5, -160, 0.5, -80)
	WelcomeFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
	WelcomeFrame.GroupTransparency = 1
	WelcomeFrame.Visible = false
	WelcomeFrame.ZIndex = 10
	WelcomeFrame.Parent = screenGui
	Instance.new("UICorner", WelcomeFrame).CornerRadius = UDim.new(0, 15)

	local WelText = Instance.new("TextLabel")
	WelText.Size = UDim2.new(1, -20, 0, 30)
	WelText.Position = UDim2.new(0, 10, 0, 28)
	WelText.Text = T("welcome") .. LocalPlayer.DisplayName
	WelText.TextColor3 = Color3.fromRGB(255, 255, 255)
	WelText.Font = Enum.Font.GothamBold
	WelText.TextSize = 18
	WelText.BackgroundTransparency = 1
	WelText.Parent = WelcomeFrame

	local StatusText = Instance.new("TextLabel")
	StatusText.Size = UDim2.new(1, -20, 0, 20)
	StatusText.Position = UDim2.new(0, 10, 0, 58)
	StatusText.Text = T("initializing")
	StatusText.TextColor3 = Color3.fromRGB(185, 210, 230)
	StatusText.Font = Enum.Font.Gotham
	StatusText.TextSize = 13
	StatusText.BackgroundTransparency = 1
	StatusText.Parent = WelcomeFrame

	local BarBack = Instance.new("Frame")
	BarBack.Size = UDim2.new(1, -40, 0, 4)
	BarBack.Position = UDim2.new(0, 20, 1, -30)
	BarBack.BackgroundColor3 = Color3.fromRGB(45, 65, 85)
	BarBack.BorderSizePixel = 0
	BarBack.Parent = WelcomeFrame

	local BarFill = Instance.new("Frame")
	BarFill.Size = UDim2.new(0, 0, 1, 0)
	BarFill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	BarFill.BorderSizePixel = 0
	BarFill.Parent = BarBack

	local busy, copied = false, false

	local function finish()
		if busy then return end
		busy = true
		if CaptchaFrame.Parent then CaptchaFrame:Destroy() end
		WelcomeFrame.Visible = true
		TweenService:Create(WelcomeFrame, TweenInfo.new(0.5), { GroupTransparency = 0 }):Play()
		task.wait(0.35)
		local t = TweenService:Create(BarFill, TweenInfo.new(1.5, Enum.EasingStyle.Quart), { Size = UDim2.new(1, 0, 1, 0) })
		t:Play()
		t.Completed:Wait()
		StatusText.Text = T("authorized")
		task.wait(0.3)
		WelcomeFrame:Destroy()
		mainCanvas.Visible = true
		TweenService:Create(mainCanvas, TweenInfo.new(0.5), { GroupTransparency = 0 }):Play()
		if onDone then onDone() end
	end

	Input1:GetPropertyChangedSignal("Text"):Connect(function()
		if Input1.Text == currentCap and not copied then
			copied = true
			safeClipboard(currentKey)
			Status.Text = T("key_copied")
			Status.TextColor3 = Color3.fromRGB(255, 240, 120)
		end
	end)

	Input2:GetPropertyChangedSignal("Text"):Connect(function()
		if Input2.Text == currentKey then
			Status.Text = T("success")
			Status.TextColor3 = Color3.fromRGB(120, 255, 180)
			task.delay(0.2, finish)
		end
	end)
end

return CaptchaModule
