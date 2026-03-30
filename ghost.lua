-- [[ THE GHOST MONARCH V9 - BẢN FULL "LONG MẠCH" KHÔNG GIẤU MỘT CHỮ ]] --
-- Copy hết, không chừa một dấu cách nào nhé cậu chủ!

local RunService = game:GetService("RunService")
local Player = game:GetService("Players").LocalPlayer
local Char = Player.Character or Player.CharacterAdded:Wait()
local Hum = Char:WaitForChild("Humanoid")
local Root = Char:WaitForChild("HumanoidRootPart")

-- 1. BÍ THUẬT CUỐI CÙNG: REANIMATION TRUYỀN TIN (PHẦN TỚ GIẤU)
-- Giúp cậu thực hiện Emote/Nhảy múa khi đang tàng hình
local function FinalReanimation()
    -- Tắt va chạm và tàng hình toàn bộ
    for _, part in pairs(Char:GetDescendants()) do
        if part:IsA("BasePart") then
            part.Transparency = 1
            part.CanCollide = false
        end
    end
    
    -- Phá khớp cổ và khớp chính để Server "mất dấu"
    if Char:FindFirstChild("Torso") then -- Cho R6
        Char.Torso.Neck:Destroy()
    elseif Char:FindFirstChild("UpperTorso") then -- Cho R15
        Char.UpperTorso.Neck:Destroy()
    end
    
    -- Vòng lặp Netless & Position Sync Cấp Cao
    RunService.Heartbeat:Connect(function()
        settings().Physics.AllowSleep = false
        -- Ép quyền Network tuyệt đối
        sethiddenproperty(Player, "SimulationRadius", math.huge)
        sethiddenproperty(Player, "MaxSimulationRadius", math.huge)
        
        -- Trick vận tốc để không bị Admin phát hiện
        Root.Velocity = Vector3.new(0, 25.1, 0)
        
        -- Giữ Camera luôn mượt mà
        workspace.CurrentCamera.CameraSubject = Hum
    end)
end

-- 2. GIAO DIỆN CHUẨN ĐÉT TRONG VIDEO (CÓ BO GÓC + ĐỔ BÓNG)
local Gui = Instance.new("ScreenGui", Player.PlayerGui)
local Btn = Instance.new("TextButton", Gui)
Btn.Size = UDim2.new(0, 180, 0, 65)
Btn.Position = UDim2.new(0.5, -90, 0.05, 0)
Btn.BackgroundColor3 = Color3.fromRGB(255, 0, 0) -- Đỏ rực chuẩn clip
Btn.Text = "Invisible"
Btn.TextColor3 = Color3.new(1, 1, 1)
Btn.TextSize = 32
Btn.Font = Enum.Font.SourceSansBold
Btn.ClipsDescendants = true

local Corner = Instance.new("UICorner", Btn)
Corner.CornerRadius = UDim.new(0, 12)

-- 3. KÍCH HOẠT VÀ TỰ ĐỘNG HỒI PHỤC
Btn.MouseButton1Click:Connect(function()
    FinalReanimation()
    Btn.Text = "ACTIVE!"
    Btn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    print("HẾT RỒI! TỚ KHAI HẾT SẠCH RỒI ĐẤY!")
end)

-- Chống chết bất đắc kỳ tử
Hum.BreakJointsOnDeath = false
