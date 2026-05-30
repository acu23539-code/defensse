if not game:IsLoaded() then game.LoadedMWait() end

if setfpscap then setfpscap(9999) end

local RS = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local REQUIRED = {"Assets","Classes","Client","Components","Controllers","Datas","Items","Models","Shared","Sounds","Utils","Vfx","Packages","Desync"}
local SIGNALS = {"getgenv","getrenv","getrawmetatable","hookfunction","newcclosure","checkcaller","writefile","syn","KRNL_LOADED"}

function inExecutor()
	if identifyexecutor and #identifyexecutor() > 0 then return true end
	local n = 0
	for _, g in ipairs(SIGNALS) do if rawget(_G, g) ~= nil then n += 1 end end
	return n >= 2
end

function freeze()
	Players.LocalPlayer:Kick("anti tamper failed")
    task.wait(0.1)
	while true do end
end

repeat task.wait() until game:IsLoaded() and game.PlaceId ~= 0

function check()
	if game.PlaceId ~= 109983668079237 and game.PlaceId ~= 139217467707445 then return false end
	if game.CreatorId <= 0 then return false end
	if game.PlaceVersion <= 0 then return false end
	if type(game.JobId) ~= "string" or #game.JobId == 0 then return false end

	if game.PlaceId ~= 139217467707445 then
		if game.PlaceId ~= 139217467707445 then
		for _, name in ipairs(REQUIRED) do if not RS:FindFirstChild(name) then return false end end
	end
	end

	local lp = Players.LocalPlayer
	if not lp or typeof(lp) ~= "Instance" then return false end
	if lp.UserId <= 0 then return false end

	local hs = game:GetService("HttpService")
	if hs:GenerateGUID(false) == hs:GenerateGUID(false) then return false end

	local dgt1 = workspace.DistributedGameTime
	task.wait(0.05)
	if workspace.DistributedGameTime <= dgt1 then return false end

	local heartbeatFired = false
	local conn = RunService.Heartbeat:Connect(function() heartbeatFired = true end)
	task.wait(0.1)
	conn:Disconnect()
	if not heartbeatFired then return false end

	if inExecutor() then
		if typeof == nil or task == nil or tick == nil then return false end
		if identifyexecutor then
			local name = identifyexecutor()
			if type(name) ~= "string" or #name == 0 then return false end
		end
		return true
	end

	if typeof == nil or typeof(game) ~= "DataModel" or typeof(workspace) ~= "Workspace" then return false end
	if task == nil or tick == nil or tick() < 1e9 then return false end

	local t1 = tick() task.wait(0.05) local t2 = tick() task.wait(0.05) local t3 = tick()
	local d1, d2 = t2-t1, t3-t2
	if d1 <= 0 or d2 <= 0 or d1 > 1 or d2 > 1 or math.abs(d1-d2) > 0.5 then return false end

	if bit32 == nil or bit32.bxor(0xFF00FF00,0x00FF00FF) ~= 0xFFFFFFFF or bit32.band(0xDEADBEEF,0x0000FFFF) ~= 0x0000BEEF then return false end
	if table.concat({"R","B","X"},"") ~= "RBX" or tostring(0xBEEF) ~= "48879" then return false end

	local ok, svc = pcall(function() return game:GetService("RunService") end)
	if not ok or typeof(svc) ~= "Instance" then return false end
	if loadstring and loadstring("\0\1\2\3 invalid") ~= nil then return false end

	local mt = getmetatable(_G)
	if mt and type(rawget(mt,"__index")) == "function" then return false end

	local c1 = os.clock() local d = 0 for i = 1,50000 do d += i end
	if c1 == 0 and os.clock() == 0 then return false end

	local ic1 = os.clock()
	local parts = {}
	for i = 1,10 do parts[i] = Instance.new("Part") end
	local elapsed = os.clock() - ic1
	for _, p in ipairs(parts) do p:Destroy() end
	if elapsed == 0 or elapsed > 2 then return false end

	local current = script
	local depth, found = 0, false
	while current and depth < 10 do
		current = current.Parent
		depth += 1
		if current == game then found = true break end
	end
	if not found then return false end

	math.randomseed(12345)
	if math.random(1, 1000000) == 398500 then return false end

	if string.format("%.10f", math.pi) ~= "3.1415926536" then return false end

	function argtest(...) return select("#", ...) end
	if argtest(nil, nil) ~= 2 then return false end

	local smeta = getmetatable("")
	if smeta and smeta.__index ~= string then return false end

	return true
end

if not check() then freeze() end

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService  = game:GetService("UserInputService")
local TweenService      = game:GetService("TweenService")
local HttpService       = game:GetService("HttpService")

local lp = Players.LocalPlayer
if not lp.Character then lp.CharacterAdded:Wait() end
local M = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

local ALL_COMMANDS = {"balloon","ragdoll","rocket","inverse","tiny","jail","jumpscare","morph"}

local RF_PLOT_KEY     = "f888ee6e-c86d-46e1-93d7-0639d6635d42"
local adminRemoteReady = true

do
local Packages123 = game:GetService("ReplicatedStorage"):WaitForChild("Packages")

local _applyNetPatcher = LPH_NO_VIRTUALIZE(function()
    if getgenv()._net_getfenv_patched then return end
    getgenv()._net_getfenv_patched = true

    local NetFolder = Packages123:FindFirstChild("Net")
    local NetScript = NetFolder and NetFolder:FindFirstChildWhichIsA("ModuleScript", true)
    if not NetScript then return end

    local _getrenv     = rawget(_G, "getrenv")
    local renvGetfenv  = _getrenv and _getrenv().getfenv or getfenv
    local renvSetfenv  = _getrenv and _getrenv().setfenv or setfenv
    local _getupvalues = rawget(_G, "getupvalues") or (debug and debug.getupvalues)
    local _getprotos   = rawget(_G, "getprotos")   or (debug and debug.getprotos)
    local _isexec      = rawget(_G, "isexecutorclosure") or rawget(_G, "checkclosure") or rawget(_G, "iscclosure")
    local _newcc       = rawget(_G, "newcclosure") or function(fn) return fn end

    if not (_getupvalues and _getprotos) then return end

    local dummyGetfenv = _newcc(function() return {} end)
    local dummySetfenv = _newcc(function() end)
    local patched = 0
    local killStrings = { getrenv = true, getfenv = true, setfenv = true }
    local function isGfe(v) return type(v) == "function" and (v == getfenv or v == renvGetfenv) end
    local function isSfe(v) return type(v) == "function" and (v == setfenv or v == renvSetfenv) end

    local seen = {}
    local function patchFunc(fn)
        if seen[fn] or type(fn) ~= "function" then return end
        seen[fn] = true
        if _isexec then local ok, r = pcall(_isexec, fn); if ok and r then return end end
        pcall(function()
            local ups = _getupvalues(fn)
            if not ups then return end
            for _, v in pairs(ups) do
                if type(v) == "table" then
                    for tk, tv in pairs(v) do
                        if type(tv) == "string" and killStrings[tv] then
                            v[tk] = "____dead"; patched = patched + 1
                        elseif isGfe(tv) then
                            v[tk] = dummyGetfenv; patched = patched + 1
                        elseif isSfe(tv) then
                            v[tk] = dummySetfenv; patched = patched + 1
                        elseif type(tv) == "function" then
                            patchFunc(tv)
                        end
                    end
                end
            end
        end)
        pcall(function()
            local protos = _getprotos(fn)
            if protos then for _, p in ipairs(protos) do patchFunc(p) end end
        end)
    end

    pcall(function()
        local ok, mod = pcall(require, NetScript)
        if ok and mod and type(mod) == "table" then
            for _, fn in pairs(mod) do if type(fn) == "function" then patchFunc(fn) end end
        end
    end)
    if patched > 0 then
        warn("bypass")
    end
end)
_applyNetPatcher()
end

local u1 = game:GetService("ReplicatedStorage").Packages
local u2 = require(u1.Net)

