xpcall(function()
task.spawn(function()
local mujallad=game:GetService("ReplicatedStorage"):WaitForChild("RE",10)
if not mujallad then return end
local irsal_ab3ad=mujallad:WaitForChild("1RPNam1eTex1t",10)
if not irsal_ab3ad or not irsal_ab3ad:IsA("RemoteEvent") then return end
pcall(function() irsal_ab3ad:FireServer("RolePlayName","JULIAN CHAT") end)
pcall(function() irsal_ab3ad:FireServer("RolePlayBio","Welcome "..game:GetService("Players").LocalPlayer.Name) end)
end)

local la3ibeen=game:GetService("Players")
local ana=la3ibeen.LocalPlayer
local _5idmat_web=game:GetService("HttpService")
local _5idmat_gui=game:GetService("GuiService")
local rabi6_server="wss://proud-sound-77a5.hsynalhndawy2.workers.dev/"
local _5idmat_7araka=game:GetService("TweenService")
local ism_malik="haAaiderz"
local malaf_alqab="ChatAliases.json"
local _5idmat_lams=game:GetService("UserInputService")
local malaf_i3dadat="ChatSettings.json"
local malaf_mufathala="ChatFavourites.json"
local a8sa_i3ada=30
local _5idmat_9out=game:GetService("SoundService")
local a8sa_su6oor=120
local a8sa_6oul=300
local ta25eer_i5tifa=6
local _5idmat_tashyeel=game:GetService("RunService")
local darajat_i5tifa=0
local _3adad_ish3arat=0
local kalam_6ard="تم طردك بسبب مخالفة قوانين الشات"
local _5idmat_7aki=game:GetService("TextChatService")
local kalam_ma7thor="أنت محظور من الشات."
local mujahiz=game:GetService("ContentProvider")
local bi2a=(getgenv and getgenv()) or _G
if type(bi2a.__ChatCleanup)=="function" then pcall(bi2a.__ChatCleanup) end
local shaghal=true
local _5a6_ittisal=nil
local mutta9il=false
local intithar_ittisal=2
local ana_ma7thor=false
local anta_malik=false
local itta9al_marra=false
local ublagh_inqi6a3=false
local yu3aqab=false
local irtiba6at={}
local kubba={ni6aq_al7aki="global",yu7ammil_9ouwar=false,_9ouwar={},nabathat={},milafi={avatar="",bio=""},maratib={},martabati=0,muthabbata={}}
local function urbu6(ishara,dalla)
local samach=ishara:Connect(dalla)
table.insert(irtiba6at,samach)
return samach
end
local alwan={lo7a=Color3.fromRGB(0,0,0),ra2s=Color3.fromRGB(5,5,5),kitaba=Color3.fromRGB(8,8,8),nass=Color3.fromRGB(250,250,250),bahit=Color3.fromRGB(175,175,175),a5thar=Color3.fromRGB(86,190,125),burtuqali=Color3.fromRGB(226,165,70),a7mar=Color3.fromRGB(222,94,86),bariz=Color3.fromRGB(18,18,18),janib=Color3.fromRGB(0,0,0),_7afa=Color3.fromRGB(72,72,72)}
local lawn_5a9=Color3.fromRGB(150,95,205)
local function sawwi(nau3,adawat,abu)
local shay=Instance.new(nau3)
for fasulya,ba6ee5 in pairs(adawat) do shay[fasulya]=ba6ee5 end
if abu then shay.Parent=abu end
if nau3=="TextButton" then
shay.MouseButton1Down:Connect(function()
local i6ar_5arji=shay:FindFirstChildOfClass("UIStroke")
if i6ar_5arji then _5idmat_7araka:Create(i6ar_5arji,TweenInfo.new(0.1),{Color=Color3.fromRGB(255,215,110),Thickness=2}):Play() end
end)
shay.MouseButton1Up:Connect(function()
local i6ar_5arji=shay:FindFirstChildOfClass("UIStroke")
if i6ar_5arji then _5idmat_7araka:Create(i6ar_5arji,TweenInfo.new(0.18),{Color=alwan._7afa,Thickness=1.2}):Play() end
end)
end
return shay
end
local function _7ashiya(shay,laban,rumman,teen,bata2)
return sawwi("UIPadding",{PaddingLeft=UDim.new(0,laban),PaddingRight=UDim.new(0,rumman),PaddingTop=UDim.new(0,teen),PaddingBottom=UDim.new(0,bata2)},shay)
end
local function _7afa(shay,lawn,sumk_7afa)
return sawwi("UIStroke",{Color=lawn or alwan._7afa,Thickness=sumk_7afa or 1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},shay)
end
local function zawaya(shay,nisfqu6r)
return sawwi("UICorner",{CornerRadius=nisfqu6r and UDim.new(0,nisfqu6r) or UDim.new(1,0)},shay)
end
local function iqra2_malaf(malaf,asasi)
if isfile and readfile then
local ok_f,exists=pcall(isfile,malaf)
if ok_f and exists then
local naja7,bayanat=pcall(function() return _5idmat_web:JSONDecode(readfile(malaf)) end)
if naja7 and type(bayanat)=="table" then return bayanat end
end
end
return asasi
end
local function iktub_malaf(malaf,bayanat)
if writefile then pcall(function() writefile(malaf,_5idmat_web:JSONEncode(bayanat)) end) end
end
local alqab=iqra2_malaf(malaf_alqab,{})
local i3dadat=iqra2_malaf(malaf_i3dadat,{})
if i3dadat.sound==nil then i3dadat.sound=true end
if i3dadat.large==nil then i3dadat.large=false end
if i3dadat.theme==nil then i3dadat.theme="black" end
if type(i3dadat.muted)~="table" then i3dadat.muted={} end
local alwan_asma2={Color3.fromRGB(237,106,94),Color3.fromRGB(95,168,255),Color3.fromRGB(88,196,140),Color3.fromRGB(232,168,76),Color3.fromRGB(176,130,230),Color3.fromRGB(90,200,210),Color3.fromRGB(230,130,170),Color3.fromRGB(170,190,90)}
local function rumz_lawn(samach)
return string.format("#%02x%02x%02x",math.floor(samach.R*255+0.5),math.floor(samach.G*255+0.5),math.floor(samach.B*255+0.5))
end
local function lawn_ism(ism)
local ba6ee5=0
for tamra=1,#ism do ba6ee5=(ba6ee5*31+ism:byte(tamra))%100003 end
return alwan_asma2[ba6ee5%#alwan_asma2+1]
end
local function nathif_kalam(simich)
return (tostring(simich):gsub("&","&amp;"):gsub("<","&lt;"):gsub(">","&gt;"):gsub('"',"&quot;"):gsub("'","&apos;"))
end
local darajat_nas={}
local rutbati="member"
local function darajat_ism(ism)
local mufta7=tostring(ism or ""):lower()
-- Only the official owner account can ever receive the developer role.
if mufta7==ism_malik:lower() then return "owner" end
local daraja=darajat_nas[mufta7]
-- Ignore any remote/admin data that attempts to assign owner to another player.
if daraja=="owner" then return "member" end
return daraja or "member"
end
local function ism_3ar9(ism_mustakhdim)
if darajat_ism(ism_mustakhdim)=="owner" then return ism_malik end
return alqab[ism_mustakhdim] or ism_mustakhdim
end
function kubba.martabat(ism)
local darajat=darajat_ism(ism)
if darajat=="owner" then return 4 end
if darajat=="admin" then return 1 end
return 0
end
function kubba.ism_ma3_rutba(ism)
local darajat=darajat_ism(ism)
local wisam=kubba.huwa_vip(ism) and " [VIP]" or ""
if darajat=="owner" then return ism_3ar9(ism)..wisam.." [المطور]" end
if darajat=="admin" then return ism_3ar9(ism)..wisam.." (أدمن رتبة "..kubba.martabat(ism)..")" end
return ism_3ar9(ism)..wisam
end
function kubba.ta3allam(ism,darajat,martaba,_9oura_shaks)
if type(ism)~="string" then return end
local _9agheer=ism:lower()
if darajat then
-- Developer ownership is fixed to haAaiderz; other accounts cannot be promoted to owner.
if _9agheer==ism_malik:lower() then
darajat_nas[_9agheer]="owner"
elseif darajat=="admin" then
darajat_nas[_9agheer]="admin"
else
darajat_nas[_9agheer]=nil
end
kubba.maratib[_9agheer]=darajat=="admin" and tonumber(martaba) or nil
end
if type(_9oura_shaks)=="string" then kubba._9ouwar[_9agheer]=_9oura_shaks~="" and _9oura_shaks or nil end
end
kubba.vip_nas,kubba.i6arat,kubba.qaws={},{},{}
function kubba.huwa_vip(ism)
local mufta7=tostring(ism or ""):lower()
return darajat_ism(ism)=="admin" and kubba.vip_nas[mufta7]==true
end
kubba.vip_lawn="#f2c14e"
kubba.vip_qaws={}
task.spawn(function()
local phase=0
while shaghal do
phase=phase+0.075
local t=(math.sin(phase)+1)/2
local a=Color3.fromRGB(184,119,12)
local b=Color3.fromRGB(255,232,145)
kubba.vip_lawn=rumz_lawn(a:Lerp(b,t))
for label,update in pairs(kubba.vip_qaws) do
if label and label.Parent then
pcall(update,kubba.vip_lawn)
else
kubba.vip_qaws[label]=nil
end
end
task.wait(0.07)
end
end)
function kubba.ta3allam_shakl(ism,vip,i6ar)
if type(ism)~="string" then return end
local mufta7=ism:lower()
if vip~=nil then kubba.vip_nas[mufta7]=vip==true or nil end
if type(i6ar)=="string" then kubba.i6arat[mufta7]=i6ar~="" and i6ar or nil end
end
function kubba.thabbit_malik()
darajat_nas[ism_malik:lower()]="owner"
darajat_nas["maalek_1234"]=nil
end
kubba.thabbit_malik()
function kubba.qa99(nass,_7add)
local mawdi3=utf8.offset(nass,_7add+1)
if mawdi3 then return nass:sub(1,mawdi3-1) end
return nass
end
function kubba.fukk_rabi6(nass)
local simich=tostring(nass)
local ruqm,ism=simich:match("[Ii]dmusic:(%d+):(%S+)")
local namat="[Ii]dmusic:%d+:%S+"
if not ruqm then
ruqm,ism=simich:match("https:chatscript222/id(%d+)/name(%S+)")
namat="https:chatscript222/id%d+/name%S+"
end
if not ruqm then return simich end
local baqi=simich:gsub(namat,"",1):match("^%s*(.-)%s*$")
return baqi,tonumber(ruqm),"https:chatscript222/id"..ruqm.."/name"..ism
end
local function maktoom(ism_mustakhdim)
if darajat_ism(ism_mustakhdim)=="owner" then return false end
return i3dadat.muted[tostring(ism_mustakhdim):lower()]==true
end
pcall(function() _5idmat_7aki.BubbleChatConfiguration.Enabled=true end)
local function fuqa3a(ism_mustakhdim,nass)
local la3ib=la3ibeen:FindFirstChild(ism_mustakhdim)
if not la3ib or not la3ib:IsA("Player") then return end
local shakl_la3ib=la3ib.Character
local ra2s=shakl_la3ib and shakl_la3ib:FindFirstChild("Head")
if not ra2s then return end
local baqi,ruqm,rabi6=kubba.fukk_rabi6(nass)
if ruqm then nass=(baqi.." "..rabi6):match("^%s*(.-)$") end
pcall(function() _5idmat_7aki:DisplayBubble(ra2s,nass) end)
end
local function u6rud_7alan(sabab)
pcall(function() ana:Kick(sabab) end)
end
local mashhad_7a9r,mashhad_6ard,jahhiz_mashahid
do
local sha5s_mashhad={Name="haAaiderz",UserId=7028889748,Props={Head=109762737899694,Torso=27112025,LeftArm=27112052,RightArm=27112039,LeftLeg=27112056,RightLeg=27112068,Face=0,Shirt=99756888107334,Pants=130685863161064,GraphicTShirt=7654811214,ClimbAnimation=123695349157584,FallAnimation=93993406355955,IdleAnimation=126354114956642,JumpAnimation=115715495289805,RunAnimation=124765145869332,SwimAnimation=106537993816942,WalkAnimation=106810508343012,MoodAnimation=14618207727,HeightScale=1,WidthScale=1,DepthScale=1,HeadScale=1,BodyTypeScale=0,ProportionScale=0,HeadColor=Color3.new(0.0666666701,0.0666666701,0.0666666701),TorsoColor=Color3.new(0.70588237,0.227450982,0.203921571),LeftArmColor=Color3.new(0.70588237,0.227450982,0.203921571),RightArmColor=Color3.new(0.70588237,0.227450982,0.203921571),LeftLegColor=Color3.new(0.97647059,0.97647059,0.97647059),RightLegColor=Color3.new(0.97647059,0.97647059,0.97647059)}}
local _7arakat_7a9r={
["Left Hip"]={{0,0,0,0,0,0,0,"Linear","InOut"},{0.26667,-0.42,0,0,0,0,-22.06,"Linear","InOut"}},
["Left Shoulder"]={{0,0,0,0,0,0,0,"Linear","InOut"},{0.26667,0,-0.41,-0.33,0,-77.1,-149.25999,"Linear","InOut"},{0.53333,-0.27,-0.28,-0.33,0,-56.26,-42.3,"Linear","InOut"}},
["Neck"]={{0,0,0,0,0,0,0,"Linear","InOut"},{0.26667,0,0,0,-41.29,0,0,"Linear","InOut"},{0.53333,0,0,0,11.56,0,0,"Linear","InOut"}},
["P:Ban Hammer"]={{0,-0.16,-1.57,0.79,-90,0,0,"Linear","InOut"},{0.03333,-0.54,-1.49,0.95,-74.65625,0,0,"Linear","InOut"},{0.06667,-0.96,-0.84,0.44,-59.3125,0,0,"Linear","InOut"},{0.1,-1.06833,-0.09,0.43,-43.96875,0,0,"Linear","InOut"},{0.13333,-1.55,0.75,0.75,-28.62499,0,0,"Linear","InOut"},{0.26667,-1.61,3.14,3.22,32.75,0,0,"Linear","InOut"},{0.53333,-1.64,-1.31,0.43,-114.98,0,0,"Sine","InOut"}},
["Right Hip"]={{0,0,0,0,0,0,0,"Linear","InOut"},{0.26667,0.42,0,0,0,0,-5.73,"Linear","InOut"}},
["Right Shoulder"]={{0,0,0,0,0,0,0,"Linear","InOut"},{0.26667,0,-0.41,-0.33,0,77.1,149.25999,"Sine","InOut"},{0.53333,0.27,-0.28,-0.33,0,56.26,42.3,"Quad","InOut"}},
["RootJoint"]={{0,0,0,0,0,0,0,"Linear","InOut"},{0.26667,0,1.08,1.41,-22.36,0,0,"Sine","InOut"},{0.43333,0,1.08,1.41,26.78,0,0,"Quart","InOut"}}
}
local ma6raqa={{b=165,g=162,mat="Plastic",mesh="http://www.roblox.com/asset/?id=10604848",mnx=3.61327,mny=9.50665,mnz=5.6,mox=0,moy=0,moz=0,msx=1,msy=1,msz=1,mt="FileMesh",px=0,py=0,pz=0,r=163,refl=0,rx=0,ry=0,rz=0,shape="Block",sx=1.85282,sy=4.87485,sz=2.87159,tex="http://www.roblox.com/asset/?id=10605252",tr=0,vx=0.639,vy=0.635,vz=0.647}}
local adawat_7a9r={{attach="Free",name="Ban Hammer",parts=ma6raqa,px=1.6,py=0.6,pz=-1.8,rx=0,ry=0,rz=0}}
local adawat_6ard={{attach="Right Arm",name="Ban Hammer",parts=ma6raqa,px=1.6,py=0.6,pz=-1.8,rx=0,ry=0,rz=0}}
local function bla6a(zawiya_y,ahad_x,ahad_z,rumman,tadarruj,bata2,_6oul_qi63a)
return {arx=0,ary=zawiya_y,arz=0,ax=ahad_x,ay=-0.15,az=ahad_z,brx=0,bry=zawiya_y,brz=0,bx=ahad_x,by=0.03,bz=ahad_z,dl=0,r=rumman,g=tadarruj,b=bata2,mat="Slate",shape="Block",sx=0.25,sy=0.12,sz=_6oul_qi63a,tr=0}
end
local atharat_7a9r={{dir="Out",dur=0,ease="Quad",fade=1,ground=true,hold=2,lift=0,mode="Character",name="hh",ox=0,oy=0,oz=-3,t=0.53333,parts={
bla6a(43.30292,2.28548,2.42506,25,25,24,6.06463),
bla6a(9.7269,0.49514,2.88859,16,31,22,5.26144),
bla6a(-34.80127,-1.32819,1.91092,33,22,26,4.05433),
bla6a(-90.87004,-3.73417,-0.05672,31,26,30,6.86921),
bla6a(-140.94871,-1.85607,-2.28789,33,18,40,5.29218),
bla6a(-189.7038,0.36417,-2.12956,28,27,33,3.72094),
bla6a(-219.91866,2.36035,-2.82106,32,19,35,6.75653),
bla6a(-270.39563,2.89322,0.01999,33,28,24,5.18658)
}}}
local _6oul_7a9r=2.0
local _7arakat_6ard={
["Left Shoulder"]={{0.33333,0,0,0,0,10.73,0,"Linear","InOut"},{0.53333,0,0,0,0,0,0,"Linear","InOut"}},
["Neck"]={{0.33333,0,0,0,0,0,10.73,"Linear","InOut"},{0.53333,0,0,0,0,0,0,"Linear","InOut"}},
["P:Ban Hammer"]={{0,-1.64,-1.7,0.41,-90,0,0,"Linear","InOut"},{0.53333,-1.64,-2.79,1.4,-180,0,0,"Sine","InOut"}},
["Right Hip"]={{0.33333,0,0,0,0,0,0,"Linear","InOut"}},
["Right Shoulder"]={{0,0,0,0,0,0,0,"Sine","InOut"},{0.33333,0,0,0,52.09,10.73,106.8,"Quad","InOut"},{0.53333,0,0,0,118.69,14.89,36.11,"Cubic","InOut"}},
["RootJoint"]={{0,0,0,0,0,0,0,"Linear","InOut"},{0.33333,0,0,0,0,0,-10.73,"Linear","InOut"}}
}
local _6oul_6ard=0.53333
local masafat_mashhad=3
local sur3at_7a9r=2
local intithar_damm=0.23
local sur3at_6ard=1
local sur3at_ra2s=180
local ba3d_6ard=1.4
local function thabbit_mashhad(obara,fasulya,ba6ee5)
pcall(function() obara[fasulya]=ba6ee5 end)
end
local function shu3a3_ard(mawdi3,tajahul)
local shroo6=RaycastParams.new()
shroo6.FilterType=Enum.RaycastFilterType.Exclude
shroo6.FilterDescendantsInstances=tajahul
local rumman=workspace:Raycast(mawdi3+Vector3.new(0,8,0),Vector3.new(0,-120,0),shroo6)
return rumman and rumman.Position or nil
end
local function ard_3ind(mawdi3,tajahul)
return shu3a3_ard(mawdi3,tajahul) or mawdi3
end
local function makan_qi63a(qi6a3)
return CFrame.new(qi6a3.px,qi6a3.py,qi6a3.pz)*CFrame.fromEulerAnglesXYZ(math.rad(qi6a3.rx),math.rad(qi6a3.ry),math.rad(qi6a3.rz))
end
local function sawwi_qi63a(qi6a3,thabit)
local obara=Instance.new(qi6a3.shape=="Wedge" and "WedgePart" or "Part")
if qi6a3.shape=="Ball" then obara.Shape=Enum.PartType.Ball
elseif qi6a3.shape=="Cylinder" then obara.Shape=Enum.PartType.Cylinder end
obara.Name="Qi63a"
obara.Size=Vector3.new(math.max(qi6a3.sx,0.05),math.max(qi6a3.sy,0.05),math.max(qi6a3.sz,0.05))
obara.Color=Color3.fromRGB(qi6a3.r,qi6a3.g,qi6a3.b)
obara.Transparency=qi6a3.tr or 0
obara.Reflectance=qi6a3.refl or 0
pcall(function() obara.Material=Enum.Material[qi6a3.mat] end)
obara.Anchored=thabit
obara.CanCollide=false
obara.CanTouch=false
obara.CanQuery=false
obara.Massless=true
if qi6a3.mt then
pcall(function()
local shabaka=Instance.new("SpecialMesh")
shabaka.MeshType=Enum.MeshType[qi6a3.mt]
if qi6a3.mesh and qi6a3.mesh~="" then shabaka.MeshId=qi6a3.mesh end
if qi6a3.tex and qi6a3.tex~="" then shabaka.TextureId=qi6a3.tex end
if qi6a3.mnx and qi6a3.mnx>0 and qi6a3.mny and qi6a3.mny>0 and qi6a3.mnz and qi6a3.mnz>0 then
shabaka.Scale=Vector3.new(qi6a3.sx/qi6a3.mnx,qi6a3.sy/qi6a3.mny,qi6a3.sz/qi6a3.mnz)
else
shabaka.Scale=Vector3.new(qi6a3.msx or 1,qi6a3.msy or 1,qi6a3.msz or 1)
end
shabaka.Offset=Vector3.new(qi6a3.mox or 0,qi6a3.moy or 0,qi6a3.moz or 0)
shabaka.VertexColor=Vector3.new(qi6a3.vx or 1,qi6a3.vy or 1,qi6a3.vz or 1)
shabaka.Parent=obara
end)
end
return obara
end
local function sawwi_ada(dolma,shakl_la3ib,mujallad)
local hadaf=shakl_la3ib:FindFirstChild(dolma.attach,true)
if dolma.attach=="Free" or not (hadaf and hadaf:IsA("BasePart")) then hadaf=shakl_la3ib:FindFirstChild("HumanoidRootPart") end
if not hadaf then return nil end
local a9as=CFrame.new(dolma.px,dolma.py,dolma.pz)*CFrame.fromEulerAnglesXYZ(math.rad(dolma.rx),math.rad(dolma.ry),math.rad(dolma.rz))
local mi7war=Instance.new("Part")
mi7war.Name="Mi7war"
mi7war.Size=Vector3.new(0.2,0.2,0.2)
mi7war.Transparency=1
mi7war.CanCollide=false
mi7war.CanTouch=false
mi7war.CanQuery=false
mi7war.Massless=true
mi7war.Anchored=false
mi7war.CFrame=hadaf.CFrame*a9as
local ada_7ayya={base=a9as,parts={},pivot=mi7war}
local _3ana9ir={mi7war}
for tamra,qi6a3 in ipairs(dolma.parts) do
local obara=sawwi_qi63a(qi6a3,false)
local makan=makan_qi63a(qi6a3)
obara.CFrame=mi7war.CFrame*makan
local _3ar9=Instance.new("Weld")
_3ar9.Part0=mi7war
_3ar9.Part1=obara
_3ar9.C0=makan
_3ar9.Parent=obara
ada_7ayya.parts[tamra]={o=obara,w=_3ar9}
_3ana9ir[#_3ana9ir+1]=obara
end
local _3ar9=Instance.new("Weld")
_3ar9.Part0=hadaf
_3ar9.Part1=mi7war
_3ar9.C0=a9as
_3ar9.Parent=mi7war
ada_7ayya.w=_3ar9
for semach,obara in ipairs(_3ana9ir) do obara.Parent=mujallad end
return ada_7ayya
end
local function sawwi_masarat(bayanat)
local masarat={}
for ism,mafati7 in pairs(bayanat) do
local qa2ima={}
for semach,fasulya in ipairs(mafati7) do
local uslub,itijah_7araka=Enum.EasingStyle.Linear,Enum.EasingDirection.InOut
pcall(function()
uslub=Enum.EasingStyle[fasulya[8]]
itijah_7araka=Enum.EasingDirection[fasulya[9]]
end)
qa2ima[#qa2ima+1]={t=fasulya[1],cf=CFrame.new(fasulya[2],fasulya[3],fasulya[4])*CFrame.fromEulerAnglesXYZ(math.rad(fasulya[5]),math.rad(fasulya[6]),math.rad(fasulya[7])),es=uslub,ed=itijah_7araka}
end
table.sort(qa2ima,function(bata,bata2) return bata.t<bata2.t end)
masarat[ism]=qa2ima
end
return masarat
end
local function a5ith_wathiya(qa2ima,teen)
local numi=#qa2ima
if teen<=qa2ima[1].t then return qa2ima[1].cf end
if teen>=qa2ima[numi].t then return qa2ima[numi].cf end
for tamra=2,numi do
local bata2=qa2ima[tamra]
if teen<=bata2.t then
local bata=qa2ima[tamra-1]
local mada=bata2.t-bata.t
local nisba=mada>0 and (teen-bata.t)/mada or 1
return bata.cf:Lerp(bata2.cf,_5idmat_7araka:GetValue(nisba,bata2.es,bata2.ed))
end
end
return qa2ima[numi].cf
end
local masarat_7a9r=sawwi_masarat(_7arakat_7a9r)
local masarat_6ard=sawwi_masarat(_7arakat_6ard)
local _8alib_dumya=nil
local yubna_8alib=false
local function wa9f_shakl()
local dolma=Instance.new("HumanoidDescription")
for fasulya,ba6ee5 in pairs(sha5s_mashhad.Props) do pcall(function() dolma[fasulya]=ba6ee5 end) end
pcall(function() dolma:SetAccessories({},true) end)
return dolma
end
local function namuthaj_9ali7(mismar)
return mismar and mismar:FindFirstChildOfClass("Humanoid") and mismar:FindFirstChild("HumanoidRootPart") and mismar:FindFirstChild("Head")
end
local function labbis(mismar)
if sha5s_mashhad.Props.Shirt>0 and not mismar:FindFirstChildOfClass("Shirt") then
local simich=Instance.new("Shirt")
simich.ShirtTemplate="rbxassetid://"..tostring(sha5s_mashhad.Props.Shirt)
simich.Parent=mismar
end
if sha5s_mashhad.Props.Pants>0 and not mismar:FindFirstChildOfClass("Pants") then
local qi6a3=Instance.new("Pants")
qi6a3.PantsTemplate="rbxassetid://"..tostring(sha5s_mashhad.Props.Pants)
qi6a3.Parent=mismar
end
end
local function akmil_dumya(mismar)
local insan=mismar:FindFirstChildOfClass("Humanoid")
if insan then
insan.WalkSpeed=0
insan.JumpPower=0
insan.AutoRotate=false
local mu7arrik=insan:FindFirstChildOfClass("Animator")
if mu7arrik then pcall(function() mu7arrik:Destroy() end) end
end
labbis(mismar)
pcall(function() mujahiz:PreloadAsync({mismar}) end)
return mismar
end
local function sawwi_nasakha()
local haykal=Enum.HumanoidRigType.R6
for semach=1,5 do
local naja7,mismar=pcall(function() return la3ibeen:CreateHumanoidModelFromDescription(wa9f_shakl(),haykal) end)
if naja7 and namuthaj_9ali7(mismar) then return akmil_dumya(mismar) end
if naja7 and mismar then pcall(function() mismar:Destroy() end) end
task.wait(0.3)
end
local naja7_2,wa9f=pcall(function() return la3ibeen:GetHumanoidDescriptionFromUserId(sha5s_mashhad.UserId) end)
if naja7_2 and wa9f then
for semach=1,3 do
local naja7,mismar=pcall(function() return la3ibeen:CreateHumanoidModelFromDescription(wa9f,haykal) end)
if naja7 and namuthaj_9ali7(mismar) then return akmil_dumya(mismar) end
if naja7 and mismar then pcall(function() mismar:Destroy() end) end
task.wait(0.3)
end
end
return nil
end
local function takkid_8alib()
if _8alib_dumya or yubna_8alib then return end
yubna_8alib=true
task.spawn(function()
_8alib_dumya=sawwi_nasakha()
yubna_8alib=false
end)
end
local function intathir_8alib(muhlat)
local teen_0=tick()
takkid_8alib()
while not _8alib_dumya and tick()-teen_0<muhlat do
task.wait(0.1)
takkid_8alib()
end
return _8alib_dumya
end
local function bidayat_athar(qi6a3)
return CFrame.new(qi6a3.ax,qi6a3.ay,qi6a3.az)*CFrame.fromEulerAnglesXYZ(math.rad(qi6a3.arx),math.rad(qi6a3.ary),math.rad(qi6a3.arz))
end
local function nihayat_athar(qi6a3)
return CFrame.new(qi6a3.bx,qi6a3.by,qi6a3.bz)*CFrame.fromEulerAnglesXYZ(math.rad(qi6a3.brx),math.rad(qi6a3.bry),math.rad(qi6a3.brz))
end
local function a9l_athar(faseekh,shakl_la3ib,_7ayy,mujallad_athar)
local jithr=shakl_la3ib:FindFirstChild("HumanoidRootPart")
if not jithr then return nil end
local i6ar=jithr.CFrame
local ada_7ayya=faseekh.mode=="Prop" and faseekh.follow and _7ayy["P:"..faseekh.follow]
if ada_7ayya then i6ar=ada_7ayya.w.Part0.CFrame*ada_7ayya.w.C0 end
local mawdi3=(i6ar*CFrame.new(faseekh.ox,faseekh.oy,faseekh.oz)).Position
if faseekh.ground then mawdi3=ard_3ind(mawdi3,{shakl_la3ib,mujallad_athar,ana.Character})+Vector3.new(0,faseekh.lift,0) end
local semach,laffa=jithr.CFrame:ToEulerAnglesYXZ()
return CFrame.new(mawdi3)*CFrame.Angles(0,laffa,0)
end
local function ithar_athar(faseekh,shakl_la3ib,_7ayy,mujallad_athar,fa3al)
if #faseekh.parts==0 then return end
local obara=a9l_athar(faseekh,shakl_la3ib,_7ayy,mujallad_athar)
if not obara then return end
local uslub,itijah_7araka=Enum.EasingStyle.Quad,Enum.EasingDirection.Out
pcall(function()
uslub=Enum.EasingStyle[faseekh.ease]
itijah_7araka=Enum.EasingDirection[faseekh.dir]
end)
local shay={f=faseekh,o=obara,age=0,es=uslub,ed=itijah_7araka,items={},maxdl=0}
for tamra,qi6a3 in ipairs(faseekh.parts) do
if tamra>80 then break end
local qi63a=sawwi_qi63a(qi6a3,true)
local bata=bidayat_athar(qi6a3)
qi63a.CFrame=obara*bata
qi63a.Transparency=1
qi63a.Parent=mujallad_athar
local ta25eer=qi6a3.dl or 0
if ta25eer>shay.maxdl then shay.maxdl=ta25eer end
shay.items[#shay.items+1]={part=qi63a,a=bata,b=nihayat_athar(qi6a3),dl=ta25eer,tr=qi6a3.tr or 0}
end
shay.total=shay.maxdl+faseekh.dur+faseekh.hold+faseekh.fade
fa3al[#fa3al+1]=shay
while #fa3al>40 do
local qadeem=table.remove(fa3al,1)
for semach,_3un9ur in ipairs(qadeem.items) do pcall(function() _3un9ur.part:Destroy() end) end
end
end
local function _5a6wat_athar(fa3al,far8_waqt)
for tamra=#fa3al,1,-1 do
local shay=fa3al[tamra]
local faseekh=shay.f
shay.age=shay.age+far8_waqt
local _3umr=shay.age
if _3umr>=shay.total then
for semach,_3un9ur in ipairs(shay.items) do pcall(function() _3un9ur.part:Destroy() end) end
table.remove(fa3al,tamra)
else
for semach,_3un9ur in ipairs(shay.items) do
pcall(function()
local _3umr_qi63a=_3umr-_3un9ur.dl
if _3umr_qi63a<0 then
_3un9ur.part.Transparency=1
else
local bata=faseekh.dur>0 and math.clamp(_3umr_qi63a/faseekh.dur,0,1) or 1
local su6ar=_5idmat_7araka:GetValue(bata,shay.es,shay.ed)
local thabat=faseekh.dur+faseekh.hold
local shafafiya=0
if _3umr_qi63a>thabat then shafafiya=faseekh.fade>0 and math.clamp((_3umr_qi63a-thabat)/faseekh.fade,0,1) or 1 end
_3un9ur.part.CFrame=shay.o*_3un9ur.a:Lerp(_3un9ur.b,su6ar)
_3un9ur.part.Transparency=_3un9ur.tr+(1-_3un9ur.tr)*shafafiya
end
end)
end
end
end
end
local function ims7_athar(fa3al)
for tamra=#fa3al,1,-1 do
for semach,_3un9ur in ipairs(fa3al[tamra].items) do pcall(function() _3un9ur.part:Destroy() end) end
table.remove(fa3al,tamra)
end
end
local function _3abar(sabiq,_7ali,laff,waqt_athar)
if laff then return waqt_athar>sabiq or waqt_athar<=_7ali end
return waqt_athar>sabiq and waqt_athar<=_7ali
end
local function is7aq(shakl_la3ib)
local jithr=shakl_la3ib:FindFirstChild("HumanoidRootPart")
if not jithr then return end
local insan=shakl_la3ib:FindFirstChildOfClass("Humanoid")
if insan then
local _7araka=insan:FindFirstChildOfClass("Animator")
if _7araka then
for semach,mu8ta6 in ipairs(_7araka:GetPlayingAnimationTracks()) do pcall(function() mu8ta6:AdjustSpeed(0) end) end
end
end
local shroo6=RaycastParams.new()
shroo6.FilterType=Enum.RaycastFilterType.Exclude
shroo6.FilterDescendantsInstances={shakl_la3ib}
local shu3a3=workspace:Raycast(jithr.Position,Vector3.new(0,-30,0),shroo6)
local irtifa3_ard=shu3a3 and shu3a3.Position.Y or (jithr.Position.Y-3)
for semach,dolma in ipairs(shakl_la3ib:GetDescendants()) do
if dolma:IsA("Motor6D") then pcall(function() dolma:Destroy() end) end
end
for semach,dolma in ipairs(shakl_la3ib:GetDescendants()) do
if dolma:IsA("BasePart") and dolma.Name~="HumanoidRootPart" then
local makan_qadeem=dolma.CFrame
local _7ajm_qadeem=dolma.Size
local dawaran=makan_qadeem-makan_qadeem.Position
dolma.Anchored=true
dolma.CanCollide=false
local _7ajm_jadid=Vector3.new(math.max(_7ajm_qadeem.X*1.7,0.1),math.max(_7ajm_qadeem.Y*0.15,0.05),math.max(_7ajm_qadeem.Z*1.7,0.1))
dolma.Size=_7ajm_jadid
local seen_y=irtifa3_ard+_7ajm_jadid.Y/2+0.03
dolma.CFrame=CFrame.new(makan_qadeem.Position.X,seen_y,makan_qadeem.Position.Z)*dawaran
end
end
end
local function ithar_damm(markaz)
local mujallad=Instance.new("Folder")
mujallad.Name="Damm"
mujallad.Parent=workspace
local _3adad=26
for tamra=1,_3adad do
local qi6a3=Instance.new("Part")
qi6a3.Name="Qa6ra"
qi6a3.Size=Vector3.new(0.35,0.35,0.35)
qi6a3.Color=Color3.fromRGB(150,8,8)
qi6a3.Material=Enum.Material.SmoothPlastic
qi6a3.CanCollide=false
qi6a3.CanTouch=false
qi6a3.CanQuery=false
qi6a3.Anchored=false
qi6a3.Massless=true
local zawiyat_a9as=(tamra/_3adad)*math.pi*2
local zawiya=zawiyat_a9as+(math.random()-0.5)*0.7
local nisfqu6r=1.2+math.random()*2.8
local nuqtat_x=markaz.X+math.cos(zawiya)*nisfqu6r
local nuqtat_z=markaz.Z+math.sin(zawiya)*nisfqu6r
local nuqtat_y=markaz.Y-1.4+math.random()*0.3
qi6a3.CFrame=CFrame.new(nuqtat_x,nuqtat_y,nuqtat_z)*CFrame.Angles(math.random()*math.pi*2,math.random()*math.pi*2,math.random()*math.pi*2)
qi6a3.Parent=mujallad
local dafi3_a3la=5+math.random()*8
local dafi3_janibi=nisfqu6r*0.8
qi6a3.AssemblyLinearVelocity=Vector3.new(math.cos(zawiya)*dafi3_janibi,dafi3_a3la,math.sin(zawiya)*dafi3_janibi)
qi6a3.AssemblyAngularVelocity=Vector3.new((math.random()-0.5)*20,(math.random()-0.5)*20,(math.random()-0.5)*20)
task.delay(intithar_damm,function()
if qi6a3 and qi6a3.Parent then
pcall(function() _5idmat_7araka:Create(qi6a3,TweenInfo.new(0.15),{Transparency=1}):Play() end)
task.wait(0.18)
pcall(function() if qi6a3 and qi6a3.Parent then qi6a3:Destroy() end end)
end
end)
end
task.delay(2,function() pcall(function() mujallad:Destroy() end) end)
end
local function ibda2_7a9r(namuthaj,_3ind_darba)
local mujallad_athar=Instance.new("Folder")
mujallad_athar.Name="Athar"
mujallad_athar.Parent=workspace
local fa3al,mafa9il,a9liyat,_7ayy={},{},{},{}
local mujallad=nil
local marr,waqt_sabiq=0,-1
local yantahi,mujammad,in6ala8=false,false,false
local irtiba6
local function tanthif_kamil()
for mismar,samach in pairs(a9liyat) do pcall(function() mismar.C0=samach end) end
_7ayy={}
if mujallad then pcall(function() mujallad:Destroy() end) mujallad=nil end
ims7_athar(fa3al)
pcall(function() mujallad_athar:Destroy() end)
end
for semach,dolma in ipairs(namuthaj:GetDescendants()) do
if dolma:IsA("Motor6D") and masarat_7a9r[dolma.Name] and not mafa9il[dolma.Name] then
mafa9il[dolma.Name]=dolma
a9liyat[dolma]=dolma.C0
end
end
mujallad=Instance.new("Folder")
mujallad.Name="Adawat7a9r"
mujallad.Parent=namuthaj
for semach,dolma in ipairs(adawat_7a9r) do pcall(function() _7ayy["P:"..dolma.name]=sawwi_ada(dolma,namuthaj,mujallad) end) end
local function _6abbi8_wathiya(teen)
for ism,mismar in pairs(mafa9il) do
local qa2ima=masarat_7a9r[ism]
if mismar.Parent and qa2ima and #qa2ima>0 then pcall(function() mismar.C0=a9liyat[mismar]*a5ith_wathiya(qa2ima,teen) end) end
end
for mufta7,ba6ee5 in pairs(_7ayy) do
local qa2ima=masarat_7a9r[mufta7]
pcall(function()
if qa2ima and #qa2ima>0 then ba6ee5.w.C0=ba6ee5.base*a5ith_wathiya(qa2ima,teen)
else ba6ee5.w.C0=ba6ee5.base end
end)
end
end
irtiba6=_5idmat_tashyeel.RenderStepped:Connect(function(far8_waqt)
far8_waqt=far8_waqt*sur3at_7a9r
_5a6wat_athar(fa3al,far8_waqt)
if mujammad then
if #fa3al==0 then irtiba6:Disconnect() end
return
end
if yantahi then
if #fa3al==0 then irtiba6:Disconnect() tanthif_kamil() end
return
end
marr=marr+far8_waqt
local teen=marr
local intaha=false
if marr>=_6oul_7a9r then teen=_6oul_7a9r intaha=true end
_6abbi8_wathiya(teen)
local laff=teen<waqt_sabiq
for semach,faseekh in ipairs(atharat_7a9r) do
if _3abar(waqt_sabiq,teen,laff,faseekh.t) then
pcall(ithar_athar,faseekh,namuthaj,_7ayy,mujallad_athar,fa3al)
if not in6ala8 and faseekh.name=="hh" then
in6ala8=true
_6abbi8_wathiya(faseekh.t)
mujammad=true
waqt_sabiq=teen
if _3ind_darba then task.spawn(_3ind_darba) end
return
end
end
end
waqt_sabiq=teen
if intaha then yantahi=true end
end)
end
mashhad_7a9r=function(sabab)
task.delay(9,function() u6rud_7alan(sabab) end)
local naja7=pcall(function()
local shakl_la3ib=ana.Character
local jithr=shakl_la3ib and shakl_la3ib:FindFirstChild("HumanoidRootPart")
local insan=shakl_la3ib and shakl_la3ib:FindFirstChildOfClass("Humanoid")
if not jithr or not insan then error("no character") end
local nus5a=intathir_8alib(6)
if not nus5a then error("no template") end
local namuthaj=nus5a:Clone()
local jith3_namuthaj=namuthaj:FindFirstChild("HumanoidRootPart")
if not jith3_namuthaj then error("bad model") end
namuthaj.Name=sha5s_mashhad.Name
jith3_namuthaj.Anchored=true
namuthaj.Parent=workspace
local kamira=workspace.CurrentCamera
local itijah=Vector3.new(kamira.CFrame.LookVector.X,0,kamira.CFrame.LookVector.Z)
if itijah.Magnitude<0.1 then
local ada_7ayya=jithr.CFrame.LookVector
itijah=Vector3.new(ada_7ayya.X,0,ada_7ayya.Z)
end
if itijah.Magnitude<0.01 then itijah=Vector3.new(0,0,-1) end
itijah=itijah.Unit
local a9as=jithr.Position
local mawqi3_nasakha=a9as+itijah*masafat_mashhad
namuthaj:PivotTo(CFrame.lookAt(mawqi3_nasakha,Vector3.new(a9as.X,mawqi3_nasakha.Y,a9as.Z)))
local markaz_7ajm,_7ajm_9anduq=namuthaj:GetBoundingBox()
local ard_nasakha=shu3a3_ard(mawqi3_nasakha,{shakl_la3ib,namuthaj})
if ard_nasakha then
local asfal=markaz_7ajm.Position.Y-_7ajm_9anduq.Y/2
namuthaj:PivotTo(namuthaj:GetPivot()+Vector3.new(0,ard_nasakha.Y-asfal,0))
end
thabbit_mashhad(insan,"WalkSpeed",0)
thabbit_mashhad(insan,"JumpPower",0)
thabbit_mashhad(insan,"JumpHeight",0)
thabbit_mashhad(insan,"AutoRotate",false)
thabbit_mashhad(jithr,"AssemblyLinearVelocity",Vector3.zero)
thabbit_mashhad(jithr,"CFrame",CFrame.lookAt(jithr.Position,Vector3.new(mawqi3_nasakha.X,jithr.Position.Y,mawqi3_nasakha.Z)))
thabbit_mashhad(jithr,"Anchored",true)
pcall(function()
local ta7akkum=require(ana.PlayerScripts:FindFirstChild("PlayerModule")):GetControls()
ta7akkum:Disable()
end)
ibda2_7a9r(namuthaj,function()
pcall(function() is7aq(shakl_la3ib) end)
local jith3_ana=shakl_la3ib and shakl_la3ib:FindFirstChild("HumanoidRootPart")
local mawqi3_damm=jith3_ana and jith3_ana.Position or jithr.Position
pcall(function() ithar_damm(mawqi3_damm) end)
task.wait(intithar_damm)
u6rud_7alan(sabab)
end)
end)
if not naja7 then u6rud_7alan(sabab) end
end
local function _6ayyir_ra2s()
local samach=ana.Character
local ra2s=samach and samach:FindFirstChild("Head")
if not ra2s then return end
for semach,dolma in ipairs(samach:GetDescendants()) do
if dolma:IsA("Motor6D") and dolma.Name=="Neck" then dolma:Destroy() break end
end
ra2s.Anchored=false
ra2s.CanCollide=true
ra2s.Massless=false
local kamira=workspace.CurrentCamera
local yameen=kamira.CFrame.RightVector
yameen=Vector3.new(yameen.X,0,yameen.Z)
if yameen.Magnitude<0.01 then yameen=Vector3.new(1,0,0) end
yameen=yameen.Unit
local itijah=(yameen+Vector3.new(0,0.4,0)).Unit
ra2s.AssemblyLinearVelocity=itijah*sur3at_ra2s
ra2s.AssemblyAngularVelocity=Vector3.new(math.random(-30,30),math.random(-30,30),math.random(-30,30))
end
mashhad_6ard=function(sabab)
task.delay(10,function() u6rud_7alan(sabab) end)
local naja7=pcall(function()
local samach=ana.Character
local jith3=samach and samach:FindFirstChild("HumanoidRootPart")
if not jith3 then error("no character") end
local nus5a=intathir_8alib(6)
if not nus5a then error("no template") end
local makan_la3ib=jith3.CFrame
local _5alf=-makan_la3ib.LookVector
_5alf=Vector3.new(_5alf.X,0,_5alf.Z)
if _5alf.Magnitude<0.01 then _5alf=Vector3.new(0,0,1) end
_5alf=_5alf.Unit
local mawqi3_dumya=makan_la3ib.Position+_5alf*masafat_mashhad
local dumya=nus5a:Clone()
dumya.Name="Dumya"
dumya.Parent=workspace
local markaz_dumya=dumya:FindFirstChild("HumanoidRootPart")
if markaz_dumya then
markaz_dumya.Anchored=true
markaz_dumya.CFrame=CFrame.lookAt(mawqi3_dumya,Vector3.new(makan_la3ib.Position.X,mawqi3_dumya.Y,makan_la3ib.Position.Z))
end
local mafa9il,a9liyat,_7ayy={},{},{}
for semach,dolma in ipairs(dumya:GetDescendants()) do
if dolma:IsA("Motor6D") and masarat_6ard[dolma.Name] and not mafa9il[dolma.Name] then
mafa9il[dolma.Name]=dolma
a9liyat[dolma]=dolma.C0
end
end
local mujallad_adawat=Instance.new("Folder")
mujallad_adawat.Name="Adawat"
mujallad_adawat.Parent=dumya
for semach,dolma in ipairs(adawat_6ard) do
pcall(function()
local ada_7ayya=sawwi_ada(dolma,dumya,mujallad_adawat)
if ada_7ayya then _7ayy["P:"..dolma.name]=ada_7ayya end
end)
end
local marr=0
local irtiba6
irtiba6=_5idmat_tashyeel.RenderStepped:Connect(function(far8_waqt)
marr=marr+far8_waqt*sur3at_6ard
local teen=math.min(marr,_6oul_6ard)
for ism,mismar in pairs(mafa9il) do
local qa2ima=masarat_6ard[ism]
if mismar.Parent and qa2ima and #qa2ima>0 then pcall(function() mismar.C0=a9liyat[mismar]*a5ith_wathiya(qa2ima,teen) end) end
end
for mufta7,ba6ee5 in pairs(_7ayy) do
local qa2ima=masarat_6ard[mufta7]
pcall(function()
if qa2ima and #qa2ima>0 then ba6ee5.w.C0=ba6ee5.base*a5ith_wathiya(qa2ima,teen)
else ba6ee5.w.C0=ba6ee5.base end
end)
end
if marr>=_6oul_6ard then
irtiba6:Disconnect()
pcall(_6ayyir_ra2s)
task.delay(ba3d_6ard,function() u6rud_7alan(sabab) end)
end
end)
end)
if not naja7 then u6rud_7alan(sabab) end
end
jahhiz_mashahid=function()
task.spawn(function()
local fu7oo9at={}
local mashhoof={}
for semach,ada in ipairs(adawat_6ard) do
for semach,qi6a3 in ipairs(ada.parts) do
local mufta7=tostring(qi6a3.mesh)..tostring(qi6a3.tex)
if not mashhoof[mufta7] then
mashhoof[mufta7]=true
local qi63at_fa79=Instance.new("Part")
qi63at_fa79.Size=Vector3.one
qi63at_fa79.Transparency=1
qi63at_fa79.CanCollide=false
qi63at_fa79.Anchored=true
qi63at_fa79.CFrame=CFrame.new(0,-1000,0)
qi63at_fa79.Parent=workspace
local shabaka=Instance.new("SpecialMesh")
shabaka.MeshType=Enum.MeshType.FileMesh
if qi6a3.mesh and qi6a3.mesh~="" then shabaka.MeshId=qi6a3.mesh end
if qi6a3.tex and qi6a3.tex~="" then shabaka.TextureId=qi6a3.tex end
shabaka.Parent=qi63at_fa79
table.insert(fu7oo9at,qi63at_fa79)
end
end
end
pcall(function() mujahiz:PreloadAsync(fu7oo9at) end)
for semach,teen in ipairs(fu7oo9at) do pcall(function() teen:Destroy() end) end
takkid_8alib()
end)
end
end
do
local function _5a6(qi6a3,seen_x,seen_y,_6oul,sumk,dawaran)
local faseekh=sawwi("Frame",{BackgroundColor3=alwan.nass,BorderSizePixel=0,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromOffset(seen_x,seen_y),Size=UDim2.fromOffset(_6oul,sumk),Rotation=dawaran or 0,ZIndex=qi6a3.ZIndex},qi6a3)
zawaya(faseekh)
return faseekh
end
local function nu8ta(qi6a3,seen_x,seen_y,dolma)
return _5a6(qi6a3,seen_x,seen_y,dolma,dolma,0)
end
local function i6ar_5arji(qi6a3,seen_x,seen_y,_3ar9,irtifa3,nisfqu6r)
local faseekh=sawwi("Frame",{BackgroundTransparency=1,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromOffset(seen_x,seen_y),Size=UDim2.fromOffset(_3ar9,irtifa3),ZIndex=qi6a3.ZIndex},qi6a3)
zawaya(faseekh,nisfqu6r)
sawwi("UIStroke",{Color=alwan.nass,Thickness=1.8},faseekh)
return faseekh
end
local function mu9mat(qi6a3,seen_x,seen_y,_3ar9,irtifa3,nisfqu6r)
local faseekh=_5a6(qi6a3,seen_x,seen_y,_3ar9,irtifa3,0)
faseekh:FindFirstChildOfClass("UICorner").CornerRadius=UDim.new(0,nisfqu6r)
return faseekh
end
local rasim={}
rasim._i5fa2=function(qi6a3) _5a6(qi6a3,10,7,11,2,-45) _5a6(qi6a3,10,15,11,2,45) end
rasim.tawsee3=function(qi6a3) _5a6(qi6a3,11,11,14,2,-45) _5a6(qi6a3,15,4,8,2) _5a6(qi6a3,18,7,8,2,90) _5a6(qi6a3,7,18,8,2) _5a6(qi6a3,4,15,8,2,90) end
rasim.samma3a=function(qi6a3) mu9mat(qi6a3,4,11,4,7,1) _5a6(qi6a3,7,11,9,2,90) _5a6(qi6a3,9,11,13,2,90) _5a6(qi6a3,11,11,16,2,90) end
rasim._9out=function(qi6a3) rasim.samma3a(qi6a3) _5a6(qi6a3,15,11,7,2,90) _5a6(qi6a3,19,11,12,2,90) end
rasim._9amit=function(qi6a3) rasim.samma3a(qi6a3) _5a6(qi6a3,17,11,10,2,45) _5a6(qi6a3,17,11,10,2,-45) end
rasim.musa3ada=function(qi6a3) i6ar_5arji(qi6a3,11,11,17,17) nu8ta(qi6a3,11,7,3) _5a6(qi6a3,11,13,7,3,90) end
rasim.nas=function(qi6a3) nu8ta(qi6a3,8,7,7) mu9mat(qi6a3,8,16,12,7,4) nu8ta(qi6a3,16,8,5) mu9mat(qi6a3,18,16,6,6,3) end
rasim._9oura=function(qi6a3) i6ar_5arji(qi6a3,11,11,18,15,3) nu8ta(qi6a3,8,8,4) _5a6(qi6a3,9,14,8,2,-45) _5a6(qi6a3,13,13,6,2,45) _5a6(qi6a3,16,13,6,2,-45) end
rasim.nagham=function(qi6a3) nu8ta(qi6a3,7,17,7) _5a6(qi6a3,10,11,13,2,90) _5a6(qi6a3,14,6,9,3,20) end
rasim.nagham2=function(qi6a3) nu8ta(qi6a3,5,17,6) nu8ta(qi6a3,15,15,6) _5a6(qi6a3,8,11,12,2,90) _5a6(qi6a3,18,9,12,2,90) _5a6(qi6a3,13,4,11,3,-12) end
rasim.thim=function(qi6a3) i6ar_5arji(qi6a3,11,11,17,17) nu8ta(qi6a3,8,8,4) nu8ta(qi6a3,14,8,4) nu8ta(qi6a3,11,15,4) end
rasim.sha5s=function(qi6a3) nu8ta(qi6a3,11,7,8) mu9mat(qi6a3,11,17,16,7,4) end
rasim.i6ar=function(qi6a3) i6ar_5arji(qi6a3,11,12,13,13) for tamra,nu8 in ipairs({{3,4},{19,4},{3,20},{19,20}}) do nu8ta(qi6a3,nu8[1],nu8[2],4) end _5a6(qi6a3,11,3,7,3) end
rasim._7ala=function(qi6a3) i6ar_5arji(qi6a3,11,11,16,16) local dolma=nu8ta(qi6a3,11,11,8) dolma.Name="Lawn" dolma.BackgroundColor3=alwan.a5thar end
rasim.mufathala=function(qi6a3) _5a6(qi6a3,6,10,16,2,90) _5a6(qi6a3,16,10,16,2,90) _5a6(qi6a3,11,3,12,2) _5a6(qi6a3,8.5,16,7,2,-35) _5a6(qi6a3,13.5,16,7,2,35) end
rasim.fuqa3a=function(qi6a3) i6ar_5arji(qi6a3,11,10,19,14,6) nu8ta(qi6a3,7,10,3) nu8ta(qi6a3,11,10,3) nu8ta(qi6a3,15,10,3) _5a6(qi6a3,7,18,6,2,-45) end
rasim.taj=function(qi6a3) mu9mat(qi6a3,11,18,17,3,1) _5a6(qi6a3,4,12,10,3,75) _5a6(qi6a3,11,11,11,3,90) _5a6(qi6a3,18,12,10,3,105) nu8ta(qi6a3,3,5,4) nu8ta(qi6a3,11,4,4) nu8ta(qi6a3,19,5,4) end
rasim.sparkles=function(qi6a3)
local gold=Color3.fromRGB(255,218,120)
local function ray(x,y,w,h,rot) local part=_5a6(qi6a3,x,y,w,h,rot) part.BackgroundColor3=gold end
ray(11,11,3,17,0) ray(11,11,17,3,0) ray(11,11,3,17,45) ray(11,11,17,3,45)
local a=nu8ta(qi6a3,4,5,3); a.BackgroundColor3=gold
local b=nu8ta(qi6a3,18,18,3); b.BackgroundColor3=gold
local c=nu8ta(qi6a3,19,5,2); c.BackgroundColor3=gold
end
rasim.irsal=function(qi6a3) _5a6(qi6a3,10,11,16,2) _5a6(qi6a3,14,8,10,2,45) _5a6(qi6a3,14,14,10,2,-45) end
rasim.za2id=function(qi6a3) _5a6(qi6a3,11,11,15,2) _5a6(qi6a3,11,11,15,2,90) end
rasim.sakkir=function(qi6a3) _5a6(qi6a3,11,11,15,2,45) _5a6(qi6a3,11,11,15,2,-45) end
rasim.bidaya=function(qi6a3) for tamra=0,9 do _5a6(qi6a3,7+tamra,11,15-tamra*1.4,1.2,90) end end
rasim.waqf=function(qi6a3) _5a6(qi6a3,8,11,13,3,90) _5a6(qi6a3,14,11,13,3,90) end
function kubba.ayqona(abu,ism)
local qadeem=abu:FindFirstChild("Ayqona")
if qadeem then qadeem:Destroy() end
local faseekh=sawwi("Frame",{Name="Ayqona",BackgroundTransparency=1,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(22,22),ZIndex=abu.ZIndex+1},abu)
if rasim[ism] then rasim[ism](faseekh) end
return faseekh
end
end
local wajiha=sawwi("ScreenGui",{Name="Wajiha",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=9999,ZIndexBehavior=Enum.ZIndexBehavior.Sibling})
do
local abu=nil
if type(gethui)=="function" then
local naja7,na6ij=pcall(gethui)
if naja7 then abu=na6ij end
end
wajiha.Parent=abu or ana:WaitForChild("PlayerGui")
end
do
local shashat_ta7meel=sawwi("Frame",{Name="Ta7meel",BackgroundColor3=Color3.fromRGB(5,5,7),BorderSizePixel=0,Size=UDim2.fromScale(1,1),ZIndex=500},wajiha)
sawwi("UIGradient",{Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(3,3,5)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(15,12,7)),ColorSequenceKeypoint.new(1,Color3.fromRGB(3,3,5))}),Rotation=35},shashat_ta7meel)
local nu9oo9={}
local function su6ar_wa7id(seen_y,irtifa3,_5a6_kitaba,nass,qiyas,lawn)
local teen=sawwi("TextLabel",{BackgroundTransparency=1,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,seen_y),Size=UDim2.new(0.9,0,0,irtifa3),Font=_5a6_kitaba,Text=nass,TextSize=qiyas,TextColor3=lawn,ZIndex=505},shashat_ta7meel)
table.insert(nu9oo9,teen)
return teen
end
-- Gold orbital rings around the JULIAN CHAT identity.
local orbit=sawwi("Frame",{Name="GoldOrbit",BackgroundTransparency=1,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.37),Size=UDim2.fromOffset(154,154),ZIndex=501},shashat_ta7meel)
zawaya(orbit)
local orbitStroke=sawwi("UIStroke",{Color=Color3.fromRGB(173,119,35),Thickness=1.5,Transparency=0.12},orbit)
local orbitInner=sawwi("Frame",{BackgroundTransparency=1,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(126,126),Rotation=45,ZIndex=502},orbit)
zawaya(orbitInner)
local innerStroke=sawwi("UIStroke",{Color=Color3.fromRGB(255,218,130),Thickness=1.2,Transparency=0.2},orbitInner)
local logo=sawwi("TextLabel",{BackgroundTransparency=1,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.37),Size=UDim2.new(0.9,0,0,48),Font=Enum.Font.GothamBlack,Text="JULIAN CHAT",TextSize=27,TextColor3=Color3.fromRGB(255,218,130),TextStrokeColor3=Color3.fromRGB(117,74,16),TextStrokeTransparency=0.55,ZIndex=506},shashat_ta7meel)
table.insert(nu9oo9,logo)
local tagline=su6ar_wa7id(0.52,24,Enum.Font.GothamMedium,"PREMIUM CHAT EXPERIENCE",10,Color3.fromRGB(180,157,112))
local owner=su6ar_wa7id(0.585,22,Enum.Font.GothamMedium,"DEVELOPED BY  •  haAaiderz",11,Color3.fromRGB(207,174,105))
local track=sawwi("Frame",{Name="LoadingTrack",AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.69),Size=UDim2.new(0.72,0,0,7),BackgroundColor3=Color3.fromRGB(34,30,22),BorderSizePixel=0,ZIndex=505},shashat_ta7meel)
zawaya(track,8)
local fill=sawwi("Frame",{Name="LoadingFill",Size=UDim2.new(0,0,1,0),BackgroundColor3=Color3.fromRGB(255,211,112),BorderSizePixel=0,ZIndex=506},track)
zawaya(fill,8)
sawwi("UIGradient",{Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(145,91,17)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,225,145)),ColorSequenceKeypoint.new(1,Color3.fromRGB(191,132,38))}),Rotation=0},fill)
local status=su6ar_wa7id(0.745,22,Enum.Font.GothamMedium,"جارٍ تجهيز JULIAN CHAT...",12,Color3.fromRGB(220,211,190))
local percent=su6ar_wa7id(0.795,20,Enum.Font.GothamBold,"0%",11,Color3.fromRGB(255,218,130))
-- Small gold particles drift softly in the background.
for tamra=1,18 do
local dot=sawwi("Frame",{BackgroundColor3=Color3.fromRGB(255,211,112),BackgroundTransparency=0.18+math.random()*0.45,BorderSizePixel=0,Size=UDim2.fromOffset(math.random(2,4),math.random(2,4)),Position=UDim2.new(math.random(),0,math.random(),0),ZIndex=503},shashat_ta7meel)
zawaya(dot)
local targetY=math.random(15,85)/100
_5idmat_7araka:Create(dot,TweenInfo.new(math.random(3,6),Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{Position=UDim2.new(dot.Position.X.Scale,0,targetY,0),BackgroundTransparency=0.72}):Play()
end
_5idmat_7araka:Create(orbit,TweenInfo.new(8,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,-1),{Rotation=360}):Play()
_5idmat_7araka:Create(orbitInner,TweenInfo.new(6,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,-1),{Rotation=-315}):Play()
_5idmat_7araka:Create(orbitStroke,TweenInfo.new(1.2,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{Transparency=0.55,Thickness=2.4}):Play()
_5idmat_7araka:Create(innerStroke,TweenInfo.new(1.5,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{Transparency=0.58}):Play()
_5idmat_7araka:Create(fill,TweenInfo.new(5,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Size=UDim2.new(1,0,1,0)}):Play()
task.spawn(function()
for value=1,100 do
if not shashat_ta7meel.Parent then return end
percent.Text=tostring(value).."%"
if value<35 then status.Text="جارٍ تهيئة الواجهة..."
elseif value<70 then status.Text="جارٍ تجهيز المميزات..."
else status.Text="تقريباً خلصنا..."
end
task.wait(0.05)
end
status.Text="تم التجهيز بنجاح"
end)
task.delay(5,function()
if not shashat_ta7meel.Parent then return end
local ma3lumat=TweenInfo.new(0.9,Enum.EasingStyle.Quad,Enum.EasingDirection.InOut)
_5idmat_7araka:Create(shashat_ta7meel,ma3lumat,{BackgroundTransparency=1}):Play()
for semach,teen in ipairs(nu9oo9) do _5idmat_7araka:Create(teen,ma3lumat,{TextTransparency=1}):Play() end
_5idmat_7araka:Create(orbitStroke,ma3lumat,{Transparency=1}):Play()
_5idmat_7araka:Create(innerStroke,ma3lumat,{Transparency=1}):Play()
_5idmat_7araka:Create(track,ma3lumat,{BackgroundTransparency=1}):Play()
_5idmat_7araka:Create(fill,ma3lumat,{BackgroundTransparency=1}):Play()
task.wait(0.95)
pcall(function() shashat_ta7meel:Destroy() end)
end)
end
local function tanbeeh(risala,lawn)
_3adad_ish3arat+=1
local mudda=_3adad_ish3arat==1 and 5 or 3
local ish3ar=sawwi("Frame",{Name="Ish3ar",AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,280,1,-18),Size=UDim2.fromOffset(260,54),BackgroundColor3=Color3.fromRGB(12,12,12),BackgroundTransparency=0.08,BorderSizePixel=0,ZIndex=600},wajiha)
zawaya(ish3ar,10)
sawwi("UIStroke",{Color=lawn or alwan.a5thar,Thickness=1.5},ish3ar)
local lawn_bariz=sawwi("Frame",{BackgroundColor3=lawn or alwan.a5thar,BorderSizePixel=0,Size=UDim2.new(0,4,1,-12),Position=UDim2.fromOffset(7,6),ZIndex=601},ish3ar)
zawaya(lawn_bariz)
sawwi("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(18,0),Size=UDim2.new(1,-26,1,0),Font=Enum.Font.GothamMedium,Text=tostring(risala),TextSize=13,TextColor3=Color3.fromRGB(245,245,245),TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=601},ish3ar)
_5idmat_7araka:Create(ish3ar,TweenInfo.new(0.3),{Position=UDim2.new(1,-18,1,-18)}):Play()
task.delay(mudda,function()
if ish3ar.Parent then
_5idmat_7araka:Create(ish3ar,TweenInfo.new(0.35),{Position=UDim2.new(1,280,1,-18)}):Play()
task.wait(0.4)
pcall(function() ish3ar:Destroy() end)
end
end)
end
local function i3lan(risala)
local ish3ar=sawwi("Frame",{Name="I3lan",AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,-190),Size=UDim2.new(0.92,0,0,164),BackgroundColor3=Color3.fromRGB(8,8,8),BorderSizePixel=0,ZIndex=650},wajiha)
zawaya(ish3ar,12)
sawwi("UIStroke",{Color=alwan.a5thar,Thickness=2},ish3ar)
sawwi("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(10,8),Size=UDim2.new(1,-20,0,26),Font=Enum.Font.GothamBold,Text="رسالة من المطوّر جـوليان",TextSize=14,TextColor3=alwan.a5thar,ZIndex=651},ish3ar)
sawwi("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(14,38),Size=UDim2.new(1,-28,1,-46),Font=Enum.Font.GothamMedium,Text=tostring(risala or "نعمل حاليا على تحديث جديد لـ JULIAN CHAT يضيف مميزات وتحسينات في المحادثة.\n\nانتظرونا، القادم أجمل!"),TextSize=13,TextColor3=Color3.fromRGB(245,245,245),TextWrapped=true,ZIndex=651},ish3ar)
_5idmat_7araka:Create(ish3ar,TweenInfo.new(0.4),{Position=UDim2.new(0.5,0,0,12)}):Play()
task.delay(10,function()
if ish3ar.Parent then
_5idmat_7araka:Create(ish3ar,TweenInfo.new(0.6),{Position=UDim2.new(0.5,0,0,-190),BackgroundTransparency=1}):Play()
task.wait(0.65)
pcall(function() ish3ar:Destroy() end)
end
end)
end
local function shasha()
local simich=wajiha.AbsoluteSize
if simich.X<=0 or simich.Y<=0 then
local kamira=workspace.CurrentCamera
if kamira then return kamira.ViewportSize end
return Vector2.new(800,400)
end
return simich
end
local thalj_sha3al=false
local thaljat={}
local _6abaqat_thalj=nil
local function shaghghil_thalj(mufa3al)
thalj_sha3al=mufa3al==true
if not thalj_sha3al then
for semach,thalja in ipairs(thaljat) do pcall(function() thalja:Destroy() end) end
table.clear(thaljat)
return
end
if not _6abaqat_thalj or #thaljat>0 then return end
local qiyas=_6abaqat_thalj.AbsoluteSize
if qiyas.X<=0 then qiyas=Vector2.new(270,180) end
for tamra=1,18 do
local dolma=math.random(2,5)
local thalja=sawwi("Frame",{Name="Thalja",BackgroundColor3=Color3.fromRGB(225,240,255),BackgroundTransparency=0.3,BorderSizePixel=0,Size=UDim2.fromOffset(dolma,dolma),Position=UDim2.fromOffset(math.random(0,math.floor(qiyas.X)),math.random(-math.floor(qiyas.Y),0)),ZIndex=25},_6abaqat_thalj)
zawaya(thalja)
table.insert(thaljat,thalja)
end
task.spawn(function()
while shaghal and thalj_sha3al do
local _7udud=_6abaqat_thalj.AbsoluteSize
for semach,thalja in ipairs(thaljat) do
if thalja.Parent then
local seen_x=thalja.Position.X.Offset+math.random(-2,2)
local seen_y=thalja.Position.Y.Offset+math.random(2,4)
if seen_y>_7udud.Y then seen_y=math.random(-45,-10) seen_x=math.random(0,math.max(1,math.floor(_7udud.X))) end
thalja.Position=UDim2.fromOffset(math.clamp(seen_x,0,math.max(0,_7udud.X-6)),seen_y)
end
end
task.wait(0.06)
end
end)
end
local function _7add_mawqi3(seen_x,seen_y,_3ar9,irtifa3)
local qiyas_shasha=shasha()
return math.clamp(seen_x,0,math.max(0,qiyas_shasha.X-_3ar9)),math.clamp(seen_y,0,math.max(0,qiyas_shasha.Y-irtifa3))
end
local function _7ajm_7ali()
return i3dadat.large and Vector2.new(430,330) or Vector2.new(360,230)
end
local lo7a,ra2s_wajiha,nuqtat_7ala,sa3a,lafitat_3eed
local alwan_ad2a2={Color3.fromRGB(235,55,65),Color3.fromRGB(70,190,110),Color3.fromRGB(245,205,80),Color3.fromRGB(90,165,245)}
local ad2a2={}
do
local qiyas=_7ajm_7ali()
local seen_x,seen_y=_7add_mawqi3(tonumber(i3dadat.x) or 8,tonumber(i3dadat.y) or 60,qiyas.X,qiyas.Y)
lo7a=sawwi("CanvasGroup",{Name="Lo7a",BackgroundColor3=alwan.lo7a,BackgroundTransparency=0.38,BorderSizePixel=0,Size=UDim2.fromOffset(qiyas.X,qiyas.Y),Position=UDim2.fromOffset(seen_x,seen_y),Visible=false},wajiha)
_7afa(lo7a)
ra2s_wajiha=sawwi("Frame",{Name="Ra2s",BackgroundColor3=alwan.ra2s,BackgroundTransparency=0.3,BorderSizePixel=0,Size=UDim2.new(1,0,0,48)},lo7a)
nuqtat_7ala=sawwi("Frame",{BackgroundColor3=alwan.a5thar,BorderSizePixel=0,Size=UDim2.fromOffset(8,8),Position=UDim2.new(0,12,0.5,-4)},ra2s_wajiha)
zawaya(nuqtat_7ala)
sawwi("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(28,0),Size=UDim2.new(0,110,1,0),Font=Enum.Font.GothamBold,TextSize=14,TextColor3=alwan.nass,Text="JULIAN CHAT",TextXAlignment=Enum.TextXAlignment.Left},ra2s_wajiha)
sa3a=sawwi("TextLabel",{Name="Sa3a",BackgroundTransparency=1,AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),Size=UDim2.fromOffset(92,22),Font=Enum.Font.GothamMedium,TextSize=11,TextColor3=alwan.bahit,Text="",TextXAlignment=Enum.TextXAlignment.Right},ra2s_wajiha)
lafitat_3eed=sawwi("TextLabel",{BackgroundTransparency=1,Position=UDim2.new(1,-108,0.5,0),AnchorPoint=Vector2.new(1,0.5),Size=UDim2.fromOffset(105,18),Font=Enum.Font.GothamBold,TextSize=9,TextColor3=Color3.fromRGB(235,205,125),Text="MERRY CHRISTMAS",TextXAlignment=Enum.TextXAlignment.Right},ra2s_wajiha)
for tamra=1,12 do
local misbah=sawwi("Frame",{BorderSizePixel=0,BackgroundColor3=alwan_ad2a2[(tamra-1)%4+1],Size=UDim2.fromOffset(4,4),Position=UDim2.new((tamra-1)/12,3,1,-3),ZIndex=5},ra2s_wajiha)
zawaya(misbah)
table.insert(ad2a2,misbah)
end
end
task.spawn(function()
while shaghal and sa3a.Parent do
sa3a.Text=os.date("%H:%M  %d/%m")
task.wait(1)
end
end)
local shari6_janibi=sawwi("ScrollingFrame",{Name="Janib",BackgroundColor3=Color3.fromRGB(0,0,0),BackgroundTransparency=0.45,BorderSizePixel=0,Position=UDim2.fromOffset(0,48),Size=UDim2.new(0,78,1,-48),CanvasSize=UDim2.new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollBarThickness=3,ScrollBarImageColor3=Color3.fromRGB(90,175,255)},lo7a)
sawwi("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,5),HorizontalAlignment=Enum.HorizontalAlignment.Center},shari6_janibi)
_7ashiya(shari6_janibi,5,5,12,6)
local function zr_janibi(kalam,ayqona,tarteeb)
local bata2=sawwi("TextButton",{Name="Zr_"..tarteeb.."_"..kalam,BackgroundColor3=alwan.janib,BackgroundTransparency=0.35,BorderSizePixel=0,Size=UDim2.fromOffset(48,40),Text="",AutoButtonColor=false,LayoutOrder=tarteeb},shari6_janibi)
bata2:SetAttribute("ButtonLabel",kalam)
zawaya(bata2,12)
sawwi("UIStroke",{Color=alwan._7afa,Thickness=1.2},bata2)
kubba.ayqona(bata2,ayqona)
bata2.MouseEnter:Connect(function() _5idmat_7araka:Create(bata2,TweenInfo.new(0.12),{BackgroundColor3=alwan.bariz}):Play() end)
bata2.MouseLeave:Connect(function() _5idmat_7araka:Create(bata2,TweenInfo.new(0.18),{BackgroundColor3=alwan.janib,Size=UDim2.fromOffset(48,40)}):Play() end)
bata2.MouseButton1Down:Connect(function() _5idmat_7araka:Create(bata2,TweenInfo.new(0.08),{Size=UDim2.fromOffset(44,37)}):Play() end)
bata2.MouseButton1Up:Connect(function() _5idmat_7araka:Create(bata2,TweenInfo.new(0.12,Enum.EasingStyle.Back),{Size=UDim2.fromOffset(48,40)}):Play() end)
return bata2
end
local zr_ikhfa2=zr_janibi("اخفاء القائمة","_i5fa2",1)
local zr_qiyas=zr_janibi("الحجم","tawsee3",2)
local zr_9out=zr_janibi("الصوت",i3dadat.sound and "_9out" or "_9amit",3)
local zr_qa2ima=zr_janibi("التعليمات","musa3ada",4)
local zr_mutta9ileen=zr_janibi("المتصلون","nas",5)
local zr_9oura=zr_janibi("تغيير الصورة","_9oura",6)
local zr_musiqa=zr_janibi("الموسيقى","nagham",7)
local zr_thim=zr_janibi("الثيمات","thim",8)
local zr_milafi=zr_janibi("ملفي","sha5s",9)
local zr_7ala=zr_janibi("حالتي","_7ala",10)
local zr_as7ab=zr_janibi("المفضلة","mufathala",11)
local zr_tafa3ul=zr_janibi("تفاعلات","fuqa3a",12)
local zr_mu6awir=zr_janibi("معلومات المطوّر","taj",13)
local zr_features=zr_janibi("ميزات JULIAN","sparkles",14)
for _,part in ipairs(zr_features.Ayqona:GetDescendants()) do if part:IsA("Frame") then part.BackgroundColor3=Color3.fromRGB(255,218,120) end end
local featureStroke=zr_features:FindFirstChildOfClass("UIStroke")
if featureStroke then featureStroke.Color=Color3.fromRGB(225,174,65); featureStroke.Thickness=1.6 end
-- JULIAN PREMIUM BLACK & GOLD interface polish.
local julianGold=Color3.fromRGB(232,185,82)
local julianLight=Color3.fromRGB(255,225,145)
local julianDark=Color3.fromRGB(93,61,20)
local mainGoldStroke=lo7a:FindFirstChildOfClass("UIStroke")
if mainGoldStroke then
    mainGoldStroke.Color=julianGold
    mainGoldStroke.Thickness=1.8
    mainGoldStroke.Transparency=0.08
end
local mainGoldGradient=lo7a:FindFirstChild("JulianGoldGradient")
if not mainGoldGradient then
    mainGoldGradient=sawwi("UIGradient",{Name="JulianGoldGradient",Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(4,4,5)),ColorSequenceKeypoint.new(0.48,Color3.fromRGB(18,15,10)),ColorSequenceKeypoint.new(1,Color3.fromRGB(4,4,5))}),Rotation=28},lo7a)
end
ra2s_wajiha.BackgroundColor3=Color3.fromRGB(9,8,6)
ra2s_wajiha.BackgroundTransparency=0.12
local headerGold=sawwi("UIGradient",{Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(28,20,8)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(10,10,10)),ColorSequenceKeypoint.new(1,Color3.fromRGB(42,29,10))}),Rotation=0},ra2s_wajiha)
local headerTitle=ra2s_wajiha:FindFirstChildWhichIsA("TextLabel")
if headerTitle then
    -- Center the title like the reference chat and give it a clean gold finish.
    headerTitle.AnchorPoint=Vector2.new(0.5,0.5)
    headerTitle.Position=UDim2.fromScale(0.5,0.5)
    headerTitle.Size=UDim2.new(0.58,0,1,0)
    headerTitle.TextXAlignment=Enum.TextXAlignment.Center
    headerTitle.TextColor3=julianLight
    headerTitle.TextStrokeColor3=julianDark
    headerTitle.TextStrokeTransparency=0.68
    headerTitle.TextSize=16
    headerTitle.Font=Enum.Font.GothamBlack
    headerTitle.ZIndex=ra2s_wajiha.ZIndex+5
