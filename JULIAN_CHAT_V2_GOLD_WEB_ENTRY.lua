local HttpService=game:GetService("HttpService")
local TweenService=game:GetService("TweenService")
local UserInputService=game:GetService("UserInputService")
local Players=game:GetService("Players")
local SoundService=game:GetService("SoundService")
local RunService=game:GetService("RunService")
local TextChatService=game:GetService("TextChatService")
local ContentProvider=game:GetService("ContentProvider")
local LocalPlayer=Players.LocalPlayer

-- Set the local player's roleplay name and bio once the game RemoteEvent is available.
-- Failure here is non-fatal and will not stop the chat interface from loading.
task.spawn(function()
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local reFolder = ReplicatedStorage:WaitForChild("RE", 10)
    if not reFolder then
        warn("[JULIAN CHAT] ReplicatedStorage.RE was not found; roleplay profile was not updated.")
        return
    end

    local roleplayEvent = reFolder:WaitForChild("1RPNam1eTex1t", 10)
    if not roleplayEvent or not roleplayEvent:IsA("RemoteEvent") then
        warn("[JULIAN CHAT] Roleplay RemoteEvent was not found or is not a RemoteEvent.")
        return
    end

    local nameOK, nameErr = pcall(function()
        roleplayEvent:FireServer("RolePlayName", "JULIAN CHAT")
    end)
    if not nameOK then
        warn("[JULIAN CHAT] Could not set roleplay name: " .. tostring(nameErr))
    end

    local bioOK, bioErr = pcall(function()
        roleplayEvent:FireServer("RolePlayBio", "Welcome " .. LocalPlayer.Name)
    end)
    if not bioOK then
        warn("[JULIAN CHAT] Could not set roleplay bio: " .. tostring(bioErr))
    end
end)

local SERVER_URL="wss://proud-sound-77a5.hsynalhndawy2.workers.dev/"
local FIREBASE_URL="https://joy-chat-42250-default-rtdb.firebaseio.com/"
local ANNOUNCEMENT_PATH="GlobalChat/Announcement"
local OWNER_USERNAME="haAaiderz"
local ALIAS_FILE="ChatAliases.json"
local SETTINGS_FILE="ChatSettings.json"
local FAVOURITES_FILE="ChatFavourites.json"
local LOGO_FILE="ChatLogo"
local LOGO_IDS={127504827820827,111988512514626}
local RECONNECT_MAX=30
local MAX_LINES=120
local MAX_LEN=300
local FADE_DELAY=6
local toastCount=0
local FADE_LEVEL=0
local KICK_DEFAULT="تم طردك بسبب مخالفة قوانين الشات"
local BAN_DEFAULT="أنت محظور من الشات."
local env=(getgenv and getgenv()) or _G
if type(env.__ChatCleanup)=="function" then pcall(env.__ChatCleanup) end
local alive=true
local activeNameplates={}
local socket=nil
local isConnected=false
local reconnectDelay=2
local isBannedFromChat=false
local hasAuthed=false
local everConnected=false
local offlineNoticed=false
local punishing=false
local connections={}
local function bind(signal,fn)
local c=signal:Connect(fn)
table.insert(connections,c)
return c
end
-- Christmas UI decoration: a tiny red Santa hat is attached to every TextButton.
-- Decorative children are non-interactive and stay local to the interface.
local function attachChristmasHat(button)
 if not button or not button:IsA("TextButton") or button:FindFirstChild("JulianChristmasHat") then return end
 local z=(button.ZIndex or 1)+2
 local hat=Instance.new("Frame")
 hat.Name="JulianChristmasHat"
 hat.BackgroundTransparency=1
 hat.BorderSizePixel=0
 hat.AnchorPoint=Vector2.new(1,0)
 hat.Position=UDim2.new(1,-1,0,-2)
 hat.Size=UDim2.fromOffset(17,16)
 hat.ZIndex=z
 hat.Active=false
 hat.Parent=button

 local cap=Instance.new("TextLabel")
 cap.Name="RedCap"
 cap.BackgroundTransparency=1
 cap.BorderSizePixel=0
 cap.Position=UDim2.fromOffset(2,-2)
 cap.Size=UDim2.fromOffset(14,13)
 cap.Font=Enum.Font.GothamBold
 cap.Text="▲"
 cap.TextSize=15
 cap.TextColor3=Color3.fromRGB(220,25,38)
 cap.TextStrokeColor3=Color3.fromRGB(255,255,255)
 cap.TextStrokeTransparency=0.2
 cap.Rotation=18
 cap.ZIndex=z+1
 cap.Active=false
 cap.Parent=hat

 local brim=Instance.new("Frame")
 brim.Name="WhiteFurTrim"
 brim.BackgroundColor3=Color3.fromRGB(250,250,245)
 brim.BorderSizePixel=0
 brim.Position=UDim2.fromOffset(1,9)
 brim.Size=UDim2.fromOffset(14,4)
 brim.ZIndex=z+2
 brim.Active=false
 brim.Parent=hat
 local brimCorner=Instance.new("UICorner")
 brimCorner.CornerRadius=UDim.new(1,0)
 brimCorner.Parent=brim

 local pom=Instance.new("Frame")
 pom.Name="PomPom"
 pom.BackgroundColor3=Color3.fromRGB(255,255,250)
 pom.BorderSizePixel=0
 pom.Position=UDim2.fromOffset(0,0)
 pom.Size=UDim2.fromOffset(5,5)
 pom.ZIndex=z+3
 pom.Active=false
 pom.Parent=hat
 local pomCorner=Instance.new("UICorner")
 pomCorner.CornerRadius=UDim.new(1,0)
 pomCorner.Parent=pom

 button.MouseButton1Down:Connect(function()
  local outline=button:FindFirstChildOfClass("UIStroke")
  if not outline then
   outline=Instance.new("UIStroke")
   outline.Thickness=1
   outline.Parent=button
  end
  TweenService:Create(outline,TweenInfo.new(0.1),{Color=Color3.fromRGB(255,215,110),Thickness=2}):Play()
 end)
 button.MouseButton1Up:Connect(function()
  local outline=button:FindFirstChildOfClass("UIStroke")
  if outline then
   TweenService:Create(outline,TweenInfo.new(0.18),{Color=C.stroke or Color3.fromRGB(90,90,90),Thickness=1.2}):Play()
  end
 end)
end