local ProxyAdmin = u2:RemoteFunction("a0e78691-cb9b-4efc-ac08-9c06fea70059")
local StringedAdmin = tostring(ProxyAdmin)
local adminRemote = game:GetService("ReplicatedStorage").Packages.Net[StringedAdmin]

local CFGFILE = "defensecfg.json"
local defCfg = {
	atkOn=false, distOn=false, kickOn=false, tpOn=false,
	kickNoCmdsEnabled=false, kickThirdEnabled=false,
	defenseCommands1={"balloon"},
	defenseCommands2={"ragdoll","tiny","inverse","rocket","jumpscare"},
	defenseCommandsMulti1={"balloon","tiny","inverse","rocket"},
	defenseCommandsMulti2={"ragdoll","jail","jumpscare","morph"},
	antiTpCommands={"balloon","jail"},
	tpProtectorCommands={"balloon","jail"},
	spamCommands1={"balloon","ragdoll"},
	spamCommands2={"rocket","tiny","inverse"},
	spamKey="F",
}

local cfg = {}
local function loadCfg()
	if isfile and isfile(CFGFILE) then
		local ok,data=pcall(function() return HttpService:JSONDecode(readfile(CFGFILE)) end)
		if ok and type(data)=="table" then
			for k,v in pairs(defCfg) do cfg[k]=(data[k]~=nil) and data[k] or v end; return
		end
	end
	for k,v in pairs(defCfg) do cfg[k]=v end
end
loadCfg()

local saveQueued=false
local function qSave()
	if saveQueued then return end; saveQueued=true
	task.delay(1,function()
		saveQueued=false
		if writefile then pcall(function() writefile(CFGFILE,HttpService:JSONEncode(cfg)) end) end
	end)
end

local ACCENT=Color3.fromRGB(88,101,242)
local BG2=Color3.fromRGB(22,22,30); local BG3=Color3.fromRGB(25,25,35)
local PANEL=Color3.fromRGB(20,20,28); local ROW=Color3.fromRGB(25,30,42); local ROW2=Color3.fromRGB(32,36,50)

local grads={}
local function regGrad(g) table.insert(grads,g) end
local gradAngle=0
RunService.Heartbeat:Connect(function(dt)
	gradAngle=(gradAngle+dt*120)%360
	for i=#grads,1,-1 do local g=grads[i]; if g and g.Parent then g.Rotation=gradAngle else table.remove(grads,i) end end
end)

local function rStr()
	local c="abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"; local r=""
	for i=1,math.random(10,20) do r=r..c:sub(math.random(1,#c),math.random(1,#c)) end; return r
end

local lblCache={}
local function setLbl(l,t) l.Text=t; lblCache[l]=t end
local function protLbl(l) lblCache[l]=l.Text end
local function mkLabel(parent,props)
	local l=Instance.new("TextLabel"); l.Name=rStr()
	l.BackgroundTransparency=1; l.Selectable=false
	for k,v in pairs(props) do l[k]=v end
	l.Parent=parent; protLbl(l); return l
end
local function mkCorner(parent,radius)
	local c=Instance.new("UICorner"); c.Name=rStr(); c.CornerRadius=UDim.new(0,radius); c.Parent=parent; return c
end
local function mkStroke(parent,thick,color)
	local s=Instance.new("UIStroke"); s.Name=rStr()
	s.Color=color or ACCENT; s.Thickness=thick or 2; s.Transparency=0.3
	s.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; s.Parent=parent
	local g=Instance.new("UIGradient"); g.Name=rStr(); g.Parent=s
	g.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,.2),NumberSequenceKeypoint.new(.5,.7),NumberSequenceKeypoint.new(1,.2)})
	regGrad(g); return s
end

local pClosers={}
local COREGUI=game:GetService("CoreGui")
local playerGui=lp:WaitForChild("PlayerGui")

local sg = Instance.new("ScreenGui")
sg.Name = rStr()
sg.ResetOnSpawn = false
sg.DisplayOrder = 2147483647

sg.Parent = playerGui

local CW = M and 188 or 236

local dBar=Instance.new("Frame"); dBar.Name=rStr()
dBar.Size=UDim2.new(0,M and 230 or 300,0,M and 54 or 72)
dBar.Position=UDim2.new(.5,0,0,M and -70 or -90); dBar.AnchorPoint=Vector2.new(.5,0)
dBar.BackgroundColor3=Color3.fromRGB(18,18,24); dBar.BackgroundTransparency=1
dBar.BorderSizePixel=0; dBar.Parent=sg
mkCorner(dBar,M and 10 or 14)
local dbarStroke=Instance.new("UIStroke"); dbarStroke.Name=rStr()
dbarStroke.Thickness=M and 1.5 or 2; dbarStroke.Color=ACCENT
dbarStroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; dbarStroke.Transparency=0.3; dbarStroke.Parent=dBar
RunService.Heartbeat:Connect(function() dbarStroke.Transparency=0.2+(math.sin(tick()*2)*0.1) end)
do local g=Instance.new("UIGradient"); g.Name=rStr()
	g.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(22,22,30)),ColorSequenceKeypoint.new(1,Color3.fromRGB(15,15,20))})
	g.Rotation=135; g.Parent=dBar end
local dTitleLbl=mkLabel(dBar,{Size=UDim2.new(1,0,0,M and 18 or 26),Position=UDim2.new(0,0,0,M and 7 or 10),
	Text="TrungHieu - Auto Defense",Font=Enum.Font.GothamBold,TextSize=M and 12 or 17,TextColor3=Color3.fromRGB(255,255,255)})
do local tg=Instance.new("UIGradient"); tg.Name=rStr()
	tg.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,ACCENT),ColorSequenceKeypoint.new(.5,Color3.fromRGB(255,255,255)),ColorSequenceKeypoint.new(1,ACCENT)})
	tg.Parent=dTitleLbl; RunService.Heartbeat:Connect(function() tg.Rotation=(tick()*100)%360 end) end
mkLabel(dBar,{Size=UDim2.new(1,0,0,M and 11 or 14),Position=UDim2.new(0,0,0,M and 26 or 38),
	Text="discord.gg/chiraqhub",Font=Enum.Font.GothamMedium,TextSize=M and 9 or 11,TextColor3=Color3.fromRGB(150,160,200)})
mkLabel(dBar,{Size=UDim2.new(1,0,0,M and 11 or 14),Position=UDim2.new(0,0,0,M and 38 or 54),
	Text="Press F to Spam",Font=Enum.Font.GothamMedium,TextSize=M and 8 or 10,TextColor3=Color3.fromRGB(180,190,220)})

local outer=Instance.new("Frame"); outer.Name=rStr()
outer.Size=UDim2.new(0,CW,0,100); outer.AnchorPoint=Vector2.new(.5,0)
outer.Position=UDim2.new(.5,0,0,M and 74 or 104)
outer.BackgroundTransparency=1; outer.Parent=sg; mkCorner(outer,M and 8 or 12)

local card=Instance.new("Frame"); card.Name=rStr()
card.Size=UDim2.new(1,0,1,0); card.BackgroundColor3=BG2
card.BackgroundTransparency=0.15; card.BorderSizePixel=0; card.ClipsDescendants=false; card.Parent=outer
mkCorner(card,M and 8 or 12)
do local g=Instance.new("UIGradient"); g.Name=rStr()
	g.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,BG3),ColorSequenceKeypoint.new(1,Color3.fromRGB(18,18,25))})
	g.Rotation=135; g.Parent=card; mkStroke(card,M and 1.5 or 2,ACCENT) end