end

-- Premium JULIAN header: black glass, warm gold frame and purple side accents.
ra2s_wajiha.ClipsDescendants=true
ra2s_wajiha.BackgroundColor3=Color3.fromRGB(8,7,12)
ra2s_wajiha.BackgroundTransparency=0.04
local headerRound=ra2s_wajiha:FindFirstChildOfClass("UICorner")
if not headerRound then
    headerRound=sawwi("UICorner",{CornerRadius=UDim.new(0,13)},ra2s_wajiha)
end
local headerFrame=sawwi("UIStroke",{Name="JulianHeaderFrame",Color=julianGold,Thickness=1.8,Transparency=0.04},ra2s_wajiha)
local headerShine=sawwi("Frame",{Name="JulianHeaderShine",BackgroundColor3=Color3.fromRGB(255,224,145),BackgroundTransparency=0.18,BorderSizePixel=0,AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,0),Size=UDim2.new(0.88,0,0,2),ZIndex=ra2s_wajiha.ZIndex+2},ra2s_wajiha)
zawaya(headerShine,2)
sawwi("UIGradient",{Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(116,70,20)),ColorSequenceKeypoint.new(0.5,julianLight),ColorSequenceKeypoint.new(1,Color3.fromRGB(116,70,20))})},headerShine)
local headerCrown=sawwi("TextLabel",{Name="JulianCrown",BackgroundTransparency=1,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0,7),Size=UDim2.fromOffset(28,18),Font=Enum.Font.GothamBlack,Text="♛",TextSize=15,TextColor3=julianLight,TextStrokeTransparency=0.65,ZIndex=ra2s_wajiha.ZIndex+4},ra2s_wajiha)
local headerPurple=sawwi("UIGradient",{Name="JulianPurpleGlow",Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(55,18,104)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(155,70,255)),ColorSequenceKeypoint.new(1,Color3.fromRGB(55,18,104))}),Rotation=0},headerCrown)
local function addHeaderSlash(side,index)
    local slash=sawwi("Frame",{Name="JulianPurpleSlash"..side..index,BackgroundColor3=Color3.fromRGB(153,76,255),BackgroundTransparency=0.08,BorderSizePixel=0,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(side=="Left" and 0.29 or 0.71,(index-2)*13,0.5,0),Size=UDim2.fromOffset(5,25),Rotation=side=="Left" and -38 or 38,ZIndex=ra2s_wajiha.ZIndex+2},ra2s_wajiha)
    zawaya(slash,3)
    sawwi("UIGradient",{Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(91,35,166)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(190,115,255)),ColorSequenceKeypoint.new(1,Color3.fromRGB(91,35,166))}),Rotation=90},slash)
