local Players = game:GetService("Players")
local LocalizationService = game:GetService("LocalizationService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

local isFrozen = false
local savedCFrame = nil

local translations = {
	["ru"] = { on = "Камера: ВКЛ (Обычная)", off = "Камера: ЗАКРЕПЛЕНА" },
	["uk"] = { on = "Камера: УВІМК (Звичайна)", off = "Камера: ЗАКРІПЛЕНА" },
	["en"] = { on = "Camera: ON (Normal)", off = "Camera: FROZEN" },
	["es"] = { on = "Cámara: ON (Normal)", off = "Cámara: FIJADA" },
	["pt"] = { on = "Câmera: ON (Normal)", off = "Câmera: FIXADA" },
	["de"] = { on = "Kamera: EIN (Normal)", off = "Kamera: FIXIERT" },
	["fr"] = { on = "Caméra: ON (Normale)", off = "Caméra: FIGÉE" },
	["tr"] = { on = "Kamera: AÇIK (Normal)", off = "Kamera: SABİTLENDİ" },
	["pl"] = { on = "Kamera: WŁ (Zwykła)", off = "Kamera: ZABLOKOWANA" },
	["it"] = { on = "Camera: ON (Normale)", off = "Camera: BLOCCATA" },
	["ar"] = { on = "الكاميرا: تشغيل (عادي)", off = "الكاميرا: مثبتة" },
	["zh"] = { on = "镜头：开启（正常）", off = "镜头：已固定" },
	["ja"] = { on = "カメラ：オン（通常）", off = "カメラ：固定済み" },
	["ko"] = { on = "카메라: 켜짐 (일반)", off = "카메라: 고정됨" },
	["vi"] = { on = "Camera: BẬT (Thường)", off = "Camera: ĐÃ CỐ ĐỊNH" },
	["id"] = { on = "Kamera: ON (Normal)", off = "Kamera: TERKUNCI" }
}

local rawLocale = (player.LocaleId ~= "" and player.LocaleId) or LocalizationService.RobloxLocaleId or "en-us"
local locale = string.sub(string.lower(rawLocale), 1, 2)
local lang = translations[locale] or translations["en"]

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "CameraFreezeGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(0, 160, 0, 45)
toggleButton.Position = UDim2.new(0.5, -80, 0.05, 0)
toggleButton.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleButton.Font = Enum.Font.GothamBold
toggleButton.TextSize = 14
toggleButton.Text = lang.on
toggleButton.Parent = screenGui

local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(0, 8)
uiCorner.Parent = toggleButton

local function fixShiftLockState()
	if UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
		UserInputService.MouseBehavior = Enum.MouseBehavior.Default
	end
	UserInputService.MouseIconEnabled = true
	if player.Character then
		local hum = player.Character:FindFirstChildOfClass("Humanoid")
		if hum and not hum.AutoRotate then
			hum.AutoRotate = true
		end
	end
end

RunService.RenderStepped:Connect(function()
	if isFrozen and savedCFrame then
		camera = workspace.CurrentCamera
		camera.CameraType = Enum.CameraType.Scriptable
		camera.CFrame = savedCFrame
		fixShiftLockState()
	end
end)

local function toggleCamera()
	isFrozen = not isFrozen
	camera = workspace.CurrentCamera
	
	if isFrozen then
		savedCFrame = camera.CFrame
		camera.CameraType = Enum.CameraType.Scriptable
		camera.CFrame = savedCFrame
		fixShiftLockState()
		
		toggleButton.Text = lang.off
		toggleButton.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
	else
		savedCFrame = nil
		camera.CameraType = Enum.CameraType.Custom
		if player.Character and player.Character:FindFirstChildOfClass("Humanoid") then
			camera.CameraSubject = player.Character:FindFirstChildOfClass("Humanoid")
		end
		fixShiftLockState()
		
		toggleButton.Text = lang.on
		toggleButton.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
	end
end

toggleButton.MouseButton1Click:Connect(toggleCamera)