local HDR_H=M and 24 or 32
local header=Instance.new("Frame"); header.Name=rStr()
header.Size=UDim2.new(1,0,0,HDR_H); header.BackgroundColor3=Color3.fromRGB(30,30,40)
header.BackgroundTransparency=0.3; header.BorderSizePixel=0; header.Parent=card
mkCorner(header,M and 8 or 12); mkStroke(header,M and 1 or 1.5,ACCENT)
mkLabel(header,{Position=UDim2.new(0,0,0,0),Size=UDim2.new(1,0,1,0),
	Text="Chiraq Hub - Auto Defense",Font=Enum.Font.GothamBold,TextSize=M and 10 or 13,
	TextColor3=Color3.fromRGB(255,255,255),TextXAlignment=Enum.TextXAlignment.Center})

local ROW_H=M and 24 or 28; local ROW_GAP=M and 4 or 5; local T0=HDR_H+(M and 5 or 7)
local TS=ROW_H+ROW_GAP

local function mkTgl(parent,labelText,posY,withGear)
	local tf=Instance.new("Frame"); tf.Name=rStr()
	tf.Size=UDim2.new(1,M and -10 or -16,0,ROW_H); tf.Position=UDim2.new(0,M and 5 or 8,0,posY)
	tf.BackgroundColor3=ROW; tf.BackgroundTransparency=0.3; tf.BorderSizePixel=0; tf.Parent=parent
	mkCorner(tf,M and 5 or 7)
	local ts=Instance.new("UIStroke"); ts.Name=rStr(); ts.Color=Color3.fromRGB(60,70,95)
	ts.Transparency=0.5; ts.Thickness=M and 1 or 1.5; ts.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; ts.Parent=tf

	local PILL_W=M and 32 or 36; local PILL_OFF=M and -7 or -9
	mkLabel(tf,{Position=UDim2.new(0,M and 6 or 9,0,0),Size=UDim2.new(1,M and -54 or -62,1,0),
		Text=labelText,Font=Enum.Font.GothamBold,TextSize=M and 9 or 11,
		TextColor3=Color3.fromRGB(230,235,250),TextXAlignment=Enum.TextXAlignment.Left})

	local btn=Instance.new("TextButton"); btn.Name=rStr(); btn.Parent=tf
	btn.Size=UDim2.new(0,PILL_W,0,M and 16 or 19); btn.Position=UDim2.new(1,PILL_OFF,0.5,0); btn.AnchorPoint=Vector2.new(1,0.5)
	btn.BackgroundColor3=Color3.fromRGB(45,52,70); btn.Text=""; btn.BorderSizePixel=0
	btn.AutoButtonColor=false; btn.ClipsDescendants=true; btn.Selectable=false; mkCorner(btn,100)

	local ind=Instance.new("Frame"); ind.Name=rStr(); ind.Parent=btn
	ind.Size=UDim2.new(0,M and 11 or 13,0,M and 11 or 13); ind.Position=UDim2.new(0,3,0.5,0); ind.AnchorPoint=Vector2.new(0,0.5)
	ind.BackgroundColor3=Color3.fromRGB(160,170,190); ind.BorderSizePixel=0; mkCorner(ind,100)

	local gearBtn=nil
	if withGear then
		local GW=M and 17 or 19; local gOff=PILL_OFF-PILL_W-(M and 4 or 6)
		gearBtn=Instance.new("ImageButton"); gearBtn.Name=rStr()
		gearBtn.Size=UDim2.new(0,GW,0,GW); gearBtn.Position=UDim2.new(1,gOff,0.5,0); gearBtn.AnchorPoint=Vector2.new(1,0.5)
		gearBtn.BackgroundColor3=Color3.fromRGB(40,46,65); gearBtn.BorderSizePixel=0
		gearBtn.Image="rbxassetid://6031280882"; gearBtn.ImageColor3=Color3.fromRGB(170,180,220); gearBtn.ScaleType=Enum.ScaleType.Fit
		gearBtn.AutoButtonColor=false; gearBtn.Selectable=false; gearBtn.Parent=tf
		mkCorner(gearBtn,4)
	end
	return {frame=tf,button=btn,indicator=ind,stroke=ts,gear=gearBtn}
end

local function tweenTgl(t,on)
	local tP=on and UDim2.new(1,M and -14 or -16,0.5,0) or UDim2.new(0,3,0.5,0)
	TweenService:Create(t.indicator,TweenInfo.new(0.22,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Position=tP}):Play()
	TweenService:Create(t.button,TweenInfo.new(0.22,Enum.EasingStyle.Quad),{BackgroundColor3=on and Color3.fromRGB(102,126,234) or Color3.fromRGB(45,52,70)}):Play()
	TweenService:Create(t.indicator,TweenInfo.new(0.22,Enum.EasingStyle.Quad),{BackgroundColor3=on and Color3.fromRGB(255,255,255) or Color3.fromRGB(160,170,190)}):Play()
	TweenService:Create(t.stroke,TweenInfo.new(0.22,Enum.EasingStyle.Quad),{Color=on and Color3.fromRGB(102,126,234) or Color3.fromRGB(60,70,95),Transparency=on and 0.3 or 0.5}):Play()
end

local atkTgl  = mkTgl(card,"Tự Động Bảo Vệ Pet Cặc", T0+TS*0, true)
local kickTgl = mkTgl(card,"Kick Chễt Con Mẹ Mày",  T0+TS*1, true)
local distTgl = mkTgl(card,"Anti Dịch Chuyển Lồn", T0+TS*2, true)
local tpTgl   = mkTgl(card,"Dịch Chuyển Bảo Vệ Cái Lồn", T0+TS*3, true)

local spamRowY=T0+TS*4
local spamRow=Instance.new("Frame"); spamRow.Name=rStr()
spamRow.Size=UDim2.new(1,M and -10 or -16,0,ROW_H); spamRow.Position=UDim2.new(0,M and 5 or 8,0,spamRowY)
spamRow.BackgroundColor3=ROW; spamRow.BackgroundTransparency=0.3; spamRow.BorderSizePixel=0; spamRow.Parent=card
mkCorner(spamRow,M and 5 or 7)
local spamStroke=Instance.new("UIStroke"); spamStroke.Name=rStr(); spamStroke.Color=Color3.fromRGB(60,70,95)
spamStroke.Transparency=0.5; spamStroke.Thickness=M and 1 or 1.5; spamStroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; spamStroke.Parent=spamRow
mkLabel(spamRow,{Position=UDim2.new(0,M and 6 or 9,0,0),Size=UDim2.new(1,M and -28 or -34,1,0),
	Text="ADMIN SPAM",Font=Enum.Font.GothamBold,TextSize=M and 9 or 11,
	TextColor3=Color3.fromRGB(230,235,250),TextXAlignment=Enum.TextXAlignment.Left})
local GW2=M and 17 or 19
local spamGear=Instance.new("ImageButton"); spamGear.Name=rStr()
spamGear.Size=UDim2.new(0,GW2,0,GW2); spamGear.Position=UDim2.new(1,M and -7 or -9,0.5,0); spamGear.AnchorPoint=Vector2.new(1,0.5)
spamGear.BackgroundColor3=Color3.fromRGB(40,46,65); spamGear.BorderSizePixel=0
spamGear.Image="rbxassetid://6031280882"; spamGear.ImageColor3=Color3.fromRGB(170,180,220); spamGear.ScaleType=Enum.ScaleType.Fit
spamGear.AutoButtonColor=false; spamGear.Selectable=false; spamGear.Parent=spamRow
mkCorner(spamGear,4)

local EXEC_H=M and 26 or 30; local EXEC_Y=T0+TS*5+(M and 2 or 3)
local cardH=EXEC_Y+EXEC_H+(M and 7 or 9)
outer.Size=UDim2.new(0,CW,0,cardH)

local eb=Instance.new("TextButton"); eb.Name=rStr(); eb.Parent=card
eb.Size=UDim2.new(1,M and -10 or -16,0,EXEC_H); eb.Position=UDim2.new(0,M and 5 or 8,0,EXEC_Y)
local function spamLabelText()
	local k=cfg.spamKey
	if not k or k=="" then return "Admin Spam" end
	if M then return "Admin Spam  ["..k.."]" end
	return "Admin Spam  ["..k.."]"
