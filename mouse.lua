local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/jensonhirst/Orion/main/source')))()
local Window = OrionLib:MakeWindow({Name = "Made by melody_ywy :p (dc)", HidePremium = false, SaveConfig = true, ConfigFolder = "OrionTest"})

local Tab = Window:MakeTab({
	Name = "basic",
	Icon = "rbxassetid://80975915408480",
	PremiumOnly = false
})

local Section = Tab:AddSection({
	Name = "Searchables"
})


Tab:AddButton({
	Name = "Enable",
	Callback = function()
      		print("button pressed")local _w = game:GetService("Workspace")
local _t = {}

local function _f(p)
	if not p:IsA("ProximityPrompt") or (p.Name ~= "Search" and p.ActionText ~= "Search") or not p.Parent then return end
	local o = if p.Parent.Parent and p.Parent.Parent:IsA("Model") then p.Parent.Parent else p.Parent
	if _t[o] or o:FindFirstChild("SearchHighlight") then return end

	local h = Instance.new("Highlight")
	h.Name = "SearchHighlight"
	h.FillColor = Color3.fromRGB(255, 255, 255)
	h.OutlineColor = Color3.fromRGB(255, 255, 255)
	h.FillTransparency = 0.75
	h.OutlineTransparency = 0.4
	h.Adornee = o
	h.Parent = o

	local function _c()
		_t[o] = true
		if h and h.Parent then h:Destroy() end
	end

	p:GetPropertyChangedSignal("Enabled"):Connect(function()
		if not p.Enabled then _c() end
	end)

	p.AncestryChanged:Connect(function(_, n)
		if not n or not p:IsDescendantOf(_w) then _c() end
	end)
end

_w.DescendantAdded:Connect(_f)
for _, d in ipairs(_w:GetDescendants()) do _f(d) end

  	end    
})

local Section = Tab:AddSection({
	Name = "Keys"
})

Tab:AddButton({
	Name = "Enable",
	Callback = function()
      		print("button pressed")local folder = workspace:WaitForChild("DroppedKeys")

local function addHighlight(key)
	local hl = Instance.new("Highlight", key)
	hl.FillColor = Color3.fromRGB(255, 0, 255)
	hl.OutlineColor = Color3.fromRGB(255, 100, 255)
		hl.FillTransparency = 0.5
end

for _, v in pairs(folder:GetChildren()) do
	addHighlight(v)
end

folder.ChildAdded:Connect(addHighlight)

  	end    
})

local Section = Tab:AddSection({
	Name = "Mickey esp"
})

Tab:AddButton({
	Name = "Enable",
	Callback = function()
      		print("button pressed")local mob = workspace:FindFirstChild("Mickey", true)

if mob then
	local gui = Instance.new("BillboardGui", mob)
	gui.Size = UDim2.new(4, 0, 5.5, 0)
	gui.AlwaysOnTop = true

		local box = Instance.new("Frame", gui)
		box.Size = UDim2.new(1, 0, 1, 0)
		box.BackgroundTransparency = 1

	local stroke = Instance.new("UIStroke", box)
	stroke.Color = Color3.fromRGB(0, 255, 255)
	stroke.Thickness = 2

		local corner = Instance.new("UICorner", box)
		corner.CornerRadius = UDim.new(0, 12)
end

  	end    
})


local Tab = Window:MakeTab({
	Name = "Useful",
	Icon = "rbxassetid://108983238833239",
	PremiumOnly = false
})

local Section = Tab:AddSection({
	Name = "Useful"
})

Tab:AddButton({
	Name = "Inf jump",
	Callback = function()
      		print("button pressed")game:GetService("UserInputService").JumpRequest:Connect(function()
	local hum = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChildWhichIsA("Humanoid")
		if hum and hum.Health > 0 then
	hum:ChangeState(Enum.HumanoidStateType.Jumping)
		end
end)

  	end    
})


Tab:AddButton({
	Name = "Fullbright",
	Callback = function()
      		print("button pressed")local l=game:GetService("Lighting")local function f()l.Brightness=2 l.ClockTime=14 l.FogEnd=1e5 l.GlobalShadows=false l.OutdoorAmbient=Color3.new(.5,.5,.5)end f()l.Changed:Connect(f)

  	end    
})

local Section = Tab:AddSection({
	Name = "Noclip"
})

Tab:AddButton({
	Name = "Enable/disable",
	Callback = function()
      		print("button pressed")local p = game.Players.LocalPlayer
local rs = game:GetService("RunService")
		
if _G.NoclipConn then
	_G.NoclipConn:Disconnect()
	_G.NoclipConn = nil
	
	local c = p.Character
	if c then
		for _, v in pairs(c:GetDescendants()) do
			if v:IsA("BasePart") and (v.Name == "Torso" or v.Name == "UpperTorso" or v.Name == "LowerTorso" or v.Name == "Head" or v.Name == "HumanoidRootPart") then
				v.CanCollide = true
			end
		end
	end
else
	-- Noclip
	_G.NoclipConn = rs.Stepped:Connect(function()
		local c = p.Character
		if c then
			for _, v in pairs(c:GetDescendants()) do
				if v:IsA("BasePart") and v.CanCollide == true then
					v.CanCollide = false
				end
			end
		end
	end)
end

  	end    
})

local Section = Tab:AddSection({
	Name = "tp stop the engines"
})

