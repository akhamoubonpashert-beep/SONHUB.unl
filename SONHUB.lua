--[[
    ==================================================
                       SON HUB                        
             [ BROOKHAVEN FUN EDITION ]            
             Developed by Son (Official)       
    ==================================================
--]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer

-- สถานะการทำงานของฟังก์ชันเกรียนแบบขำๆ
local isFlingEnabled = false
local isSpamEnabled = false

-- 1. สร้างระบบ ScreenGui หลัก
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SonHub_Brookhaven"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

-- 2. สร้างหน้าต่างเมนูหลักดีไซน์พรีเมียม (Main Frame)
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 240, 0, 220)
mainFrame.Position = UDim2.new(0.05, 0, 0.3, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 12)
frameCorner.Parent = mainFrame

local frameStroke = Instance.new("UIStroke")
frameStroke.Color = Color3.fromRGB(255, 215, 0) -- ขอบทองนีออนเสริมความหล่อ
frameStroke.Thickness = 1.5
frameStroke.Parent = mainFrame

-- 3. หัวข้อชื่อค่าย SON HUB
local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Size = UDim2.new(1, 0, 0, 40)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "⚡ SON HUB [BROOKHAVEN]"
titleLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
titleLabel.TextSize = 14
titleLabel.Font = Enum.Font.RobotoMono
titleLabel.Parent = mainFrame

-- ฟังก์ชันสร้างปุ่มกด
local function createButton(name, text, yPosition)
	local button = Instance.new("TextButton")
	button.Name = name
	button.Size = UDim2.new(0, 200, 0, 40)
	button.Position = UDim2.new(0.5, -100, 0, yPosition)
	button.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
	button.BorderSizePixel = 0
	button.TextColor3 = Color3.fromRGB(255, 255, 255)
	button.TextSize = 14
	button.Font = Enum.Font.SourceSansBold
	button.Text = text
	button.Parent = mainFrame
	
	local buttonCorner = Instance.new("UICorner")
	buttonCorner.CornerRadius = UDim.new(0, 8)
	buttonCorner.Parent = button
	
	return button
end

-- 4. สร้างปุ่มกด 3 ฟังก์ชันเกรียนแบบตลก
local flingButton = createButton("FlingButton", "ตัวหมุนชนกระเด็น: ปิด", 45)
local tpButton = createButton("TpButton", "สุ่มวาร์ปไปกวนคน: กดเพื่อรัน", 95)
local spamButton = createButton("SpamButton", "พิมพ์คำตลกอัตโนมัติ: ปิด", 145)

-- ==========================================
-- [ระบบที่ 1: ตัวหมุนชนกระเด็น (Fun Fling)]
-- ==========================================
-- ระบบนี้จะทำให้ตัวละครหมุนด้วยความเร็วสูงในฝั่ง Client เมื่อเราเดินไปชนคนอื่น จะทำให้ตัวเขากระเด็นแบบฟิสิกส์ตลกๆ
RunService.Heartbeat:Connect(function()
	if isFlingEnabled and player.Character then
		local rootPart = player.Character:FindFirstChild("HumanoidRootPart")
		if rootPart then
			-- หมุนแกน AngularVelocity แบบปลอดภัยเพื่อเพิ่มแรงปะทะขำๆ
			rootPart.Velocity = Vector3.new(99, 99, 99)
			rootPart.RotVelocity = Vector3.new(0, 9999, 0)
		end
	end
end)

flingButton.MouseButton1Click:Connect(function()
	isFlingEnabled = not isFlingEnabled
	if isFlingEnabled then
		flingButton.Text = "ตัวหมุนชนกระเด็น: เปิด"
		flingButton.BackgroundColor3 = Color3.fromRGB(40, 180, 100)
	else
		flingButton.Text = "ตัวหมุนชนกระเด็น: ปิด"
		flingButton.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
	end
end)

-- ==========================================
-- [ระบบที่ 2: สุ่มวาร์ปไปกวนคน (Random Teleport)]
-- ==========================================
-- กดแล้วจะสุ่มวาร์ปไปนั่งข้างๆ หรือยืนข้างๆ ผู้เล่นคนอื่นในเซิร์ฟเวอร์แบบสุ่ม สุ่มเสร็จแล้วจบในครั้งเดียว ไม่ค้างระบบ
tpButton.MouseButton1Click:Connect(function()
	local allPlayers = Players:GetPlayers()
	local targets = {}
	
	-- ค้นหาผู้เล่นคนอื่นที่ไม่ใช่ตัวเรา
	for _, p in ipairs(allPlayers) do
		if p ~= player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
			table.insert(targets, p)
		end
	end
	
	if #targets > 0 then
		local randomTarget = targets[math.random(1, #targets)]
		if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
			-- วาร์ปไปด้านหลังของผู้เล่นคนนั้นเล็กน้อยเพื่อความกวน
			player.Character.HumanoidRootPart.CFrame = randomTarget.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
		end
	end
end)

-- ==========================================
-- [ระบบที่ 3: พิมพ์คำตลกอัตโนมัติ (Funny Spam Chat)]
-- ==========================================
-- ระบบส่งข้อความกวนๆ แบบขำๆ เข้าช่องแชททุกๆ 4 วินาที ไม่ถี่เกินไปจนโดนเกมแบนแชท
task.spawn(function()
	local funnyPhrases = {
		"แอบมองเธออยู่นะจ๊ะ!",
		"จ๊ะเอ๋ ตัวเองทำอะไรอยู่เหรอ",
		"ระบบตรวจสอบพบคนน่ารักในบริเวณนี้",
		"SON HUB มาเสิร์ฟความฮาแล้วจ้า"
	}
	
	while true do
		task.wait(4)
		if isSpamEnabled then
			local randomText = funnyPhrases[math.random(1, #funnyPhrases)]
			-- ใช้ระบบส่งข้อมูลแชทมาตรฐานของ Roblox
			local chatEvents = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
			if chatEvents then
				local sayMessage = chatEvents:FindFirstChild("SayMessageRequest")
				if sayMessage then
					sayMessage:FireServer(randomText, "All")
				end
			end
		end
	end
end)

spamButton.MouseButton1Click:Connect(function()
	isSpamEnabled = not isSpamEnabled
	if isSpamEnabled then
		spamButton.Text = "พิมพ์คำตลกอัตโนมัติ: เปิด"
		spamButton.BackgroundColor3 = Color3.fromRGB(40, 180, 100)
	else
		spamButton.Text = "พิมพ์คำตลกอัตโนมัติ: ปิด"
		spamButton.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
	end
end)