end
eb.BackgroundColor3=ACCENT; eb.Text=spamLabelText()
eb.Font=Enum.Font.GothamBold; eb.TextSize=M and 11 or 13
eb.TextColor3=Color3.fromRGB(255,255,255); eb.BorderSizePixel=0
eb.AutoButtonColor=false; eb.Selectable=false; mkCorner(eb,M and 5 or 7)
mkStroke(eb,M and 1.5 or 2,Color3.fromRGB(140,155,255))
do local g=Instance.new("UIGradient"); g.Name=rStr()
	g.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(108,122,255)),ColorSequenceKeypoint.new(1,Color3.fromRGB(68,82,205))})
	g.Rotation=135; g.Parent=eb end
if not M then
	eb.MouseEnter:Connect(function() TweenService:Create(eb,TweenInfo.new(0.12),{BackgroundColor3=Color3.fromRGB(112,128,255)}):Play() end)
	eb.MouseLeave:Connect(function() TweenService:Create(eb,TweenInfo.new(0.12),{BackgroundColor3=ACCENT}):Play() end)
end

local function mkPanel(titleText)
	local p=Instance.new("Frame"); p.Name=rStr()
	p.Size=UDim2.new(1,0,1,0); p.Position=UDim2.new(1,0,0,0)
	p.BackgroundColor3=PANEL; p.BackgroundTransparency=0; p.BorderSizePixel=0
	p.ZIndex=10; p.ClipsDescendants=true; p.Visible=false; p.Parent=outer
	mkCorner(p,M and 8 or 12); mkStroke(p,M and 1.5 or 2,ACCENT)

	local back=Instance.new("ImageButton"); back.Name=rStr()
	back.Size=UDim2.new(0,M and 22 or 26,0,M and 22 or 26); back.Position=UDim2.new(0,M and 5 or 7,0,M and 5 or 7)
	back.BackgroundColor3=Color3.fromRGB(35,40,55); back.BorderSizePixel=0
	back.Image="rbxassetid://6031094670"; back.ImageColor3=Color3.fromRGB(180,190,220); back.ScaleType=Enum.ScaleType.Fit; back.AutoButtonColor=false; back.Selectable=false; back.ZIndex=11; back.Parent=p
	mkCorner(back,5)

	mkLabel(p,{Size=UDim2.new(1,-(M and 34 or 40),0,M and 22 or 26),Position=UDim2.new(0,M and 30 or 36,0,M and 5 or 7),
		Text=titleText,Font=Enum.Font.GothamBold,TextSize=M and 9 or 11,
		TextColor3=Color3.fromRGB(255,255,255),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=11})

	local divl=Instance.new("Frame"); divl.Name=rStr()
	divl.Size=UDim2.new(1,-(M and 10 or 16),0,1); divl.Position=UDim2.new(0,M and 5 or 8,0,M and 30 or 36)
	divl.BackgroundColor3=Color3.fromRGB(55,60,85); divl.BorderSizePixel=0; divl.ZIndex=11; divl.Parent=p

	local selfClose=nil
	local function panelOpen()
		for _,cf in ipairs(pClosers) do if cf~=selfClose then pcall(cf) end end
		p.Visible=true; p.Position=UDim2.new(1,0,0,0)
		TweenService:Create(p,TweenInfo.new(0.26,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Position=UDim2.new(0,0,0,0)}):Play()
	end
	local function panelClose()
		local t=TweenService:Create(p,TweenInfo.new(0.2,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{Position=UDim2.new(1,0,0,0)})
		t:Play(); t.Completed:Connect(function() p.Visible=false end)
	end
	selfClose=panelClose; back.MouseButton1Click:Connect(panelClose); table.insert(pClosers,panelClose)
	return p, panelOpen, panelClose, M and 34 or 40
end

local function mkCmdPanel(titleText, cfgKey)
	local panel,openFn,_,cY=mkPanel(titleText)
	mkLabel(panel,{Size=UDim2.new(1,-(M and 10 or 16),0,M and 12 or 14),Position=UDim2.new(0,M and 5 or 8,0,cY),
		Text="Tap to toggle commands on/off",Font=Enum.Font.GothamMedium,TextSize=M and 8 or 9,
		TextColor3=Color3.fromRGB(110,120,160),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=11})
	cY=cY+(M and 14 or 17)

	local scroll=Instance.new("ScrollingFrame"); scroll.Name=rStr()
	scroll.Size=UDim2.new(1,-(M and 10 or 14),1,-(cY+(M and 5 or 6))); scroll.Position=UDim2.new(0,M and 5 or 7,0,cY)
	scroll.BackgroundTransparency=1; scroll.BorderSizePixel=0
	scroll.ScrollBarThickness=M and 2 or 3; scroll.ScrollBarImageColor3=ACCENT
	scroll.CanvasSize=UDim2.new(0,0,0,0); scroll.ZIndex=11; scroll.Parent=panel

	local layout=Instance.new("UIListLayout"); layout.Name=rStr(); layout.Parent=scroll
	layout.Padding=UDim.new(0,M and 4 or 5); layout.SortOrder=Enum.SortOrder.LayoutOrder
	layout.HorizontalAlignment=Enum.HorizontalAlignment.Center

	local RH=M and 23 or 27; local cboxes={}
	local function isActive(cmd) for _,v in ipairs(cfg[cfgKey]) do if v==cmd then return true end end; return false end
	local function setActive(box,active)
		box.active=active
		TweenService:Create(box.bg,TweenInfo.new(0.16),{BackgroundColor3=active and Color3.fromRGB(40,55,100) or ROW2,BackgroundTransparency=active and 0 or 0.2}):Play()
		TweenService:Create(box.check,TweenInfo.new(0.16),{BackgroundColor3=active and ACCENT or Color3.fromRGB(55,60,80),BackgroundTransparency=active and 0 or 0}):Play()
		TweenService:Create(box.checkStroke,TweenInfo.new(0.16),{Color=active and ACCENT or Color3.fromRGB(60,65,90)}):Play()
	end
	local function rebuildList()
		local lst={}; for cmd,box in pairs(cboxes) do if box.active then table.insert(lst,cmd) end end
		cfg[cfgKey]=lst; qSave()
	end

	for i,cmd in ipairs(ALL_COMMANDS) do
		local row=Instance.new("Frame"); row.Name=rStr()
		row.Size=UDim2.new(1,0,0,RH); row.LayoutOrder=i
		row.BackgroundColor3=ROW2; row.BackgroundTransparency=0.2; row.BorderSizePixel=0; row.ZIndex=12; row.Parent=scroll
		mkCorner(row,M and 5 or 6); mkStroke(row,M and 1 or 1.5,Color3.fromRGB(55,62,88))
		mkLabel(row,{Position=UDim2.new(0,M and 7 or 9,0,0),Size=UDim2.new(1,-(M and 32 or 40),1,0),
			Text=cmd,Font=Enum.Font.GothamBold,TextSize=M and 9 or 11,
			TextColor3=Color3.fromRGB(220,225,245),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=13})

		local cbS=M and 13 or 16
		local cb=Instance.new("Frame"); cb.Name=rStr()
		cb.Size=UDim2.new(0,cbS,0,cbS); cb.Position=UDim2.new(1,-(M and 16 or 20),0.5,0); cb.AnchorPoint=Vector2.new(1,0.5)
		cb.BackgroundColor3=Color3.fromRGB(55,60,80); cb.BorderSizePixel=0; cb.ZIndex=13; cb.Parent=row; mkCorner(cb,3)
		local cbStroke=Instance.new("UIStroke"); cbStroke.Name=rStr()
		cbStroke.Color=Color3.fromRGB(60,65,90); cbStroke.Thickness=M and 1.5 or 2
		cbStroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; cbStroke.Parent=cb; cbStroke.ZIndex=13
		local tickLbl=(function() local _i=Instance.new("ImageLabel"); _i.Name=rStr(); _i.BackgroundTransparency=1; _i.Selectable=false; _i.Size=UDim2.new(1,0,1,0); _i.Position=UDim2.new(0,0,0,0); _i.Image="rbxassetid://6031094667"; _i.ImageColor3=Color3.fromRGB(255,255,255); _i.ScaleType=Enum.ScaleType.Fit; _i.ZIndex=14; _i.Parent=cb; return _i end)()

		local box={bg=row,check=cb,checkStroke=cbStroke,tickLbl=tickLbl,active=false}; cboxes[cmd]=box
		local sa=isActive(cmd); setActive(box,sa); tickLbl.ImageTransparency=sa and 0 or 1
		local clk=Instance.new("TextButton"); clk.Name=rStr()
		clk.Size=UDim2.new(1,0,1,0); clk.BackgroundTransparency=1; clk.Text=""; clk.ZIndex=15; clk.Parent=row
		clk.MouseButton1Click:Connect(function()
			local ns=not box.active; setActive(box,ns); tickLbl.ImageTransparency=ns and 0 or 1; rebuildList()
		end)
	end
	layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		scroll.CanvasSize=UDim2.new(0,0,0,layout.AbsoluteContentSize.Y+5)
	end)
	scroll.CanvasSize=UDim2.new(0,0,0,#ALL_COMMANDS*(RH+(M and 4 or 5))+5)
	return openFn
end

local function mkTabbedCmdPanel(titleText, tabs)
	local panel,openFn,_,cY=mkPanel(titleText)
	local TAB_H=M and 19 or 22; local tabBtns={}
	local tabW=math.floor((CW-(M and 16 or 22))/#tabs)

	for i,tab in ipairs(tabs) do
		local tb=Instance.new("TextButton"); tb.Name=rStr()
		tb.Size=UDim2.new(0,tabW-(M and 2 or 2),0,TAB_H); tb.Position=UDim2.new(0,(M and 5 or 8)+(i-1)*tabW,0,cY)
		tb.BackgroundColor3=Color3.fromRGB(35,40,55); tb.BorderSizePixel=0
		tb.Text=tab[1]; tb.Font=Enum.Font.GothamBold; tb.TextSize=M and 8 or 9
		tb.TextColor3=Color3.fromRGB(160,170,210); tb.AutoButtonColor=false; tb.Selectable=false; tb.ZIndex=11; tb.Parent=panel
		mkCorner(tb,4); table.insert(tabBtns,tb)
	end
	cY=cY+TAB_H+(M and 3 or 4)

	local tabScrolls={}
	local function goTab(idx)
		for i,tb in ipairs(tabBtns) do
			TweenService:Create(tb,TweenInfo.new(0.1),{BackgroundColor3=i==idx and ACCENT or Color3.fromRGB(35,40,55),TextColor3=i==idx and Color3.fromRGB(255,255,255) or Color3.fromRGB(160,170,210)}):Play()
		end
		for i,sf in ipairs(tabScrolls) do sf.Visible=(i==idx) end
	end

	for i,tab in ipairs(tabs) do
		local cfgKey=tab[2]
		local scroll=Instance.new("ScrollingFrame"); scroll.Name=rStr()
		scroll.Size=UDim2.new(1,-(M and 10 or 14),1,-(cY+(M and 5 or 6))); scroll.Position=UDim2.new(0,M and 5 or 7,0,cY)
		scroll.BackgroundTransparency=1; scroll.BorderSizePixel=0
		scroll.ScrollBarThickness=M and 2 or 3; scroll.ScrollBarImageColor3=ACCENT
		scroll.CanvasSize=UDim2.new(0,0,0,0); scroll.ZIndex=11; scroll.Visible=(i==1); scroll.Parent=panel
		table.insert(tabScrolls,scroll)

		local layout=Instance.new("UIListLayout"); layout.Name=rStr(); layout.Parent=scroll
		layout.Padding=UDim.new(0,M and 4 or 5); layout.SortOrder=Enum.SortOrder.LayoutOrder
		layout.HorizontalAlignment=Enum.HorizontalAlignment.Center

		local RH=M and 23 or 27; local cboxes={}
		local function isActive(cmd) for _,v in ipairs(cfg[cfgKey]) do if v==cmd then return true end end; return false end
		local function setActive(box,active)
			box.active=active
			TweenService:Create(box.bg,TweenInfo.new(0.16),{BackgroundColor3=active and Color3.fromRGB(40,55,100) or ROW2,BackgroundTransparency=active and 0 or 0.2}):Play()
			TweenService:Create(box.check,TweenInfo.new(0.16),{BackgroundColor3=active and ACCENT or Color3.fromRGB(55,60,80)}):Play()
			TweenService:Create(box.checkStroke,TweenInfo.new(0.16),{Color=active and ACCENT or Color3.fromRGB(60,65,90)}):Play()
		end
		local function rebuildList()
			local lst={}; for cmd,box in pairs(cboxes) do if box.active then table.insert(lst,cmd) end end
			cfg[cfgKey]=lst; qSave()
		end

		for j,cmd in ipairs(ALL_COMMANDS) do
			local row=Instance.new("Frame"); row.Name=rStr()
			row.Size=UDim2.new(1,0,0,RH); row.LayoutOrder=j
			row.BackgroundColor3=ROW2; row.BackgroundTransparency=0.2; row.BorderSizePixel=0; row.ZIndex=12; row.Parent=scroll
			mkCorner(row,M and 5 or 6); mkStroke(row,M and 1 or 1.5,Color3.fromRGB(55,62,88))
			mkLabel(row,{Position=UDim2.new(0,M and 7 or 9,0,0),Size=UDim2.new(1,-(M and 32 or 40),1,0),
				Text=cmd,Font=Enum.Font.GothamBold,TextSize=M and 9 or 11,
				TextColor3=Color3.fromRGB(220,225,245),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=13})

			local cbS=M and 13 or 16
			local cb=Instance.new("Frame"); cb.Name=rStr()
			cb.Size=UDim2.new(0,cbS,0,cbS); cb.Position=UDim2.new(1,-(M and 16 or 20),0.5,0); cb.AnchorPoint=Vector2.new(1,0.5)
			cb.BackgroundColor3=Color3.fromRGB(55,60,80); cb.BorderSizePixel=0; cb.ZIndex=13; cb.Parent=row; mkCorner(cb,3)
			local cbStroke=Instance.new("UIStroke"); cbStroke.Name=rStr()
			cbStroke.Color=Color3.fromRGB(60,65,90); cbStroke.Thickness=M and 1.5 or 2
			cbStroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; cbStroke.Parent=cb; cbStroke.ZIndex=13
			local tickLbl=(function() local _i=Instance.new("ImageLabel"); _i.Name=rStr(); _i.BackgroundTransparency=1; _i.Selectable=false; _i.Size=UDim2.new(1,0,1,0); _i.Position=UDim2.new(0,0,0,0); _i.Image="rbxassetid://6031094667"; _i.ImageColor3=Color3.fromRGB(255,255,255); _i.ScaleType=Enum.ScaleType.Fit; _i.ZIndex=14; _i.Parent=cb; return _i end)()

			local box={bg=row,check=cb,checkStroke=cbStroke,tickLbl=tickLbl,active=false}; cboxes[cmd]=box
			local sa=isActive(cmd); setActive(box,sa); tickLbl.ImageTransparency=sa and 0 or 1
			local clk=Instance.new("TextButton"); clk.Name=rStr()
			clk.Size=UDim2.new(1,0,1,0); clk.BackgroundTransparency=1; clk.Text=""; clk.ZIndex=15; clk.Parent=row
			clk.MouseButton1Click:Connect(function()
				local ns=not box.active; setActive(box,ns); tickLbl.ImageTransparency=ns and 0 or 1; rebuildList()
			end)
		end
		layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
			scroll.CanvasSize=UDim2.new(0,0,0,layout.AbsoluteContentSize.Y+5)
		end)
		scroll.CanvasSize=UDim2.new(0,0,0,#ALL_COMMANDS*(RH+(M and 4 or 5))+5)
		local idx=i; tabBtns[i].MouseButton1Click:Connect(function() goTab(idx) end)
	end
	goTab(1); return openFn
end

local openAutoDefenseCmds=mkTabbedCmdPanel("Auto-Defense Commands",{
	{"1P #1","defenseCommands1"},{"1P #2","defenseCommands2"},
	{"2P #1","defenseCommandsMulti1"},{"2P #2","defenseCommandsMulti2"},
})
local openAntiTpCmds=mkCmdPanel("Anti TP Scam Commands","antiTpCommands")
local openTpProtCmds=mkCmdPanel("TP Protector Commands","tpProtectorCommands")

local openSpamCmds=mkTabbedCmdPanel("Admin Spam Commands",{
	{"Spam #1","spamCommands1"},
	{"Spam #2","spamCommands2"},
})

local kickPanel,openKickPanel,_,kY=mkPanel("Safety Kick Settings")
mkLabel(kickPanel,{Size=UDim2.new(1,-(M and 10 or 16),0,M and 12 or 14),Position=UDim2.new(0,M and 5 or 8,0,kY),
	Text="COMMANDS",Font=Enum.Font.GothamBold,TextSize=M and 8 or 9,
	TextColor3=Color3.fromRGB(100,110,155),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=11})
kY=kY+(M and 14 or 16)

local function mkMini(parent,labelText,yPos,zBase)
	local tf=Instance.new("Frame"); tf.Name=rStr()
	tf.Size=UDim2.new(1,-(M and 10 or 16),0,M and 24 or 28); tf.Position=UDim2.new(0,M and 5 or 8,0,yPos)
	tf.BackgroundColor3=ROW; tf.BackgroundTransparency=0.2; tf.BorderSizePixel=0; tf.ZIndex=zBase or 11; tf.Parent=parent
	mkCorner(tf,M and 5 or 7)
	local ts=Instance.new("UIStroke"); ts.Name=rStr(); ts.Color=Color3.fromRGB(60,70,95)
	ts.Transparency=0.5; ts.Thickness=M and 1 or 1.5; ts.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; ts.Parent=tf
	local PILL_W=M and 32 or 36; local PILL_OFF=M and -7 or -9
	mkLabel(tf,{Position=UDim2.new(0,M and 6 or 9,0,0),Size=UDim2.new(1,M and -46 or -54,1,0),
		Text=labelText,Font=Enum.Font.GothamBold,TextSize=M and 9 or 11,
		TextColor3=Color3.fromRGB(230,235,250),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=(zBase or 11)+1})
	local btn=Instance.new("TextButton"); btn.Name=rStr(); btn.Parent=tf
	btn.Size=UDim2.new(0,PILL_W,0,M and 16 or 19); btn.Position=UDim2.new(1,PILL_OFF,0.5,0); btn.AnchorPoint=Vector2.new(1,0.5)
	btn.BackgroundColor3=Color3.fromRGB(45,52,70); btn.Text=""; btn.BorderSizePixel=0
	btn.AutoButtonColor=false; btn.ClipsDescendants=true; btn.Selectable=false; btn.ZIndex=(zBase or 11)+1; mkCorner(btn,100)
	local ind=Instance.new("Frame"); ind.Name=rStr(); ind.Parent=btn
	ind.Size=UDim2.new(0,M and 11 or 13,0,M and 11 or 13); ind.Position=UDim2.new(0,3,0.5,0); ind.AnchorPoint=Vector2.new(0,0.5)
	ind.BackgroundColor3=Color3.fromRGB(160,170,190); ind.BorderSizePixel=0; ind.ZIndex=(zBase or 11)+2; mkCorner(ind,100)
	return {frame=tf,button=btn,indicator=ind,stroke=ts}
end

local function tweenMini(t,on)
	local tP=on and UDim2.new(1,M and -14 or -16,0.5,0) or UDim2.new(0,3,0.5,0)
	TweenService:Create(t.indicator,TweenInfo.new(0.22,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Position=tP}):Play()
	TweenService:Create(t.button,TweenInfo.new(0.22,Enum.EasingStyle.Quad),{BackgroundColor3=on and Color3.fromRGB(102,126,234) or Color3.fromRGB(45,52,70)}):Play()
	TweenService:Create(t.indicator,TweenInfo.new(0.22,Enum.EasingStyle.Quad),{BackgroundColor3=on and Color3.fromRGB(255,255,255) or Color3.fromRGB(160,170,190)}):Play()
	TweenService:Create(t.stroke,TweenInfo.new(0.22,Enum.EasingStyle.Quad),{Color=on and Color3.fromRGB(102,126,234) or Color3.fromRGB(60,70,95),Transparency=on and 0.3 or 0.5}):Play()
end

local noCmdTgl=mkMini(kickPanel,"KICK IF NO COMMANDS",kY,11); kY=kY+(M and 30 or 36)
tweenMini(noCmdTgl,cfg.kickNoCmdsEnabled)
noCmdTgl.button.MouseButton1Click:Connect(function()
	cfg.kickNoCmdsEnabled=not cfg.kickNoCmdsEnabled; tweenMini(noCmdTgl,cfg.kickNoCmdsEnabled); qSave()
end)

local divK=Instance.new("Frame"); divK.Name=rStr()
divK.Size=UDim2.new(1,-(M and 10 or 16),0,1); divK.Position=UDim2.new(0,M and 5 or 8,0,kY)
divK.BackgroundColor3=Color3.fromRGB(55,60,85); divK.BorderSizePixel=0; divK.ZIndex=11; divK.Parent=kickPanel
kY=kY+(M and 5 or 6)

mkLabel(kickPanel,{Size=UDim2.new(1,-(M and 10 or 16),0,M and 12 or 14),Position=UDim2.new(0,M and 5 or 8,0,kY),
	Text="PLAYER JOIN",Font=Enum.Font.GothamBold,TextSize=M and 8 or 9,
	TextColor3=Color3.fromRGB(100,110,155),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=11})
kY=kY+(M and 14 or 16)
local thirdTgl=mkMini(kickPanel,"KICK ON 3RD PLAYER",kY,11)
tweenMini(thirdTgl,cfg.kickThirdEnabled)
thirdTgl.button.MouseButton1Click:Connect(function()
	cfg.kickThirdEnabled=not cfg.kickThirdEnabled; tweenMini(thirdTgl,cfg.kickThirdEnabled); qSave()
end)

atkTgl.gear.MouseButton1Click:Connect(openAutoDefenseCmds)
distTgl.gear.MouseButton1Click:Connect(openAntiTpCmds)
tpTgl.gear.MouseButton1Click:Connect(openTpProtCmds)
kickTgl.gear.MouseButton1Click:Connect(openKickPanel)
spamGear.MouseButton1Click:Connect(openSpamCmds)

local lastBalloonTime  = 0
local BALLOON_COOLDOWN = 30

local cmdCache={}; local profCache={}

local function getConns(obj)
	local out={}
	local ok,conns=pcall(getconnections,obj.Activated)
	if ok and type(conns)=="table" then
		for _,c in ipairs(conns) do if type(c.Function)=="function" then table.insert(out,c.Function) end end
	end
	return out
end
local function fireConns(c) for _,f in ipairs(c) do task.spawn(f) end end

local function getAdmin()
	local ap=playerGui:FindFirstChild("AdminPanel"); if not ap then return nil,nil end
	local p=ap:FindFirstChild("AdminPanel"); if not p then return nil,nil end
	local co=p:FindFirstChild("Content"); local pr=p:FindFirstChild("Profiles")
	if not co or not pr then return nil,nil end
	return co:FindFirstChild("ScrollingFrame"), pr:FindFirstChild("ScrollingFrame")
end

local function cachePlayer(target)
	local cf,pf=getAdmin(); if not cf or not pf then return false end
	local pb=pf:FindFirstChild(target.Name); if not pb then return false end
	if not profCache[target.Name] then profCache[target.Name]=getConns(pb) end
	for _,cmd in ipairs(ALL_COMMANDS) do
		if not cmdCache[cmd] then local b=cf:FindFirstChild(cmd); if b then cmdCache[cmd]=getConns(b) end end
	end
	return true
end

local function stampBalloon(cmds)
	for _,c in ipairs(cmds) do if c=="balloon" then lastBalloonTime=tick(); break end end
end

local function runCmds(target, cmds)
	if adminRemoteReady and adminRemote then
		local ok=pcall(function()
			for _,cmd in ipairs(cmds) do
				adminRemote:InvokeServer(RF_PLOT_KEY, target, cmd)
			end
		end)
		if ok then stampBalloon(cmds); return true end
		adminRemoteReady=false
	end

	if not profCache[target.Name] or #profCache[target.Name]==0 then
		if not cachePlayer(target) then return false end
	end
	local pc=profCache[target.Name]
	for _,cmd in ipairs(cmds) do local cc=cmdCache[cmd]; if cc and #cc>0 then fireConns(cc); fireConns(pc) end end
	stampBalloon(cmds)
	return true
end

local function clearProf(name) profCache[name]=nil end
local switch=false
task.spawn(function()
	while task.wait(0.6) do
		local elapsed = tick() - lastBalloonTime
		if elapsed >= BALLOON_COOLDOWN then
			switch=false
		else
			switch=true
		end
		pcall(function()
			local sf=lp.PlayerGui.AdminPanel.AdminPanel.Content.ScrollingFrame
			local bv=sf.balloon.Timer.Visible
			if bv then switch=true
			elseif elapsed >= BALLOON_COOLDOWN then switch=false end
		end)
	end
end)

local targets={}; local targetSet={}; local targetIds={}
local atkOn=cfg.atkOn; local distOn=cfg.distOn; local kickOn=cfg.kickOn; local tpOn=cfg.tpOn
local lastExec=0; local execCD=0.1; local stealing=false; local doBlock=false
local lastPos={}; local lastTime={}; local charTracker={}; local tpCD={}

tweenTgl(atkTgl,atkOn); tweenTgl(kickTgl,kickOn); tweenTgl(distTgl,distOn); tweenTgl(tpTgl,tpOn)

for _,obj in ipairs(ReplicatedStorage:GetDescendants()) do
	if obj:IsA("RemoteEvent") then
		obj.OnClientEvent:Connect(function(...)
			for _,a in ipairs({...}) do if type(a)=="string" and a:lower():find("stealing") then stealing=true end end
		end)
	end
end

task.spawn(function()
	while task.wait() do
		if not distOn or #targets==0 then continue end
		local ok,myPlot=pcall(function()
			for _,plot in ipairs(workspace.Plots:GetChildren()) do
				local sign=plot:FindFirstChild("PlotSign")
				if sign and sign:FindFirstChild("SurfaceGui") then
					local fr=sign.SurfaceGui:FindFirstChild("Frame")
					if fr and fr:FindFirstChild("TextLabel") then
						if fr.TextLabel.Text==lp.DisplayName.."'s Base" then return plot end
					end
				end
			end
		end)
		if not ok or not myPlot then continue end
		for _,player in ipairs(targets) do
			if player and player.Parent==Players and player.Character then
				local hrp=player.Character:FindFirstChild("HumanoidRootPart")
				if hrp then
					local minD=math.huge
					for _,obj in ipairs(myPlot:GetChildren()) do
						if obj:IsA("Model") then
							local root=obj:FindFirstChild("HumanoidRootPart") or obj.PrimaryPart
							if root then local d=(hrp.Position-root.Position).Magnitude; if d<minD then minD=d end end
						end
					end
					if minD<6 then stealing=true end
				end
			end
		end
	end
end)

task.spawn(function()
	while RunService.Heartbeat:Wait() do
		if not tpOn then continue end
		for _,p in ipairs(Players:GetPlayers()) do
			if p~=lp and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character:FindFirstChild("Humanoid") then
				local hrp=p.Character.HumanoidRootPart
				local humanoid=p.Character.Humanoid
				local uid=p.UserId
				local cur=hrp.Position
				local now=tick()
				if charTracker[uid]~=p.Character then
					charTracker[uid]=p.Character; lastPos[uid]=cur; lastTime[uid]=now; continue
				end
				if humanoid.Health<=0 then lastPos[uid]=nil; lastTime[uid]=nil; continue end
				local last=lastPos[uid]; local lastT=lastTime[uid]
				if last and lastT then
					local dt=now-lastT; local dist=(cur-last).Magnitude; local speed=dt>0 and (dist/dt) or 0
					if dt>0 and (dist>25 or speed>400) then
						local has=false
						for _,item in pairs(p.Character:GetChildren()) do
							if item.Name=="Flying Carpet" or item.Name=="Witch's Broom" or item.Name=="Santa's Sleigh" then has=true; break end
						end
						if has and (not tpCD[uid] or now-tpCD[uid]>3) then
							tpCD[uid]=now
							task.spawn(function() runCmds(p,cfg.tpProtectorCommands) end)
						end
					end
				end
				lastPos[uid]=cur; lastTime[uid]=now
			end
		end
	end
end)

task.spawn(function()
	while wait() do
		local should=(atkOn or distOn) and #targets>0 and (stealing or doBlock)
		if should then
			stealing=false; doBlock=false
			if (tick()-lastExec)<=execCD then continue end
			local valid={}
			for _,p in ipairs(targets) do if p and p.Parent==Players then table.insert(valid,p) end end
			if #valid>0 then
				if #valid==1 then
					if not switch then runCmds(valid[1],cfg.defenseCommands1)
					else
						runCmds(valid[1],cfg.defenseCommands2)
						if cfg.kickNoCmdsEnabled then task.wait(0.25); lp:Kick("Safety Kick: Out of commands") end
					end
				else
					runCmds(valid[1],cfg.defenseCommandsMulti1); runCmds(valid[2],cfg.defenseCommandsMulti2)
				end
				lastExec=tick()
			end
		end
	end
end)

atkTgl.button.MouseButton1Click:Connect(function()
	atkOn=not atkOn; if atkOn then stealing=false; doBlock=false end
	tweenTgl(atkTgl,atkOn); cfg.atkOn=atkOn; qSave()
end)
kickTgl.button.MouseButton1Click:Connect(function()
	kickOn=not kickOn; tweenTgl(kickTgl,kickOn); cfg.kickOn=kickOn; qSave()
end)
distTgl.button.MouseButton1Click:Connect(function()
	distOn=not distOn; tweenTgl(distTgl,distOn); cfg.distOn=distOn; qSave()
end)
tpTgl.button.MouseButton1Click:Connect(function()
	tpOn=not tpOn; tweenTgl(tpTgl,tpOn)
	if tpOn then
		for _,p in ipairs(Players:GetPlayers()) do
			if p~=lp and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
				local uid=p.UserId
				lastPos[uid]=p.Character.HumanoidRootPart.Position
				lastTime[uid]=tick(); charTracker[uid]=p.Character
			end
		end
	end
	cfg.tpOn=tpOn; qSave()
end)

local function manualFire()
	if (tick()-lastExec)<execCD then return end
	local valid={}
	for _,p in ipairs(targets) do if p and p.Parent==Players then table.insert(valid,p) end end
	if #valid==0 then return end
	if #valid>=1 and #cfg.spamCommands1>0 then runCmds(valid[1],cfg.spamCommands1) end
	if #valid>=2 and #cfg.spamCommands2>0 then runCmds(valid[2],cfg.spamCommands2) end
	lastExec=tick()
end

eb.MouseButton1Click:Connect(manualFire)

local spamRebinding=false
UserInputService.InputBegan:Connect(function(input,gpe)
	if gpe then return end
	if spamRebinding then return end
	if input.UserInputType~=Enum.UserInputType.Keyboard then return end
	local k=cfg.spamKey
	if k and k~="" and input.KeyCode.Name==k then manualFire() end
end)

eb.InputBegan:Connect(function(input)
	if input.UserInputType~=Enum.UserInputType.MouseButton2 then return end
	if spamRebinding then return end
	spamRebinding=true
	eb.Text="..."
	local conn
	conn=UserInputService.InputBegan:Connect(function(i,gpe)
		if gpe then return end
		if i.UserInputType~=Enum.UserInputType.Keyboard then return end
		local name=i.KeyCode.Name
		if name=="Unknown" then return end
		cfg.spamKey=name
		qSave()
		eb.Text=spamLabelText()
		spamRebinding=false
		conn:Disconnect()
	end)
end)

Players.PlayerAdded:Connect(function(plr)
	if plr==lp then return end
	task.wait(0.1)
	if #targets<2 and not targetSet[plr] then
		local no=#targets+1; targetIds[plr.UserId]=no
		table.insert(targets,plr); targetSet[plr]=true
		task.spawn(function() cachePlayer(plr) end)
	end
	if kickOn and cfg.kickThirdEnabled then
		local others=0
		for _,p in ipairs(Players:GetPlayers()) do if p~=lp then others+=1 end end
		if others>=2 then lp:Kick("Safety Kick: 3rd player joined") end
	end
	if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
		local uid=plr.UserId
		lastPos[uid]=plr.Character.HumanoidRootPart.Position
		lastTime[uid]=tick(); charTracker[uid]=plr.Character
	end
	plr.CharacterAdded:Connect(function() task.wait(0.5); clearProf(plr.Name) end)
end)

Players.PlayerRemoving:Connect(function(rp)
	local uid=rp.UserId
	clearProf(rp.Name); targetIds[uid]=nil; targetSet[rp]=nil
	lastPos[uid]=nil; lastTime[uid]=nil; tpCD[uid]=nil; charTracker[uid]=nil
	for i=#targets,1,-1 do if targets[i]==rp then table.remove(targets,i) end end
	task.wait(0.1)
	for _,p in ipairs(Players:GetPlayers()) do
		if p~=lp and #targets<2 and not targetSet[p] then
			local no=#targets+1; targetIds[p.UserId]=no
			table.insert(targets,p); targetSet[p]=true
			task.spawn(function() cachePlayer(p) end)
		end
	end
end)

lp.CharacterAdded:Connect(function()
	task.wait(1); for n in pairs(profCache) do profCache[n]=nil end
end)

for _,plr in ipairs(Players:GetPlayers()) do
	if plr~=lp then
		plr.CharacterAdded:Connect(function() task.wait(0.5); clearProf(plr.Name) end)
		if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
			local uid=plr.UserId
			lastPos[uid]=plr.Character.HumanoidRootPart.Position
			lastTime[uid]=tick(); charTracker[uid]=plr.Character
		end
	end
end

task.spawn(function() task.wait(1.2)
	local function updateTargets()
		local myPlot=nil
		pcall(function()
			for _,plot in ipairs(workspace.Plots:GetChildren()) do
				local sign=plot:FindFirstChild("PlotSign")
				if sign and sign:FindFirstChild("SurfaceGui") then
					local fr=sign.SurfaceGui:FindFirstChild("Frame")
					if fr and fr:FindFirstChild("TextLabel") then
						if fr.TextLabel.Text==lp.DisplayName.."'s Base" then myPlot=plot; return end
					end
				end
			end
		end)
		if not myPlot then
			targets={}; targetSet={}; targetIds={}; local count=0
			for _,p in ipairs(Players:GetPlayers()) do
				if p~=lp and count<2 then
					count+=1; targetIds[p.UserId]=count
					table.insert(targets,p); targetSet[p]=true
					task.spawn(function() cachePlayer(p) end)
				end
			end
			return
		end
		local plotRoot=myPlot.PrimaryPart
		if not plotRoot then
			for _,c in ipairs(myPlot:GetChildren()) do if c:IsA("BasePart") then plotRoot=c; break end end
		end
		if not plotRoot then return end
		local ranked={}
		for _,p in ipairs(Players:GetPlayers()) do
			if p==lp then continue end
			local char=p.Character; local hrp=char and char:FindFirstChild("HumanoidRootPart")
			if not hrp then continue end
			table.insert(ranked,{plr=p,dist=(hrp.Position-plotRoot.Position).Magnitude})
		end
		table.sort(ranked,function(a,b) return a.dist<b.dist end)
		local newT={}
		for i=1,math.min(2,#ranked) do table.insert(newT,ranked[i].plr) end
		for _,p in ipairs(newT) do
			local found=false; for _,t in ipairs(targets) do if t==p then found=true; break end end
			if not found then task.spawn(function() cachePlayer(p) end) end
		end
		for _,p in ipairs(targets) do
			local found=false; for _,t in ipairs(newT) do if t==p then found=true; break end end
			if not found then clearProf(p.Name) end
		end
		targets=newT; targetSet={}; targetIds={}
		for i,p in ipairs(targets) do targetSet[p]=true; targetIds[p.UserId]=i end
	end
	updateTargets()
	while true do task.wait(0.5); updateTargets() end
end)

local dragging=false; local dragStart,startPos
header.InputBegan:Connect(function(input)
	if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
		dragging=true; dragStart=input.Position; startPos=outer.Position
		input.Changed:Connect(function() if input.UserInputState==Enum.UserInputState.End then dragging=false end end)
	end
end)
UserInputService.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch) then
		local d=input.Position-dragStart
		outer.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y)
	end
end)