local function new(class,props,parent)
local inst=Instance.new(class)
for k,v in pairs(props) do inst[k]=v end
if parent then inst.Parent=parent end
-- Seasonal button decorations disabled for the black-and-gold edition.
return inst
end
local function pad(inst,l,r,t,b)
return new("UIPadding",{PaddingLeft=UDim.new(0,l),PaddingRight=UDim.new(0,r),PaddingTop=UDim.new(0,t),PaddingBottom=UDim.new(0,b)},inst)
end
local function stroke(inst,color,thickness)
return new("UIStroke",{Color=color or Color3.fromRGB(58,62,70),Thickness=thickness or 1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},inst)
end
local function readJson(file,default)
if isfile and readfile and isfile(file) then
local ok,data=pcall(function() return HttpService:JSONDecode(readfile(file)) end)
if ok and type(data)=="table" then return data end
end
return default
end
local function writeJson(file,data)
if writefile then pcall(function() writefile(file,HttpService:JSONEncode(data)) end) end
end
local userAliases=readJson(ALIAS_FILE,{})
local settings=readJson(SETTINGS_FILE,{})
if settings.sound==nil then settings.sound=true end
if settings.large==nil then settings.large=false end
if settings.notifications==nil then settings.notifications=true end
if settings.webIntro==nil then settings.webIntro=true end
if settings.theme==nil then settings.theme="black" end
if type(settings.muted)~="table" then settings.muted={} end
local C={panel=Color3.fromRGB(0,0,0),header=Color3.fromRGB(5,5,5),input=Color3.fromRGB(8,8,8),text=Color3.fromRGB(250,250,250),dim=Color3.fromRGB(175,175,175),green=Color3.fromRGB(225,177,78),orange=Color3.fromRGB(255,211,112),red=Color3.fromRGB(222,94,86),accent=Color3.fromRGB(18,18,18)}
local WHISPER=Color3.fromRGB(150,95,205)
local nameColors={Color3.fromRGB(237,106,94),Color3.fromRGB(95,168,255),Color3.fromRGB(88,196,140),Color3.fromRGB(232,168,76),Color3.fromRGB(176,130,230),Color3.fromRGB(90,200,210),Color3.fromRGB(230,130,170),Color3.fromRGB(170,190,90)}
local function hex(c)
return string.format("#%02x%02x%02x",math.floor(c.R*255+0.5),math.floor(c.G*255+0.5),math.floor(c.B*255+0.5))
end
local function nameColor(name)
local v=0
for i=1,#name do v=(v*31+name:byte(i))%100003 end
return nameColors[v%#nameColors+1]
end
local function esc(s)
return (tostring(s):gsub("&","&amp;"):gsub("<","&lt;"):gsub(">","&gt;"):gsub('"',"&quot;"):gsub("'","&apos;"))
end
local roles={}
local myRole="member"
local function roleOf(name)
local l=tostring(name or ""):lower()
return roles[l] or "member"
end
local verifiedUsers={}
local function displayName(username)
-- Never replace another player's account username with the owner's name.
if type(username)=="string" and username:lower()==OWNER_USERNAME:lower() then
 return OWNER_USERNAME
end
return userAliases[username] or username
end
local function isMuted(username)
if roleOf(username)=="owner" then return false end
return settings.muted[tostring(username):lower()]==true
end
pcall(function() TextChatService.BubbleChatConfiguration.Enabled=true end)
local function showBubble(username,text)
local plr=Players:FindFirstChild(username)
if not plr or not plr:IsA("Player") then return end
local char=plr.Character
local head=char and char:FindFirstChild("Head")
if not head then return end
pcall(function() TextChatService:DisplayBubble(head,text) end)
end
local function kickNow(reason)
pcall(function() LocalPlayer:Kick(reason) end)
end
local playBanScene,playKickScene,preloadScenes
do
local SC={Name="haAaiderz",UserId=7028889748,Props={Head=109762737899694,Torso=27112025,LeftArm=27112052,RightArm=27112039,LeftLeg=27112056,RightLeg=27112068,Face=0,Shirt=99756888107334,Pants=130685863161064,GraphicTShirt=7654811214,ClimbAnimation=123695349157584,FallAnimation=93993406355955,IdleAnimation=126354114956642,JumpAnimation=115715495289805,RunAnimation=124765145869332,SwimAnimation=106537993816942,WalkAnimation=106810508343012,MoodAnimation=14618207727,HeightScale=1,WidthScale=1,DepthScale=1,HeadScale=1,BodyTypeScale=0,ProportionScale=0,HeadColor=Color3.new(0.0666666701,0.0666666701,0.0666666701),TorsoColor=Color3.new(0.70588237,0.227450982,0.203921571),LeftArmColor=Color3.new(0.70588237,0.227450982,0.203921571),RightArmColor=Color3.new(0.70588237,0.227450982,0.203921571),LeftLegColor=Color3.new(0.97647059,0.97647059,0.97647059),RightLegColor=Color3.new(0.97647059,0.97647059,0.97647059)}}
local BAN_DATA={["Left Hip"]={{0.00000,0.00000,0.00000,0.00000,0.00000,0.00000,0.00000,"Linear","InOut"},{0.26667,-0.42000,0.00000,0.00000,0.00000,0.00000,-22.06000,"Linear","InOut"}},["Left Shoulder"]={{0.00000,0.00000,0.00000,0.00000,0.00000,0.00000,0.00000,"Linear","InOut"},{0.26667,0.00000,-0.41000,-0.33000,0.00000,-77.10000,-149.25999,"Linear","InOut"},{0.53333,-0.27000,-0.28000,-0.33000,0.00000,-56.26000,-42.30000,"Linear","InOut"}},["Neck"]={{0.00000,0.00000,0.00000,0.00000,0.00000,0.00000,0.00000,"Linear","InOut"},{0.26667,0.00000,0.00000,0.00000,-41.29000,0.00000,0.00000,"Linear","InOut"},{0.53333,0.00000,0.00000,0.00000,11.56000,0.00000,0.00000,"Linear","InOut"}},["P:Ban Hammer"]={{0.00000,-0.16000,-1.57000,0.79000,-90.00000,0.00000,0.00000,"Linear","InOut"},{0.03333,-0.54000,-1.49000,0.95000,-74.65625,0.00000,0.00000,"Linear","InOut"},{0.06667,-0.96000,-0.84000,0.44000,-59.31250,0.00000,0.00000,"Linear","InOut"},{0.10000,-1.06833,-0.09000,0.43000,-43.96875,0.00000,0.00000,"Linear","InOut"},{0.13333,-1.55000,0.75000,0.75000,-28.62499,0.00000,0.00000,"Linear","InOut"},{0.26667,-1.61000,3.14000,3.22000,32.75000,0.00000,0.00000,"Linear","InOut"},{0.53333,-1.64000,-1.31000,0.43000,-114.98000,0.00000,0.00000,"Sine","InOut"}},["Right Hip"]={{0.00000,0.00000,0.00000,0.00000,0.00000,0.00000,0.00000,"Linear","InOut"},{0.26667,0.42000,0.00000,0.00000,0.00000,0.00000,-5.73000,"Linear","InOut"}},["Right Shoulder"]={{0.00000,0.00000,0.00000,0.00000,0.00000,0.00000,0.00000,"Linear","InOut"},{0.26667,0.00000,-0.41000,-0.33000,0.00000,77.10000,149.25999,"Sine","InOut"},{0.53333,0.27000,-0.28000,-0.33000,0.00000,56.26000,42.30000,"Quad","InOut"}},["RootJoint"]={{0.00000,0.00000,0.00000,0.00000,0.00000,0.00000,0.00000,"Linear","InOut"},{0.26667,0.00000,1.08000,1.41000,-22.36000,0.00000,0.00000,"Sine","InOut"},{0.43333,0.00000,1.08000,1.41000,26.78000,0.00000,0.00000,"Quart","InOut"}}}
local BAN_PROPS={{["attach"]="Free",["name"]="Ban Hammer",["parts"]={{["b"]=165.00000,["g"]=162.00000,["mat"]="Plastic",["mesh"]="http://www.roblox.com/asset/?id=10604848",["mnx"]=3.61327,["mny"]=9.50665,["mnz"]=5.60000,["mox"]=0.00000,["moy"]=0.00000,["moz"]=0.00000,["msx"]=1.00000,["msy"]=1.00000,["msz"]=1.00000,["mt"]="FileMesh",["px"]=0.00000,["py"]=0.00000,["pz"]=0.00000,["r"]=163.00000,["refl"]=0.00000,["rx"]=0.00000,["ry"]=0.00000,["rz"]=0.00000,["shape"]="Block",["sx"]=1.85282,["sy"]=4.87485,["sz"]=2.87159,["tex"]="http://www.roblox.com/asset/?id=10605252",["tr"]=0.00000,["vx"]=0.63900,["vy"]=0.63500,["vz"]=0.64700}},["px"]=1.60000,["py"]=0.60000,["pz"]=-1.80000,["rx"]=0.00000,["ry"]=0.00000,["rz"]=0.00000}}
local BAN_FXS={{["dir"]="Out",["dur"]=0.00000,["ease"]="Quad",["fade"]=1.00000,["ground"]=true,["hold"]=2.00000,["lift"]=0.00000,["mode"]="Character",["name"]="hh",["ox"]=0.00000,["oy"]=0.00000,["oz"]=-3.00000,["parts"]={{["arx"]=0.00000,["ary"]=43.30292,["arz"]=0.00000,["ax"]=2.28548,["ay"]=-0.15000,["az"]=2.42506,["b"]=24.00000,["brx"]=0.00000,["bry"]=43.30292,["brz"]=0.00000,["bx"]=2.28548,["by"]=0.03000,["bz"]=2.42506,["dl"]=0.00000,["g"]=25.00000,["mat"]="Slate",["r"]=25.00000,["shape"]="Block",["sx"]=0.25000,["sy"]=0.12000,["sz"]=6.06463,["tr"]=0.00000},{["arx"]=0.00000,["ary"]=9.72690,["arz"]=0.00000,["ax"]=0.49514,["ay"]=-0.15000,["az"]=2.88859,["b"]=22.00000,["brx"]=0.00000,["bry"]=9.72690,["brz"]=0.00000,["bx"]=0.49514,["by"]=0.03000,["bz"]=2.88859,["dl"]=0.00000,["g"]=31.00000,["mat"]="Slate",["r"]=16.00000,["shape"]="Block",["sx"]=0.25000,["sy"]=0.12000,["sz"]=5.26144,["tr"]=0.00000},{["arx"]=0.00000,["ary"]=-34.80127,["arz"]=0.00000,["ax"]=-1.32819,["ay"]=-0.15000,["az"]=1.91092,["b"]=26.00000,["brx"]=0.00000,["bry"]=-34.80127,["brz"]=0.00000,["bx"]=-1.32819,["by"]=0.03000,["bz"]=1.91092,["dl"]=0.00000,["g"]=22.00000,["mat"]="Slate",["r"]=33.00000,["shape"]="Block",["sx"]=0.25000,["sy"]=0.12000,["sz"]=4.05433,["tr"]=0.00000},{["arx"]=0.00000,["ary"]=-90.87004,["arz"]=0.00000,["ax"]=-3.73417,["ay"]=-0.15000,["az"]=-0.05672,["b"]=30.00000,["brx"]=0.00000,["bry"]=-90.87004,["brz"]=0.00000,["bx"]=-3.73417,["by"]=0.03000,["bz"]=-0.05672,["dl"]=0.00000,["g"]=26.00000,["mat"]="Slate",["r"]=31.00000,["shape"]="Block",["sx"]=0.25000,["sy"]=0.12000,["sz"]=6.86921,["tr"]=0.00000},{["arx"]=0.00000,["ary"]=-140.94871,["arz"]=0.00000,["ax"]=-1.85607,["ay"]=-0.15000,["az"]=-2.28789,["b"]=40.00000,["brx"]=0.00000,["bry"]=-140.94871,["brz"]=0.00000,["bx"]=-1.85607,["by"]=0.03000,["bz"]=-2.28789,["dl"]=0.00000,["g"]=18.00000,["mat"]="Slate",["r"]=33.00000,["shape"]="Block",["sx"]=0.25000,["sy"]=0.12000,["sz"]=5.29218,["tr"]=0.00000},{["arx"]=0.00000,["ary"]=-189.70380,["arz"]=0.00000,["ax"]=0.36417,["ay"]=-0.15000,["az"]=-2.12956,["b"]=33.00000,["brx"]=0.00000,["bry"]=-189.70380,["brz"]=0.00000,["bx"]=0.36417,["by"]=0.03000,["bz"]=-2.12956,["dl"]=0.00000,["g"]=27.00000,["mat"]="Slate",["r"]=28.00000,["shape"]="Block",["sx"]=0.25000,["sy"]=0.12000,["sz"]=3.72094,["tr"]=0.00000},{["arx"]=0.00000,["ary"]=-219.91866,["arz"]=0.00000,["ax"]=2.36035,["ay"]=-0.15000,["az"]=-2.82106,["b"]=35.00000,["brx"]=0.00000,["bry"]=-219.91866,["brz"]=0.00000,["bx"]=2.36035,["by"]=0.03000,["bz"]=-2.82106,["dl"]=0.00000,["g"]=19.00000,["mat"]="Slate",["r"]=32.00000,["shape"]="Block",["sx"]=0.25000,["sy"]=0.12000,["sz"]=6.75653,["tr"]=0.00000},{["arx"]=0.00000,["ary"]=-270.39563,["arz"]=0.00000,["ax"]=2.89322,["ay"]=-0.15000,["az"]=0.01999,["b"]=24.00000,["brx"]=0.00000,["bry"]=-270.39563,["brz"]=0.00000,["bx"]=2.89322,["by"]=0.03000,["bz"]=0.01999,["dl"]=0.00000,["g"]=28.00000,["mat"]="Slate",["r"]=33.00000,["shape"]="Block",["sx"]=0.25000,["sy"]=0.12000,["sz"]=5.18658,["tr"]=0.00000}},["t"]=0.53333}}
local BAN_LENGTH=2.0
local KICK_DATA={["Left Shoulder"]={{0.33333,0.00000,0.00000,0.00000,0.00000,10.73000,0.00000,"Linear","InOut"},{0.53333,0.00000,0.00000,0.00000,-0.00000,0.00000,-0.00000,"Linear","InOut"}},["Neck"]={{0.33333,0.00000,0.00000,0.00000,0.00000,0.00000,10.73000,"Linear","InOut"},{0.53333,0.00000,0.00000,0.00000,-0.00000,0.00000,0.00000,"Linear","InOut"}},["P:Ban Hammer"]={{0.00000,-1.64000,-1.70000,0.41000,-90.00000,0.00000,0.00000,"Linear","InOut"},{0.53333,-1.64000,-2.79000,1.40000,-180.00000,0.00000,0.00000,"Sine","InOut"}},["Right Hip"]={{0.33333,0.00000,0.00000,0.00000,0.00000,0.00000,0.00000,"Linear","InOut"}},["Right Shoulder"]={{0.00000,0.00000,0.00000,0.00000,0.00000,0.00000,0.00000,"Sine","InOut"},{0.33333,0.00000,0.00000,0.00000,52.09000,10.73000,106.80000,"Quad","InOut"},{0.53333,0.00000,0.00000,0.00000,118.69000,14.89000,36.11000,"Cubic","InOut"}},["RootJoint"]={{0.00000,0.00000,0.00000,0.00000,0.00000,0.00000,0.00000,"Linear","InOut"},{0.33333,0.00000,0.00000,0.00000,0.00000,0.00000,-10.73000,"Linear","InOut"}}}
local KICK_PROPS={{["attach"]="Right Arm",["name"]="Ban Hammer",["parts"]={{["b"]=165.00000,["g"]=162.00000,["mat"]="Plastic",["mesh"]="http://www.roblox.com/asset/?id=10604848",["mnx"]=3.61327,["mny"]=9.50665,["mnz"]=5.60000,["mox"]=0.00000,["moy"]=0.00000,["moz"]=0.00000,["msx"]=1.00000,["msy"]=1.00000,["msz"]=1.00000,["mt"]="FileMesh",["px"]=0.00000,["py"]=0.00000,["pz"]=0.00000,["r"]=163.00000,["refl"]=0.00000,["rx"]=0.00000,["ry"]=0.00000,["rz"]=0.00000,["shape"]="Block",["sx"]=1.85282,["sy"]=4.87485,["sz"]=2.87159,["tex"]="http://www.roblox.com/asset/?id=10605252",["tr"]=0.00000,["vx"]=0.63900,["vy"]=0.63500,["vz"]=0.64700}},["px"]=1.60000,["py"]=0.60000,["pz"]=-1.80000,["rx"]=0.00000,["ry"]=0.00000,["rz"]=0.00000}}
local KICK_LENGTH=0.53333
local SCENE_DISTANCE=3
local BAN_SPEED=2
local BLOOD_WAIT=0.23
local KICK_SPEED=1
local HEAD_VELOCITY=180
local KICK_AFTER=1.4
local function sceneSet(o,k,v)
pcall(function() o[k]=v end)
end
local function rayGround(pos,ignore)
local params=RaycastParams.new()
params.FilterType=Enum.RaycastFilterType.Exclude
params.FilterDescendantsInstances=ignore
local r=workspace:Raycast(pos+Vector3.new(0,8,0),Vector3.new(0,-120,0),params)
return r and r.Position or nil
end
local function groundAt(pos,ignore)
return rayGround(pos,ignore) or pos
end
local function partCF(p)
return CFrame.new(p.px,p.py,p.pz)*CFrame.fromEulerAnglesXYZ(math.rad(p.rx),math.rad(p.ry),math.rad(p.rz))
end
local function newPart(p,anchored)
local o=Instance.new(p.shape=="Wedge" and "WedgePart" or "Part")
if p.shape=="Ball" then o.Shape=Enum.PartType.Ball
elseif p.shape=="Cylinder" then o.Shape=Enum.PartType.Cylinder end
o.Name="FAPart"
o.Size=Vector3.new(math.max(p.sx,0.05),math.max(p.sy,0.05),math.max(p.sz,0.05))
o.Color=Color3.fromRGB(p.r,p.g,p.b)
o.Transparency=p.tr or 0
o.Reflectance=p.refl or 0
pcall(function() o.Material=Enum.Material[p.mat] end)
o.Anchored=anchored
o.CanCollide=false
o.CanTouch=false
o.CanQuery=false
o.Massless=true
if p.mt then
pcall(function()
local sm=Instance.new("SpecialMesh")
sm.MeshType=Enum.MeshType[p.mt]
if p.mesh and p.mesh~="" then sm.MeshId=p.mesh end
if p.tex and p.tex~="" then sm.TextureId=p.tex end
if p.mnx and p.mnx>0 and p.mny and p.mny>0 and p.mnz and p.mnz>0 then
sm.Scale=Vector3.new(p.sx/p.mnx,p.sy/p.mny,p.sz/p.mnz)
else
sm.Scale=Vector3.new(p.msx or 1,p.msy or 1,p.msz or 1)
end
sm.Offset=Vector3.new(p.mox or 0,p.moy or 0,p.moz or 0)
sm.VertexColor=Vector3.new(p.vx or 1,p.vy or 1,p.vz or 1)
sm.Parent=o
end)
end
return o
end
local function buildPropLive(d,char,folder)
local target=char:FindFirstChild(d.attach,true)
if d.attach=="Free" or not (target and target:IsA("BasePart")) then target=char:FindFirstChild("HumanoidRootPart") end
if not target then return nil end
local base=CFrame.new(d.px,d.py,d.pz)*CFrame.fromEulerAnglesXYZ(math.rad(d.rx),math.rad(d.ry),math.rad(d.rz))
local pivot=Instance.new("Part")
pivot.Name="FAPivot"
pivot.Size=Vector3.new(0.2,0.2,0.2)
pivot.Transparency=1
pivot.CanCollide=false
pivot.CanTouch=false
pivot.CanQuery=false
pivot.Massless=true
pivot.Anchored=false
pivot.CFrame=target.CFrame*base
local lv={base=base,parts={},pivot=pivot}
local items={pivot}
for i,p in ipairs(d.parts) do
local o=newPart(p,false)
local cf=partCF(p)
o.CFrame=pivot.CFrame*cf
local w=Instance.new("Weld")
w.Part0=pivot
w.Part1=o
w.C0=cf
w.Parent=o
lv.parts[i]={o=o,w=w}
items[#items+1]=o
end
local w=Instance.new("Weld")
w.Part0=target
w.Part1=pivot
w.C0=base
w.Parent=pivot
lv.w=w
for _,o in ipairs(items) do o.Parent=folder end
return lv
end
local function makeTracks(data)
local tracks={}
for name,keys in pairs(data) do
local list={}
for _,k in ipairs(keys) do
local es,ed=Enum.EasingStyle.Linear,Enum.EasingDirection.InOut
pcall(function()
es=Enum.EasingStyle[k[8]]
ed=Enum.EasingDirection[k[9]]
end)
list[#list+1]={t=k[1],cf=CFrame.new(k[2],k[3],k[4])*CFrame.fromEulerAnglesXYZ(math.rad(k[5]),math.rad(k[6]),math.rad(k[7])),es=es,ed=ed}
end
table.sort(list,function(a,b) return a.t<b.t end)
tracks[name]=list
end
return tracks
end
local function sampleTrack(list,t)
local n=#list
if t<=list[1].t then return list[1].cf end
if t>=list[n].t then return list[n].cf end
for i=2,n do
local b=list[i]
if t<=b.t then
local a=list[i-1]
local span=b.t-a.t
local alpha=span>0 and (t-a.t)/span or 1
return a.cf:Lerp(b.cf,TweenService:GetValue(alpha,b.es,b.ed))
end
end
return list[n].cf
end
local banTracks=makeTracks(BAN_DATA)
local kickTracks=makeTracks(KICK_DATA)
local dummyTemplate=nil
local templateBuilding=false
local function description()
local d=Instance.new("HumanoidDescription")
for k,v in pairs(SC.Props) do pcall(function() d[k]=v end) end
pcall(function() d:SetAccessories({},true) end)
return d
end
local function validModel(m)
return m and m:FindFirstChildOfClass("Humanoid") and m:FindFirstChild("HumanoidRootPart") and m:FindFirstChild("Head")
end
local function addClothes(m)
if SC.Props.Shirt>0 and not m:FindFirstChildOfClass("Shirt") then
local s=Instance.new("Shirt")
s.ShirtTemplate="rbxassetid://"..tostring(SC.Props.Shirt)
s.Parent=m
end
if SC.Props.Pants>0 and not m:FindFirstChildOfClass("Pants") then
local p=Instance.new("Pants")
p.PantsTemplate="rbxassetid://"..tostring(SC.Props.Pants)
p.Parent=m
end
end
local function finalizeDummy(m)
local hum=m:FindFirstChildOfClass("Humanoid")
if hum then
hum.WalkSpeed=0
hum.JumpPower=0
hum.AutoRotate=false
local an=hum:FindFirstChildOfClass("Animator")
if an then pcall(function() an:Destroy() end) end
end
addClothes(m)
pcall(function() ContentProvider:PreloadAsync({m}) end)
return m
end
local function buildTemplate()
local rig=Enum.HumanoidRigType.R6
for _=1,5 do
local ok,m=pcall(function() return Players:CreateHumanoidModelFromDescription(description(),rig) end)
if ok and validModel(m) then return finalizeDummy(m) end
if m then pcall(function() m:Destroy() end) end
task.wait(0.3)
end
local ok2,desc=pcall(function() return Players:GetHumanoidDescriptionFromUserId(SC.UserId) end)
if ok2 and desc then
for _=1,3 do
local ok,m=pcall(function() return Players:CreateHumanoidModelFromDescription(desc,rig) end)
if ok and validModel(m) then return finalizeDummy(m) end
if m then pcall(function() m:Destroy() end) end
task.wait(0.3)
end
end
return nil
end
local function ensureTemplate()
if dummyTemplate or templateBuilding then return end
templateBuilding=true
task.spawn(function()
dummyTemplate=buildTemplate()
templateBuilding=false
end)
end
local function waitTemplate(timeout)
local t0=tick()
ensureTemplate()
while not dummyTemplate and tick()-t0<timeout do
task.wait(0.1)
ensureTemplate()
end
return dummyTemplate
end
local function fxA(p)
return CFrame.new(p.ax,p.ay,p.az)*CFrame.fromEulerAnglesXYZ(math.rad(p.arx),math.rad(p.ary),math.rad(p.arz))
end
local function fxB(p)
return CFrame.new(p.bx,p.by,p.bz)*CFrame.fromEulerAnglesXYZ(math.rad(p.brx),math.rad(p.bry),math.rad(p.brz))
end
local function fxOrigin(f,char,live,fxFolder)
local root=char:FindFirstChild("HumanoidRootPart")
if not root then return nil end
local frame=root.CFrame
local lv=f.mode=="Prop" and f.follow and live["P:"..f.follow]
if lv then frame=lv.w.Part0.CFrame*lv.w.C0 end
local pos=(frame*CFrame.new(f.ox,f.oy,f.oz)).Position
if f.ground then pos=groundAt(pos,{char,fxFolder,LocalPlayer.Character})+Vector3.new(0,f.lift,0) end
local _,yaw=root.CFrame:ToEulerAnglesYXZ()
return CFrame.new(pos)*CFrame.Angles(0,yaw,0)
end
local function spawnFx(f,char,live,fxFolder,active)
if #f.parts==0 then return end
local o=fxOrigin(f,char,live,fxFolder)
if not o then return end
local es,ed=Enum.EasingStyle.Quad,Enum.EasingDirection.Out
pcall(function()
es=Enum.EasingStyle[f.ease]
ed=Enum.EasingDirection[f.dir]
end)
local inst={f=f,o=o,age=0,es=es,ed=ed,items={},maxdl=0}
for i,p in ipairs(f.parts) do
if i>80 then break end
local part=newPart(p,true)
local a=fxA(p)
part.CFrame=o*a
part.Transparency=1
part.Parent=fxFolder
local dl=p.dl or 0
if dl>inst.maxdl then inst.maxdl=dl end
inst.items[#inst.items+1]={part=part,a=a,b=fxB(p),dl=dl,tr=p.tr or 0}
end
inst.total=inst.maxdl+f.dur+f.hold+f.fade
active[#active+1]=inst
while #active>40 do
local old=table.remove(active,1)
for _,it in ipairs(old.items) do pcall(function() it.part:Destroy() end) end
end
end
local function stepFx(active,dt)
for i=#active,1,-1 do
local inst=active[i]
local f=inst.f
inst.age=inst.age+dt
local age=inst.age
if age>=inst.total then
for _,it in ipairs(inst.items) do pcall(function() it.part:Destroy() end) end
table.remove(active,i)
else
for _,it in ipairs(inst.items) do
pcall(function()
local pa=age-it.dl
if pa<0 then
it.part.Transparency=1
else
local a=f.dur>0 and math.clamp(pa/f.dur,0,1) or 1
local e=TweenService:GetValue(a,inst.es,inst.ed)
local fs=f.dur+f.hold
local fa=0
if pa>fs then fa=f.fade>0 and math.clamp((pa-fs)/f.fade,0,1) or 1 end
it.part.CFrame=inst.o*it.a:Lerp(it.b,e)
it.part.Transparency=it.tr+(1-it.tr)*fa
end
end)
end
end
end
end
local function clearFx(active)
for i=#active,1,-1 do
for _,it in ipairs(active[i].items) do pcall(function() it.part:Destroy() end) end
table.remove(active,i)
end
end
local function crossed(prev,cur,wrapped,ft)
if wrapped then return ft>prev or ft<=cur end
return ft>prev and ft<=cur
end
local function squashPlayer(char)
local root=char:FindFirstChild("HumanoidRootPart")
if not root then return end
local hum=char:FindFirstChildOfClass("Humanoid")
if hum then
local anim=hum:FindFirstChildOfClass("Animator")
if anim then
for _,tr in ipairs(anim:GetPlayingAnimationTracks()) do pcall(function() tr:AdjustSpeed(0) end) end
end
end
local params=RaycastParams.new()
params.FilterType=Enum.RaycastFilterType.Exclude
params.FilterDescendantsInstances={char}
local ray=workspace:Raycast(root.Position,Vector3.new(0,-30,0),params)
local groundY=ray and ray.Position.Y or (root.Position.Y-3)
for _,d in ipairs(char:GetDescendants()) do
if d:IsA("Motor6D") then pcall(function() d:Destroy() end) end
end
for _,d in ipairs(char:GetDescendants()) do
if d:IsA("BasePart") and d.Name~="HumanoidRootPart" then
local oldCF=d.CFrame
local oldSize=d.Size
local rot=oldCF-oldCF.Position
d.Anchored=true
d.CanCollide=false
local newSize=Vector3.new(math.max(oldSize.X*1.7,0.1),math.max(oldSize.Y*0.15,0.05),math.max(oldSize.Z*1.7,0.1))
d.Size=newSize
local y=groundY+newSize.Y/2+0.03
d.CFrame=CFrame.new(oldCF.Position.X,y,oldCF.Position.Z)*rot
end
end
end
local function spawnBlood(center)
local folder=Instance.new("Folder")
folder.Name="BloodFX"
folder.Parent=workspace
local count=26
for i=1,count do
local p=Instance.new("Part")
p.Name="Blood"
p.Size=Vector3.new(0.35,0.35,0.35)
p.Color=Color3.fromRGB(150,8,8)
p.Material=Enum.Material.SmoothPlastic
p.CanCollide=false
p.CanTouch=false
p.CanQuery=false
p.Anchored=false
p.Massless=true
local baseAngle=(i/count)*math.pi*2
local angle=baseAngle+(math.random()-0.5)*0.7
local radius=1.2+math.random()*2.8
local px=center.X+math.cos(angle)*radius
local pz=center.Z+math.sin(angle)*radius
local py=center.Y-1.4+math.random()*0.3
p.CFrame=CFrame.new(px,py,pz)*CFrame.Angles(math.random()*math.pi*2,math.random()*math.pi*2,math.random()*math.pi*2)
p.Parent=folder
local upV=5+math.random()*8
local outV=radius*0.8
p.AssemblyLinearVelocity=Vector3.new(math.cos(angle)*outV,upV,math.sin(angle)*outV)
p.AssemblyAngularVelocity=Vector3.new((math.random()-0.5)*20,(math.random()-0.5)*20,(math.random()-0.5)*20)
task.delay(BLOOD_WAIT,function()
if p and p.Parent then
pcall(function() TweenService:Create(p,TweenInfo.new(0.15),{Transparency=1}):Play() end)
task.wait(0.18)
pcall(function() if p and p.Parent then p:Destroy() end end)
end
end)
end
task.delay(2,function() pcall(function() folder:Destroy() end) end)
end
local function startBanAnimation(model,onCrack)
local fxFolder=Instance.new("Folder")
fxFolder.Name="FakeAnimFX"
fxFolder.Parent=workspace
local active,motors,origs,live={},{},{},{}
local folder=nil
local elapsed,prevT=0,-1
local ending,freezing,fired=false,false,false
local conn
local function fullCleanup()
for m,c in pairs(origs) do pcall(function() m.C0=c end) end
live={}
if folder then pcall(function() folder:Destroy() end) folder=nil end
clearFx(active)
pcall(function() fxFolder:Destroy() end)
end
for _,d in ipairs(model:GetDescendants()) do
if d:IsA("Motor6D") and banTracks[d.Name] and not motors[d.Name] then
motors[d.Name]=d
origs[d]=d.C0
end
end
folder=Instance.new("Folder")
folder.Name="FakeAnimProps"
folder.Parent=model
for _,d in ipairs(BAN_PROPS) do pcall(function() live["P:"..d.name]=buildPropLive(d,model,folder) end) end
local function applyPose(t)
for name,m in pairs(motors) do
local list=banTracks[name]
if m.Parent and list and #list>0 then pcall(function() m.C0=origs[m]*sampleTrack(list,t) end) end
end
for key,v in pairs(live) do
local list=banTracks[key]
pcall(function()
if list and #list>0 then v.w.C0=v.base*sampleTrack(list,t)
else v.w.C0=v.base end
end)
end
end
conn=RunService.RenderStepped:Connect(function(dt)
dt=dt*BAN_SPEED
stepFx(active,dt)
if freezing then
if #active==0 then conn:Disconnect() end
return
end
if ending then
if #active==0 then conn:Disconnect() fullCleanup() end
return
end
elapsed=elapsed+dt
local t=elapsed
local finished=false
if elapsed>=BAN_LENGTH then t=BAN_LENGTH finished=true end
applyPose(t)
local wrapped=t<prevT
for _,f in ipairs(BAN_FXS) do
if crossed(prevT,t,wrapped,f.t) then
pcall(spawnFx,f,model,live,fxFolder,active)
if not fired and f.name=="hh" then
fired=true
applyPose(f.t)
freezing=true
prevT=t
if onCrack then task.spawn(onCrack) end
return
end
end
end
prevT=t
if finished then ending=true end
end)
end
playBanScene=function(reason)
task.delay(9,function() kickNow(reason) end)
local ok=pcall(function()
local char=LocalPlayer.Character
local root=char and char:FindFirstChild("HumanoidRootPart")
local hum=char and char:FindFirstChildOfClass("Humanoid")
if not root or not hum then error("no character") end
local tpl=waitTemplate(6)
if not tpl then error("no template") end
local model=tpl:Clone()
local mroot=model:FindFirstChild("HumanoidRootPart")
if not mroot then error("bad model") end
model.Name=SC.Name
mroot.Anchored=true
model.Parent=workspace
local cam=workspace.CurrentCamera
local dir=Vector3.new(cam.CFrame.LookVector.X,0,cam.CFrame.LookVector.Z)
if dir.Magnitude<0.1 then
local lv=root.CFrame.LookVector
dir=Vector3.new(lv.X,0,lv.Z)
end
if dir.Magnitude<0.01 then dir=Vector3.new(0,0,-1) end
dir=dir.Unit
local base=root.Position
local cpos=base+dir*SCENE_DISTANCE
model:PivotTo(CFrame.lookAt(cpos,Vector3.new(base.X,cpos.Y,base.Z)))
local bc,bs=model:GetBoundingBox()
local gp=rayGround(cpos,{char,model})
if gp then
local bottom=bc.Position.Y-bs.Y/2
model:PivotTo(model:GetPivot()+Vector3.new(0,gp.Y-bottom,0))
end
sceneSet(hum,"WalkSpeed",0)
sceneSet(hum,"JumpPower",0)
sceneSet(hum,"JumpHeight",0)
sceneSet(hum,"AutoRotate",false)
sceneSet(root,"AssemblyLinearVelocity",Vector3.zero)
sceneSet(root,"CFrame",CFrame.lookAt(root.Position,Vector3.new(cpos.X,root.Position.Y,cpos.Z)))
sceneSet(root,"Anchored",true)
pcall(function()
local controls=require(LocalPlayer.PlayerScripts:FindFirstChild("PlayerModule")):GetControls()
controls:Disable()
end)
startBanAnimation(model,function()
pcall(function() squashPlayer(char) end)
local proot=char and char:FindFirstChild("HumanoidRootPart")
local bloodPos=proot and proot.Position or root.Position
pcall(function() spawnBlood(bloodPos) end)
task.wait(BLOOD_WAIT)
kickNow(reason)
end)
end)
if not ok then kickNow(reason) end
end
local function launchHead()
local c=LocalPlayer.Character
local head=c and c:FindFirstChild("Head")
if not head then return end
for _,d in ipairs(c:GetDescendants()) do
if d:IsA("Motor6D") and d.Name=="Neck" then d:Destroy() break end
end
head.Anchored=false
head.CanCollide=true
head.Massless=false
local cam=workspace.CurrentCamera
local rightDir=cam.CFrame.RightVector
rightDir=Vector3.new(rightDir.X,0,rightDir.Z)
if rightDir.Magnitude<0.01 then rightDir=Vector3.new(1,0,0) end
rightDir=rightDir.Unit
local dir=(rightDir+Vector3.new(0,0.4,0)).Unit
head.AssemblyLinearVelocity=dir*HEAD_VELOCITY
head.AssemblyAngularVelocity=Vector3.new(math.random(-30,30),math.random(-30,30),math.random(-30,30))
end
playKickScene=function(reason)
task.delay(10,function() kickNow(reason) end)
local ok=pcall(function()
local c=LocalPlayer.Character
local hrp=c and c:FindFirstChild("HumanoidRootPart")
if not hrp then error("no character") end
local tpl=waitTemplate(6)
if not tpl then error("no template") end
local playerCF=hrp.CFrame
local back=-playerCF.LookVector
back=Vector3.new(back.X,0,back.Z)
if back.Magnitude<0.01 then back=Vector3.new(0,0,1) end
back=back.Unit
local dummyPos=playerCF.Position+back*SCENE_DISTANCE
local dummy=tpl:Clone()
dummy.Name="KickDummy"
dummy.Parent=workspace
local dHRP=dummy:FindFirstChild("HumanoidRootPart")
if dHRP then
dHRP.Anchored=true
dHRP.CFrame=CFrame.lookAt(dummyPos,Vector3.new(playerCF.Position.X,dummyPos.Y,playerCF.Position.Z))
end
local motors,origs,live={},{},{}
for _,d in ipairs(dummy:GetDescendants()) do
if d:IsA("Motor6D") and kickTracks[d.Name] and not motors[d.Name] then
motors[d.Name]=d
origs[d]=d.C0
end
end
local propFolder=Instance.new("Folder")
propFolder.Name="DummyProps"
propFolder.Parent=dummy
for _,d in ipairs(KICK_PROPS) do
pcall(function()
local lv=buildPropLive(d,dummy,propFolder)
if lv then live["P:"..d.name]=lv end
end)
end
local elapsed=0
local conn
conn=RunService.RenderStepped:Connect(function(dt)
elapsed=elapsed+dt*KICK_SPEED
local t=math.min(elapsed,KICK_LENGTH)
for name,m in pairs(motors) do
local list=kickTracks[name]
if m.Parent and list and #list>0 then pcall(function() m.C0=origs[m]*sampleTrack(list,t) end) end
end
for key,v in pairs(live) do
local list=kickTracks[key]
pcall(function()
if list and #list>0 then v.w.C0=v.base*sampleTrack(list,t)
else v.w.C0=v.base end
end)
end
if elapsed>=KICK_LENGTH then
conn:Disconnect()
pcall(launchHead)
task.delay(KICK_AFTER,function() kickNow(reason) end)
end
end)
end)
if not ok then kickNow(reason) end
end
preloadScenes=function()
task.spawn(function()
local tests={}
local seen={}
for _,prop in ipairs(KICK_PROPS) do
for _,p in ipairs(prop.parts) do
local key=tostring(p.mesh)..tostring(p.tex)
if not seen[key] then
seen[key]=true
local tp=Instance.new("Part")
tp.Size=Vector3.one
tp.Transparency=1
tp.CanCollide=false
tp.Anchored=true
tp.CFrame=CFrame.new(0,-1000,0)
tp.Parent=workspace
local sm=Instance.new("SpecialMesh")
sm.MeshType=Enum.MeshType.FileMesh
if p.mesh and p.mesh~="" then sm.MeshId=p.mesh end
if p.tex and p.tex~="" then sm.TextureId=p.tex end
sm.Parent=tp
table.insert(tests,tp)
end
end
end
pcall(function() ContentProvider:PreloadAsync(tests) end)
for _,t in ipairs(tests) do pcall(function() t:Destroy() end) end
ensureTemplate()
end)
end
end
local sgui=new("ScreenGui",{Name="ChatUI",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=9999,ZIndexBehavior=Enum.ZIndexBehavior.Sibling})
-- Use the executor UI container when available; otherwise parent to PlayerGui.
local guiParent=nil
if type(gethui)=="function" then
 local ok,parent=pcall(gethui)
 if ok then guiParent=parent end
end
if not guiParent then
 guiParent=LocalPlayer:WaitForChild("PlayerGui")
end
sgui.Parent=guiParent
-- Loading overlay: appears immediately and fades away gently after five seconds.
local loading=new("Frame",{Name="LoadingOverlay",BackgroundColor3=Color3.fromRGB(12,38,28),BackgroundTransparency=0,BorderSizePixel=0,Size=UDim2.fromScale(1,1),ZIndex=500},sgui)
local loadingGradient=new("UIGradient",{Color=ColorSequence.new({
 ColorSequenceKeypoint.new(0,Color3.fromRGB(8,35,26)),
 ColorSequenceKeypoint.new(0.52,Color3.fromRGB(18,54,38)),
 ColorSequenceKeypoint.new(1,Color3.fromRGB(72,16,26))
}),Rotation=35},loading)
new("UIStroke",{Color=Color3.fromRGB(210,174,91),Thickness=2,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},loading)
local loadingTitle=new("TextLabel",{BackgroundTransparency=1,TextTransparency=0,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.43),Size=UDim2.new(0.84,0,0,48),Font=Enum.Font.GothamBold,Text="JULIAN CHAT",TextSize=27,TextColor3=Color3.fromRGB(255,215,120),TextStrokeColor3=Color3.fromRGB(120,78,18),TextStrokeTransparency=0.45,ZIndex=501},loading)
local loadingText=new("TextLabel",{BackgroundTransparency=1,TextTransparency=0,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.53),Size=UDim2.new(0.9,0,0,30),Font=Enum.Font.GothamMedium,Text="جار تحميل الشات...",TextSize=16,TextColor3=Color3.fromRGB(245,250,242),ZIndex=501},loading)
local loadingSubtitle=new("TextLabel",{BackgroundTransparency=1,TextTransparency=0,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.61),Size=UDim2.new(0.9,0,0,22),Font=Enum.Font.GothamBold,Text="BLACK & GOLD EDITION",TextSize=10,TextColor3=Color3.fromRGB(225,190,112),ZIndex=501},loading)
-- Animated snowfall on the loading screen: flakes continuously fall from above.
task.spawn(function()
 task.wait(0.1)
 for i=1,16 do
  task.spawn(function()
   local flake=new("TextLabel",{Name="LoadingSnowflake"..i,BackgroundTransparency=1,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromOffset(math.random(0,math.max(1,loading.AbsoluteSize.X)),math.random(-loading.AbsoluteSize.Y,0)),Size=UDim2.fromOffset(24,24),Font=Enum.Font.GothamBold,Text="❄",TextSize=math.random(12,21),TextColor3=Color3.fromRGB(225,242,255),TextTransparency=math.random(8,25)/100,Rotation=math.random(0,360),ZIndex=502},loading)
   while loading and loading.Parent and flake and flake.Parent do
    local bounds=loading.AbsoluteSize
    if bounds.X<=0 or bounds.Y<=0 then task.wait(0.2) else
     local startX=math.random(0,bounds.X)
     local drift=math.random(-65,65)
     flake.Position=UDim2.fromOffset(startX,-30)
     flake.Rotation=math.random(0,360)
     local fall=TweenService:Create(flake,TweenInfo.new(math.random(5,9),Enum.EasingStyle.Linear),{Position=UDim2.fromOffset(math.clamp(startX+drift,0,bounds.X),bounds.Y+35),Rotation=flake.Rotation+math.random(180,540)})
     fall:Play()
     fall.Completed:Wait()
    end
   end
   pcall(function() flake:Destroy() end)
  end)
  task.wait(0.12)
 end
end)
local function showToast(message,color)
    toastCount+=1
    local toastDuration=toastCount==1 and 5 or 3
    local toast=new("Frame",{Name="JoyToast",AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-18,1,-18),Size=UDim2.fromOffset(260,54),BackgroundColor3=Color3.fromRGB(12,12,12),BackgroundTransparency=0.08,BorderSizePixel=0,ZIndex=600},sgui)
    new("UICorner",{CornerRadius=UDim.new(0,10)},toast)
    new("UIStroke",{Color=color or Color3.fromRGB(86,190,125),Thickness=1.5},toast)
    local accent=new("Frame",{BackgroundColor3=color or Color3.fromRGB(86,190,125),BorderSizePixel=0,Size=UDim2.new(0,4,1,-12),Position=UDim2.fromOffset(7,6),ZIndex=601},toast)
    new("UICorner",{CornerRadius=UDim.new(1,0)},accent)
    new("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(18,0),Size=UDim2.new(1,-26,1,0),Font=Enum.Font.GothamMedium,Text=tostring(message),TextSize=13,TextColor3=Color3.fromRGB(245,245,245),TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=601},toast)
    toast.Position=UDim2.new(1,280,1,-18)
    TweenService:Create(toast,TweenInfo.new(0.3,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Position=UDim2.new(1,-18,1,-18)}):Play()
    task.delay(toastDuration,function()
        if toast and toast.Parent then
            TweenService:Create(toast,TweenInfo.new(0.35),{BackgroundTransparency=1,Position=UDim2.new(1,280,1,-18)}):Play()
            task.wait(0.4)
            pcall(function() toast:Destroy() end)
        end
    end)
end
local function showTopNotice(message,color)
    local notice=new("Frame",{Name="JoyStartupNotice",AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,-88),Size=UDim2.new(0.9,0,0,58),BackgroundColor3=Color3.fromRGB(10,10,10),BackgroundTransparency=0.04,BorderSizePixel=0,ZIndex=700},sgui)
    new("UICorner",{CornerRadius=UDim.new(0,12)},notice)
    new("UIStroke",{Color=color or Color3.fromRGB(86,190,125),Thickness=2},notice)
    new("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(12,0),Size=UDim2.new(1,-24,1,0),Font=Enum.Font.GothamBold,Text=tostring(message),TextSize=14,TextColor3=Color3.fromRGB(245,245,245),TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Center,ZIndex=701},notice)
    TweenService:Create(notice,TweenInfo.new(0.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Position=UDim2.new(0.5,0,0,12)}):Play()
    task.delay(5,function()
        if notice and notice.Parent then
            TweenService:Create(notice,TweenInfo.new(0.3,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{Position=UDim2.new(0.5,0,0,-88),BackgroundTransparency=1}):Play()
            task.wait(0.35)
            pcall(function() notice:Destroy() end)
        end
    end)
end
-- Optional cinematic web-inspired entrance effect (visual UI only; no avatar movement).
local function playWebIntro()
    if settings.webIntro==false or not alive or not sgui or not sgui.Parent then return end
    local overlay=new("Frame",{Name="JulianWebIntro",BackgroundColor3=Color3.fromRGB(3,3,5),BackgroundTransparency=0.12,BorderSizePixel=0,Size=UDim2.fromScale(1,1),ZIndex=800},sgui)
    local centerX,centerY=0.5,0.48
    local rays={}
    for i=1,8 do
        local ray=new("Frame",{Name="GoldWebRay"..i,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(centerX,centerY),Size=UDim2.new(0,0,0,2),Rotation=(i-1)*45,BackgroundColor3=Color3.fromRGB(235,185,82),BackgroundTransparency=0.12,BorderSizePixel=0,ZIndex=801},overlay)
        table.insert(rays,ray)
        TweenService:Create(ray,TweenInfo.new(0.55,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Size=UDim2.new(0.72,0,0,2)}):Play()
    end
    local ring=new("Frame",{Name="GoldWebRing",AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(centerX,centerY),Size=UDim2.fromOffset(12,12),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=802},overlay)
    new("UICorner",{CornerRadius=UDim.new(1,0)},ring)
    new("UIStroke",{Color=Color3.fromRGB(255,211,112),Thickness=2,Transparency=0.08},ring)
    TweenService:Create(ring,TweenInfo.new(0.75,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=UDim2.fromOffset(190,190)}):Play()
    local title=new("TextLabel",{Name="WebIntroTitle",BackgroundTransparency=1,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.48),Size=UDim2.new(0.9,0,0,52),Font=Enum.Font.GothamBlack,Text="JULIAN CHAT",TextSize=26,TextColor3=Color3.fromRGB(255,224,150),TextStrokeColor3=Color3.fromRGB(140,90,20),TextStrokeTransparency=0.35,TextTransparency=1,ZIndex=803},overlay)
    local sub=new("TextLabel",{BackgroundTransparency=1,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.56),Size=UDim2.new(0.9,0,0,24),Font=Enum.Font.GothamBold,Text="GOLD WEB ENTRY",TextSize=10,TextColor3=Color3.fromRGB(230,185,95),TextTransparency=1,ZIndex=803},overlay)
    TweenService:Create(title,TweenInfo.new(0.35),{TextTransparency=0}):Play()
    TweenService:Create(sub,TweenInfo.new(0.45),{TextTransparency=0}):Play()
    task.wait(1.45)
    if overlay and overlay.Parent then
        for _,obj in ipairs(overlay:GetDescendants()) do
            if obj:IsA("TextLabel") then TweenService:Create(obj,TweenInfo.new(0.3),{TextTransparency=1}):Play()
            elseif obj:IsA("Frame") then TweenService:Create(obj,TweenInfo.new(0.3),{BackgroundTransparency=1}):Play()
            elseif obj:IsA("UIStroke") then TweenService:Create(obj,TweenInfo.new(0.3),{Transparency=1}):Play() end
        end
        TweenService:Create(overlay,TweenInfo.new(0.35),{BackgroundTransparency=1}):Play()
        task.wait(0.4)
        pcall(function() overlay:Destroy() end)
    end
end

local function showAnnouncement(message)
    local toast=new("Frame",{Name="JoyAnnouncement",AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,-190),Size=UDim2.new(0.92,0,0,164),BackgroundColor3=Color3.fromRGB(8,8,8),BorderSizePixel=0,ZIndex=650},sgui)
    new("UICorner",{CornerRadius=UDim.new(0,12)},toast)
    new("UIStroke",{Color=Color3.fromRGB(86,190,125),Thickness=2},toast)
    new("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(10,8),Size=UDim2.new(1,-20,0,26),Font=Enum.Font.GothamBold,Text="رسالة من المطوّر جـوليان •",TextSize=14,TextColor3=Color3.fromRGB(86,190,125),TextXAlignment=Enum.TextXAlignment.Center,ZIndex=651},toast)
    new("TextLabel",{BackgroundTransparency=1,Position=UDim2.new(0,14,0,38),Size=UDim2.new(1,-28,1,-46),Font=Enum.Font.GothamMedium,Text=tostring(message or "نشتغل حالياً على تحديث جديد لـ JULIAN CHAT، راح يحمل مميزات حلوة وتحسينات مميزة، مع تطوير نظام المحادثات وإضافة مفاجآت جديدة تخلي تجربتكم أفضل.\n\nانتظرونا، القادم أجمل! 🤍"),TextSize=13,TextColor3=Color3.fromRGB(245,245,245),TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment=Enum.TextYAlignment.Center,ZIndex=651},toast)
    TweenService:Create(toast,TweenInfo.new(0.4,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Position=UDim2.new(0.5,0,0,12)}):Play()
    task.delay(10,function()
        if toast and toast.Parent then
            TweenService:Create(toast,TweenInfo.new(0.6,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{Position=UDim2.new(0.5,0,0,-190),BackgroundTransparency=1}):Play()
            task.wait(0.65)
            pcall(function() toast:Destroy() end)
        end
    end)
end

task.delay(5,function()
    if loading and loading.Parent then
        TweenService:Create(loading,TweenInfo.new(2.2,Enum.EasingStyle.Quad,Enum.EasingDirection.InOut),{BackgroundTransparency=1}):Play()
        TweenService:Create(loadingTitle,TweenInfo.new(2.2,Enum.EasingStyle.Quad,Enum.EasingDirection.InOut),{TextTransparency=1}):Play()
        TweenService:Create(loadingText,TweenInfo.new(2.2,Enum.EasingStyle.Quad,Enum.EasingDirection.InOut),{TextTransparency=1}):Play()
        TweenService:Create(loadingSubtitle,TweenInfo.new(2.2,Enum.EasingStyle.Quad,Enum.EasingDirection.InOut),{TextTransparency=1}):Play()
        task.wait(2.25)
        pcall(function() loading:Destroy() end)
    end
end)
-- Startup success notice appears after the loading overlay has faded out.
task.delay(7.35,function()
    if alive and sgui and sgui.Parent then playWebIntro() end
end)
task.delay(settings.webIntro and 9.5 or 7.4,function()
    if alive and sgui and sgui.Parent then
        showToast("تم تفعيل السكربت بنجاح",Color3.fromRGB(255,211,112))
    end
end)
task.delay(settings.webIntro and 9.7 or 7.6,function()
    if alive and sgui and sgui.Parent then showAnnouncement() end
end)
if not sgui.Parent then sgui.Parent=game:GetService("CoreGui") end
local function viewport()
local s=sgui.AbsoluteSize
if s.X<=0 or s.Y<=0 then
local cam=workspace.CurrentCamera
if cam then return cam.ViewportSize end
return Vector2.new(800,400)
end
return s
end
-- Lightweight optional snow effect; it is local-only and does not use network assets.
local snowEnabled=false
local snowflakes={}
local snowLayer=nil
local function setSnowEnabled(enabled)
 snowEnabled=enabled==true
 if not snowEnabled then
  for _,flake in ipairs(snowflakes) do pcall(function() flake:Destroy() end) end
  table.clear(snowflakes)
  return
 end
 if not snowLayer or #snowflakes>0 then return end
 local size=snowLayer.AbsoluteSize
 for i=1,18 do
  local flake=new("TextLabel",{Name="JulianSnowflake",BackgroundTransparency=1,Size=UDim2.fromOffset(18,18),Position=UDim2.fromOffset(math.random(0,math.max(1,size.X)),math.random(-size.Y,0)),Font=Enum.Font.GothamBold,Text="❄",TextSize=math.random(10,18),TextColor3=Color3.fromRGB(225,240,255),TextTransparency=0.18,ZIndex=25},snowLayer)
  table.insert(snowflakes,flake)
 end
 task.spawn(function()
  while alive and snowEnabled do
   local bounds=snowLayer and snowLayer.AbsoluteSize or Vector2.new(0,0)
   for _,flake in ipairs(snowflakes) do
    if flake and flake.Parent then
     local x=flake.Position.X.Offset+math.random(-2,2)
     local y=flake.Position.Y.Offset+math.random(2,5)
     if y>bounds.Y then y=math.random(-45,-10) x=math.random(0,math.max(1,bounds.X)) end
     flake.Position=UDim2.fromOffset(math.clamp(x,0,math.max(0,bounds.X-18)),y)
    end
   end
   task.wait(0.06)
  end
 end)
end
local function clampPos(x,y,w,h)
local vs=viewport()
return math.clamp(x,0,math.max(0,vs.X-w)),math.clamp(y,0,math.max(0,vs.Y-h))
end
local SIZES={small=Vector2.new(360,230),large=Vector2.new(430,330)}
local function currentSize()
return settings.large and SIZES.large or SIZES.small
end
local startSize=currentSize()
local startX,startY=clampPos(tonumber(settings.x) or 8,tonumber(settings.y) or 60,startSize.X,startSize.Y)
local panel=new("CanvasGroup",{Name="Panel",BackgroundColor3=C.panel,BackgroundTransparency=0,BorderSizePixel=0,Size=UDim2.fromOffset(startSize.X,startSize.Y),Position=UDim2.fromOffset(startX,startY)},sgui)
stroke(panel)
local header=new("Frame",{Name="Header",BackgroundColor3=C.header,BorderSizePixel=0,Size=UDim2.new(1,0,0,34)},panel)
local statusDot=new("Frame",{BackgroundColor3=C.green,BorderSizePixel=0,Size=UDim2.fromOffset(8,8),Position=UDim2.new(0,12,0.5,-4)},header)
new("UICorner",{CornerRadius=UDim.new(1,0)},statusDot)
local titleBox=new("Frame",{BackgroundTransparency=1,Position=UDim2.new(0,28,0,0),Size=UDim2.new(0,180,1,0)},header)
local logoTitle=new("TextLabel",{Name="JulianGoldPulseLogo",BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Font=Enum.Font.GothamBold,TextSize=14,TextColor3=Color3.fromRGB(255,215,125),TextStrokeColor3=Color3.fromRGB(130,85,20),TextStrokeTransparency=0.72,Text="JULIAN CHAT",TextXAlignment=Enum.TextXAlignment.Left},titleBox)
local logoGradient=new("UIGradient",{Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(255,239,175)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(210,151,45)),ColorSequenceKeypoint.new(1,Color3.fromRGB(255,222,130))}),Rotation=0},logoTitle)
-- Gentle breathing glow: the logo brightens and softens continuously without changing its size.
task.spawn(function()
 while alive and logoTitle.Parent do
  local up=TweenService:Create(logoTitle,TweenInfo.new(1.15,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{TextColor3=Color3.fromRGB(255,239,180),TextStrokeTransparency=0.35})
  up:Play(); up.Completed:Wait()
  if not alive or not logoTitle.Parent then break end
  local down=TweenService:Create(logoTitle,TweenInfo.new(1.15,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{TextColor3=Color3.fromRGB(205,145,45),TextStrokeTransparency=0.72})
  down:Play(); down.Completed:Wait()
 end
end)
local clockLabel=new("TextLabel",{Name="HeaderClock",BackgroundTransparency=1,AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),Size=UDim2.fromOffset(92,22),Font=Enum.Font.GothamMedium,TextSize=11,TextColor3=C.dim,Text="--:--",TextXAlignment=Enum.TextXAlignment.Right},header)
local holidayTag=new("TextLabel",{Name="GoldEditionTag",BackgroundTransparency=1,Position=UDim2.new(1,-112,0.5,0),AnchorPoint=Vector2.new(1,0.5),Size=UDim2.fromOffset(112,18),Font=Enum.Font.GothamBold,TextSize=9,TextColor3=Color3.fromRGB(235,195,105),Text="GOLD EDITION ✦",TextXAlignment=Enum.TextXAlignment.Right},header)
-- Subtle animated gold lights along the header's lower edge.
local christmasLightColors={
 Color3.fromRGB(255,205,95),Color3.fromRGB(185,125,35),
 Color3.fromRGB(255,225,145),Color3.fromRGB(125,82,24)
}
local christmasLightObjects={}
task.spawn(function()
 local phase=0
 while alive and header.Parent do
  phase=phase+0.22
  for i,obj in ipairs(christmasLightObjects) do
   if obj and obj.Parent then
    local wave=(math.sin(phase+i*0.65)+1)/2
    obj.BackgroundTransparency=0.08+wave*0.48
   end
  end
  task.wait(0.08)
 end
end)
for i=1,12 do
 local light=Instance.new("Frame")
 light.Name="GoldHeaderLight"
 light.BorderSizePixel=0
 light.BackgroundColor3=christmasLightColors[(i-1)%#christmasLightColors+1]
 light.Size=UDim2.fromOffset(4,4)
 light.Position=UDim2.new((i-1)/12,3,1,-3)
 light.ZIndex=5
 light.Parent=header
 table.insert(christmasLightObjects,light)
 local corner=Instance.new("UICorner")
 corner.CornerRadius=UDim.new(1,0)
 corner.Parent=light
end
task.spawn(function()
 while alive and clockLabel and clockLabel.Parent do
  clockLabel.Text=os.date("%H:%M  %d/%m")
  task.wait(1)
 end
end)
local sidebar=new("ScrollingFrame",{Name="Sidebar",BackgroundColor3=Color3.fromRGB(0,0,0),BackgroundTransparency=0,BorderSizePixel=0,Position=UDim2.new(0,0,0,34),Size=UDim2.new(0,78,1,-34),CanvasSize=UDim2.new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollBarThickness=3,ScrollBarImageColor3=Color3.fromRGB(90,175,255)},panel)
new("UIStroke",{Color=Color3.fromRGB(35,75,52),Thickness=1},sidebar)
local sideLayout=new("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,5),HorizontalAlignment=Enum.HorizontalAlignment.Center},sidebar)
pad(sidebar,5,5,12,6)
local function sideButton(label,icon,order)
 local palette={Color3.fromRGB(5,5,5),Color3.fromRGB(5,5,5),Color3.fromRGB(5,5,5),Color3.fromRGB(5,5,5),Color3.fromRGB(5,5,5),Color3.fromRGB(5,5,5)}
 local baseColor=palette[(order-1)%#palette+1]
 local b=new("TextButton",{Name="Side_"..tostring(order).."_"..label,BackgroundColor3=baseColor,BorderSizePixel=0,Size=UDim2.fromOffset(48,40),Font=Enum.Font.GothamSemibold,TextSize=21,TextColor3=C.text,Text=icon,AutoButtonColor=false,LayoutOrder=order},sidebar)
 b:SetAttribute("ButtonLabel",label)
 new("UICorner",{CornerRadius=UDim.new(0,12)},b)
 new("UIStroke",{Color=Color3.fromRGB(65,65,65),Thickness=1.2},b)
 local sheen=new("UIGradient",{Enabled=false},b)
 b.MouseEnter:Connect(function() TweenService:Create(b,TweenInfo.new(0.12),{BackgroundColor3=C.accent}):Play() end)
 b.MouseLeave:Connect(function() TweenService:Create(b,TweenInfo.new(0.18),{BackgroundColor3=C.sidebar or Color3.fromRGB(5,5,5),Size=UDim2.fromOffset(48,40)}):Play() end)
 b.MouseButton1Down:Connect(function() TweenService:Create(b,TweenInfo.new(0.08),{Size=UDim2.fromOffset(44,37)}):Play() end)
 b.MouseButton1Up:Connect(function() TweenService:Create(b,TweenInfo.new(0.12,Enum.EasingStyle.Back),{Size=UDim2.fromOffset(48,40)}):Play() end)
 return b
end
local hideBtn=sideButton("اخفاء القائمة","◀",1)
local sizeBtn=sideButton("الحجم","⤢",2)
local soundBtn=sideButton("الصوت",settings.sound and "🔊" or "🔇",3)
local menuBtn=sideButton("التعليمات","ℹ️",4)
local onlineBtn=sideButton("المتصلون","👥",5)
local musicBtn=sideButton("الموسيقى","🎵",7)
local themeBtn=sideButton("الثيمات","🎨",8)
local profileBtn=sideButton("ملفي","👤",9)
local changePhotoBtn=sideButton("تغيير الصورة","🖼️",6)
local statusBtn=sideButton("حالتي","🟢",10)
local friendsBtn=sideButton("المفضلة","⭐",11)
local reactBtn=sideButton("تفاعلات","💟",12)
local developerBtn=sideButton("معلومات المطوّر","👑",13)
developerBtn.TextSize=23
-- Additional quick-access tools requested for the JULIAN CHAT sidebar.
local quickChatBtn=sideButton("دردشة سريعة","✉️",14)
local notificationsBtn=sideButton("الإشعارات",settings.notifications and "🔔" or "🔕",15)
local settingsBtn=sideButton("الإعدادات","⚙️",16)
local historyBtn=sideButton("سجل المحادثات","🕘",17)
local supportBtn=sideButton("المساعدة والدعم","❔",18)
-- ثابت وواضح: حدود رمادية هادئة بدون وميض أو تغبيش.
for _,button in ipairs(sidebar:GetChildren()) do
 if button:IsA("TextButton") then
  local outline=button:FindFirstChildOfClass("UIStroke")
  if outline then outline.Color=Color3.fromRGB(72,72,72) end
 end
end
local scroll=new("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.new(0,84,0,40),Size=UDim2.new(1,-90,1,-92),CanvasSize=UDim2.new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollBarThickness=3,ScrollBarImageColor3=Color3.fromRGB(86,190,125),ScrollBarImageTransparency=0.25},panel)
pad(scroll,6,6,4,4)
snowLayer=new("Frame",{Name="ChatSnowLayer",BackgroundTransparency=1,BorderSizePixel=0,Position=scroll.Position,Size=scroll.Size,ClipsDescendants=true,ZIndex=24},panel)
-- Start the local-only Christmas snowfall automatically.
setSnowEnabled(true)
new("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,3)},scroll)
local typingLabel=new("TextLabel",{BackgroundTransparency=1,Position=UDim2.new(0,88,1,-52),Size=UDim2.new(1,-96,0,16),Font=Enum.Font.Gotham,TextSize=11,TextColor3=C.dim,TextXAlignment=Enum.TextXAlignment.Left,Text=""},panel)
local inputRow=new("Frame",{BackgroundTransparency=1,Position=UDim2.new(0,82,1,-36),Size=UDim2.new(1,-86,0,36)},panel)
local input=new("TextBox",{BackgroundColor3=C.input,BorderSizePixel=0,Position=UDim2.new(0,4,0,4),Size=UDim2.new(1,-106,1,-8),Font=Enum.Font.Gotham,TextSize=13,TextColor3=C.text,PlaceholderText="اكتب رسالة...",PlaceholderColor3=C.dim,Text="",ClearTextOnFocus=false,TextXAlignment=Enum.TextXAlignment.Left},inputRow)
pad(input,8,8,0,0)
stroke(input)
local sendBtn=new("TextButton",{BackgroundColor3=C.accent,BorderSizePixel=0,Position=UDim2.new(1,-54,0,4),Size=UDim2.new(0,48,1,-8),Font=Enum.Font.GothamBold,TextSize=22,TextColor3=Color3.new(1,1,1),Text="➤",AutoButtonColor=true},inputRow)
new("UICorner",{CornerRadius=UDim.new(0,7)},sendBtn)
local cancelWhisperBtn=new("TextButton",{BackgroundColor3=C.input,BorderSizePixel=0,Position=UDim2.new(1,-154,0,4),Size=UDim2.new(0,44,1,-8),Font=Enum.Font.Gotham,TextSize=20,TextColor3=C.dim,Text="🌐",Visible=false},inputRow)
stroke(cancelWhisperBtn)
local miniBtn=new("TextButton",{Name="Mini",BackgroundColor3=C.header,BackgroundTransparency=0.05,BorderSizePixel=0,Size=UDim2.fromOffset(40,40),Position=UDim2.fromOffset(startX,startY),Font=Enum.Font.GothamMedium,TextSize=20,TextColor3=C.text,Text="💬",Visible=false,AutoButtonColor=false},sgui)
stroke(miniBtn)
local badge=new("TextLabel",{BackgroundColor3=C.red,BorderSizePixel=0,Size=UDim2.fromOffset(16,16),Position=UDim2.new(1,-12,0,-4),Font=Enum.Font.GothamBold,TextSize=10,TextColor3=Color3.new(1,1,1),Text="0",Visible=false,ZIndex=3},miniBtn)
local notifySound=new("Sound",{SoundId="rbxassetid://6861693913",Volume=0.5},SoundService)
-- JOYCalm track using the Roblox audio asset ID supplied by the user.
local backgroundMusic=new("Sound",{Name="JOYChatCalmMusic",SoundId="rbxassetid://1848354536",Volume=0.18,Looped=true},SoundService)
local musicEnabled=false
local function httpGet(url)
local req=(syn and syn.request) or http_request or request or (http and http.request)
if req then
local ok,res=pcall(req,{Url=url,Method="GET"})
if ok and type(res)=="table" and type(res.Body)=="string" and (res.StatusCode==nil or res.StatusCode==200) then return res.Body end
end
local ok,body=pcall(function() return game:HttpGet(url) end)
if ok and type(body)=="string" then return body end
return nil
end
local function imageExt(body)
if body:sub(1,4)=="\137PNG" then return ".png" end
if body:sub(1,2)=="\255\216" then return ".jpg" end
return nil
end
local function fetchImage(id)
local current=tostring(id)
for _=1,3 do
local body=httpGet("https://assetdelivery.roblox.com/v1/asset/?id="..current)
if not body or #body<8 then return nil end
local ext=imageExt(body)
if ext then return body,ext end
local nextId=body:match("id=(%d+)") or body:match("rbxassetid://(%d+)")
if not nextId or nextId==current then return nil end
current=nextId
end
return nil
end
local function useLogoFile(path)
local getAsset=getcustomasset or getsynasset
if not getAsset then return false end
local ok,url=pcall(getAsset,path)
if ok and type(url)=="string" and url~="" then
logo.Image=url
return true
end
return false
end
local function loadLogo()
if isfile then
for _,ext in ipairs({".png",".jpg"}) do
if isfile(LOGO_FILE..ext) and useLogoFile(LOGO_FILE..ext) then return end
end
end
if writefile then
for _,id in ipairs(LOGO_IDS) do
if not alive then return end
local body,ext=fetchImage(id)
if body then
local path=LOGO_FILE..ext
local saved=pcall(writefile,path,body)
if saved and useLogoFile(path) then return end
end
end
end
for _,id in ipairs(LOGO_IDS) do
if not alive then return end
logo.Image="rbxassetid://"..id
local good=false
pcall(function()
ContentProvider:PreloadAsync({logo},function(_,status) good=status==Enum.AssetFetchStatus.Success end)
end)
if good then return end
end
end
task.spawn(function() pcall(loadLogo) end)
preloadScenes()
local collapsed=false
local unread=0
local pendingSeen={}
local dragActive=false
local dragEndedAt=0
local lastTypingSend=0
local typingSent=false
local typingToken=0
local fadeToken=0
local lastSend=0
local lineOrder=0
local whisperTarget=nil
local onlineText=""
local autoScroll=true
local expectedY=0
local entries={}
local ownById={}
local processed={}
local online={}
local typingUsers={}
local profileImageId=nil
local profileImageIds={}
local avatarLabels={}
-- Firebase profile image sync (independent of the chat WebSocket server).
local function firebaseRequest(method,path,body)
 local req=(syn and syn.request) or http_request or request or (http and http.request)
 if not req then return false,nil end
 local ok,res=pcall(req,{
  Url=FIREBASE_URL..path..".json",
  Method=method,
  Headers={ ["Content-Type"]="application/json" },
  Body=body and HttpService:JSONEncode(body) or nil
 })
 if not ok or type(res)~="table" then return false,nil end
 local code=tonumber(res.StatusCode or res.Status or 0) or 0
 if code<200 or code>=300 then return false,nil end
 if type(res.Body)=="string" and res.Body~="" then
  local decodedOk,data=pcall(function() return HttpService:JSONDecode(res.Body) end)
  if decodedOk then return true,data end
 end
 return true,nil
end
local function saveProfileImage(username,imageId)
 return firebaseRequest("PUT","JOYProfiles/"..tostring(username),{imageId=tostring(imageId)})
end
local function syncProfileImages()
 local ok,data=firebaseRequest("GET","JOYProfiles")
 if not ok or type(data)~="table" then return end
 for username,profile in pairs(data) do
  local imageId=type(profile)=="table" and tostring(profile.imageId or "") or ""
  if tostring(username)~="" and imageId:match("^%d+$") then
   profileImageIds[tostring(username)]=imageId
   local avatar=avatarLabels[tostring(username)]
   if avatar and avatar.Parent then avatar.Image="rbxassetid://"..imageId end
  end
 end
end
task.spawn(function()
 task.wait(2)
 while alive do
  pcall(syncProfileImages)
  task.wait(15)
 end
end)
local function sendJson(t)
if not (socket and isConnected) then return false end
local ok=pcall(function() socket:Send(HttpService:JSONEncode(t)) end)
return ok
end
-- JULIAN CHAT global announcements through the authenticated Cloudflare WebSocket server.
local function postJoyAnnouncement(message)
 if not hasAuthed then return false end
 return sendJson({type="announcement",message=tostring(message)})
end

-- Automatic startup chat advertisement removed; top-screen update announcement remains.

local function touch()
fadeToken+=1
local my=fadeToken
TweenService:Create(panel,TweenInfo.new(0.15),{GroupTransparency=0}):Play()
task.delay(FADE_DELAY,function()
if my==fadeToken and alive and not dragActive and not input:IsFocused() then
TweenService:Create(panel,TweenInfo.new(0.6),{GroupTransparency=FADE_LEVEL}):Play()
end
end)
end
local function setWhisperTarget(name)
if name and name:lower()==LocalPlayer.Name:lower() and myRole~="owner" then return end
whisperTarget=name
if name then
input.Size=UDim2.new(1,-112,1,-8)
cancelWhisperBtn.Visible=true
sendBtn.BackgroundColor3=WHISPER
input.PlaceholderText="خاص إلى "..displayName(name).."..."
input:CaptureFocus()
else
input.Size=UDim2.new(1,-64,1,-8)
cancelWhisperBtn.Visible=false
sendBtn.BackgroundColor3=C.accent
input.PlaceholderText="اكتب رسالة..."
end
touch()
end
local function savePosition(target)
settings.x=target.Position.X.Offset
settings.y=target.Position.Y.Offset
writeJson(SETTINGS_FILE,settings)
end
local function makeDraggable(handle,target)
local active=false
local startPoint,startPos,moved
bind(handle.InputBegan,function(inp)
if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then
active=true
dragActive=true
moved=false
startPoint=inp.Position
startPos=target.Position
local c
c=inp.Changed:Connect(function()
if inp.UserInputState==Enum.UserInputState.End then
c:Disconnect()
active=false
dragActive=false
if moved then
dragEndedAt=tick()
savePosition(target)
end
touch()
end
end)
end
end)
bind(UserInputService.InputChanged,function(inp)
if active and (inp.UserInputType==Enum.UserInputType.MouseMovement or inp.UserInputType==Enum.UserInputType.Touch) then
local d=inp.Position-startPoint
if d.Magnitude>6 then moved=true end
if moved then
local x,y=clampPos(startPos.X.Offset+d.X,startPos.Y.Offset+d.Y,target.AbsoluteSize.X,target.AbsoluteSize.Y)
target.Position=UDim2.fromOffset(x,y)
end
end
end)
end
makeDraggable(header,panel)
makeDraggable(miniBtn,miniBtn)
local function scrollToBottom()
local y=math.max(0,scroll.AbsoluteCanvasSize.Y-scroll.AbsoluteSize.Y)
expectedY=y
scroll.CanvasPosition=Vector2.new(0,y)
end
bind(scroll:GetPropertyChangedSignal("CanvasPosition"),function()
local y=scroll.CanvasPosition.Y
if autoScroll and math.abs(y-expectedY)<2 then return end
local dist=scroll.AbsoluteCanvasSize.Y-scroll.AbsoluteSize.Y-y
autoScroll=dist<=8
end)
local function stickToBottom(force)
if force then autoScroll=true end
if not autoScroll then return end
task.spawn(function()
RunService.Heartbeat:Wait()
RunService.Heartbeat:Wait()
RunService.Heartbeat:Wait()
if alive and autoScroll and scroll.Parent then scrollToBottom() end
end)
end
local function makeLine(hasDots)
lineOrder+=1
local frame=new("Frame",{BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=lineOrder})
local body=new("Frame",{BackgroundTransparency=1,Position=UDim2.fromOffset(36,0),Size=UDim2.new(1,hasDots and -58 or -36,0,0),AutomaticSize=Enum.AutomaticSize.Y},frame)
new("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder},body)
local label=new("TextLabel",{BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,TextWrapped=true,RichText=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,Font=Enum.Font.Gotham,TextSize=13,TextColor3=C.text,Text="",LayoutOrder=1,TextTransparency=1},body)
pad(label,2,2,1,1)
frame.Parent=scroll
TweenService:Create(label,TweenInfo.new(0.2),{TextTransparency=0}):Play()
return frame,label,body
end
local function trimLines()
while #entries>MAX_LINES do
local e=table.remove(entries,1)
if e.id then ownById[e.id]=nil end
e.frame:Destroy()
end
end
local avatarCache={}
local avatarVipRings={}
local updateVipAvatarRing
updateVipAvatarRing=function(username)
 local avatar=avatarLabels[username]
 if not avatar or not avatar.Parent then return end
 local ring=avatarVipRings[username]
 local isVip=roleOf(username)=="vip"
 if isVip then
  if not ring or not ring.Parent then
   ring=new("Frame",{Name="VIPAvatarRing",BackgroundTransparency=1,BorderSizePixel=0,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0,16,0,17),Size=UDim2.fromOffset(36,36),ZIndex=avatar.ZIndex+2},avatar.Parent)
   new("UICorner",{CornerRadius=UDim.new(1,0)},ring)
   local stroke=new("UIStroke",{Color=Color3.fromRGB(255,190,55),Thickness=2.5,Transparency=0},ring)
   local gradient=new("UIGradient",{Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(255,239,160)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(205,133,25)),ColorSequenceKeypoint.new(1,Color3.fromRGB(255,220,105))}),Rotation=35},stroke)
   local inner=new("Frame",{Name="VIPInnerRing",BackgroundTransparency=1,BorderSizePixel=0,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(32,32),ZIndex=ring.ZIndex},ring)
   new("UICorner",{CornerRadius=UDim.new(1,0)},inner)
   new("UIStroke",{Color=Color3.fromRGB(255,238,174),Thickness=0.8,Transparency=0.12},inner)
   avatarVipRings[username]=ring
  end
  ring.Visible=true
 elseif ring then
  ring.Visible=false
 end
end
local function refreshVipAvatarRings()
 for username in pairs(avatarLabels) do updateVipAvatarRing(username) end
end
local function attachSenderAvatar(frame,username)
 local avatar=new("ImageLabel",{Name="SenderAvatar",BackgroundColor3=Color3.fromRGB(24,24,24),BorderSizePixel=0,Position=UDim2.fromOffset(1,2),Size=UDim2.fromOffset(30,30),Image="",ScaleType=Enum.ScaleType.Crop},frame)
 new("UICorner",{CornerRadius=UDim.new(1,0)},avatar)
 new("UIStroke",{Color=Color3.fromRGB(65,65,65),Thickness=1},avatar)
 avatarLabels[username]=avatar
 updateVipAvatarRing(username)
 local customId=profileImageIds[username]
 if customId then avatar.Image="rbxassetid://"..customId return end
 local cached=avatarCache[username]
 if cached then avatar.Image=cached return end
 task.spawn(function()
  local ok,userId=pcall(function() return Players:GetUserIdFromNameAsync(username) end)
  if not ok or not userId then return end
  local got,content=pcall(function() return Players:GetUserThumbnailAsync(userId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100) end)
  if got and content then
   avatarCache[username]=content
   if avatar and avatar.Parent then avatar.Image=content end
  end
 end)
end
local function renderMessage(e)
local stickerId=type(e.text)=="string" and e.text:match("^%[%[STICKER:(%d+)%]%]$") or nil
if stickerId and e.body then
 e.label.Visible=false
 if not e.stickerImage then
  e.stickerImage=new("ImageLabel",{Name="ChatSticker",BackgroundTransparency=1,Size=UDim2.fromOffset(92,92),Image="rbxassetid://"..stickerId,ScaleType=Enum.ScaleType.Fit,LayoutOrder=1},e.body)
 end
 return
end
if e.whisper then
local prefix=e.whisper=="out" and "خاص إلى " or "خاص من "
e.label.Text=string.format('<font color="%s"><b>%s%s</b></font>: %s  <font size="10" color="#6f7580">%s</font>',hex(WHISPER),prefix,esc(displayName(e.username)),esc(e.text),e.time)
return
end
local tag=""
local isVerifiedOwner=type(e.username)=="string" and e.username:lower()==OWNER_USERNAME:lower()
local assignedRole=roleOf(e.username)
-- Public role badges are rendered from roles supplied by the authenticated server.
if isVerifiedOwner then
 tag='<font color="#56be7d"><b>[المطور]</b></font> '
elseif assignedRole=="admin" then
 tag='<font color="#79b8ff"><b>[مشرف]</b></font> '
elseif assignedRole=="vip" then
 tag='<font color="#F5C451"><b>[VIP]</b></font> '
end
e.label.Text=string.format('%s<font color="%s"><b>%s</b></font>: <font color="%s">%s</font>  <font size="10" color="#6f7580">%s</font>',tag,hex(nameColor(e.username)),esc(displayName(e.username)),hex(nameColor(e.username)),esc(e.text),e.time)
if isVerifiedOwner then
 task.spawn(function()
  local started=os.clock()
  while alive and e.label and e.label.Parent and os.clock()-started<12 do
   local hue=(os.clock()*0.22)%1
   local rainbow=Color3.fromHSV(hue,0.9,1)
   local c=hex(rainbow)
   e.label.Text=string.format('%s<font color="%s"><b>%s</b></font>: <font color="%s">%s</font>  <font size="10" color="#6f7580">%s</font>',tag,c,esc(displayName(e.username)),c,esc(e.text),e.time)
   task.wait(0.12)
  end
 end)
end
end
local function updateSeen(e)
if not e.seenLabel then return end
local total=#e.seenOrder
if total==0 then
 e.seenLabel.Text="غير مقروءة"
 e.seenLabel.TextColor3=C.dim
 e.seenLabel.Visible=true
 return
end
local names={}
for i=1,math.min(2,total) do table.insert(names,tostring(e.seenOrder[i])) end
local text="مقروءة ✓ • "..table.concat(names,"، ")
if total>2 then text=text.." و"..(total-2).." آخرين" end
e.seenLabel.Text=text
e.seenLabel.TextColor3=C.green
e.seenLabel.Visible=true
end
local function refreshAll()
for _,e in ipairs(entries) do
if e.kind=="msg" then
renderMessage(e)
updateSeen(e)
end
end
end
local popup=nil
local function closePopup()
if popup then
popup:Destroy()
popup=nil
end
end
local function popupFrame(title,height)
closePopup()
local h=math.min(height,viewport().Y-20)
local f=new("Frame",{BackgroundColor3=C.panel,BorderSizePixel=0,Size=UDim2.fromOffset(250,h),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=20},sgui)
stroke(f)
local bar=new("Frame",{BackgroundColor3=C.header,BorderSizePixel=0,Size=UDim2.new(1,0,0,26),ZIndex=21},f)
new("TextLabel",{BackgroundTransparency=1,Position=UDim2.new(0,8,0,0),Size=UDim2.new(1,-64,1,0),Font=Enum.Font.GothamMedium,TextSize=12,TextColor3=C.text,TextXAlignment=Enum.TextXAlignment.Left,Text=title,ZIndex=22},bar)
local x=new("TextButton",{BackgroundTransparency=1,Position=UDim2.new(1,-54,0,0),Size=UDim2.new(0,54,1,0),Font=Enum.Font.Gotham,TextSize=11,TextColor3=C.dim,Text="إغلاق",ZIndex=22},bar)
x.MouseButton1Click:Connect(closePopup)
popup=f
return f
end
local function popupList(title,items,emptyText)
local f=popupFrame(title,26+12+math.max(1,#items)*32)
local sc=new("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.new(0,0,0,26),Size=UDim2.new(1,0,1,-26),CanvasSize=UDim2.new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3,ZIndex=21},f)
pad(sc,6,6,6,6)
new("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,4)},sc)
if #items==0 then
new("TextLabel",{BackgroundTransparency=1,Size=UDim2.new(1,0,0,28),Font=Enum.Font.Gotham,TextSize=12,TextColor3=C.dim,Text=emptyText or "لا يوجد",ZIndex=22},sc)
end
for i,it in ipairs(items) do
local b=new("TextButton",{BackgroundColor3=C.input,BorderSizePixel=0,Size=UDim2.new(1,0,0,28),Font=Enum.Font.Gotham,TextSize=12,TextColor3=it.dim and C.dim or C.text,Text=it.text,LayoutOrder=i,ZIndex=22,AutoButtonColor=true},sc)
stroke(b)
b.MouseButton1Click:Connect(function()
if popup==f then closePopup() end
if it.fn then it.fn() end
end)
end
end
local function popupText(title,text)
local f=popupFrame(title,280)
local sc=new("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.new(0,0,0,26),Size=UDim2.new(1,0,1,-26),CanvasSize=UDim2.new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3,ZIndex=21},f)
pad(sc,8,8,8,8)
new("TextLabel",{BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,Font=Enum.Font.Gotham,TextSize=12,TextColor3=C.text,Text=text,ZIndex=22},sc)
end
local function popupPrompt(title,placeholder,cb,allowEmpty)
local f=popupFrame(title,112)
local tb=new("TextBox",{BackgroundColor3=C.input,BorderSizePixel=0,Position=UDim2.new(0,8,0,34),Size=UDim2.new(1,-16,0,30),Font=Enum.Font.Gotham,TextSize=13,TextColor3=C.text,PlaceholderText=placeholder,PlaceholderColor3=C.dim,Text="",ClearTextOnFocus=false,ZIndex=21},f)
pad(tb,8,8,0,0)
stroke(tb)
local ok=new("TextButton",{BackgroundColor3=C.accent,BorderSizePixel=0,Position=UDim2.new(0,8,0,72),Size=UDim2.new(1,-16,0,30),Font=Enum.Font.GothamMedium,TextSize=12,TextColor3=Color3.new(1,1,1),Text="تأكيد",ZIndex=21},f)
local function confirm()
local v=tb.Text:match("^%s*(.-)%s*$")
if v=="" and not allowEmpty then return end
if popup==f then closePopup() end
cb(v)
end
ok.MouseButton1Click:Connect(confirm)
tb.FocusLost:Connect(function(enterPressed) if enterPressed then confirm() end end)
tb:CaptureFocus()
end
local function addSystem(text,color)
local frame,label=makeLine(false)
label.TextSize=12
label.Text=string.format('<font color="%s">%s</font>',color or "#8a909c",esc(text))
table.insert(entries,{kind="sys",frame=frame,label=label})
trimLines()
stickToBottom(false)
end
local function updateCount()
local n=0
for _,c in pairs(online) do if c>0 then n+=1 end end
onlineText=n>0 and ("متصل: "..n) or ""
end
local function updateBadge()
if unread>0 then
badge.Text=unread>9 and "9+" or tostring(unread)
badge.Visible=true
else
badge.Visible=false
end
end
local function flushSeen()
for _,id in ipairs(pendingSeen) do
sendJson({type="seen",messageId=id,username=LocalPlayer.Name})
end
pendingSeen={}
end
local function setCollapsed(v)
collapsed=v
if v then
miniBtn.Position=panel.Position
panel.Visible=false
miniBtn.Visible=true
else
local x,y=clampPos(miniBtn.Position.X.Offset,miniBtn.Position.Y.Offset,panel.AbsoluteSize.X,panel.AbsoluteSize.Y)
panel.Position=UDim2.fromOffset(x,y)
miniBtn.Visible=false
panel.Visible=true
unread=0
updateBadge()
flushSeen()
touch()
stickToBottom(false)
end
end
local function clip(text)
local fn=setclipboard or toclipboard or (syn and syn.write_clipboard)
if not fn then return false end
return (pcall(fn,text))
end
local function openDeveloperInfo()
 local f=popupFrame("معلومات المطوّر",250)
 local avatar=new("ImageLabel",{BackgroundColor3=Color3.fromRGB(18,18,18),BorderSizePixel=0,Position=UDim2.fromOffset(12,38),Size=UDim2.fromOffset(64,64),Image="",ScaleType=Enum.ScaleType.Crop,ZIndex=22},f)
 new("UICorner",{CornerRadius=UDim.new(1,0)},avatar)
 new("UIStroke",{Color=Color3.fromRGB(75,75,75),Thickness=1.3},avatar)
 task.spawn(function()
  local ok,url=pcall(function()
   local userId=Players:GetUserIdFromNameAsync(OWNER_USERNAME)
   return Players:GetUserThumbnailAsync(userId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size150x150)
  end)
  if ok and avatar and avatar.Parent then avatar.Image=url end
 end)
 new("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(86,40),Size=UDim2.new(1,-98,0,24),Font=Enum.Font.GothamBold,Text="JULIAN",TextSize=15,TextColor3=C.green,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=22},f)
 new("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(86,65),Size=UDim2.new(1,-98,0,30),Font=Enum.Font.Gotham,Text="صاحب ومطوّر JULIAN CHAT",TextSize=11,TextColor3=C.text,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=22},f)
 local socials={{label="Roblox",value="haAaiderz"},{label="Telegram",value="@J_0n_9"},{label="TikTok",value="i1q_8"}}
 for i,item in ipairs(socials) do
  local y=112+(i-1)*39
  new("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(12,y),Size=UDim2.fromOffset(68,30),Font=Enum.Font.GothamSemibold,Text=item.label,TextSize=11,TextColor3=C.text,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=22},f)
  local value=new("TextLabel",{BackgroundColor3=Color3.fromRGB(15,15,15),BorderSizePixel=0,Position=UDim2.fromOffset(78,y),Size=UDim2.new(1,-132,0,30),Font=Enum.Font.Gotham,Text=item.value,TextSize=11,TextColor3=C.text,ZIndex=22},f)
  new("UICorner",{CornerRadius=UDim.new(0,6)},value)
  local copy=new("TextButton",{BackgroundColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Position=UDim2.new(1,-48,0,y),Size=UDim2.fromOffset(36,30),Font=Enum.Font.GothamBold,Text="نسخ",TextSize=10,TextColor3=Color3.new(1,1,1),ZIndex=22},f)
  new("UICorner",{CornerRadius=UDim.new(0,6)},copy)
  new("UIStroke",{Color=Color3.fromRGB(55,55,55),Thickness=1},copy)
  copy.MouseButton1Click:Connect(function()
   if clip(item.value) then addSystem("تم نسخ "..item.label,"#56be7d") else addSystem("النسخ غير مدعوم بهذا المشغّل","#de5e56") end
  end)
 end
end
local function copyAll()
local lines={}
for _,e in ipairs(entries) do
if e.kind=="msg" and e.plain then table.insert(lines,e.plain) end
end
if #lines==0 then
addSystem("لا توجد رسائل للنسخ")
return
end
if clip(table.concat(lines,"\n")) then
addSystem("تم نسخ "..#lines.." رسالة","#56be7d")
else
addSystem("النسخ غير مدعوم في هذا المشغّل","#de5e56")
end
end
local function clearLines()
for _,e in ipairs(entries) do e.frame:Destroy() end
entries={}
ownById={}
end
local function resolveName(arg)
local low=arg:lower()
for name in pairs(online) do
if name:lower()==low or (userAliases[name] and userAliases[name]:lower()==low) then return name end
end
for name in pairs(online) do
if name:lower():sub(1,#low)==low then return name end
end
return arg
end
local function sendCommand(text)
if not isConnected then
addSystem("غير متصل حاليًا","#de5e56")
return
end
sendJson({type="message",username=LocalPlayer.Name,message=text})
end
local function askName(title,command)
popupPrompt(title,"اسم اللاعب",function(v) sendCommand(command.." "..v) end)
end
local function setMuted(name,value)
settings.muted[name:lower()]=value or nil
writeJson(SETTINGS_FILE,settings)
end
local openActions
-- Moderation UI is gated to authenticated owner sessions only.
local function openOnline()
local names={}
for name in pairs(online) do table.insert(names,name) end
table.sort(names,function(a,b) return a:lower()<b:lower() end)
local items={}
for _,name in ipairs(names) do
-- Keep role labels out of the public online-users list.
table.insert(items,{text=displayName(name),fn=function() openActions(name,nil) end})
end
popupList("المتصلون",items,"لا يوجد متصلون")
end
local function openQuickChat()
 local names={}
 for name,count in pairs(online) do
  if count>0 and name:lower()~=LocalPlayer.Name:lower() then table.insert(names,name) end
 end
 table.sort(names,function(a,b) return a:lower()<b:lower() end)
 local items={}
 for _,name in ipairs(names) do
  table.insert(items,{text="✉️ "..displayName(name),fn=function() setWhisperTarget(name) end})
 end
 popupList("ابدأ محادثة خاصة",items,"ماكو لاعبين متصلين حالياً")
end
local function openHistory()
 local items={}
 for i=#entries,1,-1 do
  local e=entries[i]
  if e.kind=="msg" and e.frame and e.frame.Parent then
   local line=tostring(e.plain or e.text or "رسالة")
   table.insert(items,{text=line:sub(1,72),fn=function()
    if e.frame and e.frame.Parent then
     local y=e.frame.AbsolutePosition.Y-scroll.AbsolutePosition.Y+scroll.CanvasPosition.Y
     scroll.CanvasPosition=Vector2.new(scroll.CanvasPosition.X,math.max(0,y))
    end
   end})
   if #items>=30 then break end
  end
 end
 popupList("سجل المحادثات — آخر الرسائل",items,"ماكو رسائل محفوظة بهالجلسة")
end
local function openMuted()
local items={}
for name in pairs(settings.muted) do
table.insert(items,{text=name.."  (إلغاء الكتم)",fn=function() setMuted(name,nil) openMuted() end})
end
table.sort(items,function(a,b) return a.text<b.text end)
popupList("المكتومون",items,"لا يوجد مكتومون")
end
local function openHelp()
local lines={"ملاحضةة // لكي تستطيع التكلم مع صديقك في الخاص فقط اضغط على يوزره ضغطة واحده "}
if myRole=="owner" then
 table.insert(lines,"")
 table.insert(lines,"أدوات المالك المتاحة:")
 table.insert(lines,"إرسال إعلان للجميع عبر Firebase (إذا كانت صلاحيات قاعدة البيانات مفعّلة).")
 table.insert(lines,"نسخ قائمة اللاعبين المتصلين.")
end
popupText(" التعليمات",table.concat(lines,"\n"))
end
local function isOwnerControlsEnabled()
 -- Owner privileges are enabled only after the server assigns the owner role.
 return hasAuthed==true and myRole=="owner"
end
local favouritePlayers=readJson(FAVOURITES_FILE,{}) or {}
local function openMenu()
-- Public controls only; moderation and chat-cleanup tools are owner-only.
local items={
 {text="🏆 إنجازاتي والأوسمة",fn=openAchievements},
 {text="📌 الرسائل المحفوظة",fn=openSavedMessages},
 {text="📊 إحصائيات الشات",fn=function()
  local onlineCount=0; for _,count in pairs(online) do if count>0 then onlineCount+=1 end end
  local total=0; for _,entry in ipairs(entries) do if entry.kind=="msg" then total+=1 end end
  popupText("📊 إحصائيات JULIAN CHAT","المتصلون حالياً: "..onlineCount.."\nرسائل ظاهرة بهذه الجلسة: "..total.."\nرسائلك المرسلة: "..achievementData.sent.."\nنقاطك: "..achievementData.points)
 end},
 {text="⭐ أصدقائي المفضلون",fn=function()
  local items2={}
  for name,enabled in pairs(favouritePlayers or {}) do if enabled then table.insert(items2,{text="⭐ "..displayName(name),fn=function() setWhisperTarget(name) end}) end end
  popupList("الأصدقاء المفضلون",items2,"ما ضايف أصدقاء للمفضلة")
 end},
 {text="المتصلون",fn=openOnline},
 {text="🔎 بحث بالرسائل",fn=function()
  popupPrompt("بحث بالرسائل","اكتب كلمة للبحث",function(query)
   local matches={}
   local q=tostring(query or ""):lower()
   if q~="" then
    for i=#entries,1,-1 do
     local e=entries[i]
     local line=tostring(e.plain or e.text or "")
     if line:lower():find(q,1,true) then
      table.insert(matches,{text=line:sub(1,110),fn=function()
       if e.frame and e.frame.Parent then
        local targetY=e.frame.AbsolutePosition.Y-scroll.AbsolutePosition.Y+scroll.CanvasPosition.Y
        scroll.CanvasPosition=Vector2.new(scroll.CanvasPosition.X,math.max(0,targetY))
       end
      end})
      if #matches>=30 then break end
     end
    end
   end
   popupList("نتائج البحث",matches,"ما لكيت رسائل تطابق البحث")
  end,true)
 end}
}
-- Only the authenticated haAaiderz account receives these controls.
if isOwnerControlsEnabled() then
 table.insert(items,{text="تنقية الشات",fn=clearLines})
 table.insert(items,{text="المكتومون",fn=openMuted})
 table.insert(items,{text="نسخ الرسائل",fn=copyAll})
 table.insert(items,{text="🔇 كتم لاعب",fn=function() askName("كتم لاعب","/mute") end})
 table.insert(items,{text="🔊 إلغاء كتم لاعب",fn=function() askName("إلغاء كتم لاعب","/unmute") end})
 table.insert(items,{text="📢 إعلان للجميع",fn=function()
  popupPrompt("إرسال إعلان للجميع","اكتب نص الإعلان (180 حرف كحد أقصى)",function(v)
   if #v>0 and #v<=180 then
    if isOwnerControlsEnabled() and postJoyAnnouncement(v) then addSystem("تم إرسال الإعلان للجميع","#56be7d")
    else addSystem("تعذر إرسال الإعلان. تأكد من اتصال السيرفر وصلاحية المالك","#de5e56") end
   else addSystem("الإعلان يجب أن يكون من 1 إلى 180 حرفًا","#de5e56") end
  end)
 end})
 table.insert(items,{text="📋 نسخ قائمة المتصلين",fn=function()
  local names={}
  for name,count in pairs(online) do if count>0 then table.insert(names,name) end end
  table.sort(names,function(a,b) return a:lower()<b:lower() end)
  local copied=clip(#names>0 and table.concat(names,"\n") or "لا يوجد متصلون")
  addSystem(copied and "تم نسخ قائمة المتصلين" or "النسخ غير مدعوم في هذا المشغّل",copied and "#56be7d" or "#de5e56")
 end})
 table.insert(items,{text="التعليمات",fn=openHelp})
end
-- Extra feature shortcuts. Server-backed actions are sent as explicit events;
-- they require matching Cloudflare Worker handlers before they can affect everyone.
table.insert(items,{text="🚫 قائمة المحظورين",fn=function()
 popupPrompt("اللاعبون المحظورون","طلب قائمة المحظورين من السيرفر",function()
  if isConnected then sendJson({type="get_bans"}) else addSystem("غير متصل بالسيرفر","#de5e56") end
 end,true)
end})
table.insert(items,{text="✏️ تعديل آخر رسالة",fn=function()
 local found=nil
 for i=#entries,1,-1 do local e=entries[i] if e.kind=="msg" and e.username and e.username:lower()==LocalPlayer.Name:lower() and e.id then found=e break end end
 if not found then addSystem("ما عندك رسالة قابلة للتعديل بهالجلسة","#e2a546") return end
 popupPrompt("تعديل الرسالة","اكتب النص الجديد",function(value)
  if #value>0 and #value<=MAX_LEN then sendJson({type="edit_message",messageId=found.id,message=value}) else addSystem("النص فارغ أو أطول من الحد المسموح","#de5e56") end
 end)
end})
table.insert(items,{text="↩️ الرد على لاعب",fn=function()
 askName("الرد على لاعب","/reply")
end})
table.insert(items,{text="📌 الرسائل المثبتة",fn=function()
 local pinned={}
 for _,item in ipairs(pinnedMessages or {}) do table.insert(pinned,{text=tostring(item.username or "لاعب")..": "..tostring(item.message or item.text or ""),fn=function() end}) end
 popupList("الرسائل المثبتة",pinned,"ماكو رسائل مثبتة")
end})
table.insert(items,{text="💾 حفظ آخر رسالة منك",fn=function()
 local found=nil
 for i=#entries,1,-1 do local e=entries[i] if e.kind=="msg" and e.username and e.username:lower()==LocalPlayer.Name:lower() then found=e break end end
 if not found then showToast("ماكو رسالة إلك حتى نحفظها",C.dim) return end
 table.insert(savedMessages,{username=found.username,message=tostring(found.text or found.plain or ""),savedAt=os.time()})
 while #savedMessages>100 do table.remove(savedMessages,1) end
 writeJson(SAVED_MESSAGES_FILE,savedMessages)
 showToast("تم حفظ رسالتك على هذا الجهاز",C.green)
end})
table.insert(items,{text="🔔 الوضع الصامت",fn=function()
 settings.notifications=not settings.notifications
 notificationsBtn.Text=settings.notifications and "🔔" or "🔕"
 writeJson(SETTINGS_FILE,settings)
 showToast(settings.notifications and "تم إيقاف الوضع الصامت" or "تم تفعيل الوضع الصامت",C.green)
end})
table.insert(items,{text="🛡️ فلترة محلية للكلمات",fn=function()
 settings.localFilter=not settings.localFilter
 writeJson(SETTINGS_FILE,settings)
 showToast(settings.localFilter and "تم تفعيل خيار الفلترة المحلية" or "تم إيقاف خيار الفلترة المحلية",C.green)
end})
table.insert(items,{text="⭐ توثيق لاعب (للمالك)",fn=function()
 if not isOwnerControlsEnabled() then addSystem("التوثيق للمالك فقط","#de5e56") return end
 popupPrompt("توثيق لاعب","اكتب يوزر اللاعب",function(name)
  if name~="" then sendJson({type="set_verified",target=name,verified=true}) end
 end)
end})
table.insert(items,{text="❎ إلغاء توثيق لاعب",fn=function()
 if not isOwnerControlsEnabled() then addSystem("التوثيق للمالك فقط","#de5e56") return end
 popupPrompt("إلغاء التوثيق","اكتب يوزر اللاعب",function(name)
  if name~="" then sendJson({type="set_verified",target=name,verified=false}) end
 end)
end})
table.insert(items,{text="🧾 سجل الإدارة",fn=function()
 if isConnected then sendJson({type="get_moderation_log"}) else addSystem("غير متصل بالسيرفر","#de5e56") end
end})
table.insert(items,{text="🔎 بحث بالرسائل",fn=function()
 popupPrompt("بحث بالرسائل","اكتب كلمة للبحث",function(query)
  local matches={}; local q=tostring(query or ""):lower()
  for i=#entries,1,-1 do local e=entries[i]; local line=tostring(e.plain or e.text or "")
   if q~="" and line:lower():find(q,1,true) then table.insert(matches,{text=line:sub(1,110),fn=function() if e.frame and e.frame.Parent then local y=e.frame.AbsolutePosition.Y-scroll.AbsolutePosition.Y+scroll.CanvasPosition.Y; scroll.CanvasPosition=Vector2.new(scroll.CanvasPosition.X,math.max(0,y)) end end}) end
   if #matches>=30 then break end
  end
  popupList("نتائج البحث",matches,"ما لكيت رسائل تطابق البحث")
 end,true)
end})
popupList("القائمة",items)
end
openActions=function(target,entry)
local items={}
local tl=target:lower()
local isSelf=tl==LocalPlayer.Name:lower()
local trole=roleOf(target)
local owner=isOwnerControlsEnabled()
if not isSelf or owner then table.insert(items,{text="خاص",fn=function() setWhisperTarget(target) end}) end
if owner and not isSelf and trole~="owner" then
 table.insert(items,{text=(trole=="vip" and "إزالة VIP" or "⭐ منح رتبة VIP"),fn=function()
  if not hasAuthed then addSystem("صلاحية المالك غير مفعّلة","#de5e56") return end
  local newRole=trole=="vip" and "member" or "vip"
  sendJson({type="set_role",target=target,role=newRole})
 end})
 table.insert(items,{text="⛔ حظر من الشات",fn=function()
  popupPrompt("حظر اللاعب","اكتب سبب الحظر (اختياري)",function(reason)
   sendJson({type="ban",target=target,reason=reason,duration_seconds=86400})
  end,true)
 end})
if isMuted(target) then
table.insert(items,{text="إلغاء الكتم",fn=function() setMuted(target,nil) addSystem("تم إلغاء كتم "..displayName(target)) end})
else
table.insert(items,{text="كتم",fn=function() setMuted(target,true) addSystem("تم كتم "..displayName(target)) end})
end
end
if entry and entry.id and not entry.whisper and not isSelf and trole~="owner" then
table.insert(items,{text="إبلاغ",fn=function()
if not isConnected then addSystem("غير متصل حاليًا","#de5e56") return end
sendJson({type="report",username=LocalPlayer.Name,target=target,text=entry.text,messageId=entry.id,created_at=os.time()})
end})
end
if entry and entry.id and owner and not entry.whisper then
 table.insert(items,{text="📌 تثبيت الرسالة",fn=function()
  sendJson({type="pin_message",messageId=entry.id})
  addSystem("تم إرسال طلب تثبيت الرسالة","#e2a546")
 end})
end
if entry then
table.insert(items,{text="نسخ الرسالة",fn=function()
if clip(entry.text) then addSystem("تم نسخ الرسالة","#56be7d")
else addSystem("النسخ غير مدعوم في هذا المشغّل","#de5e56") end
end})
end
popupList(displayName(target),items)
end
local function attachTap(e)
e.body.InputBegan:Connect(function(inp)
if inp.UserInputType~=Enum.UserInputType.MouseButton1 and inp.UserInputType~=Enum.UserInputType.Touch then return end
local cancelled=false
local origin=inp.Position
local began=tick()
local c
c=inp.Changed:Connect(function()
if inp.UserInputState==Enum.UserInputState.End then
c:Disconnect()
if not cancelled and tick()-began<0.5 then setWhisperTarget(e.username) end
cancelled=true
elseif (inp.Position-origin).Magnitude>10 then
cancelled=true
end
end)
task.delay(0.7,function()
if alive and not cancelled then
cancelled=true
c:Disconnect()
popupPrompt("اسم مستعار لـ "..e.username,"اكتب الاسم أو اتركه فارغًا للحذف",function(v)
if v=="" then userAliases[e.username]=nil
else userAliases[e.username]=v:sub(1,24) end
writeJson(ALIAS_FILE,userAliases)
refreshAll()
end,true)
end
end)
end)
end
local function addDots(frame,e)
local b=new("TextButton",{BackgroundTransparency=1,Position=UDim2.new(1,-22,0,0),Size=UDim2.new(0,22,0,16),Font=Enum.Font.GothamBold,TextSize=12,TextColor3=C.dim,Text="...",AutoButtonColor=false},frame)
b.MouseButton1Click:Connect(function() openActions(e.username,e) end)
end
-- JULIAN CHAT achievements and saved-message data (stored on this device).
local ACHIEVEMENTS_FILE="JulianAchievements.json"
local SAVED_MESSAGES_FILE="JulianSavedMessages.json"
local achievementData=readJson(ACHIEVEMENTS_FILE,{sent=0,points=0,badges={},lastDay=""})
if type(achievementData.sent)~="number" then achievementData.sent=0 end
if type(achievementData.points)~="number" then achievementData.points=0 end
if type(achievementData.badges)~="table" then achievementData.badges={} end
local savedMessages=readJson(SAVED_MESSAGES_FILE,{})
if type(savedMessages)~="table" then savedMessages={} end
local function refreshAchievements()
 local count=achievementData.sent
 local earned={}
 if count>=10 then earned["المبتدئ"]="🥉" end
 if count>=100 then earned["النشيط"]="🥈" end
 if count>=500 then earned["المحترف"]="🥇" end
 if count>=1000 then earned["أسطورة JULIAN"]="🏆" end
 achievementData.badges=earned
 writeJson(ACHIEVEMENTS_FILE,achievementData)
end
local function awardSentMessage()
 achievementData.sent+=1
 achievementData.points+=10
 refreshAchievements()
end
local function openAchievements()
 refreshAchievements()
 local lines={"🏆 إنجازات JULIAN CHAT","الرسائل المرسلة: "..achievementData.sent,"النقاط: "..achievementData.points,"","الأوسمة المكتسبة:"}
 local any=false
 for name,emoji in pairs(achievementData.badges) do table.insert(lines,emoji.." "..name); any=true end
 if not any then table.insert(lines,"بعدك ما حصلت أوسمة — استمر بالمشاركة!") end
 table.insert(lines,"\nملاحظة: التقدم محفوظ على هذا الجهاز فقط حالياً.")
 popupText("🏆 إنجازاتي",table.concat(lines,"\n"))
end
local function openSavedMessages()
 local items={}
 for i=#savedMessages,1,-1 do
  local saved=savedMessages[i]
  table.insert(items,{text=tostring(saved.username or "لاعب")..": "..tostring(saved.message or ""):sub(1,70),fn=function() popupText("رسالة محفوظة",tostring(saved.username or "لاعب").."\n"..tostring(saved.message or "")) end})
 end
 popupList("📌 الرسائل المحفوظة",items,"ماكو رسائل محفوظة")
end

local function addMessage(username,text,id,created,silent)
if id then
if processed[id] then return end
processed[id]=true
end
typingUsers[username]=nil
if isMuted(username) then return end
if not silent then showBubble(username,text) end
local frame,label,body=makeLine(true)
attachSenderAvatar(frame,username)
local stamp=os.date("%H:%M",created and math.floor(created/1000) or os.time())
local e={kind="msg",username=username,text=text,time=stamp,frame=frame,label=label,body=body,id=id,seenSet={},seenOrder={},plain="["..stamp.."] "..username..": "..text}
renderMessage(e)
local own=tostring(username):lower()==LocalPlayer.Name:lower()
if own and not silent then awardSentMessage() end
if own and id then
e.seenLabel=new("TextLabel",{BackgroundTransparency=1,Size=UDim2.new(1,0,0,12),Font=Enum.Font.Gotham,TextSize=10,TextColor3=C.dim,TextXAlignment=Enum.TextXAlignment.Left,Text="غير مقروءة",Visible=true,LayoutOrder=2},body)
pad(e.seenLabel,2,2,0,0)
ownById[id]=e
updateSeen(e)
end
table.insert(entries,e)
attachTap(e)
addDots(frame,e)
trimLines()
stickToBottom(own and not silent)
if not own then
if not silent and settings.sound and settings.notifications then pcall(function() notifySound:Play() end) end
if collapsed then
if not silent then
unread+=1
updateBadge()
end
if id then table.insert(pendingSeen,id) end
else
if not silent then touch() end
if id then sendJson({type="seen",messageId=id,username=LocalPlayer.Name}) end
end
end
end
local function addWhisper(from,to,text,id,created)
if id then
if processed[id] then return end
processed[id]=true
end
local outgoing=from==LocalPlayer.Name
local other=outgoing and to or from
if not outgoing and isMuted(from) then return end
local frame,label,body=makeLine(true)
attachSenderAvatar(frame,other)
local stamp=os.date("%H:%M",created and math.floor(created/1000) or os.time())
local e={kind="msg",whisper=outgoing and "out" or "in",username=other,text=text,time=stamp,frame=frame,label=label,body=body,id=id,seenSet={},seenOrder={},plain="["..stamp.."] (خاص) "..from.." > "..to..": "..text}
renderMessage(e)
if outgoing and id then
 e.seenLabel=new("TextLabel",{BackgroundTransparency=1,Size=UDim2.new(1,0,0,12),Font=Enum.Font.Gotham,TextSize=10,TextColor3=C.dim,TextXAlignment=Enum.TextXAlignment.Left,Text="غير مقروءة",Visible=true,LayoutOrder=2},body)
 pad(e.seenLabel,2,2,0,0)
 ownById[id]=e
 updateSeen(e)
end
table.insert(entries,e)
attachTap(e)
addDots(frame,e)
trimLines()
stickToBottom(outgoing)
showBubble(from,text)
if not outgoing then
typingUsers[from]=nil
if settings.sound and settings.notifications then pcall(function() notifySound:Play() end) end
if collapsed then
unread+=1
updateBadge()
if id then table.insert(pendingSeen,id) end
else
touch()
if id then sendJson({type="seen",messageId=id,username=LocalPlayer.Name}) end
end
end
end
local function updateTyping(dots)
local names={}
for name in pairs(typingUsers) do
if not isMuted(name) then table.insert(names,tostring(name)) end
end
local suffix=string.rep(".",dots or 1)
if #names==0 then
 typingLabel.Text=onlineText
 typingLabel.TextColor3=C.dim
elseif #names==1 then
 typingLabel.Text=names[1].." يكتب"..suffix
 typingLabel.TextColor3=C.green
elseif #names==2 then
 typingLabel.Text=names[1].." و"..names[2].." يكتبان"..suffix
 typingLabel.TextColor3=C.green
else
 typingLabel.Text="عدة أشخاص يكتبون"..suffix
 typingLabel.TextColor3=C.green
end
end
task.spawn(function()
local n=0
while alive do
task.wait(0.45)
n=n%3+1
local now=tick()
for k,t in pairs(typingUsers) do if now-t>6 then typingUsers[k]=nil end end
updateTyping(n)
end
end)
local function setStatus(state)
local color=C.orange
if state=="connected" then color=C.green
elseif state=="offline" then color=C.red end
TweenService:Create(statusDot,TweenInfo.new(0.25),{BackgroundColor3=color}):Play()
if whisperTarget and state=="connected" then
input.PlaceholderText="خاص إلى "..displayName(whisperTarget).."..."
else
input.PlaceholderText=state=="connected" and "اكتب رسالة..." or "غير متصل..."
end
end
local function setTyping(v)
if v==typingSent then return end
typingSent=v
sendJson({type="typing",username=LocalPlayer.Name,typing=v})
end
bind(input:GetPropertyChangedSignal("Text"),function()
typingToken+=1
if input.Text~="" and not whisperTarget then
local my=typingToken
if tick()-lastTypingSend>2 then
lastTypingSend=tick()
typingSent=true
sendJson({type="typing",username=LocalPlayer.Name,typing=true})
end
typingSent=true
task.delay(3,function() if my==typingToken then setTyping(false) end end)
else
setTyping(false)
end
end)
local function submit()
local text=input.Text:match("^%s*(.-)%s*$")
input.Text=""
typingToken+=1
setTyping(false)
if text=="" then return end
text=text:sub(1,MAX_LEN)
local low=text:lower()
if low=="/clear" then if isOwnerControlsEnabled() then clearLines() else addSystem("تنقية الشات للمالك فقط","#de5e56") end return end
if low=="/copy" then copyAll() return end
if low=="/help" then openHelp() return end
local cmd,arg=text:match("^/(%a+)%s*(.*)$")
local unsupportedAdminCommands={kick=true,ban=true,unban=true,kickall=true,makeadmin=true,demote=true,gmute=true,gunmute=true,list=true}
if cmd and unsupportedAdminCommands[cmd:lower()] then
 addSystem("أوامر الإدارة غير مفعّلة حاليًا على السيرفر", "#de5e56")
 return
end
if cmd=="mute" or cmd=="unmute" then
if not isOwnerControlsEnabled() then addSystem("أدوات الكتم للمالك فقط","#de5e56") return end
if arg=="" then addSystem("اكتب اسم اللاعب بعد الأمر") return end
local target=resolveName(arg)
if target:lower()==LocalPlayer.Name:lower() then addSystem("لا يمكنك كتم نفسك") return end
if roleOf(target)=="owner" then addSystem("لا يمكن تطبيق هذا الأمر على هذا المستخدم","#de5e56") return end
if cmd=="mute" then setMuted(target,true) addSystem("تم كتم "..displayName(target))
else setMuted(target,nil) addSystem("تم إلغاء كتم "..displayName(target)) end
return
end
if cmd=="w" or cmd=="whisper" then
local name,body=arg:match("^(%S+)%s+(.+)$")
if not name then
if arg~="" then setWhisperTarget(resolveName(arg))
else addSystem("الاستخدام: /w اسم الرسالة") end
return
end
if not isConnected then addSystem("غير متصل حاليًا، لم يتم إرسال الرسالة","#de5e56") return end
lastSend=tick()
sendJson({type="whisper",username=LocalPlayer.Name,target=resolveName(name),message=body})
return
end
if not isConnected then addSystem("غير متصل حاليًا، لم يتم إرسال الرسالة","#de5e56") return end
if tick()-lastSend<0.25 then return end
lastSend=tick()
if whisperTarget and text:sub(1,1)~="/" then
sendJson({type="whisper",username=LocalPlayer.Name,target=whisperTarget,message=text})
else
sendJson({type="message",username=LocalPlayer.Name,message=text})
end
end
bind(input.FocusLost,function(enterPressed)
if enterPressed then submit() end
touch()
end)
bind(input.Focused,touch)
bind(sendBtn.MouseButton1Click,function() submit() end)

bind(cancelWhisperBtn.MouseButton1Click,function() setWhisperTarget(nil) end)
bind(hideBtn.MouseButton1Click,function() setCollapsed(true) end)
bind(menuBtn.MouseButton1Click,function() openMenu() end)
bind(onlineBtn.MouseButton1Click,function() openOnline() end)
bind(quickChatBtn.MouseButton1Click,function() openQuickChat() end)
bind(notificationsBtn.MouseButton1Click,function()
 settings.notifications=not settings.notifications
 notificationsBtn.Text=settings.notifications and "🔔" or "🔕"
 writeJson(SETTINGS_FILE,settings)
 showToast(settings.notifications and "تم تفعيل إشعارات الصوت" or "تم إيقاف إشعارات الصوت",settings.notifications and C.green or C.dim)
end)
bind(settingsBtn.MouseButton1Click,function()
 popupList("إعدادات JULIAN CHAT",{
  {text=(settings.sound and "🔊" or "🔇").." صوت الرسائل: "..(settings.sound and "تشغيل" or "إيقاف"),fn=function()
   settings.sound=not settings.sound
   soundBtn.Text=settings.sound and "🔊" or "🔇"
   writeJson(SETTINGS_FILE,settings)
   showToast(settings.sound and "تم تشغيل صوت الرسائل" or "تم إيقاف صوت الرسائل",C.green)
  end},
  {text=(settings.notifications and "🔔" or "🔕").." الإشعارات الصوتية: "..(settings.notifications and "تشغيل" or "إيقاف"),fn=function()
   settings.notifications=not settings.notifications
   notificationsBtn.Text=settings.notifications and "🔔" or "🔕"
   writeJson(SETTINGS_FILE,settings)
   showToast(settings.notifications and "تم تفعيل الإشعارات" or "تم إيقاف الإشعارات",C.green)
  end},
  {text="⤢ تغيير حجم الواجهة",fn=function()
   settings.large=not settings.large
   writeJson(SETTINGS_FILE,settings)
   local size=currentSize()
   local x,y=clampPos(panel.Position.X.Offset,panel.Position.Y.Offset,size.X,size.Y)
   TweenService:Create(panel,TweenInfo.new(0.2),{Size=UDim2.fromOffset(size.X,size.Y),Position=UDim2.fromOffset(x,y)}):Play()
  end},
  {text=(settings.webIntro and "🕸️" or "⭕").." حركة الدخول الذهبية: "..(settings.webIntro and "تشغيل" or "إيقاف"),fn=function()
   settings.webIntro=not settings.webIntro
   writeJson(SETTINGS_FILE,settings)
   showToast(settings.webIntro and "تم تشغيل حركة الدخول الذهبية" or "تم إيقاف حركة الدخول الذهبية",C.orange)
   if settings.webIntro then task.spawn(playWebIntro) end
  end},
  {text="❄️ تشغيل الثلج",fn=function() setSnowEnabled(true) showToast("تم تشغيل الثلج",C.green) end},
  {text="إيقاف الثلج",fn=function() setSnowEnabled(false) showToast("تم إيقاف الثلج",C.dim) end},
 })
end)
bind(historyBtn.MouseButton1Click,function() openHistory() end)
bind(supportBtn.MouseButton1Click,function()
 popupList("المساعدة والدعم",{
  {text="📖 شرح استخدام الشات",fn=openHelp},
  {text="🛠️ الإبلاغ عن مشكلة",fn=function()
   popupPrompt("الإبلاغ عن مشكلة","اكتب وصف مختصر للمشكلة",function(details)
    local report="JULIAN CHAT — تقرير مشكلة\nاللاعب: "..LocalPlayer.Name.."\nالمشكلة: "..details
    if clip(report) then showToast("تم نسخ تقرير المشكلة؛ تگدر ترسله للمطوّر",C.green)
    else popupText("تقرير المشكلة",report.."\n\nالنسخ غير مدعوم بهذا المشغّل.") end
   end)
  end}
 })
end)
bind(developerBtn.MouseButton1Click,function()
 openDeveloperInfo()
end)
bind(miniBtn.MouseButton1Click,function()
if tick()-dragEndedAt<0.2 then return end
setCollapsed(false)
end)
bind(sizeBtn.MouseButton1Click,function()
settings.large=not settings.large
writeJson(SETTINGS_FILE,settings)
local s=currentSize()
local x,y=clampPos(panel.Position.X.Offset,panel.Position.Y.Offset,s.X,s.Y)
TweenService:Create(panel,TweenInfo.new(0.2,Enum.EasingStyle.Quad),{Size=UDim2.fromOffset(s.X,s.Y),Position=UDim2.fromOffset(x,y)}):Play()
task.delay(0.25,function()
if alive then
savePosition(panel)
stickToBottom(false)
end
end)
touch()
end)
bind(soundBtn.MouseButton1Click,function()
settings.sound=not settings.sound
soundBtn.Text=settings.sound and "🔊" or "🔇"
writeJson(SETTINGS_FILE,settings)
touch()
end)
bind(musicBtn.MouseButton1Click,function()
 musicEnabled=not musicEnabled
 musicBtn.Text=musicEnabled and "🎶" or "🎵"
 if musicEnabled then
  local ok=pcall(function() backgroundMusic:Play() end)
  if ok then showToast("تم تشغيل الموسيقى 🎶",Color3.fromRGB(70,190,125))
  else musicEnabled=false musicBtn.Text="🎵" showToast("تعذّر تشغيل الموسيقى",Color3.fromRGB(220,75,75)) end
 else
  pcall(function() backgroundMusic:Pause() end)
  showToast("تم إيقاف الموسيقى",Color3.fromRGB(120,160,220))
 end
 touch()
end)
local currentStatus="متصل"
local profileBios={}
local remoteStatuses={}
local pinnedMessages={}
local function syncFavourites()
 local names={}
 for name,enabled in pairs(favouritePlayers) do if enabled then table.insert(names,name) end end
 sendJson({type="favorites_update",names=names})
 writeJson(FAVOURITES_FILE,favouritePlayers)
end
local THEME_PALETTES={
 black={panel=Color3.fromRGB(0,0,0),header=Color3.fromRGB(5,5,5),sidebar=Color3.fromRGB(0,0,0),input=Color3.fromRGB(8,8,8),accent=Color3.fromRGB(22,22,22),green=Color3.fromRGB(86,190,125),dim=Color3.fromRGB(175,175,175),stroke=Color3.fromRGB(58,62,70),scroll=Color3.fromRGB(86,190,125)},
 red={panel=Color3.fromRGB(15,5,7),header=Color3.fromRGB(45,9,13),sidebar=Color3.fromRGB(24,5,8),input=Color3.fromRGB(28,9,12),accent=Color3.fromRGB(115,24,34),green=Color3.fromRGB(245,105,105),dim=Color3.fromRGB(205,165,165),stroke=Color3.fromRGB(105,45,52),scroll=Color3.fromRGB(225,85,95)},
 blue={panel=Color3.fromRGB(5,9,18),header=Color3.fromRGB(8,24,48),sidebar=Color3.fromRGB(4,13,28),input=Color3.fromRGB(8,18,34),accent=Color3.fromRGB(20,65,115),green=Color3.fromRGB(100,175,255),dim=Color3.fromRGB(165,190,220),stroke=Color3.fromRGB(45,80,125),scroll=Color3.fromRGB(95,165,245)},
 purple={panel=Color3.fromRGB(12,7,18),header=Color3.fromRGB(30,14,45),sidebar=Color3.fromRGB(16,8,26),input=Color3.fromRGB(22,12,32),accent=Color3.fromRGB(75,35,105),green=Color3.fromRGB(190,135,245),dim=Color3.fromRGB(190,170,205),stroke=Color3.fromRGB(85,55,110),scroll=Color3.fromRGB(175,120,230)},
 green={panel=Color3.fromRGB(5,13,8),header=Color3.fromRGB(8,32,18),sidebar=Color3.fromRGB(4,20,11),input=Color3.fromRGB(8,25,14),accent=Color3.fromRGB(18,75,40),green=Color3.fromRGB(90,210,135),dim=Color3.fromRGB(165,205,180),stroke=Color3.fromRGB(45,95,62),scroll=Color3.fromRGB(90,200,130)},
 xmas_classic={panel=Color3.fromRGB(13,29,22),header=Color3.fromRGB(22,48,35),sidebar=Color3.fromRGB(17,39,29),input=Color3.fromRGB(20,42,32),accent=Color3.fromRGB(165,35,48),green=Color3.fromRGB(100,210,135),dim=Color3.fromRGB(225,215,185),stroke=Color3.fromRGB(205,165,75),scroll=Color3.fromRGB(190,45,55),text=Color3.fromRGB(255,248,230),lightColors={Color3.fromRGB(220,45,55),Color3.fromRGB(65,190,105),Color3.fromRGB(245,200,80)},festive=true},
 xmas_frozen={panel=Color3.fromRGB(12,27,43),header=Color3.fromRGB(20,49,73),sidebar=Color3.fromRGB(15,38,60),input=Color3.fromRGB(19,45,68),accent=Color3.fromRGB(75,155,205),green=Color3.fromRGB(155,220,255),dim=Color3.fromRGB(205,230,245),stroke=Color3.fromRGB(165,215,240),scroll=Color3.fromRGB(120,195,235),text=Color3.fromRGB(245,252,255),lightColors={Color3.fromRGB(145,215,255),Color3.fromRGB(245,250,255),Color3.fromRGB(110,175,225)},festive=true},
 xmas_royal={panel=Color3.fromRGB(27,16,43),header=Color3.fromRGB(48,27,70),sidebar=Color3.fromRGB(35,20,54),input=Color3.fromRGB(42,25,62),accent=Color3.fromRGB(120,75,165),green=Color3.fromRGB(220,185,255),dim=Color3.fromRGB(225,210,240),stroke=Color3.fromRGB(215,175,85),scroll=Color3.fromRGB(185,135,225),text=Color3.fromRGB(255,248,255),lightColors={Color3.fromRGB(190,125,235),Color3.fromRGB(245,205,105),Color3.fromRGB(225,225,245)},festive=true}
}
local function applyTheme(themeName,quiet)
 local p=THEME_PALETTES[themeName] or THEME_PALETTES.black
 settings.theme=THEME_PALETTES[themeName] and themeName or "black"
 C.panel=p.panel C.header=p.header C.input=p.input C.accent=p.accent C.green=p.green C.dim=p.dim C.sidebar=p.sidebar C.stroke=p.stroke
 if p.text then C.text=p.text else C.text=Color3.fromRGB(250,250,250) end
 panel.BackgroundColor3=p.panel
 header.BackgroundColor3=p.header
 sidebar.BackgroundColor3=p.sidebar
 input.BackgroundColor3=p.input
 input.TextColor3=C.text
 input.PlaceholderColor3=p.dim
 sendBtn.BackgroundColor3=p.accent
 scroll.ScrollBarImageColor3=p.scroll
 for _,obj in ipairs(panel:GetDescendants()) do
  if obj:IsA("UIStroke") then obj.Color=p.stroke end
  if obj:IsA("TextLabel") and obj.Name~="JulianSnowflake" and obj.Name~="RedCap" then obj.TextColor3=C.text end
  if obj:IsA("TextBox") then obj.TextColor3=C.text obj.PlaceholderColor3=p.dim end
 end
 for i,light in ipairs(christmasLightObjects) do
  if light and light.Parent then
   local colors=p.lightColors or christmasLightColors
   light.BackgroundColor3=colors[(i-1)%#colors+1]
  end
 end
 for _,button in ipairs(sidebar:GetChildren()) do
  if button:IsA("TextButton") then
   button.BackgroundColor3=p.sidebar
   local outline=button:FindFirstChildOfClass("UIStroke")
   if outline then outline.Color=p.stroke end
  end
 end
 if clockLabel then clockLabel.TextColor3=p.dim end
 if holidayTag then holidayTag.TextColor3=Color3.fromRGB(235,205,125) end
 if typingLabel then typingLabel.TextColor3=p.dim end
 if p.festive then
  for _,obj in ipairs(panel:GetDescendants()) do
   if obj:IsA("UIStroke") then obj.Color=p.stroke obj.Thickness=1.5 end
  end
 end
 writeJson(SETTINGS_FILE,settings)
 if not quiet then showToast("تم تغيير الثيم وحفظه",p.green) end
end
applyTheme(settings.theme or "black",true)
task.delay(1.2,function()
 if alive then showToast("🎄 JULIAN CHAT — أجواء كريسماس سعيدة! ❄️",C.green) end
end)
bind(themeBtn.MouseButton1Click,function()
 popupList("ثيمات JULIAN CHAT",{
  {text="⚫ أسود",fn=function() applyTheme("black") end},
  {text="🔴 أحمر",fn=function() applyTheme("red") end},
  {text="🔵 أزرق",fn=function() applyTheme("blue") end},
  {text="🟣 بنفسجي",fn=function() applyTheme("purple") end},
  {text="🟢 أخضر",fn=function() applyTheme("green") end},
  {text="🎄 Classic Christmas — أحمر/أخضر/ذهبي",fn=function() applyTheme("xmas_classic") end},
  {text="🧊 Frozen Christmas — أزرق/أبيض",fn=function() applyTheme("xmas_frozen") end},
  {text="👑 Royal Christmas — بنفسجي/ذهبي",fn=function() applyTheme("xmas_royal") end},
  {text="❄️ تشغيل الثلوج",fn=function() setSnowEnabled(true) showToast("تم تشغيل الثلوج",C.green) end},
  {text="إيقاف الثلوج",fn=function() setSnowEnabled(false) showToast("تم إيقاف الثلوج",C.dim) end},
  {text="↩️ إعادة ضبط الواجهة",fn=function()
   settings.large=false
   settings.sound=true
   settings.x=8
   settings.y=60
   settings.theme="black"
   settings.muted=settings.muted or {}
   writeJson(SETTINGS_FILE,settings)
   soundBtn.Text="🔊"
   local s=currentSize()
   panel.Size=UDim2.fromOffset(s.X,s.Y)
   panel.Position=UDim2.fromOffset(8,60)
   applyTheme("black",true)
   setSnowEnabled(false)
   showToast("تمت إعادة ضبط إعدادات الواجهة",C.green)
  end}
 })
end)

bind(profileBtn.MouseButton1Click,function()
 popupList("ملفي الشخصي",{
  {text="📝 تعديل النبذة",fn=function()
   popupPrompt("نبذتي الشخصية","اكتب نبذة قصيرة (80 حرفًا)",function(value)
    sendJson({type="bio_update",bio=value})
    profileBios[LocalPlayer.Name]=value
    addSystem("تم تحديث نبذتك الشخصية","#56be7d")
   end,true)
  end},
  {text="👤 عرض الملف الشخصي",fn=function()
   popupText("ملفي الشخصي","الاسم: "..LocalPlayer.DisplayName.."\nالمعرف: "..LocalPlayer.Name.."\nالنبذة: "..tostring(profileBios[LocalPlayer.Name] or "لا توجد نبذة").."\nالحالة: "..currentStatus.."\nUser ID: "..tostring(LocalPlayer.UserId))
  end},
  {text="🔎 البحث بالرسائل",fn=function()
   popupPrompt("بحث بالرسائل","اكتب كلمة للبحث",function(query)
    local found={}
    for _,entry in ipairs(entries) do
     if entry.kind=="msg" and type(entry.plain)=="string" and entry.plain:lower():find(query:lower(),1,true) then
      table.insert(found,entry.plain)
     end
    end
    popupText("نتائج البحث",#found>0 and table.concat(found,"\n\n") or "ما لگيت نتائج.")
   end)
  end},
  {text="📌 الرسائل المثبتة",fn=function()
   local lines={}
   for _,item in ipairs(pinnedMessages) do table.insert(lines,(item.username or "؟")..": "..(item.message or "")) end
   popupText("الرسائل المثبتة",#lines>0 and table.concat(lines,"\n\n") or "ماكو رسائل مثبتة.")
  end}
 })
end)
bind(changePhotoBtn.MouseButton1Click,function()
 addSystem("ميزة الصور قريبا","#56be7d")
end)
bind(statusBtn.MouseButton1Click,function()
 popupList("حالتك",{
  {text="🟢 متصل",fn=function() currentStatus="متصل" statusBtn.Text="🟢" sendJson({type="status",status=currentStatus}) addSystem("حالتك: متصل","#56be7d") end},
  {text="🟡 مشغول",fn=function() currentStatus="مشغول" statusBtn.Text="🟡" sendJson({type="status",status=currentStatus}) addSystem("حالتك: مشغول","#e2a546") end},
  {text="⚫ غير ظاهر",fn=function() currentStatus="غير ظاهر" statusBtn.Text="⚫" sendJson({type="status",status=currentStatus}) addSystem("حالتك: غير ظاهر","#8a909c") end}
 })
end)
bind(friendsBtn.MouseButton1Click,function()
 local items={}
 for username,count in pairs(online) do
  if count>0 and username~=LocalPlayer.Name then
   local isFav=favouritePlayers[username]==true
   table.insert(items,{text=(isFav and "⭐ " or "☆ ")..username,fn=function()
    favouritePlayers[username]=not isFav
    syncFavourites()
    addSystem((favouritePlayers[username] and "أُضيف إلى" or "أُزيل من").." المفضلة: "..username,"#56be7d")
   end})
  end
 end
 popupList("المفضلة - اضغط على لاعب",items,"ماكو لاعبين متصلين حاليًا")
end)
bind(reactBtn.MouseButton1Click,function()
 local emojis={"❤️","😂","🔥","😍","👏","😎","🥳","💙"}
 local items={}
 for _,emoji in ipairs(emojis) do
  table.insert(items,{text=emoji,fn=function() input.Text=input.Text..emoji input:CaptureFocus() end})
 end
 popupList("اختار تفاعل لإضافته للرسالة",items)
end)

for _,obj in ipairs({panel,scroll,header,inputRow}) do
bind(obj.InputBegan,function(inp)
if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch or inp.UserInputType==Enum.UserInputType.MouseMovement then touch() end
end)
end
local function registerUsername()
sendJson({type="hello",username=LocalPlayer.Name,displayName=LocalPlayer.DisplayName,userId=LocalPlayer.UserId})
end
local tryConnect
local function scheduleReconnect()
if not alive or isBannedFromChat then return end
task.delay(reconnectDelay,tryConnect)
reconnectDelay=math.min(reconnectDelay*2,RECONNECT_MAX)
end
local function punish(style,reason)
if punishing then return end
punishing=true
isBannedFromChat=true
pcall(function() if socket then socket:Close() end end)
pcall(function()
closePopup()
panel.Visible=false
miniBtn.Visible=false
end)
task.spawn(function()
task.wait(0.1)
if style=="ban" then playBanScene(reason)
elseif style=="kick" then playKickScene(reason)
else kickNow(reason) end
end)
end
local function handleMessage(message)
local ok,msg=pcall(function() return HttpService:JSONDecode(message) end)
if not ok or type(msg)~="table" then return end
if msg.error=="kicked" then
if msg.target and msg.target:lower()==LocalPlayer.Name:lower() then
local reason=(msg.reason and msg.reason~="" and msg.reason) or KICK_DEFAULT
punish(msg.style or "plain",reason)
end
return
elseif msg.error=="banned" then
punish("ban",tostring(msg.reason or BAN_DEFAULT))
return
elseif msg.error=="not_owner" then
addSystem("هذا الإجراء للمالك فقط","#de5e56")
return
elseif msg.error=="not_allowed" then
addSystem("ليس لديك صلاحية لاستخدام هذا الأمر","#de5e56")
return
elseif msg.error=="links_not_allowed" then
addSystem("إرسال الروابط غير مسموح","#de5e56")
return
elseif msg.error=="rate_limited" then
addSystem("رسائلك كثيرة، انتظر قليلًا","#e2a546")
return
elseif msg.error=="no_username" then
addSystem("لم يتم تسجيل اسمك بعد","#e2a546")
return
end
if msg.type=="announcement" then
local announcementText=tostring(msg.message or "")
if announcementText~="" and #announcementText<=180 then showAnnouncement(announcementText) end
return
end
if msg.type=="verified_update" then
 local target=tostring(msg.username or "")
 if target~="" then verifiedUsers[target:lower()]=msg.verified==true; refreshAll() end
 return
end
if msg.type=="moderation_log" then
 local rows={}
 for _,entry in ipairs(type(msg.entries)=="table" and msg.entries or {}) do
  table.insert(rows,{text=tostring(entry.action or "إجراء").." — "..tostring(entry.target or "؟").." — "..tostring(entry.by or "؟"),fn=function() end})
 end
 popupList("سجل الإدارة",rows,"لا يوجد سجل متاح")
 return
end
if msg.type=="ban_list" then
 local rows={}
 for _,entry in ipairs(type(msg.bans)=="table" and msg.bans or {}) do
  table.insert(rows,{text=tostring(entry.username or entry.target or "لاعب").." — "..tostring(entry.expires_at or "محظور"),fn=function() end})
 end
 popupList("قائمة المحظورين",rows,"لا يوجد لاعبون محظورون")
 return
end
if msg.type=="profile_update" then
 local username=tostring(msg.username or "")
 local imageId=tostring(msg.imageId or "")
 if username~="" and imageId:match("^%d+$") then
  profileImageIds[username]=imageId
  local avatar=avatarLabels[username]
  if avatar and avatar.Parent then avatar.Image="rbxassetid://"..imageId end
 end
 if username~="" and type(msg.bio)=="string" then profileBios=profileBios or {} profileBios[username]=msg.bio end
 return
end
if msg.type=="user_data" then
 if type(msg.favourites)=="table" then
  favouritePlayers={}
  for _,name in ipairs(msg.favourites) do favouritePlayers[name]=true end
  writeJson(FAVOURITES_FILE,favouritePlayers)
 end
 if type(msg.statuses)=="table" then remoteStatuses=msg.statuses end
 if type(msg.bios)=="table" then profileBios=msg.bios end
 if type(msg.pinned)=="table" then pinnedMessages=msg.pinned end
 return
end
if msg.type=="status_update" then
 remoteStatuses=remoteStatuses or {}
 remoteStatuses[tostring(msg.username or ""):lower()]=msg.status
 return
end
if msg.type=="pinned_update" then
 pinnedMessages=type(msg.pinned)=="table" and msg.pinned or {}
 if #pinnedMessages>0 then addSystem("📌 توجد رسالة مثبتة في الشات","#e2a546") end
 return
end
if msg.type=="ping" then
sendJson({type="pong",t=msg.t})
return
end
if msg.type=="auth_ok" then
-- Connection acknowledgement only; it does not grant any role.
return
elseif msg.type=="auth_fail" then
hasAuthed=false
myRole="member"
roles[LocalPlayer.Name:lower()]=nil
refreshAll()
return
end
if msg.type=="role" then
myRole=(msg.role=="owner" or msg.role=="admin" or msg.role=="vip") and msg.role or "member"
hasAuthed=(myRole=="owner")
roles[LocalPlayer.Name:lower()]=myRole~="member" and myRole or nil
refreshVipAvatarRings()
refreshAll()
return
end
if msg.type=="role_update" then
if msg.username then
local l=msg.username:lower()
roles[l]=(msg.role and msg.role~="member") and msg.role or nil
if l==LocalPlayer.Name:lower() then
myRole=(msg.role=="owner" or msg.role=="admin" or msg.role=="vip") and msg.role or "member"
hasAuthed=(myRole=="owner")
addSystem(myRole=="vip" and "تم منحك رتبة VIP" or myRole=="admin" and "تم تعيينك مشرفًا" or myRole=="owner" and "تم تأكيد صلاحيات المالك من السيرفر" or "تم تحديث رتبتك","#e2a546")
end
refreshVipAvatarRings()
refreshAll()
end
return
end
if msg.type=="system" then
addSystem(tostring(msg.message or ""))
return
end
if msg.type=="report_received" and isOwnerControlsEnabled() then
 local reporter=tostring(msg.reporter or msg.username or "لاعب")
 local target=tostring(msg.target or "غير معروف")
 local reportedText=tostring(msg.text or "—"):sub(1,180)
 addSystem("🚨 بلاغ من "..reporter.." ضد "..target..": "..reportedText,"#de5e56")
 return
end
if msg.type=="presence" then
online={}
if type(msg.statuses)=="table" then remoteStatuses=msg.statuses end
if type(msg.users)=="table" then
for _,name in ipairs(msg.users) do online[name]=(online[name] or 0)+1 end
end
if type(msg.roles)=="table" then
for k,v in pairs(msg.roles) do
 if v=="owner" or v=="admin" or v=="vip" then roles[k]=v else roles[k]=nil end
end
end
refreshVipAvatarRings()
updateCount()
refreshAll()
return
end
if msg.type=="join" then
if msg.username then
if msg.role and msg.role~="member" and msg.role~="owner" then roles[msg.username:lower()]=msg.role end
local before=online[msg.username] or 0
online[msg.username]=before+1
updateCount()
if before==0 and msg.username:lower()~=OWNER_USERNAME:lower() and msg.username~=LocalPlayer.Name and not isMuted(msg.username) then
addSystem(displayName(msg.username).." دخل الشات","#56be7d")
end
end
return
end
if msg.type=="leave" then
if msg.username then
local before=online[msg.username] or 0
if before<=1 then online[msg.username]=nil
else online[msg.username]=before-1 end
typingUsers[msg.username]=nil
updateCount()
if before<=1 and msg.username:lower()~=LocalPlayer.Name:lower() and not isMuted(msg.username) then
local remaining=0
for _,count in pairs(online) do if count>0 then remaining+=1 end end
addSystem("انقطع اتصال "..displayName(msg.username).." • المتبقون: "..remaining,"#c9776f")
end
end
return
end
if msg.type=="whisper" then
if msg.from and msg.to and msg.message then
addWhisper(msg.from,msg.to,msg.message,msg.id,msg.created_at)
end
return
end
if msg.type=="history" then
if type(msg.messages)=="table" then
for _,m in ipairs(msg.messages) do
if m.id and m.username and m.message then
if m.role and m.role~="member" and m.role~="owner" then roles[m.username:lower()]=m.role end
addMessage(m.username,m.message,m.id,m.created_at,true)
end
end
end
return
end
if msg.type=="typing" then
if msg.username and msg.username~=LocalPlayer.Name then
if msg.typing then typingUsers[msg.username]=tick()
else typingUsers[msg.username]=nil end
end
return
end
if msg.type=="seen" then
if msg.messageId and msg.username and msg.username:lower()~=LocalPlayer.Name:lower() then
local e=ownById[msg.messageId]
if e and not e.seenSet[msg.username] then
e.seenSet[msg.username]=true
table.insert(e.seenOrder,msg.username)
updateSeen(e)
end
end
return
end
if msg.type=="message" or (msg.id and msg.username and msg.message) then
if msg.role and msg.role~="member" and msg.role~="owner" then roles[msg.username:lower()]=msg.role end
addMessage(msg.username,msg.message,msg.id,msg.created_at,false)
end
end
tryConnect=function()
if not alive then return end
setStatus("connecting")
local ok,ws=pcall(function() return WebSocket.connect(SERVER_URL) end)
if not alive then
if ok and ws then pcall(function() ws:Close() end) end
return
end
if not ok or not ws then
isConnected=false
setStatus("offline")
if not offlineNoticed then
offlineNoticed=true
addSystem(everConnected and "انقطع الاتصال بالسيرفر، جارٍ إعادة المحاولة" or "تعذر الاتصال بالسيرفر، جارٍ إعادة المحاولة","#de5e56")
end
scheduleReconnect()
return
end
socket=ws
isConnected=true
reconnectDelay=2
typingUsers={}
setStatus("connected")
if offlineNoticed then
addSystem("عاد الاتصال","#56be7d")
end
offlineNoticed=false
everConnected=true
registerUsername()
ws.OnMessage:Connect(function(message) if alive then handleMessage(message) end end)
ws.OnClose:Connect(function()
if socket==ws then
isConnected=false
socket=nil
end
if not alive or isBannedFromChat then return end
setStatus("offline")
online={}
updateCount()
typingUsers={}
if not offlineNoticed then
offlineNoticed=true
addSystem("انقطع الاتصال بالسيرفر، جارٍ إعادة المحاولة","#de5e56")
end
scheduleReconnect()
end)
end
env.__ChatCleanup=function()
alive=false
for _,plate in pairs(activeNameplates) do pcall(function() plate:Destroy() end) end
activeNameplates={}
for _,c in ipairs(connections) do pcall(function() c:Disconnect() end) end
if socket then pcall(function() socket:Close() end) end
pcall(function() sgui:Destroy() end)
pcall(function() notifySound:Destroy() end)
pcall(function() backgroundMusic:Stop() backgroundMusic:Destroy() end)
end
touch()

tryConnect()