Tab:AddButton({
	Name = "Tp",
	Callback = function()
      		print("button pressed")local p = game.Players.LocalPlayer
local root = p.Character and p.Character:FindFirstChild("HumanoidRootPart")

if root then
	for _, x in pairs(workspace:GetDescendants()) do
		if x:IsA("ProximityPrompt") and x.Enabled then
			local txt = string.lower((x.Name or "") .. " " .. (x.ActionText or "") .. " " .. (x.ObjectText or ""))
			
			if string.find(txt, "stop the engines") then
				local padre = x.Parent
				local cf = nil
				
				if padre:IsA("BasePart") then
					cf = padre.CFrame
				elseif padre:IsA("Attachment") then
					cf = padre.WorldCFrame
				elseif padre:IsA("Model") then
					cf = padre:GetPivot()
				end
				
				if cf then
					--  do not touch
					root.CFrame = cf * CFrame.new(0, 0, 2)
					root.AssemblyLinearVelocity = Vector3.zero
					break
				end
			end
		end
	end
end

  	end    
})

local Section = Tab:AddSection({
	Name = "Tp searchables/dropped keys"
})

Tab:AddButton({
	Name = "Toggle",
	Callback = function()
      		print("button pressed")local p = game.Players.LocalPlayer
local u = game:GetService("UserInputService")

local g = Instance.new("ScreenGui", p:WaitForChild("PlayerGui"))
g.ResetOnSpawn = false
g.Name = "s_btn"

local b = Instance.new("ImageButton")
b.Parent = g
b.Image = "rbxassetid://127019571580686"
b.Size = UDim2.new(0, 65, 0, 65)
b.BackgroundColor3 = Color3.fromRGB(35,35,35)
b.Position = UDim2.new(0.5, -32, 0.1, 0)
b.ScaleType = Enum.ScaleType.Fit

local r = Instance.new("UICorner", b)
r.CornerRadius = UDim.new(0,14)

local st = Instance.new("UIStroke")
st.Color = Color3.fromRGB(0, 220, 255)
st.Thickness = 3
st.Parent = b

local drag, dInput, dStart, sPos
local seMovio = false

b.InputBegan:Connect(function(inp)
	if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
		drag = true
		seMovio = false
		dStart = inp.Position
		sPos = b.Position
		inp.Changed:Connect(function()
			if inp.UserInputState == Enum.UserInputState.End then
				drag = false
			end
		end)
	end
end)

b.InputChanged:Connect(function(inp)
	if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
		dInput = inp
	end
end)

u.InputChanged:Connect(function(inp)
	if inp == dInput and drag then
		local dif = inp.Position - dStart
		if dif.Magnitude > 5 then
			seMovio = true
		end
		b.Position = UDim2.new(sPos.X.Scale, sPos.X.Offset + dif.X, sPos.Y.Scale, sPos.Y.Offset + dif.Y)
	end
end)

local esCeleste = true
local usados = {}

local function getLlave()
	local carpeta = workspace:FindFirstChild("DroppedKeys")
	if not carpeta then return nil end
	
	for _, k in pairs(carpeta:GetChildren()) do
		if k:IsDescendantOf(workspace) then
			if k:IsA("BasePart") then
				return k.CFrame
			elseif k:IsA("Model") then
				return k:GetPivot()
			else
				local pt = k:FindFirstChildWhichIsA("BasePart", true)
				if pt then return pt.CFrame end
			end
		end
	end
	return nil
end

local function tieneSearch(pr)
	local n = string.lower(pr.Name or "")
	local a = string.lower(pr.ActionText or "")
	local o = string.lower(pr.ObjectText or "")
	return string.find(n, "search") or string.find(a, "search") or string.find(o, "search")
end

local function getP()
	for _, x in pairs(workspace:GetDescendants()) do
		if x:IsA("ProximityPrompt") and tieneSearch(x) then
			if x.Enabled == true and x:IsDescendantOf(workspace) and not usados[x] then
				return x
			end
		end
	end
end

workspace.DescendantRemoving:Connect(function(obj)
	if obj:IsA("ProximityPrompt") then
		usados[obj] = true
	end
end)

b.MouseButton1Click:Connect(function()
	if seMovio then return end
	
	esCeleste = not esCeleste
	if esCeleste then
		st.Color = Color3.fromRGB(0, 220, 255)
	else
		st.Color = Color3.fromRGB(255, 0, 220)
	end

	local c = p.Character
	local root = c and c:FindFirstChild("HumanoidRootPart")
	local hum = c and c:FindFirstChildOfClass("Humanoid")
	if not root then return end

	-- DroppedKeys
	local cfLlave = getLlave()
	if cfLlave then
		if hum then hum.Sit = false end
		root.CFrame = cfLlave + Vector3.new(0, 2.5, 0)
		root.AssemblyLinearVelocity = Vector3.zero
		return
	end

	-- # DO NOT TOUCH
	local pr = getP()
	if pr and pr.Parent then
		local padre = pr.Parent
		local cf = nil
		
		if padre:IsA("BasePart") then
			cf = padre.CFrame
		elseif padre:IsA("Attachment") then
			cf = padre.WorldCFrame
		elseif padre:IsA("Model") then
			cf = padre:GetPivot()
		end

		if cf then
			if hum then hum.Sit = false end
			
			-- DO NOT TOUCH
			local dir = (root.Position - cf.Position) * Vector3.new(1, 0, 1)
			if dir.Magnitude < 0.1 then
				dir = Vector3.new(0, 0, 1)
			else
				dir = dir.Unit
			end
			
			local posFinal = cf.Position + (dir * 4) + Vector3.new(0, 1.5, 0)
			root.CFrame = CFrame.lookAt(posFinal, Vector3.new(cf.Position.X, posFinal.Y, cf.Position.Z))
			root.AssemblyLinearVelocity = Vector3.zero

			local con
			con = pr.Changed:Connect(function(prop)
				if prop == "Enabled" and pr.Enabled == false then
					usados[pr] = true
					con:Disconnect()
				end
			end)
		end
	end
end)

  	end    
})

OrionLib:Init()