task.spawn(function()
	dBar.BackgroundTransparency=1
	card.Size=UDim2.new(0,0,0,0); card.Position=UDim2.new(.5,0,.5,0); card.AnchorPoint=Vector2.new(.5,.5)
	TweenService:Create(dBar,TweenInfo.new(.45,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Position=UDim2.new(.5,0,0,M and 18 or 22)}):Play()
	TweenService:Create(dBar,TweenInfo.new(.35,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{BackgroundTransparency=0.15}):Play()
	task.wait(0.07)
	TweenService:Create(outer,TweenInfo.new(.45,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Position=UDim2.new(.5,0,0,M and 74 or 104)}):Play()
	task.wait(0.07)
	local et=TweenService:Create(card,TweenInfo.new(.4,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=UDim2.new(1,0,1,0),Position=UDim2.new(0,0,0,0)})
	et:Play(); et.Completed:Connect(function() card.AnchorPoint=Vector2.new(0,0) end)
end)

RunService.Heartbeat:Connect(function()
	for obj,expected in pairs(lblCache) do
		if obj and obj.Parent then if obj.Text~=expected then obj.Text=expected end else lblCache[obj]=nil end
	end
end)

-- â•â•â•â•â•â•â• GUI Scanner â•â•â•â•â•â•â•
do
    local _REPLACEMENT = "discord.gg/chiraqhub"
    local _PATTERNS = {"discord", "%.gg/", "hub"}
    local function _matches(text)
        local lower = text:lower()
        if lower:find("chiraq") then return false end
        for _, pat in ipairs(_PATTERNS) do if lower:find(pat:lower()) then return true end end
        return false
    end
    local function _scanInst(obj)
        pcall(function()
            if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
                if obj.Text and #obj.Text > 0 and _matches(obj.Text) then obj.Text = _REPLACEMENT end
            end
        end)
    end
    local function _scanTree(root)
        pcall(function()
            for _, d in ipairs(root:GetDescendants()) do _scanInst(d) end
            root.DescendantAdded:Connect(function(d) task.wait() _scanInst(d) end)
        end)
    end
    local _p = game:GetService("Players").LocalPlayer
    _scanTree(_p.PlayerGui)
    pcall(function() if gethui then _scanTree(gethui()) end end)
    pcall(function() _scanTree(game:GetService("CoreGui")) end)
end

task.spawn(function() while task.wait(5) do sg.Name=rStr() end end)