end
for index=1,3 do
    addHeaderSlash("Left",index)
    addHeaderSlash("Right",index)
end
if sa3a then
    sa3a.ZIndex=ra2s_wajiha.ZIndex+4
    sa3a.TextColor3=Color3.fromRGB(220,195,139)
    sa3a.Size=UDim2.fromOffset(76,22)
end
lafitat_3eed.Visible=false
shari6_janibi.ScrollBarImageColor3=julianGold
shari6_janibi.BackgroundColor3=Color3.fromRGB(5,5,6)
shari6_janibi.BackgroundTransparency=0.2
for _,premiumButton in ipairs(shari6_janibi:GetChildren()) do
    if premiumButton:IsA("TextButton") then
        local premiumStroke=premiumButton:FindFirstChildOfClass("UIStroke")
        if premiumStroke then premiumStroke.Color=Color3.fromRGB(128,94,42) premiumStroke.Transparency=0.22 end
        premiumButton.MouseEnter:Connect(function()
            if premiumButton.Parent then
                _5idmat_7araka:Create(premiumButton,TweenInfo.new(0.16,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{BackgroundColor3=Color3.fromRGB(42,31,13)}):Play()
                local st=premiumButton:FindFirstChildOfClass("UIStroke")
                if st then _5idmat_7araka:Create(st,TweenInfo.new(0.16),{Color=julianLight,Thickness=1.8,Transparency=0}):Play() end
            end
        end)
        premiumButton.MouseLeave:Connect(function()
            if premiumButton.Parent then
                _5idmat_7araka:Create(premiumButton,TweenInfo.new(0.2),{BackgroundColor3=alwan.janib}):Play()
                local st=premiumButton:FindFirstChildOfClass("UIStroke")
                if st then _5idmat_7araka:Create(st,TweenInfo.new(0.2),{Color=Color3.fromRGB(128,94,42),Thickness=1.2,Transparency=0.22}):Play() end
            end
        end)
    end
end
-- A restrained animated gold edge gives the window a premium identity.
task.spawn(function()
    while shaghal and lo7a and lo7a.Parent do
        local pulse=(math.sin(os.clock()*1.35)+1)/2
        if mainGoldStroke and mainGoldStroke.Parent then
            mainGoldStroke.Color=julianGold:Lerp(julianLight,pulse*0.55)
            mainGoldStroke.Thickness=1.5+pulse*0.8
        end
        if headerGold and headerGold.Parent then headerGold.Rotation=(os.clock()*7)%360 end
        if headerPurple and headerPurple.Parent then headerPurple.Rotation=(os.clock()*22)%360 end
        task.wait(0.08)
    end
end)
kubba.zr_i6arat=zr_janibi("الإطارات","i6ar",9)
local ma7a6_tamreer=sawwi("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.fromOffset(84,54),Size=UDim2.new(1,-90,1,-106),CanvasSize=UDim2.new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollBarThickness=3,ScrollBarImageColor3=alwan.a5thar,ScrollBarImageTransparency=0.25},lo7a)
_7ashiya(ma7a6_tamreer,6,6,4,4)
sawwi("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,3)},ma7a6_tamreer)
_6abaqat_thalj=sawwi("Frame",{Name="Thalj",BackgroundTransparency=1,BorderSizePixel=0,Position=ma7a6_tamreer.Position,Size=ma7a6_tamreer.Size,ClipsDescendants=true,ZIndex=24},lo7a)
local kalam_kitaba=sawwi("TextLabel",{BackgroundTransparency=1,Position=UDim2.new(0,88,1,-52),Size=UDim2.new(1,-96,0,16),Font=Enum.Font.Gotham,TextSize=11,TextColor3=alwan.bahit,TextXAlignment=Enum.TextXAlignment.Left,Text=""},lo7a)
local _9aff_kitaba=sawwi("Frame",{BackgroundTransparency=1,Position=UDim2.new(0,82,1,-36),Size=UDim2.new(1,-86,0,36)},lo7a)
local _5anat_kitaba=sawwi("TextBox",{BackgroundColor3=alwan.kitaba,BackgroundTransparency=0.3,BorderSizePixel=0,Position=UDim2.fromOffset(4,4),Size=UDim2.new(1,-108,1,-8),Font=Enum.Font.Gotham,TextSize=13,TextColor3=alwan.nass,PlaceholderText="اكتب رسالة...",PlaceholderColor3=alwan.bahit,Text="",ClearTextOnFocus=false,TextXAlignment=Enum.TextXAlignment.Left},_9aff_kitaba)
_7ashiya(_5anat_kitaba,8,8,0,0)
_7afa(_5anat_kitaba)
-- Apply the gold input and message-list styling after those controls exist.
ma7a6_tamreer.ScrollBarImageColor3=julianGold
_9aff_kitaba.BackgroundColor3=Color3.fromRGB(8,8,9)
local inputGold=_5anat_kitaba:FindFirstChildOfClass("UIStroke")
if inputGold then
    inputGold.Color=julianGold
    inputGold.Transparency=0.28
    inputGold.Thickness=1.25
end
local function zr_kitaba(iza7a,_3ar9_shay,ayqona,lawn)
local bata2=sawwi("TextButton",{BackgroundColor3=lawn,BorderSizePixel=0,Position=UDim2.new(1,iza7a,0,4),Size=UDim2.new(0,_3ar9_shay,1,-8),Text="",AutoButtonColor=true},_9aff_kitaba)
zawaya(bata2,7)
kubba.ayqona(bata2,ayqona)
return bata2
end
local zr_irsal=zr_kitaba(-54,48,"irsal",alwan.bariz)
local zr_irfa8=zr_kitaba(-98,40,"za2id",alwan.kitaba)
local zr_ilgha2_5a9=zr_kitaba(-142,40,"sakkir",alwan.kitaba)
zr_ilgha2_5a9.Visible=false
local zr_9agheer=sawwi("TextButton",{Name="9agheer",BackgroundColor3=alwan.ra2s,BackgroundTransparency=0.25,BorderSizePixel=0,Size=UDim2.fromOffset(40,40),Position=lo7a.Position,Text="",Visible=false,AutoButtonColor=false},wajiha)
zawaya(zr_9agheer,10)
_7afa(zr_9agheer)
kubba.ayqona(zr_9agheer,"fuqa3a")
local _3addad_jadid=sawwi("TextLabel",{BackgroundColor3=alwan.a7mar,BorderSizePixel=0,Size=UDim2.fromOffset(16,16),Position=UDim2.new(1,-12,0,-4),Font=Enum.Font.GothamBold,TextSize=10,TextColor3=Color3.new(1,1,1),Text="0",Visible=false,ZIndex=3},zr_9agheer)
zawaya(_3addad_jadid)
local ranna=sawwi("Sound",{SoundId="rbxassetid://6861693913",Volume=0.5},_5idmat_9out)
local musiqa=sawwi("Sound",{Name="Musiqa",SoundId="rbxassetid://1848354536",Volume=0.18,Looped=true},_5idmat_9out)
local musiqa_sha3ala=false
shaghghil_thalj(true)
local ma6wi,ghair_maqroo,mashhood_mu2ajjal=false,0,{}
local sa7b_fa3al,waqt_tark=false,0
local a5ir_ishara_kitaba,irsalat_kitaba,ramz_kitaba=0,false,0
local ramz_i5tifa,a5ir_irsal,tarteeb_su6oor=0,0,0
local hadaf_5a9=nil
local kalam_mutta9ileen=""
local nuzool_tilqa2i,mawqi3_mutawaqa3=true,0
local su6oor,risa2ili,mu3alaja,mutta9ileen,yaktuboon={},{},{},{},{}
local function irsil(teen)
if not (_5a6_ittisal and mutta9il) then return false end
return (pcall(function() _5a6_ittisal:Send(_5idmat_web:JSONEncode(teen)) end))
end
do
local function jib_min_web(rabi6)
local _6alab=(syn and syn.request) or http_request or request or (http and http.request)
if _6alab then
local naja7,natija=pcall(_6alab,{Url=rabi6,Method="GET"})
if naja7 and type(natija)=="table" and type(natija.Body)=="string" and (natija.StatusCode==nil or natija.StatusCode==200) then return natija.Body end
return nil
end
local naja7,jism=pcall(function() return game:HttpGet(rabi6) end)
if naja7 and type(jism)=="string" then return jism end
return nil
end
function kubba.bu9ma(simich)
local bata,bata2=2166136261,5381
for tamra=1,#simich do
bata=bit32.bxor(bata,simich:byte(tamra))
bata=((bata%65536)*16777619+((math.floor(bata/65536)*16777619)%65536)*65536)%4294967296
bata2=(bata2*33+simich:byte(tamra))%4294967296
end
return string.format("%08x%08x",bata,bata2)
end
local function shumm_malaf(jism)
if jism:sub(1,4)=="\137PNG" then return "image",".png" end
if jism:sub(1,2)=="\255\216" then return "image",".jpg" end
if jism:sub(1,4)=="OggS" then return "audio",".ogg" end
if jism:sub(1,4)=="RIFF" and jism:sub(9,12)=="WAVE" then return "audio",".wav" end
if jism:sub(1,3)=="ID3" or (jism:byte(1)==255 and (jism:byte(2) or 0)>=224) then return "audio",".mp3" end
return nil
end
function kubba.nazzil(ma9dar,_9inf)
local jib_a9l=getcustomasset or getsynasset
if not (jib_a9l and writefile) then return nil end
local masar=nil
for semach,imtidad in ipairs(_9inf=="image" and {".png",".jpg"} or {".mp3",".ogg",".wav"}) do
local murasha7="JCMedia_"..kubba.bu9ma(ma9dar)..imtidad
local ok_f,ex=pcall(isfile,murasha7)
if isfile and ok_f and ex then masar=murasha7 break end
end
if not masar then
local jism=jib_min_web(ma9dar)
if not jism or #jism<12 or #jism>10485760 then return nil end
local mawjood,imtidad=shumm_malaf(jism)
if mawjood~=_9inf then return nil end
masar="JCMedia_"..kubba.bu9ma(ma9dar)..imtidad
if not pcall(writefile,masar,jism) then return nil end
end
local naja7,a9l=pcall(jib_a9l,masar)
if naja7 and a9l then return a9l,masar end
return nil
end
function kubba.ab3ad_9oura(masar)
local naja7,bata2=pcall(readfile,masar)
if not naja7 or type(bata2)~="string" then return 256,256 end
local function raqmayn(tamra)
local irtifa3,laban=bata2:byte(tamra,tamra+1)
return (irtifa3 or 0)*256+(laban or 0)
end
if bata2:sub(1,4)=="\137PNG" then return raqmayn(17)*65536+raqmayn(19),raqmayn(21)*65536+raqmayn(23) end
local tamra=3
while tamra<#bata2-8 do
if bata2:byte(tamra)~=255 then tamra+=1
else
local mismar=bata2:byte(tamra+1)
if mismar==255 then tamra+=1
elseif mismar>=192 and mismar<=207 and mismar~=196 and mismar~=200 and mismar~=204 then return raqmayn(tamra+7),raqmayn(tamra+5)
elseif mismar==1 or (mismar>=208 and mismar<=217) then tamra+=2
else tamra+=2+raqmayn(tamra+2) end
end
end
return 256,256
end
function kubba.huwa_ruqm(ma9dar)
return type(ma9dar)=="string" and ma9dar:match("^%d+$")~=nil
end
function kubba._9inf_rabi6(_8eema)
if not _8eema:match("^https://%S+$") then return nil end
local _9agheer=_8eema:lower():match("^[^?#]+")
if _9agheer:match("%.png$") or _9agheer:match("%.jpe?g$") then return "image" end
if _9agheer:match("%.mp3$") or _9agheer:match("%.ogg$") or _9agheer:match("%.wav$") then return "audio" end
return nil
end
function kubba.mu9agharat(ruqm,qiyas)
return "rbxthumb://type=Asset&id="..ruqm.."&w="..qiyas.."&h="..qiyas
end
function kubba.dawwar(abu)
local faseekh=sawwi("Frame",{BackgroundTransparency=1,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(20,20),ZIndex=abu.ZIndex+3},abu)
zawaya(faseekh)
local _7alqa=sawwi("UIStroke",{Color=Color3.new(1,1,1),Thickness=2.5},faseekh)
local talashi=sawwi("UIGradient",{Transparency=NumberSequence.new(0,1)},_7alqa)
_5idmat_7araka:Create(talashi,TweenInfo.new(0.8,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1),{Rotation=360}):Play()
return faseekh
end
local function _3unwan(abu,seen_y,nass,qiyas,lawn,_5a6_kitaba)
return sawwi("TextLabel",{BackgroundTransparency=1,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,seen_y),Size=UDim2.new(1,-6,0,qiyas+6),Font=_5a6_kitaba or Enum.Font.Gotham,Text=nass,TextSize=qiyas,TextColor3=lawn,ZIndex=abu.ZIndex+1},abu)
end
function kubba._9anduq_9oura(abu,wasa2i6,tilqa2i)
local _3ar9,irtifa3=math.max(1,tonumber(wasa2i6.w) or 256),math.max(1,tonumber(wasa2i6.h) or 256)
local miqyas=math.min(170/_3ar9,150/irtifa3)
local _9anduq=sawwi("TextButton",{Name="Malaf",BackgroundColor3=Color3.new(0,0,0),BorderSizePixel=0,Size=UDim2.fromOffset(math.clamp(math.floor(_3ar9*miqyas),96,170),math.clamp(math.floor(irtifa3*miqyas),70,150)),Text="",AutoButtonColor=false,LayoutOrder=2},abu)
zawaya(_9anduq,8)
sawwi("UIStroke",{Color=Color3.fromRGB(62,62,66),Thickness=1},_9anduq)
local _3inwan=_3unwan(_9anduq,-9,"صورة",17,Color3.fromRGB(240,240,240),Enum.Font.GothamBold)
local talmee7=_3unwan(_9anduq,12,"اضغط للتحميل",11,Color3.fromRGB(150,150,155))
local mashghool,_5ala9=false,false
local function _7ammil()
if mashghool or _5ala9 then return end
mashghool=true
_3inwan.Visible=false
talmee7.Visible=false
local dawwama=kubba.dawwar(_9anduq)
task.spawn(function()
local a9l
if kubba.huwa_ruqm(wasa2i6.src) then a9l=kubba.mu9agharat(wasa2i6.src,420)
else a9l=kubba.nazzil(wasa2i6.src,"image") end
if not _9anduq.Parent then return end
if a9l then
local rasma=sawwi("ImageLabel",{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Image=a9l,ScaleType=Enum.ScaleType.Fit,ZIndex=_9anduq.ZIndex+1},_9anduq)
zawaya(rasma,8)
pcall(function() mujahiz:PreloadAsync({rasma}) end)
_5ala9=true
else
_3inwan.Visible=true
talmee7.Text="تعذر التحميل، اضغط للمحاولة"
talmee7.Visible=true
end
dawwama:Destroy()
mashghool=false
end)
end
_9anduq.MouseButton1Click:Connect(_7ammil)
if tilqa2i then _7ammil() end
return _9anduq
end
function kubba.awqif_9out()
if kubba._9out_shaghal then kubba._9out_shaghal() end
end
function kubba._9anduq_9out(abu,wasa2i6)
local _9anduq=sawwi("TextButton",{Name="Malaf",BackgroundColor3=Color3.fromRGB(14,14,16),BorderSizePixel=0,Size=UDim2.fromOffset(180,34),Text="",AutoButtonColor=false,LayoutOrder=2},abu)
zawaya(_9anduq,17)
sawwi("UIStroke",{Color=Color3.fromRGB(62,62,66),Thickness=1},_9anduq)
local da2ira=sawwi("Frame",{BackgroundColor3=Color3.fromRGB(32,32,36),BorderSizePixel=0,Position=UDim2.fromOffset(4,4),Size=UDim2.fromOffset(26,26)},_9anduq)
zawaya(da2ira)
kubba.ayqona(da2ira,"bidaya")
local amwaj={}
for tamra=1,22 do
local _6oul_3amoodi=4+((tamra*7+tamra%3*5)%16)
amwaj[tamra]=sawwi("Frame",{BackgroundColor3=Color3.fromRGB(105,105,112),BorderSizePixel=0,AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,38+(tamra-1)*6,0.5,0),Size=UDim2.fromOffset(3,_6oul_3amoodi)},_9anduq)
zawaya(amwaj[tamra])
end
local _9out,mashghool=nil,false
local function lawwin(nisbat_taqadum)
for tamra,moja in ipairs(amwaj) do moja.BackgroundColor3=tamra/#amwaj<=nisbat_taqadum and alwan.a5thar or Color3.fromRGB(105,105,112) end
end
local function waqqif()
if _9out then _9out:Pause() end
if da2ira.Parent then kubba.ayqona(da2ira,"bidaya") end
if kubba._9out_shaghal==waqqif then kubba._9out_shaghal=nil end
end
local function shaghghil()
kubba.awqif_9out()
kubba._9out_shaghal=waqqif
kubba.ayqona(da2ira,"waqf")
if _9out.TimePosition>0 then _9out:Resume() else _9out:Play() end
task.spawn(function()
while shaghal and _9anduq.Parent and kubba._9out_shaghal==waqqif do
if _9out.TimeLength>0 then lawwin(_9out.TimePosition/_9out.TimeLength) end
task.wait(0.1)
end
if not _9anduq.Parent then waqqif() end
end)
end
_9anduq.MouseButton1Click:Connect(function()
if mashghool then return end
if _9out then
if kubba._9out_shaghal==waqqif then waqqif() else shaghghil() end
return
end
mashghool=true
local q_ayq=da2ira:FindFirstChild("Ayqona")
if q_ayq then q_ayq:Destroy() end
local dawwama=kubba.dawwar(da2ira)
task.spawn(function()
local a9l
if kubba.huwa_ruqm(wasa2i6.src) then a9l="rbxassetid://"..wasa2i6.src
else a9l=kubba.nazzil(wasa2i6.src,"audio") end
local mu7ammal=nil
if a9l and _9anduq.Parent then
mu7ammal=sawwi("Sound",{SoundId=a9l,Volume=0.8},_9anduq)
pcall(function() mujahiz:PreloadAsync({mu7ammal}) end)
local waqt_bidaya=os.clock()
while not mu7ammal.IsLoaded and os.clock()-waqt_bidaya<8 do task.wait(0.1) end
end
dawwama:Destroy()
mashghool=false
if not _9anduq.Parent then return end
if mu7ammal and mu7ammal.IsLoaded and mu7ammal.TimeLength>0 then
_9out=mu7ammal
_9out.Ended:Connect(function()
waqqif()
_9out.TimePosition=0
lawwin(0)
end)
shaghghil()
else
if mu7ammal then mu7ammal:Destroy() end
kubba.ayqona(da2ira,"bidaya")
tanbeeh("تعذر تشغيل الصوتية",alwan.a7mar)
end
end)
end)
return _9anduq
end
local wujooh={}
function kubba.lawwin_wajh(wajh,ism_mustakhdim,ijbar)
if kubba.rakkib_i6ar then kubba.rakkib_i6ar(wajh,ism_mustakhdim) end
local _7arf=wajh:FindFirstChild("Harf")
wajh.Image=""
if _7arf then _7arf.Visible=true end
if not (kubba.yu7ammil_9ouwar or ijbar) then return end
task.spawn(function()
local _9agheer=ism_mustakhdim:lower()
local ma9dar=kubba._9ouwar[_9agheer]
local _9oura=nil
if ma9dar then
if kubba.huwa_ruqm(ma9dar) then _9oura=kubba.mu9agharat(ma9dar,150)
else _9oura=kubba.nazzil(ma9dar,"image") end
end
if not _9oura then _9oura=wujooh[_9agheer] end
if not _9oura then
pcall(function()
local ruqm=la3ibeen:GetUserIdFromNameAsync(ism_mustakhdim)
_9oura=la3ibeen:GetUserThumbnailAsync(ruqm,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100)
wujooh[_9agheer]=_9oura
end)
end
if _9oura and wajh.Parent and kubba._9ouwar[_9agheer]==ma9dar then
wajh.Image=_9oura
if _7arf then _7arf.Visible=false end
end
end)
end
function kubba.da2irat_wajh(abu,ism_mustakhdim,qiyas,mawdi3_shay,seen_z)
local wajh=sawwi("ImageButton",{BackgroundColor3=Color3.fromRGB(24,24,24),BorderSizePixel=0,Position=mawdi3_shay,Size=UDim2.fromOffset(qiyas,qiyas),Image="",ScaleType=Enum.ScaleType.Crop,AutoButtonColor=false,ZIndex=seen_z},abu)
zawaya(wajh)
sawwi("UIStroke",{Color=lawn_ism(ism_mustakhdim),Thickness=1.3},wajh)
sawwi("TextLabel",{Name="Harf",BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Font=Enum.Font.GothamBold,Text=ism_mustakhdim:sub(1,1):upper(),TextSize=math.floor(qiyas*0.45),TextColor3=lawn_ism(ism_mustakhdim),ZIndex=seen_z},wajh)
return wajh
end
function kubba.a3id_lawn(ism_mustakhdim)
local _9agheer=ism_mustakhdim:lower()
for semach,su6ar in ipairs(su6oor) do
if su6ar.wajh and su6ar.username:lower()==_9agheer then kubba.lawwin_wajh(su6ar.wajh,su6ar.username) end
end
end
end
local function ilmis()
ramz_i5tifa+=1
local ramzi=ramz_i5tifa
_5idmat_7araka:Create(lo7a,TweenInfo.new(0.15),{GroupTransparency=0}):Play()
task.delay(ta25eer_i5tifa,function()
if ramzi==ramz_i5tifa and shaghal and not sa7b_fa3al and not _5anat_kitaba:IsFocused() then
_5idmat_7araka:Create(lo7a,TweenInfo.new(0.6),{GroupTransparency=darajat_i5tifa}):Play()
end
end)
end
local function _7added_5a9(ism)
if ism and ism:lower()==ana.Name:lower() and rutbati~="owner" then return end
hadaf_5a9=ism
if ism then
_5anat_kitaba.Size=UDim2.new(1,-152,1,-8)
zr_ilgha2_5a9.Visible=true
zr_irsal.BackgroundColor3=lawn_5a9
_5anat_kitaba.PlaceholderText="خاص إلى "..ism_3ar9(ism).."..."
_5anat_kitaba:CaptureFocus()
else
_5anat_kitaba.Size=UDim2.new(1,-108,1,-8)
zr_ilgha2_5a9.Visible=false
zr_irsal.BackgroundColor3=alwan.bariz
_5anat_kitaba.PlaceholderText="اكتب رسالة..."
end
ilmis()
end
local function i7fath_mawdi3(hadaf)
i3dadat.x=hadaf.Position.X.Offset
i3dadat.y=hadaf.Position.Y.Offset
iktub_malaf(malaf_i3dadat,i3dadat)
end
local function _5alli_yinsa7ib(ma8bath,hadaf)
local fa3al=false
local nuqtat_bidaya,mawdi3_bidaya,ta7arrak
urbu6(ma8bath.InputBegan,function(lamsa)
if lamsa.UserInputType==Enum.UserInputType.MouseButton1 or lamsa.UserInputType==Enum.UserInputType.Touch then
fa3al=true
sa7b_fa3al=true
ta7arrak=false
nuqtat_bidaya=lamsa.Position
mawdi3_bidaya=hadaf.Position
local samach
samach=lamsa.Changed:Connect(function()
if lamsa.UserInputState==Enum.UserInputState.End then
samach:Disconnect()
fa3al=false
sa7b_fa3al=false
if ta7arrak then
waqt_tark=tick()
i7fath_mawdi3(hadaf)
end
ilmis()
end
end)
end
end)
urbu6(_5idmat_lams.InputChanged,function(lamsa)
if fa3al and (lamsa.UserInputType==Enum.UserInputType.MouseMovement or lamsa.UserInputType==Enum.UserInputType.Touch) then
local dolma=lamsa.Position-nuqtat_bidaya
if dolma.Magnitude>6 then ta7arrak=true end
if ta7arrak then
local seen_x,seen_y=_7add_mawqi3(mawdi3_bidaya.X.Offset+dolma.X,mawdi3_bidaya.Y.Offset+dolma.Y,hadaf.AbsoluteSize.X,hadaf.AbsoluteSize.Y)
hadaf.Position=UDim2.fromOffset(seen_x,seen_y)
end
end
end)
end
_5alli_yinsa7ib(ra2s_wajiha,lo7a)
_5alli_yinsa7ib(zr_9agheer,zr_9agheer)
local function inzil_asfal()
local seen_y=math.max(0,ma7a6_tamreer.AbsoluteCanvasSize.Y-ma7a6_tamreer.AbsoluteSize.Y)
mawqi3_mutawaqa3=seen_y
ma7a6_tamreer.CanvasPosition=Vector2.new(0,seen_y)
end
urbu6(ma7a6_tamreer:GetPropertyChangedSignal("CanvasPosition"),function()
local seen_y=ma7a6_tamreer.CanvasPosition.Y
if nuzool_tilqa2i and math.abs(seen_y-mawqi3_mutawaqa3)<2 then return end
nuzool_tilqa2i=ma7a6_tamreer.AbsoluteCanvasSize.Y-ma7a6_tamreer.AbsoluteSize.Y-seen_y<=8
end)
local function ilza8_asfal(ijbar)
if ijbar then nuzool_tilqa2i=true end
if not nuzool_tilqa2i then return end
task.spawn(function()
for semach=1,3 do _5idmat_tashyeel.Heartbeat:Wait() end
if shaghal and nuzool_tilqa2i and ma7a6_tamreer.Parent then inzil_asfal() end
end)
end
local function sawwi_9aff(bih_nu8a6)
tarteeb_su6oor+=1
local i6ar=sawwi("Frame",{BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=tarteeb_su6oor})
local jism=sawwi("Frame",{BackgroundTransparency=1,Position=UDim2.fromOffset(36,0),Size=UDim2.new(1,bih_nu8a6 and -58 or -36,0,0),AutomaticSize=Enum.AutomaticSize.Y},i6ar)
sawwi("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,2)},jism)
local kalam=sawwi("TextLabel",{BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,TextWrapped=true,RichText=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,Font=Enum.Font.Gotham,TextSize=13,TextColor3=alwan.nass,Text="",LayoutOrder=1,TextTransparency=1},jism)
_7ashiya(kalam,2,2,1,1)
i6ar.Parent=ma7a6_tamreer
_5idmat_7araka:Create(kalam,TweenInfo.new(0.2),{TextTransparency=0}):Play()
return i6ar,kalam,jism
end
local function qu9_astur()
while #su6oor>a8sa_su6oor do
local su6ar=table.remove(su6oor,1)
if su6ar.id then risa2ili[su6ar.id]=nil end
su6ar.i6ar:Destroy()
end
end
local function iktub_risala(su6ar)
local ruqm_mul9aq=type(su6ar.text)=="string" and su6ar.text:match("^%[%[STICKER:(%d+)%]%]$") or nil
if ruqm_mul9aq and su6ar.jism then
su6ar.kalam.Visible=false
if not su6ar._9ourat_mul9aq then
su6ar._9ourat_mul9aq=sawwi("ImageLabel",{Name="Mul9aq",BackgroundTransparency=1,Size=UDim2.fromOffset(92,92),Image="rbxassetid://"..ruqm_mul9aq,ScaleType=Enum.ScaleType.Fit,LayoutOrder=1},su6ar.jism)
end
return
end
local _5atm=string.format('  <font size="10" color="#6f7580">%s</font>',su6ar.waqt)
local nass_3ar9,ruqm_u8niya,rabi6=kubba.fukk_rabi6(su6ar.text)
if ruqm_u8niya and su6ar.jism and not su6ar.zr_rabi6 then
su6ar.zr_rabi6=sawwi("TextButton",{Name="Malaf",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Font=Enum.Font.Gotham,TextSize=12,TextColor3=Color3.fromRGB(88,166,255),RichText=true,Text="<u>"..nathif_kalam(rabi6).."</u>",TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=2},su6ar.jism)
su6ar.zr_rabi6.MouseButton1Click:Connect(function() kubba.ifta7_aghani(ruqm_u8niya) end)
end
local darajat=darajat_ism(su6ar.username)
local lawn=rumz_lawn(lawn_ism(su6ar.username))
local function rattib(_9ibgha)
local shara=darajat=="owner" and '<font color="#56be7d"><b>[المطور]</b></font> ' or ""
local martaba=darajat=="admin" and string.format(' <font color="#e2a546" size="11">(أدمن رتبة %d)</font>',kubba.martabat(su6ar.username)) or ""
local vip=kubba.huwa_vip(su6ar.username)
local wisam=vip and ' <font color="'..kubba.vip_lawn..'"><b>[VIP]</b></font>' or ""
local lawn_ismi=(vip and darajat~="owner") and "#f2c14e" or _9ibgha
if su6ar.whisper then
local bidayat_kalam=su6ar.whisper=="out" and "خاص إلى " or "خاص من "
local lawn_hams=darajat=="owner" and _9ibgha or rumz_lawn(lawn_5a9)
return string.format('<font color="%s"><b>%s</b></font><font color="%s"><b>%s</b></font>%s: <font color="%s">%s</font>',rumz_lawn(lawn_5a9),bidayat_kalam,darajat=="owner" and _9ibgha or (vip and "#f2c14e" or lawn_hams),nathif_kalam(ism_3ar9(su6ar.username)),wisam,darajat=="owner" and _9ibgha or "#fafafa",nathif_kalam(nass_3ar9)).._5atm
end
return string.format('%s<font color="%s"><b>%s</b></font>%s%s: <font color="%s">%s</font>',shara,lawn_ismi,nathif_kalam(ism_3ar9(su6ar.username)),wisam,martaba,_9ibgha,nathif_kalam(nass_3ar9)).._5atm
end
su6ar.kalam.Text=rattib(lawn)
-- Keep the label registered so an assigned VIP badge can animate on existing messages too.
kubba.vip_qaws[su6ar.kalam]=function()
if su6ar.kalam and su6ar.kalam.Parent then
su6ar.kalam.Text=rattib(lawn)
end
end
if darajat=="owner" then
kubba.qaws[su6ar.kalam]=function(lawn_qaws) su6ar.kalam.Text=rattib(lawn_qaws) end
else
kubba.qaws[su6ar.kalam]=nil
end
end
local function jaddid_mashhood(su6ar)
if not su6ar.kalam_mashhood then return end
local majmoo3=#su6ar.tarteeb_man_shaf
if majmoo3==0 then
su6ar.kalam_mashhood.Text="غير مقروءة"
su6ar.kalam_mashhood.TextColor3=alwan.bahit
return
end
local asma2={}
for tamra=1,math.min(2,majmoo3) do table.insert(asma2,ism_3ar9(tostring(su6ar.tarteeb_man_shaf[tamra]))) end
local nass="مقروءة: "..table.concat(asma2,"، ")
if majmoo3>2 then nass=nass.." و"..(majmoo3-2).." آخرين" end
su6ar.kalam_mashhood.Text=nass
su6ar.kalam_mashhood.TextColor3=alwan.a5thar
end
local function jaddid_kull()
for semach,su6ar in ipairs(su6oor) do
if su6ar.kind=="msg" then
iktub_risala(su6ar)
jaddid_mashhood(su6ar)
end
end
end
local nafitha=nil
local function sakkir_nafitha()
if nafitha then
nafitha:Destroy()
nafitha=nil
end
end
local function i6ar_nafitha(_3inwan,_6oul_3amoodi)
sakkir_nafitha()
local irtifa3=math.min(_6oul_3amoodi,shasha().Y-20)
local faseekh=sawwi("Frame",{BackgroundColor3=alwan.lo7a,BackgroundTransparency=0.12,BorderSizePixel=0,Size=UDim2.fromOffset(250,irtifa3),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=20},wajiha)
zawaya(faseekh,8)
_7afa(faseekh)
local _5a6=sawwi("Frame",{BackgroundColor3=alwan.ra2s,BorderSizePixel=0,Size=UDim2.new(1,0,0,28),ZIndex=21},faseekh)
zawaya(_5a6,8)
sawwi("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(8,0),Size=UDim2.new(1,-64,1,0),Font=Enum.Font.GothamMedium,TextSize=12,TextColor3=alwan.nass,TextXAlignment=Enum.TextXAlignment.Left,Text=_3inwan,ZIndex=22},_5a6)
local seen_x=sawwi("TextButton",{BackgroundTransparency=1,Position=UDim2.new(1,-54,0,0),Size=UDim2.new(0,54,1,0),Font=Enum.Font.Gotham,TextSize=11,TextColor3=alwan.bahit,Text="إغلاق",ZIndex=22},_5a6)
seen_x.MouseButton1Click:Connect(sakkir_nafitha)
nafitha=faseekh
return faseekh
end
local function tamreer_nafitha(faseekh,a3la)
local tamreer=sawwi("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.fromOffset(0,a3la),Size=UDim2.new(1,0,1,-a3la),CanvasSize=UDim2.new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3,ZIndex=21},faseekh)
_7ashiya(tamreer,6,6,6,6)
sawwi("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,4)},tamreer)
return tamreer
end
local function zr_nafitha(tamreer,tamra,_3un9ur,faseekh)
local bata2=sawwi("TextButton",{BackgroundColor3=alwan.kitaba,BorderSizePixel=0,Size=UDim2.new(1,0,0,28),Font=Enum.Font.Gotham,TextSize=12,TextColor3=_3un9ur.dim and alwan.bahit or alwan.nass,Text=_3un9ur.text,LayoutOrder=tamra,ZIndex=22,AutoButtonColor=true},tamreer)
zawaya(bata2,5)
_7afa(bata2)
if _3un9ur.lawn then bata2.TextColor3=_3un9ur.lawn end
if _3un9ur.bu8a3a then
local dolma=sawwi("Frame",{BackgroundColor3=_3un9ur.bu8a3a,BorderSizePixel=0,Position=UDim2.new(0,8,0.5,-5),Size=UDim2.fromOffset(10,10),ZIndex=23},bata2)
zawaya(dolma)
end
bata2.MouseButton1Click:Connect(function()
if nafitha==faseekh then sakkir_nafitha() end
if _3un9ur.dalla then _3un9ur.dalla() end
end)
end
local function qa2imat_nafitha(_3inwan,_3ana9ir,kalam_farigh)
local faseekh=i6ar_nafitha(_3inwan,40+math.max(1,#_3ana9ir)*32)
local tamreer=tamreer_nafitha(faseekh,28)
if #_3ana9ir==0 then
sawwi("TextLabel",{BackgroundTransparency=1,Size=UDim2.new(1,0,0,28),Font=Enum.Font.Gotham,TextSize=12,TextColor3=alwan.bahit,Text=kalam_farigh or "لا يوجد",ZIndex=22},tamreer)
end
for tamra,_3un9ur in ipairs(_3ana9ir) do zr_nafitha(tamreer,tamra,_3un9ur,faseekh) end
end
local function kalam_nafitha(_3inwan,nass)
local faseekh=i6ar_nafitha(_3inwan,280)
local tamreer=tamreer_nafitha(faseekh,28)
sawwi("TextLabel",{BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,Font=Enum.Font.Gotham,TextSize=12,TextColor3=alwan.nass,Text=nass,ZIndex=22},tamreer)
end
local function sual_nafitha(_3inwan,kalam_talmee7,rad,yisma7_farigh,qeema_awwal)
local faseekh=i6ar_nafitha(_3inwan,114)
local mustateel=sawwi("TextBox",{BackgroundColor3=alwan.kitaba,BorderSizePixel=0,Position=UDim2.fromOffset(8,36),Size=UDim2.new(1,-16,0,30),Font=Enum.Font.Gotham,TextSize=13,TextColor3=alwan.nass,PlaceholderText=kalam_talmee7,PlaceholderColor3=alwan.bahit,Text=qeema_awwal or "",ClearTextOnFocus=false,ClipsDescendants=true,ZIndex=21},faseekh)
_7ashiya(mustateel,8,8,0,0)
_7afa(mustateel)
local naja7=sawwi("TextButton",{BackgroundColor3=alwan.bariz,BorderSizePixel=0,Position=UDim2.fromOffset(8,74),Size=UDim2.new(1,-16,0,30),Font=Enum.Font.GothamMedium,TextSize=12,TextColor3=Color3.new(1,1,1),Text="تأكيد",ZIndex=21},faseekh)
zawaya(naja7,5)
local _5ala9=false
local function akkid()
if _5ala9 then return end
local ba6ee5=mustateel.Text:match("^%s*(.-)%s*$")
if ba6ee5=="" and not yisma7_farigh then return end
_5ala9=true
if nafitha==faseekh then sakkir_nafitha() end
rad(ba6ee5)
end
naja7.MouseButton1Click:Connect(akkid)
mustateel.FocusLost:Connect(function(in8ara_enter) if in8ara_enter then akkid() end end)
mustateel:CaptureFocus()
end
local function a9if_i3lam(nass,lawn)
local i6ar,kalam=sawwi_9aff(false)
kalam.TextSize=12
kalam.Text=string.format('<font color="%s">%s</font>',lawn or "#8a909c",nathif_kalam(nass))
table.insert(su6oor,{kind="sys",i6ar=i6ar,kalam=kalam})
qu9_astur()
ilza8_asfal(false)
end
local function jaddid_3adad_nas()
local numi=0
for semach,samach in pairs(mutta9ileen) do if samach>0 then numi+=1 end end
kalam_mutta9ileen=numi>0 and ("متصل: "..numi) or ""
end
local function jaddid_3addad()
if ghair_maqroo>0 then
_3addad_jadid.Text=ghair_maqroo>9 and "9+" or tostring(ghair_maqroo)
_3addad_jadid.Visible=true
else
_3addad_jadid.Visible=false
end
end
local function irsal_mashhood()
for semach,ruqm in ipairs(mashhood_mu2ajjal) do irsil({type="seen",messageId=ruqm,username=ana.Name}) end
mashhood_mu2ajjal={}
end
local function i6wi_lo7a(ba6ee5)
ma6wi=ba6ee5
if ba6ee5 then
zr_9agheer.Position=lo7a.Position
lo7a.Visible=false
zr_9agheer.Visible=true
else
local seen_x,seen_y=_7add_mawqi3(zr_9agheer.Position.X.Offset,zr_9agheer.Position.Y.Offset,lo7a.AbsoluteSize.X,lo7a.AbsoluteSize.Y)
lo7a.Position=UDim2.fromOffset(seen_x,seen_y)
zr_9agheer.Visible=false
lo7a.Visible=true
ghair_maqroo=0
jaddid_3addad()
irsal_mashhood()
ilmis()
ilza8_asfal(false)
end
end
local function insa5(nass)
local dalla=setclipboard or toclipboard or (syn and syn.write_clipboard)
if not dalla then return false end
return (pcall(dalla,nass))
end
local function ifta7_mu6awir()
local faseekh=i6ar_nafitha("معلومات المطوّر",250)
local wajh=kubba.da2irat_wajh(faseekh,ism_malik,64,UDim2.fromOffset(12,38),22)
kubba.lawwin_wajh(wajh,ism_malik,true)
sawwi("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(86,40),Size=UDim2.new(1,-98,0,24),Font=Enum.Font.GothamBold,Text="JULIAN",TextSize=15,TextColor3=alwan.a5thar,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=22},faseekh)
sawwi("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(86,65),Size=UDim2.new(1,-98,0,30),Font=Enum.Font.Gotham,Text="صاحب ومطوّر JULIAN CHAT",TextSize=11,TextColor3=alwan.nass,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=22},faseekh)
for tamra,bamya in ipairs({{"Roblox",ism_malik:sub(1,3)},{"Telegram","@J_0n_9"},{"TikTok","i1q_8"}}) do
local seen_y=112+(tamra-1)*39
sawwi("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(12,seen_y),Size=UDim2.fromOffset(68,30),Font=Enum.Font.GothamSemibold,Text=bamya[1],TextSize=11,TextColor3=alwan.nass,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=22},faseekh)
local _8eema=sawwi("TextLabel",{BackgroundColor3=Color3.fromRGB(15,15,15),BorderSizePixel=0,Position=UDim2.fromOffset(78,seen_y),Size=UDim2.new(1,-132,0,30),Font=Enum.Font.Gotham,Text=bamya[2],TextSize=11,TextColor3=alwan.nass,ZIndex=22},faseekh)
zawaya(_8eema,6)
local zr_nas5=sawwi("TextButton",{BackgroundColor3=Color3.new(0,0,0),BorderSizePixel=0,Position=UDim2.new(1,-48,0,seen_y),Size=UDim2.fromOffset(36,30),Font=Enum.Font.GothamBold,Text="نسخ",TextSize=10,TextColor3=Color3.new(1,1,1),ZIndex=22},faseekh)
zawaya(zr_nas5,6)
_7afa(zr_nas5)
zr_nas5.MouseButton1Click:Connect(function()
if insa5(bamya[2]) then a9if_i3lam("تم نسخ "..bamya[1],"#56be7d") else a9if_i3lam("النسخ غير مدعوم بهذا المشغّل","#de5e56") end
end)
end
end
local function insa5_kull()
local astur={}
for semach,su6ar in ipairs(su6oor) do
if su6ar.kind=="msg" and su6ar.nass_9afi then table.insert(astur,su6ar.nass_9afi) end
end
if #astur==0 then a9if_i3lam("لا توجد رسائل للنسخ") return end
if insa5(table.concat(astur,"\n")) then a9if_i3lam("تم نسخ "..#astur.." رسالة","#56be7d")
else a9if_i3lam("النسخ غير مدعوم في هذا المشغّل","#de5e56") end
end
local function ims7_su6oor()
kubba.awqif_9out()
for semach,su6ar in ipairs(su6oor) do su6ar.i6ar:Destroy() end
su6oor={}
risa2ili={}
end
local function ikmil_ism(muda5al)
local _9agheer=muda5al:lower()
for ism in pairs(mutta9ileen) do
if ism:lower()==_9agheer or (alqab[ism] and alqab[ism]:lower()==_9agheer) then return ism end
end
for ism in pairs(mutta9ileen) do
if ism:lower():sub(1,#_9agheer)==_9agheer then return ism end
end
return muda5al
end
local function irsil_amr(nass)
if not mutta9il then a9if_i3lam("غير متصل حاليًا","#de5e56") return end
irsil({type="message",username=ana.Name,message=nass})
end
local function iktum(ism,_8eema)
i3dadat.muted[ism:lower()]=_8eema or nil
iktub_malaf(malaf_i3dadat,i3dadat)
end
function kubba.irsil_wasa2i6(_9inf,ma9dar)
if not mutta9il then a9if_i3lam("غير متصل حاليًا","#de5e56") return end
local hadaf=hadaf_5a9
task.spawn(function()
local wasa2i6={kind=_9inf,src=ma9dar}
if not kubba.huwa_ruqm(ma9dar) then
a9if_i3lam("جاري فحص الملف...")
local a9l,masar=kubba.nazzil(ma9dar,_9inf)
if not a9l then a9if_i3lam("تعذر تحميل الملف. استخدم رابط مباشر من catbox.moe (صورة png/jpg أو صوت mp3/ogg/wav)","#de5e56") return end
if _9inf=="image" then wasa2i6.w,wasa2i6.h=kubba.ab3ad_9oura(masar) end
elseif _9inf=="image" then
wasa2i6.w,wasa2i6.h=256,256
end
if hadaf then irsil({type="whisper",username=ana.Name,target=hadaf,message="",media=wasa2i6})
else irsil({type="message",username=ana.Name,message="",media=wasa2i6}) end
end)
end
function kubba.irfa8()
local function is2al(_9inf,_3inwan)
sual_nafitha(_3inwan,"رابط catbox.moe أو ID روبلوكس",function(ba6ee5)
if kubba.huwa_ruqm(ba6ee5) or kubba._9inf_rabi6(ba6ee5)==_9inf then kubba.irsil_wasa2i6(_9inf,ba6ee5)
else a9if_i3lam("الرابط غير صحيح. لا يمكن إرسال الفيديو","#de5e56") end
end)
end
qa2imat_nafitha("إرسال",{
{text="إرسال صورة",bu8a3a=alwan.a5thar,dalla=function() is2al("image","إرسال صورة") end},
{text="إرسال صوتية",bu8a3a=alwan.burtuqali,dalla=function() is2al("audio","إرسال صوتية") end}
})
end
function kubba.ablish(hadaf,_9inf,sa6r)
if not mutta9il then a9if_i3lam("غير متصل حاليًا","#de5e56") return end
sual_nafitha("سبب البلاغ","اكتب سبب البلاغ",function(sabab)
if (utf8.len(sabab) or 0)<3 then a9if_i3lam("يجب كتابة سبب واضح للبلاغ","#de5e56") return end
irsil({type="report",username=ana.Name,target=hadaf,kind=_9inf,reason=sabab,text=sa6r and sa6r.text or "",messageId=sa6r and sa6r.id or nil,link=sa6r and sa6r.media and sa6r.media.src or nil})
end)
end
function kubba.ifta7_milaf(ism)
if not mutta9il then a9if_i3lam("غير متصل حاليًا","#de5e56") return end
kubba.muntathar=ism:lower()
irsil({type="profile_get",target=ism})
end
function kubba.i7fath_milaf(_9oura_shaks,nabtha)
if not irsil({type="profile_set",avatar=_9oura_shaks,bio=nabtha}) then a9if_i3lam("غير متصل حاليًا","#de5e56") end
end
function kubba._3addil_9oura()
sual_nafitha("تغيير صورة البروفايل","رابط catbox.moe أو ID، أو فارغ للحذف",function(ba6ee5)
if ba6ee5=="" or kubba.huwa_ruqm(ba6ee5) then kubba.i7fath_milaf(ba6ee5,kubba.milafi.bio) return end
if kubba._9inf_rabi6(ba6ee5)~="image" then a9if_i3lam("يجب أن يكون الرابط لصورة png أو jpg","#de5e56") return end
task.spawn(function()
if kubba.nazzil(ba6ee5,"image") then kubba.i7fath_milaf(ba6ee5,kubba.milafi.bio)
else a9if_i3lam("تعذر تحميل الصورة من الرابط","#de5e56") end
end)
end,true)
end
function kubba._3addil_nabtha()
sual_nafitha("نبذتي الشخصية","اكتب نبذة قصيرة (150 حرفًا)",function(ba6ee5)
if (utf8.len(ba6ee5) or 999)>150 then a9if_i3lam("النبذة طويلة","#de5e56") return end
kubba.i7fath_milaf(kubba.milafi.avatar,ba6ee5)
end,true)
end
function kubba.a3ri9_bi6a8a(ism,_9oura_shaks,nabtha)
local faseekh=i6ar_nafitha(kubba.ism_ma3_rutba(ism),330)
local wajh=kubba.da2irat_wajh(faseekh,ism,84,UDim2.new(0.5,-42,0,36),22)
kubba.lawwin_wajh(wajh,ism)
sawwi("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(10,124),Size=UDim2.new(1,-20,0,44),Font=Enum.Font.Gotham,TextSize=12,TextColor3=alwan.nass,TextWrapped=true,Text=nabtha~="" and nabtha or "لا توجد نبذة",ZIndex=22},faseekh)
local tamreer=tamreer_nafitha(faseekh,170)
local _3ana9ir={}
local nafs=ism:lower()==ana.Name:lower()
if not kubba.yu7ammil_9ouwar then table.insert(_3ana9ir,{text="تحميل الصورة",dalla=function() end,yab8a=true}) end
if nafs then
table.insert(_3ana9ir,{text="تغيير الصورة",dalla=kubba._3addil_9oura})
table.insert(_3ana9ir,{text="تعديل النبذة",dalla=kubba._3addil_nabtha})
else
table.insert(_3ana9ir,{text="خاص",dalla=function() _7added_5a9(ism) end})
if _9oura_shaks~="" then table.insert(_3ana9ir,{text="إبلاغ عن الصورة",bu8a3a=alwan.a7mar,dalla=function() kubba.ablish(ism,"avatar") end}) end
if nabtha~="" then table.insert(_3ana9ir,{text="إبلاغ عن النبذة",bu8a3a=alwan.a7mar,dalla=function() kubba.ablish(ism,"bio") end}) end
end
for tamra,_3un9ur in ipairs(_3ana9ir) do
if _3un9ur.yab8a then
local bata2=sawwi("TextButton",{BackgroundColor3=alwan.kitaba,BorderSizePixel=0,Size=UDim2.new(1,0,0,28),Font=Enum.Font.Gotham,TextSize=12,TextColor3=alwan.nass,Text=_3un9ur.text,LayoutOrder=tamra,ZIndex=22},tamreer)
zawaya(bata2,5)
bata2.MouseButton1Click:Connect(function() kubba.lawwin_wajh(wajh,ism,true) end)
else
zr_nafitha(tamreer,tamra,_3un9ur,faseekh)
end
end
end
local ifta7_i5tiyarat
local function ifta7_mutta9ileen()
local asma2={}
for ism in pairs(mutta9ileen) do table.insert(asma2,ism) end
table.sort(asma2,function(bata,bata2) return bata:lower()<bata2:lower() end)
local _3ana9ir={}
for semach,ism in ipairs(asma2) do
table.insert(_3ana9ir,{text=kubba.ism_ma3_rutba(ism),lawn=kubba.huwa_vip(ism) and Color3.fromRGB(242,193,78) or nil,dalla=function() ifta7_i5tiyarat(ism,nil) end})
end
qa2imat_nafitha("المتصلون",_3ana9ir,"لا يوجد متصلون")
end
local function ifta7_maktoomeen()
local _3ana9ir={}
for ism in pairs(i3dadat.muted) do
table.insert(_3ana9ir,{text=ism.."  (إلغاء الكتم)",dalla=function() iktum(ism,nil) ifta7_maktoomeen() end})
end
table.sort(_3ana9ir,function(bata,bata2) return bata.text<bata2.text end)
qa2imat_nafitha("المكتومون",_3ana9ir,"لا يوجد مكتومون")
end
local function ifta7_ta3leemat()
local astur={"لتتحدث مع صديقك على الخاص اضغط على رسالته مرة واحدة.","اضغط على الدائرة لرؤية الصورة والنبذة.","زر + لإرسال صورة أو صوتية برابط catbox.moe أو ID روبلوكس."}
if rutbati=="admin" then table.insert(astur,"\nأمر الأدمن: /kick الاسم السبب (فقط لمن هو أقل من رتبتك)") end
if rutbati=="owner" then table.insert(astur,"\nأوامر المالك:\n/kick  /ban  /unban  /kickall  /list\n/makeadmin الاسم (رتبة واحدة)\n/demote الاسم\n/gmute  /gunmute\n/vip الاسم  /unvip الاسم") end
kalam_nafitha("التعليمات",table.concat(astur,"\n"))
end
local function ib7ath()
sual_nafitha("بحث بالرسائل","اكتب كلمة للبحث",function(su2al_ba7th)
local nata2ij={}
local qeema_ba7th=su2al_ba7th:lower()
for tamra=#su6oor,1,-1 do
local su6ar=su6oor[tamra]
local su6ar_wa7id=tostring(su6ar.nass_9afi or "")
if qeema_ba7th~="" and su6ar_wa7id:lower():find(qeema_ba7th,1,true) then
table.insert(nata2ij,{text=kubba.qa99(su6ar_wa7id,80),dalla=function()
if su6ar.i6ar.Parent then
local seen_y=su6ar.i6ar.AbsolutePosition.Y-ma7a6_tamreer.AbsolutePosition.Y+ma7a6_tamreer.CanvasPosition.Y
ma7a6_tamreer.CanvasPosition=Vector2.new(0,math.max(0,seen_y))
end
end})
if #nata2ij>=30 then break end
end
end
qa2imat_nafitha("نتائج البحث",nata2ij,"لا توجد رسائل مطابقة")
end,true)
end
-- JULIAN CHAT: 15 إضافات واجهة محلية
local malaf_features="JulianChatFeatures.json"
local features=iqra2_malaf(malaf_features,{achievements={},gifts={},ratings={},mood="متصل",room="عام",title="",nameColor=1,theme="black",notifications=true,points=0})
local kalimat_takhmeen={"نخلة","بصرة","قمر","روبوت","دردشة","نجمة"}
local function save_features() iktub_malaf(malaf_features,features) end
local function ifta7_features()
local items={}
local function add(name,fn) table.insert(items,{text=name,dalla=fn}) end
add("🎮 لعبة تخمين الكلمات",function()
local word=kalimat_takhmeen[math.random(1,#kalimat_takhmeen)]
sual_nafitha("تحدي التخمين","خمن الكلمة: "..string.rep("_ ",utf8.len(word) or #word),function(answer)
if answer==word then features.points=(features.points or 0)+5; save_features(); a9if_i3lam("إجابة صحيحة! +5 نقاط","#56be7d") else a9if_i3lam("مو صحيح، الكلمة كانت: "..word,"#de5e56") end
end,true)
end)
add("🏆 الإنجازات",function()
local count=#su6oor
local achievements={"أول رسالة: "..(count>0 and "مكتمل" or "غير مكتمل"),"نشاط 10 رسائل: "..(count>=10 and "مكتمل" or "غير مكتمل"),"جامع النقاط: "..tostring(features.points or 0)}
qa2imat_nafitha("إنجازاتي",{{text=achievements[1]},{text=achievements[2]},{text=achievements[3]}})
end)
add("🎁 سجل الهدايا",function()
sual_nafitha("إهداء لقب رمزي","اكتب اسم اللاعب والهدية",function(v)
table.insert(features.gifts,{value=v,time=os.date("%d/%m %H:%M")}); save_features(); a9if_i3lam("انضافت الهدية للسجل المحلي")
end)
end)
add("🎨 لون الاسم",function()
local opts={{text="ذهبي",dalla=function() features.nameColor=4;save_features();a9if_i3lam("تم اختيار الذهبي") end},{text="أخضر",dalla=function() features.nameColor=3;save_features();a9if_i3lam("تم اختيار الأخضر") end},{text="أزرق",dalla=function() features.nameColor=2;save_features();a9if_i3lam("تم اختيار الأزرق") end}}
qa2imat_nafitha("ألوان الاسم",opts)
end)
add("👑 الرتب والألقاب",function()
sual_nafitha("لقبي الشخصي","اكتب لقباً للعرض المحلي",function(v) features.title=v;save_features();a9if_i3lam("تم حفظ لقبك محلياً") end,true,features.title or "")
end)
add("🗳️ تصويت سريع",function()
sual_nafitha("موضوع التصويت","اكتب سؤال التصويت",function(q)
sual_nafitha("الخيار الأول","اكتب الخيار الأول",function(a)
sual_nafitha("الخيار الثاني","اكتب الخيار الثاني",function(b) a9if_i3lam("تصويت محلي: "..q.." | 1) "..a.." | 2) "..b) end)
end)
end)
end)
add("🤖 بوت المساعدة",function()
qa2imat_nafitha("بوت JULIAN",{{text="الأوامر: /help",dalla=ifta7_ta3leemat},{text="حالة الاتصال",dalla=function() a9if_i3lam(mutta9il and "الاتصال شغال" or "غير متصل") end},{text="عدد الرسائل الظاهرة",dalla=function() a9if_i3lam("عدد الرسائل: "..tostring(#su6oor)) end}})
end)
add("📊 إحصائياتي",function()
a9if_i3lam("رسائلك الظاهرة: "..tostring(#su6oor).." | نقاطك: "..tostring(features.points or 0).." | الغرفة: "..tostring(features.room or "عام"))
end)
add("🏪 متجر الألقاب",function()
qa2imat_nafitha("المتجر - تجريبي محلي",{{text="لقب نجم الشات - 10 نقاط",dalla=function() if (features.points or 0)>=10 then features.points-=10;features.title="نجم الشات";save_features();a9if_i3lam("تم شراء اللقب محلياً") else a9if_i3lam("تحتاج 10 نقاط") end end},{text="لقب أسطورة - 25 نقطة",dalla=function() if (features.points or 0)>=25 then features.points-=25;features.title="أسطورة";save_features();a9if_i3lam("تم شراء اللقب محلياً") else a9if_i3lam("تحتاج 25 نقطة") end end}})
end)
add("🔔 إشعارات الشات",function()
features.notifications=not features.notifications;save_features();a9if_i3lam(features.notifications and "الإشعارات مفعلة محلياً" or "الإشعارات متوقفة محلياً")
end)
add("🧩 لغز اليوم",function()
local riddles={{q="شيء يكتب ولا يقرأ؟",a="قلم"},{q="له أسنان ولا يعض؟",a="مشط"},{q="يمشي بلا رجلين؟",a="الوقت"}}
local r=riddles[math.random(1,#riddles)]
sual_nafitha("لغز اليوم",r.q,function(v) if v==r.a then features.points=(features.points or 0)+3;save_features();a9if_i3lam("صح! +3 نقاط","#56be7d") else a9if_i3lam("الجواب: "..r.a) end end,true)
end)
add("⭐ تقييم رسالة",function()
sual_nafitha("تقييم رسالة","اكتب رقم الرسالة من 1 إلى 5",function(v)
local n=tonumber(v);if n and n>=1 and n<=5 then table.insert(features.ratings,n);save_features();a9if_i3lam("انحفظ تقييمك محلياً") else a9if_i3lam("اكتب رقم من 1 إلى 5") end
end)
end)
add("🎭 حالتي ومزاجي",function()
qa2imat_nafitha("اختار حالتك",{{text="فرحان 😊",dalla=function() features.mood="فرحان";save_features();a9if_i3lam("حالتك: فرحان") end},{text="مشغول ⏳",dalla=function() features.mood="مشغول";save_features();a9if_i3lam("حالتك: مشغول") end},{text="هادئ 🌙",dalla=function() features.mood="هادئ";save_features();a9if_i3lam("حالتك: هادئ") end}})
end)
add("🏠 غرف المحادثة",function()
qa2imat_nafitha("الغرف",{{text="عام",dalla=function() features.room="عام";save_features();a9if_i3lam("تم اختيار غرفة عام محلياً") end},{text="ألعاب",dalla=function() features.room="ألعاب";save_features();a9if_i3lam("تم اختيار غرفة ألعاب محلياً") end},{text="أصدقاء",dalla=function() features.room="أصدقاء";save_features();a9if_i3lam("تم اختيار غرفة أصدقاء محلياً") end}})
end)
add("🎁 نقاط ومكافأة يومية",function()
local today=os.date("%Y-%m-%d")
if features.lastDaily==today then a9if_i3lam("أخذت مكافأتك اليوم") else features.lastDaily=today;features.points=(features.points or 0)+2;save_features();a9if_i3lam("مكافأة يومية محلية: +2 نقاط","#56be7d") end
end)

-- إضافات محلية لا تحتاج إلى Cloudflare Worker
add("🔠 حجم خط الرسائل",function()
qa2imat_nafitha("حجم الخط",{
{text="صغير",dalla=function() for _,m in ipairs(su6oor) do if m.kalam and m.kalam.Parent then m.kalam.TextSize=11 end end; features.messageTextSize=11;save_features();a9if_i3lam("تم تصغير خط الرسائل") end},
{text="متوسط",dalla=function() for _,m in ipairs(su6oor) do if m.kalam and m.kalam.Parent then m.kalam.TextSize=13 end end; features.messageTextSize=13;save_features();a9if_i3lam("تم ضبط خط الرسائل") end},
{text="كبير",dalla=function() for _,m in ipairs(su6oor) do if m.kalam and m.kalam.Parent then m.kalam.TextSize=15 end end; features.messageTextSize=15;save_features();a9if_i3lam("تم تكبير خط الرسائل") end}
})
end)
add("📋 نسخ سجل الدردشة",function()
local out={}
for _,m in ipairs(su6oor) do
local line="["..tostring(m.waqt or "").."] "..tostring(m.username or "")..": "..tostring(m.text or (m.media and "[مرفق]") or "")
if m.whisper then line="[خاص] "..line end
table.insert(out,line)
end
if #out==0 then a9if_i3lam("ماكو رسائل لنسخها") else a9if_i3lam(insa5(table.concat(out,"\n")) and "تم نسخ سجل الدردشة" or "النسخ غير مدعوم بهذا المشغّل") end
end)
add("🌨️ تبديل مؤثر الثلج",function()
features.snow=not (features.snow==false)
shaghghil_thalj(features.snow)
save_features()
a9if_i3lam(features.snow and "مؤثر الثلج شغال" or "مؤثر الثلج متوقف")
end)
add("🕒 إظهار أو إخفاء الساعة",function()
sa3a.Visible=not sa3a.Visible
features.clockVisible=sa3a.Visible
save_features()
a9if_i3lam(sa3a.Visible and "الساعة ظاهرة" or "تم إخفاء الساعة")
end)
add("🪟 شفافية الواجهة",function()
features.glass=not features.glass
lo7a.BackgroundTransparency=features.glass and 0.62 or 0.38
save_features()
a9if_i3lam(features.glass and "تم تفعيل شفافية الواجهة" or "تم إرجاع الواجهة للوضع العادي")
end)
add("⌨️ تكبير مربع الكتابة",function()
features.inputLarge=not features.inputLarge
_5anat_kitaba.TextSize=features.inputLarge and 15 or 13
save_features()
a9if_i3lam(features.inputLarge and "تم تكبير خط الكتابة" or "تم إرجاع خط الكتابة")
end)
add("📊 إحصاء الرسائل",function()
local normal,private=0,0
for _,m in ipairs(su6oor) do if m.whisper then private+=1 else normal+=1 end end
a9if_i3lam("الرسائل الظاهرة: "..#su6oor.." | عامة: "..normal.." | خاصة: "..private)
end)
add("🧹 إخفاء الرسائل القديمة محلياً",function()
local count=#su6oor
for _,m in ipairs(su6oor) do if m.i6ar and m.i6ar.Parent then m.i6ar:Destroy() end end
table.clear(su6oor)
a9if_i3lam("تم إخفاء "..count.." رسالة من واجهتك فقط")
end)
add("🪪 عرض ملفي بسرعة",function() kubba.ifta7_milaf(ana.Name) end)
add("⚙️ إعادة ضبط تفضيلاتي",function()
features.messageTextSize=13
features.inputLarge=false
features.glass=false
features.clockVisible=true
features.snow=true
_5anat_kitaba.TextSize=13
sa3a.Visible=true
lo7a.BackgroundTransparency=0.38
for _,m in ipairs(su6oor) do if m.kalam and m.kalam.Parent then m.kalam.TextSize=13 end end
shaghghil_thalj(true)
save_features()
a9if_i3lam("تمت إعادة ضبط التفضيلات المحلية")
end)

qa2imat_nafitha("ميزات JULIAN CHAT - 25 ميزة",items,"لا توجد ميزات")
end
local function ifta7_qa2ima()
local _3ana9ir={{text="المتصلون",dalla=ifta7_mutta9ileen},{text="بحث بالرسائل",dalla=ib7ath},{text="التعليمات",dalla=ifta7_ta3leemat}}
if rutbati=="owner" then
table.insert(_3ana9ir,{text="تنقية الشات",dalla=ims7_su6oor})
table.insert(_3ana9ir,{text="المكتومون",dalla=ifta7_maktoomeen})
table.insert(_3ana9ir,{text="نسخ الرسائل",dalla=insa5_kull})
table.insert(_3ana9ir,{text="كتم لاعب",dalla=function() sual_nafitha("كتم لاعب","اسم اللاعب",function(ba6ee5) iktum(ikmil_ism(ba6ee5),true) a9if_i3lam("تم كتم "..ba6ee5) end) end})
table.insert(_3ana9ir,{text="إلغاء كتم لاعب",dalla=function() sual_nafitha("إلغاء كتم لاعب","اسم اللاعب",function(ba6ee5) iktum(ikmil_ism(ba6ee5),nil) a9if_i3lam("تم إلغاء كتم "..ba6ee5) end) end})
table.insert(_3ana9ir,{text="إعلان للجميع",dalla=function()
sual_nafitha("إرسال إعلان للجميع","نص الإعلان (180 حرف)",function(ba6ee5)
if (utf8.len(ba6ee5) or 999)<=180 and irsil({type="announcement",message=ba6ee5}) then a9if_i3lam("تم إرسال الإعلان للجميع","#56be7d")
else a9if_i3lam("تعذر إرسال الإعلان","#de5e56") end
end)
end})
table.insert(_3ana9ir,{text="نسخ قائمة المتصلين",dalla=function()
local asma2={}
for ism,_3adad in pairs(mutta9ileen) do if _3adad>0 then table.insert(asma2,darajat_ism(ism)=="owner" and ism:sub(1,3) or ism) end end
table.sort(asma2)
a9if_i3lam(insa5(table.concat(asma2,"\n")) and "تم نسخ قائمة المتصلين" or "النسخ غير مدعوم في هذا المشغّل")
end})
end
qa2imat_nafitha("القائمة",_3ana9ir)
end
ifta7_i5tiyarat=function(hadaf,sa6r)
local _3ana9ir={}
local _9agheer=hadaf:lower()
local nafsi=_9agheer==ana.Name:lower()
local darajat_hadaf=darajat_ism(hadaf)
local malik=rutbati=="owner"
local _5a96ti=malik and 4 or (rutbati=="admin" and kubba.martabati or 0)
table.insert(_3ana9ir,{text="الملف الشخصي",dalla=function() kubba.ifta7_milaf(hadaf) end})
if not nafsi or malik then table.insert(_3ana9ir,{text="خاص",dalla=function() _7added_5a9(hadaf) end}) end
if not nafsi and _5a96ti>kubba.martabat(hadaf) then
table.insert(_3ana9ir,{text="طرد",bu8a3a=alwan.burtuqali,dalla=function()
sual_nafitha("طرد "..hadaf,"السبب (اختياري)",function(sabab) irsil_amr("/kick "..hadaf.." "..sabab) end,true)
end})
end
if malik and not nafsi and darajat_hadaf~="owner" then
table.insert(_3ana9ir,{text="حظر من الشات",bu8a3a=alwan.a7mar,dalla=function()
sual_nafitha("حظر اللاعب","سبب الحظر (اختياري)",function(sabab) irsil({type="ban",target=hadaf,reason=sabab}) end,true)
end})
table.insert(_3ana9ir,{text="كتم للجميع",dalla=function() irsil_amr("/gmute "..hadaf) end})
table.insert(_3ana9ir,{text="إلغاء الكتم العام",dalla=function() irsil_amr("/gunmute "..hadaf) end})
table.insert(_3ana9ir,{text="منح رتبة أدمن",bu8a3a=alwan.a5thar,dalla=function() irsil_amr("/makeadmin "..hadaf.." 1") end})
if darajat_hadaf=="admin" then table.insert(_3ana9ir,{text="إزالة الأدمن",dalla=function() irsil_amr("/demote "..hadaf) end}) end
end
if not nafsi and darajat_hadaf~="owner" then
if maktoom(hadaf) then
table.insert(_3ana9ir,{text="إلغاء الكتم عندي",dalla=function() iktum(hadaf,nil) a9if_i3lam("تم إلغاء كتم "..ism_3ar9(hadaf)) end})
else
table.insert(_3ana9ir,{text="كتم عندي",dalla=function() iktum(hadaf,true) a9if_i3lam("تم كتم "..ism_3ar9(hadaf)) end})
end
end
if sa6r and sa6r.id and not nafsi and darajat_hadaf~="owner" then
table.insert(_3ana9ir,{text="إبلاغ عن الرسالة",bu8a3a=alwan.a7mar,dalla=function() kubba.ablish(hadaf,sa6r.media and sa6r.media.kind or "text",sa6r) end})
end
if sa6r and sa6r.id and (malik or rutbati=="admin") and not sa6r.whisper then
table.insert(_3ana9ir,{text="حذف الرسالة",bu8a3a=alwan.a7mar,dalla=function() irsil({type="delete",messageId=sa6r.id,target=hadaf}) end})
table.insert(_3ana9ir,{text="تثبيت الرسالة",dalla=function() irsil({type="pin_message",messageId=sa6r.id}) a9if_i3lam("تم إرسال طلب تثبيت الرسالة","#e2a546") end})
end
if sa6r then
table.insert(_3ana9ir,{text="نسخ الرسالة",dalla=function()
local _8eema=sa6r.media and sa6r.media.src or sa6r.text
a9if_i3lam(insa5(_8eema) and "تم نسخ الرسالة" or "النسخ غير مدعوم في هذا المشغّل")
end})
end
qa2imat_nafitha(kubba.ism_ma3_rutba(hadaf),_3ana9ir)
end
local function rabu6_lams(su6ar)
su6ar.kalam.InputBegan:Connect(function(lamsa)
if lamsa.UserInputType~=Enum.UserInputType.MouseButton1 and lamsa.UserInputType~=Enum.UserInputType.Touch then return end
local malghi=false
local a9l_lams=lamsa.Position
local bidaya=tick()
local samach
samach=lamsa.Changed:Connect(function()
if lamsa.UserInputState==Enum.UserInputState.End then
samach:Disconnect()
if not malghi and tick()-bidaya<0.5 then _7added_5a9(su6ar.username) end
malghi=true
elseif (lamsa.Position-a9l_lams).Magnitude>10 then
malghi=true
end
end)
task.delay(0.7,function()
if shaghal and not malghi then
malghi=true
samach:Disconnect()
sual_nafitha("اسم مستعار لـ "..ism_3ar9(su6ar.username),"اكتب الاسم أو اتركه فارغًا للحذف",function(ba6ee5)
alqab[su6ar.username]=ba6ee5~="" and kubba.qa99(ba6ee5,24) or nil
iktub_malaf(malaf_alqab,alqab)
jaddid_kull()
end,true)
end
end)
end)
end
local function zayyin(su6ar,ism_mustakhdim,li)
su6ar.wajh=kubba.da2irat_wajh(su6ar.i6ar,ism_mustakhdim,30,UDim2.fromOffset(1,2),1)
su6ar.wajh:SetAttribute("Chat",true)
kubba.lawwin_wajh(su6ar.wajh,ism_mustakhdim)
su6ar.wajh.MouseButton1Click:Connect(function() kubba.ifta7_milaf(ism_mustakhdim) end)
if su6ar.media then
if su6ar.media.kind=="image" then kubba._9anduq_9oura(su6ar.jism,su6ar.media,li)
else kubba._9anduq_9out(su6ar.jism,su6ar.media) end
end
if li and su6ar.id then
su6ar.kalam_mashhood=sawwi("TextLabel",{BackgroundTransparency=1,Size=UDim2.new(1,0,0,12),Font=Enum.Font.Gotham,TextSize=10,TextColor3=alwan.bahit,TextXAlignment=Enum.TextXAlignment.Left,Text="غير مقروءة",LayoutOrder=3},su6ar.jism)
_7ashiya(su6ar.kalam_mashhood,2,2,0,0)
risa2ili[su6ar.id]=su6ar
jaddid_mashhood(su6ar)
end
table.insert(su6oor,su6ar)
rabu6_lams(su6ar)
local nu8a6=sawwi("TextButton",{BackgroundTransparency=1,Position=UDim2.new(1,-22,0,0),Size=UDim2.fromOffset(22,16),Font=Enum.Font.GothamBold,TextSize=12,TextColor3=alwan.bahit,Text="...",AutoButtonColor=false},su6ar.i6ar)
nu8a6.MouseButton1Click:Connect(function() ifta7_i5tiyarat(su6ar.username,su6ar) end)
qu9_astur()
end
local function sawwi_sa6r(ism_mustakhdim,nass,ruqm,waqt_insha,wasa2i6,hamsa)
local i6ar,kalam,jism=sawwi_9aff(true)
local _5atm=os.date("%H:%M",waqt_insha and math.floor(waqt_insha/1000) or os.time())
local ma3roo9=wasa2i6 and (wasa2i6.kind=="image" and "[صورة]" or "[صوتية]") or nass
return {kind="msg",whisper=hamsa,username=ism_mustakhdim,text=nass,media=wasa2i6,waqt=_5atm,i6ar=i6ar,kalam=kalam,jism=jism,id=ruqm,man_shaf={},tarteeb_man_shaf={},nass_9afi="[".._5atm.."] "..ism_3ar9(ism_mustakhdim)..": "..ma3roo9}
end
local function nabbih(ruqm,samit)
if samit then
if ma6wi and ruqm then table.insert(mashhood_mu2ajjal,ruqm) end
return
end
if i3dadat.sound then pcall(function() ranna:Play() end) end
if ma6wi then
ghair_maqroo+=1
jaddid_3addad()
if ruqm then table.insert(mashhood_mu2ajjal,ruqm) end
else
ilmis()
if ruqm then irsil({type="seen",messageId=ruqm,username=ana.Name}) end
end
end
local function a9if_risala(ism_mustakhdim,nass,ruqm,waqt_insha,samit,wasa2i6)
if ruqm then
if mu3alaja[ruqm] then return end
mu3alaja[ruqm]=true
end
yaktuboon[ism_mustakhdim]=nil
if maktoom(ism_mustakhdim) then return end
wasa2i6=type(wasa2i6)=="table" and type(wasa2i6.src)=="string" and wasa2i6 or nil
if not samit then fuqa3a(ism_mustakhdim,wasa2i6 and (wasa2i6.kind=="image" and "صورة" or "صوتية") or nass) end
local su6ar=sawwi_sa6r(ism_mustakhdim,nass,ruqm,waqt_insha,wasa2i6,nil)
iktub_risala(su6ar)
local li=ism_mustakhdim:lower()==ana.Name:lower()
zayyin(su6ar,ism_mustakhdim,li)
ilza8_asfal(li and not samit)
if not li then nabbih(ruqm,samit) end
end
local function a9if_5a9(min,ila,nass,ruqm,waqt_insha,wasa2i6)
if ruqm then
if mu3alaja[ruqm] then return end
mu3alaja[ruqm]=true
end
local _9adir=type(min)=="string" and min:lower()==ana.Name:lower()
local _6araf=_9adir and ila or min
if not _9adir and maktoom(min) then return end
wasa2i6=type(wasa2i6)=="table" and type(wasa2i6.src)=="string" and wasa2i6 or nil
local su6ar=sawwi_sa6r(_6araf,nass,ruqm,waqt_insha,wasa2i6,_9adir and "out" or "in")
iktub_risala(su6ar)
zayyin(su6ar,_6araf,_9adir)
ilza8_asfal(_9adir)
fuqa3a(min,wasa2i6 and (wasa2i6.kind=="image" and "صورة" or "صوتية") or nass)
if not _9adir then
yaktuboon[min]=nil
nabbih(ruqm,false)
end
end
local function ihthif_sa6r(ruqm)
for tamra,su6ar in ipairs(su6oor) do
if su6ar.id==ruqm then
kubba.awqif_9out()
risa2ili[ruqm]=nil
su6ar.i6ar:Destroy()
table.remove(su6oor,tamra)
return
end
end
end
local function jaddid_kitaba(nu8a6)
local asma2={}
for ism in pairs(yaktuboon) do
if not maktoom(ism) then table.insert(asma2,ism_3ar9(tostring(ism))) end
end
local ta7miya=string.rep(".",nu8a6 or 1)
kalam_kitaba.TextColor3=#asma2==0 and alwan.bahit or alwan.a5thar
if #asma2==0 then kalam_kitaba.Text=kalam_mutta9ileen
elseif #asma2==1 then kalam_kitaba.Text=asma2[1].." يكتب"..ta7miya
elseif #asma2==2 then kalam_kitaba.Text=asma2[1].." و"..asma2[2].." يكتبان"..ta7miya
else kalam_kitaba.Text="عدة أشخاص يكتبون"..ta7miya end
end
task.spawn(function()
local numi=0
while shaghal do
task.wait(0.45)
numi=numi%3+1
local al2an=tick()
for fasulya,teen in pairs(yaktuboon) do if al2an-teen>6 then yaktuboon[fasulya]=nil end end
jaddid_kitaba(numi)
end
end)
local function _7alat_ittisal(_7ala)
local lawn=_7ala=="connected" and alwan.a5thar or _7ala=="offline" and alwan.a7mar or alwan.burtuqali
_5idmat_7araka:Create(nuqtat_7ala,TweenInfo.new(0.25),{BackgroundColor3=lawn}):Play()
if hadaf_5a9 and _7ala=="connected" then _5anat_kitaba.PlaceholderText="خاص إلى "..ism_3ar9(hadaf_5a9).."..."
else _5anat_kitaba.PlaceholderText=_7ala=="connected" and "اكتب رسالة..." or "غير متصل..." end
end
local function ishara_kitaba(ba6ee5)
if ba6ee5==irsalat_kitaba then return end
irsalat_kitaba=ba6ee5
irsil({type="typing",username=ana.Name,typing=ba6ee5})
end
urbu6(_5anat_kitaba:GetPropertyChangedSignal("Text"),function()
ramz_kitaba+=1
if _5anat_kitaba.Text~="" and not hadaf_5a9 then
local ramzi=ramz_kitaba
if tick()-a5ir_ishara_kitaba>2 then
a5ir_ishara_kitaba=tick()
irsil({type="typing",username=ana.Name,typing=true})
end
irsalat_kitaba=true
task.delay(3,function() if ramzi==ramz_kitaba then ishara_kitaba(false) end end)
else
ishara_kitaba(false)
end
end)
local function irsil_kalam()
local nass=_5anat_kitaba.Text:match("^%s*(.-)%s*$")
_5anat_kitaba.Text=""
ramz_kitaba+=1
ishara_kitaba(false)
if nass=="" then return end
local _9inf=kubba._9inf_rabi6(nass)
if _9inf then kubba.irsil_wasa2i6(_9inf,nass) return end
nass=kubba.qa99(nass,a8sa_6oul)
local _9agheer=nass:lower()
if _9agheer=="/clear" then
if rutbati=="owner" then ims7_su6oor() else a9if_i3lam("تنقية الشات للمالك فقط","#de5e56") end
return
end
if _9agheer=="/copy" then insa5_kull() return end
if _9agheer=="/help" and rutbati=="member" then ifta7_ta3leemat() return end
local amr,muda5al=nass:match("^/(%a+)%s*(.*)$")
if amr=="mute" or amr=="unmute" then
if rutbati~="owner" then a9if_i3lam("أدوات الكتم للمالك فقط","#de5e56") return end
if muda5al=="" then a9if_i3lam("اكتب اسم اللاعب بعد الأمر") return end
local hadaf=ikmil_ism(muda5al)
if hadaf:lower()==ana.Name:lower() then a9if_i3lam("لا يمكنك كتم نفسك") return end
if darajat_ism(hadaf)=="owner" then a9if_i3lam("لا يمكن تطبيق هذا الأمر على هذا المستخدم","#de5e56") return end
iktum(hadaf,amr=="mute" and true or nil)
a9if_i3lam((amr=="mute" and "تم كتم " or "تم إلغاء كتم ")..ism_3ar9(hadaf))
return
end
if amr=="w" or amr=="whisper" then
local ism,jism=muda5al:match("^(%S+)%s+(.+)$")
if not ism then
if muda5al~="" then _7added_5a9(ikmil_ism(muda5al))
else a9if_i3lam("الاستخدام: /w اسم الرسالة") end
return
end
if not mutta9il then a9if_i3lam("غير متصل حاليًا، لم يتم إرسال الرسالة","#de5e56") return end
a5ir_irsal=tick()
irsil({type="whisper",username=ana.Name,target=ikmil_ism(ism),message=jism})
return
end
if not mutta9il then a9if_i3lam("غير متصل حاليًا، لم يتم إرسال الرسالة","#de5e56") return end
if tick()-a5ir_irsal<0.25 then return end
a5ir_irsal=tick()
if hadaf_5a9 and nass:sub(1,1)~="/" then
local hadaf=ikmil_ism(hadaf_5a9)
if hadaf:lower()==ana.Name:lower() then a9if_i3lam("ما تگدر تراسل نفسك","#de5e56") return end
local naja7=irsil({type="whisper",username=ana.Name,target=hadaf,message=nass})
if not naja7 then a9if_i3lam("تعذر إرسال الخاص، تحقق من الاتصال","#de5e56") end
else
irsil({type="message",username=ana.Name,message=nass})
end
end
urbu6(_5anat_kitaba.FocusLost,function(in8ara_enter)
if in8ara_enter then irsil_kalam() end
ilmis()
end)
urbu6(_5anat_kitaba.Focused,ilmis)
urbu6(zr_irsal.MouseButton1Click,irsil_kalam)
urbu6(zr_irfa8.MouseButton1Click,function() kubba.irfa8() end)
urbu6(zr_ilgha2_5a9.MouseButton1Click,function() _7added_5a9(nil) end)
urbu6(zr_ikhfa2.MouseButton1Click,function() i6wi_lo7a(true) end)
urbu6(zr_qa2ima.MouseButton1Click,ifta7_qa2ima)
urbu6(zr_mutta9ileen.MouseButton1Click,ifta7_mutta9ileen)
urbu6(zr_mu6awir.MouseButton1Click,ifta7_mu6awir)
urbu6(zr_features.MouseButton1Click,ifta7_features)
urbu6(zr_9oura.MouseButton1Click,function() kubba._3addil_9oura() end)
urbu6(zr_9agheer.MouseButton1Click,function()
if tick()-waqt_tark<0.2 then return end
i6wi_lo7a(false)
end)
urbu6(zr_qiyas.MouseButton1Click,function()
i3dadat.large=not i3dadat.large
iktub_malaf(malaf_i3dadat,i3dadat)
local simich=_7ajm_7ali()
local seen_x,seen_y=_7add_mawqi3(lo7a.Position.X.Offset,lo7a.Position.Y.Offset,simich.X,simich.Y)
_5idmat_7araka:Create(lo7a,TweenInfo.new(0.2),{Size=UDim2.fromOffset(simich.X,simich.Y),Position=UDim2.fromOffset(seen_x,seen_y)}):Play()
task.delay(0.25,function()
if shaghal then
i7fath_mawdi3(lo7a)
ilza8_asfal(false)
end
end)
ilmis()
end)
urbu6(zr_9out.MouseButton1Click,function()
i3dadat.sound=not i3dadat.sound
kubba.ayqona(zr_9out,i3dadat.sound and "_9out" or "_9amit")
iktub_malaf(malaf_i3dadat,i3dadat)
ilmis()
end)
urbu6(zr_musiqa.MouseButton1Click,function()
musiqa_sha3ala=not musiqa_sha3ala
kubba.ayqona(zr_musiqa,musiqa_sha3ala and "nagham2" or "nagham")
if musiqa_sha3ala then
if pcall(function() musiqa:Play() end) then tanbeeh("تم تشغيل الموسيقى",alwan.a5thar)
else musiqa_sha3ala=false kubba.ayqona(zr_musiqa,"nagham") tanbeeh("تعذّر تشغيل الموسيقى",alwan.a7mar) end
else
pcall(function() musiqa:Pause() end)
tanbeeh("تم إيقاف الموسيقى",Color3.fromRGB(120,160,220))
end
ilmis()
end)
do
local mufathaleen=iqra2_malaf(malaf_mufathala,{})
local _7alati="متصل"
local function a7mar_a5thar(rumman,tadarruj,bata2) return Color3.fromRGB(rumman,tadarruj,bata2) end
local thimat={
black={lo7a=a7mar_a5thar(0,0,0),ra2s=a7mar_a5thar(5,5,5),janib=a7mar_a5thar(0,0,0),kitaba=a7mar_a5thar(8,8,8),bariz=a7mar_a5thar(22,22,22),a5thar=a7mar_a5thar(86,190,125),bahit=a7mar_a5thar(175,175,175),_7afa=a7mar_a5thar(58,62,70),scroll=a7mar_a5thar(86,190,125)},
a7mar={lo7a=a7mar_a5thar(15,5,7),ra2s=a7mar_a5thar(45,9,13),janib=a7mar_a5thar(24,5,8),kitaba=a7mar_a5thar(28,9,12),bariz=a7mar_a5thar(115,24,34),a5thar=a7mar_a5thar(245,105,105),bahit=a7mar_a5thar(205,165,165),_7afa=a7mar_a5thar(105,45,52),scroll=a7mar_a5thar(225,85,95)},
blue={lo7a=a7mar_a5thar(5,9,18),ra2s=a7mar_a5thar(8,24,48),janib=a7mar_a5thar(4,13,28),kitaba=a7mar_a5thar(8,18,34),bariz=a7mar_a5thar(20,65,115),a5thar=a7mar_a5thar(100,175,255),bahit=a7mar_a5thar(165,190,220),_7afa=a7mar_a5thar(45,80,125),scroll=a7mar_a5thar(95,165,245)},
purple={lo7a=a7mar_a5thar(12,7,18),ra2s=a7mar_a5thar(30,14,45),janib=a7mar_a5thar(16,8,26),kitaba=a7mar_a5thar(22,12,32),bariz=a7mar_a5thar(75,35,105),a5thar=a7mar_a5thar(190,135,245),bahit=a7mar_a5thar(190,170,205),_7afa=a7mar_a5thar(85,55,110),scroll=a7mar_a5thar(175,120,230)},
a5thar={lo7a=a7mar_a5thar(5,13,8),ra2s=a7mar_a5thar(8,32,18),janib=a7mar_a5thar(4,20,11),kitaba=a7mar_a5thar(8,25,14),bariz=a7mar_a5thar(18,75,40),a5thar=a7mar_a5thar(90,210,135),bahit=a7mar_a5thar(165,205,180),_7afa=a7mar_a5thar(45,95,62),scroll=a7mar_a5thar(90,200,130)},
xmas_classic={lo7a=a7mar_a5thar(13,29,22),ra2s=a7mar_a5thar(22,48,35),janib=a7mar_a5thar(17,39,29),kitaba=a7mar_a5thar(20,42,32),bariz=a7mar_a5thar(165,35,48),a5thar=a7mar_a5thar(100,210,135),bahit=a7mar_a5thar(225,215,185),_7afa=a7mar_a5thar(205,165,75),scroll=a7mar_a5thar(190,45,55),nass=a7mar_a5thar(255,248,230),lights={a7mar_a5thar(220,45,55),a7mar_a5thar(65,190,105),a7mar_a5thar(245,200,80)},festive=true},
xmas_frozen={lo7a=a7mar_a5thar(12,27,43),ra2s=a7mar_a5thar(20,49,73),janib=a7mar_a5thar(15,38,60),kitaba=a7mar_a5thar(19,45,68),bariz=a7mar_a5thar(75,155,205),a5thar=a7mar_a5thar(155,220,255),bahit=a7mar_a5thar(205,230,245),_7afa=a7mar_a5thar(165,215,240),scroll=a7mar_a5thar(120,195,235),nass=a7mar_a5thar(245,252,255),lights={a7mar_a5thar(145,215,255),a7mar_a5thar(245,250,255),a7mar_a5thar(110,175,225)},festive=true},
xmas_royal={lo7a=a7mar_a5thar(27,16,43),ra2s=a7mar_a5thar(48,27,70),janib=a7mar_a5thar(35,20,54),kitaba=a7mar_a5thar(42,25,62),bariz=a7mar_a5thar(120,75,165),a5thar=a7mar_a5thar(220,185,255),bahit=a7mar_a5thar(225,210,240),_7afa=a7mar_a5thar(215,175,85),scroll=a7mar_a5thar(185,135,225),nass=a7mar_a5thar(255,248,255),lights={a7mar_a5thar(190,125,235),a7mar_a5thar(245,205,105),a7mar_a5thar(225,225,245)},festive=true}
}
local function _6abbi8_thim(ism,hadi)
local qi6a3=thimat[ism] or thimat.black
i3dadat.theme=thimat[ism] and ism or "black"
alwan.lo7a=qi6a3.lo7a alwan.ra2s=qi6a3.ra2s alwan.kitaba=qi6a3.kitaba alwan.bariz=qi6a3.bariz alwan.a5thar=qi6a3.a5thar alwan.bahit=qi6a3.bahit alwan.janib=qi6a3.janib alwan._7afa=qi6a3._7afa
alwan.nass=qi6a3.nass or a7mar_a5thar(250,250,250)
lo7a.BackgroundColor3=qi6a3.lo7a
ra2s_wajiha.BackgroundColor3=qi6a3.ra2s
shari6_janibi.BackgroundColor3=qi6a3.janib
_5anat_kitaba.BackgroundColor3=qi6a3.kitaba
zr_irsal.BackgroundColor3=qi6a3.bariz
zr_irfa8.BackgroundColor3=qi6a3.kitaba
zr_ilgha2_5a9.BackgroundColor3=qi6a3.kitaba
ma7a6_tamreer.ScrollBarImageColor3=qi6a3.scroll
for semach,kaen in ipairs(lo7a:GetDescendants()) do
if kaen:IsA("UIStroke") and not kaen:FindFirstAncestor("Ayqona") and not kaen:FindFirstAncestor("Malaf") and not kaen:FindFirstAncestor("I6ar") then
kaen.Color=qi6a3._7afa
if qi6a3.festive then kaen.Thickness=1.5 end
end
if kaen:IsA("TextLabel") and kaen.Name~="Harf" and not kaen:FindFirstAncestor("Malaf") and not kaen:IsDescendantOf(ra2s_wajiha) then
    kaen.TextColor3=alwan.nass
end
if kaen:IsA("TextBox") then kaen.TextColor3=alwan.nass kaen.PlaceholderColor3=qi6a3.bahit end
end

-- Keep the premium header title bright when themes are changed.
if headerTitle and headerTitle.Parent then
    headerTitle.TextColor3=julianLight
    headerTitle.TextStrokeColor3=julianDark
    headerTitle.TextStrokeTransparency=0.55
    headerTitle.Font=Enum.Font.GothamBlack
    headerTitle.ZIndex=ra2s_wajiha.ZIndex+5
end

-- High-contrast sidebar controls: visible gold/purple buttons and icons.
shari6_janibi.BackgroundColor3=Color3.fromRGB(10,9,14)
shari6_janibi.BackgroundTransparency=0.08
for _,zr in ipairs(shari6_janibi:GetChildren()) do
    if zr:IsA("TextButton") then
        zr.Visible=true
        zr.Active=true
        zr.AutoButtonColor=false
        zr.BackgroundColor3=Color3.fromRGB(31,24,42)
        zr.BackgroundTransparency=0.04
        zr.ZIndex=5
        local st=zr:FindFirstChildOfClass("UIStroke")
        if st then
            st.Color=Color3.fromRGB(177,119,255)
            st.Thickness=1.7
            st.Transparency=0.05
        end
        local icon=zr:FindFirstChild("Ayqona")
        if icon then
            icon.Visible=true
            icon.ZIndex=zr.ZIndex+1
            for _,piece in ipairs(icon:GetDescendants()) do
                if piece:IsA("GuiObject") then
                    piece.Visible=true
                    piece.ZIndex=zr.ZIndex+2
                    if piece:IsA("Frame") then
                        piece.BackgroundColor3=Color3.fromRGB(244,207,120)
                        piece.BackgroundTransparency=0
                    end
                elseif piece:IsA("UIStroke") then
                    piece.Color=Color3.fromRGB(244,207,120)
                    piece.Transparency=0
                end
            end
        end
    end
end

-- Restore clear contrast for the message input and the bottom action buttons.
_9aff_kitaba.BackgroundTransparency=0
_5anat_kitaba.BackgroundColor3=Color3.fromRGB(12,11,15)
_5anat_kitaba.TextColor3=Color3.fromRGB(255,248,230)
_5anat_kitaba.PlaceholderColor3=Color3.fromRGB(185,177,165)
local inputStroke=_5anat_kitaba:FindFirstChildOfClass("UIStroke")
if inputStroke then
    inputStroke.Color=Color3.fromRGB(196,151,70)
    inputStroke.Thickness=1.5
    inputStroke.Transparency=0.05
end
zr_irsal.Visible=true
zr_irfa8.Visible=true
zr_irsal.BackgroundColor3=Color3.fromRGB(242,207,125)
zr_irfa8.BackgroundColor3=Color3.fromRGB(35,25,49)
for _,button in ipairs({zr_irsal,zr_irfa8}) do
    button.ZIndex=6
    local st=button:FindFirstChildOfClass("UIStroke")
    if not st then st=sawwi("UIStroke",{Thickness=1.5},button) end
    st.Color=Color3.fromRGB(224,180,91)
    st.Transparency=0.05
    st.Thickness=1.5
    local icon=button:FindFirstChild("Ayqona")
    if icon then
        icon.Visible=true
        icon.ZIndex=button.ZIndex+1
        for _,piece in ipairs(icon:GetDescendants()) do
            if piece:IsA("GuiObject") then
                piece.Visible=true
                piece.ZIndex=button.ZIndex+2
                if piece:IsA("Frame") then
                    piece.BackgroundColor3=Color3.fromRGB(255,224,153)
                    piece.BackgroundTransparency=0
                end
            elseif piece:IsA("UIStroke") then
                piece.Color=Color3.fromRGB(255,224,153)
                piece.Transparency=0
            end
        end
    end
end
zr_ilgha2_5a9.Visible=false

for tamra,misbah in ipairs(ad2a2) do
local alwan_thim=qi6a3.lights or alwan_ad2a2
misbah.BackgroundColor3=alwan_thim[(tamra-1)%#alwan_thim+1]
end
for semach,zr in ipairs(shari6_janibi:GetChildren()) do
if zr:IsA("TextButton") then zr.BackgroundColor3=qi6a3.janib end
end
sa3a.TextColor3=qi6a3.bahit
lafitat_3eed.TextColor3=a7mar_a5thar(235,205,125)
kalam_kitaba.TextColor3=qi6a3.bahit
iktub_malaf(malaf_i3dadat,i3dadat)
if not hadi then tanbeeh("تم تغيير الثيم وحفظه",qi6a3.a5thar) end
end
_6abbi8_thim(i3dadat.theme,true)
urbu6(zr_thim.MouseButton1Click,function()
local _3ana9ir={}
for semach,teen in ipairs({{"black","أسود",a7mar_a5thar(40,40,40)},{"a7mar","أحمر",a7mar_a5thar(220,60,70)},{"blue","أزرق",a7mar_a5thar(70,140,240)},{"purple","بنفسجي",a7mar_a5thar(160,90,220)},{"a5thar","أخضر",a7mar_a5thar(70,190,115)},{"xmas_classic","Classic Christmas",a7mar_a5thar(215,170,75)},{"xmas_frozen","Frozen Christmas",a7mar_a5thar(155,215,250)},{"xmas_royal","Royal Christmas",a7mar_a5thar(190,150,235)}}) do
table.insert(_3ana9ir,{text=teen[2],bu8a3a=teen[3],dalla=function() _6abbi8_thim(teen[1]) end})
end
table.insert(_3ana9ir,{text="تشغيل الثلوج",dalla=function() shaghghil_thalj(true) tanbeeh("تم تشغيل الثلوج",alwan.a5thar) end})
table.insert(_3ana9ir,{text="إيقاف الثلوج",dalla=function() shaghghil_thalj(false) tanbeeh("تم إيقاف الثلوج",alwan.bahit) end})
table.insert(_3ana9ir,{text="إعادة ضبط الواجهة",dalla=function()
i3dadat.large=false
i3dadat.sound=true
i3dadat.x=8
i3dadat.y=60
kubba.ayqona(zr_9out,"_9out")
local simich=_7ajm_7ali()
lo7a.Size=UDim2.fromOffset(simich.X,simich.Y)
lo7a.Position=UDim2.fromOffset(8,60)
_6abbi8_thim("black",true)
shaghghil_thalj(false)
tanbeeh("تمت إعادة ضبط إعدادات الواجهة",alwan.a5thar)
end})
qa2imat_nafitha("ثيمات JULIAN CHAT",_3ana9ir)
end)
urbu6(zr_milafi.MouseButton1Click,function()
qa2imat_nafitha("ملفي الشخصي",{
{text="تعديل النبذة",dalla=kubba._3addil_nabtha},
{text="تغيير الصورة",dalla=kubba._3addil_9oura},
{text="عرض الملف الشخصي",dalla=function() kubba.ifta7_milaf(ana.Name) end},
{text="البحث بالرسائل",dalla=ib7ath},
{text="الرسائل المثبتة",dalla=function()
local astur={}
for semach,bamya in ipairs(kubba.muthabbata or {}) do table.insert(astur,ism_3ar9(bamya.username or "?")..": "..(bamya.message or "")) end
kalam_nafitha("الرسائل المثبتة",#astur>0 and table.concat(astur,"\n\n") or "لا توجد رسائل مثبتة.")
end}
})
end)
urbu6(zr_7ala.MouseButton1Click,function()
local _3ana9ir={}
for semach,simich in ipairs({{"متصل",alwan.a5thar},{"مشغول",alwan.burtuqali},{"غير ظاهر",a7mar_a5thar(130,130,140)}}) do
table.insert(_3ana9ir,{text=simich[1],bu8a3a=simich[2],dalla=function()
_7alati=simich[1]
local _7amil=kubba.ayqona(zr_7ala,"_7ala")
_7amil.Lawn.BackgroundColor3=simich[2]
irsil({type="status",status=_7alati})
a9if_i3lam("حالتك: ".._7alati,rumz_lawn(simich[2]))
end})
end
qa2imat_nafitha("حالتك",_3ana9ir)
end)
urbu6(zr_as7ab.MouseButton1Click,function()
local _3ana9ir={}
for ism_mustakhdim,_3adad in pairs(mutta9ileen) do
if _3adad>0 and ism_mustakhdim~=ana.Name then
local mufathal=mufathaleen[ism_mustakhdim]==true
table.insert(_3ana9ir,{text=kubba.ism_ma3_rutba(ism_mustakhdim),bu8a3a=mufathal and a7mar_a5thar(245,200,80) or a7mar_a5thar(80,80,85),dalla=function()
mufathaleen[ism_mustakhdim]=(not mufathal) or nil
iktub_malaf(malaf_mufathala,mufathaleen)
a9if_i3lam((mufathal and "أُزيل من" or "أُضيف إلى").." المفضلة: "..ism_3ar9(ism_mustakhdim),"#56be7d")
end})
end
end
qa2imat_nafitha("المفضلة - اضغط على لاعب",_3ana9ir,"لا يوجد لاعبون متصلون حاليًا")
end)
urbu6(zr_tafa3ul.MouseButton1Click,function()
local _3ana9ir={}
for semach,kilma in ipairs({"هههههه","أحسنت","رائع","أعجبتني","كلامك صحيح","لا والله","تمام","أين أنت"}) do
table.insert(_3ana9ir,{text=kilma,dalla=function() _5anat_kitaba.Text=_5anat_kitaba.Text..kilma _5anat_kitaba:CaptureFocus() end})
end
qa2imat_nafitha("اختار تفاعل لإضافته للرسالة",_3ana9ir)
end)
end
for semach,kaen in ipairs({lo7a,ma7a6_tamreer,ra2s_wajiha,_9aff_kitaba}) do
urbu6(kaen.InputBegan,function(lamsa)
if lamsa.UserInputType==Enum.UserInputType.MouseButton1 or lamsa.UserInputType==Enum.UserInputType.Touch or lamsa.UserInputType==Enum.UserInputType.MouseMovement then ilmis() end
end)
end
do
local function iqra2_ramz(malaf)
if isfile and readfile then
local ok_f,exists=pcall(isfile,malaf)
if ok_f and exists then
local naja7,mu7tawa=pcall(readfile,malaf)
if naja7 and type(mu7tawa)=="string" then
local nathif=mu7tawa:gsub("%s+","")
if nathif~="" then return nathif end
end
end
end
return nil
end
local function mufta7_jihaz()
local mufta7=iqra2_ramz("ChatKey.txt")
if not mufta7 then
mufta7=_5idmat_web:GenerateGUID(false).._5idmat_web:GenerateGUID(false)
if writefile then pcall(writefile,"ChatKey.txt",mufta7) end
end
return mufta7
end
local mufta7=mufta7_jihaz()
function kubba.sajjil()
irsil({type="hello",username=ana.Name,displayName=ana.DisplayName,userId=ana.UserId,scope=kubba.ni6aq_al7aki,room=game.JobId~="" and kubba.bu9ma(game.JobId) or "",key=mufta7,token=iqra2_ramz("OwnerToken.txt"),adminToken=iqra2_ramz("Admintoken.txt") or kubba.ramz_adman})
irsil({type="profile_get",target=ana.Name})
end
end
local itta9il
local function i3ada_ittisal()
if not shaghal or ana_ma7thor then return end
task.delay(intithar_ittisal,itta9il)
intithar_ittisal=math.min(intithar_ittisal*2,a8sa_i3ada)
end
local function _3aqib(namat,sabab)
if yu3aqab then return end
yu3aqab=true
ana_ma7thor=true
pcall(function() if _5a6_ittisal then _5a6_ittisal:Close() end end)
pcall(function()
kubba.awqif_9out()
kubba.sakkir_aghani()
sakkir_nafitha()
lo7a.Visible=false
zr_9agheer.Visible=false
end)
task.spawn(function()
task.wait(0.1)
if namat=="ban" then mashhad_7a9r(sabab)
elseif namat=="kick" then mashhad_6ard(sabab)
else u6rud_7alan(sabab) end
end)
end
local akh6a2={not_owner="هذا الإجراء للمالك فقط",not_allowed="ليس لديك صلاحية لاستخدام هذا الأمر",links_not_allowed="إرسال الروابط بالنص غير مسموح",rate_limited="رسائلك كثيرة، انتظر قليلًا",no_username="لم يتم تسجيل اسمك بعد"}
local mu3alijeen={}
local function thabbit_rutbati(darajat,martaba)
rutbati=(darajat=="owner" or darajat=="admin") and darajat or "member"
anta_malik=rutbati=="owner"
kubba.martabati=rutbati=="admin" and tonumber(martaba) or 0
kubba.ta3allam(ana.Name,rutbati,martaba)
end
mu3alijeen.announcement=function(maktub)
local nass=tostring(maktub.message or "")
if nass~="" then i3lan(nass) end
end
mu3alijeen.ping=function(maktub) irsil({type="pong",t=maktub.t}) end
mu3alijeen.auth_fail=function()
thabbit_rutbati("member")
jaddid_kull()
end
mu3alijeen.role=function(maktub)
thabbit_rutbati(maktub.role,maktub.rank)
jaddid_kull()
end
mu3alijeen.role_update=function(maktub)
if not maktub.username then return end
kubba.ta3allam(maktub.username,maktub.role,maktub.rank)
if maktub.username:lower()==ana.Name:lower() then
thabbit_rutbati(maktub.role,maktub.rank)
a9if_i3lam(rutbati=="admin" and ("تم تعيينك أدمن رتبة "..kubba.martabati) or "تم تحديث رتبتك","#e2a546")
end
jaddid_kull()
end
mu3alijeen.admin_token=function(maktub)
if type(maktub.token)~="string" then return end
kubba.ramz_adman=maktub.token
if writefile and pcall(writefile,"Admintoken.txt",maktub.token) then a9if_i3lam("تم حفظ ملف الأدمن Admintoken.txt في جهازك، لا ترسله لأحد","#56be7d")
else a9if_i3lam("المشغل لا يدعم حفظ ملف الأدمن","#de5e56") end
end
mu3alijeen.system=function(maktub)
a9if_i3lam(tostring(maktub.message or ""))
kubba.tanbeeh_aghani(tostring(maktub.message or ""))
end
mu3alijeen.presence=function(maktub)
mutta9ileen={}
for semach,ism in ipairs(maktub.users or {}) do mutta9ileen[ism]=(mutta9ileen[ism] or 0)+1 end
darajat_nas={}
kubba.maratib={}
kubba.thabbit_malik()
if maktub.vips then
kubba.vip_nas,kubba.i6arat={},{}
for ism in pairs(maktub.vips) do kubba.ta3allam_shakl(ism,true) end
for ism,i6ar in pairs(maktub.frames or {}) do kubba.ta3allam_shakl(ism,nil,i6ar) end
end
for fasulya,ba6ee5 in pairs(maktub.roles or {}) do kubba.ta3allam(fasulya,ba6ee5,(maktub.ranks or {})[fasulya]) end
for fasulya,ba6ee5 in pairs(maktub.avatars or {}) do kubba.ta3allam(fasulya,nil,nil,ba6ee5) end
for semach,su6ar in ipairs(su6oor) do
if su6ar.wajh then kubba.lawwin_wajh(su6ar.wajh,su6ar.username) end
end
if rutbati~="member" then kubba.ta3allam(ana.Name,rutbati,kubba.martabati) end
jaddid_3adad_nas()
jaddid_kull()
end
mu3alijeen.join=function(maktub)
if not maktub.username then return end
kubba.ta3allam(maktub.username,maktub.role,maktub.rank,maktub.avatar)
kubba.ta3allam_shakl(maktub.username,maktub.vip,maktub.frame)
local _8abl=mutta9ileen[maktub.username] or 0
mutta9ileen[maktub.username]=_8abl+1
jaddid_3adad_nas()
if _8abl==0 and maktub.username~=ana.Name and not maktoom(maktub.username) then a9if_i3lam(kubba.ism_ma3_rutba(maktub.username).." دخل الشات","#56be7d") end
end
mu3alijeen.leave=function(maktub)
if not maktub.username then return end
local _8abl=mutta9ileen[maktub.username] or 0
mutta9ileen[maktub.username]=_8abl>1 and _8abl-1 or nil
yaktuboon[maktub.username]=nil
jaddid_3adad_nas()
if _8abl<=1 and maktub.username:lower()~=ana.Name:lower() and not maktoom(maktub.username) then
local mutabaqqi=0
for semach,_3adad in pairs(mutta9ileen) do if _3adad>0 then mutabaqqi+=1 end end
a9if_i3lam("انقطع اتصال "..ism_3ar9(maktub.username).." - المتبقون: "..mutabaqqi,"#c9776f")
end
end
mu3alijeen.profile=function(maktub)
if type(maktub.username)~="string" then return end
local _9agheer=maktub.username:lower()
local _9oura_shaks,nabtha=tostring(maktub.avatar or ""),tostring(maktub.bio or "")
kubba.ta3allam(maktub.username,nil,nil,_9oura_shaks)
kubba.ta3allam_shakl(maktub.username,maktub.vip,maktub.frame)
kubba.nabathat[_9agheer]=nabtha
if _9agheer==ana.Name:lower() then kubba.milafi={avatar=_9oura_shaks,bio=nabtha} end
kubba.a3id_lawn(maktub.username)
if kubba.muntathar==_9agheer and maktub.open then
kubba.muntathar=nil
kubba.a3ri9_bi6a8a(maktub.username,_9oura_shaks,nabtha)
end
end
mu3alijeen.delete=function(maktub) ihthif_sa6r(maktub.id) end
mu3alijeen.whisper=function(maktub)
if type(maktub.from)=="string" and type(maktub.to)=="string" and type(maktub.message)=="string" then
if maktub.from:lower()==ana.Name:lower() or maktub.to:lower()==ana.Name:lower() then
 a9if_5a9(maktub.from,maktub.to,maktub.message,maktub.id,maktub.created_at,maktub.media)
end
end
end
mu3alijeen.history=function(maktub)
for semach,mismar in ipairs(maktub.messages or {}) do
if mismar.id and mismar.username and mismar.message then
kubba.ta3allam(mismar.username,mismar.role,mismar.rank,mismar.avatar)
kubba.ta3allam_shakl(mismar.username,mismar.vip,mismar.frame)
a9if_risala(mismar.username,mismar.message,mismar.id,mismar.created_at,true,mismar.media)
end
end
end
mu3alijeen.typing=function(maktub)
if maktub.username and maktub.username~=ana.Name then yaktuboon[maktub.username]=maktub.typing and tick() or nil end
end
mu3alijeen.seen=function(maktub)
if maktub.messageId and maktub.username and maktub.username:lower()~=ana.Name:lower() then
local su6ar=risa2ili[maktub.messageId]
if su6ar and not su6ar.man_shaf[maktub.username] then
su6ar.man_shaf[maktub.username]=true
table.insert(su6ar.tarteeb_man_shaf,maktub.username)
jaddid_mashhood(su6ar)
end
end
end
mu3alijeen.pinned_update=function(maktub)
kubba.muthabbata=type(maktub.pinned)=="table" and maktub.pinned or {}
if #kubba.muthabbata>0 then a9if_i3lam("توجد رسالة مثبتة في الشات","#e2a546") end
end
mu3alijeen.message=function(maktub)
if maktub.id and maktub.username and maktub.message then
kubba.ta3allam(maktub.username,maktub.role,maktub.rank,maktub.avatar)
kubba.ta3allam_shakl(maktub.username,maktub.vip,maktub.frame)
a9if_risala(maktub.username,maktub.message,maktub.id,maktub.created_at,false,maktub.media)
end
end
function kubba.jahhiz_aghani()
local dahabi=Color3.fromRGB(242,193,78)
local azraq=Color3.fromRGB(40,110,220)
local ghameg=Color3.fromRGB(16,16,19)
local abya9=Color3.fromRGB(245,245,245)
local ramadi=Color3.fromRGB(165,165,172)
local kalam_vip="تريد هذا؟ لازم vip ف تواصل وي المالك على التيك توك او حساباته الثانيه راح تلقاه بقسم معين في السكربت"
local aghani,bi6aqat,_9ouwar_u8niya={},{},{}
local shubbak,qaima,istimara,ba7th,sa6r_7i9a,sa6r_mushaghil,zr_waqqif,zr_9ina3a
local musawada,matloub,yishtaghil,matabaqqi=nil,nil,nil,nil
local yursal,mawqoof,wi9lat=false,false,false
local ursum,ursum_istimara,waqqif_u8niya
local function na99(abu,nass,mawdi3,qiyas,_7ajm,lawn,seen_z)
return sawwi("TextLabel",{BackgroundTransparency=1,Position=mawdi3,Size=qiyas,Font=Enum.Font.Gotham,Text=nass,TextSize=_7ajm,TextColor3=lawn or abya9,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=seen_z or 2},abu)
end
local function kabsa(abu,nass,mawdi3,qiyas,dalla,lawn)
local bata2=sawwi("TextButton",{BackgroundColor3=lawn or Color3.fromRGB(30,30,35),BorderSizePixel=0,Position=mawdi3,Size=qiyas,Font=Enum.Font.GothamMedium,Text=nass,TextSize=11,TextColor3=abya9,ZIndex=3},abu)
zawaya(bata2,6)
if dalla then bata2.MouseButton1Click:Connect(dalla) end
return bata2
end
function kubba.qi6a_i6ar(abu,seen_x,seen_y,_3ar9,irtifa3,dawaran,lawn,_7add,dayra)
local qi6a3=sawwi("Frame",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(seen_x,seen_y),Size=UDim2.fromScale(_3ar9,irtifa3),Rotation=dawaran,BackgroundColor3=lawn,BorderSizePixel=0,ZIndex=abu.ZIndex},abu)
if dayra then sawwi("UICorner",{CornerRadius=UDim.new(dayra,0)},qi6a3) end
if _7add then sawwi("UIStroke",{Color=_7add,Thickness=1},qi6a3) end
return qi6a3
end
local function risha(abu,zawiya,bu3d,_6oul,_3ur9,mail)
local q=math.rad(zawiya)
local seen_x,seen_y=0.5+math.cos(q)*bu3d,0.5+math.sin(q)*bu3d
local ittijah=zawiya+mail
local d=math.rad(ittijah)
local jx,jy=math.cos(d),math.sin(d)
local aswad,_7affa=Color3.fromRGB(11,11,15),Color3.fromRGB(136,132,160)
local aqsam={{-0.14,0.5,0.62},{0.02,0.54,1},{0.2,0.46,0.8},{0.36,0.36,0.52},{0.49,0.24,0.27}}
local function _9aff(ziyada,lawn)
for semach,s in ipairs(aqsam) do
kubba.qi6a_i6ar(abu,seen_x+jx*_6oul*s[1],seen_y+jy*_6oul*s[1],_6oul*s[2]+ziyada,_3ur9*s[3]+ziyada,ittijah,lawn,nil,0.5)
end
end
kubba.qi6a_i6ar(abu,seen_x-jx*_6oul*0.46,seen_y-jy*_6oul*0.46,_6oul*0.24,0.022,ittijah,_7affa)
_9aff(0.024,_7affa)
_9aff(0,aswad)
kubba.qi6a_i6ar(abu,seen_x+jx*_6oul*0.02,seen_y+jy*_6oul*0.02,_6oul*0.88,0.014,ittijah,_7affa)
for semach,n in ipairs({{-0.16,1},{0.04,-1},{0.2,1}}) do
local zawiya2=ittijah+n[2]*34
local d2=math.rad(zawiya2)
kubba.qi6a_i6ar(abu,seen_x+jx*_6oul*n[1]+math.cos(d2)*_3ur9*0.27,seen_y+jy*_6oul*n[1]+math.sin(d2)*_3ur9*0.27,_3ur9*0.55,0.01,zawiya2,Color3.fromRGB(74,70,96))
end
end
function kubba.rasm_i6ar(abu,naw3,seen_z)
local _7amil=sawwi("Frame",{Name="I6ar",BackgroundTransparency=1,Size=UDim2.fromScale(1,1),ZIndex=seen_z or abu.ZIndex},abu)
local qi6a=kubba.qi6a_i6ar
if naw3=="ghurab" then
for semach,r in ipairs({{104,0.59,0.34,0.11,48},{127,0.63,0.46,0.14,57},{149,0.62,0.55,0.16,63},{173,0.59,0.45,0.13,69},{196,0.57,0.33,0.11,71},{219,0.56,0.23,0.085,74},{297,0.58,0.26,0.095,57},{321,0.61,0.44,0.135,61},{346,0.58,0.29,0.1,67},{23,0.61,0.19,0.075,72},{64,0.69,0.17,0.065,31}}) do
risha(_7amil,r[1],r[2],r[3],r[4],r[5])
end
elseif naw3=="gold" then
local _4ahab,_4ahab_ghameg=Color3.fromRGB(246,200,84),Color3.fromRGB(146,100,22)
local _7alqa=qi6a(_7amil,0.5,0.5,1.06,1.06,0,_4ahab,nil,0.5)
_7alqa.BackgroundTransparency=1
sawwi("UIStroke",{Color=_4ahab,Thickness=1.6},_7alqa)
for tamra,zawiya in ipairs({112,133,155,178,201}) do
for semach,janib in ipairs({zawiya,180-zawiya}) do
local q=math.rad(janib)
local mail=janib==zawiya and 58 or -58
qi6a(_7amil,0.5+math.cos(q)*0.62,0.5+math.sin(q)*0.62,0.27-tamra*0.022,0.11-tamra*0.008,janib+mail,tamra%2==0 and _4ahab_ghameg or _4ahab,nil,0.5)
end
end
for semach,s in ipairs({{0.33,-0.07,0.13},{0.5,-0.15,0.19},{0.67,-0.07,0.13}}) do qi6a(_7amil,s[1],s[2],s[3],s[3],45,_4ahab,_4ahab_ghameg) end
qi6a(_7amil,0.5,0.01,0.46,0.09,0,_4ahab,_4ahab_ghameg)
qi6a(_7amil,0.5,1.06,0.15,0.15,45,Color3.fromRGB(176,34,52),_4ahab)
elseif naw3=="frost" then
local thalj,ghamj=Color3.fromRGB(182,230,255),Color3.fromRGB(72,142,198)
local _7alqa=qi6a(_7amil,0.5,0.5,1.05,1.05,0,thalj,nil,0.5)
_7alqa.BackgroundTransparency=1
sawwi("UIStroke",{Color=ghamj,Thickness=1.5},_7alqa)
for semach,s in ipairs({{0.18,0.98,0.2},{0.33,1.1,0.34},{0.49,1.09,0.19},{0.64,1.12,0.42},{0.8,1.0,0.24}}) do
qi6a(_7amil,s[1],s[2],0.075,s[3],0,thalj,ghamj,0.5)
qi6a(_7amil,s[1],s[2]+s[3]*0.5,0.055,0.055,45,thalj)
end
for semach,n in ipairs({{0.92,0.1,0.44},{1.05,0.38,0.22},{0.05,0.2,0.27}}) do
for tamra=0,2 do qi6a(_7amil,n[1],n[2],n[3],0.04,tamra*60+12,thalj,nil,0.5) end
end
else
local catalog={
dragon={Color3.fromRGB(235,90,45),"🐉"},purple={Color3.fromRGB(185,95,255),"✦"},
neon={Color3.fromRGB(70,235,255),"⚡"},fire={Color3.fromRGB(255,105,35),"🔥"},
angel={Color3.fromRGB(235,235,255),"✧"},rose={Color3.fromRGB(245,105,155),"🌹"},
diamond={Color3.fromRGB(110,225,255),"💎"},royal={Color3.fromRGB(255,205,75),"♛"},
toxic={Color3.fromRGB(130,235,80),"☠"},cyber={Color3.fromRGB(65,220,210),"⌘"},
lion={Color3.fromRGB(225,170,65),"♌"},galaxy={Color3.fromRGB(160,115,255),"✦"},
sakura={Color3.fromRGB(255,160,205),"✿"},racer={Color3.fromRGB(235,65,65),"🏁"},
money={Color3.fromRGB(100,220,135),"$"},cat={Color3.fromRGB(255,175,205),"🐱"},
panda={Color3.fromRGB(235,235,235),"🐼"},space={Color3.fromRGB(120,170,255),"✧"},
shadow={Color3.fromRGB(120,115,145),"☾"},ruby={Color3.fromRGB(235,55,85),"◆"},
emerald={Color3.fromRGB(65,205,135),"✦"},sun={Color3.fromRGB(255,205,75),"☀"},
moon={Color3.fromRGB(160,175,235),"☾"},ocean={Color3.fromRGB(55,165,235),"❖"},
music={Color3.fromRGB(195,105,255),"♫"},crown={Color3.fromRGB(255,210,80),"♛"},
chain={Color3.fromRGB(175,180,195),"⛓"},storm={Color3.fromRGB(100,145,255),"ϟ"},
floral={Color3.fromRGB(255,145,185),"✿"}, samurai={Color3.fromRGB(220,75,75),"⚔"},
pixel={Color3.fromRGB(80,235,180),"▣"}, comet={Color3.fromRGB(255,165,80),"☄"}
}
local item=catalog[naw3]
if item then
local color,mark=item[1],item[2]
local ring=qi6a(_7amil,0.5,0.5,1.08,1.08,0,color,nil,0.5)
ring.BackgroundTransparency=1
sawwi("UIStroke",{Color=color,Thickness=2.2},ring)
local inner=qi6a(_7amil,0.5,0.5,0.94,0.94,0,Color3.fromRGB(15,15,20),color,0.5)
inner.BackgroundTransparency=1
for k=1,8 do
local a=math.rad((k-1)*45)
qi6a(_7amil,0.5+math.cos(a)*0.57,0.5+math.sin(a)*0.57,0.16,0.16,k*45,color,nil,0.5)
end
local badge=sawwi("TextLabel",{BackgroundTransparency=1,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromScale(0.6,0.6),Font=Enum.Font.GothamBold,Text=mark,TextScaled=true,TextColor3=color,ZIndex=(_7amil.ZIndex or 1)+2},_7amil)
end
end
return _7amil
end
function kubba.rakkib_i6ar(wajh,ism)
local qadeem=wajh:FindFirstChild("I6ar")
if qadeem then qadeem:Destroy() end
local naw3=kubba.i6arat[tostring(ism):lower()]
local bil_chat=wajh:GetAttribute("Chat")
if bil_chat then
wajh.Size=naw3 and UDim2.fromOffset(24,24) or UDim2.fromOffset(30,30)
wajh.Position=naw3 and UDim2.fromOffset(6,9) or UDim2.fromOffset(1,2)
local ab=wajh.Parent
local _7add=ab:FindFirstChild("Qiyas")
if naw3 and not _7add then _7add=sawwi("UISizeConstraint",{Name="Qiyas"},ab) end
if _7add then _7add.MinSize=Vector2.new(0,naw3 and 44 or 0) end
end
if naw3 then kubba.rasm_i6ar(wajh,naw3) end
end
function kubba.ifta7_i6arat()
local ismi=ana.Name
local vip=kubba.huwa_vip(ismi) or rutbati=="admin" or rutbati=="owner"
local faseekh=i6ar_nafitha("الإطارات",340)
local tamreer=tamreer_nafitha(faseekh,28)
if not vip then
sawwi("TextLabel",{BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Font=Enum.Font.GothamMedium,Text=kalam_vip,TextSize=12,TextColor3=dahabi,TextWrapped=true,LayoutOrder=0,ZIndex=22},tamreer)
end
local frames={
{"ghurab","جناح الغراب"},{"gold","الإطار الذهبي"},{"frost","إطار الجليد"},
{"dragon","التنين الناري"},{"purple","الملكي البنفسجي"},{"neon","نيون كهربائي"},{"fire","اللهب الأحمر"},
{"angel","الأجنحة السماوية"},{"rose","الوردة السوداء"},{"diamond","الألماس الأزرق"},{"royal","التاج الملكي"},
{"toxic","السم الأخضر"},{"cyber","سايبر تقني"},{"lion","الأسد الذهبي"},{"galaxy","مجرة النجوم"},
{"sakura","زهر الساكورا"},{"racer","سباق السرعة"},{"money","الثروة الذهبية"},{"cat","القط اللطيف"},
{"panda","الباندا"},{"space","رائد الفضاء"},{"shadow","الظل الغامض"},{"ruby","الياقوت الأحمر"},
{"emerald","الزمرد الأخضر"},{"sun","الشمس الذهبية"},{"moon","القمر الفضي"},{"ocean","موج المحيط"},
{"music","نغمة موسيقية"},{"crown","التاج اللامع"},{"chain","السلاسل الفضية"},{"storm","العاصفة"},
{"floral","حديقة الزهور"},{"samurai","الساموراي"},{"pixel","بيكسل نيون"},{"comet","المذنب"}
}
for tamra,s in ipairs(frames) do
local ba6aqa=sawwi("TextButton",{BackgroundColor3=Color3.fromRGB(34,34,40),BorderSizePixel=0,Size=UDim2.new(1,0,0,70),Text="",AutoButtonColor=vip,LayoutOrder=tamra,ZIndex=22},tamreer)
zawaya(ba6aqa,8)
local da2ira=sawwi("Frame",{BackgroundColor3=Color3.fromRGB(96,96,106),BorderSizePixel=0,Position=UDim2.fromOffset(20,17),Size=UDim2.fromOffset(36,36),ZIndex=23},ba6aqa)
zawaya(da2ira)
kubba.rasm_i6ar(da2ira,s[1])
local mrakkab=kubba.i6arat[ismi:lower()]==s[1]
na99(ba6aqa,s[2],UDim2.fromOffset(80,16),UDim2.new(1,-86,0,18),13,abya9,23)
na99(ba6aqa,not vip and "مقفل" or (mrakkab and "مركّب الآن" or "اضغط للتركيب"),UDim2.fromOffset(80,38),UDim2.new(1,-86,0,14),11,mrakkab and alwan.a5thar or ramadi,23)
if not vip then
local _9il=sawwi("Frame",{BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=0.48,BorderSizePixel=0,Size=UDim2.fromScale(1,1),ZIndex=30},ba6aqa)
zawaya(_9il,8)
end
ba6aqa.MouseButton1Click:Connect(function()
if not vip then tanbeeh(kalam_vip,dahabi) return end
sakkir_nafitha()
if not irsil({type="frame_set",frame=s[1]}) then tanbeeh("غير متصل حاليًا",alwan.a7mar) end
end)
end
if vip then
local shil=kabsa(tamreer,"إزالة الإطار",UDim2.new(),UDim2.new(1,0,0,28),function()
sakkir_nafitha()
irsil({type="frame_set",frame=""})
end)
shil.LayoutOrder=5
shil.ZIndex=22
end
end
local function wa7id_nass(simich)
local n=tostring(simich or ""):lower()
for c=0x64B,0x652 do n=n:gsub(utf8.char(c),"") end
for semach,z in ipairs({{"ـ",""},{"أ","ا"},{"إ","ا"},{"آ","ا"},{"ة","ه"},{"ى","ي"},{"ؤ","و"},{"ئ","ي"},{"_"," "}}) do n=n:gsub(z[1],z[2]) end
return n
end
local function _7uruf(kilma)
local q={}
for semach,c in utf8.codes(kilma) do q[#q+1]=c end
return q
end
local function farq(a,b)
local x,y=_7uruf(a),_7uruf(b)
local sa6r={}
for j=0,#y do sa6r[j]=j end
for i=1,#x do
local zawiya=sa6r[0]
sa6r[0]=i
for j=1,#y do
local fo8=sa6r[j]
sa6r[j]=math.min(fo8+1,sa6r[j-1]+1,zawiya+(x[i]==y[j] and 0 or 1))
zawiya=fo8
end
end
return sa6r[#y],#x
end
local function daraja(u8niya,kilmat)
local _3inwan,_9ani3,wasf=wa7id_nass(u8niya.title),wa7id_nass(u8niya.maker),wa7id_nass(u8niya.desc)
local majmoo3=0
for semach,k in ipairs(kilmat) do
local n=0
if _3inwan:find(k,1,true) then n=100
elseif tostring(u8niya.id)==k then n=90
elseif _9ani3:find(k,1,true) then n=60
elseif wasf:find(k,1,true) then n=40
else
for u5ra in (_3inwan.." "..wasf):gmatch("%S+") do
local m,_6oul=farq(k,u5ra)
if _6oul>=3 and m<=(_6oul>=6 and 2 or 1) then n=math.max(n,30-m*5) end
end
end
if n==0 then return 0 end
majmoo3+=n
end
return majmoo3
end
local function murattaba()
local kilmat={}
for k in wa7id_nass(ba7th and ba7th.Text or ""):gmatch("%S+") do
if k:sub(1,#"ال")=="ال" and #k>#"الو"+2 then k=k:sub(#"ال"+1) end
kilmat[#kilmat+1]=k
end
local q={}
for id,u8niya in pairs(aghani) do
local n=#kilmat==0 and 1 or daraja(u8niya,kilmat)
if n>0 then q[#q+1]={u=u8niya,n=n} end
end
table.sort(q,function(a,b) if a.n~=b.n then return a.n>b.n end return a.u.id>b.u.id end)
return q
end
local function sa6r_i7a9()
if not shubbak then return end
if matabaqqi==-1 then sa6r_7i9a.Text="تقدر تصنع بلا حدود"
elseif matabaqqi then sa6r_7i9a.Text="المتبقي لك اليوم: "..matabaqqi.." من 5"
else sa6r_7i9a.Text="" end
sa6r_7i9a.Text=(wi9lat and "" or "جاري تحميل الأغاني...  ")..sa6r_7i9a.Text
end
local function sa6r_mushaghil_jadeed(nass)
if not shubbak then return end
local u=yishtaghil and aghani[yishtaghil]
sa6r_mushaghil.Text=nass or (u and ((mawqoof and "متوقفة: " or "تعمل الآن: ")..u.title) or "لا توجد أغنية تعمل")
zr_waqqif.Text=mawqoof and "أكمل" or "إيقاف مؤقت"
end
waqqif_u8niya=function()
yishtaghil=nil
mawqoof=false
if kubba.sawt then pcall(function() kubba.sawt:Stop() kubba.sawt:Destroy() end) kubba.sawt=nil end
sa6r_mushaghil_jadeed()
if shubbak and shubbak.Visible then ursum() end
end
kubba.waqqif_u8niya=waqqif_u8niya
local function waqqif_mu2aqqat()
if not yishtaghil or not kubba.sawt then return end
mawqoof=not mawqoof
if mawqoof then kubba.sawt:Pause() else kubba.sawt:Resume() end
sa6r_mushaghil_jadeed()
ursum()
end
local function shaghghil_u8niya(u8niya)
if yishtaghil==u8niya.id then waqqif_mu2aqqat() return end
waqqif_u8niya()
yishtaghil=u8niya.id
sa6r_mushaghil_jadeed("جاري التحميل: "..u8niya.title)
task.spawn(function()
local a9l
if kubba.huwa_ruqm(u8niya.src) then a9l="rbxassetid://"..u8niya.src
else a9l=kubba.nazzil(u8niya.src,"audio") end
if yishtaghil~=u8niya.id then return end
local _9out=a9l and sawwi("Sound",{Name="U8niya",SoundId=a9l,Volume=0.7},_5idmat_9out)
if _9out then
pcall(function() mujahiz:PreloadAsync({_9out}) end)
local bidaya=os.clock()
while not _9out.IsLoaded and os.clock()-bidaya<10 do task.wait(0.1) end
end
if yishtaghil~=u8niya.id then if _9out then _9out:Destroy() end return end
if not _9out or not _9out.IsLoaded then
if _9out then _9out:Destroy() end
waqqif_u8niya()
tanbeeh("تعذر تشغيل الأغنية، ربما انتهى الرابط أو أن الملف خاص",alwan.a7mar)
return
end
if musiqa_sha3ala then
musiqa_sha3ala=false
pcall(function() musiqa:Pause() end)
kubba.ayqona(zr_musiqa,"nagham")
end
kubba.sawt=_9out
_9out.Ended:Connect(function() if kubba.sawt==_9out then waqqif_u8niya() end end)
_9out:Play()
sa6r_mushaghil_jadeed()
ursum()
end)
end
local function _9awwir(abu,u8niya,ijbar)
if u8niya.image=="" or not (kubba.yu7ammil_9ouwar or ijbar) then return end
task.spawn(function()
local a9l=_9ouwar_u8niya[u8niya.image]
if not a9l then
if kubba.huwa_ruqm(u8niya.image) then a9l=kubba.mu9agharat(u8niya.image,150)
else a9l=kubba.nazzil(u8niya.image,"image") end
_9ouwar_u8niya[u8niya.image]=a9l
end
if a9l and abu.Parent then abu.Image=a9l end
end)
end
local function ism_9ani3(u8niya)
local ism=tostring(u8niya.maker)
if ism:sub(-3)=="***" then return ism:sub(1,3),true end
return ism_3ar9(ism),darajat_ism(ism)=="owner"
end
local function sa6r_9ani3(lafita,u8niya)
local ism,malik=ism_9ani3(u8niya)
local function rattib(lawn)
local n='<font color="'..(lawn or (u8niya.vip and "#f2c14e" or "#a5a5ac"))..'">'..nathif_kalam(ism)..'</font>'
if u8niya.vip then n=n..' <font color="'..kubba.vip_lawn..'"><b>[Vip]</b></font>' end
if malik then n=n..' <font color="#56be7d"><b>[المطور]</b></font>' end
return "الصانع: "..n
end
lafita.RichText=true
lafita.Text=rattib()
if u8niya.vip then
kubba.vip_qaws[lafita]=function() lafita.Text=rattib() end
else
kubba.vip_qaws[lafita]=nil
end
if malik then kubba.qaws[lafita]=function(lawn) lafita.Text=rattib(lawn) end end
end
local function ibda2_musawada(u8niya)
if u8niya then
musawada={id=u8niya.id,title=u8niya.title,desc=u8niya.desc,image=u8niya.image,src=u8niya.src}
else
musawada={title="",desc="",image="",src=""}
end
yursal=false
ursum()
end
local function _5iyarat(u8niya)
local ism=ism_9ani3(u8niya)
local q={{text="الوصف والتفاصيل",dalla=function()
kalam_nafitha(u8niya.title,(u8niya.desc~="" and u8niya.desc or "لا يوجد وصف").."\n\nالصانع: "..ism..(u8niya.vip and " [Vip]" or "").."\nرقم الأغنية: "..u8niya.id.."\nتاريخ النشر: "..os.date("%d/%m/%Y",math.floor((u8niya.at or 0)/1000)))
end}}
if u8niya.mine then
table.insert(q,{text="تعديل الأغنية",bu8a3a=alwan.a5thar,dalla=function() ibda2_musawada(u8niya) end})
table.insert(q,{text="حذف الأغنية",bu8a3a=alwan.a7mar,dalla=function()
qa2imat_nafitha("حذف الأغنية نهائيًا؟",{
{text="نعم، احذفها",bu8a3a=alwan.a7mar,dalla=function() irsil({type="song_delete",id=u8niya.id}) end},
{text="لا"}
})
end})
end
table.insert(q,{text="إبلاغ عن الأغنية",bu8a3a=alwan.burtuqali,dalla=function()
sual_nafitha("سبب البلاغ","اكتب لماذا تبلغ عنها",function(sabab)
if (utf8.len(sabab) or 0)<3 then tanbeeh("يجب كتابة سبب واضح للبلاغ",alwan.a7mar) return end
irsil({type="report",username=ana.Name,kind="song",songId=u8niya.id,reason=sabab})
end)
end})
qa2imat_nafitha(u8niya.title,q)
end
local function sawwi_bi6aqa(u8niya,tarteeb)
local ba6aqa=sawwi("Frame",{BackgroundColor3=ghameg,BackgroundTransparency=0.2,BorderSizePixel=0,Size=UDim2.new(1,-4,0,82),LayoutOrder=tarteeb,ZIndex=2},qaima)
zawaya(ba6aqa,8)
local _9oura=sawwi("ImageButton",{BackgroundColor3=Color3.fromRGB(34,34,40),BorderSizePixel=0,Position=UDim2.fromOffset(6,6),Size=UDim2.fromOffset(54,54),Image="",ScaleType=Enum.ScaleType.Crop,AutoButtonColor=false,ZIndex=2},ba6aqa)
zawaya(_9oura,8)
if u8niya.image=="" or not kubba.yu7ammil_9ouwar then
local rasma=kubba.ayqona(_9oura,"nagham2")
_9oura.MouseButton1Click:Connect(function()
if u8niya.image=="" then return end
rasma:Destroy()
_9awwir(_9oura,u8niya,true)
end)
end
_9awwir(_9oura,u8niya)
na99(ba6aqa,u8niya.title,UDim2.fromOffset(68,4),UDim2.new(1,-74,0,18),13).Font=Enum.Font.GothamBold
sa6r_9ani3(na99(ba6aqa,"",UDim2.fromOffset(68,23),UDim2.new(1,-74,0,14),11,ramadi),u8niya)
na99(ba6aqa,u8niya.desc,UDim2.fromOffset(68,39),UDim2.new(1,-74,0,14),11,ramadi)
local tashtaghil=yishtaghil==u8niya.id and not mawqoof
kabsa(ba6aqa,tashtaghil and "إيقاف مؤقت" or "تشغيل",UDim2.new(0,68,1,-25),UDim2.fromOffset(76,21),function() shaghghil_u8niya(u8niya) end,tashtaghil and Color3.fromRGB(36,104,66) or nil)
kabsa(ba6aqa,"نسخ الرابط",UDim2.new(0,148,1,-25),UDim2.fromOffset(76,21),function()
local rabi6="Idmusic:"..u8niya.id..":"..(u8niya.title:gsub("%s+","_"))
tanbeeh(insa5(rabi6) and "تم النسخ، الصقه في الشات" or rabi6,alwan.a5thar)
end)
kabsa(ba6aqa,"المزيد",UDim2.new(0,228,1,-25),UDim2.fromOffset(54,21),function() _5iyarat(u8niya) end)
bi6aqat[u8niya.id]=ba6aqa
end
local function farrigh(abu)
for semach,w in ipairs(abu:GetChildren()) do
if w:IsA("GuiObject") then w:Destroy() end
end
end
ursum_istimara=function()
farrigh(istimara)
na99(istimara,musawada.id and "تعديل أغنيتك (لا تحسب من الحد اليومي)" or "أغنية جديدة",UDim2.new(),UDim2.new(1,-6,0,18),12,dahabi).LayoutOrder=0
for tamra,_7aql in ipairs({{"title","اسم الأغنية","اكتب اسم الأغنية"},{"src","رابط الأغنية","رقم روبلوكس أو رابط catbox أو Discord"},{"image","الصورة المصغرة","رقم أو رابط صورة، وهي اختيارية"},{"desc","وصف الأغنية","اكتب وصفًا قصيرًا"}}) do
local qeema=musawada[_7aql[1]]
local bata2=kabsa(istimara,"  ".._7aql[2]..": "..(qeema~="" and qeema or "لم يكتب بعد"),UDim2.new(),UDim2.new(1,-6,0,30),function()
sual_nafitha(_7aql[2],_7aql[3],function(jadeed)
if not musawada then return end
musawada[_7aql[1]]=jadeed
ursum_istimara()
end,true,musawada[_7aql[1]])
end)
bata2.LayoutOrder=tamra
bata2.TextXAlignment=Enum.TextXAlignment.Left
bata2.TextTruncate=Enum.TextTruncate.AtEnd
end
kabsa(istimara,musawada.id and "حفظ التعديلات" or "نشر الأغنية",UDim2.new(),UDim2.new(1,-6,0,32),function()
local m=musawada
local ghala6
if m.title=="" or (utf8.len(m.title) or 99)>50 then ghala6="اسم الأغنية مطلوب ولا يزيد على 50 حرفًا"
elseif not (kubba.huwa_ruqm(m.src) or kubba._9inf_rabi6(m.src)=="audio") then ghala6="رابط الأغنية يجب أن يكون رقمًا أو رابطًا مباشرًا ينتهي بـ mp3 أو ogg أو wav"
elseif m.image~="" and not (kubba.huwa_ruqm(m.image) or kubba._9inf_rabi6(m.image)=="image") then ghala6="رابط الصورة المصغرة يجب أن يكون رقمًا أو صورة png أو jpg"
elseif (utf8.len(m.desc) or 999)>200 then ghala6="الوصف طويل، الحد 200 حرف" end
if ghala6 then tanbeeh(ghala6,alwan.a7mar) return end
yursal=true
if not irsil({type=m.id and "song_edit" or "song_add",id=m.id,title=m.title,desc=m.desc,image=m.image,src=m.src}) then tanbeeh("غير متصل حاليًا",alwan.a7mar) end
end,Color3.fromRGB(36,104,66)).LayoutOrder=6
kabsa(istimara,"إلغاء كل التعديلات",UDim2.new(),UDim2.new(1,-6,0,30),function()
qa2imat_nafitha("تحذير: سيضيع كل ما كتبته",{
{text="نعم، ألغِ كل التعديلات",bu8a3a=alwan.a7mar,dalla=function() musawada=nil yursal=false ursum() end},
{text="لا، أكمل الكتابة"}
})
end,Color3.fromRGB(110,32,40)).LayoutOrder=7
end
ursum=function()
if not shubbak then return end
sa6r_i7a9()
qaima.Visible=not musawada
istimara.Visible=musawada~=nil
ba7th.Visible=not musawada
zr_9ina3a.Visible=not musawada
if musawada then ursum_istimara() return end
farrigh(qaima)
bi6aqat={}
local q=murattaba()
for tamra,s in ipairs(q) do sawwi_bi6aqa(s.u,tamra) end
if #q==0 and wi9lat then na99(qaima,"لا توجد أغاني",UDim2.new(),UDim2.new(1,0,0,30),12,ramadi) end
if matloub and wi9lat then
local hadaf=bi6aqat[matloub]
if hadaf then
local tarteeb=hadaf.LayoutOrder
hadaf.BackgroundColor3=azraq
task.spawn(function()
task.wait(0.1)
qaima.CanvasPosition=Vector2.new(0,(tarteeb-1)*87)
task.wait(3.5)
if hadaf.Parent then _5idmat_7araka:Create(hadaf,TweenInfo.new(0.8),{BackgroundColor3=ghameg}):Play() end
end)
else
tanbeeh("هذه الأغنية لم تعد موجودة",alwan.a7mar)
end
matloub=nil
end
end
local function ibni()
local q=shasha()
local _3ar9,irtifa3=math.min(390,q.X-16),math.min(340,q.Y-12)
shubbak=sawwi("Frame",{Name="Aghani",AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(_3ar9,irtifa3),BackgroundColor3=Color3.fromRGB(7,7,9),BackgroundTransparency=0.18,BorderSizePixel=0,ZIndex=15},wajiha)
zawaya(shubbak,10)
_7afa(shubbak)
local ra2s=sawwi("Frame",{BackgroundTransparency=1,Size=UDim2.new(1,0,0,30),Active=true,ZIndex=2},shubbak)
na99(ra2s,"الأغاني",UDim2.fromOffset(12,0),UDim2.new(1,-80,1,0),14).Font=Enum.Font.GothamBold
kabsa(ra2s,"إغلاق",UDim2.new(1,-60,0,5),UDim2.fromOffset(52,21),function() shubbak.Visible=false end)
_5alli_yinsa7ib(ra2s,shubbak)
ba7th=sawwi("TextBox",{BackgroundColor3=Color3.fromRGB(24,24,28),BorderSizePixel=0,Position=UDim2.fromOffset(8,32),Size=UDim2.new(1,-206,0,28),Font=Enum.Font.Gotham,TextSize=12,TextColor3=abya9,PlaceholderText="ابحث باسم الأغنية...",PlaceholderColor3=ramadi,Text="",ClearTextOnFocus=false,ZIndex=2},shubbak)
zawaya(ba7th,6)
ba7th:GetPropertyChangedSignal("Text"):Connect(function() if not musawada then ursum() end end)
kabsa(shubbak,"▶ يوتيوب",UDim2.new(1,-192,0,32),UDim2.fromOffset(88,28),function()
local query=wa7id_nass(ba7th.Text or "")
if query=="" then tanbeeh("اكتب اسم الأغنية أولاً",alwan.a7mar) return end
local url="https://www.youtube.com/results?search_query=".._5idmat_web:UrlEncode(query)
local ok=pcall(function() _5idmat_gui:OpenBrowserWindow(url) end)
if not ok then tanbeeh("تعذر فتح يوتيوب من داخل اللعبة",alwan.a7mar) end
end,Color3.fromRGB(150,35,35))
zr_9ina3a=kabsa(shubbak,"صنع أغنية",UDim2.new(1,-100,0,32),UDim2.fromOffset(92,28),function()
if matabaqqi==0 then tanbeeh("وصلت إلى حدك اليومي، وهو 5 أغاني",alwan.a7mar) return end
ibda2_musawada()
end,Color3.fromRGB(36,104,66))
sa6r_7i9a=na99(shubbak,"",UDim2.fromOffset(10,62),UDim2.new(1,-20,0,14),10,ramadi)
local function lofa(mu5fi)
local l=sawwi("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.fromOffset(8,78),Size=UDim2.new(1,-16,1,-116),CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollBarThickness=3,Visible=not mu5fi,ZIndex=2},shubbak)
sawwi("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,5)},l)
return l
end
qaima,istimara=lofa(false),lofa(true)
sa6r_mushaghil=na99(shubbak,"",UDim2.new(0,10,1,-32),UDim2.new(1,-160,0,26),11)
zr_waqqif=kabsa(shubbak,"إيقاف مؤقت",UDim2.new(1,-142,1,-31),UDim2.fromOffset(76,24),waqqif_mu2aqqat)
kabsa(shubbak,"إنهاء",UDim2.new(1,-60,1,-31),UDim2.fromOffset(52,24),waqqif_u8niya)
sa6r_mushaghil_jadeed()
end
function kubba.ifta7_aghani(ruqm)
if not shubbak then ibni() end
shubbak.Visible=true
if ruqm then
matloub=ruqm
musawada=nil
ba7th.Text=""
end
wi9lat=false
ursum()
if not irsil({type="song_list"}) then tanbeeh("غير متصل حاليًا",alwan.a7mar) return end
task.delay(8,function()
if shaghal and not wi9lat and shubbak.Visible then sa6r_7i9a.Text="الخادم لا يرد، تأكد من نشر ملفاته الجديدة" end
end)
end
function kubba.sakkir_aghani()
if shubbak then shubbak.Visible=false end
waqqif_u8niya()
end
function kubba.tanbeeh_aghani(nass)
if shubbak and shubbak.Visible then tanbeeh(nass,alwan.a5thar) end
end
mu3alijeen.song_list=function(maktub)
aghani={}
for semach,u in ipairs(maktub.songs or {}) do aghani[u.id]=u end
matabaqqi=maktub.left
wi9lat=true
if yishtaghil and not aghani[yishtaghil] then waqqif_u8niya() end
ursum()
end
mu3alijeen.song_saved=function(maktub)
local u=maktub.song
if type(u)~="table" then return end
aghani[u.id]=u
if yursal and musawada and u.mine and (musawada.id==u.id or (not musawada.id and u.title==musawada.title)) then
musawada=nil
yursal=false
end
if shubbak and shubbak.Visible and not musawada then ursum() end
end
mu3alijeen.song_removed=function(maktub)
aghani[maktub.id]=nil
if yishtaghil==maktub.id then waqqif_u8niya() end
if shubbak and shubbak.Visible and not musawada then ursum() end
end
mu3alijeen.song_quota=function(maktub)
matabaqqi=maktub.left
sa6r_i7a9()
end
mu3alijeen.cosmetics=function(maktub)
if not maktub.username then return end
kubba.ta3allam_shakl(maktub.username,maktub.vip,maktub.frame)
kubba.a3id_lawn(maktub.username)
jaddid_kull()
end
kubba.zr_i6arat.MouseButton1Click:Connect(kubba.ifta7_i6arat)
task.spawn(function()
while shaghal do
local lawn=rumz_lawn(Color3.fromHSV((os.clock()*0.22)%1,0.9,1))
for shay,dalla in pairs(kubba.qaws) do
if shay.Parent then dalla(lawn) else kubba.qaws[shay]=nil end
end
task.wait(0.12)
end
end)
end
kubba.jahhiz_aghani()
local function _3alij_risala(risala)
local naja7,maktub=pcall(function() return _5idmat_web:JSONDecode(risala) end)
if not naja7 or type(maktub)~="table" then return end
if maktub.error=="kicked" then
if maktub.target and maktub.target:lower()==ana.Name:lower() then
_3aqib(maktub.style or "plain",(maktub.reason and maktub.reason~="" and maktub.reason) or kalam_6ard)
end
return
end
if maktub.error=="banned" then _3aqib("ban",tostring(maktub.reason or kalam_ma7thor)) return end
if akh6a2[maktub.error] then a9if_i3lam(akh6a2[maktub.error],"#de5e56") return end
local mu3alij=mu3alijeen[maktub.type or "message"]
if mu3alij then mu3alij(maktub) end
end
local function jib_ws_connect()
if WebSocket and type(WebSocket.connect)=="function" then return WebSocket.connect end
if syn and syn.websocket and type(syn.websocket.connect)=="function" then return syn.websocket.connect end
if websocket and type(websocket.connect)=="function" then return websocket.connect end
return nil
end
itta9il=function()
if not shaghal then return end
_7alat_ittisal("connecting")
local ws_conn=jib_ws_connect()
local naja7,_5ai6=false,nil
if ws_conn then naja7,_5ai6=pcall(ws_conn,rabi6_server) end
if not shaghal then
if naja7 and _5ai6 then pcall(function() _5ai6:Close() end) end
return
end
if not naja7 or not _5ai6 then
mutta9il=false
_7alat_ittisal("offline")
if not ublagh_inqi6a3 then
ublagh_inqi6a3=true
a9if_i3lam(itta9al_marra and "انقطع الاتصال بالخادم، جارٍ إعادة المحاولة" or "تعذر الاتصال بالخادم، جارٍ إعادة المحاولة","#de5e56")
end
i3ada_ittisal()
return
end
_5a6_ittisal=_5ai6
mutta9il=true
intithar_ittisal=2
yaktuboon={}
_7alat_ittisal("connected")
if ublagh_inqi6a3 then a9if_i3lam("عاد الاتصال","#56be7d") end
ublagh_inqi6a3=false
itta9al_marra=true
if _5ai6.OnMessage and _5ai6.OnMessage.Connect then
urbu6(_5ai6.OnMessage,function(risala) if shaghal then _3alij_risala(risala) end end)
end
if _5ai6.OnClose and _5ai6.OnClose.Connect then
urbu6(_5ai6.OnClose,function()
if _5a6_ittisal==_5ai6 then
mutta9il=false
_5a6_ittisal=nil
end
if not shaghal or ana_ma7thor then return end
_7alat_ittisal("offline")
mutta9ileen={}
jaddid_3adad_nas()
yaktuboon={}
if not ublagh_inqi6a3 then
ublagh_inqi6a3=true
a9if_i3lam("انقطع الاتصال بالخادم، جارٍ إعادة المحاولة","#de5e56")
end
i3ada_ittisal()
end)
end
kubba.sajjil()
end
bi2a.__ChatCleanup=function()
shaghal=false
kubba.awqif_9out()
for semach,samach in ipairs(irtiba6at) do pcall(function() samach:Disconnect() end) end
if _5a6_ittisal then pcall(function() _5a6_ittisal:Close() end) end
pcall(function() wajiha:Destroy() end)
pcall(function() ranna:Destroy() end)
pcall(function() musiqa:Stop() musiqa:Destroy() end)
pcall(function() if kubba.sawt then kubba.sawt:Destroy() end end)
end
local function i5tiyar(_3inwan,i5tiyarat,_5ala9)
local thill=sawwi("TextButton",{BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=0.35,BorderSizePixel=0,Size=UDim2.fromScale(1,1),Text="",AutoButtonColor=false,ZIndex=520},wajiha)
local bi6a8a=sawwi("Frame",{BackgroundColor3=Color3.fromRGB(12,14,16),BorderSizePixel=0,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(320,206),ZIndex=521},thill)
zawaya(bi6a8a,14)
sawwi("UIStroke",{Color=Color3.fromRGB(205,165,75),Thickness=1.5},bi6a8a)
sawwi("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(12,8),Size=UDim2.new(1,-24,0,26),Font=Enum.Font.GothamBold,Text=_3inwan,TextSize=15,TextColor3=Color3.fromRGB(245,245,245),ZIndex=522},bi6a8a)
local mu5tar=false
for tamra,i5tiyar_wa7id in ipairs(i5tiyarat) do
local bata2=sawwi("TextButton",{BackgroundColor3=Color3.fromRGB(22,26,30),BorderSizePixel=0,Position=UDim2.fromOffset(12,40+(tamra-1)*80),Size=UDim2.new(1,-24,0,74),Text="",ZIndex=522},bi6a8a)
zawaya(bata2,10)
sawwi("UIStroke",{Color=alwan._7afa,Thickness=1.2},bata2)
sawwi("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(10,6),Size=UDim2.new(1,-20,0,20),Font=Enum.Font.GothamBold,Text=i5tiyar_wa7id.title,TextSize=13,TextColor3=alwan.a5thar,ZIndex=523},bata2)
sawwi("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(10,28),Size=UDim2.new(1,-20,0,42),Font=Enum.Font.Gotham,Text=i5tiyar_wa7id.text,TextSize=11,TextWrapped=true,TextColor3=Color3.fromRGB(200,200,205),ZIndex=523},bata2)
bata2.MouseButton1Click:Connect(function()
if mu5tar then return end
mu5tar=true
thill:Destroy()
_5ala9(i5tiyar_wa7id.value)
end)
end
end
jahhiz_mashahid()
task.delay(6.2,function()
if not shaghal then return end
i5tiyar("أين تريد أن تتحدث؟",{
{title="كل الخوادم",text="ترى رسائل الجميع حتى من خوادم أخرى، ويرون رسائلك.",value="global"},
{title="خادمي فقط",text="تتحدث فقط مع مشغلي السكربت نفسه في خادمك، ولا يرى أحد من خارجه رسائلك.",value="server"}
},function(ni6aq)
kubba.ni6aq_al7aki=ni6aq
i5tiyar("صور البروفايل",{
{title="حمّل الصور",text="تظهر صور الأشخاص بالدوائر. تحتاج إلى إنترنت أكثر.",value=true},
{title="بدون صور",text="يظهر أول حرف من الاسم فقط، وهذا أخف على الإنترنت البطيء.",value=false}
},function(_7ammil)
kubba.yu7ammil_9ouwar=_7ammil
lo7a.Visible=true
ilmis()
itta9il()
tanbeeh("تم تفعيل السكربت بنجاح",alwan.a5thar)
task.delay(0.3,function() if shaghal then i3lan() end end)
end)
end)
end)
end,function(_5a6a2)
local lafita=Instance.new("ScreenGui")
lafita.Name="Lafita"
lafita.ResetOnSpawn=false
local nass=Instance.new("TextButton")
nass.Size=UDim2.new(0.9,0,0,140)
nass.Position=UDim2.new(0.05,0,0.1,0)
nass.BackgroundColor3=Color3.fromRGB(60,10,10)
nass.TextColor3=Color3.new(1,1,1)
nass.TextWrapped=true
nass.TextSize=14
nass.Font=Enum.Font.Code
nass.Text=tostring(_5a6a2).."\n"..debug.traceback()
nass.Parent=lafita
nass.MouseButton1Click:Connect(function() lafita:Destroy() end)
lafita.Parent=(type(gethui)=="function" and gethui()) or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
end)
