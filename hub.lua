-- Find the Anomaly Hub v5.45
-- Run it with your executor in Find The Anomaly. RightShift shows or hides the hub.
-- Layout: changelog, then 1 executor functions, 2 UI library, 3 knowledge base, 4 rig analysis, 5 registries,
local U,_a,_b,_c,_d,_e,_f,_g,_h,_i,_j,_k,_l,_m,_o,_p,_q,_r,_s,_t,_u,_v,_w,_x,_y,_z,_A,_B,_C,_D,_E,_F,_H,_I,_J,_K,_L,_M,_N,_O,_P,_Q,_R,_S=ipairs,table.insert,string.find,string.format,tostring,math.max,pairs,os.clock,table.concat,string.match,pcall,math.abs,math.min,string.lower,string.gsub,math.floor,setmetatable,string.sub,tonumber,table.sort,table.remove,workspace,UDim2.fromOffset,Vector3.new,UDim2.new,type,math.huge,math.clamp,math.deg,string.split,Color3.fromRGB,string.gmatch,task.delay,Vector2.new,typeof,table.clone,task.spawn,math.atan2,math.ceil,UDim2.fromScale,string.upper,math.sqrt,Instance.new,task.wait
local _T,_U,_V,_W,_X,_Y,_Z,_0,_1,_2,_3,_4="BasePart","HumanoidRootPart","table","UpperTorso","Instance","Model","string","Head","FindTheAnomalyHub","ParticleEmitter","SpecialMesh","Idle"
;(function()
local hP={}
do
local Jb,o0=_j(function()
local cm=game:GetService("Players")
local lp=cm.LocalPlayer
local t0=_g()
while not lp and _g()-t0<30 do
_S(.1)
lp=cm.LocalPlayer
end
local g=_R("ScreenGui")
g.Name="FTAHub_Boot"
g.ResetOnSpawn=false
g.DisplayOrder=1000
g.IgnoreGuiInset=true
local l=_R("TextLabel")
l.Name="Msg"
l.AnchorPoint=_I(.5,0)
l.Position=_y(.5,0,0,8)
l.Size=_w(360,30)
l.BackgroundColor3=_E(22,22,28)
l.BackgroundTransparency=.1
l.TextColor3=_E(235,235,240)
l.Font=Enum.Font.GothamMedium
l.TextSize=13
l.TextWrapped=true
l.Text="Find the Anomaly Hub v5.45 is loading..."
l.Parent=g
local c=_R("UICorner")
c.CornerRadius=UDim.new(0,8)
c.Parent=l
g.Parent=lp:WaitForChild("PlayerGui")
return g
end)
hP.gui=Jb and o0 or nil
function hP.say(ax,gj,nu)
_j(function()
local l=hP.gui.Msg
l.Text=ax
l.TextColor3=gj and _E(255,120,120)or _E(235,235,240)
l.Size=_w(_l(560,360+#ax),gj and 120 or 30)
end)
if not nu then
_H(gj and 30 or 8,function()
_j(function()
hP.gui:Destroy()
end)
end)
end
end
end
local Kq,qU=xpcall(function()
local d0={
{"v5.45","Faster: when the game starts a tell, it now wakes every engine at once instead of waiting for the next check. Signals listens deeper: the train, the world, players and stored values, and learns if any of them give the anomaly away. My films and short report now show this too."},
{"v5.44","Auto turn is now off unless I switch it on in the Auto tab, because it moved my camera while I played. Normal passengers looking at the ceiling are no longer marked for Look Up: my report showed how far they really tip their head. The Owl Neck, Lucky Shot and card vote fixes stay."},
{"v5.43","Made from my real films. Fixed: an Owl Neck on someone looking at the ceiling was missed. A passenger that Lucky Shot proved human is never marked or auto shot again. Wagons that end with a card vote now count and teach the hub. New: auto turn. While I stand still it looks away and back for me, and turns to a new red. Moving or touching the screen stops it."},
{"v5.42","New: the hub films real wagons by itself, on by default. It saves how every passenger really moved, what they held, the camera, the timer, lag, sounds, parts that load in late, what each engine said and who the anomaly was. Player names are removed and it never affects detection. 'Copy real wagon films' puts them on my clipboard, mistakes first."},
}
local X=(function()
local CG={}
_j(function()
if getfenv then
_a(CG,getfenv(0))
_a(CG,getfenv(1))
end
end)
_j(function()
if getgenv then
_a(CG,getgenv())
end
end)
_a(CG,_G)
local KI=_q({},{__index=function(_,k)
for _,e in U(CG)do
local ok,v=_j(function()
return e[k]
end)
if ok and v~=nil then
return v
end
end
return nil
end})
local function Ig(ah)
local ok,v=_j(function()
return KI[ah]
end)
return ok and _z(v)==_V and v or nil
end
local Jl={syn=Ig("syn"),fluxus=Ig("fluxus"),krnl=Ig("KRNL_LOADED")and Ig("krnl"),Clipboard=Ig("Clipboard"),http=Ig("http")}
local function dj(aV)
for _,n in U(aV)do
local v
local a,b=_i(n,"^([%w_]+)%.([%w_]+)$")
if a then
v=Jl[a]and Jl[a][b]
else
local ok,fd=_j(function()
return KI[n]
end)
v=ok and fd or nil
end
if _z(v)=="function"then
return v
end
end
return nil
end
local t={
getgenv=dj({"getgenv"}),
setclipboard=dj({"setclipboard","toclipboard","set_clipboard","setrbxclipboard","Clipboard.set","syn.write_clipboard"}),
getconnections=dj({"getconnections","get_signal_cons","syn.get_signal_cons"}),
firesignal=dj({"firesignal","syn.firesignal"}),
fireproximityprompt=dj({"fireproximityprompt","fire_proximity_prompt","syn.fireproximityprompt"}),
writefile=dj({"writefile","syn_io_write","write_file"}),
readfile=dj({"readfile","syn_io_read","read_file"}),
appendfile=dj({"appendfile","syn_io_append","append_file"}),
isfile=dj({"isfile","syn_io_isfile","is_file"}),
isfolder=dj({"isfolder","syn_io_isfolder","is_folder"}),
makefolder=dj({"makefolder","syn_io_makefolder","make_folder","createfolder"}),
listfiles=dj({"listfiles","syn_io_listdir","list_files"}),
setfpscap=dj({"setfpscap","set_fps_cap","syn.set_fps_cap"}),
queue_on_teleport=dj({"queue_on_teleport","queueonteleport","syn.queue_on_teleport","fluxus.queue_on_teleport"}),
request=dj({"request","http_request","syn.request","http.request","fluxus.request"}),
getloadedmodules=dj({"getloadedmodules","get_loaded_modules"}),
getnilinstances=dj({"getnilinstances","get_nil_instances"}),
getconstants=dj({"getconstants","debug.getconstants"}),
getupvalues=dj({"getupvalues","debug.getupvalues"}),
getgc=dj({"getgc","get_gc_objects"}),
getinfo=dj({"getinfo","debug.getinfo"}),
}
if t.readfile and not t.isfile then
local rf=t.readfile
t.isfile=function(bD)
local ok,v=_j(rf,bD)
return ok and v~=nil
end
end
if t.makefolder and not t.isfolder then
t.isfolder=function()
return false
end
end
if t.makefolder then
local mf=t.makefolder
t.makefolder=function(bD)
_j(mf,bD)
end
end
function t.genv()
local ok,G=_j(function()
return t.getgenv and t.getgenv()or _G
end)
return ok and G or _G
end
return t
end)()
do
local G=X.genv()
local wv=game.GameId
if wv~=nil and wv~=0 and wv~=10774254581 and wv~=10779792441 and not G.FTAHubAnyGame then
warn("[Find the Anomaly Hub] This doesn't look like Find The Anomaly (game id ".._d(wv).."). Loading anyway.")
hP.say("This doesn't look like Find The Anomaly (game id ".._d(wv).."). Loading anyway.",false,true)
end
local K4,nc=_j(function()
return game:IsLoaded()
end)
if K4 and not nc then
game.Loaded:Wait()
end
end
do
local G=X.genv()
local dH=G.FTAHubLive
G.FTAHubLive=nil
if _z(dH)==_V and dH.close then
local f7=false
_L(function()
_j(dH.close)
f7=true
end)
local t0=_g()
while not f7 and _g()-t0<3 do
_S(.1)
end
end
_j(function()
for _,bF in U({game:GetService("Players").LocalPlayer:FindFirstChildOfClass("PlayerGui"),game:GetService("CoreGui")})do
for _,e2 in U(bF:GetChildren())do
if e2:IsA("ScreenGui")and(e2.Name==_1 or(_r(e2.Name,1,7)=="FTAHub_"and e2.Name~="FTAHub_Boot"))then
e2:Destroy()
end
end
end
end)
end
X.SETTINGS_FILE="FindTheAnomalyHub_settings.json"
X.saved={}
_j(function()
if X.readfile and X.isfile and X.isfile(X.SETTINGS_FILE)then
local t=game:GetService("HttpService"):JSONDecode(X.readfile(X.SETTINGS_FILE))
if _z(t)==_V then
X.saved=t
end
end
end)
local cm=game:GetService("Players")
local gP=game:GetService("TweenService")
local a7=game:GetService("UserInputService")
local aF=game:GetService("RunService")
local eZ=game:GetService("Lighting")
local bS=game:GetService("TeleportService")
local af=cm.LocalPlayer
while not af do
_S(.1)
af=cm.LocalPlayer
end
local aT={
Transparency=0,
Rounding=1,
FontFamily="Gotham",
}
local function ku(c)
return .299*c.R+.587*c.G+.114*c.B
end
local function u6(c,xH)
local mW=ku(c)>.5 and-1 or 1
return Color3.new(
_B(c.R+xH*mW,0,1),
_B(c.G+xH*mW,0,1),
_B(c.B+xH*mW,0,1)
)
end
local gQ={
["Gotham"]={Regular=Enum.Font.Gotham,Medium=Enum.Font.GothamMedium,Bold=Enum.Font.GothamBold},
["Source Sans"]={Regular=Enum.Font.SourceSans,Medium=Enum.Font.SourceSansSemibold,Bold=Enum.Font.SourceSansBold},
["Arial"]={Regular=Enum.Font.Arial,Medium=Enum.Font.Arial,Bold=Enum.Font.ArialBold},
["Ubuntu"]={Regular=Enum.Font.Ubuntu,Medium=Enum.Font.Ubuntu,Bold=Enum.Font.Ubuntu},
["Highway"]={Regular=Enum.Font.Highway,Medium=Enum.Font.Highway,Bold=Enum.Font.Highway},
["Code"]={Regular=Enum.Font.Code,Medium=Enum.Font.Code,Bold=Enum.Font.Code},
["Cartoon"]={Regular=Enum.Font.Cartoon,Medium=Enum.Font.Cartoon,Bold=Enum.Font.Cartoon},
}
aT.FontOrder={"Gotham","Source Sans","Arial","Ubuntu","Highway","Code","Cartoon"}
aT.Theme={
Background=_E(16,16,22),
Topbar=_E(22,22,29),
Sidebar=_E(19,19,25),
Element=_E(29,29,35),
ElementHover=_E(38,38,44),
Stroke=_E(44,44,50),
Accent=_E(235,64,90),
AccentDark=_E(120,34,50),
Text=_E(236,236,245),
SubText=_E(148,148,168),
Fonts=gQ["Gotham"],
}
local T=aT.Theme
local function cL(r,g,b)
return _E(r,g,b)
end
local v8={
{Name="Anomaly",Background=cL(16,16,22),Accent=cL(235,64,90)},
{Name="Midnight",Background=cL(12,15,26),Accent=cL(88,132,255)},
{Name="Amethyst",Background=cL(20,15,28),Accent=cL(168,104,255)},
{Name="Emerald",Background=cL(12,20,17),Accent=cL(46,204,128)},
{Name="Ocean",Background=cL(10,20,28),Accent=cL(32,178,210)},
{Name="Sunset",Background=cL(24,16,14),Accent=cL(255,128,58)},
{Name="Rose",Background=cL(26,15,20),Accent=cL(255,110,170)},
{Name="Gold",Background=cL(20,18,12),Accent=cL(232,186,64)},
{Name="Mint",Background=cL(14,22,21),Accent=cL(110,240,200)},
{Name="Blood Moon",Background=cL(14,6,7),Accent=cL(200,20,30)},
{Name="Monochrome",Background=cL(14,14,14),Accent=cL(230,230,230)},
{Name="Graphite",Background=cL(30,32,36),Accent=cL(140,160,190)},
{Name="Cyberpunk",Background=cL(12,12,20),Accent=cL(250,230,40),SubText=cL(80,220,220)},
{Name="Vaporwave",Background=cL(24,14,36),Accent=cL(255,113,206),SubText=cL(1,205,254)},
{Name="Dracula",Background=cL(40,42,54),Accent=cL(189,147,249),Text=cL(248,248,242),SubText=cL(98,114,164)},
{Name="Nord",Background=cL(46,52,64),Accent=cL(136,192,208),Text=cL(236,239,244),SubText=cL(160,170,190)},
{Name="Forest",Background=cL(18,24,16),Accent=cL(140,190,80)},
{Name="Ice",Background=cL(14,22,30),Accent=cL(170,225,255)},
{Name="Coffee",Background=cL(26,20,16),Accent=cL(200,150,100),Text=cL(240,228,214)},
{Name="Toxic",Background=cL(10,16,8),Accent=cL(140,255,40)},
{Name="Light",Background=cL(242,242,247),Accent=cL(235,64,90)},
{Name="Paper",Background=cL(246,241,230),Accent=cL(60,110,200)},
{Name="Sakura (Light)",Background=cL(252,240,244),Accent=cL(226,92,140)},
{Name="Crimson",Background=cL(22,10,12),Accent=cL(255,72,72)},
{Name="Lavender",Background=cL(24,20,34),Accent=cL(196,170,255),Text=cL(240,236,255)},
{Name="Slate",Background=cL(22,26,32),Accent=cL(100,180,255)},
{Name="Abyss",Background=cL(4,8,14),Accent=cL(0,160,255)},
{Name="Aurora",Background=cL(10,18,26),Accent=cL(80,255,170),SubText=cL(170,140,255)},
{Name="Matrix",Background=cL(4,10,4),Accent=cL(0,255,70),Text=cL(190,255,190),SubText=cL(80,170,90)},
{Name="Neon Pink",Background=cL(16,8,18),Accent=cL(255,40,170)},
{Name="Copper",Background=cL(24,18,16),Accent=cL(214,120,70)},
{Name="Ember",Background=cL(18,10,6),Accent=cL(255,96,20),SubText=cL(200,150,110)},
{Name="Lagoon",Background=cL(8,24,26),Accent=cL(0,220,190)},
{Name="Solar",Background=cL(0,43,54),Accent=cL(181,137,0),Text=cL(238,232,213),SubText=cL(131,148,150)},
{Name="Royal",Background=cL(14,12,32),Accent=cL(255,200,60),SubText=cL(150,140,200)},
{Name="Ghost",Background=cL(30,30,34),Accent=cL(200,210,230)},
{Name="High Contrast",Background=cL(0,0,0),Accent=cL(255,255,0),Text=cL(255,255,255),SubText=cL(210,210,210)},
{Name="Sky (Light)",Background=cL(236,244,252),Accent=cL(30,130,230)},
{Name="Mint (Light)",Background=cL(236,250,244),Accent=cL(20,160,110)},
{Name="Latte (Light)",Background=cL(244,236,226),Accent=cL(150,90,50)},
}
aT.Presets={}
for _,Bf in U(v8)do
local bg=Bf.Background
local kN=ku(bg)>.5
_a(aT.Presets,{
Name=Bf.Name,
Background=bg,
Topbar=u6(bg,.025),
Sidebar=u6(bg,.012),
Element=u6(bg,.05),
Stroke=u6(bg,.11),
Accent=Bf.Accent,
Text=Bf.Text or(kN and cL(28,28,36)or cL(236,236,245)),
SubText=Bf.SubText or(kN and cL(100,100,115)or cL(148,148,168)),
})
end
local qQ={}
local xU={}
local qT={}
local uo={}
local lI={}
local aj={}
local function F4(aP)
return aP~=nil and aP:IsDescendantOf(game)
end
local function uY(ac,Ey)
for i=#ac,1,-1 do
if not F4(Ey(ac[i]))then
_u(ac,i)
end
end
end
function aT:ApplyTheme()
T.ElementHover=u6(T.Element,.035)
T.AccentDark=T.Accent:Lerp(T.Background,.55)
T.Fonts=gQ[aT.FontFamily]or gQ["Gotham"]
uY(qQ,function(e)return e.inst end)
for _,e in U(qQ)do
e.inst[e.prop]=T[e.key]
end
uY(xU,function(i)return i end)
for _,aP in U(xU)do
aP.BackgroundTransparency=aT.Transparency
end
uY(qT,function(e)return e.inst end)
for _,e in U(qT)do
e.inst.Font=T.Fonts[e.weight]
end
uY(uo,function(e)return e.inst end)
for _,e in U(uo)do
e.inst.CornerRadius=UDim.new(0,_p(e.base*aT.Rounding+.5))
end
uY(lI,function(e)return e.inst end)
for _,e in U(lI)do
_j(e.fn)
end
end
function aT:SetPreset(ah)
for _,p in U(aT.Presets)do
if p.Name==ah then
for k,v in _f(p)do
if k~="Name"then
T[k]=v
end
end
aT:ApplyTheme()
return true
end
end
return false
end
local function aJ(Ai,bQ,j5)
local aP=_R(Ai)
local eB,JH
for k,v in _f(bQ or{})do
if k=="Parent"then
eB=v
elseif k=="Theme"then
for dS,au in _f(v)do
aP[dS]=T[au]
_a(qQ,{inst=aP,prop=dS,key=au})
end
elseif k=="Weight"then
aP.Font=T.Fonts[v]
_a(qT,{inst=aP,weight=v})
elseif k=="Fade"then
JH=v
else
aP[k]=v
end
end
if JH then
aP.BackgroundTransparency=aT.Transparency
_a(xU,aP)
end
for _,CQ in U(j5 or{})do
CQ.Parent=aP
end
if eB then
aP.Parent=eB
end
return aP
end
local function cB(e5,bQ,time,Iz)
local tw=gP:Create(
e5,
TweenInfo.new(time or .2,Iz or Enum.EasingStyle.Quint,Enum.EasingDirection.Out),
bQ
)
tw:Play()
return tw
end
local function cG(hV)
hV=hV or 6
local c=aJ("UICorner",{CornerRadius=UDim.new(0,_p(hV*aT.Rounding+.5))})
_a(uo,{inst=c,base=hV})
return c
end
local function hT(au)
return aJ("UIStroke",{
Theme={Color=au or"Stroke"},
Thickness=1,
ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
})
end
local function GO(aM,bC,t6,d5)
return aJ("UIPadding",{
PaddingTop=UDim.new(0,aM or 0),
PaddingRight=UDim.new(0,bC or aM or 0),
PaddingBottom=UDim.new(0,t6 or aM or 0),
PaddingLeft=UDim.new(0,d5 or bC or aM or 0),
})
end
local function jd(aP,fn)
_a(lI,{inst=aP,fn=fn})
end
local function d8(fn,...)
if _J(fn)~="function"then
return
end
local ok,ht=_j(fn,...)
if not ok then
warn("[Find the Anomaly Hub] Callback error: ".._d(ht))
end
end
local function nv(ce)
return ce.UserInputType==Enum.UserInputType.MouseButton1
or ce.UserInputType==Enum.UserInputType.Touch
end
local function Hl(ce)
return ce.UserInputType==Enum.UserInputType.MouseMovement
or ce.UserInputType==Enum.UserInputType.Touch
end
local function yF(CU,sF)
CU.MouseEnter:Connect(function()
cB(sF,{BackgroundColor3=T.ElementHover},.15)
end)
CU.MouseLeave:Connect(function()
cB(sF,{BackgroundColor3=T.Element},.15)
end)
end
local function bE(bQ)
local p={
BackgroundTransparency=1,
TextSize=13,
TextXAlignment=Enum.TextXAlignment.Left,
Weight="Regular",
Theme={TextColor3="Text"},
}
for k,v in _f(bQ)do
p[k]=v
end
if bQ.TextColor3 and not bQ.Theme then
p.Theme=nil
end
return aJ("TextLabel",p)
end
local function gZ(eB,bo,BE)
return aJ("TextButton",{
Size=bo or _O(1,1),
Position=BE or _y(),
BackgroundTransparency=1,
Text="",
ZIndex=2,
Parent=eB,
})
end
function aT.ClampOnScreen(aU,dN,nu)
local ok,aw=_j(function()
local eB=aU.Parent
local ps=eB and eB.AbsoluteSize
local sz=aU.AbsoluteSize
if not(ps and sz)or ps.X<=0 or ps.Y<=0 then
return dN
end
local ap=aU.AnchorPoint or _I(0,0)
local x=ps.X*dN.X.Scale+dN.X.Offset-ap.X*sz.X
local y=ps.Y*dN.Y.Scale+dN.Y.Offset-ap.Y*sz.Y
local kx,ky=_l(nu or sz.X,sz.X),_l(nu or sz.Y,sz.Y)
x=_B(x,_l(0,kx-sz.X),_e(0,ps.X-kx))
y=_B(y,0,_e(0,ps.Y-ky))
return _y(dN.X.Scale,x+ap.X*sz.X-ps.X*dN.X.Scale,dN.Y.Scale,y+ap.Y*sz.Y-ps.Y*dN.Y.Scale)
end)
return ok and aw or dN
end
local function gh(oZ,aU,fP)
fP=fP or{}
if _J(oZ)==_X then
oZ={oZ}
end
local eJ,rZ,jG,be=nil,nil,nil,false
local function tE(i)
return i.UserInputType==Enum.UserInputType.MouseButton1
end
for _,Ht in U(oZ)do
_a(aj,Ht.InputBegan:Connect(function(ce)
if nv(ce)and not eJ then
eJ,rZ,jG,be=ce,ce.Position,aU.Position,false
end
end))
end
_a(aj,a7.InputChanged:Connect(function(ce)
if not eJ then
return
end
local aN=(tE(eJ)and ce.UserInputType==Enum.UserInputType.MouseMovement)or ce==eJ
if aN then
local yT=ce.Position-rZ
if not be and _I(yT.X,yT.Y).Magnitude<6 then
return
end
be=true
aU.Position=aT.ClampOnScreen(aU,_y(
jG.X.Scale,jG.X.Offset+yT.X,
jG.Y.Scale,jG.Y.Offset+yT.Y
),fP.keep)
end
end))
_a(aj,a7.InputEnded:Connect(function(ce)
if eJ and(ce==eJ or(tE(eJ)and tE(ce)))then
local uA=be
eJ,be=nil,false
if fP.onEnd then
d8(fP.onEnd,uA)
end
if fP.onMoved and uA then
d8(fP.onMoved)
end
end
end))
end
local function oo(b6,C2,I8,yn,Ft)
local mr=false
local function AI(x)
I8(_B((x-C2.AbsolutePosition.X)/_e(C2.AbsoluteSize.X,1),0,1))
end
b6.InputBegan:Connect(function(ce)
if nv(ce)then
mr=true
if yn then yn()end
AI(ce.Position.X)
end
end)
_a(aj,a7.InputEnded:Connect(function(ce)
if mr and nv(ce)then
mr=false
if Ft then Ft()end
end
end))
_a(aj,a7.InputChanged:Connect(function(ce)
if mr and Hl(ce)then
AI(ce.Position.X)
end
end))
end
local y7,Dx=470,310
local j9,nS=40,128
function aT:CreateWindow(qv)
qv=qv or{}
local nU=qv.Name or"Find the Anomaly Hub"
local A3=qv.Subtitle or"v2.0"
local rw=qv.ToggleKey or Enum.KeyCode.RightShift
local am={Tabs={},CurrentTab=nil,OnDestroy={}}
_j(function()
for _,e2 in U(af.PlayerGui:GetChildren())do
if e2.Name==_1 or e2.Name=="FTAHub_HUD"then
e2:Destroy()
end
end
end)
local o0=aJ("ScreenGui",{
Name=_1,
ResetOnSpawn=false,
IgnoreGuiInset=true,
ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
DisplayOrder=100,
Parent=af:WaitForChild("PlayerGui"),
})
am.Gui=o0
local c9=aJ("Frame",{
Name="Main",
Size=_w(y7,0),
Position=_O(.5,.5),
AnchorPoint=_I(.5,.5),
Theme={BackgroundColor3="Background"},
Fade=true,
ClipsDescendants=true,
Parent=o0,
},{cG(10),hT()})
local x4=aJ("UIScale",{Scale=1,Parent=c9})
am.fit=1
function am:SetScale(s)
am.userScale=s
x4.Scale=s*am.fit
end
local jD=aJ("Frame",{
Size=_y(1,0,0,j9),
Theme={BackgroundColor3="Topbar"},
Fade=true,
BorderSizePixel=0,
Parent=c9,
},{cG(10)})
aJ("Frame",{
Size=_y(1,0,0,10),
Position=_y(0,0,1,-10),
Theme={BackgroundColor3="Topbar"},
Fade=true,
BorderSizePixel=0,
Parent=jD,
})
aJ("Frame",{
Size=_y(1,0,0,1),
Position=_y(0,0,1,0),
Theme={BackgroundColor3="Stroke"},
BorderSizePixel=0,
Parent=jD,
})
local qq=aJ("Frame",{
Size=_w(12,12),
Position=_y(0,13,.5,0),
AnchorPoint=_I(0,.5),
Theme={BackgroundColor3="Accent"},
Parent=jD,
},{cG(6)})
local i8=aJ("UIStroke",{Theme={Color="Accent"},Thickness=2,Transparency=.2,Parent=qq})
gP:Create(
i8,
TweenInfo.new(.9,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),
{Thickness=6,Transparency=1}
):Play()
bE({
Size=_y(1,-140,0,18),
Position=_w(34,4),
Text=nU,
Weight="Bold",
TextSize=14,
Parent=jD,
})
bE({
Size=_y(1,-140,0,14),
Position=_w(34,21),
Text=A3,
TextSize=11,
Theme={TextColor3="SubText"},
Parent=jD,
})
local function ru(ax,DM)
local b=aJ("TextButton",{
Size=_w(28,28),
Position=_y(1,DM,.5,0),
AnchorPoint=_I(1,.5),
Theme={BackgroundColor3="Element",TextColor3="SubText"},
BackgroundTransparency=1,
AutoButtonColor=false,
Text=ax,
Weight="Bold",
TextSize=16,
Parent=jD,
},{cG(6)})
b.MouseEnter:Connect(function()
cB(b,{BackgroundTransparency=0,TextColor3=T.Text},.15)
end)
b.MouseLeave:Connect(function()
cB(b,{BackgroundTransparency=1,TextColor3=T.SubText},.15)
end)
return b
end
local CP=ru("×",-10)
local w7=ru("–",-42)
jD.Active=true
gh(jD,c9,{keep=120})
local l3=aJ("Frame",{
Size=_y(0,nS,1,-j9-1),
Position=_w(0,j9+1),
Theme={BackgroundColor3="Sidebar"},
Fade=true,
BorderSizePixel=0,
Parent=c9,
})
aJ("Frame",{
Size=_y(0,1,1,0),
Position=_y(1,0,0,0),
Theme={BackgroundColor3="Stroke"},
BorderSizePixel=0,
Parent=l3,
})
local DU=aJ("ScrollingFrame",{
Size=_y(1,0,1,-56),
BackgroundTransparency=1,
BorderSizePixel=0,
ScrollBarThickness=0,
CanvasSize=_y(),
AutomaticCanvasSize=Enum.AutomaticSize.Y,
Parent=l3,
},{
aJ("UIListLayout",{Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder}),
GO(10,8,10,8),
})
local iX=aJ("Frame",{
Size=_y(1,-16,0,42),
Position=_y(0,8,1,-50),
Theme={BackgroundColor3="Element"},
Fade=true,
Parent=l3,
},{cG(8)})
l3.Active=true
gh({l3,iX},c9,{keep=120})
local HX=aJ("ImageLabel",{
Size=_w(28,28),
Position=_y(0,7,.5,0),
AnchorPoint=_I(0,.5),
Theme={BackgroundColor3="Background"},
Image="",
Parent=iX,
},{cG(14)})
_L(function()
local ok,Ih=_j(function()
return cm:GetUserThumbnailAsync(af.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size48x48)
end)
if ok then
HX.Image=Ih
end
end)
bE({
Size=_y(1,-48,0,16),
Position=_w(42,6),
Text=af.DisplayName,
Weight="Medium",
TextSize=12,
TextTruncate=Enum.TextTruncate.AtEnd,
Parent=iX,
})
bE({
Size=_y(1,-48,0,14),
Position=_w(42,22),
Text="@"..af.Name,
TextSize=10,
Theme={TextColor3="SubText"},
TextTruncate=Enum.TextTruncate.AtEnd,
Parent=iX,
})
local EN=aJ("Frame",{
Size=_y(1,-nS-1,1,-j9-1),
Position=_w(nS+1,j9+1),
BackgroundTransparency=1,
Parent=c9,
})
local n7=aJ("Frame",{
Size=_y(0,290,1,-20),
Position=_y(1,-12,1,-12),
AnchorPoint=_I(1,1),
BackgroundTransparency=1,
Parent=o0,
},{
aJ("UIListLayout",{
Padding=UDim.new(0,8),
VerticalAlignment=Enum.VerticalAlignment.Bottom,
HorizontalAlignment=Enum.HorizontalAlignment.Right,
SortOrder=Enum.SortOrder.LayoutOrder,
}),
})
local k9=0
function am:Notify(fA)
fA=fA or{}
local vO=fA.Duration or 4
k9=k9+1
local bA=aJ("Frame",{
Size=_y(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,
LayoutOrder=k9,
Parent=n7,
})
local dH={}
for _,h in U(n7:GetChildren())do
if h:IsA("Frame")then
_a(dH,h)
end
end
_t(dH,function(a,b)
return a.LayoutOrder<b.LayoutOrder
end)
for i=1,#dH-4 do
dH[i]:Destroy()
end
local bx=_d(fA.Content or"")
if#bx>900 then
fA.Content=_r(bx,1,880).."\n... (more in the Logs tab)"
end
local Aj=aJ("Frame",{
Size=_y(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
Position=_y(1,320,0,0),
Theme={BackgroundColor3="Topbar"},
Fade=true,
Parent=bA,
},{
cG(8),
hT(),
GO(10,12,10,12),
aJ("UIListLayout",{Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder}),
})
bE({
Size=_y(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
Text=fA.Title or"Notification",
Weight="Bold",
Theme={TextColor3="Accent"},
TextWrapped=true,
LayoutOrder=1,
Parent=Aj,
})
bE({
Size=_y(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
Text=fA.Content or"",
TextSize=12,
Theme={TextColor3="SubText"},
TextWrapped=true,
LayoutOrder=2,
Parent=Aj,
})
local C2=aJ("Frame",{
Size=_y(1,0,0,2),
Theme={BackgroundColor3="Background"},
BorderSizePixel=0,
LayoutOrder=3,
Parent=Aj,
})
local CA=aJ("Frame",{
Size=_O(1,1),
Theme={BackgroundColor3="Accent"},
BorderSizePixel=0,
Parent=C2,
})
cB(Aj,{Position=_y()},.4)
cB(CA,{Size=_O(0,1)},vO,Enum.EasingStyle.Linear)
_H(vO,function()
if not F4(Aj)then return end
local aw=cB(Aj,{Position=_y(1,320,0,0)},.35,Enum.EasingStyle.Quad)
aw.Completed:Wait()
bA:Destroy()
end)
end
local uq=46
local eR=aJ("TextButton",{
Name="Bubble",Size=_w(uq,uq),AnchorPoint=_I(.5,.5),
Position=_y(1,-40,0,90),Visible=false,Text="",AutoButtonColor=false,Active=true,
Theme={BackgroundColor3="Topbar"},Parent=o0,
},{hT("Accent")})
aJ("UICorner",{CornerRadius=UDim.new(1,0),Parent=eR})
local wP=aJ("Frame",{
Name="RedDot",Size=_w(14,14),AnchorPoint=_I(.5,.5),Position=_O(.5,.5),
BackgroundColor3=_E(235,45,45),BorderSizePixel=0,Parent=eR,
})
aJ("UICorner",{CornerRadius=UDim.new(1,0),Parent=wP})
local D6=aJ("UIStroke",{Color=_E(235,45,45),Thickness=2,Transparency=.2,Parent=wP})
_j(function()
local aZ=TweenInfo.new(.55,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true)
gP:Create(wP,aZ,{BackgroundTransparency=.75}):Play()
gP:Create(D6,aZ,{Thickness=7,Transparency=1}):Play()
end)
am.Bubble=eR
local ga=false
am.pending=_q({},{__mode="k"})
function am:IsOpen()
return c9.Visible and not ga
end
local function mp()
for o,v in _f(am.pending)do
_j(o.apply,v[1],v[2])
end
am.pending=_q({},{__mode="k"})
end
local function vK()
return _w(y7,Dx)
end
function am:Collapse()
if ga then
return
end
ga=true
if not am.BubbleMoved then
_j(function()
local c=w7.AbsolutePosition+w7.AbsoluteSize/2
eR.Position=_w(c.X,c.Y)
end)
end
c9.Visible=false
eR.Visible=true
eR.Position=aT.ClampOnScreen(eR,eR.Position)
eR.Size=_w(0,0)
cB(eR,{Size=_w(uq,uq)},.25)
end
function am:Expand()
ga=false
eR.Visible=false
c9.Visible=true
c9.Size=vK()
c9.Position=aT.ClampOnScreen(c9,c9.Position,120)
mp()
end
gh(eR,eR,{
onEnd=function(be)
if be then
am.BubbleMoved=true
elseif ga then
am:Expand()
end
end,
})
w7.MouseButton1Click:Connect(function()
am:Collapse()
end)
local function Gm(u)
return{u.X.Scale,u.X.Offset,u.Y.Scale,u.Y.Offset}
end
local function KP(t)
local function EG(v)
return _z(v)=="number"and v==v and _k(v)<1e5
end
if _z(t)==_V and#t==4 and EG(t[1])and EG(t[2])and EG(t[3])and EG(t[4])then
return _y(t[1],t[2],t[3],t[4])
end
return nil
end
am.udim,am.toU=Gm,KP
function am:GetLayout()
return{main=Gm(c9.Position),bubble=am.BubbleMoved and Gm(eR.Position)or nil,collapsed=ga}
end
function am:SetLayout(t)
if _z(t)~=_V then
return
end
local m,b=KP(t.main),KP(t.bubble)
if m then
c9.Position=aT.ClampOnScreen(c9,m,120)
end
if b then
eR.Position=aT.ClampOnScreen(eR,b)
am.BubbleMoved=true
end
if t.collapsed==true then
am:Collapse()
end
end
function am.waitForScreen()
local t0=_g()
while _g()-t0<3 do
local ok,vs=_j(function()
return o0.AbsoluteSize
end)
if ok and vs and vs.X>0 and vs.Y>0 then
return vs
end
_S(.05)
end
return nil
end
_L(function()
am.waitForScreen()
_j(function()
local vs=o0.AbsoluteSize
if vs and vs.X>0 and vs.Y>0 then
local KG=_l(1,(vs.X-20)/y7,(vs.Y-20)/Dx)
if KG<1 then
am.fit=_e(.5,KG)
x4.Scale=am.fit*(am.userScale or 1)
end
end
end)
end)
local r0=false
function am:Destroy()
if r0 then return end
r0=true
for _,fn in U(am.OnDestroy)do
d8(fn)
end
for _,c in U(aj)do
c:Disconnect()
end
o0:Destroy()
end
CP.MouseButton1Click:Connect(function()
local aw=cB(c9,{Size=_w(y7,0)},.3,Enum.EasingStyle.Quad)
aw.Completed:Wait()
am:Destroy()
end)
function am:SetToggleKey(Eu)
rw=Eu
end
_a(aj,a7.InputBegan:Connect(function(ce,ib)
if not ib and ce.KeyCode==rw then
if ga then
am:Expand()
else
c9.Visible=not c9.Visible
if c9.Visible then
mp()
end
end
end
end))
cB(c9,{Size=vK()},.5)
function am:CreateTab(ah)
local uh={}
local cW=0
local function rJ()
cW=cW+1
return cW
end
local kW=aJ("TextButton",{
Size=_y(1,0,0,34),
BackgroundColor3=T.Sidebar,
AutoButtonColor=false,
Text="",
LayoutOrder=#am.Tabs+1,
Parent=DU,
},{cG(6)})
local zV=aJ("Frame",{
Size=_w(3,0),
Position=_y(0,0,.5,0),
AnchorPoint=_I(0,.5),
Theme={BackgroundColor3="Accent"},
BorderSizePixel=0,
Parent=kW,
},{cG(2)})
local pz=bE({
Size=_y(1,-24,1,0),
Position=_w(14,0),
Text=ah,
Weight="Medium",
Theme={},
TextColor3=T.SubText,
Parent=kW,
})
local Ea=aJ("ScrollingFrame",{
Size=_O(1,1),
BackgroundTransparency=1,
BorderSizePixel=0,
ScrollBarThickness=3,
Theme={ScrollBarImageColor3="Accent"},
CanvasSize=_y(),
AutomaticCanvasSize=Enum.AutomaticSize.Y,
Visible=false,
Parent=EN,
},{
aJ("UIListLayout",{Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder}),
GO(12,14,12,12),
})
uh.Page=Ea
local function u3(i5)
local bP=am.CurrentTab==uh
local t=i5 and 0 or .2
cB(kW,{BackgroundColor3=bP and T.Element or T.Sidebar},t)
cB(pz,{TextColor3=bP and T.Text or T.SubText},t)
cB(zV,{Size=_w(3,bP and 16 or 0)},t)
end
uh.Paint=u3
jd(kW,function()u3(true)end)
local function select()
am.CurrentTab=uh
for _,t in U(am.Tabs)do
t.Page.Visible=(t==uh)
t.Paint()
end
Ea.CanvasPosition=_I()
end
kW.MouseEnter:Connect(function()
if am.CurrentTab~=uh then
cB(pz,{TextColor3=T.Text},.15)
end
end)
kW.MouseLeave:Connect(function()
if am.CurrentTab~=uh then
cB(pz,{TextColor3=T.SubText},.15)
end
end)
kW.MouseButton1Click:Connect(select)
_a(am.Tabs,uh)
if#am.Tabs==1 then
select()
end
local function dw(Hr)
return aJ("Frame",{
Size=_y(1,0,0,Hr or 38),
Theme={BackgroundColor3="Element"},
Fade=true,
LayoutOrder=rJ(),
Parent=Ea,
},{cG(6),hT()})
end
local function gV(eB,ax,wz)
return bE({
Size=_y(wz or 1,-24,0,38),
Position=_w(12,0),
Text=ax,
TextTruncate=Enum.TextTruncate.AtEnd,
Parent=eB,
})
end
function uh:CreateSection(ax)
local Hf=bE({
Size=_y(1,0,0,24),
Text=_P(ax),
Weight="Bold",
TextSize=11,
Theme={TextColor3="SubText"},
TextYAlignment=Enum.TextYAlignment.Bottom,
LayoutOrder=rJ(),
Parent=Ea,
})
return{
Set=function(_,s6)
Hf.Text=_P(s6)
end,
}
end
function uh:CreateButton(fA)
local aU=dw(38)
local Hf=gV(aU,fA.Name or"Button")
bE({
Size=_w(20,20),
Position=_y(1,-10,.5,0),
AnchorPoint=_I(1,.5),
Text="›",
Weight="Bold",
TextSize=20,
Theme={TextColor3="SubText"},
TextXAlignment=Enum.TextXAlignment.Center,
Parent=aU,
})
if fA.Swatches then
for i,c in U(fA.Swatches)do
aJ("Frame",{
Size=_w(14,14),
Position=_y(1,-36-(i-1)*18,.5,0),
AnchorPoint=_I(1,.5),
BackgroundColor3=c,
Parent=aU,
},{cG(7),hT()})
end
end
local s=aU:FindFirstChildOfClass("UIStroke")
local lP=gZ(aU)
yF(lP,aU)
lP.MouseButton1Click:Connect(function()
cB(s,{Color=T.Accent},.1)
_H(.25,function()
cB(s,{Color=T.Stroke},.35)
end)
_L(d8,fA.Callback)
end)
return{
Set=function(_,Ee)
Hf.Text=Ee
end,
}
end
function uh:CreateToggle(fA)
local jl=fA.CurrentValue==true
local aU=dw(38)
gV(aU,fA.Name or"Toggle")
local pu=aJ("Frame",{
Size=_w(40,20),
Position=_y(1,-12,.5,0),
AnchorPoint=_I(1,.5),
BackgroundColor3=T.Background,
Parent=aU,
},{cG(10),hT()})
local zS=aJ("Frame",{
Size=_w(14,14),
Position=_y(0,3,.5,0),
AnchorPoint=_I(0,.5),
BackgroundColor3=T.SubText,
Parent=pu,
},{cG(7)})
local lP=gZ(aU)
yF(lP,aU)
local ug={CurrentValue=jl}
local function g7(i5)
local t=i5 and 0 or .2
if jl then
cB(pu,{BackgroundColor3=T.Accent},t)
cB(zS,{Position=_y(1,-17,.5,0),BackgroundColor3=Color3.new(1,1,1)},t)
else
cB(pu,{BackgroundColor3=T.Background},t)
cB(zS,{Position=_y(0,3,.5,0),BackgroundColor3=T.SubText},t)
end
end
jd(aU,function()g7(true)end)
function ug:Set(jg,kZ)
jl=jg==true
ug.CurrentValue=jl
g7()
if not kZ then
_L(d8,fA.Callback,jl)
end
end
lP.MouseButton1Click:Connect(function()
ug:Set(not jl)
end)
g7(true)
return ug
end
function uh:CreateSlider(fA)
local n3=fA.Range or{0,100}
local zO,Fz=n3[1],n3[2]
local Mp=fA.Increment or 1
local Gv=fA.Suffix and(" "..fA.Suffix)or""
local jg=_B(fA.CurrentValue or zO,zO,Fz)
local aU=dw(54)
bE({
Size=_y(1,-140,0,18),
Position=_w(12,8),
Text=fA.Name or"Slider",
TextTruncate=Enum.TextTruncate.AtEnd,
Parent=aU,
})
local o9=bE({
Size=_w(120,18),
Position=_y(1,-12,0,8),
AnchorPoint=_I(1,0),
Weight="Medium",
TextSize=12,
Theme={TextColor3="SubText"},
TextXAlignment=Enum.TextXAlignment.Right,
Parent=aU,
})
local C2=aJ("Frame",{
Size=_y(1,-24,0,6),
Position=_y(0,12,1,-15),
Theme={BackgroundColor3="Background"},
Parent=aU,
},{cG(3)})
local CA=aJ("Frame",{
Size=_O(0,1),
Theme={BackgroundColor3="Accent"},
BorderSizePixel=0,
Parent=C2,
},{cG(3)})
local zS=aJ("Frame",{
Size=_w(12,12),
AnchorPoint=_I(.5,.5),
Position=_O(0,.5),
BackgroundColor3=Color3.new(1,1,1),
Parent=C2,
},{cG(6)})
local b6=gZ(aU,_y(1,0,0,26),_y(0,0,1,-26))
local qO={CurrentValue=jg}
local function g7(i5)
local sY=(Fz==zO)and 0 or(jg-zO)/(Fz-zO)
local t=i5 and 0 or .08
cB(CA,{Size=_O(sY,1)},t)
cB(zS,{Position=_O(sY,.5)},t)
o9.Text=_c("%g",jg)..Gv
end
local function aE(v)
v=_B(v,zO,Fz)
v=_p((v-zO)/Mp+.5)*Mp+zO
v=_B(v,zO,Fz)
return _s(_c("%.4f",v))
end
function qO:Set(v,kZ)
v=aE(v)
if v==jg then return end
jg=v
qO.CurrentValue=v
g7()
if not kZ then
_L(d8,fA.Callback,v)
end
end
oo(b6,C2,function(sY)
qO:Set(zO+(Fz-zO)*sY)
end,function()
cB(zS,{Size=_w(15,15)},.1)
end,function()
cB(zS,{Size=_w(12,12)},.1)
end)
b6.MouseEnter:Connect(function()
cB(aU,{BackgroundColor3=T.ElementHover},.15)
end)
b6.MouseLeave:Connect(function()
cB(aU,{BackgroundColor3=T.Element},.15)
end)
jg=aE(jg)
qO.CurrentValue=jg
g7(true)
return qO
end
function uh:CreateDropdown(fA)
local oU=fA.Options or{}
local Fy=fA.MultipleOptions==true
local bP=fA.CurrentOption or{}
if _z(bP)~=_V then
bP={bP}
end
local sZ=false
local aU=dw(38)
aU.ClipsDescendants=true
gV(aU,fA.Name or"Dropdown",.5)
local o9=bE({
Size=_y(.5,-36,0,38),
Position=_y(1,-32,0,0),
AnchorPoint=_I(1,0),
TextSize=12,
Theme={TextColor3="SubText"},
TextXAlignment=Enum.TextXAlignment.Right,
TextTruncate=Enum.TextTruncate.AtEnd,
Parent=aU,
})
local J2=bE({
Size=_w(16,16),
Position=_y(1,-12,0,19),
AnchorPoint=_I(1,.5),
Text="▾",
TextSize=14,
Theme={TextColor3="SubText"},
TextXAlignment=Enum.TextXAlignment.Center,
Parent=aU,
})
local qe=gZ(aU,_y(1,0,0,38))
yF(qe,aU)
local ac=aJ("Frame",{
Size=_y(1,-16,0,0),
Position=_w(8,42),
AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,
Parent=aU,
},{
aJ("UIListLayout",{Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder}),
})
local iG={CurrentOption=bP}
local gg={}
local function xf(o)
return table.find(bP,o)~=nil
end
local function oQ(i5)
o9.Text=(#bP==0)and"None"or _h(bP,", ")
for o,b in _f(gg)do
local on=xf(o)
cB(b,{
BackgroundColor3=on and T.AccentDark or T.Background,
TextColor3=on and T.Text or T.SubText,
},i5 and 0 or .15)
end
end
jd(aU,function()oQ(true)end)
local function w2()
return 38+4+#oU*30+6
end
local function sM(v)
sZ=v
cB(aU,{Size=_y(1,0,0,v and w2()or 38)},.25)
cB(J2,{Rotation=v and 180 or 0},.25)
end
local function JG()
if Fy then
_L(d8,fA.Callback,_K(bP))
else
_L(d8,fA.Callback,bP[1])
end
end
local function FX()
for _,b in _f(gg)do
b:Destroy()
end
gg={}
for i,o in U(oU)do
local b=aJ("TextButton",{
Size=_y(1,0,0,26),
BackgroundColor3=T.Background,
AutoButtonColor=false,
Text=_d(o),
Weight="Regular",
TextSize=12,
TextColor3=T.SubText,
LayoutOrder=i,
Parent=ac,
},{cG(5)})
b.MouseButton1Click:Connect(function()
if Fy then
local DI=table.find(bP,o)
if DI then
_u(bP,DI)
else
_a(bP,o)
end
else
bP={o}
sM(false)
end
iG.CurrentOption=bP
oQ()
JG()
end)
gg[o]=b
end
oQ(true)
end
qe.MouseButton1Click:Connect(function()
sM(not sZ)
end)
function iG:Set(K2,kZ)
bP=_z(K2)==_V and K2 or{K2}
iG.CurrentOption=bP
oQ()
if not kZ then JG()end
end
function iG:Refresh(w3)
oU=w3 or{}
local he={}
for _,o in U(bP)do
if table.find(oU,o)then
_a(he,o)
end
end
bP=he
iG.CurrentOption=bP
FX()
if sZ then sM(true)end
end
FX()
return iG
end
function uh:CreateInput(fA)
local aU=dw(38)
gV(aU,fA.Name or"Input",.5)
local nK=hT()
local JW=aJ("TextBox",{
Size=_y(.45,0,0,24),
Position=_y(1,-8,.5,0),
AnchorPoint=_I(1,.5),
Theme={BackgroundColor3="Background",TextColor3="Text",PlaceholderColor3="SubText"},
Text=fA.CurrentValue or"",
PlaceholderText=fA.PlaceholderText or"Type here...",
Weight="Regular",
TextSize=12,
TextXAlignment=Enum.TextXAlignment.Left,
ClearTextOnFocus=false,
ClipsDescendants=true,
Parent=aU,
},{cG(5),nK,GO(0,8,0,8)})
JW.Focused:Connect(function()
cB(nK,{Color=T.Accent},.15)
end)
JW.FocusLost:Connect(function()
cB(nK,{Color=T.Stroke},.15)
_L(d8,fA.Callback,JW.Text)
if fA.RemoveTextAfterFocusLost then
JW.Text=""
end
end)
return{
Set=function(_,ax)
JW.Text=ax
end,
}
end
function uh:CreateKeybind(fA)
local au=fA.CurrentKeybind or"Q"
local aU=dw(38)
gV(aU,fA.Name or"Keybind",.6)
local nt=hT()
local tC=aJ("TextButton",{
Size=_w(84,24),
Position=_y(1,-8,.5,0),
AnchorPoint=_I(1,.5),
Theme={BackgroundColor3="Background",TextColor3="Text"},
AutoButtonColor=false,
Text=au,
Weight="Bold",
TextSize=11,
Parent=aU,
},{cG(5),nt})
local ng=false
local o5={CurrentKeybind=au}
tC.MouseButton1Click:Connect(function()
ng=true
tC.Text="..."
cB(nt,{Color=T.Accent},.15)
end)
function o5:Set(G0)
au=G0
o5.CurrentKeybind=au
tC.Text=au
_L(d8,fA.ChangedCallback,au)
end
_a(aj,a7.InputBegan:Connect(function(ce,ib)
if ng then
if ce.UserInputType==Enum.UserInputType.Keyboard then
ng=false
cB(nt,{Color=T.Stroke},.15)
if ce.KeyCode==Enum.KeyCode.Escape then
tC.Text=au
else
o5:Set(ce.KeyCode.Name)
end
end
return
end
if not ib
and ce.UserInputType==Enum.UserInputType.Keyboard
and ce.KeyCode.Name==au then
_L(d8,fA.Callback,au)
end
end))
return o5
end
function uh:CreateColorPicker(fA)
local j4=fA.Color or Color3.new(1,1,1)
local sZ=false
local qR={Color=j4}
local aU=dw(38)
aU.ClipsDescendants=true
gV(aU,fA.Name or"Colour",.6)
local Gu=aJ("Frame",{
Size=_w(36,18),
Position=_y(1,-12,0,19),
AnchorPoint=_I(1,.5),
BackgroundColor3=j4,
Parent=aU,
},{cG(4),hT()})
local qe=gZ(aU,_y(1,0,0,38))
yF(qe,aU)
local MF=24
local re={cL(235,70,70),cL(70,200,110),cL(80,140,255)}
local vU={}
local g7
for i,He in U({"R","G","B"})do
local y=44+(i-1)*MF
bE({
Size=_w(14,18),
Position=_w(12,y),
Text=He,
Weight="Bold",
TextSize=11,
Theme={TextColor3="SubText"},
Parent=aU,
})
local C2=aJ("Frame",{
Size=_y(1,-84,0,6),
Position=_w(32,y+6),
Theme={BackgroundColor3="Background"},
Parent=aU,
},{cG(3)})
local CA=aJ("Frame",{
Size=_O(0,1),
BackgroundColor3=re[i],
BorderSizePixel=0,
Parent=C2,
},{cG(3)})
local rq=bE({
Size=_w(36,18),
Position=_y(1,-12,0,y),
AnchorPoint=_I(1,0),
TextSize=11,
Theme={TextColor3="SubText"},
TextXAlignment=Enum.TextXAlignment.Right,
Parent=aU,
})
local b6=gZ(aU,_y(1,-84,0,18),_w(32,y))
vU[i]={fill=CA,val=rq}
oo(b6,C2,function(p)
local qw={j4.R,j4.G,j4.B}
qw[i]=p
qR:Set(Color3.new(qw[1],qw[2],qw[3]))
end)
end
local Hq=44+3*MF+2
bE({
Size=_w(40,22),
Position=_w(12,Hq),
Text="Hex",
TextSize=12,
Theme={TextColor3="SubText"},
Parent=aU,
})
local xj=aJ("TextBox",{
Size=_w(90,22),
Position=_y(1,-12,0,Hq),
AnchorPoint=_I(1,0),
Theme={BackgroundColor3="Background",TextColor3="Text"},
Weight="Medium",
TextSize=12,
ClearTextOnFocus=false,
Text="",
Parent=aU,
},{cG(5),hT()})
g7=function()
Gu.BackgroundColor3=j4
local qw={j4.R,j4.G,j4.B}
for i,ch in U(vU)do
ch.fill.Size=_O(qw[i],1)
ch.val.Text=_d(_p(qw[i]*255+.5))
end
xj.Text="#".._P(j4:ToHex())
end
function qR:Set(c,kZ)
j4=c
qR.Color=c
g7()
if not kZ then
_L(d8,fA.Callback,c)
end
end
xj.FocusLost:Connect(function()
local jh=_o(xj.Text,"#","")
local ok,c=_j(Color3.fromHex,jh)
if ok and c then
qR:Set(c)
else
g7()
end
end)
qe.MouseButton1Click:Connect(function()
sZ=not sZ
cB(aU,{Size=_y(1,0,0,sZ and(Hq+32)or 38)},.25)
end)
g7()
return qR
end
function uh:CreateLabel(ax)
local aU=dw(0)
aU.AutomaticSize=Enum.AutomaticSize.Y
GO(10,12,10,12).Parent=aU
local Hf=bE({
Size=_y(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
Text=ax,
TextSize=12,
TextWrapped=true,
RichText=true,
Parent=aU,
})
return{
Set=function(_,s6)
Hf.Text=s6
end,
}
end
function uh:CreateParagraph(fA)
local aU=dw(0)
aU.AutomaticSize=Enum.AutomaticSize.Y
GO(10,12,10,12).Parent=aU
aJ("UIListLayout",{Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder,Parent=aU})
local px=bE({
Size=_y(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
Text=fA.Title or"",
Weight="Bold",
TextWrapped=true,
LayoutOrder=1,
Parent=aU,
})
local t7=bE({
Size=_y(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
Text=fA.Content or"",
TextSize=12,
Theme={TextColor3="SubText"},
TextWrapped=true,
LayoutOrder=2,
Parent=aU,
})
local e5={}
function e5.apply(t,b)
if px.Text~=t then
px.Text=t
end
if t7.Text~=b then
t7.Text=b
end
end
function e5.Set(_,BO)
local t=BO.Title or(am.pending[e5]and am.pending[e5][1])or px.Text
local b=BO.Content or(am.pending[e5]and am.pending[e5][2])or t7.Text
if am.IsOpen and not am:IsOpen()then
am.pending[e5]={t,b}
return
end
am.pending[e5]=nil
e5.apply(t,b)
end
return e5
end
return uh
end
return am
end
local a9={DL="Distorted Limb",IM="Illogical Motion",SN="Supernatural",EV="Event",["?"]="Unknown"}
local Ax={
{1,"Owl Neck","DL","Head turns further than a human neck allows while the body faces ahead.",{"owlNeck"}},
{2,"The Stretcher","DL","Gap between collar and head. The neck is far too long.",{"neckLong"}},
{3,"Folded Man","DL","Check the legs: are they positioned naturally?",{"legFold","kneeDir"}},
{4,"Backhand","DL","Wrist bends backwards, often while holding an object.",{"wristBend"}},
{5,"The Twitcher","DL","An unnatural twitch, not nervous fidgeting.",{"twitch"}},
{6,"The Watcher","IM","Moves while you are looking elsewhere.",{"unseenMove"}},
{7,"Copycat","IM","Turns its head when you turn yours.",{"copycat"}},
{8,"Wrong Screen","IM","Phone's lit screen faces away from its own eyes.",{"screenAway"}},
{9,"Lag","SN","Movement skips like a dropped frame.",{"stutter"}},
{10,"Seat Thief","SN","In a different seat when you look again.",{"seatJump"}},
{11,"The Grin","SN","A face appears where there was none (black grin).",{"faceChange","faceOdd"}},
{12,"Levitator","SN","A gap between the passenger and the seat cushion.",{"hover"}},
{13,"Long Reach","DL","One arm is far too long.",{"longArm"}},
{14,"The Murmur","SN","Sighing or whispering from a passenger nobody sees speaking. Also visible without sound.",{"soundOdd"}},
{15,"Cold Skin","SN","Looks drained of life.",{"skinOdd"}},
{16,"No Reflection","SN","Missing from the window reflection.",{"noReflection"}},
{17,"Caller ID","SN","Look at what the phone screen shows.",{"screenOdd"}},
{18,"Wrong Way Up","IM","Phone held to the ear upside down.",{"phoneUpsideDown"}},
{19,"Bottomless Cup","IM","A sip that lasts far too long.",{"longSip"}},
{20,"Endless Lunch","IM","Everyone's sandwich shrinks as they eat, except this one.",{"foodNotShrinking"}},
{21,"Boneless Grip","DL","Arm wraps unnaturally around a pole.",{"armCurl"}},
{22,"Phantom Watch","IM","Checks the wrist, but there's no watch.",{"phantomWatch"}},
{23,"Long Grief","DL","Hands holding the head should stay attached to it.",{"griefDrift"}},
{24,"Bottomless Bag","DL","Reaches far deeper into a bag than it could be.",{"deepReach"}},
{25,"Through and Through","DL","Hands rest inside the stomach, not on it.",{"handInBody"}},
{26,"Self-Reading Paper","SN","Pages turn with nobody turning them.",{"objectSelfMove"}},
{27,"Familiar Handwriting","SN","The notebook contains YOUR username.",{"playerNameText"}},
{28,"See-Through","SN","You can see the seat through the body.",{"seeThrough","invisibleLimb"}},
{29,"Click Click Click","SN","Get close and listen to the pen.",{"soundOdd"}},
{30,"Weightless Read","SN","A book that isn't resting in anyone's hands.",{"floatingObject"}},
{31,"Breathing Luggage","SN","A bag that breathes.",{"objectBreath"}},
{32,"Look Up","DL","Head tipped right back, face to the ceiling.",{"lookUp"}},
{33,"Balloon Head","DL","Head swells and shrinks as if breathing.",{"headPulse","headSize"}},
{34,"Dead Asleep","DL","Head dropped below the collar onto the chest.",{"headDrop"}},
{35,"Bad Playlist","SN","Listen to their headphones. Also visible without sound.",{"soundOdd"}},
{36,"Straight Reflection","SN","Asleep in the seat, awake in the reflection.",{"reflectAwake"}},
{37,"Back of the Head","SN","Reflection shows the wrong side of the head. The eyes sit on a separate part at the back.",{"reflectBackHead","faceOnBack"}},
{38,"Wandering Face","SN","Eyes and mouth slid towards one side of the head.",{"faceShift","faceOdd"}},
{39,"Ear to Ear","SN","A wide black grin from ear to ear.",{"faceOdd"}},
{40,"Sudden Stare","IM","Head snaps towards you every few seconds.",{"snapStare"}},
{41,"Neck Out","DL","Head isn't sitting on its neck.",{"headOffset"}},
{42,"Watching Glass","SN","The reflection looks straight at you.",{"reflectGaze"}},
{43,"Glass Face","SN","A face in the window above an empty seat.",{"glassFace"}},
{44,"Extra Hand","DL","An additional hand. Follow every hand back to a sleeve.",{"extraHand","extraLimb","looseSkin"}},
{45,"Wrong Knees","DL","Knees bend the wrong way.",{"kneeDir"}},
{46,"Loose Wrist","DL","Watch the hands closely: the wrist behaves abnormally.",{"wristWobble","wristBend"}},
{47,"Wrong Way Round","IM","Faces the wrong way compared with the other seats.",{"facingWrong"}},
{48,"Uneven","DL","Arms and legs aren't proportioned consistently.",{"uneven"}},
{49,"Out of Body","SN","A grey copy leans sideways out of the body.",{"outOfBody","looseSkin"}},
{50,"Night Stand","SN","Behaves differently when the lights go out.",{"nightChange"}},
{51,"Afterglow","SN","Stays faintly lit when everyone else goes dark.",{"glow"}},
{52,"Night Eyes","SN","Red glowing eyes in the dark.",{"redGlow"}},
{53,"Shuffle","SN","People or objects swapped places or vanished. Remember the layout.",{"objectMoved","seatJump"}},
{54,"Off Beat","EV","67 event: others alternate their hands, this one moves both together.",{"handSync"},"67"},
{55,"The Runner","EV","RUN event: red wagon, someone runs down the aisle.",{"running"},"run"},
{56,"Ceiling Crawler","EV","Empty or Not?: the wagon looks empty. Look up.",{"ceiling"},"empty"},
{57,"Fare Dodger","EV","Ticket Check: the one who doesn't like being asked for a ticket.",{"noTicket","flinch"},"ticket"},
{58,"Uninvited","EV","Happy Birthday: everyone claps, this one keeps both hands on the lap.",{"stillInCrowd"},"birthday"},
{59,"Misprint","EV","Clones: the one with a different detail. It looks around.",{"cloneOdd","lookAround"},"clones"},
{60,"Light Sleeper","EV","Night Shift: pretends to sleep but its head follows you.",{"headFollow"},"nightshift"},
{61,"Still Breathing","EV","Frozen: cold blue wagon, one chest keeps moving.",{"movesInFreeze"},"frozen"},
{62,"Doppelganger","EV","Looks like your own avatar.",{"lookalike"},"doppel"},
{63,"Display Model","EV","Mannequins: the figure that breathes.",{"movesInFreeze"},"mannequins"},
{64,"Tall Order","DL","Unusually tall (inferred from the name).",{"tall"}},
{68,"Wrong End","IM","Pen held with the wrong end on the page.",{"propWrongWay"}},
{"65-69","Upside Cup","IM","A cup used upside down (case number unconfirmed).",{"propWrongWay"}},
{"?","Leg Swap","IM","Legs crossed, then the leg on top switches sides.",{"legSwap"}},
{"?","Idle Swap","IM","Switches what it's doing (a different idle) while you watch.",{"idleSwap"}},
{"?","Afterimage","SN","Ghost copies of the body trail behind it.",{"outOfBody","seeThrough"}},
{"?","Hitchhiker","EV","Parasite: the body the parasite just landed in.",{"idleSwap","twitch"},"parasite"},
{"?","Dead Stop","EV","Knocks you down: mash to get up, it runs at you.",{"running","standUp"},"chase"},
{"?","The Ambush","EV","Ambush: one passenger waits to jump you (a fight with a key to press).",{"standUp","snapStare"},"ambush"},
{"65-69","Undocumented","?","Cases 65, 66, 67 and 69 aren't fully documented. Seen in play: a limb turning invisible (always the anomaly, often in Flashlight), standing up when no event asks for it.",{"invisibleLimb","standUp"}},
}
local fW,bB={},{}
for _,c in U(Ax)do
local eF={
id=c[1],name=c[2],cat=c[3],category=a9[c[3]],
clue=c[4],tells=c[5],event=c[6],
}
_a(fW,eF)
if _z(c[1])=="number"then
bB[c[1]]=eF
end
bB[c[2]]=eF
end
local function qA(eF)
if not eF then
return"Unknown"
end
local id=_z(eF.id)=="number"and _c("Case %02d",eF.id)or("Case ".._d(eF.id))
return id.." · "..eF.name.." ("..eF.category..")"
end
local lM={
{key="lights",name="Lights Out",words={"LIGHTS OUT"}},
{key="frozen",name="Frozen",words={"FROZEN","ONE CHEST STILL MOVES"}},
{key="trust",name="Don't Shoot Anyone",words={"DON'T SHOOT ANYONE","DONT SHOOT ANYONE","DON\u{2019}T SHOOT ANYONE","TRUST ME"}},
{key="birthday",name="Happy Birthday",words={"HAPPY BIRTHDAY","NOT EVERYONE IS CELEBRATING"}},
{key="67",name="67",words={"67"},exact=true},
{key="run",name="RUN",words={"RUN","RUN!"},exact=true},
{key="empty",name="Empty or Not?",words={"EMPTY OR NOT"}},
{key="ticket",name="Ticket Check",words={"TICKET CHECK"}},
{key="clones",name="Clones",words={"CLONES","SAME FACE. ALMOST"}},
{key="nightshift",name="Night Shift",words={"NIGHT SHIFT","ONLY PRETENDING"}},
{key="mannequins",name="Mannequins",words={"MANNEQUINS"}},
{key="upsidedown",name="Upside Down",words={"UPSIDE DOWN"}},
{key="parasite",name="Parasite",words={"PARASITE"}},
{key="brake",name="Emergency Brake",words={"EMERGENCY BRAKE"}},
{key="decoupling",name="Decoupling",words={"DECOUPLING"}},
{key="doppel",name="Doppelganger",words={"DOPPELGANGER","DOPPELG\u{00C4}NGER","FAMILIAR FACE"},soft=true},
{key="flashlight",name="Flashlight",words={"FLASHLIGHT"}},
{key="chase",name="Chase",words={"CHASE","CHASE!"},exact=true},
{key="ambush",name="Ambush",words={"AMBUSH"}},
{key="coldsnap",name="Cold Snap",words={"COLD SNAP","THE HEATING IS DEAD"}},
{key="candlelight",name="Candlelight",words={"CANDLELIGHT","WATCH THE FLAMES"}},
{key="krampus",name="Krampus Night",words={"KRAMPUS NIGHT"}},
{key="theyseeyou",name="They See You (removed in v1.6)",words={"THEY SEE YOU"}},
}
local bI={}
for _,ev in U(lM)do
bI[ev.key]=ev
end
local xL={"whisper","murmur","crack","bone","glitch","static","distort"}
local ih={
success={"ELIMINATED","ANOMALY DISCOVERED","NEW ANOMALY","CORRECT","CLEARED","WELL DONE"},
failure={"WRONG","HUMAN","MISTAKE","INCORRECT","NOT AN ANOMALY","LIFE LOST"},
timeout={"TIME'S UP","TIME UP","TOO LATE","MISSED"},
}
local rj={
{family="hands",words={"ARM","HAND","WRIST","FINGER","SLEEVE"}},
{family="head",words={"HEAD","NECK","FACE","COLLAR","EYES","GRIN"}},
{family="legs",words={"LEG","KNEE","FEET","FOOT"}},
{family="reflection",words={"REFLECTION","WINDOW","GLASS","MIRROR"}},
{family="dark",words={"DARK","LIGHTS","GLOW"}},
{family="sound",words={"LISTEN","SOUND","HEAR","WHISPER","MUSIC"}},
{family="motion",words={"MOVE","LOOK AWAY","TURN","TWITCH","SEAT"}},
{family="objects",words={"PHONE","CUP","BOOK","BAG","PAPER","PEN","SANDWICH","TICKET","WATCH"}},
}
local gH={cache=_q({},{__mode="k"}),now=0}
function gH.changedAt(aX)
local c=gH.cache[aX]
return c and c.changedAt or-100
end
local function oF(aP,aX)
local p=aP.Parent
while p and p~=aX do
if p:IsA("Accessory")or p:IsA("Tool")then
return true
end
p=p.Parent
end
return false
end
local function gY(a,b)
return _k(a.R-b.R)+_k(a.G-b.G)+_k(a.B-b.B)
end
local function Cg(c)
return c.R>.6 and c.G<.35 and c.B<.35
end
local function iK(p)
return p.Size.X*p.Size.Y*p.Size.Z
end
local function h6(j,CB)
if j and j:IsA("JointInstance")and j.Part0 then
return(j.Part0.CFrame*j.C0).Position
end
return CB.Position
end
local xQ={
phone={"phone","mobile","cell","smartphone"},
cup={"cup","mug","coffee","tea","drink","cocoa","cacao","chocolate","eggnog","cider","thermos"},
book={"book","novel","notebook","journal","diary"},
paper={"paper","newspaper","magazine","page"},
bag={"bag","luggage","suitcase","briefcase","backpack","purse"},
pen={"pen","pencil","marker"},
food={"sandwich","burger","food","bread","lunch","snack"},
ticket={"ticket"},
pole={"pole","rail"},
headphones={"headphone","earphone","headset"},
watch={"watch"},
}
local xS={"headphones","phone","ticket","food","cup","book","paper","pen","bag","watch","pole"}
local function z2(aP)
for _,d in U(aP:GetDescendants())do
if d:IsA("SurfaceGui")or d:IsA("SurfaceLight")then
return true
end
if d:IsA(_T)and d.Material==Enum.Material.Neon then
return true
end
end
return false
end
local function dW(aP,aR)
local n=_m(aP.Name.." "..aR.Name)
for _,ak in U(xS)do
for _,w in U(xQ[ak])do
if _b(n,w,1,true)then
return ak
end
end
end
local s=aR.Size
local EL={s.X,s.Y,s.Z}
_t(EL)
local a,b,c=EL[1],EL[2],EL[3]
if c<1 and a<.25*c and z2(aP)then
return"phone"
end
if aR:IsA("Part")and aR.Shape==Enum.PartType.Cylinder and c<1.3 then
return"cup"
end
if c<1.1 and a<.15 and b<.15 then
return"pen"
end
if a<.12 and c>.9 then
return"paper"
end
if a<.45 and c<=1.6 and b>.5 then
return"book"
end
if c>3 and a<.45 then
return"pole"
end
if a*b*c>.8 and c<4 then
return"bag"
end
return"object"
end
local function EQ(bO,aR)
local FT={}
local p=aR
while p and bO.parentOf[p]~=nil do
_a(FT,1,p)
if p==bO.base then
break
end
p=bO.parentOf[p]
end
return FT
end
function gH.analyze(aX)
local bi,oS,hg,ni,hO={},{},{},{},{}
for _,d in U(aX:GetDescendants())do
if d:IsA(_T)then
if not oF(d,aX)then
_a(bi,d)
oS[d]=true
end
elseif d:IsA("JointInstance")or d:IsA("WeldConstraint")then
_a(hg,d)
elseif d:IsA("Light")then
_a(ni,d)
elseif d:IsA("Accessory")then
_a(hO,d)
end
end
if#bi<2 then
return nil
end
local qM={}
for _,p in U(bi)do
qM[p]={}
end
for _,j in U(hg)do
local a,b=j.Part0,j.Part1
if a and b and a~=b and oS[a]and oS[b]then
_a(qM[a],{part=b,joint=j})
_a(qM[b],{part=a,joint=j})
end
end
local h9=aX:FindFirstChildOfClass("Humanoid")
local bF=(h9 and h9.RootPart)or aX.PrimaryPart
if bF and not oS[bF]then
bF=nil
end
local d6,ag
for _,p in U(bi)do
if p~=bF or#qM[p]>=3 then
local s=#qM[p]*1000+iK(p)
if not ag or s>ag then
d6,ag=p,s
end
end
end
if not d6 or#qM[d6]<2 then
local a0=aX:FindFirstChild(_0)
local t2=aX:FindFirstChild(_W)or aX:FindFirstChild("Torso")
if a0 and t2 and a0:IsA(_T)and t2:IsA(_T)then
return{
torso=t2,head=a0,root=bF or t2,arms={},legs={},props={},hands={},
body=bi,loose=0,handCount=0,limbCount=0,skin=a0.Color,
lights=ni,accessories=hO,fallback=true,faces={},
}
end
return nil
end
bF=bF or d6
local eV={[d6]=true,[bF]=true}
local tv=iK(d6)
for _,ac in U({qM[d6],qM[bF]})do
for _,n in U(ac)do
if#qM[n.part]>=3 and iK(n.part)>=tv*.15 then
eV[n.part]=true
end
end
end
local aC,B9={},{}
for c in _f(eV)do
for _,n in U(qM[c])do
local L=n.part
if not eV[L]and not aC[L]then
local bO={base=L,joint=n.joint,parts={},leaves={},parentOf={[L]=c},jointOf={[L]=n.joint}}
aC[L]=true
local Bt,qi={L},1
while qi<=#Bt do
local p=Bt[qi]
qi=qi+1
_a(bO.parts,p)
local j5=0
for _,e in U(qM[p])do
local q=e.part
if not eV[q]and not aC[q]then
aC[q]=true
bO.parentOf[q]=p
bO.jointOf[q]=e.joint
_a(Bt,q)
j5=j5+1
end
end
if j5==0 then
_a(bO.leaves,p)
end
end
_a(B9,bO)
end
end
end
local rM=aX:FindFirstChild(_0)
local hj,nB
for _,bO in U(B9)do
local gU=d6.CFrame:PointToObjectSpace(bO.base.Position)
local s=gU.Y-1.5*_k(gU.X)
if rM and table.find(bO.parts,rM)then
s=s+1000
end
if not nB or s>nB then
hj,nB=bO,s
end
end
if not hj then
return nil
end
local a0=hj.base
for _,p in U(hj.parts)do
if iK(p)>iK(a0)then
a0=p
end
end
local sJ=a0.Color
local function p7(p,fa,bA)
local DE=(bA and gY(bA.Color,sJ)<.05)and .12 or .35
return not(fa and fa:IsA("Motor6D"))
and gY(p.Color,sJ)>DE
and iK(p)<tv*.2
end
local aZ={
root=bF,torso=d6,head=a0,skin=sJ,lights=ni,accessories=hO,
arms={},legs={},props={},body={},hands={},handCount=0,loose=0,faces={},
neckJoint=hj.joint,neckBase=hj.base,
}
local function qg(p,bO)
local sz=p.Size
local lo,hi=_l(sz.X,sz.Y,sz.Z),_e(sz.X,sz.Y,sz.Z)
if hi<=0 or lo/hi<.3 then
return false
end
return gY(p.Color,sJ)<.25 or gY(p.Color,bO.base.Color)<.12
end
local kp={}
for _,bO in U(B9)do
if bO~=hj then
if#bO.parts<=2 and p7(bO.base,bO.joint)then
for _,p in U(bO.parts)do
_a(aZ.props,{part=p,holder=nil,kind=dW(p,p)})
kp[p]=true
end
else
local nE={}
for _,ei in U(bO.leaves)do
if ei~=bO.base and p7(ei,bO.jointOf[ei],bO.parentOf[ei])then
kp[ei]=true
local bA=bO.parentOf[ei]
bO.propHolder=bO.propHolder or bA
_a(aZ.props,{part=ei,holder=bA,kind=dW(ei,ei)})
else
_a(nE,ei)
end
end
for _,ei in U(bO.leaves)do
local bA=kp[ei]and bO.parentOf[ei]
if bA and bA~=bO.base and not table.find(nE,bA)then
local rI=true
for q,I3 in _f(bO.parentOf)do
if I3==bA and not kp[q]then
rI=false
end
end
if rI then
_a(nE,bA)
end
end
end
if#nE>=1 then
local he,lD={},{}
local function ER(bA)
for _,dJ in U(nE)do
local q,Hn=bO.parentOf[dJ],0
while q and Hn<12 do
if q==bA and qg(dJ,bO)then
return true
end
q,Hn=bO.parentOf[q],Hn+1
end
end
return false
end
for _,e in U(nE)do
if qg(e,bO)then
_a(he,e)
else
_a(lD,e)
local bA=bO.parentOf[e]
if bA and bA~=bO.base and qg(bA,bO)and not table.find(he,bA)and not ER(bA)then
_a(he,bA)
end
end
end
if#he==0 then
he[1]=_u(lD,1)
end
for _,e in U(lD)do
kp[e]=true
_a(aZ.props,{part=e,holder=bO.parentOf[e],kind=dW(e,e)})
end
nE=he
end
if#nE==0 then
_a(nE,bO.propHolder or bO.base)
end
bO.ends=nE
bO.endPart=nE[1]
bO.chain=EQ(bO,bO.endPart)
local nO=h6(bO.joint,bO.base)
local gU=d6.CFrame:PointToObjectSpace(nO)
bO.attach=nO
bO.side=gU.X<0 and"L"or"R"
if gU.Y>-d6.Size.Y*.25 then
_a(aZ.arms,bO)
aZ.handCount=aZ.handCount+#nE
for _,e in U(nE)do
_a(aZ.hands,{part=e,side=bO.side,limb=bO})
end
else
_a(aZ.legs,bO)
end
end
end
end
aZ.limbCount=#aZ.arms+#aZ.legs
for _,p in U(bi)do
if not kp[p]and(p~=bF or bF==d6)then
_a(aZ.body,p)
end
if not eV[p]and not aC[p]and gY(p.Color,sJ)<.35 then
aZ.loose=aZ.loose+1
end
end
for _,cI in U(hO)do
local h=cI:FindFirstChildWhichIsA(_T)
if h then
_a(aZ.props,{part=h,holder=nil,kind=dW(cI,h),accessory=true})
end
end
for _,d in U(a0:GetChildren())do
if d:IsA("Decal")then
_a(aZ.faces,d)
end
end
aZ.sideFaces={}
local hr=a0.Size.Magnitude
for _,p in U(bi)do
if p~=a0 and p~=d6 and not p:FindFirstAncestorOfClass("Accessory")and(p.Position-a0.Position).Magnitude<hr*.6 then
for _,d in U(p:GetChildren())do
if d:IsA("Decal")then
_a(aZ.sideFaces,d)
end
end
end
end
aZ.mesh=a0:FindFirstChildOfClass(_3)
return aZ
end
function gH.get(aX)
local c=gH.cache[aX]
if c and not c.dirty then
return c.info
end
if not c then
c={dirty=true}
gH.cache[aX]=c
local function B1(aP)
if aP:IsA(_T)or aP:IsA("JointInstance")or aP:IsA("WeldConstraint")or aP:IsA("Accessory")or aP:IsA("Decal")then
c.dirty=true
end
if aP:IsA(_T)or aP:IsA("JointInstance")then
c.changedAt=gH.now
end
end
aX.DescendantAdded:Connect(B1)
aX.DescendantRemoving:Connect(B1)
end
local ok,aZ=_j(gH.analyze,aX)
c.info=ok and aZ or nil
c.dirty=false
return c.info
end
function gH.describe(aZ)
if not aZ then
return"No usable body found"
end
if aZ.fallback then
return"Rig: no joints, so it used the parts named Head and Torso"
end
return _c("Rig: %d arms, %d legs, %d hands, %d props, %d loose skin parts",
#aZ.arms,#aZ.legs,aZ.handCount,#aZ.props,aZ.loose)
end
local cJ={set={},list={},dirty=true,exclude={}}
local function vQ(aP)
if aP:IsA("Humanoid")or aP:IsA("AnimationController")then
local m=aP.Parent
if m and m:IsA(_Y)and not cJ.set[m]and not cm:GetPlayerFromCharacter(m)then
cJ.set[m]=true
cJ.dirty=true
end
end
end
local lH={set={}}
local nR={set={}}
local function kP(aP)
vQ(aP)
if aP:IsA("Sound")then
lH.set[aP]=true
elseif aP:IsA("TextLabel")or aP:IsA("TextBox")or aP:IsA("TextButton")then
nR.set[aP]=true
end
end
for _,d in U(_v:GetDescendants())do
kP(d)
end
_a(aj,_v.DescendantAdded:Connect(kP))
_a(aj,_v.DescendantRemoving:Connect(function(aP)
if cJ.set[aP]then
cJ.set[aP]=nil
cJ.dirty=true
end
lH.set[aP]=nil
nR.set[aP]=nil
end))
local function vM(m)
for _,ex in U(cJ.exclude)do
if ex.Parent and m:IsDescendantOf(ex)then
return true
end
end
return false
end
function cJ.inScope(m,eh,vz)
local aM=m
while aM.Parent and aM.Parent~=_v do
aM=aM.Parent
end
if aM.Parent==_v and _r(aM.Name,1,7)=="FTAHub_"then
return true
end
if vz then
return false
end
if eh and#eh:GetChildren()>0 then
return m:IsDescendantOf(eh)
end
return true
end
function cJ:List()
local ad=_g()
local vz=cJ.lobbyNow and cJ.lobbyNow()or false
if self.dirty or vz~=self.lastLobby or ad-(self.builtAt or 0)>1 then
local ac={}
local eh=_v:FindFirstChild("Runs")
for m in _f(self.set)do
if m:IsDescendantOf(_v)and not cm:GetPlayerFromCharacter(m)and cJ.inScope(m,eh,vz)then
_a(ac,m)
end
end
self.list,self.dirty,self.builtAt,self.lastLobby=ac,false,ad,vz
end
return self.list
end
function cJ:Nearest(vm,hV,pE)
local bj=_v.CurrentCamera
if not bj then
return{}
end
local pL=bj.CFrame.Position
local aw,e3,dT={},{},nil
for _,m in U(self:List())do
if not vM(m)and not(pE and pE[m])then
local dI=gH.get(m)
if dI then
local d=(dI.torso.Position-pL).Magnitude
local x={model=m,rig=dI,dist=d}
if not hV or d<=hV then
_a(aw,x)
else
e3[#e3+1]=x
end
if not dT or d<dT.dist then
dT=x
end
end
end
end
for _,x in U(e3)do
if x.model.Parent==dT.model.Parent then
aw[#aw+1]=x
end
end
_t(aw,function(a,b)
return a.dist<b.dist
end)
if vm then
for i=#aw,vm+1,-1 do
aw[i]=nil
end
end
return aw
end
local function u4(aP)
local m=aP:FindFirstAncestorOfClass(_Y)
while m do
if cJ.set[m]then
return m
end
m=m.Parent and m.Parent:FindFirstAncestorOfClass(_Y)
end
return nil
end
function lH:Playing()
local aw={}
for s in _f(self.set)do
if s.Parent and s.IsPlaying and s.Volume>.05 then
local jc=s.Parent
local dN
if jc:IsA(_T)then
dN=jc.Position
elseif jc:IsA("Attachment")then
dN=jc.WorldPosition
end
if dN then
_a(aw,{sound=s,pos=dN,id=s.SoundId,loud=s.PlaybackLoudness,owner=u4(s)})
end
end
end
return aw
end
local as={
set={},visible={},fresh={},hubGui=nil,
wagonNumber=nil,category=nil,categoryAt=0,
families={},familiesAt=0,eventHits={},caseSeen=nil,caseSeenAt=0,
outcome=nil,outcomeAt=0,
}
local function og(aP)
if aP:IsA("TextLabel")or aP:IsA("TextButton")then
as.set[aP]=true
end
end
local fZ=af:WaitForChild("PlayerGui")
for _,d in U(fZ:GetDescendants())do
og(d)
end
_a(aj,fZ.DescendantAdded:Connect(og))
_a(aj,fZ.DescendantRemoving:Connect(function(aP)
as.set[aP]=nil
end))
local function qj(e5)
if not e5.Visible or e5.TextTransparency>.9 then
return false
end
local p=e5.Parent
local cg=0
while p and cg<12 do
if p:IsA("ScreenGui")then
return p.Enabled
end
if p:IsA("GuiObject")and not p.Visible then
return false
end
p=p.Parent
cg=cg+1
end
return true
end
local function pj(s)
s=_P(s)
s=_o(s,"<[^>]->","")
s=_o(s,"^%s+","")
s=_o(s,"%s+$","")
return s
end
local function hN(ax,ec)
for _,w in U(ec)do
if _b(ax,w,1,true)then
return w
end
end
return nil
end
local function yU(ax,Gw)
local i,j=_b(ax,Gw,1,true)
if not i then
return ax
end
return _r(ax,1,i-1).." ".._r(ax,j+1)
end
function as:Ignored(e5)
for _,g in U(self.ignore or{})do
if e5:IsDescendantOf(g)then
return true
end
end
return false
end
function as:Poll()
local ad=_g()
local hH,cF={},{}
for e5 in _f(self.set)do
if e5.Parent and not(self.hubGui and e5:IsDescendantOf(self.hubGui))and not self:Ignored(e5)then
local oC=e5.Text
if oC~=""and#oC<=120 and qj(e5)then
local t=pj(oC)
hH[t]=true
if not self.visible[t]then
_a(cF,t)
end
end
end
end
self.visible=hH
self.fresh=cF
for _,ev in U(lM)do
for _,w in U(ev.words)do
local b6=false
if ev.exact then
b6=hH[w]==true
else
for t in _f(hH)do
if _b(t,w,1,true)then
b6=true
break
end
end
end
if b6 then
self.eventHits[ev.key]=ad
end
end
end
for _,t in U(cF)do
local n=_i(t,"^%s*WAGON%s*#?%s*(%d+)%s*$")
if n and not self.fromGame then
self.wagonNumber=_s(n)
end
local uE=(#t<=48 and _b(t,"KEEN",1,true))or(#t<=32 and(_b(t,"TYPE",1,true)or _b(t,"SCAN",1,true)))
for db,ah in _f(a9)do
if db~="?"and(t==_P(ah)or(uE and _b(t,_P(ah),1,true)))then
self.category,self.categoryAt=db,ad
self.categoryFrom=uE and"keen"or"scanner"
end
end
if#t>12 then
local fT={}
for _,hf in U(rj)do
if hN(t,hf.words)then
fT[hf.family]=true
end
end
if next(fT)then
self.families,self.familiesAt=fT,ad
end
end
local eU=t
for _,c in U(fW)do
if c.cat~="?"and#c.name>3 and _b(t,_P(c.name),1,true)then
self.caseSeen,self.caseSeenAt=c,ad
eU=yU(eU,_P(c.name))
end
end
for ak,ec in _f(ih)do
if t~="CORRECT"and t~="WRONG"and not _b(t,"YOU MISSED ONE",1,true)and hN(eU,ec)then
self.outcome,self.outcomeAt=ak,ad
end
end
end
end
function as:EventStrength(au,sA)
local t=self.eventHits[au]
if not t then
return 0
end
local ie=_g()-t
sA=sA or 40
if ie>sA then
return 0
end
return 1-ie/sA*.5
end
local wq={level=0,baseline=nil,dark=false,darkSince=0,tint=nil,upsideDown=false,lights={}}
function wq:Update()
local L=eZ
local MZ=(L.ClockTime>6.5 and L.ClockTime<17.5)and 1 or .25
local jO=ku(L.Ambient)+.5*ku(L.OutdoorAmbient)+.15*L.Brightness*MZ
for _,kN in U(self.lights)do
if kN.Parent and kN.Enabled then
jO=jO+kN.Brightness*.3*_l(kN.Range/12,1)
end
end
jO=jO*(2^L.ExposureCompensation)
self.level=jO
if not self.dark then
self.baseline=self.baseline and(self.baseline+(jO-self.baseline)*.05)or jO
end
local DO=self.dark
self.dark=self.baseline~=nil and self.baseline>.05 and jO<self.baseline*.45
if self.dark and not DO then
self.darkSince=_g()
end
self.tint=nil
local bj=_v.CurrentCamera
for _,r5 in U({eZ,bj})do
if r5 then
for _,fx in U(r5:GetChildren())do
if fx:IsA("ColorCorrectionEffect")and fx.Enabled then
local c=fx.TintColor
if c.R>.75 and c.G<.55 and c.B<.55 then
self.tint="red"
elseif c.B>.75 and c.R<.7 then
self.tint="blue"
elseif fx.Saturation<=-.9 and not self.tint then
self.tint="grey"
end
end
end
end
end
self.upsideDown=bj~=nil and bj.CFrame.UpVector.Y<-.3
end
local dO={items={},list={},windows={},vanished={}}
local function nw(aP)
return(as.hubGui and aP:IsDescendantOf(as.hubGui))or vM(aP)
end
function dO:Scan(tZ,hV)
local gy=OverlapParams.new()
gy.FilterType=Enum.RaycastFilterType.Exclude
gy.FilterDescendantsInstances={af.Character}
gy.MaxParts=1500
local ok,bi=_j(_v.GetPartBoundsInRadius,_v,tZ,hV,gy)
if not ok then
return
end
local oP,ni,x1={},{},{}
for _,p in U(bi)do
local kN=p:FindFirstChildWhichIsA("Light")
if kN then
_a(ni,kN)
end
if not u4(p)and not nw(p)then
local s=p.Size
local G8=_e(s.X,s.Y,s.Z)
local Lg=_l(s.X,s.Y,s.Z)
if(p.Material==Enum.Material.Glass or(p.Transparency>.15 and p.Transparency<.95))and Lg<.6 and G8>2 then
_a(x1,p)
elseif G8<=4 and G8>=.15 and p.Transparency<.98 then
local aP=p
local eB=p.Parent
if eB and eB:IsA(_Y)and eB~=_v then
local MR,JI=_j(eB.GetExtentsSize,eB)
if MR and _e(JI.X,JI.Y,JI.Z)<=5 then
aP=eB
end
end
if not oP[aP]then
oP[aP]=p
end
end
end
end
wq.lights=ni
self.windows=x1
for aP,aR in _f(oP)do
if not self.items[aP]then
self.items[aP]={
inst=aP,part=aR,kind=dW(aP,aR),
vol0=iK(aR),samples=0,self=0,breath=0,moved=0,
sizes={},wasVisible=true,
}
end
end
local ac={}
for aP,it in _f(self.items)do
if not aP.Parent then
if not it.wasVisible then
_a(self.vanished,{pos=it.lastPos,kind=it.kind,t=_g()})
end
self.items[aP]=nil
elseif not oP[aP]and it.lastPos and(it.lastPos-tZ).Magnitude>hV+5 then
self.items[aP]=nil
else
_a(ac,it)
end
end
_t(ac,function(a,b)
return(a.part.Position-tZ).Magnitude<(b.part.Position-tZ).Magnitude
end)
for i=#ac,81,-1 do
ac[i]=nil
end
self.list=ac
for i=#self.vanished,1,-1 do
if _g()-self.vanished[i].t>30 then
_u(self.vanished,i)
end
end
end
local function jL(dN,Bl,El)
local ag,mD=nil,El
for _,r in U(Bl)do
for _,h in U(r.rig.hands)do
local d=(h.part.Position-dN).Magnitude
if d<mD then
ag,mD=r,d
end
end
end
return ag,mD
end
function dO:Track(dt,jB,Bl)
local gy=RaycastParams.new()
gy.FilterType=Enum.RaycastFilterType.Exclude
for _,it in U(self.list)do
local aR=it.part
if aR.Parent then
it.samples=it.samples+1
local dN=aR.Position
local bA=jL(dN,Bl,1.4)
it.holder=bA and bA.model or nil
local Ef=jL(dN,Bl,3)
local hH=jB.visible(dN)
if it.lastPos then
local Jh=(dN-it.lastPos).Magnitude
local pF=(not bA and not Ef)and Jh or 0
if it.inst:IsA(_Y)then
local gU=0
it.relPose=it.relPose or{}
for _,sp in U(it.inst:GetDescendants())do
if sp:IsA(_T)and sp~=aR then
local cf=aR.CFrame:ToObjectSpace(sp.CFrame)
local hW=it.relPose[sp]
if hW then
local d=hW:ToObjectSpace(cf)
local _,gO=d:ToAxisAngle()
gU=gU+d.Position.Magnitude+_k(gO)
end
it.relPose[sp]=cf
end
end
if not bA then
pF=pF+gU
end
end
it.self=it.self*.85+_l(pF/_e(dt,.05),5)*.15
if hH and not it.wasVisible and not bA and it.lastSeenPos and(dN-it.lastSeenPos).Magnitude>.8 then
it.moved=1
end
end
_a(it.sizes,iK(aR))
if#it.sizes>16 then
_u(it.sizes,1)
end
if#it.sizes>=8 then
local gL,Gj=0,0
for _,v in U(it.sizes)do
gL=gL+v
end
gL=gL/#it.sizes
for _,v in U(it.sizes)do
Gj=Gj+(v-gL)^2
end
it.breath=_Q(Gj/#it.sizes)/_e(gL,1e-3)
end
if it.kind=="book"or it.kind=="paper"then
if it.samples%4==1 then
gy.FilterDescendantsInstances={it.inst,af.Character}
local b6=_v:Raycast(dN,_x(0,-3,0),gy)
it.gap=b6 and(dN.Y-aR.Size.Y/2-b6.Position.Y)or 3
end
local dT=jL(dN,Bl,4)
it.floating=(not bA)and dT~=nil and(it.gap or 0)>.35
else
it.floating=false
end
if hH then
it.lastSeenPos=dN
end
it.wasVisible=hH
it.lastPos=dN
end
end
end
local dC={planes={},twinOf={},realOf={},isReflection={},missing={},orphans={},viewport=0}
local function vf(p,n,d)
return p-2*(n:Dot(p)-d)*n
end
local function te(v,n)
return v-2*n:Dot(v)*n
end
local function l7(dI)
return _c("%d:%d:%d:%d",#dI.body,#dI.arms,#dI.legs,_p(dI.torso.Size.Y*10+.5))
end
local function zN(hZ,n)
for _,w in U(dO.windows)do
if w.Parent then
local s=w.Size
local AR=_x(1,0,0)
if s.Y<=s.X and s.Y<=s.Z then
AR=_x(0,1,0)
elseif s.Z<=s.X and s.Z<=s.Y then
AR=_x(0,0,1)
end
local wn=w.CFrame:VectorToWorldSpace(AR)
if _k(wn:Dot(n))>.9 and _k(n:Dot(w.Position-hZ))<1.5 then
return true
end
end
end
return false
end
function dC:Update(b3,HO)
self.twinOf,self.realOf,self.isReflection,self.missing,self.orphans={},{},{},{},{}
local mB={}
for i=1,#b3 do
local a=b3[i]
a.sig=a.sig or l7(a.rig)
for j=i+1,#b3 do
local b=b3[j]
b.sig=b.sig or l7(b.rig)
if a.sig==b.sig then
local pa,pb=a.rig.torso.Position,b.rig.torso.Position
local gC=pb-pa
local hq=_x(gC.X,0,gC.Z)
if _k(gC.Y)<1.5 and hq.Magnitude>1.2 and hq.Magnitude<30 then
local n=hq.Unit
local hZ=(pa+pb)/2
if n:Dot(HO-hZ)<0 then
n=-n
end
local d=n:Dot(hZ)
local BH=false
for _,c in U(mB)do
if c.n:Dot(n)>.97 and _k(c.d-d)<.8 then
_a(c.pairs,{a=a,b=b})
BH=true
break
end
end
if not BH then
_a(mB,{n=n,d=d,mid=hZ,pairs={{a=a,b=b}}})
end
end
end
end
end
_t(mB,function(x,y)
return#x.pairs>#y.pairs
end)
local hR={}
self.planes={}
for _,c in U(mB)do
if#self.planes>=2 then
break
end
if#c.pairs>=2 and zN(c.mid,c.n)then
local g9={n=c.n,d=c.d,maxDist=0,count=0}
for _,pr in U(c.pairs)do
local da=c.n:Dot(pr.a.rig.torso.Position)-c.d
local g8,wN=pr.a,pr.b
if da<0 then
g8,wN=pr.b,pr.a
end
if not hR[g8.model]and not hR[wN.model]then
local ht=(vf(g8.rig.torso.Position,c.n,c.d)-wN.rig.torso.Position).Magnitude
if ht<1.5 then
hR[g8.model],hR[wN.model]=true,true
self.twinOf[g8.model]=wN
self.realOf[wN.model]=g8
self.isReflection[wN.model]=true
g9.count=g9.count+1
g9.maxDist=_e(g9.maxDist,c.n:Dot(g8.rig.torso.Position)-c.d)
end
end
end
if g9.count>=2 then
_a(self.planes,g9)
end
end
end
for _,g9 in U(self.planes)do
for _,e in U(b3)do
local m=e.model
if not hR[m]then
local hG=g9.n:Dot(e.rig.torso.Position)-g9.d
if hG>0 and hG<=g9.maxDist+1 then
self.missing[m]=true
elseif hG<0 and-hG<=g9.maxDist+1 then
self.orphans[m]=true
self.isReflection[m]=true
end
end
end
end
if _g()-(self.viewportAt or-10)<5 then
return
end
self.viewportAt=_g()
local aS=0
for _,bF in U({fZ,_v})do
for _,vp in U(bF:GetDescendants())do
if vp:IsA("WorldModel")then
for _,m in U(vp:GetChildren())do
if m:IsA(_Y)and(m:FindFirstChildOfClass("Humanoid")or m:FindFirstChildOfClass("AnimationController"))then
aS=aS+1
end
end
end
end
end
self.viewport=aS
end
function dC:Compare(e)
local kG=self.twinOf[e.model]
if not kG then
return nil
end
local g9
for _,p in U(self.planes)do
local d=p.n:Dot(e.rig.torso.Position)-p.d
if d>0 then
g9=p
end
end
if not g9 then
return nil
end
local rh,th=e.rig.head,kG.rig.head
local td=te(rh.CFrame.LookVector,g9.n)
local B4=_C(math.acos(_B(td:Dot(th.CFrame.LookVector),-1,1)))
local function ha(dI)
local gU=dI.torso.CFrame:ToObjectSpace(dI.head.CFrame)
return _C(math.asin(_B(gU.LookVector.Y,-1,1)))
end
local bj=_v.CurrentCamera
local gE=(bj.CFrame.Position-th.Position).Unit
return{
lookDiff=B4,
pitchDiff=ha(kG.rig)-ha(e.rig),
twinGaze=th.CFrame.LookVector:Dot(gE),
realGaze=rh.CFrame.LookVector:Dot((bj.CFrame.Position-rh.Position).Unit),
twin=kG.model,
}
end
function dC:GlassFaces()
local aw={}
local CC,b5=0,0
for _,w in U(dO.windows)do
if w.Parent then
b5=b5+1
local yI=false
for _,d in U(w:GetChildren())do
if d:IsA("Decal")or d:IsA("SurfaceGui")then
yI=true
end
end
if yI then
CC=CC+1
_a(aw,w)
end
end
end
if b5>=3 and CC/b5>.4 then
aw={}
end
for m in _f(self.orphans)do
_a(aw,m)
end
return aw
end
local Aq={
{"extraHand","An extra hand","hands",2.5},
{"extraLimb","An extra limb","hands",2.0},
{"looseSkin","A detached skin-coloured part","hands",1.6},
{"neckLong","Neck far too long","head",1.8},
{"headDrop","Head below the collar","head",2.2},
{"headOffset","Head off its neck","head",1.8},
{"owlNeck","Head turned too far","head",2.2},
{"lookUp","Head tipped back to the ceiling","head",2.0},
{"headSize","Head the wrong size","head",1.5},
{"headPulse","Head swelling and shrinking","head",2.2},
{"longArm","One arm far too long","hands",1.8},
{"uneven","Limbs not matching","hands",1.9},
{"wristBend","Wrist bent backwards","hands",1.8},
{"wristWobble","Wrist moving loosely","hands",1.4},
{"armCurl","Arm bending like rubber","hands",1.8},
{"handInBody","Hand inside the body","hands",2.4},
{"griefDrift","Hands slipping off the head","hands",1.4},
{"deepReach","Arm too deep in a bag","objects",1.8},
{"kneeDir","Knees bending the wrong way","legs",1.8},
{"legFold","Legs folded unnaturally","legs",1.6},
{"tall","Unusually tall","legs",1.8},
{"unseenMove","Moved while you looked away","motion",1.8},
{"copycat","Turns its head when you turn","motion",1.8},
{"snapStare","Head snaps towards you","motion",1.8},
{"headFollow","Head follows you","motion",1.8,"nightshift"},
{"twitch","Unnatural twitch","motion",1.6},
{"stutter","Movement skipping frames","motion",1.5},
{"seatJump","Changed seat","motion",2.0},
{"facingWrong","Facing the wrong way","motion",2.0},
{"movesInFreeze","Moving while everyone is frozen","motion",2.4,"freeze"},
{"stillInCrowd","Still while everyone moves","motion",2.2,"crowd"},
{"handSync","Hands together, not alternating","motion",2.2,"67"},
{"running","Running down the aisle","motion",2.0,"run"},
{"ceiling","On the ceiling","motion",2.6},
{"lookAround","Looking around","motion",1.2,"clones"},
{"cloneOdd","Different from the clones","head",2.0,"clones"},
{"screenAway","Phone screen facing away","objects",2.0},
{"phoneUpsideDown","Phone upside down at the ear","objects",2.0},
{"screenOdd","Odd phone screen","objects",1.6},
{"longSip","A sip that never ends","objects",1.8},
{"foodNotShrinking","Food not getting smaller","objects",1.8},
{"phantomWatch","Checking a watch that isn't there","objects",1.2},
{"propWrongWay","Object held the wrong way","objects",1.8},
{"playerNameText","Your name written nearby","objects",3.0},
{"noTicket","No ticket during Ticket Check","objects",1.8,"ticket"},
{"flinch","Reacting to the ticket check","motion",1.0,"ticket"},
{"hover","Floating above the seat","body",2.0},
{"seeThrough","See-through","body",2.4},
{"glow","Still lit in the dark","dark",2.2,"dark"},
{"redGlow","Red glow in the dark","dark",2.6,"darkSoft"},
{"nightChange","Changed when the lights went out","dark",1.8,"dark"},
{"faceOdd","A different face","head",1.8},
{"faceChange","Face changed","head",2.0},
{"faceShift","Face slid to one side","head",1.8},
{"skinOdd","Drained skin colour","body",1.8},
{"outOfBody","A copy leaning out of the body","body",2.6},
{"lookalike","Looks like you","body",2.8},
{"soundOdd","A sound only this one makes","sound",1.8},
{"noReflection","Missing from the reflection","reflection",2.6},
{"reflectAwake","Reflection awake, passenger asleep","reflection",2.4},
{"reflectBackHead","Reflection shows the back of the head","reflection",2.6},
{"reflectGaze","Reflection looking at you","reflection",2.4},
{"glassFace","A face in the window","reflection",2.6,nil,"object"},
{"objectSelfMove","Object moving by itself","objects",2.0,nil,"object"},
{"objectBreath","Object breathing","objects",2.2,nil,"object"},
{"floatingObject","Object not held by anyone","objects",1.8,nil,"object"},
{"objectMoved","Object moved while you looked away","objects",1.6,nil,"object"},
{"unlikeNormals","Unlike thousands of normal passengers","body",1.0},
{"invisibleLimb","A limb turned invisible","body",2.8},
{"faceOnBack","A face on the back of the head","head",2.8},
{"legSwap","Crossed legs switched sides","legs",2.2},
{"idleSwap","Switched to a different idle","motion",1.7},
{"standUp","Stood up outside an event","motion",2.0,"calm"},
{"gameMarker","The game's own anomaly marker","body",3.2},
}
local eN,cM={},{}
local aa,bT,bh={marks=_q({},{__mode="k"}),ctxEv={},CURSES={
Blackout="Blackout: dark wagons, look for glows",Crowd="Crowd: more passengers per wagon",
NoTell="No Tell: Tells are weaker, take your time",ShortFuse="Short Fuse: less time per wagon",
}},{Focus=_q({},{__mode="k"})},{list={}}
for i,t in U(Aq)do
local a8={key=t[1],label=t[2],family=t[3],prior=t[4],gate=t[5],subject=t[6]or"npc",index=i,cases={}}
eN[i]=a8
cM[a8.key]=a8
end
local fI=#eN
for _,c in U(fW)do
for _,tk in U(c.tells)do
local a8=cM[tk]
if a8 then
_a(a8.cases,c)
else
warn("[Find the Anomaly Hub] Case ".._d(c.id).." uses unknown tell "..tk)
end
end
end
local function AY(a8,cj)
local g=a8.gate
if not g then
return 1
end
if g=="freeze"then
return .1+.9*cj.freeze
elseif g=="crowd"then
return .1+.9*cj.crowd
elseif g=="67"then
return .15+.85*(cj.ev["67"]or 0)
elseif g=="run"then
return .4+.6*_e(cj.ev.run or 0,cj.ev.chase or 0)
elseif g=="clones"then
return .25+.75*(cj.ev.clones or 0)
elseif g=="ticket"then
return .1+.9*(cj.ev.ticket or 0)
elseif g=="dark"then
return cj.dark and 1 or .1
elseif g=="darkSoft"then
return cj.dark and 1 or .5
elseif g=="calm"then
local gN=_e(cj.ev.run or 0,cj.ev.chase or 0,cj.ev.ambush or 0,cj.ev.brake or 0,cj.ev.decoupling or 0,cj.ev.parasite or 0)
return _e(1-gN,.1)
elseif g=="nightshift"then
return _l(.2+1.0*(cj.ev.nightshift or 0),1.2)
end
return 1
end
local function zj(a8,cj)
local f=1
if cj.category and#a8.cases>0 then
local yz=false
for _,c in U(a8.cases)do
if c.cat==cj.category then
yz=true
end
end
f=f*(yz and 1.6 or .25)
end
if cj.families and next(cj.families)then
f=f*(cj.families[a8.family]and 1.4 or .85)
end
if cj.expectTells and cj.expectTells[a8.key]then
f=f*1.3
end
f=_l(f,2)
return f
end
local aH={
w={},w0={},m={},v={},
b=2.0,b0=2.0,mb=0,vb=0,t=0,
buffer={},maxBuffer=400,real={},maxReal=40,
history={},labels=0,lastLoss=nil,
lr=.04,l2=.015,
}
function aH:Reset()
for i,a8 in U(eN)do
self.w[i],self.w0[i],self.m[i],self.v[i]=a8.prior,a8.prior,0,0
end
self.b,self.mb,self.vb,self.t=self.b0,0,0,0
self.buffer,self.history,self.labels,self.lastLoss={},{},0,nil
end
aH:Reset()
function aH:Save()
return{w=_K(self.w),m=_K(self.m),v=_K(self.v),b=self.b,mb=self.mb,vb=self.vb,t=self.t,n=#self.buffer,labels=self.labels,hist=_K(self.history)}
end
function aH:Load(s)
self.w,self.m,self.v=s.w,s.m,s.v
self.b,self.mb,self.vb,self.t=s.b,s.mb,s.vb,s.t
for i=#self.buffer,s.n+1,-1 do
self.buffer[i]=nil
end
self.labels,self.history=s.labels,s.hist
end
function aH:Logit(x,nz)
local s,w=0,self.w
if nz then
for _,i in U(nz)do
s=s+w[i]*x[i]
end
return s
end
for i=1,fI do
local xi=x[i]
if xi~=0 then
s=s+w[i]*xi
end
end
return s
end
local function pB(ex)
if ex.nz then
return ex.nz
end
local nz={}
for i,x in U(ex.X)do
local l={}
for d=1,fI do
if(x[d]or 0)~=0 then
l[#l+1]=d
end
end
nz[i]=l
end
ex.nz=nz
return nz
end
function aH:Probs(ex)
local n=#ex.X
local pY={[0]=self.b}
local mx=pY[0]
local nz=ex.nz
for i=1,n do
pY[i]=self:Logit(ex.X[i],nz and nz[i])
if pY[i]>mx then
mx=pY[i]
end
end
local p,cV={},0
for i=0,n do
p[i]=math.exp(pY[i]-mx)
cV=cV+p[i]
end
for i=0,n do
p[i]=p[i]/cV
end
return p,n
end
function aH:Predict(ex)
local p,n=self:Probs(ex)
local ag=0
for i=1,n do
if p[i]>p[ag]then
ag=i
end
end
return ag,p
end
function aH:Accumulate(ex,gw)
local p,n=self:Probs(ex)
local wt=ex.wt or 1
local vR,q5={}
if ex.kind=="not"then
local s=ex.y
local ps=_l(p[s],.999)
for j=0,n do
vR[j]=(j==s)and ps or(-ps*p[j]/(1-ps))
end
q5=-math.log(1-ps)
elseif ex.kind=="pick"then
local S=_e(1-p[0],1e-6)
vR[0]=0
for j=1,n do
vR[j]=p[j]/S-((j==ex.y)and 1 or 0)
end
q5=-math.log(_e(p[ex.y]/S,1e-9))
elseif ex.kind=="bag"then
local S=_e(1-p[0],1e-6)
vR[0]=p[0]
for j=1,n do
vR[j]=p[j]-p[j]/S
end
q5=-math.log(S)
else
for j=0,n do
vR[j]=p[j]-((j==ex.y)and 1 or 0)
end
q5=-math.log(_e(p[ex.y],1e-9))
end
local nz=pB(ex)
for i=1,n do
local c=vR[i]*wt
if _k(c)>1e-6 then
local x=ex.X[i]
for _,d in U(nz[i])do
gw[d]=gw[d]+c*x[d]
end
end
end
ex.loss=q5
return vR[0]*wt,q5*wt
end
function aH:Step(oq)
local gw=table.create(fI,0)
local gb,q5=0,0
for _,ex in U(oq)do
local g,l=self:Accumulate(ex,gw)
gb,q5=gb+g,q5+l
end
local k=1/#oq
self.t=self.t+1
local lr=self.lr*(1+1.5/(1+self.labels/25))
local b1,b2,Mw=.9,.999,1e-8
local c1,c2=1-b1^self.t,1-b2^self.t
for d=1,fI do
local g=gw[d]*k+self.l2*(self.w[d]-self.w0[d])
self.m[d]=b1*self.m[d]+(1-b1)*g
self.v[d]=b2*self.v[d]+(1-b2)*g*g
self.w[d]=_B(self.w[d]-lr*(self.m[d]/c1)/(_Q(self.v[d]/c2)+Mw),0,_e(self.w0[d]*2.5,4))
end
local g=gb*k+self.l2*(self.b-self.b0)
self.mb=b1*self.mb+(1-b1)*g
self.vb=b2*self.vb+(1-b2)*g*g
self.b=_B(self.b-lr*(self.mb/c1)/(_Q(self.vb/c2)+Mw),1.6,self.b0+1.2)
return q5*k
end
function aH:Train(s5,cK)
if#self.buffer==0 then
return
end
for _=1,cK do
local oq={}
if s5 then
oq[1]=s5
end
for _=1,_l(8-#oq,#self.buffer)do
local a=self.buffer[math.random(1,#self.buffer)]
local b=self.buffer[math.random(1,#self.buffer)]
oq[#oq+1]=((b.loss or 1)>(a.loss or 1))and b or a
end
self.lastLoss=self:Step(oq)
if s5 and(s5.loss or 1)<.03 and self.lastLoss<.15 then
break
end
end
end
function aH:Learn(ex,cK,GG)
if GG~=false then
local BC=self:Predict(ex)
local b6
if ex.kind=="not"then
b6=BC~=ex.y
elseif ex.kind=="bag"then
b6=BC~=0
else
b6=BC==ex.y
end
_a(self.history,b6)
if#self.history>50 then
_u(self.history,1)
end
end
pB(ex)
if ex.real then
_a(self.real,ex)
if#self.real>self.maxReal then
_u(self.real,1)
end
end
_a(self.buffer,ex)
if#self.buffer>self.maxBuffer then
local lD,fm=1,_A
for i=1,_l(40,#self.buffer-1)do
local l=self.buffer[i].loss or 1
if l<fm then
lD,fm=i,l
end
end
_u(self.buffer,lD)
end
self.labels=self.labels+1
cK=cK or 30
local K4,_,l0=_j(function()
local gw=table.create(fI,0)
return self:Accumulate(ex,gw)
end)
if K4 and l0 and l0<.02*(ex.wt or 1)then
cK=_l(cK,4)
end
self:Train(ex,cK)
end
function aH:Rehearse(n)
local f7=0
for _=1,n or 1 do
local ex=#self.real>0 and self.real[math.random(1,#self.real)]
if not ex then
break
end
self:Train(ex,6)
f7=f7+1
end
return f7
end
function aH:ExportReal()
local aw={}
for _,ex in U(self.real)do
local aQ={}
for i,x in U(ex.X)do
local FU={}
for d=1,fI do
local v=x[d]or 0
if _k(v)>=.005 then
_a(FU,d..":".._c("%.2f",v))
end
end
aQ[i]=_h(FU,",")
end
_a(aw,_c("%s/%d/%.2f/",ex.kind or"is",ex.y or 0,ex.wt or 1).._h(aQ,";"))
end
return _h(aw,"~")
end
function aH:ImportReal(de)
if _z(de)~=_Z or de==""then
return
end
self.real={}
for _,fE in U(_D(de,"~"))do
local ak,y,wt,bx=_i(fE,"^(%a+)/(%d+)/([%d%.]+)/(.*)$")
if ak then
local yg={}
for _,ar in U(_D(bx,";"))do
local x=table.create(fI,0)
for _,LL in U(_D(ar,","))do
local d,v=_i(LL,"^(%d+):(-?[%d%.]+)$")
d=_s(d)
if d and d>=1 and d<=fI then
x[d]=_s(v)or 0
end
end
_a(yg,x)
end
local ex={X=yg,y=_s(y)or 0,kind=ak,wt=_s(wt)or 1,real=true}
if#yg>0 and ex.y<=#yg then
pB(ex)
_a(self.real,ex)
end
end
end
end
aH.Conf={rows={},T=1,MIN=12,CAP=150}
function aH.Conf:Add(aE,gp)
if not aE or not aE.entries or not aE.null then
return
end
local ls,t={},0
for i,e in U(aE.entries)do
ls[i]=_s(e.logit)or aE.null
if gp~=nil and aE.keys[i]==gp then
t=i
end
end
if#ls==0 or(gp~=nil and t==0)then
return
end
_a(self.rows,{t=t,null=aE.null,l=ls})
while#self.rows>self.CAP do
_u(self.rows,1)
end
self:Fit()
end
function aH.Conf.nll(aQ,oA)
local b5=0
for _,r in U(aQ)do
local mx=r.null
for _,l in U(r.l)do
mx=_e(mx,l)
end
local cV=math.exp((r.null-mx)/oA)
for _,l in U(r.l)do
cV=cV+math.exp((l-mx)/oA)
end
local lt=r.t>0 and r.l[r.t]or r.null
b5=b5-((lt-mx)/oA-math.log(cV))
end
return b5
end
function aH.Conf:Fit()
local n=#self.rows
if n<self.MIN then
self.T=1
return self.T
end
local ag,qH=1,_A
for oA=.85,3.001,.05 do
local v=aH.Conf.nll(self.rows,oA)+6*math.log(oA)^2
if v<qH then
ag,qH=oA,v
end
end
self.T=ag
return ag
end
function aH.Conf:Export()
local aw={}
for _,r in U(self.rows)do
local ls={}
for i,l in U(r.l)do
ls[i]=_c("%.2f",l)
end
_a(aw,_c("%d/%.2f/%s",r.t,r.null,_h(ls,",")))
end
return _h(aw,"~")
end
function aH.Conf:Import(de)
self.rows,self.T={},1
if _z(de)~=_Z or de==""then
return
end
for _,fE in U(_D(de,"~"))do
local t,Lb,bx=_i(fE,"^(%d+)/(-?[%d%.]+)/(.*)$")
if t then
local ls={}
for _,v in U(_D(bx,","))do
_a(ls,_s(v)or 0)
end
t=_s(t)
if#ls>0 and t<=#ls then
_a(self.rows,{t=t,null=_s(Lb)or 0,l=ls})
end
end
end
self:Fit()
end
function aH:Accuracy()
if#self.history==0 then
return nil
end
local eI=0
for _,h in U(self.history)do
if h then
eI=eI+1
end
end
return eI/#self.history
end
function aH:Export()
local bi={}
for i=1,fI do
bi[i]=_c("%.3f",self.w[i])
end
return"FTA3|"..fI.."|".._c("%.3f",self.b).."|".._h(bi,",")
end
function aH:Import(db)
local sV=_D(db,"|")
local FO=_s(sV[2])
if sV[1]~="FTA3"or not FO or FO>fI then
return false,"This code is from a different engine version."
end
local ws=_D(sV[4]or"",",")
if#ws~=FO then
return false,"The code is incomplete."
end
local qY={}
for i=1,fI do
qY[i]=i<=FO and _s(ws[i])or self.w0[i]
if not qY[i]then
return false,"The code is damaged."
end
end
self.w=qY
self.b=_s(sV[3])or self.b
return true
end
local hz={cases={}}
local function pR(x)
local s=0
for i=1,fI do
s=s+x[i]*x[i]
end
s=_Q(s)
if s<1e-6 then
return nil
end
local aw=table.create(fI,0)
for i=1,fI do
aw[i]=x[i]/s
end
return aw
end
function hz:Add(au,x,wt)
local nx=pR(x)
if not nx then
return
end
local p=self.cases[au]
if not p then
self.cases[au]={vec=nx,n=wt or 1}
return
end
local a=(wt or 1)/(p.n+(wt or 1))
for i=1,fI do
p.vec[i]=p.vec[i]*(1-a)+nx[i]*a
end
p.n=p.n+(wt or 1)
end
function hz:Best(x)
local nx=pR(x)
if not nx then
return nil,0
end
local mC,kD=nil,0
for au,p in _f(self.cases)do
local s=0
for i=1,fI do
s=s+nx[i]*p.vec[i]
end
s=s*(p.n/(p.n+2))
if s>kD then
mC,kD=au,s
end
end
return mC,kD
end
local eg={cases={},done=_q({},{__mode="k"}),GENERIC={gameMarker=true,unlikeNormals=true}}
function eg:Add(ah,x,wt,au)
if _z(ah)~=_Z or ah==""or ah=="Unknown"or _z(x)~=_V then
return false
end
if au~=nil and self.done[au]then
return false
end
if not bB[ah]then
local eF={id=ah,name=ah,cat="?",category="learned from your games",clue="Learned from anomalies the game named for you.",tells={},learned=true}
_a(fW,eF)
bB[ah]=eF
end
local az=self.cases[ah]or{n=0,t={}}
local mF=false
local nF=_e(.35,self:Top(x)*.4)
for i,a8 in U(eN)do
local v=x[i]
if v and v>=nF and not self.GENERIC[a8.key]then
az.t[a8.key]=(az.t[a8.key]or 0)+_l(v,1)*(wt or 1)
mF=true
end
end
if not mF then
return false
end
az.n=az.n+(wt or 1)
self.cases[ah]=az
if au~=nil then
self.done[au]=true
end
return true
end
function eg:Top(x)
local aM=0
for i,a8 in U(eN)do
if not self.GENERIC[a8.key]and(x[i]or 0)>aM then
aM=x[i]
end
end
return aM
end
function eg:Score(ah,x)
local az=self.cases[ah]
if not az or az.n<=0 then
return 0
end
local Ci,sa,sp=0,0,0
local nF=_e(.35,self:Top(x)*.4)
for i,a8 in U(eN)do
if not self.GENERIC[a8.key]then
local a=(x[i]or 0)>=nF and _l(x[i],1)or 0
local q=_l((az.t[a8.key]or 0)/az.n,1)
if q<.25 then
q=0
end
Ci=Ci+_l(a,q)
sa,sp=sa+a,sp+q
end
end
local FQ=_e(sa,sp)
if FQ<=0 then
return 0
end
return(Ci/FQ)*_l(1,az.n/2)
end
function eg:Export()
local aw={}
for ah,az in _f(self.cases)do
local ts={}
for k,v in _f(az.t)do
_a(ts,k..":".._c("%.2f",v))
end
_a(aw,(_o(ah,"[=~|,:]","")).."=".._c("%.2f",az.n).."=".._h(ts,","))
end
return _h(aw,"~")
end
function eg:Import(de)
self.cases={}
if _z(de)~=_Z or de==""then
return
end
for _,fE in U(_D(de,"~"))do
local bL=_D(fE,"=")
if#bL==3 and _s(bL[2])then
local az={n=_s(bL[2]),t={}}
for _,kv in U(_D(bL[3],","))do
local k,v=_i(kv,"^(%w+):([%d%.]+)$")
if k and cM[k]then
az.t[k]=_s(v)
end
end
self.cases[bL[1]]=az
end
end
end
local bm={stats={},seen={},enabled=true}
local ge={gameMarker=true,invisibleLimb=true,faceOnBack=true,extraHand=true,extraLimb=true,handInBody=true,outOfBody=true,ceiling=true,lookalike=true,playerNameText=true,noReflection=true,reflectBackHead=true}
function bm:Factor(au,eQ)
if not self.enabled then
return 1
end
local j6=self.stats[au]
local s=j6 and j6[eQ]
if not s or s.fp<4 then
return 1
end
local zF=(s.tp+1)/(s.tp+s.fp+2)
local fg=ge[au]and .6 or .3
return _B(zF/.5,fg,1)
end
function bm:IdleFactor(au,eQ,av)
if not self.enabled or _z(av)~=_Z then
return 1
end
local ik=eQ.."@"..av
local j6=self.stats[au]
local s,aC=j6 and j6[ik],self.seen[ik]
if not s or not aC or s.fp<2 or aC.n<4 then
return 1
end
local jH=((s.tp+.5)/(aC.a+1))/((s.fp+.5)/(aC.n+1))
return _B(jH/2,ge[au]and .6 or .3,1)
end
function bm:Seen(eQ,av,g2,wt)
if _z(av)~=_Z then
return
end
local ik=eQ.."@"..av
local aC=self.seen[ik]or{a=0,n=0}
self.seen[ik]=aC
if g2 then
aC.a=aC.a+wt
else
aC.n=aC.n+wt
end
end
function bm:RecordIdle(au,eQ,av,g2,wt)
if _z(av)~=_Z then
return
end
local ik=eQ.."@"..av
self.stats[au]=self.stats[au]or{}
local s=self.stats[au][ik]or{tp=0,fp=0}
self.stats[au][ik]=s
if g2 then
s.tp=s.tp+wt
else
s.fp=s.fp+wt
end
end
function bm:Record(au,eQ,g2,wt)
self.stats[au]=self.stats[au]or{}
local s=self.stats[au][eQ]
if not s then
s={tp=0,fp=0}
self.stats[au][eQ]=s
end
s.tp,s.fp=s.tp*.97,s.fp*.97
if g2 then
s.tp=s.tp+wt
else
s.fp=s.fp+wt
end
end
function bm:Save()
local tU={}
for k,j6 in _f(self.stats)do
tU[k]={}
for c,s in _f(j6)do
tU[k][c]={tp=s.tp,fp=s.fp}
end
end
return tU
end
function bm:SaveSeen()
local tU={}
for k,v in _f(self.seen)do
tU[k]={a=v.a,n=v.n}
end
return tU
end
function bm:Report(ee)
local aQ={}
for au,j6 in _f(self.stats)do
for eQ,s in _f(j6)do
if s.fp>=1 then
local aW,av=_i(eQ,"^(.-)@(.+)$")
_a(aQ,{key=au,ctx=eQ,s=s,f=aW and self:IdleFactor(au,aW,av)or self:Factor(au,eQ)})
end
end
end
_t(aQ,function(a,b)
return a.s.fp>b.s.fp
end)
local aG={}
for i=1,_l(ee or 8,#aQ)do
local r=aQ[i]
_a(aG,_c("%s [%s]: %.1f false · %.1f true → %d%%",
cM[r.key].label,r.ctx,r.s.fp,r.s.tp,_p(r.f*100+.5)))
end
return#aG>0 and _h(aG,"\n")or"No false alarms recorded yet."
end
local dM={q={},n={},enabled=true,TAU=.95,idle={}}
function dM:AddIdle(av,i,v)
local b=self.idle[av]
if not b then
b={q={},n={}}
self.idle[av]=b
end
local q,n=b.q[i]or 0,(b.n[i]or 0)+1
local JK=_e(.5/_Q(n),.05)
q=v>q and q+JK*self.TAU or q-JK*(1-self.TAU)
b.q[i],b.n[i]=_B(q,0,3),n
end
function dM:Add(i,v)
local q,n=self.q[i]or 0,(self.n[i]or 0)+1
local JK=_e(.5/_Q(n),.05)
if v>q then
q=q+JK*self.TAU
else
q=q-JK*(1-self.TAU)
end
self.q[i],self.n[i]=_B(q,0,3),n
end
function dM:Offset(i,au)
if not self.enabled then
return 0
end
local n=self.n[i]or 0
if n<12 then
return 0
end
local cv=_B((self.q[i]or 0)-.45,0,ge[au]and .3 or 1.2)
return cv*_l(n/40,1)
end
function dM:OffsetFor(i,au,av)
local g=self:Offset(i,au)
local b=av and self.enabled and self.idle[av]
local n=b and b.n[i]or 0
if n<6 then
return g
end
local cv=_B((b.q[i]or 0)-.45,0,ge[au]and .3 or 1.2)*_l(n/12,1)
return _e(g,cv)
end
function dM:Report(ee)
local aQ={}
for i,a8 in U(eN)do
local cv=self:Offset(i,a8.key)
if cv>.01 then
_a(aQ,{label=a8.label,off=cv,n=self.n[i]})
end
end
_t(aQ,function(a,b)
return a.off>b.off
end)
local aG={}
for i=1,_l(ee or 6,#aQ)do
_a(aG,_c("%s: -%.2f (from %d normal passengers)",aQ[i].label,aQ[i].off,aQ[i].n))
end
return#aG>0 and _h(aG,"\n")or"No tell needed quieting yet."
end
local ai={
Enabled=true,AutoSave=true,
words={},records={},cur=nil,textLog={},
stats={wagons=0,clean=0,found=0,missed=0,wrongPicks=0,falseAlarms=0,revealed=0,signal=0,corrected=0,surprises=0},
hurtAt=-100,hurtWhy=nil,last="Waiting for the first wagon.",
file="FindTheAnomalyHub/brain.txt",folder=_1,savedAt=-100,dirty=false,
}
local qW={}
function qW.Export()
local iV={}
for ah,pr in _f(hz.cases)do
local v={}
for i=1,fI do
v[i]=_c("%.3f",pr.vec[i])
end
_a(iV,ah.."=".._c("%.2f",pr.n).."=".._h(v,";"))
end
local Mi={}
for au,j6 in _f(bm.stats)do
for eQ,s in _f(j6)do
_a(Mi,_c("%s=%s=%.2f=%.2f",au,eQ,s.tp,s.fp))
end
end
local aX=_r(aH:Export(),6)
local aC={}
for ik,v in _f(bm.seen)do
if not _b(ik,"[=~|]")then
_a(aC,_c("%s=%.2f=%.2f",ik,v.a,v.n))
end
end
return"FTA5|"..aX.."|".._h(iV,"~").."|".._h(Mi,"~").."|"..ai:ExportExtra().."|".._h(aC,"~").."|"..(aa.Tok and aa.Tok:Export()or"|").."|"..(aa.World and aa.World:Export()or"").."|"..aH:ExportReal().."|"..aH.Conf:Export().."|"..eg:Export()
end
function qW.Import(db)
if _r(db,1,5)=="FTA3|"then
return aH:Import(db)
end
local bi=_D(db,"|")
if bi[1]~="FTA4"and bi[1]~="FTA5"then
return false,"That isn't a brain or model code."
end
local ok,ht=aH:Import("FTA3|"..(bi[2]or"").."|"..(bi[3]or"").."|"..(bi[4]or""))
if not ok then
return false,ht
end
local iV={}
for _,fE in U(_D(bi[5]or"","~"))do
local bL=_D(fE,"=")
if#bL==3 then
local cO=_D(bL[3],";")
if#cO>=1 and#cO<=fI then
local Ie={}
for i=1,fI do
Ie[i]=_s(cO[i]or"0")or 0
end
iV[bL[1]]={vec=Ie,n=_s(bL[2])or 1}
end
end
end
hz.cases=iV
local bG={}
for _,fE in U(_D(bi[6]or"","~"))do
local bL=_D(fE,"=")
if#bL==4 and cM[bL[1]]then
bG[bL[1]]=bG[bL[1]]or{}
bG[bL[1]][bL[2]]={tp=_s(bL[3])or 0,fp=_s(bL[4])or 0}
end
end
bm.stats=bG
local aC={}
for _,fE in U(_D(bi[12]or"","~"))do
local bL=_D(fE,"=")
if#bL==3 then
aC[bL[1]]={a=_s(bL[2])or 0,n=_s(bL[3])or 0}
end
end
bm.seen=aC
if aa.World then
_j(aa.World.Import,aa.World,bi[15])
end
_j(aH.ImportReal,aH,bi[16])
_j(aH.Conf.Import,aH.Conf,bi[17])
_j(eg.Import,eg,bi[18])
if aa.Tok then
_j(aa.Tok.Import,aa.Tok,bi[13],bi[14])
end
if bi[1]=="FTA5"then
ai:ImportExtra(bi[7],bi[8],bi[9],bi[10],bi[11])
end
return true
end
local aY={wagons={},current=nil,mistakes={},counter=0}
function aY:Begin(aD)
self:Close()
self.counter=self.counter+1
self.current={n=aD or self.counter,started=_g(),event="normal",notes={}}
end
function aY:Note(G2)
if self.current then
_a(self.current.notes,G2)
if#self.current.notes>12 then
_u(self.current.notes,1)
end
end
end
function aY:Close()
local w=self.current
if not w then
return
end
_a(self.wagons,w)
if#self.wagons>60 then
_u(self.wagons,1)
end
self.current=nil
end
function aY:Stats()
local s={right=0,wrong=0,unknown=0}
for _,w in U(self.wagons)do
local o=self:Judge(w)
if o=="right"then
s.right=s.right+1
elseif o then
s.wrong=s.wrong+1
else
s.unknown=s.unknown+1
end
end
return s
end
function aY:Judge(w)
local fk=w.final and w.final.key
if w.truthKey then
return fk==w.truthKey and"right"or(fk and"wrong"or"missed")
elseif w.truth=="no anomaly"then
return fk and"wrong"or"right"
elseif w.wrongKey and fk==w.wrongKey then
return"wrong"
end
return nil
end
function aY:Line(w)
local BC=w.final and(w.final.name..(w.final.case and(" as "..w.final.case)or"")..(w.final.tier>=3 and" (red)"or" (orange)"))or"nothing"
local gD=w.truth and(" · truth: "..w.truth..(w.truthCase and(" ("..w.truthCase..")")or""))or""
local cY=w.firstRed and _c(" · red after %.1fs",w.firstRed)or""
local L1={found="you shot the anomaly",signal="the game or a teammate got it",missed="the anomaly got past (life lost)",clean="no anomaly in this wagon",wrong="you shot a normal passenger"}
local KZ=w.play and(" · "..(L1[w.play]or w.play))or""
local o=self:Judge(w)
local ca=(o=="right"and"the hub was right")or(o=="wrong"and"the hub was wrong")or(o=="missed"and"the hub had not flagged it")or"answer unknown"
return _c("Wagon %s [%s]: hub led with %s%s%s · %s%s",_d(w.n),w.event,BC,cY,gD,ca,KZ)
end
function aY:Recent(aS)
local aG={}
if self.current then
_a(aG,"Now → "..self:Line(self.current))
end
for i=#self.wagons,_e(1,#self.wagons-(aS or 8)+1),-1 do
_a(aG,self:Line(self.wagons[i]))
end
return#aG>0 and _h(aG,"\n")or"No wagons logged yet."
end
function aY:Mistakes(aS)
local aG={}
for i=#self.mistakes,_e(1,#self.mistakes-(aS or 5)+1),-1 do
_a(aG,self.mistakes[i])
end
return#aG>0 and _h(aG,"\n")or"No mistakes studied yet."
end
local lG={[0]="No Tell yet",[1]="Tell spotted",[2]="Likely anomaly",[3]="Anomaly confirmed"}
local fi={
[0]=_E(255,255,255),
[1]=_E(255,220,40),
[2]=_E(255,140,20),
[3]=_E(255,40,40),
}
local si={[0]=1,[1]=.86,[2]=.84,[3]=.82}
local ab={
PeakX=_q({},{__mode="k"}),
Enabled=true,Radius=60,Sensitivity=5,ShowTag=true,ShowPointer=true,NotifyNew=true,ScanObjects=true,
DefectGuard=true,SafetyMargin=1.15,
Global={},
Memory=_q({},{__mode="k"}),
Dismissed=_q({},{__mode="k"}),
Tier=_q({},{__mode="k"}),
Group={},Entries={},Cands={},Stats={},Top={},PNone=1,
Status=0,Lead=nil,ctx=nil,ctxKey="normal",
Wagons=0,WagonStart=_g(),lastWagonNumber=nil,TickMs=0,Count=0,
}
local df=_R("Folder")
df.Name="FTAHub_NPCVision"
local km=RaycastParams.new()
km.FilterType=Enum.RaycastFilterType.Exclude
local function eD(t)
local n=#t
if n==0 then
return 0
end
local s=_K(t)
_t(s)
if n%2==1 then
return s[(n+1)/2]
end
return(s[n/2]+s[n/2+1])/2
end
local function iF(a,b)
return(a-b+180)%360-180
end
local function gq(t,v,Fz)
_a(t,v)
if#t>Fz then
_u(t,1)
end
end
local function sH(t)
local n=#t
if n<2 then
return 0,0
end
local gL=0
for _,v in U(t)do
gL=gL+v
end
gL=gL/n
local Gj=0
for _,v in U(t)do
Gj=Gj+(v-gL)^2
end
return _Q(Gj/n),gL
end
local function IF(z,z0)
if not z or z<=z0 then
return 0
end
return _l(.5+(z-z0)/3,2.6)
end
local function gG(aX)
local bM,b5={},0
if not aX then
return bM,0
end
local function b4(k,w)
if k and not bM[k]then
bM[k]=w
b5=b5+w
end
end
for _,d in U(aX:GetChildren())do
if d:IsA("Accessory")then
local h=d:FindFirstChild("Handle")
local cX=""
if h and h:IsA("MeshPart")then
cX=_d(h.MeshId).."|".._d(h.TextureID)
elseif h then
local sm=h:FindFirstChildWhichIsA(_3)
cX=sm and(_d(sm.MeshId).."|".._d(sm.TextureId))or""
end
local Hu=_b(_m(d.Name),"hair",1,true)~=nil
_j(function()
Hu=Hu or d.AccessoryType==Enum.AccessoryType.Hair
end)
b4((cX~=""and cX~="|")and("mesh:"..cX)or("acc:"..d.Name),Hu and 2 or 1)
elseif d:IsA("Shirt")then
b4("shirt:"..d.ShirtTemplate,1)
elseif d:IsA("Pants")then
b4("pants:"..d.PantsTemplate,1)
elseif d:IsA("ShirtGraphic")then
b4("tee:"..d.Graphic,1)
end
end
local a0=aX:FindFirstChild(_0)
local hF=a0 and a0:FindFirstChildWhichIsA("Decal")
if hF and hF.Texture~=""then
b4("face:"..hF.Texture,2)
end
return bM,b5
end
local function B3(dI)
local HL={}
for _,p in U(dI.body)do
_a(HL,p.Color:ToHex())
end
_t(HL)
local hF=dI.faces[1]and dI.faces[1].Texture or"-"
return _h(HL,",").."|"..hF.."|"..#dI.accessories.."|"..#dI.props
end
local function e9(a,b)
local b5=0
for p,cf in _f(a)do
local o=b[p]
if o then
local d=cf:ToObjectSpace(o)
local _,gO=d:ToAxisAngle()
b5=b5+d.Position.Magnitude+_k(gO)
end
end
return b5
end
local function lu(p)
local s=p.Size
if s.Y>=.3*_e(s.X,s.Z)then
return s.Y
end
return _e(s.X,s.Y,s.Z)
end
local function p4(p)
local s,cf=p.Size,p.CFrame
if s.Y>=.3*_e(s.X,s.Z)then
return cf.UpVector
end
return s.X>=s.Z and cf.RightVector or cf.LookVector
end
local function vx(aR)
local s=aR.Size
if s.X>=s.Y and s.X>=s.Z then
return aR.CFrame.RightVector
elseif s.Y>=s.Z then
return aR.CFrame.UpVector
end
return aR.CFrame.LookVector
end
local function sO(aR)
local bA=aR.Parent and aR.Parent:IsA(_Y)and aR.Parent or aR
for _,d in U(bA:GetDescendants())do
if d:IsA("SurfaceGui")and d.Enabled then
local hF=d.Adornee or d.Parent
if hF and hF:IsA(_T)then
return hF.CFrame:VectorToWorldSpace(Vector3.FromNormalId(d.Face)),d
end
elseif d:IsA(_T)and d~=aR and d.Material==Enum.Material.Neon then
local cv=d.Position-aR.Position
if cv.Magnitude>1e-3 then
local s=aR.Size
local uc=aR.CFrame.RightVector
if s.Y<=s.X and s.Y<=s.Z then
uc=aR.CFrame.UpVector
elseif s.Z<=s.X and s.Z<=s.Y then
uc=aR.CFrame.LookVector
end
return cv:Dot(uc)>=0 and uc or-uc,nil
end
end
end
return nil,nil
end
local function oB(o0)
if not o0 then
return""
end
local bL={}
for _,d in U(o0:GetDescendants())do
if d:IsA("TextLabel")or d:IsA("TextButton")then
_a(bL,d.Text)
elseif d:IsA("ImageLabel")or d:IsA("ImageButton")then
_a(bL,d.Image)
end
end
return _h(bL,"|")
end
local function rO(s)
return _m(s or"")
end
local function xD()
local bj=_v.CurrentCamera
local dG=bj.CFrame.LookVector
return{
pos=bj.CFrame.Position,
yaw=_C(_M(dG.X,-dG.Z)),
visible=function(p)
local _,on=bj:WorldToViewportPoint(p)
return on
end,
}
end
local j8={
{"neck",.05},{"headOff",.05},{"headYaw",6},{"pitchUp",6},
{"headScale",.04,true},{"headPulse",.008},{"reach",.15},{"armAsym",.05},
{"legAsym",.05},{"armLeg",.08,true},{"wrist",10},{"wristVar",15},{"armBend",15},
{"legFold",.05,true},{"height",.15},{"shift",.3},{"spike",.15},{"stutter",.08},
{"speed",.8},{"yawVar",4},{"float",.08},{"transp",.04},{"glow",.5},
{"skinDist",.06},{"motion",.15,true},{"nightDelta",.3},{"armMin",.03},{"legMin",.03},
}
local aB={cap=3000,n=0,seen=0,z={},f={},q={},sorted={},fresh=0,
sketch={},featHit={},featN=0,P={.003,.01,.5,.99,.997,.999}}
for _,j0 in U(j8)do
aB.z[j0[1]],aB.f[j0[1]]={},{}
end
function aB:Add(z,f)
self.seen=self.seen+1
local DI
if self.n<self.cap then
self.n=self.n+1
DI=self.n
else
DI=math.random(1,self.seen)
if DI>self.cap then
return
end
end
for _,j0 in U(j8)do
local k=j0[1]
local zv,fv=z[k],f[k]
self.z[k][DI]=_z(zv)=="number"and zv or false
self.f[k][DI]=_z(fv)=="number"and fv or false
end
self.fresh=self.fresh+1
end
local function jI(ac,P)
local n=#ac
if n==0 then
return nil
end
local aw={}
for i,p in U(P)do
aw[i]=ac[_B(_p(p*(n-1)+1.5),1,n)]
end
return aw
end
function aB:Refresh(ml)
if not ml and self.fresh<150 and next(self.q)then
return
end
self.fresh=0
for _,j0 in U(j8)do
local k=j0[1]
local zl,al,fl={},{},{}
for i=1,self.n do
local zv,fv=self.z[k][i],self.f[k][i]
if zv then
zl[#zl+1]=zv
al[#al+1]=_k(zv)
end
if fv then
fl[#fl+1]=fv
end
end
_t(zl)
_t(al)
_t(fl)
self.sorted[k]=al
if#zl>=30 then
self.q[k]={n=#zl,z=jI(zl,self.P),a=jI(al,self.P),f=jI(fl,self.P)}
end
end
end
function aB:Q(k)
local q=self.q[k]
if q and q.n>=300 then
return q
end
local sk=self.sketch[k]
if sk and sk.n>=300 then
return sk
end
return nil
end
function aB:Size()
local ag=self.n
for _,sk in _f(self.sketch)do
ag=_e(ag,sk.n)
end
return ag
end
function aB:Excess(k,zv,wC)
local q=self:Q(k)
if not q or not zv then
return 0
end
local nh,hZ
if wC then
zv,nh,hZ=_k(zv),q.a[6],q.a[3]
elseif zv>=0 then
nh,hZ=q.z[6],q.z[3]
else
zv,nh,hZ=-zv,-q.z[1],-q.z[3]
end
local iN=_e(nh-hZ,.75)
return _e(0,(zv-nh)/iN)
end
function aB:Percentile(k,zv)
local l=self.sorted[k]
if not l or#l<30 or not zv then
return nil
end
local v,lo,hi=_k(zv),1,#l
while lo<hi do
local hZ=_p((lo+hi)/2)
if l[hZ]<v then
lo=hZ+1
else
hi=hZ
end
end
return(lo-1)/#l
end
ab.PRONE={neck=true,headOff=true,headYaw=true,pitchUp=true,headScale=true,reach=true,
armAsym=true,legAsym=true,armLeg=true,wrist=true,armBend=true,legFold=true,height=true,float=true}
ab.PERSIST={neckLong=true,headDrop=true,headOffset=true,owlNeck=true,lookUp=true,headSize=true,
longArm=true,uneven=true,wristBend=true,armCurl=true,kneeDir=true,legFold=true,tall=true,
hover=true,extraHand=true,extraLimb=true,looseSkin=true,handInBody=true,faceShift=true,
skinOdd=true,seeThrough=true,unlikeNormals=true,facingWrong=true,propWrongWay=true,
invisibleLimb=true,faceOnBack=true,standUp=true,
stillInCrowd=.1,stutter=.1}
function aB:Outlier(z)
local ag,mC=0,nil
for _,j0 in U(j8)do
local k=j0[1]
local ex=self:Excess(k,z[k],j0[3])
if ex>0 then
local Gk=.6+.8*((self.featHit[k]or 0)+1)/(self.featN+4)
ex=ex*Gk
if ex>ag then
ag,mC=ex,k
end
end
end
return ag,mC
end
function aB:Describe(z,aS)
local aQ={}
for _,j0 in U(j8)do
local k=j0[1]
local sY=self:Percentile(k,z[k])
if sY and sY>=.99 then
_a(aQ,{k=k,pct=sY})
end
end
_t(aQ,function(a,b)
return a.pct>b.pct
end)
local aw={}
for i=1,_l(aS or 3,#aQ)do
_a(aw,_c("%s (beyond %.1f%% of normals)",aQ[i].k,aQ[i].pct*100))
end
return aw
end
function aB:Limit(k,aW,eE)
local Gr=aW*(1+(eE-1)*.6)
local q=self:Q(k)
if q and q.f and q.f[6]then
Gr=_e(Gr,q.f[6]*1.05)
end
return _l(Gr,aW*1.45)
end
function ab:Measure(e,dt,jB)
local aX,dI=e.model,e.rig
local a0,d6,bF=dI.head,dI.torso,dI.root
local st=self.Memory[aX]
if not st then
st={
motion=0,spike=0,tele=0,track=.5,trackN=0,shift=0,samples=0,ema={},
copy=0,idle=0,copyN=0,snaps=0,stutter=0,speed=0,sync=0,syncN=0,
sipRun=0,phantom=0,wristVar=0,headSizes={},yaws={},food={},born=_g(),
firstSeen=gH.now,persist={},
}
self.Memory[aX]=st
end
st.samples=st.samples+1
e.st=st
local f={}
e.f=f
local x8=d6.CFrame
local ts=d6.Size
local Fe=_e(ts.Y,.1)
local ad=_g()
f.hands,f.limbs,f.loose=dI.handCount,dI.limbCount,dI.loose
local AK=(x8*CFrame.new(0,ts.Y/2,0)).Position
f.neck=((a0.Position-AK).Magnitude-a0.Size.Y/2)/Fe
local hl=x8:PointToObjectSpace(a0.Position)
f.headOff=_I(hl.X,hl.Z).Magnitude/_e(ts.X,.1)
local nj=dI.neckJoint
if nj and dI.neckBase==a0 and nj:IsA("JointInstance")then
_j(function()
local dQ
if nj.Part0==d6 and nj.Part1==a0 then
dQ=nj.C0*nj.C1:Inverse()
elseif nj.Part0==a0 and nj.Part1==d6 then
dQ=(nj.C0*nj.C1:Inverse()):Inverse()
end
if dQ then
local rp=dQ.Position
local Fr=((nj.Part0.CFrame*nj.C0).Position-(nj.Part1.CFrame*nj.C1).Position).Magnitude
f.neck=_l(f.neck,((rp-_x(0,ts.Y/2,0)).Magnitude-a0.Size.Y/2+Fr)/Fe)
f.headOff=_l(f.headOff,(_I(rp.X,rp.Z).Magnitude+Fr)/_e(ts.X,.1))
end
end)
end
f.headDrop=hl.Y<ts.Y/2 and(ts.Y/2-hl.Y)/_e(a0.Size.Y,.1)or 0
local gU=x8:ToObjectSpace(a0.CFrame)
local lv=gU.LookVector
local ii=_C(_M(lv.X,-lv.Z))
f.headYaw=_k(ii)
f.pitchUp=_C(math.asin(_B(lv.Y,-1,1)))
f.headScale=a0.Size.Magnitude/_e(ts.Magnitude,.1)
local D2=a0.Size.Magnitude*(dI.mesh and dI.mesh.Parent and dI.mesh.Scale.Magnitude or 1)
gq(st.headSizes,D2,16)
if#st.headSizes>=8 then
local sd,gL=sH(st.headSizes)
f.headPulse=sd/_e(gL,1e-3)
end
if st.samples%4==1 or not st.height then
local lo,hi=_A,-_A
for _,p in U(dI.body)do
if p.Parent then
local cf,sz=p.CFrame,p.Size
local Ct=.5*(_k(cf.RightVector.Y)*sz.X+_k(cf.UpVector.Y)*sz.Y+_k(cf.LookVector.Y)*sz.Z)
lo,hi=_l(lo,p.Position.Y-Ct),_e(hi,p.Position.Y+Ct)
end
end
if hi>lo then
st.height=hi-lo
else
local Jc,JI=_j(aX.GetExtentsSize,aX)
st.height=Jc and JI.Y or st.height
end
end
f.height=st.height
local vB,vA,rD,uy,t8,p9=0,0,0,0,0,0
for _,mQ in U(dI.arms)do
local hb=0
for _,p in U(mQ.chain)do
hb=hb+lu(p)
end
if mQ.side=="L"then
vB=_e(vB,hb)
else
vA=_e(vA,hb)
end
local nO=h6(mQ.joint,mQ.base)
rD=_e(rD,(mQ.endPart.Position-nO).Magnitude/Fe)
local HV=0
for i=2,#mQ.chain do
local _,gO=mQ.chain[i-1].CFrame:ToObjectSpace(mQ.chain[i].CFrame):ToAxisAngle()
if i==#mQ.chain and#mQ.chain>=3 then
local d=_B(p4(mQ.chain[i-1]):Dot(p4(mQ.chain[i])),-1,1)
uy=_e(uy,_C(math.acos(d)))
else
HV=HV+_C(_k(gO))
end
end
t8=_e(t8,HV)
for _,LE in U(mQ.ends)do
local lp=x8:PointToObjectSpace(LE.Position)
if _k(lp.X)<ts.X*.38 and _k(lp.Y)<ts.Y*.4 and _k(lp.Z)<ts.Z*.32 then
p9=p9+1
end
end
end
if#dI.arms>0 then
f.reach,f.wrist,f.armBend,f.handInBody=rD,uy,t8,p9
if vB>0 and vA>0 then
f.armAsym=_k(math.log(vB/vA))
end
if st.lastWrist then
st.wristVar=st.wristVar*.8+(_k(uy-st.lastWrist)/_e(dt,.05))*.2
end
st.lastWrist=uy
if st.samples>=4 then
f.wristVar=st.wristVar
end
end
local q7,q6,tK,tA,yC=0,0,0,0,0
for _,rQ in U(dI.legs)do
local hb=0
for _,p in U(rQ.chain)do
hb=hb+lu(p)
end
if rQ.side=="L"then
q7=_e(q7,hb)
else
q6=_e(q6,hb)
end
local nO=h6(rQ.joint,rQ.base)
tK=tK+(rQ.endPart.Position-nO).Magnitude/_e(hb,.1)
if rQ.endPart~=rQ.base then
local JY=x8:VectorToObjectSpace(rQ.endPart.CFrame.UpVector-rQ.base.CFrame.UpVector)
tA=tA+JY.Z
yC=yC+1
end
end
if#dI.legs>0 then
f.legFold=tK/#dI.legs
end
if q7>0 and q6>0 then
f.legAsym=_k(math.log(q7/q6))
end
if(vB+vA)>0 and(q7+q6)>0 then
f.armLeg=(vB+vA)/(q7+q6)
end
if vB>0 and vA>0 then
f.armMin=_l(vB,vA)/Fe
end
if q7>0 and q6>0 then
f.legMin=_l(q7,q6)/Fe
end
if yC>0 then
f.knee=tA/yC
end
if q7>0 and q6>0 then
f.height=(q7+q6)/2+ts.Y+a0.Size.Y
end
if st.samples%4==1 or st.float==nil then
km.FilterDescendantsInstances={aX,df,af.Character}
local pW,Jj=d6,_A
for _,p in U(dI.body)do
local cf,s=p.CFrame,p.Size
local Ct=.5*(_k(cf.RightVector.Y)*s.X+_k(cf.UpVector.Y)*s.Y+_k(cf.LookVector.Y)*s.Z)
if p.Position.Y-Ct<Jj then
pW,Jj=p,p.Position.Y-Ct
end
end
local function qk(p)
local cf,sz=p.CFrame,p.Size
local t6=p.Position.Y-.5*(_k(cf.RightVector.Y)*sz.X+_k(cf.UpVector.Y)*sz.Y+_k(cf.LookVector.Y)*sz.Z)
local b6=_v:Raycast(_x(p.Position.X,t6+.5,p.Position.Z),_x(0,-6.5,0),km)
return b6 and _e(t6-b6.Position.Y,0)or nil
end
local gX
if#dI.legs>=2 then
local hq=0
for _,rQ in U(dI.legs)do
local Fg=rQ.chain and rQ.chain[1]or rQ.base
if Fg and _k(p4(Fg).Y)<.5 then
hq=hq+1
end
end
if hq>=2 then
gX=qk(bF~=d6 and bF or d6)
else
for _,rQ in U(dI.legs)do
local g=qk(rQ.endPart)
if g==nil then
gX=nil
break
end
gX=_l(gX or g,g)
end
end
else
gX=qk(pW)
end
st.float=gX and gX/Fe or false
local up=_v:Raycast(a0.Position,_x(0,6,0),km)
st.ceilGap=up and(up.Position.Y-a0.Position.Y)or nil
end
if st.float then
f.float=st.float
end
f.upsideDown=x8.UpVector.Y<-.3
f.nearCeiling=st.ceilGap~=nil and st.ceilGap<.8 and(st.float and st.float>2.5)
local Gs=0
for _,p in U(dI.body)do
Gs=Gs+p.Transparency
end
f.transp=#dI.body>0 and Gs/#dI.body or 0
local Hm=0
if a0.Transparency<.6 and d6.Transparency<.6 then
for _,p in U(dI.body)do
if p~=a0 and p~=d6 and p.Transparency>=.9 then
Hm=Hm+1
end
end
end
if st.samples<=6 or gH.now-(st.firstSeen or 0)<1.5 then
st.invis0=_l(st.invis0 or Hm,Hm)
end
f.invisLimb=_e(Hm-(st.invis0 or Hm),0)
f.invisRaw=Hm
local oH=0
local Jr=a0.CFrame.LookVector
for _,ac in U({dI.faces,dI.sideFaces or{}})do
for _,LH in U(ac)do
local pp=LH.Parent
if pp and pp:IsA(_T)and LH.Transparency<.5 then
local MT=pp.CFrame:VectorToWorldSpace(Vector3.FromNormalId(LH.Face))
if MT:Dot(Jr)<-.6 then
oH=oH+1
end
end
end
end
f.faceBack=oH
local i8,mP=0,false
for _,l in U(dI.lights)do
if l.Parent and l.Enabled and l.Brightness>0 then
i8=i8+1
mP=mP or Cg(l.Color)
end
end
for _,p in U(dI.body)do
if p.Material==Enum.Material.Neon and p.Transparency<.9 then
i8=i8+1
mP=mP or Cg(p.Color)
end
end
for _,d in U(dI.faces)do
if d.Parent and Cg(d.Color3)and d.Transparency<.5 then
mP=true
end
end
f.glow,f.glowRed=i8,mP
local hF=dI.faces[1]
f.faceTex=hF and hF.Texture or""
f.faceSide=hF and hF.Face.Name or nil
if st.faceTex~=nil and st.faceTex~=f.faceTex and st.samples>4 then
st.faceChangedAt=ad
end
st.faceTex=f.faceTex
f.skinColor=a0.Color
local mh={}
e.kinds=mh
local z1=a0.Position+a0.CFrame.LookVector*a0.Size.Z*.5-a0.CFrame.UpVector*a0.Size.Y*.25
local yd=false
for _,pr in U(dI.props)do
local aR=pr.part
if aR.Parent then
mh[pr.kind]=true
if pr.kind=="phone"then
local cT,o0=sO(aR)
local wG=a0.Position-aR.Position
local hG=wG.Magnitude
f.screenSig=oB(o0)
if cT and hG<3.5 and hG>.05 then
local J1=_k(a0.CFrame:PointToObjectSpace(aR.Position).X)>a0.Size.X*.35 and hG<a0.Size.Magnitude*.9
if J1 then
f.phoneUp=vx(aR):Dot(a0.CFrame.UpVector)
f.phoneUpAbs=aR.CFrame.UpVector:Dot(a0.CFrame.UpVector)
else
local Eq=a0.CFrame.LookVector:Dot(-wG.Unit)>.5
if Eq and cT:Dot(wG.Unit)<-.55 then
f.screenAway=true
end
end
end
elseif pr.kind=="cup"then
if(aR.Position-z1).Magnitude<a0.Size.Magnitude*.6 then
yd=true
end
local uc=(aR:IsA("Part")and aR.Shape==Enum.PartType.Cylinder)and aR.CFrame.RightVector or aR.CFrame.UpVector
f.cupUp=uc.Y
elseif pr.kind=="food"then
local v=iK(aR)
st.food[aR]=st.food[aR]or{v0=v,t0=ad}
f.foodRatio=v/_e(st.food[aR].v0,1e-4)
f.foodSig=_m(_o(aR.Name,"%d+",""))..":".._d(_p(st.food[aR].v0*4+.5))
f.foodAge=ad-st.food[aR].t0
elseif pr.kind=="pen"then
local uc=vx(aR)
local DS=uc:Dot(_x(0,-1,0))
f.penDown=DS
end
end
end
if yd then
st.sipRun=st.sipRun+dt
else
st.sipRun=_e(st.sipRun-dt*3,0)
end
f.sipRun=st.sipRun
local qz=0
for _,h in U(dI.hands)do
local lp=x8:PointToObjectSpace(h.part.Position)
local AP=(h.part.Position-a0.Position)
if lp.Y>0 and lp.Z<-ts.Z*.4 and AP.Magnitude>.05 and a0.CFrame.LookVector:Dot(AP.Unit)>.8 then
local vI=false
for _,pr in U(dI.props)do
if(pr.kind=="watch"or pr.accessory)and(pr.part.Position-h.part.Position).Magnitude<1.2 then
vI=true
end
end
qz=vI and _e(qz,0)or 1
end
end
st.phantom=st.phantom*.85+qz*.15
local Jw=a0.Size.Magnitude
local pT,jS=0,0
for _,h in U(dI.hands)do
local d=(h.part.Position-a0.Position).Magnitude
jS=_e(jS,d)
if d<Jw*.9 then
pT=pT+1
end
end
if pT>=2 then
st.griefAt=ad
st.griefRef=_l(st.griefRef or jS,jS)
end
if st.griefAt and ad-st.griefAt<12 and st.griefRef and#dI.hands>=2 then
f.griefDrift=(jS-st.griefRef)/_e(a0.Size.Y,.1)
end
local cP={}
for _,p in U(dI.body)do
cP[p]=bF.CFrame:ToObjectSpace(p.CFrame)
end
local d=0
if st.pose then
d=e9(st.pose,cP)
st.motion=st.motion*.75+(d/_e(dt,.01))*.25
local Mj=d
if st.pose2 and st.lastD then
Mj=_e(0,(st.lastD+d)-e9(st.pose2,cP))*.5
end
st.spike=_e(st.spike*.85,Mj)
local ev=(st.lastD and st.lastD<.02 and d>.35)and 1 or 0
st.stutter=st.stutter*.93+ev*.25
end
st.lastD=d
st.pose2=st.pose
st.pose=cP
local gI=bF.Position
if st.rootPos then
local be=(gI-st.rootPos).Magnitude
local IE=be/_e(dt,.01)
local Hj=(be>1.5 and st.speed<2)and 1 or 0
st.tele=st.tele*.95+Hj
st.speed=st.speed*.6+IE*.4
end
st.rootPos=gI
f.speed=st.speed
local gE=x8:PointToObjectSpace(jB.pos)
local t9=_C(_M(gE.X,-gE.Z))
if st.bearing and st.yaw then
local dB=iF(t9,st.bearing)
local dY=iF(ii,st.yaw)
if _k(dB)>1.5 then
local ED=(_k(dY)>.4 and(dY>0)==(dB>0))and 1 or 0
st.track=st.track*.9+ED*.1
st.trackN=st.trackN+1
end
if jB.yaw and st.camYaw then
local LI=iF(jB.yaw,st.camYaw)
local pq=_k(dY)>1.5 and 1 or 0
if _k(LI)>3 then
st.copy=st.copy*.85+pq*.15
st.copyN=st.copyN+1
else
st.idle=st.idle*.95+pq*.05
end
end
local Lt=a0.CFrame.LookVector:Dot((jB.pos-a0.Position).Unit)
if _k(dY)>25 and Lt>.8 then
st.snaps=st.snaps+1
end
end
st.snaps=st.snaps*.97
st.bearing,st.yaw,st.camYaw=t9,ii,jB.yaw
gq(st.yaws,ii,16)
st.bears=st.bears or{}
gq(st.bears,t9,24)
st.yaws24=st.yaws24 or{}
gq(st.yaws24,ii,24)
if#st.yaws>=8 then
f.yawVar=sH(st.yaws)
end
f.followFast=nil
if#st.bears>=8 then
local nb=#st.bears
local lo,hi,AC=_A,-_A,0
for i=nb-7,nb do
local b=st.bears[i]
lo,hi=_l(lo,b),_e(hi,b)
AC=AC+_k(iF(st.yaws24[i]or 0,b))
end
if hi-lo>4 then
f.followFast=AC/8
end
end
if#st.bears>=20 then
local ys=st.yaws24
local sb,mb=sH(st.bears)
local sy,my=sH(ys)
if sb>6 and sy>1.5 then
local Ij,AC=0,0
for i=1,#st.bears do
Ij=Ij+(st.bears[i]-mb)*(ys[i]-my)
AC=AC+_k(iF(ys[i],st.bears[i]))
end
Ij=Ij/#st.bears
f.followCorr=Ij/(sb*sy)
f.followSlope=Ij/(sb*sb)
f.followAim=AC/#st.bears
end
end
if#dI.arms>=2 then
local yL,yR
for _,mQ in U(dI.arms)do
local y=x8:PointToObjectSpace(mQ.endPart.Position).Y
if mQ.side=="L"then
yL=y
else
yR=y
end
end
if yL and yR and st.yL then
local dL,dR=yL-st.yL,yR-st.yR
if _k(dL)>.05 and _k(dR)>.05 then
st.sync=st.sync*.8+(((dL>0)==(dR>0))and 1 or-1)*.2
st.syncN=st.syncN+1
end
end
st.yL,st.yR=yL,yR
if st.syncN>=5 then
f.sync=st.sync
end
end
if#dI.legs>=2 then
local L,R
for _,rQ in U(dI.legs)do
if rQ.side=="L"then
L=rQ
elseif rQ.side=="R"then
R=rQ
end
end
if L and R then
local fl,fr=x8:PointToObjectSpace(L.endPart.Position),x8:PointToObjectSpace(R.endPart.Position)
local ul,ur=x8:PointToObjectSpace(L.chain[#L.chain>1 and 2 or 1].Position),x8:PointToObjectSpace(R.chain[#R.chain>1 and 2 or 1].Position)
local gX=ul.Y-ur.Y
local e7=_k(gX)>ts.Y*.15 and(st.speed or 0)<1
if e7 then
local aM=gX>0 and"L"or"R"
st.legRun=(st.legSide==aM)and(st.legRun or 0)+1 or 1
st.legSide=aM
if st.legRun>=3 then
if st.legTop and st.legTop~=aM and gH.now-(st.legTopAt or 0)<8 then
st.legSwapAt=gH.now
end
st.legTop,st.legTopAt=aM,gH.now
end
end
f.legCross=(fl.X-fr.X)/_e(ts.X,.1)
end
end
if#dI.hands>0 then
local cI=st.hAcc
if not cI then
cI={n=0,t=gH.now,v={}}
st.hAcc,st.hSigs,st.hAway=cI,{},0
end
for i,h in U(dI.hands)do
if i<=2 then
cI.v[i]=(cI.v[i]or _x())+x8:PointToObjectSpace(h.part.Position)
end
end
cI.n=cI.n+1
if gH.now-cI.t>=1 then
local bM={}
for i,v in _f(cI.v)do
bM[i]=v/cI.n
end
local function hG(p,q)
local dd=0
for i,v in _f(p)do
dd=_e(dd,q[i]and(v-q[i]).Magnitude or 0)
end
return dd/Fe
end
local ie=gH.now-(st.firstSeen or gH.now)
if ie>1.5 then
_a(st.hSigs,bM)
if#st.hSigs>40 then
_u(st.hSigs,1)
end
end
local hs=st.hSigs
if#hs>=7 then
local cE,hW=hs[#hs],hs[#hs-1]
local ag=_A
for i=1,_e(1,#hs-3-st.hAway)do
ag=_l(ag,hG(cE,hs[i]))
end
local Gy=hG(cE,hW)<.15
st.hAway=(Gy and ag>.45)and st.hAway+1 or 0
end
local tB={}
for k in _f(mh)do
_a(tB,k)
end
_t(tB)
local ks=_h(tB,",")
if st.kindSig and ks~=st.kindSig and ie>4 and#ks>#st.kindSig then
st.propSwapAt=gH.now
end
st.kindSig=ks
st.hAcc={n=0,t=gH.now,v={}}
end
if st.hAway==1 then
st.swapUnseen=gH.now-(st.lastHiddenAt or-99)<2.5
end
if st.hAway>=1 then
st.idleSwapAt=gH.now
end
f.idleAway=st.hAway
end
if gH.now-(st.firstSeen or gH.now)>=1.5 and not st.rootY0 then
st.rootY0,st.h0=gI.Y,st.height
end
if st.rootY0 and st.h0 and st.height then
f.rise=(gI.Y-st.rootY0)/Fe
f.grow=st.height/_e(st.h0,.1)
end
local iu=jB.visible(a0.Position)
if iu then
if not st.wasVisible and st.lastSeenPose then
local xd=e9(st.lastSeenPose,cP)+(st.lastSeenRoot and(gI-st.lastSeenRoot).Magnitude or 0)
st.pendShift={jump=xd,ref=st.lastSeenPose,root=st.lastSeenRoot,at=gH.now,hist=st.visHist or(st.pendShift and st.pendShift.hist)}
st.visHist=nil
else
st.shift=st.shift*.995
end
if not st.wasVisible then
st.visRefPose,st.visRefAt=cP,gH.now
elseif not st.visRefAt or gH.now-st.visRefAt>=1 then
if st.visRefPose and gH.now-(st.firstSeen or gH.now)>2 then
st.visMax=_e((st.visMax or 0)*.97,e9(st.visRefPose,cP))
end
st.visRefPose,st.visRefAt=cP,gH.now
end
local ps=st.pendShift
if ps and not ps.back then
ps.back=cP
end
if ps and gH.now-ps.at>=2 then
local et=e9(ps.ref,cP)+(ps.root and(gI-ps.root).Magnitude or 0)
for _,h in U(ps.hist or{})do
et=_l(et,e9(h.pose,cP)+(gI-h.root).Magnitude)
end
local e7=e9(ps.back,cP)<ps.jump*.4
if e7 and et>=ps.jump*.6 and ps.jump>1.8*(st.visMax or 0)and#(ps.hist or{})>=2 then
st.shift=_e(st.shift*.9,_l(ps.jump,et))
end
st.pendShift=nil
end
if not st.pendShift then
st.lastSeenPose,st.lastSeenRoot=cP,gI
local vh=st.visHist or{}
st.visHist=vh
if not vh.at or gH.now-vh.at>=.3 then
vh.at=gH.now
_a(vh,{pose=cP,root=gI})
if#vh>14 then
_u(vh,1)
end
end
end
end
if not iu then
st.lastHiddenAt=gH.now
end
st.wasVisible=iu
if wq.dark and not e.lab then
if st.lightPose then
f.nightDelta=e9(st.lightPose,cP)
end
else
st.lightPose=cP
end
if st.samples>=4 then
f.motion,f.spike,f.shift,f.stutter=st.motion,st.spike,st.shift,st.stutter
end
return f
end
function ab:BuildContext(bz)
local ev={}
for _,rY in U(lM)do
ev[rY.key]=as:EventStrength(rY.key,45)
end
local lq=aa.inRun and aa.inRun()
if lq then
local gk=aa.EVENT_MAP and aa.EVENT_MAP[aa.event]
for k,v in _f(ev)do
if k~=gk and v>.3 and(aa.event~="Off"or v<.9)then
ev[k]=.3
end
end
elseif wq.tint=="red"then
ev.run=_e(ev.run,.8)
elseif wq.tint=="blue"then
ev.frozen=_e(ev.frozen,.8)
elseif wq.tint=="grey"and not wq.dark then
ev.trust=_e(ev.trust or 0,.75)
end
if wq.dark and not lq then
ev.lights=_e(ev.lights,.7)
end
if wq.upsideDown and not lq then
ev.upsidedown=_e(ev.upsidedown,.8)
end
if#bz<=1 and not lq then
ev.empty=_e(ev.empty,.4)
end
for k,v in _f(self.CtxOverride or{})do
ev[k]=_e(ev[k]or 0,v)
end
for k,v in _f(aa.ctxEv)do
ev[k]=_e(ev[k]or 0,v)
end
local s9={}
for _,e in U(bz)do
if e.f.motion then
_a(s9,e.f.motion)
end
end
local m8=eD(s9)
local g=self.Global.motion
local tH,CM=_e(ev.frozen,ev.mannequins),ev.birthday
local jV=false
if g and#s9>=4 then
if m8<g.med*.15 and g.med>.3 then
jV=tH<.5
tH=_e(tH,.6)
elseif m8>g.med*4 and m8>1 then
CM=_e(CM,.6)
end
end
local ad=_g()
local cj={
ev=ev,dark=(wq.dark and(not lq or aa.darkEvent()))or(ev.lights or 0)>=.75,freeze=tH,crowd=CM,freezeInferred=jV,
category=(as.category and ad-as.categoryAt<120)and as.category or nil,
families=(ad-as.familiesAt<60)and as.families or{},
vanished=#dO.vanished,
}
_j(aa.Result.Screen,as.fresh)
aa.Know:Scan(as.fresh)
local CE=aa.Know:Expect()
if CE then
if not cj.category and CE.cat~="?"then
cj.category=CE.cat
end
cj.expect,cj.expectTells=CE,{}
local fT=_K(cj.families)
for _,tk in U(CE.tells)do
cj.expectTells[tk]=true
local tl=cM[tk]
if tl and tk~="gameMarker"and tk~="unlikeNormals"then
fT[tl.family]=true
end
end
cj.families=fT
end
cj.keenEvent=cj.category=="EV"and as.category=="EV"
if as.category and as.category~="EV"and ad-as.categoryAt<120 then
for k,v in _f(ev)do
if k~="lights"and not aa.ctxEv[k]and as:EventStrength(k,45)<.5 and v>.45 then
ev[k]=.45
end
end
cj.freeze=_l(cj.freeze,cj.freezeInferred and .45 or cj.freeze)
end
local au,ag="normal",cj.keenEvent and .25 or .5
for k,v in _f(ev)do
if v>ag and k~="lights"then
au,ag=k,v
end
end
if au=="normal"and wq.dark and not lq then
au="dark"
end
cj.key,cj.linked=au,lq
return cj
end
function ab.EventName(au)
if not au or au=="normal"then
return"none"
elseif au=="dark"then
return"none (lights low)"
end
return bI[au]and bI[au].name or _d(au)
end
local function Fd(e)
return _e(e.rig.torso.Size.Y,.1)
end
local function lc(au,ak,ah,jc)
return{key=au,kind=ak,name=ah,head=jc,f={},s={},z={}}
end
function ab:Evaluate(bz,hL,cj,fP)
fP=fP or{}
local IQ=1+(5-self.Sensitivity)*.06
local rX=self.DefectGuard
local eE=rX and self.SafetyMargin or 1
local nN=rX and not fP.lab and aB:Size()>=300
local yA=not fP.lab and _g()-ai.hurtAt<6
local em={hands={},limbs={},loose={},headDrop={},pitch={},inBody=0,faces={},faceN=0,
sides={},knees={},looks={},phones={},cupsUp={},pens={},tickets=0,sync={},food=0,foodSig={},sips={},
invisN=0,faceBackN=0,awayN=0,standN=0}
local hI=0
for _,e in U(bz)do
local st=self.Memory[e.model]
e.unsettled=rX and not fP.lab and st~=nil
and((gH.now-(st.firstSeen or gH.now)<1)or(gH.now-gH.changedAt(e.model)<1.5))
if not e.unsettled then
hI=hI+1
end
end
local wB=hI<3
local i9=wB and hI<#bz
for _,e in U(bz)do
local f=e.f
if wB or not e.unsettled then
_a(em.hands,f.hands)
_a(em.limbs,f.limbs)
_a(em.loose,f.loose)
end
_a(em.headDrop,f.headDrop)
_a(em.pitch,f.pitchUp)
_a(em.sips,f.sipRun)
em.invisN=em.invisN+(((f.invisLimb or 0)>0)and 1 or 0)
em.invisRawN=(em.invisRawN or 0)+(((f.invisRaw or 0)>0)and 1 or 0)
em.faceBackN=em.faceBackN+(((f.faceBack or 0)>0)and 1 or 0)
em.awayN=em.awayN+(((e.st and e.st.idleSwapAt and gH.now-e.st.idleSwapAt<20))and 1 or 0)
em.standN=em.standN+((f.rise and f.rise>.45 and f.grow>1.12)and 1 or 0)
if(f.handInBody or 0)>0 then
em.inBody=em.inBody+1
end
if f.faceTex~=""then
em.faces[f.faceTex]=(em.faces[f.faceTex]or 0)+1
em.faceN=em.faceN+1
if f.faceSide then
em.sides[f.faceSide]=(em.sides[f.faceSide]or 0)+1
end
end
if f.knee and _k(f.knee)>.1 then
_a(em.knees,f.knee>0 and 1 or-1)
end
if not fP.lab then
e.look=B3(e.rig)
em.looks[e.look]=(em.looks[e.look]or 0)+1
end
if f.phoneUp then
_a(em.phones,f.phoneUp)
end
if f.cupUp then
_a(em.cupsUp,f.cupUp)
end
if f.penDown then
_a(em.pens,f.penDown)
end
if e.kinds and e.kinds.ticket then
em.tickets=em.tickets+1
end
if f.sync then
_a(em.sync,f.sync)
end
if f.foodRatio and f.foodRatio<.92 then
em.food=em.food+1
if f.foodSig then
em.foodSig[f.foodSig]=(em.foodSig[f.foodSig]or 0)+1
end
end
end
local n=#bz
local rs,gs,bs={},{},{}
for _,e in U(bz)do
_a(rs,e.f.skinColor.R)
_a(gs,e.f.skinColor.G)
_a(bs,e.f.skinColor.B)
end
local yw=Color3.new(eD(rs),eD(gs),eD(bs))
local function AF(c)
return(c.R-c.B)/_e(c.R,.05)
end
local Ei=_l(AF(yw),.3)
for _,e in U(bz)do
local c=e.f.skinColor
e.f.skinDist=_e(0,Ei-AF(c))+.1*gY(c,yw)
end
if not fP.lab and n>=3 and em.tickets>=_e(3,n*.4)and(cj.ev.ticket or 0)<.7 then
cj.ev.ticket=.7
if cj.key=="normal"or cj.key=="dark"then
cj.key="ticket"
end
end
local vl=n>=3 and eD(em.hands)or 2
local vj=n>=3 and eD(em.limbs)or 4
local vi=n>=3 and eD(em.loose)or 0
local Ej=eD(em.headDrop)
local BY=eD(em.pitch)
local G4=eD(em.sips)
local function gK(t,b5)
local ag,op=nil,0
for k,c in _f(t)do
if c>op then
ag,op=k,c
end
end
return ag,b5>0 and op/b5 or 0
end
local vL,Aa=gK(em.faces,em.faceN)
local uM=gK(em.sides,em.faceN)
local vw,zQ=gK(em.looks,n)
local vD=#em.knees>=3 and(eD(em.knees)>=0 and 1 or-1)or nil
local tj=#em.sync>=3 and eD(em.sync)or nil
local bG={}
for _,j0 in U(j8)do
local au,fg=j0[1],j0[2]
local cO={}
for _,e in U(bz)do
local v=e.f[au]
if _z(v)=="number"and(wB or not e.unsettled)then
_a(cO,v)
end
end
local gl=self.Global[au]
local d3,Eo
if#cO>=3 then
d3=eD(cO)
local mu={}
for _,v in U(cO)do
_a(mu,_k(v-d3))
end
Eo=eD(mu)*1.4826
if fP.learnBaseline and#cO>=4 then
if gl then
gl.med=gl.med+(d3-gl.med)*.05
gl.mad=gl.mad+(Eo-gl.mad)*.05
else
self.Global[au]={med=d3,mad=Eo}
end
end
if#cO<5 and gl then
d3=(d3+gl.med)/2
Eo=_e(Eo,gl.mad)
end
elseif gl then
d3,Eo=gl.med,gl.mad
end
if d3 then
bG[au]={med=d3,scale=_e(Eo,fg),two=j0[3]}
end
end
local gB={}
for _,e in U(bz)do
local lk=e.rig.torso.CFrame.LookVector
gB[e]=_x(lk.X,0,lk.Z).Magnitude>.1 and _x(lk.X,0,lk.Z).Unit or nil
end
local qJ={}
for _,e in U(bz)do
local fe=gB[e]
if fe then
local I3,b5,yx,pM=0,0,0,0
for _,o in U(bz)do
local fo=gB[o]
if o~=e and fo then
b5=b5+1
local qq=fe:Dot(fo)
if _k(qq)>.8 then
I3=I3+1
end
local cv=o.rig.torso.Position-e.rig.torso.Position
if cv.Magnitude<6 and _k(cv:Dot(fe))<1.2 and _k(qq)>.8 then
yx=yx+1
if qq<-.7 then
pM=pM+1
end
end
end
end
e.axisShare=b5>0 and I3/b5 or 1
e.rowFlip=yx>=2 and pM==yx
_a(qJ,e.axisShare)
end
end
local Ek=eD(qJ)
local iE=Vector3.zero
for _,e in U(bz)do
iE=iE+e.rig.torso.Position
end
iE=n>0 and iE/n or iE
local k2
do
local e3=0
for i=1,n do
for j=i+1,n do
local d=bz[j].rig.torso.Position-bz[i].rig.torso.Position
d=_x(d.X,0,d.Z)
if d.Magnitude>e3 then
e3,k2=d.Magnitude,d
end
end
end
k2=(k2 and e3>3)and k2.Unit or nil
end
local sD,md=0,0
for _,e in U(bz)do
local fe=gB[e]
local cv=iE-e.rig.torso.Position
cv=_x(cv.X,0,cv.Z)
if k2 then
cv=cv-k2*cv:Dot(k2)
end
if fe and cv.Magnitude>1.5 then
e.toCentre=fe:Dot(cv.Unit)
md=md+1
if e.toCentre>.5 then
sD=sD+1
end
end
end
local vZ=md>=4 and sD/md>=.7
for i=1,n do
for j=i+1,n do
local a,b=bz[i],bz[j]
if(a.rig.torso.Position-b.rig.torso.Position).Magnitude<2.2 then
local _,sa=a.f.skinColor:ToHSV()
local _,sb=b.f.skinColor:ToHSV()
local g8,tU=a,b
if sa+(1-a.f.transp)<sb+(1-b.f.transp)then
g8,tU=b,a
end
g8.outOfBody,tU.outOfBody=2,1.2
end
end
end
if not fP.lab then
local ja,tG={},{}
local kq=lH:Playing()
for _,im in U(kq)do
local eC=im.owner
if not eC then
local ag,mD=nil,3
for _,e in U(bz)do
local dd=(e.head.Position-im.pos).Magnitude
if dd<mD then
ag,mD=e.model,dd
end
end
eC=ag
end
if eC then
ja[eC]=ja[eC]or{}
ja[eC][im.id]=_e(ja[eC][im.id]or 0,im.loud)
local nm=rO(im.sound.Name)
for _,w in U(xL)do
if _b(nm,w,1,true)then
for _,e in U(bz)do
if e.model==eC then
e.soundOdd,e.soundId=_e(e.soundOdd or 0,2.6),im.id
end
end
end
end
end
end
for _,oX in _f(ja)do
for id in _f(oX)do
tG[id]=(tG[id]or 0)+1
end
end
local mR=0
for _ in _f(ja)do
mR=mR+1
end
for _,e in U(bz)do
local oX=ja[e.model]
if oX and n>=3 and mR<=_e(2,n*.25)then
for id,Li in _f(oX)do
if tG[id]==1 then
e.soundOdd=_e(e.soundOdd or 0,1.4+_l(Li/300,.6))
e.soundId=id
end
end
end
end
local Jf,Fx=rO(af.Name),rO(af.DisplayName)
for t in _f(nR.set)do
if t.Parent and t.Text~=""then
local jh=rO(t.Text)
if _b(jh,Jf,1,true)or(#Fx>=3 and _b(jh,Fx,1,true))then
local o0=t:FindFirstAncestorWhichIsA("SurfaceGui")or t:FindFirstAncestorWhichIsA("BillboardGui")
local aR=o0 and(o0.Adornee or o0.Parent)
if aR and aR:IsA(_T)then
local ag,mD=nil,6
for _,e in U(bz)do
local dd=(e.rig.torso.Position-aR.Position).Magnitude
if dd<mD then
ag,mD=e,dd
end
end
if ag then
ag.nameText=3
else
local bA=aR.Parent and aR.Parent:IsA(_Y)and aR.Parent~=_v and aR.Parent or aR
local mV=hL[bA]
if not mV then
mV=lc(bA,"object","Notebook",aR)
hL[bA]=mV
end
mV.s.playerNameText=3
end
end
end
end
end
end
local fV={}
for _,e in U(bz)do
local f,s,z=e.f,{},{}
e.s,e.z=s,z
for au,Mg in _f(bG)do
local v=f[au]
if _z(v)=="number"then
local zz=(v-Mg.med)/Mg.scale
z[au]=zz
end
end
local function In(au,z0,fm)
local aW=z0*IQ
local Gr=aW*(ab.PRONE[au]and eE or 1)
if nN then
local q=aB:Q(au)
if q then
local LF=fm and-q.z[1]or(bG[au].two and q.a[5]or q.z[5])
Gr=_e(Gr,_l(LF*eE,aW*2.5))
end
end
return Gr
end
local function zs(au,z0)
local v=z[au]
if not v then
return 0
end
if bG[au].two then
v=_k(v)
end
return IF(v,In(au,z0))
end
local function KN(au,z0)
local v=z[au]
return v and IF(-v,In(au,z0,true))or 0
end
local function nh(au,aW)
return rX and aB:Limit(au,aW,eE)or aW
end
if f.hands>vl and not i9 then
s.extraHand=_l(1.6+(f.hands-vl)*.4,2.2)
end
if f.limbs>vj and not i9 then
s.extraLimb=_l(1.4+(f.limbs-vj)*.3,2)
end
if f.loose>vi and not i9 then
s.looseSkin=_l(1+(f.loose-vi)*.3,1.8)
end
s.neckLong=zs("neck",3)
if f.neck and bG.neck then
e.st.neckEma=e.st.neckEma and(e.st.neckEma+(f.neck-e.st.neckEma)*.12)or f.neck
local jY=_l(f.neck,e.st.neckEma)-bG.neck.med
if(f.headDrop or 0)>.15 or(s.headDrop or 0)>0 then
jY=0
end
if jY>.07*eE then
local v=_l(1.4+(jY-.07)*14,2.8)
local q=nN and aB:Q("neck")
if q and z.neck and z.neck<=(q.z[6]or _A)*eE then
v=_l(v,1.4)
end
s.neckLong=_e(s.neckLong,v)
end
end
if f.headDrop>.25*(1+(eE-1)*.6)and Ej<.12 then
s.headDrop=_l(1+f.headDrop,2)
end
s.headOffset=(s.headDrop and s.headDrop>0)and 0 or zs("headOff",3.5)
if f.headYaw>nh("headYaw",115)then
s.owlNeck=2.2
elseif f.headYaw>nh("headYaw",90)then
s.owlNeck=zs("headYaw",3.5)*.8
end
if f.pitchUp>nh("pitchUp",45)and BY<20 then
s.lookUp=1.8
else
s.lookUp=zs("pitchUp",4)
end
s.headSize=zs("headScale",3.5)
if f.headPulse and f.headPulse>.025 and bG.headPulse and bG.headPulse.med<.01 then
s.headPulse=_l(.8+f.headPulse*20,2)
else
s.headPulse=zs("headPulse",4)
end
s.longArm=zs("reach",3)
local mE=zs("armAsym",3)
local G6,G5=bG.armAsym and bG.armAsym.med or 0,bG.legAsym and bG.legAsym.med or 0
if((f.legAsym or 0)>.25 and G5<.05)or((f.armAsym or 0)>.25 and G6<.05 and(f.legAsym or 0)>.12)then
mE=0
s.uneven=2.4
end
s.uneven=_e(s.uneven or 0,zs("legAsym",3),zs("armLeg",3.5),(s.longArm>0 and zs("legAsym",3)==0)and mE*.4 or mE)
if s.longArm>0 and mE>0 then
s.longArm=_e(s.longArm,mE)
end
if(f.wrist or 0)>nh("wrist",110)then
s.wristBend=2.5
else
s.wristBend=zs("wrist",3.5)
end
s.wristWobble=zs("wristVar",3.5)
if(f.armBend or 0)>220 then
s.armCurl=1.6
else
s.armCurl=zs("armBend",3.5)
end
if(f.handInBody or 0)>0 and em.inBody<=_e(1,n*.3)then
s.handInBody=2
end
if f.griefDrift and f.griefDrift>.5 then
s.griefDrift=_l(.5+(f.griefDrift-.5),1.6)
end
if vD and f.knee and _k(f.knee)>.15 and(f.knee>0 and 1 or-1)~=vD then
s.kneeDir=2.6
end
s.legFold=zs("legFold",3.5)
s.tall=zs("height",3)
if f.height and bG.height and f.height>bG.height.med*(1+.25*(1+(eE-1)*.6))then
s.tall=_e(s.tall,2.4)
end
if f.height and bG.height and bG.height.med>0 then
local jH=f.height/bG.height.med
if jH>1.16*(1+(eE-1)*.3)then
local v=_l(1.6+(jH-1.16)*20,2.9)
local q=nN and aB:Q("height")
if q and z.height and z.height<=(q.z[6]or _A)*eE then
v=_l(v,1.6)
end
s.tall=_e(s.tall,v)
end
end
if f.armMin and f.legMin and bG.armMin and bG.legMin and bG.armMin.med>0 and bG.legMin.med>0 then
local Fm=_l(f.armMin/bG.armMin.med,f.legMin/bG.legMin.med)
if Fm>1.12*(1+(eE-1)*.3)then
local v=_l(1.5+(Fm-1.12)*14,2.9)
local qa,ql=nN and aB:Q("armMin"),nN and aB:Q("legMin")
if(qa and z.armMin and z.armMin<=(qa.z[6]or _A)*eE)or(ql and z.legMin and z.legMin<=(ql.z[6]or _A)*eE)then
v=_l(v,1.5)
end
s.tall=_e(s.tall,v)
end
end
s.unseenMove=(cj.crowd<.5 and(cj.ev["67"]or 0)<.5)and zs("shift",3)or 0
if e.st.copyN>=6 and e.st.copy>.6 and e.st.copy-e.st.idle>.35 then
s.copycat=_l((e.st.copy-e.st.idle)*3,2)
end
if e.st.snaps>=2.2 then
s.snapStare=_l(.5+(e.st.snaps-1.7)*.6,2)
end
if f.followFast and f.followFast<12 then
s.headFollow=_e(s.headFollow or 0,1.5+(12-f.followFast)/24)
end
if f.followCorr and f.followCorr>.85 and f.followAim<30 and f.followSlope>.55 and f.followSlope<1.6 then
s.headFollow=_e(s.headFollow or 0,_l(1.4+(f.followCorr-.8)*5+(30-f.followAim)/30,2.6))
end
s.twitch=((f.spike or 0)>(bG.spike and bG.spike.med or 0)*2)and zs("spike",4)or 0
s.stutter=zs("stutter",3)
if e.st.tele>.5 and not yA then
s.seatJump=1.8
end
if(vZ and e.toCentre and e.toCentre<-.5)or e.rowFlip or(e.axisShare and Ek>=.6 and e.axisShare<.2)then
s.facingWrong=2.4
end
local BZ=bG.motion and bG.motion.med or 0
s.movesInFreeze=((f.motion or 0)>BZ*3+.2)and zs("motion",2.5)or 0
s.stillInCrowd=((f.motion or 0)<BZ*.5)and KN("motion",2.5)or 0
if cj.freeze>=.6 and bG.motion and bG.motion.med<.05 and(f.motion or 0)>.3 then
s.movesInFreeze=2.4
end
if cj.freezeInferred then
s.movesInFreeze=_l(s.movesInFreeze,1.1)
end
if cj.crowd>=.6 and bG.motion and bG.motion.med>1 and(f.motion or 0)<bG.motion.med*.15 then
s.stillInCrowd=2.4
end
if f.sync and f.sync>.4 and tj and tj<0 then
s.handSync=1+f.sync
if f.sync>.6 and tj<-.3 then
s.handSync=2.4
end
end
if(f.speed or 0)>8 then
s.running=2
else
s.running=zs("speed",3)
end
if f.upsideDown then
s.ceiling=2.5
elseif f.nearCeiling then
s.ceiling=2
end
s.lookAround=zs("yawVar",3)
if e.look and vw and n>=4 and zQ>=.6 and e.look~=vw then
s.cloneOdd=1.6
end
if f.screenAway then
s.screenAway=2
end
if f.phoneUp then
local ay=0
for _,v in U(em.phones)do
if v*f.phoneUp<0 then
ay=ay+1
end
end
if#em.phones>=2 and ay==#em.phones-1 then
s.phoneUpsideDown=2
elseif#em.phones==1 and f.phoneUpAbs and f.phoneUpAbs<-.6 then
s.phoneUpsideDown=1
end
end
if f.screenSig and f.screenSig~=""then
if _b(rO(f.screenSig),rO(af.Name),1,true)then
s.screenOdd=2.5
else
local dF,b5=0,0
for _,o in U(bz)do
if o~=e and o.f.screenSig then
b5=b5+1
if o.f.screenSig==f.screenSig then
dF=dF+1
end
end
end
if b5>=2 and dF==0 then
s.screenOdd=1.5
end
end
end
if f.sipRun>6 and G4<3 then
s.longSip=_l(.5+(f.sipRun-6)/3,2)
end
if f.foodRatio and f.foodRatio>.98 and(f.foodAge or 0)>8 and em.food>=1 and(not f.foodSig or(em.foodSig[f.foodSig]or 0)>=1)then
s.foodNotShrinking=1.6
end
if e.st.phantom>.6 then
s.phantomWatch=1.2
end
if f.cupUp and#em.cupsUp>=2 then
local d3=eD(em.cupsUp)
if _k(d3)>.5 and _k(f.cupUp)>.5 and f.cupUp*d3<0 then
s.propWrongWay=2.6
e.wrongProp="cup"
end
elseif f.cupUp and f.cupUp<-.7 then
s.propWrongWay=1
e.wrongProp="cup"
end
if f.penDown and#em.pens>=2 then
local d3=eD(em.pens)
if _k(d3)>.4 and _k(f.penDown)>.4 and f.penDown*d3<0 then
s.propWrongWay=2.6
e.wrongProp="pen"
end
end
if(s.propWrongWay or 0)>0 and(s.wristBend or 0)>=1.5 then
s.propWrongWay=s.propWrongWay*.3
end
e.nameText=e.nameText or 0
if e.nameText>0 then
s.playerNameText=e.nameText
end
if(cj.ev.ticket or 0)>.3 and n>=3 and em.tickets>=n*.5 and not(e.kinds and e.kinds.ticket)then
s.noTicket=1.8
end
s.flinch=zs("spike",2.5)
if f.float and bG.float and f.float-bG.float.med>.2 then
s.hover=zs("float",3)
if(f.float-bG.float.med)*Fd(e)>.6*(1+(eE-1)*.6)and bG.float.med*Fd(e)<.25 then
s.hover=_e(s.hover,2.4)
end
end
if f.transp>.3 and bG.transp and bG.transp.med<.1 then
s.seeThrough=2
else
s.seeThrough=zs("transp",4)
end
if f.glow>0 and bG.glow and bG.glow.med<.5 then
s.glow=2.2
end
if f.glowRed then
s.redGlow=cj.dark and 2.2 or 1.2
end
s.nightChange=zs("nightDelta",3)
if vL and em.faceN>=3 and Aa>=.6 and f.faceTex~=vL then
s.faceOdd=2.6
end
if e.st.faceChangedAt and _g()-e.st.faceChangedAt<20 then
s.faceChange=2-(_g()-e.st.faceChangedAt)/20
end
if uM and f.faceSide and f.faceSide~=uM and em.faceN>=3 then
s.faceShift=1.8
end
s.skinOdd=zs("skinDist",3.5)
if e.outOfBody then
s.outOfBody=e.outOfBody
end
local FM=(cj.ev.doppel or 0)>=.5
if f.doppel and(f.doppel>=.6 or(FM and f.doppel>=.35))then
s.lookalike=_l(2*f.doppel+.4+(FM and .9 or 0),3.4)
end
if e.soundOdd then
s.soundOdd=e.soundOdd
end
if((f.invisLimb or 0)>0 and em.invisN<=_e(1,n*.2))
or((f.invisRaw or 0)>0 and(em.invisRawN or 0)<=1 and n>=4)then
s.invisibleLimb=2.6
end
if(f.faceBack or 0)>0 and em.faceBackN<=_e(1,n*.2)and(f.headYaw or 0)<100 then
s.faceOnBack=2.6
end
if e.st.legSwapAt and gH.now-e.st.legSwapAt<25 then
s.legSwap=2.4
end
if not(cj.crowd>=.5 or cj.freeze>=.5)and em.awayN<=_e(1,n*.2)then
if e.st.idleSwapAt and gH.now-e.st.idleSwapAt<20 and not e.st.swapUnseen then
s.idleSwap=_l(1.4+(f.idleAway or 0)*.25,(f.idleAway or 0)>=4 and 2.9 or 2.2)
end
if e.st.propSwapAt and gH.now-e.st.propSwapAt<20 then
s.idleSwap=_e(s.idleSwap or 0,1.8)
end
end
local gm=aa.marks[e.model]
if gm and not fP.lab then
s.gameMarker=gm.str
end
if not fP.lab and _J(e.model)==_X then
local Jb,gW=_j(function()
return(_s(e.model:GetAttribute("GestureUntil"))or 0)>(_s(_v.DistributedGameTime)or _A)
end)
if Jb and gW then
s.longArm,s.wristBend,s.wristWobble,s.armCurl,s.propWrongWay,s.handInBody=0,0,0,0,0,nil
s.uneven=_l(s.uneven or 0,zs("legAsym",3))
end
_j(aa.Tok.Gate,aa.Tok,s,f,e.model:GetAttribute(_4)or(aa.W[e.model]and aa.W[e.model].idleName))
if aa.event~="Empty"then
s.ceiling=0
end
end
if f.rise and f.rise>.45 and f.grow>1.12 and em.standN<=_e(1,n*.2)and not yA then
s.standUp=2.2
end
if not fP.lab then
if dC.missing[e.model]and#dC.planes>0 then
s.noReflection=2
end
local vS=dC:Compare(e)
e.reflect=vS
if vS then
if vS.pitchDiff>20 then
s.reflectAwake=1.8
end
if vS.lookDiff>120 then
s.reflectBackHead=2
elseif vS.twinGaze>.85 and vS.lookDiff>30 then
s.reflectGaze=2
end
end
end
if nN then
local sc,sk=aB:Outlier(z)
if sc>.35 then
s.unlikeNormals=_l(.5+sc*.6,2)
e.outlierKey=sk
end
end
e.kind="npc"
e.key=e.model
e.name=e.model.Name
_a(fV,e)
end
for _,mV in _f(hL)do
_a(fV,mV)
end
local Bb=cj.key or"normal"
for _,e in U(fV)do
local st=self.Memory[e.key]
if not st then
st={ema={},samples=0}
self.Memory[e.key]=st
end
e.st=st
st.ema=st.ema or{}
st.persist=st.persist or{}
local l4=false
if rX and not fP.lab and e.kind=="npc"then
l4=(gH.now-(st.firstSeen or gH.now)<1)or(gH.now-gH.changedAt(e.model)<1.5)
end
e.settling=l4
local x=table.create(fI,0)
local xr=table.create(fI,0)
local oV,ag=0,nil
local f8=self.Dismissed[e.key]
local FI=bT.Focus[e.key]or 0
local vF=(not fP.lab and _J(e.model)==_X)and e.model:GetAttribute(_4)or nil
local gF=ab.IDLE_QUIET[_J(e.model)==_X and e.kind=="npc"and e.model:GetAttribute(_4)or false]
for i,a8 in U(eN)do
local oC=e.s[a8.key]or 0
if(a8.subject=="object"and e.kind~="object")or l4 then
oC=0
end
local hW=st.ema[i]or 0
local k=oC>hW and .4 or .13*(1-.65*FI)
local v=hW+(oC-hW)*k
if v<.02 then
v=0
end
st.ema[i]=v
local fy=1
local iU=rX and ab.PERSIST[a8.key]
if iU then
local pv=st.persist[i]or 0
pv=pv+(((oC>=.8)and 1 or 0)-pv)*(iU==true and .25 or iU)
st.persist[i]=pv
fy=_B(.25+pv*1.5,.25,1)
end
if l4 then
fy=0
end
if v>0 and not f8 then
local xt=AY(a8,cj)*zj(a8,cj)*fy*(gF and gF[a8.key]or 1)
if not fP.lab then
xt=xt*bm:Factor(a8.key,Bb)*bm:IdleFactor(a8.key,Bb,vF)
end
xr[i]=_l(v*xt,3)
x[i]=fP.lab and xr[i]or _e(xr[i]-dM:OffsetFor(i,a8.key,vF),0)
if x[i]<.02 then
x[i]=0
end
if x[i]>oV then
oV,ag=x[i],a8
end
end
end
e.x,e.xr=x,xr
e.maxTell,e.bestTell=oV,ag
local iw=aH:Logit(x)
local fT,EJ={},0
for i,a8 in U(eN)do
if x[i]>=.9 and a8.key~="unlikeNormals"and not fT[a8.family]then
fT[a8.family]=true
EJ=EJ+1
end
end
e.families=EJ
if EJ>=2 then
iw=iw+.35+.35*FI
end
if oV>0 then
local pk,DF=hz:Best(x)
if pk and DF>.75 and not(aa.SelfName.cases[pk]and not aa.SelfName.On)then
iw=iw+_l((DF-.75)*6,1.5)
e.proto=pk
end
end
if f8 then
iw=iw-6
end
e.logit=iw
end
return fV,bG
end
function ab:InferCase(e,cj)
local gm=aa.marks[e.key]
if gm and gm.case and bB[gm.case]then
return bB[gm.case]
end
local ag,eK,aO,hJ=nil,0,nil,0
local y4,r9=0,0
local xv=e.x
for _,c in U(fW)do
local bK,fH=0,0
if#c.tells>0 then
local i3,pA=0,0
for _,tk in U(c.tells)do
local a8=cM[tk]
local c1=xv[a8.index]*aH.w[a8.index]
bK=bK+c1
if c1>.3 then
i3=i3+1
if tk~="gameMarker"and tk~="unlikeNormals"then
pA=pA+1
fH=_e(fH,c1)
end
end
end
if(c.fromGame or c.selfNamed)and pA==0 and cj.expect~=c and e.proto~=c.name then
bK=0
end
if c.renamedTo or(c.selfNamed and not aa.SelfName.On)then
bK=0
end
if bK>0 then
bK=bK*(.8+.2*i3/#c.tells)
if c.event then
local ev=bI[c.event]
if ev and ev.soft then
bK=bK*(1+1.5*(cj.ev[c.event]or 0))
elseif not(ev and ev.undetectable)then
if cj.linked and(cj.ev[c.event]or 0)<.3 and self.SureNames~=false then
bK=0
else
bK=bK*(.25+1.5*(cj.ev[c.event]or 0))
end
end
end
if cj.category then
bK=bK*((c.cat==cj.category)and 1.3 or(self.SureNames~=false and .2 or .7))
end
if cj.expect==c then
bK=bK*2
elseif(c.fromGame or c.selfNamed)and e.proto~=c.name then
bK=bK*.35
end
local k=e.kinds or{}
if c.id==29 and not k.pen then
bK=bK*.3
elseif c.id==35 and not k.headphones then
bK=bK*.3
elseif c.id==14 and(k.pen or k.headphones)then
bK=bK*.6
elseif c.id==68 and e.wrongProp~="pen"then
bK=bK*.3
elseif c.name=="Upside Cup"and e.wrongProp~="cup"then
bK=bK*.3
elseif c.id==53 and cj.vanished==0 then
bK=bK*.7
end
end
end
local hE=0
if not(c.renamedTo or(c.selfNamed and not aa.SelfName.On))then
hE=eg:Score(c.name,xv)
bK=bK+5*hE
if e.proto==c.name then
bK=bK+1.5
end
end
if bK>eK then
aO,hJ=ag,eK
ag,eK,y4,r9=c,bK,hE,fH
elseif bK>hJ then
aO,hJ=c,bK
end
end
local rS=ag and(e.proto==ag.name or cj.expect==ag or y4>=.5)
if ag and not rS and self.SureNames~=false then
if gm and not gm.case and gm.str>=2.5 then
return nil,nil,eK
end
if r9<(self.NameClear or .8)then
return nil,ag,eK
end
end
if ag and not rS and self.SureNames~=false then
if eK<(self.NameMin or .6)or(aO and eK<hJ*(self.NameRatio or 1.35))then
return nil,ag,eK
end
end
return ag,aO,eK
end
function ab:TellList(e,aS)
local aw={}
for i,a8 in U(eN)do
local c=e.x[i]*aH.w[i]
if c>.05 then
_a(aw,{tell=a8,c=c,x=e.x[i]})
end
end
_t(aw,function(a,b)
return a.c>b.c
end)
local aG={}
for i=1,_l(aS or 3,#aw)do
if i==1 or aw[i].c>=_e(.15,aw[1].c*.25)then
_a(aG,aw[i].tell.label)
end
end
return#aG>0 and _h(aG,", ")or"-",aw
end
ab.IDLE_QUIET={
Stretch={twitch=.4,propWrongWay=.3,flinch=.5,stutter=.5},
Watch={headFollow=.6},
Read={headFollow=.6},
LookUp={headFollow=.5},
}
ab.GameSignalsOnly=true
ab.BodyTrust={orange=1.5,red=2.0,alone=.35,redAlone=.3,pOrange=.55,pRed=.88,hold=2.5}
function ab:Trusted(e,aO)
local s=e.s or{}
if(s.gameMarker or 0)>=2.8 or(s.invisibleLimb or 0)>=2 or(s.playerNameText or 0)>=2 then
return 3
end
if(s.gameMarker or 0)>=2 then
return 2
end
local B=self.BodyTrust
local mt=e.maxTell or 0
if e.rank==1 and B and mt>=B.orange and(aO or 0)<=mt*B.alone and e.p>=B.pOrange then
local st=e.st
if mt>=B.red and(aO or 0)<=mt*B.redAlone and e.p>=B.pRed and(st.bodyHold or 0)>=B.hold then
return 3
end
return 2
end
return 1
end
function ab:AssignTiers(fV,dt)
local qM=(self.Sensitivity-5)*.025
local cp=_K(fV)
_t(cp,function(a,b)
return a.p>b.p
end)
local Jg,KC=0,0
for _,e in U(cp)do
local v=e.maxTell or 0
if v>Jg then
Jg,KC=v,Jg
elseif v>KC then
KC=v
end
end
for ir,e in U(cp)do
local st=e.st
local hW=st.genTier or st.tier or 0
local B=self.BodyTrust
local GD=(e.maxTell or 0)>=Jg and KC or Jg
if ir==1 and B and(e.maxTell or 0)>=B.red and GD<=(e.maxTell or 0)*B.redAlone and e.p>=B.pRed then
st.bodyHold=(st.bodyHold or 0)+dt
else
st.bodyHold=0
end
local zM=ir==1 and(cp[2]and cp[2].logit or self.nullLogit-2)or cp[1].logit
local eE=e.logit-_e(zM,self.nullLogit-2)
local yi=ir==1 and e.p>=.78-qM and e.logit>=4.2 and eE>=1.5
local ew=e.logit>=(st.prevLogit or e.logit)-.35
st.prevLogit=e.logit
st.redHold=(yi and ew)and(st.redHold or 0)+dt or 0
local d7=0
local Mu=e.kind=="npc"and aa.marks[e.key]
local fy=(Mu and Mu.str>=(self.SureNow or 3.3))and 0 or 1
if(yi and st.redHold>=fy)or(hW==3 and ir==1 and e.p>=.6)then
d7=3
elseif(ir==1 and e.p>=.55-qM and e.logit>=2.5)or(hW>=2 and ir<=2 and e.p>=.4)then
d7=2
elseif(ir<=2 and e.maxTell>=1.1 and e.p>=.2-qM)or(hW>=1 and ir<=3 and e.maxTell>=.75 and e.p>=.12)then
d7=1
end
e.rank=ir
if d7>1 and self.GameSignalsOnly then
d7=_l(d7,self:Trusted(e,GD))
end
if self.Dismissed[e.key]then
d7=0
end
e.want=d7
end
do
local Bs={[3]=1,[2]=1,[1]=2}
for _,e in U(cp)do
local t=e.want
while t>0 and Bs[t]<=0 do
t=t-1
end
if t>0 then
Bs[t]=Bs[t]-1
end
e.genTier,e.st.genTier=t,t
end
end
local eV=self.Core and self.Core.sus
if eV and next(eV)then
local aM
for _,e in U(cp)do
local v=e.kind=="npc"and eV[e.key]and(self.Core.View(e.key)or{tier=0,p=0,r=0})
e.coreView=v or nil
if v then
v.want=v.tier
if v.tier==2 and(not aM or v.r>aM.coreView.r)then
aM=e
end
end
end
local dF={}
for _,e in U(cp)do
local v=e.coreView
if v and v.why and v.tier>0 and v.tier<3 then
dF[v.why]=(dF[v.why]or 0)+1
end
end
local mP=0
for _,e in U(cp)do
local v=e.coreView
if v and v.why and v.tier>0 and v.tier<3 and dF[v.why]>=3 then
v.want,v.p=0,_l(v.p,.1)
if aM==e then
aM=nil
end
elseif v and v.want==2 and e~=aM then
v.want=1
end
if v and v.want==3 then
mP=mP+1
end
end
for _,e in U(cp)do
local v=e.coreView
if v and mP>0 and v.want==2 then
v.want=1
end
if v then
v.final=self.Dismissed[e.key]and v.tier~=3 and 0 or v.want
local mk=aa.marks[e.key]
if(v.final or 0)<1 and not self.Dismissed[e.key]and mk and mk.src=="event"and _g()-mk.t<(mk.hold or 6)and aa.EvEngine and aa.EvEngine.On then
v.final,v.why=1,mk.label
end
end
end
elseif eV then
for _,e in U(cp)do
e.coreView=nil
end
end
if eV then
if self.Fuse then
local MQ,LA=_j(self.Fuse.Merge,cp,self.Dismissed)
if not MQ and not self.Fuse.warned then
self.Fuse.warned=true
warn("[Find the Anomaly Hub] engine mix error: ".._d(LA))
end
_j(self.Ledger.Track,cp)
end
for _,e in U(cp)do
local v=e.coreView
if v then
e.p,e.want=v.p,v.final
if v.why then
e.bestTell={label=v.why}
end
else
e.want,e.p=0,_l(e.p or 0,.05)
end
end
_t(cp,function(a,b)
if(a.want or 0)~=(b.want or 0)then
return(a.want or 0)>(b.want or 0)
end
return a.p>b.p
end)
local G7=0
for ir,e in U(cp)do
local t=e.want or 0
e.rank,e.tier,e.st.tier,self.Tier[e.key]=ir,t,t,t
G7=_e(G7,t)
end
return cp,G7
end
local i2=0
for _,e in U(cp)do
local t=e.genTier
e.tier=t
e.st.tier=t
self.Tier[e.key]=t
i2=_e(i2,t)
end
return cp,i2
end
function ab:Snapshot(au)
local xs,bU,y,jE={},{},0,{}
for i,e in U(self.Cands)do
xs[i]=_K(e.x)
bU[i]=e.key
if e.key==au then
y=i
end
jE[i]=e
end
if#xs==0 then
return nil
end
return{
X=xs,keys=bU,y=y,entries=jE,ctxKey=self.ctxKey,at=_g(),
wagon=aY.current,lead=self.Lead and self.Lead.key or nil,null=self.nullLogit,
name=(y>0 and self.Cands[y].name)or nil,category=self.ctx and self.ctx.category or nil,
}
end
local function iO(aE,er,qo,wt)
for i,_ in U(aE.entries)do
local DH=er and i==er
local MX=(er and i~=er)or(qo and i==qo)
for ti,a8 in U(eN)do
if aE.X[i][ti]>=.5 and(DH or MX)then
bm:Record(a8.key,aE.ctxKey,DH,wt)
end
end
end
end
local function sG(aE,er,bR)
local w=aE.wagon
local gD=er and aE.entries[er]
local vC="nothing"
if aE.lead then
for i,k in U(aE.keys)do
if k==aE.lead then
vC=aE.entries[i].name
end
end
end
if gD then
local AW=ab:TellList({x=aE.X[er]},3)
local vX={}
if gD.z then
local zs={}
for k,v in _f(gD.z)do
_a(zs,{k=k,v=v})
end
_t(zs,function(a,b)
return _k(a.v)>_k(b.v)
end)
for i=1,_l(3,#zs)do
_a(vX,_c("%s z%+.1f",zs[i].k,zs[i].v))
end
end
if aE.lead~=gD.key then
_a(aY.mistakes,_c("Wagon %s: I led with %s, the anomaly was %s%s. Its tells: %s. Strongest raw signals: %s",
w and _d(w.n)or"?",vC,gD.name,bR and(" ("..bR..")")or"",
AW,#vX>0 and _h(vX,", ")or"-"))
if#aY.mistakes>40 then
_u(aY.mistakes,1)
end
return false
end
return true
end
return nil
end
for i,t in U(eN)do
if t.key=="gameMarker"then
ab.MARKER_COL=i
end
end
function ab.maskMarker(aE)
local lK=ab.MARKER_COL
if not(lK and aE and aE.X)then
return aE
end
local fR=false
for _,ar in U(aE.X)do
if(ar[lK]or 0)>0 then
fR=true
end
end
if not fR then
return aE
end
local aw=_K(aE)
aw.X={}
for i,ar in U(aE.X)do
local r=_K(ar)
r[lK]=0
aw.X[i]=r
end
return aw
end
function ab:LearnSnapshot(aE,ak,wt,bR,g5)
if not aE then
return false
end
if ak=="is"and bR and aE.y>0 and g5~="reveal-weak"then
local au=aE.keys[aE.y]
_j(eg.Add,eg,bR,ab.PeakX[au]or aE.X[aE.y],1,au)
end
if ak~="none"and aE.y==0 then
return false
end
if ak=="is"then
aE=ab.maskMarker(aE)
end
local ex={X=aE.X,y=(ak=="none")and 0 or aE.y,kind=(ak=="not")and"not"or((g5=="signal"and ak=="is")and"pick"or"is"),wt=wt,real=ak~="not"or nil}
aH:Learn(ex,_p(10+20*wt),g5=="manual")
if ak=="is"then
iO(aE,aE.y,nil,wt*(g5=="manual"and 1 or .5))
if not bR and wt>=.3 and g5~="reveal-weak"then
local ok,nm=false,nil
if aa.SelfName.On then
ok,nm=_j(aa.SelfName.Resolve,aa.SelfName,aE)
end
if ok and nm then
bR=nm
end
end
if g5~="reveal-weak"then
hz:Add(bR or"Unknown",aE.X[aE.y],wt)
end
self.Dismissed[aE.keys[aE.y]]=nil
elseif ak=="not"then
iO(aE,nil,aE.y,wt*(g5=="manual"and 1 or .5))
if g5=="manual"then
self.Dismissed[aE.keys[aE.y]]=true
end
else
iO(aE,0,nil,wt*.5)
end
local w=aE.wagon
if w and(g5=="study"or g5=="reveal-weak")then
aY:Note(_c("best guess (not the truth): %s",aE.entries[aE.y]and aE.entries[aE.y].name or"?"))
w=nil
end
if w then
if ak=="is"then
w.truth=aE.entries[aE.y].name
w.truthKey=aE.keys[aE.y]
w.truthCase=bR
sG(aE,aE.y,bR)
elseif ak=="not"and aE.lead==aE.keys[aE.y]then
w.wrongKey=aE.keys[aE.y]
_a(aY.mistakes,_c("Wagon %s: %s was normal, but I led with it. Its tells are now trusted less here.",_d(w.n),aE.entries[aE.y].name))
elseif ak=="none"then
w.truth="no anomaly"
end
aY:Note(_c("%s label (%s, weight %.1f): %s",g5 or"manual",ak,wt,aE.name or"wagon"))
end
return true
end
local bN={Enabled=true,Weight=.5,pending=nil,undo=nil,last="Nothing learned automatically yet."}
function bN:Pick(au,i7)
if not ab.Enabled or not au or not ab.Entries[au]then
return
end
local aE=ab:Snapshot(au)
if aE and aE.y>0 and#aE.X>=3 then
self.pending={snap=aE,t=_g(),key=au,how=i7}
ai:Pick(au,aE)
end
end
function bN:Apply(ak,wt,bR)
local p=self.pending
self.pending=nil
if not self.Enabled then
return
end
self.undo={learner=aH:Save(),silencer=bm:Save(),seen=bm:SaveSeen(),name=p.snap.name,kind=ak}
p.snap.applied=ak
ab:LearnSnapshot(p.snap,ak,wt,bR,"auto")
self.last=_c("%s → %s (weight %.2f)%s",p.snap.name or"?",ak=="is"and"anomaly"or"normal",wt,bR and(" · "..bR)or"")
end
function bN:Undo()
local u=self.undo
if not u then
return false
end
aH:Load(u.learner)
bm.stats=u.silencer
bm.seen=u.seen or bm.seen
self.undo=nil
self.last="Undid the last automatic label (".._d(u.name)..")."
return true
end
function bN:Update()
local p=self.pending
if not p then
return
end
local ie=_g()-p.t
local kj,kA=false,false
for t in _f(as.visible)do
local yB=ai:Classify(t)
local eU=t
for _,c in U(fW)do
if#c.name>3 and _b(eU,_P(c.name),1,true)then
eU=yU(eU,_P(c.name))
end
end
if hN(eU,ih.success)or yB=="success"then
kj=true
end
if hN(eU,ih.failure)or yB=="failure"then
kA=true
end
end
local cF=as.outcomeAt>=p.t-.1 or ai.wordAt>=p.t-.1
local gv=aa.verdict
if aa.hintSeen then
cF,kj,kA=false,false,false
if gv and gv.t>=p.t-.1 and gv.m==p.key then
cF,kj,kA=true,gv.kind=="success",gv.kind=="failure"
end
elseif gv and gv.t>=p.t-.1 then
cF,kj,kA=true,gv.kind=="success",gv.kind=="failure"
end
if cF and kj and not kA then
local bR=(as.caseSeen and as.caseSeenAt>=p.t-.1)and as.caseSeen.name or nil
self:Apply("is",self.Weight,bR)
elseif cF and kA and not kj then
self:Apply("not",self.Weight)
elseif ie>8 then
self.pending=nil
end
end
ai.wordAt=-100
local function u2(t)
t=_o(t,"%d+","#")
t=_o(t,"[|~=:;]"," ")
t=_o(t,"%s+"," ")
if#t<3 or#t>40 or not _b(t,"%a%a")then
return nil
end
local _,ec=_o(t,"%a+","")
if _b(t,"#",1,true)and ec<=2 then
return nil
end
return t
end
function ai:Classify(t)
local ph=u2(t)
local w=ph and self.words[ph]
if not w then
return nil
end
local aW=_e(w.a,1)
if w.s>=2 and w.s>=3*w.f and w.s>=.6*aW then
return"success"
elseif w.f>=2 and w.f>=3*w.s and w.f>=.6*aW then
return"failure"
end
return nil
end
function ai:Hurt(aL,cy)
local ad=_g()
if not cy and(aa.hintSeen or af:GetAttribute("Lives")~=nil)then
return
end
if ad-self.hurtAt>1 then
self.hurtWhy=aL
if aL~="wrong pick"and aa.Score then
_j(aa.Score.Hurt)
end
end
self.hurtAt=ad
end
function ai:Begin()
local bF=af.Character and af.Character:FindFirstChild(_U)
self.cur={
t0=_g(),picks={},peaks={},names={},snap=nil,snapPeak=nil,peakP=0,
number=as.wagonNumber,red=nil,
logbook=aY.current,seenPhrases={},
samples={},pos={},cam={},snaps={},
}
self.lastSnapAt=0
self.cur.startPos=bF and bF.Position or nil
end
function ai:Pick(au,aE)
local az=self.cur
if not self.Enabled or not az then
return
end
for _,pk in U(az.picks)do
if pk.key==au and _g()-pk.t<3 then
return
end
end
_a(az.picks,{key=au,snap=aE,t=_g(),name=aE.name})
end
function ai:End(Dd)
local az=self.cur
self.cur=nil
if not az then
return
end
az.tEnd=_g()
az.advanced=Dd
_a(self.records,az)
if#self.records>4 then
local e2=_u(self.records,1)
local ok,ht=_j(self.Finalize,self,e2)
if not ok then
warn("[Find the Anomaly Hub] learning error: ".._d(ht))
end
end
end
function ai:WatchPlayer()
local vT=af.Character
if vT~=self.lastChar then
if self.lastChar~=nil and vT~=nil then
self:Hurt("respawned")
end
self.lastChar,self.lastHealth=vT,nil
end
local h9=vT and vT:FindFirstChildOfClass("Humanoid")
if h9 then
if self.lastHealth and h9.Health<self.lastHealth-1 then
self:Hurt("lost health")
end
self.lastHealth=h9.Health
end
local n=as.wagonNumber
if n and self.lastNumber and n<self.lastNumber then
self:Hurt("sent back to wagon "..n)
end
self.lastNumber=n or self.lastNumber
local jN=nil
for t in _f(as.visible)do
local v=_i(t,"LIVES?%D-(%d+)")or _i(t,"(%d+)%s*LIVES?")or _i(t,"HEARTS?%D-(%d+)")
if v then
jN=_s(v)
break
end
end
if jN and self.lastLives and jN<self.lastLives then
self:Hurt("lost a life")
end
self.lastLives=jN or self.lastLives
if as.outcomeAt>(self.lastOutcomeAt or 0)then
self.lastOutcomeAt=as.outcomeAt
if as.outcome=="failure"or as.outcome=="timeout"then
self:Hurt("the game said so")
end
end
local ad=_g()
for _,t in U(as.fresh)do
local cr=self.cur
if cr and ai.Rec.On then
cr.hints=cr.hints or{}
local g6=_r(_d(t),1,90)
if#cr.hints<30 and not cr.hints[g6]then
cr.hints[g6]=true
_a(cr.hints,g6)
end
end
local ph=u2(t)
if ph then
_a(self.textLog,{t=ad,ph=ph})
if self.cur and not self.cur.seenPhrases[ph]then
self.cur.seenPhrases[ph]=true
local w=self.words[ph]or{s=0,f=0,a=0}
w.a=w.a+1
self.words[ph]=w
end
local ak=self:Classify(t)
if ak then
self.wordAt=ad
if ak=="failure"then
self:Hurt("the game said \""..ph.."\"")
end
end
end
end
while#self.textLog>60 do
_u(self.textLog,1)
end
end
function ai:Observe(dV)
if not self.Enabled then
return
end
self:WatchPlayer()
local az=self.cur
if not az then
self:Begin()
az=self.cur
end
local ad=_g()
if self.SignalTeach~=false and not az.signal and aa.event~="Parasite"then
local hX,m9=nil,false
az.markFirst=az.markFirst or{}
for _,e in U(dV.Cands)do
local gm=e.kind=="npc"and aa.marks[e.model]
if gm and gm.str>=3 and not gm.learned then
az.markFirst[e.key]=az.markFirst[e.key]or ad
if ad-az.markFirst[e.key]>=1 then
if hX then
m9=true
end
hX=e
end
end
end
if hX and not m9 then
local aE=dV:Snapshot(hX.key)
if aE and aE.y>0 and#aE.X>=3 then
local gm=aa.marks[hX.model]
az.signal={key=hX.key,snap=aE,case=gm.case,label=gm.label,name=hX.name,t=ad}
end
end
end
az.rawPeaks=az.rawPeaks or{}
az.gw=az.gw or{}
if aa.event~="Off"and not az.event then
az.event=aa.event
end
for _,e in U(dV.Cands)do
if e.kind=="npc"and not az.gw[e.key]and aa.W[e.model]then
az.gw[e.key]=aa.W[e.model]
end
end
for _,e in U(dV.Cands)do
local Mx=e.kind=="npc"and not e.settling and e.st and e.st.ema
if Mx and aa.event=="Off"then
local rp=az.rawPeaks[e.key]
if not rp then
local av=_J(e.model)==_X and e.model:GetAttribute(_4)or nil
rp={idle=_z(av)==_Z and av or nil,ctx=dV.ctxKey or"normal",v={}}
az.rawPeaks[e.key]=rp
end
for i=1,fI do
local v=Mx[i]or 0
if v>(rp.v[i]or 0)then
rp.v[i]=v
end
end
end
end
for _,e in U(dV.Cands)do
if e.kind=="npc"and e.xr then
local pk=az.peaks[e.key]
if not pk then
pk=table.create(fI,0)
az.peaks[e.key]=pk
az.names[e.key]=e.name
end
for i=1,fI do
if e.xr[i]>pk[i]then
pk[i]=e.xr[i]
end
end
end
end
if dV.Lead and dV.Lead.tier==3 then
az.red=az.red or{key=dV.Lead.key,name=dV.Lead.name}
end
if self.Rec.On then
az.dumps=az.dumps or _q({},{__mode="k"})
if not az.dumpedAll and ad-az.t0>=6 and#dV.Cands>=2 then
az.dumpedAll=true
for _,e in U(dV.Cands)do
if e.kind=="npc"then
az.dumps[e.key]=self.Rec.Dump(e.model)
end
end
end
local ld=dV.Lead
if ld and ld.kind=="npc"and(ld.tier or 0)>=2 and ad-(az.dumpAt or 0)>=3 then
az.dumpAt=ad
az.dumps[ld.key]=self.Rec.Dump(ld.model)
end
end
az.flagged=az.flagged or{}
for _,e in U(dV.Cands)do
local t=e.kind=="npc"and(e.tier or 0)or 0
local fl=az.flagged[e.key]
if t>=1 and(not fl or t>fl.tier)then
local aE=dV:Snapshot(e.key)
if aE and aE.y>0 then
az.flagged[e.key]={tier=t,snap=aE,name=e.name,p=e.p or 0}
end
end
end
local bj=_v.CurrentCamera
if bj then
gq(az.cam,{t=ad,p=bj.CFrame.Position},32)
end
for _,e in U(dV.Group)do
local bF=e.rig and e.rig.root
if bF and bF.Parent then
local wM=az.pos[e.model]
if not wM then
wM={}
az.pos[e.model]=wM
az.names[e.model]=az.names[e.model]or e.model.Name
end
gq(wM,{t=ad,p=bF.Position},32)
end
end
if#dV.Cands>=2 and ad-(self.lastSnapAt or 0)>=1 then
self.lastSnapAt=ad
local aE=dV:Snapshot(nil)
az.snap=aE
if aE then
gq(az.snaps,aE,8)
end
for _,e in U(dV.Cands)do
if e.kind=="npc"and e.z and e.f and not e.settling then
local zr,fr={},{}
for _,j0 in U(j8)do
zr[j0[1]],fr[j0[1]]=e.z[j0[1]],e.f[j0[1]]
end
local ac=az.samples[e.key]
if not ac then
ac={}
az.samples[e.key]=ac
end
gq(ac,{z=zr,f=fr},15)
end
end
local p=1-(dV.PNone or 1)
if aE and p>=az.peakP then
az.peakP,az.snapPeak=p,aE
end
end
for _,pk in U(az.picks)do
self:Resolve(pk,az,ad)
end
self:CheckReveal(az,ad)
for i=#self.records,1,-1 do
local r=self.records[i]
for _,pk in U(r.picks)do
self:Resolve(pk,r,ad)
end
self:CheckReveal(r,ad)
if ad-r.tEnd>=5 then
_u(self.records,i)
self:Finalize(r)
end
end
end
local function ra(aP)
if _J(aP)~=_X or not aP:IsDescendantOf(_v)then
return true
end
local h9=aP:FindFirstChildOfClass("Humanoid")
return h9~=nil and(_s(h9.Health)or 1)<=0
end
function ai:Verdict(m,sR)
for _,az in U({self.cur,table.unpack(self.records)})do
for i=#(az and az.picks or{}),1,-1 do
local pk=az.picks[i]
if pk.key==m and _g()-pk.t<10 then
pk.result,pk.byGame,pk.vt=sR,true,_g()
if sR=="wrong"and _J(m)==_X then
ab.Dismissed[m]=true
end
return true
end
end
end
return false
end
function ai:Resolve(pk,az,ad)
if pk.result then
return
end
if aa.hintSeen then
if ad-pk.t>=8 then
pk.result="unclear"
end
return
end
local ie=ad-pk.t
if self.hurtAt>=pk.t-.2 and self.hurtAt<=pk.t+3 then
pk.result="wrong"
if _J(pk.key)==_X then
ab.Dismissed[pk.key]=true
end
elseif ie>=3 then
if ra(pk.key)or(az.tEnd and az.tEnd-pk.t<5)then
pk.result="right"
else
pk.result="unclear"
end
end
end
function ai:LearnWords(ak,t0,t1)
local aC={}
for _,fE in U(self.textLog)do
if fE.t>=t0 and fE.t<=t1 and not aC[fE.ph]then
aC[fE.ph]=true
local w=self.words[fE.ph]or{s=0,f=0,a=1}
if ak=="success"then
w.s=w.s+1
else
w.f=w.f+1
end
self.words[fE.ph]=w
end
end
end
function ai:Calibrate(az,sI)
local aS=0
for au,pk in _f(az.peaks)do
if au~=sI then
aS=aS+1
local av=_J(au)==_X and au:GetAttribute(_4)or nil
for i=1,fI do
dM:Add(i,pk[i])
if _z(av)==_Z then
dM:AddIdle(av,i,pk[i])
end
end
end
end
return aS
end
function ai:CheckReveal(az,ad)
local h=self.hurtAt
if az.revealFor==h or h<az.t0 or h>(az.tEnd or ad)+.5 or ad-h<1.5 then
return
end
az.revealFor=h
local j=aa.jumper
if j and aa.jumperAt and _k(aa.jumperAt-h)<5 and az.pos[j]then
az.reveal={key=j,at=h,name=az.names[j]or"?",direct=true}
return
end
local vV=nil
for _,c in U(az.cam)do
if c.t<=h+.5 then
vV=c.p
end
end
if not vV then
return
end
local sP={}
for au,wM in _f(az.pos)do
local p0=nil
for _,GA in U(wM)do
if GA.t<=h-2 then
p0=GA.p
end
end
if p0 then
local tW,be=(p0-vV).Magnitude,0
for _,GA in U(wM)do
if GA.t>=h-1.5 and GA.t<=h+1.5 then
tW=_l(tW,(GA.p-vV).Magnitude)
be=_e(be,(GA.p-p0).Magnitude)
end
end
local v2=(p0-vV).Magnitude-tW
if be>=2.5 and v2>=2 then
_a(sP,{key=au,approach=v2})
end
end
end
_t(sP,function(a,b)
return a.approach>b.approach
end)
local ag,aO=sP[1],sP[2]
if ag and(not aO or aO.approach<ag.approach*.45)then
az.reveal={key=ag.key,at=h,name=az.names[ag.key]or"?"}
end
end
local function kY(az,au,t)
local dj=nil
for _,aE in U(az.snaps)do
if aE.at<=t-1 then
for i,k in U(aE.keys)do
if k==au then
dj={X=aE.X,keys=aE.keys,y=i,entries=aE.entries,ctxKey=aE.ctxKey,at=aE.at,
wagon=aE.wagon,lead=aE.lead,name=aE.entries[i].name}
end
end
end
end
return dj
end
function ai:FeedBank(az,sI)
local aS=0
for au,ac in _f(az.samples)do
if au~=sI then
for _,ar in U(ac)do
aB:Add(ar.z,ar.f)
aS=aS+1
end
end
end
return aS
end
function ai:Contrast(az,au)
local aN,ay={},{}
for k,ac in _f(az.samples)do
local zU=k==au and aN or ay
for _,ar in U(ac)do
for _,j0 in U(j8)do
local v=ar.z[j0[1]]
if v then
v=j0[3]and _k(v)or v
zU[j0[1]]=_e(zU[j0[1]]or-_A,v)
end
end
end
end
local aw={}
for k,v in _f(aN)do
local o=ay[k]
if o and v>=2 and v>o+1 then
aw[k]=true
end
end
return aw
end
function ai:Study(az,au,o8)
local ac=az.samples[au]
local bo=aB:Size()
if not ac or#ac==0 or bo<100 then
return _c("not enough normal passengers to compare with yet (%d)",bo)
end
local CN=self:Contrast(az,au)
local b6,y3,CZ={},nil,-1
for _,ar in U(ac)do
local sc=aB:Outlier(ar.z)
if sc>CZ then
y3,CZ=ar,sc
end
for _,j0 in U(j8)do
if aB:Excess(j0[1],ar.z[j0[1]],j0[3])>0 then
b6[j0[1]]=true
end
end
end
local D4=o8 and 1 or 3
aB.featN=aB.featN+D4
for k in _f(b6)do
aB.featHit[k]=(aB.featHit[k]or 0)+(CN[k]and D4 or 1)
end
local FP=aB:Describe(y3.z,3)
if#FP==0 then
return _c("compared with %d normal passengers it looked normal in every body measurement%s",bo,
o8 and""or": its clue is in behaviour, objects, light or sound")
end
return _c("compared with %d normal passengers it stood out in: %s",bo,_h(FP,", "))
end
function ai:IdleTrust(az,gp,pN)
local n=0
for au,rp in _f(az.rawPeaks or{})do
local DH=gp~=nil and au==gp
if rp.idle and(pN==nil or pN[au])then
bm:Seen(rp.ctx,rp.idle,DH,1)
for i,a8 in U(eN)do
if(rp.v[i]or 0)>=.8 then
bm:RecordIdle(a8.key,rp.ctx,rp.idle,DH,1)
end
end
n=n+1
end
end
return n
end
function ai:TokLearn(az,dN,pE)
local f3={}
for au in _f(az.gw or{})do
if au~=dN and not(pE and pE[au])then
_a(f3,au)
end
end
_j(aa.Tok.LearnWagon,aa.Tok,az,dN,f3)
end
function ai:Correct(az,gp,pE)
local jq={}
for au,fl in _f(az.flagged or{})do
if au~=gp and not(pE and pE[au])then
local x=fl.snap.X and fl.snap.X[fl.snap.y]
local av=_J(au)==_X and au:GetAttribute(_4)or nil
local D4=fl.tier>=2 and 3 or 1
local sT={}
for i,a8 in U(eN)do
local v=x and x[i]
if v and v>=.5 and not ge[a8.key]then
if _z(av)==_Z then
for _=1,D4 do
dM:AddIdle(av,i,v)
end
end
_a(sT,a8.label)
end
end
if fl.tier>=2 and not fl.snap.applied then
ab:LearnSnapshot(fl.snap,"not",.3,nil,"play")
end
self.stats.corrected=(self.stats.corrected or 0)+1
_a(jq,_c("%s (%s%s)",fl.name or"?",({"yellow","orange","red"})[fl.tier]or"?",
#sT>0 and": ".._h(sT,", ")or""))
end
end
if#jq>0 then
bh:Add("learn","Flagged but normal, now quieter: ".._h(jq,"; "))
end
return#jq
end
function ai:Surprise(az,au,aE)
local e=aE and aE.entries and aE.entries[aE.y]
local MW=az.flagged and next(az.flagged)~=nil and not(az.flagged[au]and az.flagged[au].tier>=3)
if not e or((e.p or 0)>=.3 and not MW)then
return false
end
local B0=ab.maskMarker(aE)
local wt=ai.SurpriseWeight or .6
aH:Learn({X=B0.X,y=B0.y,kind="pick",wt=wt,real=true},_p(10+20*wt),false)
self.stats.surprises=(self.stats.surprises or 0)+1
return true
end
function ai:BankSuspect(az)
local aQ={}
for au,ac in _f(az.samples)do
local ag=0
for _,ar in U(ac)do
ag=_e(ag,(aB:Outlier(ar.z)))
end
_a(aQ,{key=au,sc=ag})
end
_t(aQ,function(a,b)
return a.sc>b.sc
end)
local a,b=aQ[1],aQ[2]
if a and aB:Size()>=300 and a.sc>=1 and(not b or b.sc<a.sc*.5)then
return a.key,a.sc
end
return nil
end
function ai:LearnReveal(az,aL)
local rv=az.reveal
local aE=rv and kY(az,rv.key,rv.at)
if not aE then
return false
end
local p=aE.entries[aE.y].p or 0
local bR=(as.caseSeen and as.caseSeenAt>=rv.at-2)and as.caseSeen.name or nil
local e=aE.entries[aE.y]
local AX=0
for i=1,#eN do
if aE.X[aE.y][i]and aE.X[aE.y][i]>=.5 then
AX=AX+1
end
end
local ub=p>=.15 or AX>=1 or bR~=nil or(e and aa.marks[e.key])
local wt=ub and .35 or .1
if not ub then
aE.weakReveal=true
else
bT:LearnOdd(rv.key,"reveal")
end
ab:LearnSnapshot(aE,"is",wt,bR,ub and"reveal"or"reveal-weak")
self.stats.revealed=self.stats.revealed+1
bh:Add("learn",_c("Reveal: %s came after you · learned at weight %.2f (%s)",rv.name,wt,ub and"backed by other evidence"or"nothing else agreed"))
local A4=self:Study(az,rv.key,p>=.3)
_a(aY.mistakes,_c("%s: %s came after you, so it was the anomaly. I had it at %d%%%s; %s.",
aL,rv.name,_p(p*100+.5),p<.3 and" (not flagged)"or"",A4))
return true
end
function ai:Finalize(az)
do
_j(aa.World.Record,aa.World,az)
if _z(self.Replay)=="number"and self.Replay>0 then
_j(aH.Rehearse,aH,self.Replay)
end
end
local st=self.stats
local dc=az.number and("wagon "..az.number)or"the last wagon"
local bC,iI=nil,{}
for _,pk in U(az.picks)do
if pk.result=="right"and not bC then
bC=pk
elseif pk.result=="wrong"then
_a(iI,pk)
end
end
local Cm=self.hurtAt>=az.t0 and self.hurtAt<=az.tEnd+5
local ts=aa.teamShot
if Cm and ts and ts.m and ts.t>=az.t0-1 and self.hurtAt>=ts.t-1 and self.hurtAt<=ts.t+4 and not(az.reveal and az.reveal.key==ts.m)then
local aN=false
for _,pk in U(az.picks)do
if _k(self.hurtAt-pk.t)<=3 then
aN=true
end
end
if not aN then
Cm=false
az.teamWrong=true
end
end
for _,pk in U(iI)do
if(self.hurtAt>=pk.t-.2 and self.hurtAt<=pk.t+3)or(pk.vt and _k(self.hurtAt-pk.vt)<=1.5)then
Cm=false
end
end
local l8=false
az.wrongKeys={}
for _,pk in U(iI)do
az.wrongKeys[pk.key]=true
end
if#iI>0 then
local ju={}
for k in _f(az.wrongKeys)do
_a(ju,k)
end
_j(aa.Tok.LearnWagon,aa.Tok,az,nil,ju)
self:IdleTrust(az,nil,az.wrongKeys)
for k in _f(az.wrongKeys)do
if az.rawPeaks then
az.rawPeaks[k]=nil
end
end
end
for _,pk in U(iI)do
st.wrongPicks=st.wrongPicks+1
local pe=pk.snap.entries and pk.snap.entries[pk.snap.y]
if not pk.snap.applied and(pe and pe.p or 0)>=.25 then
ab:LearnSnapshot(pk.snap,"not",.4,nil,"play")
end
local pm=pe and pe.key or pk.key
local av=_J(pm)==_X and pm:GetAttribute(_4)
local x=pk.snap.X and pk.snap.X[pk.snap.y]
if ai.TeachIdle~=false and _z(av)==_Z and x then
local wH={}
for i,a8 in U(eN)do
local v=x[i]
if v and v>=.5 and not ge[a8.key]then
for _=1,6 do
dM:AddIdle(av,i,v)
end
_a(wH,a8.label)
end
end
if#wH>0 then
bh:Add("learn",_c("Proven normal while doing %s: %s now count less for that idle",av,_h(wH,", ")))
end
end
self:LearnWords("failure",pk.t,pk.t+3)
if az.reveal and az.reveal.key~=pk.key and not l8 then
aH.Conf:Add(pk.snap,az.reveal.key)
end
if az.reveal and az.reveal.key~=pk.key and not l8 then
l8=self:LearnReveal(az,(az.number and("Wagon "..az.number)or"Wrong pick")..", you picked "..(pk.name or"a normal passenger"))
if l8 then
self:FeedBank(az,az.reveal.key)
end
end
end
local tk=aa.teamKill
if not az.signal and not bC and tk and tk.t>=az.t0-1 and tk.t<=(az.tEnd or _g())+8 then
local aW=az.snapPeak or az.snap
for i,k in U(aW and aW.keys or{})do
if k==tk.m then
local aE=_K(aW)
aE.y=i
aE.name=aW.entries[i]and aW.entries[i].name
local cs=as.caseSeen and(as.caseSeenAt or 0)>=tk.t-2 and as.caseSeen.name or nil
az.signal={key=tk.m,snap=aE,name=aE.name,label="a teammate caught it",t=tk.t,case=cs}
az.teamCaught=true
break
end
end
end
local ca
local bM=az.signal
if bM then
for _,pk in U(iI)do
if pk.key==bM.key then
bM=nil
bh:Add("learn","The game's marker on "..(az.names[pk.key]or"a passenger").." was wrong this time: not learned")
break
end
end
end
if bM and bC and bC.key~=bM.key then
bM=nil
end
if bM and az.reveal and az.reveal.key~=bM.key then
bM=nil
end
if bC and bM and bC.key==bM.key then
bC.signalBacked=true
end
if bM and not bC then
ca="signal"
st.signal=(st.signal or 0)+1
ab:LearnSnapshot(bM.snap,"is",ai.SignalWeight or .5,bM.case,"signal")
self:FeedBank(az,bM.key)
self:Correct(az,bM.key,az.wrongKeys)
self:IdleTrust(az,bM.key)
self:TokLearn(az,bM.key,az.wrongKeys)
if bM.case then
_j(aa.World.Caught,aa.World,az.event,bM.case)
end
do
aH.Conf:Add(bM.snap,bM.key)
end
local n=self:Calibrate(az,bM.key)
if az.teamCaught then
self.last=_c("%s: a teammate caught %s. Learned its look and %d normal passengers.",dc,bM.name or"the anomaly",n)
else
self.last=_c("%s: the game gave away %s (%s). Learned its look and %d normal passengers.",dc,bM.name or"the anomaly",bM.label or"marker",n)
end
elseif bC and not Cm then
ca="found"
st.found=st.found+1
if not bC.snap.applied then
local bR=(as.caseSeen and as.caseSeenAt>=bC.t-.1)and as.caseSeen.name or nil
ab:LearnSnapshot(bC.snap,"is",bC.signalBacked and .6 or .4,bR,"play")
end
self:LearnWords("success",bC.t,bC.t+3)
local zm=self:Surprise(az,bC.key,bC.snap)
local tM=(bC.snap.entries[bC.snap.y].p or 0)>=.3 and not zm
local A4=self:Study(az,bC.key,tM)
if not tM and as.caseSeen and aa.NoteReal then
_j(aa.NoteReal,as.caseSeen.name,"found")
end
if not tM then
_a(aY.mistakes,_c("%s: you found %s and I had not flagged it; %s. Learned it at triple speed.",dc,bC.name or"it",A4))
end
self:Correct(az,bC.key,az.wrongKeys)
self:IdleTrust(az,bC.key)
self:TokLearn(az,bC.key,az.wrongKeys)
self:FeedBank(az,bC.key)
do
aH.Conf:Add(bC.snap,bC.key)
end
local n=self:Calibrate(az,bC.key)
self.last=_c("%s: you found %s. %d other passengers taught me what normal looks like.",dc,bC.name or"the anomaly",n)
elseif Cm then
ca="missed"
st.missed=st.missed+1
local aE=az.snapPeak or az.snap
local oM=(not az.reveal)and self:BankSuspect(az)or nil
if az.reveal then
aH.Conf:Add(aE,az.reveal.key)
end
if as.caseSeen and(as.caseSeenAt or 0)>=az.t0 and aa.NoteReal then
_j(aa.NoteReal,as.caseSeen.name,"missed")
end
if az.reveal and self:LearnReveal(az,dc..", missed")then
self:FeedBank(az,az.reveal.key)
elseif oM and kY(az,oM,self.hurtAt)then
local fF=kY(az,oM,self.hurtAt)
ab:LearnSnapshot(fF,"is",.2,nil,"study")
_a(aY.mistakes,_c("%s: missed. Best guess %s: %s.",dc,fF.name or"?",self:Study(az,oM,false)))
elseif aE and#aE.X>=2 then
aH:Learn({X=aE.X,y=0,kind="bag",wt=.3},12,true)
local bf={}
for _,e in U(aE.entries)do
_a(bf,e)
end
_t(bf,function(a,b)
return(a.p or 0)>(b.p or 0)
end)
local aV={}
for i=1,_l(3,#bf)do
_a(aV,_c("%s %d%%",bf[i].name or"?",_p((bf[i].p or 0)*100+.5)))
end
_a(aY.mistakes,_c("%s: an anomaly was missed (%s). My suspects were: %s. I now trust those tells a little more.",
dc,self.hurtWhy or"you were hurt",_h(aV,", ")))
if#aY.mistakes>40 then
_u(aY.mistakes,1)
end
end
self:LearnWords("failure",self.hurtAt-1,self.hurtAt+2)
self.last=_c("%s: something was missed (%s). Studying the suspects.",dc,self.hurtWhy or"you were hurt")
elseif az.teamWrong and not bC then
self.last=_c("%s: a teammate shot a normal passenger and the team lost a life. Not counted as your miss.",dc)
bh:Add("learn",self.last)
return
elseif#az.picks==0 and az.advanced and az.tEnd-az.t0>=4 then
ca="clean"
st.clean=st.clean+1
self:FeedBank(az,nil)
local n=self:Calibrate(az,nil)
local aE=az.snapPeak or az.snap
do
aH.Conf:Add(aE,nil)
end
if aE and#aE.X>=2 and az.peakP>=.35 then
ab:LearnSnapshot(aE,"none",.25,nil,"play")
end
if az.red then
st.falseAlarms=st.falseAlarms+1
_a(aY.mistakes,_c("%s passed with no anomaly, but I was sure about %s. Its tells were quieted.",dc,az.red.name or"?"))
if#aY.mistakes>40 then
_u(aY.mistakes,1)
end
end
self.last=_c("%s passed cleanly: %d normal passengers studied.",dc,n)
elseif#iI>0 then
ca="wrong"
if az.logbook then
az.logbook.wrongKey=iI[1].key
end
self.last=_c("%s: %s was a normal passenger (the game said wrong passenger). Its tells now count less.",dc,iI[1].name or"your pick")
else
return
end
do
local aE=az.snapPeak or az.snap
local Gn=(bC and bC.key)or(ca=="signal"and bM and bM.key)or(ca=="missed"and az.reveal and az.reveal.key)or nil
if ca=="clean"and ab.Score then
_j(ab.Score.Clean,ab.Score,ab.Ledger.CarOfKeys(az.names))
end
if ab.Core then
if not Gn and ca=="clean"then
_j(ab.Core.Teach,nil,aE and aE.keys or{},ca)
end
end
end
st.wagons=st.wagons+1
if az.logbook then
az.logbook.play=ca
end
do
_j(self.Record,self,az,ca,bC,bM)
end
self.dirty=true
end
ai.Rec={On=X.saved.recOn~=false,folder="FindTheAnomalyHub/training",count=0,CAP=20000000}
function ai.Rec.CopyAll()
local R=ai.Rec
local aV={}
_j(function()
for _,f in U(X.listfiles(R.folder))do
local nm=_i(_d(f),"[^/\\]+$")
if nm and _i(nm,"%.txt$")then
_a(aV,nm)
end
end
end)
if#aV==0 then
for d=0,30 do
local nm=os.date("%Y-%m-%d",os.time()-d*86400)..".txt"
local ok,Ll=_j(X.isfile,R.folder.."/"..nm)
if ok and Ll then
_a(aV,nm)
end
end
end
_t(aV,function(a,b)
return a>b
end)
local bi,bo,hR={},0,0
for _,nm in U(aV)do
local ok,bx=_j(X.readfile,R.folder.."/"..nm)
if ok and _z(bx)==_Z and bo+#bx<=3500000 then
_a(bi,"#FILE "..nm.."\n"..bx)
bo,hR=bo+#bx,hR+1
end
end
_a(bi,"#LOGBOOK\n"..aY:Recent(60).."\n#MISTAKES\n"..aY:Mistakes(40))
if ab.Score then
_a(bi,"#SCORECARD\n"..ab.Score:Report().."\n".._h(ab.Score.log,"\n"))
end
if ab.Core then
_a(bi,"#YOURENGINE\n"..ab.Core.Report().."\n#RULES\n"..ab.Core.RuleReport(200))
end
return _h(bi,"\n"),hR,#aV,bo
end
function ai.Rec.anon(de)
de=_d(de or"")
_j(function()
for _,pl in U(game:GetService("Players"):GetPlayers())do
for _,nm in U({pl.Name,pl.DisplayName})do
if _z(nm)==_Z and#nm>=3 then
local fN=pl==af and"[you]"or"[player]"
de=_o(de,(_o(nm,"%p","%%%0")),fN)
end
end
end
end)
de=_o(de,"([?&]id=)(%d+)",function(BD,id)
return BD..(_s(id)==af.UserId and"you"or"player")
end)
return de
end
function ai.Rec.Dump(m)
local aw={}
local aW=m and(m:FindFirstChild(_U)or m.PrimaryPart)
local function v3(v)
return _c("%.2f,%.2f,%.2f",v.X,v.Y,v.Z)
end
local function yW(c)
return _c("%d,%d,%d",_p(c.R*255+.5),_p(c.G*255+.5),_p(c.B*255+.5))
end
local function bQ(d)
local t={}
local function b4(k,f)
local ok,v=_j(f)
if ok and v~=nil and v~=""then
_a(t,k.."=".._d(v))
end
end
if d:IsA(_T)then
b4("size",function()return v3(d.Size)end)
b4("color",function()return yW(d.Color)end)
b4("transp",function()return d.Transparency~=0 and _c("%.2f",d.Transparency)or nil end)
b4("mat",function()return d.Material.Name end)
b4("pos",function()return aW and v3(aW.CFrame:PointToObjectSpace(d.Position))or nil end)
b4("up",function()return aW and v3(aW.CFrame:VectorToObjectSpace(d.CFrame.UpVector))or nil end)
b4("mesh",function()return d:IsA("MeshPart")and d.MeshId or nil end)
b4("tex",function()return d:IsA("MeshPart")and d.TextureID or nil end)
elseif d:IsA("Decal")or d:IsA("Texture")then
b4("tex",function()return d.Texture end)
b4("face",function()return d.Face.Name end)
b4("transp",function()return d.Transparency~=0 and d.Transparency or nil end)
elseif d:IsA(_3)then
b4("mesh",function()return d.MeshId end)
b4("tex",function()return d.TextureId end)
b4("scale",function()return v3(d.Scale)end)
elseif d:IsA("Light")then
b4("on",function()return d.Enabled end)
b4("bright",function()return d.Brightness end)
b4("color",function()return yW(d.Color)end)
elseif d:IsA(_2)or d:IsA("Trail")or d:IsA("Beam")or d:IsA("Smoke")or d:IsA("Fire")or d:IsA("Sparkles")then
b4("on",function()return d.Enabled end)
b4("rate",function()return d:IsA(_2)and d.Rate or nil end)
b4("tex",function()return(d:IsA(_2)or d:IsA("Trail")or d:IsA("Beam"))and d.Texture or nil end)
elseif d:IsA("Sound")then
b4("id",function()return d.SoundId end)
b4("playing",function()return d.IsPlaying end)
elseif d:IsA("TextLabel")or d:IsA("TextButton")or d:IsA("TextBox")then
b4("text",function()return ai.Rec.anon(_r(d.Text,1,80))end)
elseif d:IsA("ImageLabel")or d:IsA("ImageButton")then
b4("img",function()return ai.Rec.anon(d.Image)end)
elseif d:IsA("JointInstance")then
b4("p0",function()return d.Part0 and d.Part0.Name end)
b4("p1",function()return d.Part1 and d.Part1.Name end)
end
_j(function()
for k,v in _f(d:GetAttributes())do
_a(t,"@"..k.."="..ai.Rec.anon(_r(_d(v),1,60)))
end
end)
return _h(t," ")
end
local function jA(d,cg)
if#aw>=400 or d:IsA("Highlight")then
return
end
_a(aw,string.rep(" ",cg)..d.ClassName.." ".._o(ai.Rec.anon(d.Name),"[|\n]"," ").." ".._o(bQ(d),"[|\n]"," "))
for _,c in U(d:GetChildren())do
jA(c,cg+1)
end
end
if m then
_j(jA,m,0)
end
return _h(aw,"\n")
end
function ai.Rec.Share(am)
if not X.setclipboard then
am:Notify({Title="Training data",Content="This executor can't copy to the clipboard. The files are in your executor's workspace folder: "..ai.Rec.folder,Duration=10})
return
end
local bx,hR,b5,bo=ai.Rec.CopyAll()
_j(X.setclipboard,bx)
am:Notify({Title="Training data copied",Duration=10,Content=_c("Copied %d of %d day files (%d KB) plus your logbook. Paste it into a text file (or straight into the chat) and send it.%s",
hR,b5,_N(bo/1024),b5==0 and" Nothing recorded yet: play some wagons first."or"")})
end
function ai:Record(az,ca,bC,bM)
local R=self.Rec
if not R.On or _z(X.writefile)~="function"or not az.peaks or not next(az.peaks)then
return
end
local function aA(v)
return(_o(_d(v==nil and""or v),"[|;=\n\r]"," "))
end
local function yp(v)
return _c("%.3g",v)
end
local gD=(bC and bC.key)or(bM and bM.key)or(ca=="missed"and az.reveal and az.reveal.key)or nil
local i7=(bC and"shot")or(bM and(az.teamCaught and"teammate"or"marker"))or(gD and"reveal")or(ca=="clean"and"none")or"unknown"
local bR=as.caseSeen and(as.caseSeenAt or 0)>=az.t0 and as.caseSeen.name or(bM and bM.case)or""
local gK={}
_j(function()
for k,v in _f(af:GetAttributes())do
if(_z(v)==_Z or _z(v)=="number")and(_b(k,"Diff")or _b(k,"Mode")or _b(k,"Run")or k=="Phase")then
_a(gK,aA(k).."="..aA(v))
end
end
end)
_t(gK)
local FG={}
for _,h in U(az.hints or{})do
_a(FG,aA(R.anon(h)))
end
local aG={_h({"W","v=2","t="..os.time(),"wagon="..aA(az.number),"event="..aA(az.event or"Off"),"verdict="..aA(ca),
"truth="..i7,"case="..aA(bR),"red="..aA(az.red and az.red.name),"mode=".._h(gK,";"),"hints=".._h(FG,";")},"|")}
local bU={}
for k in _f(az.peaks)do
_a(bU,k)
end
_t(bU,function(a,b)
return _d(az.names[a])<_d(az.names[b])
end)
for _,k in U(bU)do
local Bk=(k==gD and"A")or((az.wrongKeys[k]or gD or i7=="none")and"N")or"?"
local jE={}
for i,v in U(az.peaks[k])do
if v>=.05 and eN[i]then
_a(jE,eN[i].key.."="..yp(v))
end
end
local w=az.gw and az.gw[k]
local kV={}
for t in _f(w and w.tok or{})do
if#kV<60 then
_a(kV,aA(t))
end
end
_t(kV)
local qn={}
local aQ=az.samples and az.samples[k]
local hi={}
for _,ar in U(aQ or{})do
for fk,fv in _f(ar.f or{})do
if _z(fv)=="number"and fv==fv and _k(fv)<1e6 and(hi[fk]==nil or _k(fv)>_k(hi[fk]))then
hi[fk]=fv
end
end
end
for fk,fv in _f(hi)do
_a(qn,aA(fk).."="..yp(fv))
end
_t(qn)
local fx={}
_j(function()
for fk in _f(aa.Novel.SigOf(k,{}))do
_a(fx,aA(fk))
end
end)
_t(fx)
local fl=az.flagged and az.flagged[k]
local gm=_J(k)==_X and aa.marks[k]
local rp=az.rawPeaks and az.rawPeaks[k]
_a(aG,_h({"P","role="..Bk,"name="..aA(az.names[k]),"idle="..aA(rp and rp.idle or(w and w.idleName)),
"tier="..(fl and fl.tier or 0),"p="..yp(fl and fl.p or 0),"mark="..aA(gm and gm.label),"tells=".._h(jE,";"),
"tok=".._h(kV,";"),"f=".._h(qn,";"),"fx=".._h(fx,";")},"|"))
end
local qp={}
if gD and az.dumps and az.dumps[gD]then
_a(qp,gD)
local ag,bp=nil,_A
for _,k in U(bU)do
local fl=az.flagged and az.flagged[k]
local pp=fl and fl.p or 0
if k~=gD and az.dumps[k]and pp<bp then
ag,bp=k,pp
end
end
if ag then
_a(qp,ag)
end
end
for _,k in U(qp)do
_a(aG,"D|role="..(k==gD and"A"or"N").."|name="..aA(az.names[k]))
_a(aG,az.dumps[k])
_a(aG,"D|end")
end
local bx=_h(aG,"\n").."\n"
if _z(X.isfolder)=="function"and _z(X.makefolder)=="function"then
if not X.isfolder(_1)then
_j(X.makefolder,_1)
end
if not X.isfolder(R.folder)then
_j(X.makefolder,R.folder)
end
end
local jy=R.folder.."/"..os.date("%Y-%m-%d")..".txt"
R.size=R.size or{}
if(R.size[jy]or 0)>R.CAP then
return
end
local tP=_z(X.isfile)=="function"and X.isfile(jy)
if tP and _z(X.appendfile)=="function"then
X.appendfile(jy,bx)
elseif tP and _z(X.readfile)=="function"then
X.writefile(jy,X.readfile(jy)..bx)
else
X.writefile(jy,bx)
end
R.size[jy]=(R.size[jy]or 0)+#bx
R.count=R.count+1
R.file=jy
if i7~="unknown"then
R.known=(R.known or 0)+1
end
end
function ai:CanSave()
return _z(X.writefile)=="function"and _z(X.readfile)=="function"
end
function ai:Save(ml)
if not self:CanSave()or(not ml and not self.dirty)then
return false
end
local ok=_j(function()
if _z(X.isfolder)=="function"and _z(X.makefolder)=="function"and not X.isfolder(self.folder)then
X.makefolder(self.folder)
end
X.writefile(self.file,qW.Export())
end)
if ok then
self.dirty,self.savedAt=false,_g()
end
return ok
end
function ai:Load()
if not self:CanSave()then
return false,"files unsupported"
end
local ok,ax=_j(function()
if _z(X.isfile)=="function"and not X.isfile(self.file)then
return nil
end
return X.readfile(self.file)
end)
if not ok or _z(ax)~=_Z or ax==""then
return false,"no saved brain"
end
return qW.Import(ax)
end
function ai:ExportExtra()
local JV,ec={},{}
for i,a8 in U(eN)do
if(dM.n[i]or 0)>0 then
_a(JV,_c("%s=%.3f=%d",a8.key,dM.q[i]or 0,dM.n[i]))
end
for av,b in _f(dM.idle)do
if(b.n[i]or 0)>=4 and not _b(av,"[=~|@]")then
_a(JV,_c("@%s@%s=%.3f=%d",av,a8.key,b.q[i]or 0,b.n[i]))
end
end
end
for ph,w in _f(self.words)do
if w.s+w.f>0 then
_a(ec,_c("%s=%d=%d=%d",ph,w.s,w.f,w.a))
end
end
local st=self.stats
aB:Refresh(true)
local EU={}
local function GV(t)
local o={}
for i,v in U(t or{})do
o[i]=_c("%.3f",v)
end
return _h(o,",")
end
for _,j0 in U(j8)do
local k=j0[1]
local q,sk=aB.q[k],aB.sketch[k]
local AH=(q and(not sk or q.n>=sk.n))and q or sk
if AH and AH.z and AH.a and AH.f then
_a(EU,_c("%s=%d=%s=%s=%s",k,AH.n,GV(AH.z),GV(AH.a),GV(AH.f)))
end
end
local eI={_d(aB.featN)}
for k,v in _f(aB.featHit)do
_a(eI,k.."="..v)
end
for k,o in _f(bT.Odd and bT.Odd.k or{})do
_a(eI,_c("@odd@%s=%d=%d=%.1f",k,o.hit,o.n,o.g))
end
for _,cQ in U(aa.Novel:Export())do
_a(eI,cQ)
end
for _,cQ in U(aa.SelfName:Export())do
_a(eI,cQ)
end
return _h(JV,"~").."|".._h(ec,"~").."|"
.._c("%d,%d,%d,%d,%d,%d,%d,%d,%d,%d",st.wagons,st.clean,st.found,st.missed,st.wrongPicks,st.falseAlarms,st.revealed,st.signal or 0,st.corrected or 0,st.surprises or 0)
.."|".._h(EU,"~").."|".._h(eI,"~")
end
function ai:ImportExtra(JV,ec,bG,EU,eI)
dM.q,dM.n,dM.idle={},{},{}
for _,fE in U(_D(JV or"","~"))do
local b=_D(fE,"=")
local av,tk=_i(b[1]or"","^@(.-)@(.+)$")
local a8=cM[tk or b[1]]
if av and#b==3 and a8 then
dM.idle[av]=dM.idle[av]or{q={},n={}}
dM.idle[av].q[a8.index],dM.idle[av].n[a8.index]=_s(b[2])or 0,_s(b[3])or 0
elseif#b==3 and a8 then
dM.q[a8.index],dM.n[a8.index]=_s(b[2])or 0,_s(b[3])or 0
end
end
self.words={}
for _,fE in U(_D(ec or"","~"))do
local b=_D(fE,"=")
if#b==4 then
self.words[b[1]]={s=_s(b[2])or 0,f=_s(b[3])or 0,a=_s(b[4])or 0}
end
end
local v=_D(bG or"",",")
if#v>=6 then
local st=self.stats
st.wagons,st.clean,st.found,st.missed,st.wrongPicks,st.falseAlarms=_s(v[1])or 0,_s(v[2])or 0,_s(v[3])or 0,_s(v[4])or 0,_s(v[5])or 0,_s(v[6])or 0
st.revealed=_s(v[7]or"0")or 0
st.signal=_s(v[8]or"0")or 0
st.corrected=_s(v[9]or"0")or 0
st.surprises=_s(v[10]or"0")or 0
end
aB.sketch={}
for _,fE in U(_D(EU or"","~"))do
local b=_D(fE,"=")
if#b==5 and aB.z[b[1]]then
local function ac(jh)
local o={}
for i,x in U(_D(jh,","))do
o[i]=_s(x)or 0
end
return o
end
local zq,aq,fq=ac(b[3]),ac(b[4]),ac(b[5])
if#zq==6 and#aq==6 and#fq==6 then
aB.sketch[b[1]]={n=_s(b[2])or 0,z=zq,a=aq,f=fq}
end
end
end
local hs=_D(eI or"","~")
aB.featN,aB.featHit=_s(hs[1]or"0")or 0,{}
for i=2,#hs do
local b=_D(hs[i],"=")
local ok=_i(b[1]or"","^@odd@(.+)$")
local bq=aa.SelfName:Import(hs[i])or aa.Novel:Import(hs[i])
if not bq and ok and#b==4 then
bT.Odd=bT.Odd or{n=0,k={}}
bT.Odd.k[ok]={hit=_s(b[2])or 0,n=_s(b[3])or 0,g=_s(b[4])or 8}
elseif#b==2 then
aB.featHit[b[1]]=_s(b[2])or 0
end
end
end
function ai:LearnedWords()
local s,f={},{}
for ph in _f(self.words)do
local ak=self:Classify(ph)
if ak=="success"then
_a(s,ph)
elseif ak=="failure"then
_a(f,ph)
end
end
return s,f
end
function ai:Summary()
local st=self.stats
local s,f=self:LearnedWords()
local AJ=0
for i,a8 in U(eN)do
if dM:Offset(i,a8.key)>.01 then
AJ=AJ+1
end
end
return _c("Wagons learned from: %d (clean %d · found %d · given away by the game %d · missed %d · wrong picks %d)\nNormal passengers remembered: %d · anomalies revealed by chasing you: %d\nFalse alarms caught: %d · flags it took back: %d · anomalies it missed and studied: %d · tells tuned to this game: %d\nGame words learned: %s / %s\n%s%s",
st.wagons,st.clean,st.found,st.signal or 0,st.missed,st.wrongPicks,aB:Size(),st.revealed,st.falseAlarms,st.corrected or 0,st.surprises or 0,AJ,
#s>0 and("✓ ".._h(s,", ",1,_l(#s,3)))or"✓ -",
#f>0 and("✗ ".._h(f,", ",1,_l(#f,3)))or"✗ -",
self.last,
self:CanSave()and(self.savedAt>0 and _c("\nSaved %ds ago.",_p(_g()-self.savedAt))or"\nAuto-save is ready.")or"\nThis executor can't save files: use the brain code to keep it.")
end
function ab:SubjectAt(kl)
local bj=_v.CurrentCamera
if not bj then
return nil
end
local KA=bj:ViewportPointToRay(kl.X,kl.Y)
local gy=RaycastParams.new()
gy.FilterType=Enum.RaycastFilterType.Exclude
gy.FilterDescendantsInstances={af.Character,df}
local b6=_v:Raycast(KA.Origin,KA.Direction*300,gy)
if b6 then
local aP=b6.Instance
while aP and aP~=_v do
if self.Entries[aP]then
return aP
end
aP=aP.Parent
end
end
local ag,y5=nil,.97
for au,e in _f(self.Entries)do
if e.head and e.head.Parent then
local qq=KA.Direction.Unit:Dot((e.head.Position-KA.Origin).Unit)
if qq>y5 then
ag,y5=au,qq
end
end
end
return ag
end
function ab:LookTarget()
return self:SubjectAt(a7:GetMouseLocation())
end
aa.Know={synced=false,added={},radio={},radioCase=nil,radioAt=0,entries=0,names={}}
do
local K=aa.Know
local function f1(x)
return(_o(_m(_d(x or"")),"[^%w]",""))
end
K.norm=f1
local Dz={}
for db,ah in _f(a9)do
Dz[f1(ah)]=db
end
K.CLUE_WORDS={
{{"neck","collar"},{"neckLong","headOffset","headDrop"}},
{{"long","stretch","too far"},{"neckLong","longArm"}},
{{"head"},{"headSize","headOffset","headPulse","owlNeck"}},
{{"turn","spin","rotat"},{"owlNeck","snapStare","copycat"}},
{{"arm","reach"},{"longArm","armCurl","uneven"}},
{{"hand","finger"},{"extraHand","wristBend","handInBody"}},
{{"wrist"},{"wristBend","wristWobble"}},
{{"leg","knee","feet","foot"},{"kneeDir","legFold","legSwap"}},
{{"tall","height","giant"},{"tall"}},
{{"look away","looked away","unwatched","when you look","behind you","not looking","turn around"},{"unseenMove","gameMarker"}},
{{"seat","moved","move"},{"seatJump","unseenMove"}},
{{"face","smile","grin","eyes","mouth"},{"faceOdd","faceChange","faceShift"}},
{{"skin","cold","pale","colour","color"},{"skinOdd"}},
{{"reflection","window","glass","mirror"},{"noReflection","reflectGaze","glassFace","reflectBackHead"}},
{{"phone","screen","call"},{"screenOdd","screenAway","phoneUpsideDown"}},
{{"cup","drink","sip","mug","cocoa"},{"longSip","propWrongWay"}},
{{"food","eat","sandwich","lunch"},{"foodNotShrinking"}},
{{"float","levitat","hover"},{"hover"}},
{{"glow","dark","light","shine"},{"glow","redGlow","nightChange"}},
{{"sound","hear","whisper","listen","music","noise"},{"soundOdd"}},
{{"breath","breathing","chest"},{"objectBreath","movesInFreeze"}},
{{"bag","luggage","suitcase"},{"deepReach","objectBreath"}},
{{"watch","time"},{"phantomWatch"}},
{{"ticket"},{"noTicket","flinch"}},
{{"twitch","jerk","glitch","lag"},{"twitch","stutter"}},
{{"follow","stare","staring","watching you","looks at you"},{"headFollow","snapStare"}},
{{"your own","like you","familiar","your avatar","your face"},{"lookalike","playerNameText"}},
{{"ceiling","upside"},{"ceiling"}},
{{"run","chase"},{"running"}},
{{"invisible","missing","vanish","disappear","gone"},{"invisibleLimb","gameMarker"}},
{{"appear","wasn't there","was not there","new ","extra","suddenly"},{"gameMarker"}},
{{"hat","year","says","text","print","written","number","sign","wrong date"},{"gameMarker"}},
{{"same","copy","clone","twin"},{"cloneOdd"}},
{{"still","frozen","doesn't move","not moving"},{"movesInFreeze","stillInCrowd"}},
{{"beat","clap","dance","rhythm"},{"handSync","stillInCrowd"}},
{{"object","itself","by itself"},{"objectSelfMove","objectMoved","floatingObject"}},
}
function K.TellsFromClue(kJ,ah)
local ax=" ".._m(_d(kJ or"").." ".._d(ah or"")).." "
local aw,aC={},{}
for _,ar in U(K.CLUE_WORDS)do
for _,w in U(ar[1])do
local Ml="%f[%w]".._o(w,"[%^%$%(%)%%%.%[%]%*%+%-%?]","%%%0")
local b6=false
if#w>=6 or _b(w," ",1,true)then
b6=_b(ax,Ml)~=nil
else
for _,MI in U({"","s","es","ed","ing","ning","ming","y"})do
if _b(ax,Ml..MI.."%f[%W]")then
b6=true
break
end
end
end
if b6 then
for _,tk in U(ar[2])do
if cM[tk]and not aC[tk]then
aC[tk]=true
_a(aw,tk)
end
end
break
end
end
end
for _,tk in U({"gameMarker","unlikeNormals"})do
if not aC[tk]then
_a(aw,tk)
end
end
return aw
end
local function y6(eF)
_a(fW,eF)
bB[eF.name]=eF
if _z(eF.id)=="number"and not bB[eF.id]then
bB[eF.id]=eF
end
for _,tk in U(eF.tells)do
local a8=cM[tk]
if a8 then
_a(a8.cases,eF)
end
end
end
K.addCase=y6
aa.Info=function(m7)
local RS=aa.RS or game:GetService("ReplicatedStorage")
m7=m7 or RS:FindFirstChild("AnomalyInfo")or RS:FindFirstChild("AnomalyInfo",true)
local oC=require(m7)
if _z(oC)~=_V then
return oC
end
local function au(v)
return _z(v)==_Z and _i(v,"^AnomalyInfo%.([^%.]+)%.%a+$")or nil
end
local mF=false
for _,e in _f(oC)do
mF=mF or(_z(e)==_V and(au(e.Name)or au(e.Clue)or au(e.Tip))~=nil)
end
if not mF then
return oC
end
if aa.infoFrom==oC then
return aa.infoOut
end
local ax={}
_j(function()
for _,bF in U({game:GetService("LocalizationService"),RS})do
for _,d in U(bF:GetDescendants())do
if d:IsA("LocalizationTable")then
for _,r in U(d:GetEntries())do
if au(r.Key)and _z(r.Source)==_Z and r.Source~=""and not au(r.Source)then
ax[r.Key]=r.Source
end
end
end
end
end
end)
local nq={["59"]="Hitchhiker",["61"]="Dead Stop",["81"]="Red Flame",["82"]="Warm Blooded"}
local aw={}
for k,e in _f(oC)do
if _z(e)==_V then
local c={}
for a,b in _f(e)do
c[a]=b
end
local id=_d(e.Id or"")
local no=au(e.Name)
if no then
local n=_s(no)
local bX=n and n<=58 and bB[n]
c.Name=ax[e.Name]or(aa.IdName or{})[id]or nq[no]or(bX and bX.name)or(id~=""and not _s(id)and _o(id,"(%l)(%u)","%1 %2"))or nil
end
for _,f in U({"Clue","Tip","Category"})do
if au(e[f])then
c[f]=ax[e[f]]
end
end
aw[k]=c
else
aw[k]=e
end
end
aa.infoFrom,aa.infoOut=oC,aw
return aw
end
function K:Merge(aZ,n4)
local nH={}
for _,c in U(fW)do
nH[f1(c.name)]=c
end
local kR=0
for _,e in U(_z(aZ)==_V and aZ or{})do
if _z(e)==_V and e.Name and not e.IndexHidden then
local au=f1(e.Name)
local oG=Dz[f1(e.Category)]or"?"
local c=nH[au]
if c then
if oG~="?"and c.cat~=oG then
c.cat,c.category=oG,a9[oG]
end
c.gameClue=e.Clue and _d(e.Clue)or c.gameClue
else
local yp=_s(e.Id)or _s(_i(_d(e.Id or""),"(%d+)"))
c={
id=yp or _d(e.Id or e.Name),name=_d(e.Name),cat=oG,category=a9[oG],
clue=_d(e.Clue or"Added by a game update (from the game's own index)."),gameClue=e.Clue and _d(e.Clue),
tells=K.TellsFromClue(e.Clue,e.Name),fromGame=true,
}
y6(c)
nH[au]=c
kR=kR+1
_a(self.added,c)
end
c.gameId=e.Id
self.names[f1(e.Id)]=c
self.entries=self.entries+1
end
end
for id,cQ in _f(_z(n4)==_V and n4 or{})do
local c=self.names[f1(id)]or nH[f1(id)]
if c then
local aG=_z(cQ)==_V and cQ or{cQ}
for _,l in U(aG)do
local n=f1(l)
if#n>=10 then
self.radio[n]=c
end
end
end
end
self.synced=self.entries>0
if kR>0 and aa.Novel and aa.Novel.MatchNames then
_j(aa.Novel.MatchNames,aa.Novel)
_j(aa.SelfName.Match,aa.SelfName)
end
return kR
end
function K:Sync()
local RS=aa.RS or game:GetService("ReplicatedStorage")
local aZ,n4
_j(function()
local m=RS:FindFirstChild("AnomalyInfo")or RS:WaitForChild("AnomalyInfo",5)or RS:FindFirstChild("AnomalyInfo",true)
aZ=m and aa.Info(m)
end)
_j(function()
local m=RS:FindFirstChild("ConductorRadioLines",true)
n4=m and require(m)
end)
if _z(aZ)~=_V then
return 0
end
local kR=self:Merge(aZ,n4)
bh:Add("game",_c("Read the game's own index: %d cases (%d new to the encyclopedia), %d radio lines.",self.entries,kR,(function()
local n=0
for _ in _f(self.radio)do
n=n+1
end
return n
end)()))
for _,c in U(self.added)do
bh:Add("game","New case from the game: "..c.name.." ("..(c.category or"?")..") · "..c.clue)
end
return kR
end
function K:Scan(cF)
local ad=_g()
for _,t in U(cF or{})do
local n=f1(t)
if#n>=10 then
local c=self.radio[n]
if not c then
for cQ,bX in _f(self.radio)do
if _b(n,cQ,1,true)or(#n>=16 and _b(cQ,n,1,true))then
c=bX
break
end
end
end
if c and(self.radioCase~=c or ad-self.radioAt>5)then
self.radioCase,self.radioAt=c,ad
bh:Add("game","Conductor radio points at "..c.name.." ("..(c.category or"?")..")")
end
end
end
end
function K:Expect()
if self.radioCase and _g()-self.radioAt<120 then
return self.radioCase
end
return nil
end
function K:Retry()
if not self.synced and aa.RS and _g()-(self.triedAt or-_A)>30 then
self.triedAt=_g()
_L(function()
_j(self.Sync,self)
end)
end
end
function K:NewWagon()
self:Retry()
if _g()-self.radioAt>3 then
self.radioCase=nil
end
end
end
aa.SelfName={cases={},n=0,On=false}
do
local S=aa.SelfName
local un={gameMarker=true,unlikeNormals=true}
local Ia={
hands={"Twisted","DL"},head={"Crooked","DL"},legs={"Bent","DL"},body={"Misshapen","DL"},
motion={"Restless","IM"},objects={"Haunted","IM"},reflection={"Mirrored","SN"},dark={"Glowing","SN"},
sound={"Murmuring","SN"},
}
local Nd={
unseenMove="Unwatched",objectMoved="Unwatched",headFollow="Staring",snapStare="Staring",reflectGaze="Staring",
tall="Towering",neckLong="Long-Necked",longArm="Long-Armed",extraHand="Many-Handed",extraLimb="Many-Limbed",
hover="Floating",invisibleLimb="Fading",seeThrough="Fading",glow="Glowing",redGlow="Glowing",soundOdd="Murmuring",
twitch="Twitching",stutter="Stuttering",lookalike="Familiar",ceiling="Ceiling",running="Running",
movesInFreeze="Breathing",stillInCrowd="Still",noReflection="Reflectionless",owlNeck="Owl-Necked",
}
local Dp={hands="Hands",head=_0,legs="Legs",body="Body",motion="Mover",objects="Prop",
reflection="Reflection",dark="Glow",sound="Voice"}
local Dq={DL="Limbs",IM="Motion",SN="Presence",EV="Guest"}
local function tT(x,Ie)
local a,b,d=0,0,0
for i=1,fI do
local xi=x[i]or 0
a,b,d=a+xi*xi,b+Ie[i]*Ie[i],d+xi*Ie[i]
end
if a<1e-9 or b<1e-9 then
return 0
end
return d/_Q(a*b)
end
S.cosine=tT
function S.topTells(x)
local aM={}
for i,a8 in U(eN)do
if not un[a8.key]and(x[i]or 0)>=.5 then
_a(aM,{key=a8.key,v=x[i],tell=a8})
end
end
_t(aM,function(a,b)
return a.v>b.v
end)
while#aM>3 do
_u(aM)
end
return aM
end
function S.explained(x,aM)
local jK=_l(2,#aM)
for _,c in U(fW)do
if not c.selfNamed and not c.renamedTo and#c.tells>0 then
local fR,shared={},0
for _,tk in U(c.tells)do
fR[tk]=true
end
for _,t in U(aM)do
if fR[t.key]then
shared=shared+1
end
end
if shared>=jK then
local p=hz.cases[c.name]
if not p or p.n<2 or tT(x,p.vec)>=.5 then
return c
end
end
end
end
return nil
end
function S:MakeName(aM,oG)
local cY=aM[1]
local tO=Ia[cY.tell.family]or{"Strange","?"}
local qM=Nd[cY.key]or tO[1]
oG=(oG and oG~="?"and oG)or tO[2]
local aO=aM[2]and aM[2].tell.family
local Lc=(aO and aO~=cY.tell.family and Dp[aO])or Dq[oG]or"Anomaly"
local ah="The "..qM.." "..Lc
local aW,k=ah,1
while bB[ah]do
k=k+1
ah=aW.." "..({"II","III","IV","V","VI"})[_l(k-1,5)]
if k>6 then
ah=aW.." "..k
end
end
return ah,oG
end
local function GF(c,x,aM)
local aN={}
for _,tk in U(c.tells)do
aN[tk]=true
end
local shared=0
for _,t in U(aM)do
if aN[t.key]then
shared=shared+1
end
end
local BS=0
for tk in _f(aN)do
if not un[tk]then
BS=BS+1
end
end
local p=hz.cases[c.renamedTo or c.name]
local DF=(p and p.n>=.3)and tT(x,p.vec)or nil
if DF and DF>=.8 then
return true
end
local jK=_l(#aM,BS)
return c.tells[1]==aM[1].key and shared>=jK and(not DF or DF>=.45)
end
function S:Add(c)
c.selfNamed=true
if not bB[c.name]then
aa.Know.addCase(c)
end
self.cases[c.name]=c
return c
end
function S:Resolve(aE)
if not(aE and aE.y and aE.y>0)then
return nil
end
local x,au=aE.X[aE.y],aE.keys[aE.y]
local gm=au and aa.marks[au]
if gm and gm.case then
return nil
end
if au and aa.Novel.flagged[au]then
return nil
end
local aM=self.topTells(x)
if#aM==0 then
return nil
end
if self.explained(x,aM)then
return nil
end
local qI,kD=nil,-1
for _,c in _f(self.cases)do
if c.renamedTo~="(forgotten)"and GF(c,x,aM)then
local p=hz.cases[c.renamedTo or c.name]
local DF=p and tT(x,p.vec)or 0
if DF>kD then
qI,kD=c,DF
end
end
end
if qI then
if qI.renamedTo then
return qI.renamedTo
end
qI.seen=(qI.seen or 1)+1
return qI.name
end
local ah,oG=self:MakeName(aM,aE.category)
self.n=self.n+1
local jE,h5={},{}
for _,t in U(aM)do
_a(jE,t.key)
_a(h5,_m(t.tell.label))
end
_a(jE,"unlikeNormals")
self:Add({id="H"..self.n,name=ah,cat=oG,category=a9[oG],tells=jE,seen=1,
clue="Named by the hub from what it saw: ".._h(h5,", ").."."})
bh:Add("learn",_c("Named a new anomaly: '%s' (%s): %s. It keeps this name until the game's index names it.",
ah,a9[oG]or"type unknown",_h(h5,", ")))
_j(self.Match,self)
return ah
end
function S:Match()
local n=0
for ah,c in _f(self.cases)do
if not c.renamedTo then
local aN={}
for _,tk in U(c.tells)do
if not un[tk]then
aN[tk]=true
end
end
local ag,bs,Gq=nil,0,false
for _,g in U(fW)do
if g.fromGame then
local sc=0
for _,tk in U(g.tells)do
if aN[tk]then
sc=sc+2
end
end
if sc>0 and g.cat==c.cat then
sc=sc+1
end
if sc>bs then
ag,bs,Gq=g,sc,false
elseif sc==bs and sc>0 then
Gq=true
end
end
end
if ag and bs>=3 and not Gq then
c.renamedTo=ag.name
local p=hz.cases[ah]
if p and not hz.cases[ag.name]then
hz.cases[ag.name]={vec=_K(p.vec),n=p.n}
end
n=n+1
bh:Add("learn",_c("'%s' (named by the hub) is the game's '%s'. Using the game's name from now on.",ah,ag.name))
end
end
end
return n
end
function S:Export()
local aw={}
for ah,c in _f(self.cases)do
local aA=function(v)
return(_o(_d(v or""),"[=;~|\n,]",""))
end
_a(aw,_c("@self@%s=%s=%s=%s=%d",aA(ah),c.cat or"?",_h(c.tells,","),aA(c.renamedTo),c.seen or 1))
end
return aw
end
function S:Import(cQ)
local ah,oG,jE,g8,aC=_i(cQ,"^@self@(.-)=(.-)=(.-)=(.-)=(%d+)$")
if not ah then
return false
end
local ac=_D(jE,",")
local ok=#ac>0
for _,tk in U(ac)do
ok=ok and cM[tk]~=nil
end
if ok then
self.n=self.n+1
local c=self.cases[ah]or self:Add({id="H"..self.n,name=ah,cat=oG,category=a9[oG],tells=ac,
clue="Named by the hub from what it saw."})
c.renamedTo=g8~=""and g8 or nil
c.seen=_s(aC)or 1
end
return true
end
end
aa.Novel={
On=true,per=_q({},{__mode="k"}),mem={},named={},flagged={},items=_q({},{__mode="k"}),
SETTLE=2.5,ORANGE=2.6,RED=3.4,LIKELY=2.9,every=.4,lastAt=0,wagonAt=0,printAt=0,oddSince=_q({},{__mode="k"}),
}
do
local N=aa.Novel
N.MAYBE={size=true,color=true,material=true,clear=true,parts=true,fx=true,diff=true,print=true,named=true,module=true,remote=true,change=true,vanish=true,appear=true}
N.SOFT={size=true,color=true,material=true,clear=true,fx=true,diff=true,vanish=true}
local J6={BasePart=true,Decal=true,Texture=true,SurfaceGui=true,BillboardGui=true,Accessory=true,Tool=true,Model=true,
TextLabel=true,TextBox=true}
local function lT(d)
for c in _f(J6)do
if d:IsA(c)then
return c
end
end
return nil
end
local function aA(x)
return(_o(x,"[=;~|\n]",""))
end
function N.Sig(d)
local ah=_m(_o(d.Name,"[%d_%s]+",""))
local sz=""
if d:IsA(_T)then
local s=d.Size
sz=_d(_p(_e(s.X,s.Y,s.Z)*2+.5)/2)
end
return aA(d.ClassName..":"..ah..":"..sz)
end
local function zu(d)
if d:IsA(_T)then
return d.Transparency<.9 and _e(d.Size.X,d.Size.Y,d.Size.Z)>=.25
elseif d:IsA("Decal")or d:IsA("Texture")then
return d.Transparency<.9
elseif d:IsA("SurfaceGui")or d:IsA("BillboardGui")then
return d.Enabled
end
return true
end
local function dG(d)
if d:IsA(_T)then
local s=d.Size
return d.Color:ToHex()..":".._d(_p((s.X+s.Y+s.Z)*10+.5))
elseif d:IsA("TextLabel")or d:IsA("TextBox")then
return d.Text
elseif d:IsA("Decal")or d:IsA("Texture")then
return _d(d.Texture)
end
return""
end
local Dl={Accessory=1,Tool=1,Model=1,BasePart=2,SurfaceGui=3,BillboardGui=3,Decal=4,Texture=4,TextLabel=5,TextBox=5}
function N.Rep(ac)
local ag,br=nil,_A
for _,d in U(ac)do
local r=9
for c,v in _f(Dl)do
if d:IsA(c)then
r=_l(r,v)
end
end
if r<br or(r==br and ag and d.Name<ag.Name)then
ag,br=d,r
end
end
return ag
end
local function p5(dU)
local ak,dQ=_i(dU,"^([^/]+)/(.*)$")
if not ak then
return{dU}
end
local JS=_i(dQ,"^([^:]+)")or dQ
return{dU,ak.."/"..JS,ak}
end
function N:Strength(dU,aW)
local lv=p5(dU)
local m=self.mem[lv[1]]
if m and(m.hit+m.miss)>0 then
if m.hit>=3 and m.miss==0 then
return self.RED
elseif m.hit>=1 and m.miss==0 then
return _e(aW,self.LIKELY)
elseif m.miss>=2 and m.hit==0 then
return 0
elseif m.miss>m.hit then
return _l(aW,1.8)
end
return aW
end
for i=2,#lv do
local g=self.mem[lv[i]]
if g and(g.hit+g.miss)>=2 then
if g.hit>=2 and g.hit>=g.miss*2 then
return _e(aW,self.LIKELY)
elseif g.miss>=4 and g.hit==0 then
return _l(aW,1.6)
end
end
end
return aW
end
local function wR(e5)
local t=_o(_d(e5 or"Thing"),"[%d_]+"," ")
t=_o(t,"(%l)(%u)","%1 %2")
t=_o(t,"%s+"," ")
t=_o(t,"^%s*(.-)%s*$","%1")
t=_o(t,"^%l",_P)
return t~=""and t or"Thing"
end
local Dr={
appear={"Appearing %s","SN"},vanish={"Vanishing %s","SN"},
changeText={"Rewritten %s","IM"},changeGrew={"Endless %s","IM"},change={"Shifting %s","IM"},
text={"Wrong %s","IM"},print={"Misprinted %s","DL"},blankblank={"Blank %s","DL"},only={"Odd %s","SN"},yearyear={"Wrong %s","DL"},
}
function N.MakeName(ak,e5,i7)
local IR=Dr[ak..(i7 or"")]or Dr[ak]or{"Odd %s","?"}
return"The ".._c(IR[1],wR(e5)),IR[2]
end
local xR={appear={unseenMove=true,objectMoved=true},vanish={invisibleLimb=true,unseenMove=true},
change={unseenMove=true,objectMoved=true,faceChange=true},text={},print={},blank={},year={},only={}}
function N:MatchNames()
local J7={appear={"appear","look away","turn around","shows up"},vanish={"vanish","disappear","gone","look away"},
change={"change","look away","grow","different"},text={"says","date","year","word","wrong"},print={"print","pattern","different"},
year={"year","date","says","wrong"},blank={"blank","empty","writing","nothing"}}
local i3=0
for _,nm in _f(self.named)do
if not nm.real then
local ec={}
for w in _F(_m(wR(nm.obj)),"%a+")do
if#w>=3 and w~="the"and w~="thing"then
_a(ec,w)
end
end
local ag,bs,Gq=nil,0,false
for _,c in U(fW)do
if c.fromGame then
local Lq=" ".._m(_d(c.name).." ".._d(c.gameClue or c.clue or"")).." "
local sc=0
for _,w in U(ec)do
if _b(Lq,"%f[%a]"..w.."%f[%A]")or _b(Lq,"%f[%a]"..w.."s%f[%A]")then
sc=sc+2
end
end
local Gi=false
for _,v in U(J7[nm.kind]or{})do
if _b(Lq,v,1,true)then
Gi=true
break
end
end
if sc>0 and Gi then
sc=sc+1
elseif sc==0 and Gi and c.cat==nm.cat then
for _,tk in U(c.tells)do
if(xR[nm.kind]or{})[tk]then
sc=1
break
end
end
end
if sc>bs then
ag,bs,Gq=c,sc,false
elseif sc==bs and sc>0 then
Gq=true
end
end
end
if ag and not Gq then
nm.real,nm.cat=ag.name,ag.cat
i3=i3+1
bh:Add("learn",_c("'%s' (named by the hub) is the game's '%s'. Using the game's name from now on.",nm.name,ag.name))
end
end
end
return i3
end
function N:Hold()
return aa.hard()and .45 or 1
end
local E4={"particle","sparkle","smoke","fire","trail","beam","a light","glow","gives off","emitter"}
function N:IsFx(ak,bM,aD)
if ak=="fx"or _b(bM,"fx:",1,true)then
return true
end
local l=_m(_d(aD))
for _,w in U(E4)do
if _b(l,w,1,true)then
return true
end
end
return false
end
function N.KnownObj(e5)
local o=_m((_o(_d(e5 or""),"[%d_%s]+","")))
if#o<3 then
return nil
end
for _,c in U(fW)do
local t=_m(_d(c.clue or"").." ".._d(c.name or""))
if _b(t,o,1,true)or(#o>4 and _r(o,-1)=="s"and _b(t,_r(o,1,-2),1,true))then
return c.name
end
end
end
function N.Same(aX,ak,e5)
local RS=aa.RS
local a6=RS and RS:FindFirstChild("Props")
if not a6 then
return false
end
if not N.stock then
N.stock={}
for _,it in _f(N.propsOf(a6))do
N.stock[it.name]=it
end
end
local bq=N.stock[e5]
if not bq then
return false
end
for _,it in _f(N.propsOf(aX))do
if it.name==e5 then
local a,b=it.f[ak],bq.f[ak]
if ak=="size"and a and b then
local k=it.inst and _s(it.inst:GetAttribute("BaseScale"))or 1
return _k(a/_e(k,.05)-b)<=.04*b
end
return a~=nil and a==b
end
end
return false
end
local Kb={size=true,color=true,material=true,clear=true,parts=true}
function N:Flag(aX,ak,bM,aD,aW,e5,i7)
if Kb[ak]then
local ok,dF=_j(N.Same,aX,ak,e5)
if ok and dF then
return
end
end
if not aa.Rules.Flag(aX,ak,bM,e5)then
return
end
local dU=aA(ak.."/"..bM)
if(ak=="appear"or ak=="vanish"or(ak=="change"and i7~="Text"))then
local m0=self.mem[p5(dU)[1]]
local dm=N.KnownObj(e5)
if not dm and not(m0 and m0.hit>=1 and m0.hit>m0.miss)then
return
end
if dm and not _b(aD,dm,1,true)then
aD=aD.." ("..dm.."?)"
end
end
local de=self:Strength(dU,aW)
if de<self.RED and self.MAYBE[ak]then
local dm=self.mem[p5(dU)[1]]
if not(dm and dm.hit>dm.miss)then
local po=0
for m2,f2 in _f(self.flagged)do
if m2~=aX and f2.kind==ak and m2.Parent==aX.Parent then
po=po+1
f2.str=_l(f2.str,1.8)
local KD=aa.marks[m2]
if KD and KD.src=="prop"then
KD.str=_l(KD.str,1.8)
end
end
end
de=_l(de,po>=1 and 1.8 or(self.SOFT[ak]and 2.3 or de))
end
end
if de<self.RED and self:IsFx(ak,bM,aD)then
local m=self.mem[p5(dU)[1]]
if not(m and m.hit>=1 and m.hit>m.miss)then
de=_l(de,1.8)
end
end
if de<=0 then
return
end
local f=self.flagged[aX]
if f and f.str>=de then
return
end
local nm=not self:IsFx(ak,bM,aD)and self.named[dU]
local bX
if nm and nm.real then
aD,bX=nm.real..": "..aD,bB[nm.real]and nm.real or nil
elseif nm then
aD="'"..nm.name.."' (named by the hub): "..aD
end
self.flagged[aX]={kind=ak,sig=dU,str=de,label=aD,obj=e5,how=i7}
local jJ=de>=self.RED and" · seen before: certain"or(de>=self.LIKELY and" · like anomalies seen before"or" · new to me: check it")
bh:Add("tell",bh:Name(aX)..": "..aD..jJ)
aa:Mark(aX,aD,bX,de,60,true)
if aa.marks[aX]then
aa.marks[aX].src="prop"
end
end
function N:Outcome(mG,cT)
for aX,f in _f(self.flagged)do
local kL
if mG and aX==mG then
kL=true
elseif(mG and aX~=mG)or(cT and aX==cT)then
kL=false
end
if kL~=nil then
for _,lv in U(p5(f.sig))do
local m=self.mem[lv]or{hit=0,miss=0}
if kL then
m.hit=m.hit+1
else
m.miss=m.miss+1
end
self.mem[lv]=m
end
local m=self.mem[f.sig]
if kL then
self.lastSig,self.lastSigAt=f.sig,_g()
end
if kL and not self.named[f.sig]and not self:IsFx(f.kind,f.sig,f.label)and(f.str or 0)>=self.ORANGE then
local ah,oG=N.MakeName(f.kind,f.obj,f.how)
self.named[f.sig]={name=ah,cat=oG,kind=f.kind,obj=aA(wR(f.obj)),at=os.time()}
bh:Add("learn",_c("Named a new anomaly: '%s' (%s). The hub uses this name until the game's index names it.",ah,a9[oG]or"type unknown"))
_j(self.MatchNames,self)
end
if kL then
bh:Add("learn","New anomaly learned: '"..f.label.."' was the anomaly. It counts more from now on; three times right and never wrong makes it red.")
else
bh:Add("learn","'"..f.label.."' was normal here (a game quirk?). "..(m.miss>=2 and m.hit==0 and"Silenced."or"Trusted less."))
end
end
end
if mG then
self.flagged={}
elseif cT then
self.flagged[cT]=nil
end
end
function N.Teach(x,cz)
local b3,aN,mF=N.flagged,{},false
for _,m in U(cz or{})do
aN[m],mF=b3[m],mF or b3[m]~=nil
end
if x then
aN[x],mF=b3[x],mF or b3[x]~=nil
end
if mF then
N.flagged=aN
local ok,ht=_j(function()
if x then
N:Outcome(x)
else
for _,m in U(cz)do
N:Outcome(nil,m)
end
end
end)
N.flagged=b3
for m in _f(aN)do
b3[m]=nil
end
ai.dirty=true
if not ok then
error(ht)
end
end
if x then
bT:LearnOdd(x,"judged")
end
end
function N:RealName(ah)
local nm=self.lastSig and _g()-(self.lastSigAt or-99)<30 and self.named[self.lastSig]
if nm and not nm.real then
nm.real=ah
bh:Add("learn",_c("'%s' is the game's '%s'",nm.name,ah))
end
end
function N:NewWagon()
for k,m in _f(self.featPending or{})do
local zU=self.feat[k]or{}
for v,c in _f(m)do
zU[v]=(zU[v]or 0)+c
end
self.feat[k]=zU
end
self.featPending={}
_j(self.CommitVary,self)
self.flagged={}
self.wroteWagon,self.yearWagon,self.featWagon={},false,{}
self.oddSince=_q({},{__mode="k"})
self.per=_q({},{__mode="k"})
self.wagonAt=_g()
end
function N:Export()
local aw={}
for bM,m in _f(self.mem)do
_a(aw,_c("@nov@%s=%d=%d",aA(bM),m.hit,m.miss))
end
for au,m in _f(self.write)do
_a(aw,_c("@novw@%s=%d=%d",aA(au),m.w,m.b))
end
for y,c in _f(self.years)do
_a(aw,_c("@novy@%d=%d",y,c))
end
for k,c in _f(self.vary)do
if c>=1 then
_a(aw,_c("@novv@%s=%d",aA(k),c))
end
end
for k,c in _f(self.stable or{})do
if c>=1 then
_a(aw,_c("@novs@%s=%d",aA(k),_l(c,50)))
end
end
for k,m in _f(self.feat)do
local vs={}
for v,c in _f(m)do
_a(vs,aA(_d(v))..":"..c)
end
_a(aw,"@novf@"..aA(k).."=".._h(vs,","))
end
for bM,nm in _f(self.named)do
_a(aw,_c("@novname@%s=%s=%s=%s=%s=%s",aA(bM),aA(nm.name),nm.cat or"?",nm.kind or"?",aA(nm.obj or"?"),aA(nm.real or"")))
end
return aw
end
function N:Import(cQ)
local GW,ah,oG,ak,e5,g8=_i(cQ,"^@novname@(.-)=(.-)=(.-)=(.-)=(.-)=(.*)$")
if GW then
if not self:IsFx(ak,GW,ah.." "..e5)then
self.named[GW]={name=ah,cat=oG,kind=ak,obj=e5,real=g8~=""and g8 or nil}
end
return true
end
local wk,ww,wb=_i(cQ,"^@novw@(.-)=(%d+)=(%d+)$")
if wk then
self.write[wk]={w=_s(ww),b=_s(wb)}
return true
end
local fk,fv=_i(cQ,"^@novf@(.-)=(.*)$")
if fk then
local m={}
for v,c in _F(fv,"([^,:]+):(%d+)")do
m[v]=_s(c)
end
self.feat[fk]=m
return true
end
local vk,vc=_i(cQ,"^@novv@(.-)=(%d+)$")
if vk then
self.vary[vk]=_s(vc)
return true
end
local sk,sc=_i(cQ,"^@novs@(.-)=(%d+)$")
if sk then
self.stable=self.stable or{}
self.stable[sk]=_s(sc)
return true
end
local yy,yc=_i(cQ,"^@novy@(%d+)=(%d+)$")
if yy then
self.years[_s(yy)]=_s(yc)
return true
end
local bM,h,m=_i(cQ,"^@nov@(.-)=(%d+)=(%d+)$")
if bM then
self.mem[bM]={hit=_s(h),miss=_s(m)}
return true
end
return false
end
local function zA(aX,Gg)
local fU={}
for _,cI in U(aX:GetChildren())do
if cI:IsA("Accessory")or cI:IsA("Tool")or cI:IsA(_Y)then
local au,print,ax=nil,{},{}
local x3=false
for _,d in U(cI:GetDescendants())do
if d:IsA("MeshPart")then
au=au or("mesh:".._d(d.MeshId))
_a(print,_d(d.TextureID))
elseif d:IsA(_3)then
au=au or("mesh:".._d(d.MeshId))
_a(print,_d(d.TextureId))
elseif d:IsA("Decal")or d:IsA("Texture")then
_a(print,_d(d.Texture))
elseif d:IsA("TextLabel")or d:IsA("TextBox")or d:IsA("TextButton")then
if Gg and Gg[d]then
x3=true
elseif d.Text~=""and not nw(d)then
_a(ax,d.Text)
end
end
end
au=au or("name:".._m(cI.Name))
_t(print)
_t(ax)
fU[au]={name=cI.Name,print=_h(print,","),text=_h(ax," / "),volText=x3}
end
end
return fU
end
function N.Printed(ah)
ah=_m(_d(ah))
return _b(ah,"paper",1,true)~=nil or _b(ah,"book",1,true)~=nil
end
function N:OddPrints(bz)
local by={}
for _,e in U(bz)do
if e.model.Parent then
for au,it in _f(zA(e.model,self.volOf and self.volOf[e.model]))do
by[au]=by[au]or{}
_a(by[au],{e=e,it=it})
end
end
end
for au,ac in _f(by)do
if#ac>=3 then
local dH=false
for _,r in U(ac)do
dH=dH or r.it.volText
end
dH=dH or N.Printed(ac[1].it.name)
for _,cR in U(dH and{"print"}or{"text","print"})do
local aS={}
for _,r in U(ac)do
aS[r.it[cR]]=(aS[r.it[cR]]or 0)+1
end
local eM,jx,mh=nil,0,0
for v,c in _f(aS)do
mh=mh+1
if c>jx then
eM,jx=v,c
end
end
if mh==2 and jx==#ac-1 and eM~=""then
for _,r in U(ac)do
local v=r.it[cR]
local eW=self.oddSince[r.e.model]or{}
self.oddSince[r.e.model]=eW
local az=eW[au..cR]
local ad=_g()
if v~=eM and(not az or ad-az.last>1.6)then
eW[au..cR]={t0=ad,last=ad}
elseif v~=eM then
az.last=ad
end
az=eW[au..cR]
if v~=eM and ad-az.t0>=3 then
local aD
if cR=="text"then
aD=_c("Its %s says '%s', everyone else's says '%s'",r.it.name,_r(v,1,24),_r(eM,1,24))
else
aD=_c("Its %s has a different print from everyone else's",r.it.name)
end
self:Flag(r.e.model,cR,au,aD,cR=="text"and self.ORANGE or 2.3,r.it.name)
end
end
end
end
end
end
end
local lN={head=true,torso=true,uppertorso=true,lowertorso=true,humanoidrootpart=true}
for _,ba in U({"left","right"})do
for _,bO in U({"arm","leg","hand","foot","upperarm","lowerarm","upperleg","lowerleg"})do
lN[ba..bO]=true
end
end
N.write,N.years={},{}
local function oI(de,aw)
for y in _F(" ".._d(de).." ","%f[%d](%d%d%d%d)%f[%D]")do
local n=_s(y)
if n and n>=1990 and n<=2099 then
aw[n]=true
end
end
end
local function bO(c)
for _,j in U(c:GetChildren())do
if j:IsA("Motor6D")then
return true
end
end
return false
end
local function iW(aX,Gg,bx,gt)
local fU={}
local fV=aX:GetChildren()
if gt then
for p in _f(gt)do
local aM=p
while aM.Parent and aM.Parent~=aX do
aM=aM.Parent
end
if aM~=p and not(aM:IsA(_Y)or aM:IsA("Accessory")or aM:IsA("Tool"))then
_a(fV,p)
end
end
end
for _,c in U(fV)do
local g6=#(_o(c.Name,"[^%a]",""))<3
local BM
BM=(gt and gt[c]==true)or(not lN[_m(c.Name)]and not(bx and bx[c])and not bO(c))
local e6=c:IsA("Accessory")or c:IsA("Tool")or(c:IsA(_Y)and not c:FindFirstChildWhichIsA("Humanoid")and not g6)
or(c:IsA(_T)and c.Transparency<.9 and not g6 and BM)
if e6 and not nw(c)then
local au,iJ,ux,dH=nil,0,{},false
local ac=c:GetDescendants()
_a(ac,c)
oI(c.Name,ux)
for _,d in U(ac)do
if d:IsA("MeshPart")then
au=au or("mesh:".._d(d.MeshId))
elseif d:IsA(_3)then
au=au or("mesh:".._d(d.MeshId))
end
if d:IsA("TextLabel")or d:IsA("TextBox")or d:IsA("TextButton")then
if Gg and Gg[d]then
dH=true
elseif not nw(d)and _i(d.Text,"%S")and d.Visible~=false and d.TextTransparency<.95 then
iJ=iJ+1
oI(d.Text,ux)
end
elseif(d:IsA("Decal")or d:IsA("Texture"))and _d(d.Texture)~=""and d.Transparency<.95 then
iJ=iJ+1
oI(d.Name,ux)
elseif d:IsA("ImageLabel")and _d(d.Image)~=""and d.ImageTransparency<.95 then
iJ=iJ+1
elseif d~=c and d:IsA(_T)then
oI(d.Name,ux)
end
end
au=au or("name:".._m((_o(c.Name,"[%d_%s]+",""))))
local c9=c:IsA(_T)and c or c:FindFirstChildWhichIsA(_T,true)
local aV,fx,jj={},false,{}
for _,d in U(ac)do
if d~=c9 and d:IsA(_T)and d.Transparency<.95 then
_a(aV,_m((_o(d.Name,"[%d_%s]+",""))))
elseif d:IsA("Light")or d:IsA(_2)or d:IsA("Fire")or d:IsA("Smoke")or d:IsA("Sparkles")or d:IsA("Beam")or d:IsA("Trail")then
local en=true
_j(function()
en=d.Enabled~=false
end)
fx=fx or en
elseif(d:IsA("TextLabel")or d:IsA("TextBox"))and not(Gg and Gg[d])and _i(d.Text,"%S")and not nw(d)then
_a(jj,_m((_o(d.Text,"%s+"," "))))
end
end
_t(aV)
_t(jj)
local f={parts=_h(aV,","),fx=fx and"yes"or"no",text=_h(jj," / ")}
if c9 then
f.color=c9.Color:ToHex()
f.material=c9.Material.Name
f.clear=c9.Transparency>=.5 and"yes"or"no"
f.size=_e(c9.Size.X,c9.Size.Y,c9.Size.Z)
f.cf=c9.CFrame
end
fU[au]={name=(_o(c.Name,"[%d_]+","")),writing=iJ,years=ux,live=dH,inst=c,f=f,partList=aV}
end
end
return fU
end
N.propsOf=iW
local function e7(eW,k,LJ,ad)
local az=eW[k]
if LJ then
if not az or ad-az.last>1.6 then
az={t0=ad,last=ad}
eW[k]=az
end
az.last=ad
return ad-az.t0
end
eW[k]=nil
return-1
end
N.feat={}
local wo={"color","material","clear","parts","fx","upright","text"}
local function vN(a,b)
if _k(#a-#b)>2 then
return 99
end
local hW={}
for j=0,#b do
hW[j]=j
end
for i=1,#a do
local fO={[0]=i}
for j=1,#b do
fO[j]=_l(hW[j]+1,fO[j-1]+1,hW[j-1]+((_r(a,i,i)==_r(b,j,j))and 0 or 1))
end
hW=fO
end
return hW[#b]
end
N.editDist=vN
local uj={jan=31,feb=29,mar=31,apr=30,may=31,jun=30,jul=31,aug=31,sep=30,oct=31,nov=30,dec=31}
function N.Impossible(t)
t=_m(t)
for h,mi in _F(t,"%f[%d](%d%d?):(%d%d)%f[%D]")do
if _s(h)>24 or _s(mi)>59 then
return h..":"..mi
end
end
for BW,d in _F(t,"(%a%a%a)%a*%.?%s+(%d%d?)%f[%D]")do
if uj[BW]and _s(d)>uj[BW]then
return BW.." "..d
end
end
for d,BW in _F(t,"%f[%d](%d%d?)%a*%s+(%a%a%a)")do
if uj[BW]and _s(d)>uj[BW]then
return d.." "..BW
end
end
for sa,sb in _F(t,"%f[%d](%d%d?)/(%d%d?)/%d%d")do
local a,b=_s(sa),_s(sb)
if(a>12 and b>12)or a>31 or b>31 or a==0 or b==0 then
return a.."/"..b
end
end
return nil
end
local function nD(r,f)
local v=r.it.f[f]
if f=="upright"then
local cf,d6=r.it.f.cf,r.e.rig and r.e.rig.torso
if not cf or not d6 then
return nil
end
local d=cf.UpVector:Dot(d6.CFrame.UpVector)
return d>.5 and"up"or(d<-.5 and"down"or"side")
end
return v
end
local Gb={
color=function(n)return"Its "..n.." is a different colour from everyone else's"end,
material=function(n,v)return"Its "..n.." is made of something different (".._d(v)..")"end,
clear=function(n,v)return v=="yes"and("Its "..n.." is see-through")or("Its "..n.." is solid when everyone else's is see-through")end,
fx=function(n,v)return v=="yes"and("Its "..n.." glows or gives off something")or("Its "..n.." doesn't glow like everyone else's")end,
upright=function(n,v)return v=="down"and("Its "..n.." is upside down")or("Its "..n.." is held the wrong way")end,
}
local y8={UpsideDown=true,Lights=true,LightsOut=true,Blackout=true,Flashlight=true,Parasite=true,Brake=true}
local Mb={"sandwich","burger","food","apple","banana","bread","donut","cookie","pizza","snack","chips","candy","cake","drink","coffee","cup","soda","bottle"}
local function EC(ah)
ah=_m(ah)
for _,w in U(Mb)do
if _b(ah,w,1,true)then
return true
end
end
return false
end
local function Cl(r)
return r.e.model:GetAttribute(_4)
end
function N:Features(au,ac,ad)
if y8[aa.event]then
return
end
if#ac>=3 and not EC(ac[1].it.name)then
for _,r in U(ac)do
local aN,l1=r.it.f.size,{}
for _,o in U(ac)do
if o~=r and o.it.f.size then
_a(l1,o.it.f.size)
end
end
_t(l1)
local d3=l1[_N(#l1/2)]
local Iw=d3 and l1[1]>=d3*.9 and l1[#l1]<=d3*1.1
local dK=aN and d3 and Iw and#l1>=2 and(aN>=d3*1.4 or aN<=d3*.7)
local eW=self.oddSince[r.e.model]or{}
self.oddSince[r.e.model]=eW
if e7(eW,au.."|size",dK,ad)>=2.5*self:Hold()and dK then
self:Flag(r.e.model,"size",au,_c("Its %s is much %s than everyone else's",r.it.name,aN>d3 and"bigger"or"smaller"),#l1>=3 and self.LIKELY or self.ORANGE,r.it.name,"size")
end
end
end
for _,f in U(wo)do
for _,r in U(ac)do
local aN=nD(r,f)
if aN~=nil and not r.it.live and not(f=="clear"and EC(r.it.name))then
local eH,cd,hx=nil,0,true
local m4={}
for _,o in U(ac)do
if o~=r and(f~="upright"or Cl(o)==Cl(r))then
local v=nD(o,f)
if v~=nil then
cd=cd+1
if eH==nil then
eH=v
elseif v~=eH then
hx=false
end
m4[#m4+1]=v
end
end
end
local hE=self.feat[au.."#"..f]
local w8,vg,jM=nil,0,0
for v,c in _f(hE or{})do
jM=jM+c
if c>vg then
w8,vg=v,c
end
end
local dK,g4,aD=false,self.ORANGE,nil
if f=="text"then
if aN~=""then
local Mq=N.Impossible(aN)
local sX=false
for _,t in U(m4)do
sX=sX or(t~=""and N.Impossible(t)~=nil)
end
if Mq and not sX then
dK,g4,aD=true,self.LIKELY,_c("Its %s shows an impossible date or time (%s)",r.it.name,Mq)
elseif cd>=2 and hx and eH~=""and eH~=aN and not N.Printed(r.it.name)then
if#aN>=4 and string.reverse(aN)==eH then
dK,g4,aD=true,self.LIKELY,_c("Its %s is written backwards",r.it.name)
elseif#eH>=5 and vN(aN,eH)<=2 then
dK,g4,aD=true,self.LIKELY,_c("Its %s says '%s', everyone else's says '%s'",r.it.name,_r(aN,1,24),_r(eH,1,24))
end
end
end
elseif f=="parts"then
if cd>=2 and hx and eH~=aN then
local d9={}
for _,nm in U(r.it.partList)do
d9[nm]=(d9[nm]or 0)+1
end
local d7={}
for nm in _F(eH,"[^,]+")do
d7[nm]=(d7[nm]or 0)+1
end
for nm,c in _f(d7)do
if(d9[nm]or 0)<c then
dK,aD=true,_c("Its %s is missing its %s",r.it.name,nm)
end
end
for nm,c in _f(d9)do
if(d7[nm]or 0)<c then
dK,aD=true,_c("Its %s has an extra %s",r.it.name,nm)
end
end
g4=cd>=3 and self.LIKELY or self.ORANGE
end
elseif cd>=2 and hx and eH~=aN then
dK,g4,aD=true,cd>=3 and self.LIKELY or self.ORANGE,Gb[f](r.it.name,aN)
elseif cd<=1 and jM>=6 and w8~=aN and vg>=jM*.95 and(cd==0 or eH==w8)then
dK,g4,aD=true,self.ORANGE,(_o(Gb[f](r.it.name,aN),"everyone else's","every one it has seen before"))
end
local eW=self.oddSince[r.e.model]or{}
self.oddSince[r.e.model]=eW
local ie=e7(eW,au.."|"..f,dK,ad)
if dK and aD and ie>=2.5*self:Hold()then
self:Flag(r.e.model,f,au,aD,g4,r.it.name,f)
end
end
end
end
self.featPending=self.featPending or{}
for _,f in U(wo)do
if f~="text"and f~="parts"and f~="upright"then
local m={}
for _,r in U(ac)do
local v=nD(r,f)
if v~=nil and not self.flagged[r.e.model]then
m[v]=(m[v]or 0)+1
end
end
self.featPending[au.."#"..f]=m
end
end
end
local gR={ParticleEmitter="a particle effect",Smoke="smoke",Fire="fire",Sparkles="sparkles",Trail="a trail",Beam="a beam",
PointLight="a light",SpotLight="a light",SurfaceLight="a light"}
local function Cu(d)
if d:IsA(_2)then
return d.Enabled~=false and(_s(d.Rate)or 1)>0
end
return d.Enabled~=false
end
function N.SigOf(m,bx)
local aw={}
for _,d in U(aa.Desc(m))do
local ij=gR[d.ClassName]
if ij and Cu(d)and not d:FindFirstAncestorOfClass("Accessory")and not d:FindFirstAncestorOfClass("Tool")then
local aR=d:FindFirstAncestorWhichIsA(_T)
if aR and(bx[aR]or aR.Name==_U or aR.Parent==m and aa.BODY and aa.BODY[aR.Name])then
local b7=aR.Name==_U and"body"or aR.Name
aw["fx:"..d.ClassName..":"..aA(d.Name).."@"..aA(b7)]={word=ij,name=d.Name,where=b7}
end
end
end
_j(function()
for k,v in _f(m:GetAttributes())do
if v==true or(_z(v)==_Z and v~="")or(_z(v)=="number"and v~=0)then
aw["attr:"..aA(k)]={attr=k}
end
end
end)
return aw
end
N.vary={}
N.varyPending={}
N.descCache=_q({},{__mode="k"})
local su={Idle=true}
local function jQ(v)
local de=_d(v or"")
local Iq=_i(de,"[?&]id=(%d+)")
if Iq then
return _s(Iq)==af.UserId and"you"or"avatar"
end
local d=_i(de,"(%d+)%D*$")
return d or de
end
local function nJ(c)
return _c("%d,%d,%d",_p(c.R*10+.5),_p(c.G*10+.5),_p(c.B*10+.5))
end
local function Bx(d)
local aw={}
local function b4(k,f)
local ok,v=_j(f)
if ok and v~=nil then
aw[k]=_d(v)
end
end
if d:IsA(_T)then
b4("colour",function()return nJ(d.Color)end)
b4("material",function()return d.Material.Name end)
b4("see-through",function()return _p(d.Transparency*5+.5)end)
if d:IsA("MeshPart")then
b4("mesh",function()return jQ(d.MeshId)end)
b4("texture",function()return jQ(d.TextureID)end)
end
elseif d:IsA("Decal")or d:IsA("Texture")then
b4("picture",function()return jQ(d.Texture)end)
b4("see-through",function()return _p(d.Transparency*5+.5)end)
elseif d:IsA(_3)then
b4("mesh",function()return jQ(d.MeshId)end)
b4("texture",function()return jQ(d.TextureId)end)
elseif gR[d.ClassName]then
b4("on",function()return Cu(d)end)
elseif d:IsA("TextLabel")or d:IsA("TextButton")or d:IsA("TextBox")then
b4("text",function()return _m((_o(d.Text,"^%s*(.-)%s*$","%1")))end)
elseif d:IsA("ImageLabel")or d:IsA("ImageButton")then
b4("picture",function()return jQ(d.Image)end)
elseif d:IsA("Shirt")then
b4("clothes",function()return jQ(d.ShirtTemplate)end)
elseif d:IsA("Pants")then
b4("clothes",function()return jQ(d.PantsTemplate)end)
end
_j(function()
for k,v in _f(d:GetAttributes())do
if not su[k]and(_z(v)=="boolean"or _z(v)==_Z)then
aw["@"..k]=_d(v)
end
end
end)
return aw
end
local H6={Accessory=true,Shirt=true,Pants=true,ShirtGraphic=true,BodyColors=true,Hat=true}
local function k7(d,zP)
local v=zP[d]
if v~=nil then
return v
end
zP[d]=false
local ok,hD=_j(function()
if d:IsA(_T)then
return d.Transparency<.95
elseif d:IsA("Decal")or d:IsA("Texture")then
return d.Transparency<.95
elseif gR[d.ClassName]then
return Cu(d)
elseif d:IsA("TextLabel")or d:IsA("TextButton")or d:IsA("TextBox")or d:IsA("ImageLabel")or d:IsA("ImageButton")then
return d.Visible~=false
elseif d:IsA("Shirt")or d:IsA("Pants")or d:IsA(_3)then
return true
end
if d:IsA("LayerCollector")and d.Enabled==false then
return false
end
for _,ch in U(d:GetChildren())do
if k7(ch,zP)then
return true
end
end
return false
end)
v=ok and hD or false
zP[d]=v
return v
end
N.observable=k7
function N.Describe(m,bx)
local ad=_g()
local c=N.descCache[m]
if c and ad-c.at<1 then
return c
end
local BJ,fT,aM,s3={[""]=true},{},{},{}
local BK={[m]=""}
local ac=aa.Desc(m)
local zP={}
for _,d in U(ac)do
if not d:IsA("Highlight")and d.Parent and k7(d,zP)and not(d.Parent==m and H6[d.ClassName])then
local pp=BK[d.Parent]
if pp then
local bD=pp==""and d.Name or(pp.."/"..d.Name)
if BJ[bD]then
bD=bD.."#"..d.ClassName
end
BK[d]=bD
BJ[bD]=true
s3[bD]=d
local cY=_i(bD,"^[^/#]+")
aM[bD]=cY
local hf="has:"..pp..">"..d.ClassName
local f=fT[hf]
if not f then
f={path=pp,names={},cls=d.ClassName,kind="has"}
fT[hf]=f
end
local AA=d.Name
if not d:IsA(_T)and not gR[d.ClassName]then
local n9={}
for _,x in U(d:GetDescendants())do
if gR[x.ClassName]and Cu(x)then
_a(n9,x.Name)
end
end
if#n9>0 then
_t(n9)
AA=AA.."[".._h(n9,"+").."]"
end
end
f.names[AA]=(f.names[AA]or 0)+1
for k,v in _f(Bx(d))do
fT["p:"..bD.."."..k]={path=bD,val=v,prop=k,kind=k,inst=d}
end
end
end
end
_j(function()
for k,v in _f(m:GetAttributes())do
if not su[k]and(_z(v)=="boolean"or _z(v)==_Z)then
fT["p:.@"..k]={path="",val=_d(v),prop="@"..k,kind="marker"}
end
end
end)
for _,f in _f(fT)do
if f.kind=="has"then
local ks={}
for n,ek in _f(f.names)do
_a(ks,n..(ek>1 and("*"..ek)or""))
end
_t(ks)
f.val=_h(ks,",")
end
end
local qF={}
for bD in _f(s3)do
local bF=s3[_i(bD,"^[^/#]+")or bD]
qF[bD]=bF and(bx[bF]or bF.Name==_U or(aa.BODY and aa.BODY[bF.Name]))and true or false
end
qF[""]=true
c={at=ad,paths=BJ,fams=fT,top=aM,ofPath=s3,bodyPath=qF}
N.descCache[m]=c
return c
end
local function uC(c,bD)
local bF=c.ofPath[_i(bD,"^[^/#]+")or bD]
if not bF then
return true
end
local aR=bF:IsA(_T)and bF or bF:FindFirstChildWhichIsA(_T,true)
return not aR or aR.Transparency<.95
end
function N:DiffLabel(f,aN,py,c)
local b7=(f.path==""and"its body")or("its ".._d(c.top[f.path]or f.path))
if f.kind=="has"then
local a,b={},{}
for n in _F(aN,"[^,]+")do
a[(_o(n,"%*%d+$",""))]=true
end
for n in _F(py,"[^,]+")do
b[(_o(n,"%*%d+$",""))]=true
end
for nm in _f(a)do
if not b[nm]then
local n=_o(nm,"%[.*%]$","")
local ij=gR[f.cls]
local aP=c.ofPath[f.path==""and n or(f.path.."/"..n)]
if not ij and aP then
for _,d in U(aP:GetDescendants())do
if gR[d.ClassName]and Cu(d)then
ij,n=gR[d.ClassName],d.Name
break
end
end
end
if ij then
return _c("Only it gives off %s ('%s' on %s)",ij,n,b7),n
end
return _c("Only it has a %s '%s' on %s",f.cls,n,b7),n
end
end
for n in _f(b)do
if not a[n]then
local cC=_o(n,"%[.*%]$","")
return _c("It's missing the %s '%s' everyone else has on %s",f.cls,cC,b7),cC
end
end
return _c("It has a different number of %s on %s",f.cls,b7),f.cls
elseif f.kind=="marker"or _r(f.prop,1,1)=="@"then
return _c("Only it carries the game marker '%s' (%s)",_r(f.prop,2),aN),_r(f.prop,2)
elseif f.prop=="text"then
if aN==""then
return _c("%s is blank, everyone else's says '%s'",b7:gsub("^its","Its"),py),c.top[f.path]
end
return _c("%s says '%s', everyone else's says '%s'",b7:gsub("^its","Its"),aN,py),c.top[f.path]
elseif f.prop=="on"then
return _c("Only its %s is %s",f.inst and f.inst.Name or"effect",aN=="true"and"switched on"or"switched off"),c.top[f.path]
end
local It=(_o(b7,"^its","Its"))
local hQ
if f.prop=="colour"then
hQ="is a different colour from everyone else's"
elseif f.prop=="material"then
hQ="is made of ".._m(aN)..", everyone else's of ".._m(py)
elseif f.prop=="see-through"then
hQ=(_s(aN)or 0)>(_s(py)or 0)and"is see-through, unlike everyone else's"or"is solid, everyone else's is see-through"
elseif f.prop=="picture"or f.prop=="texture"then
hQ="shows a different picture from everyone else's"
elseif f.prop=="mesh"then
hQ="is a different shape from everyone else's"
elseif f.prop=="clothes"then
hQ="is different clothing from everyone else's"
else
hQ="has a different "..f.prop.." from everyone else's"
end
return It.." "..hQ,c.top[f.path]
end
function N:Diff(aQ,ad)
if y8[aa.event]then
return
end
local r4,n={},0
for e,bx in _f(aQ)do
r4[e]=N.Describe(e.model,bx)
n=n+1
end
if n<4 then
return
end
local yM={}
for _,c in _f(r4)do
for fk in _f(c.fams)do
yM[fk]=true
end
end
for fk in _f(yM)do
local jT={}
for e,c in _f(r4)do
local f=c.fams[fk]
local bD=f and f.path or _i(fk,"^has:(.*)>[^>]+$")or _i(fk,"^p:(.-)%.@[^.]*$")
local ec=bD and N.Printed(_i(bD,"^[^/#]+")or bD)and(_b(fk,"%.text$")or _b(fk,">TextLabel$")or _b(fk,">Frame$")or _b(fk,">TextBox$"))
if bD and not ec and c.paths[bD]and(c.bodyPath[bD]~=false or uC(c,bD))then
local HS=(bD==""and _r(fk,1,4)=="has:")or c.bodyPath[bD]==false or _b(fk,"%.picture$")~=nil
local gk=HS and("idle:".._d(e.model:GetAttribute(_4)))or"all"
local g=jT[gk]or{vals={},holders={}}
jT[gk]=g
local v=f and f.val or""
g.holders[e]=v
g.vals[v]=(g.vals[v]or 0)+1
g.sample=g.sample or(f and{f=f,c=c})
end
end
for gk,g in _f(jT)do
self:DiffGroup(fk,gk,g,r4,ad)
end
end
end
function N:DiffGroup(fk,gk,g,r4,ad)
do
local cO,gM,iR=g.vals,g.holders,g.sample
local ek,qr,eM,jx=0,0,nil,0
for v,k in _f(cO)do
ek=ek+k
qr=qr+1
if k>jx then
eM,jx=v,k
end
end
local vk=gk=="all"and fk or(fk.."^"..gk)
self.varyPending[vk]=self.varyPending[vk]or{}
for e,v in _f(gM)do
self.varyPending[vk][e.model]=v
end
local mA=not _b(fk,"^has:")and not _b(fk,"%.@")and not _b(fk,"%.text$")and(iR and iR.c and iR.f and iR.c.bodyPath[iR.f.path]==false)
if mA then
self.stable=self.stable or{}
end
if qr==2 and jx==ek-1 and jx>=3 and(self.vary[vk]or 0)<(mA and 1 or 2)and(not mA or(self.stable[vk]or 0)>=3)then
for e,v in _f(gM)do
if v~=eM and(self.vary[vk.."::"..v]or 0)<2 then
local c=r4[e]
local f=c.fams[fk]or(iR and iR.f)
local eW=self.oddSince[e.model]or{}
self.oddSince[e.model]=eW
local ie=e7(eW,"diff|"..fk,true,ad)
local KF=aa.marks[e.model]
local Ab=KF and KF.str>=2 and not(self.flagged[e.model]and self.flagged[e.model].kind=="diff")
if f and ie>=2.5*(mA and 1 or self:Hold())and not Ab then
local aD,e5=self:DiffLabel(f,v,eM,c)
local ak=f.kind=="has"and(gR[f.cls]and"gives off"or"has")or f.prop
local w=aa.W[e.model]
if w and w.tok then
w.tok["dif:"..aA(ak..">".._d(c.top[f.path]or"body"))]=true
end
self:Flag(e.model,"diff",ak..":"..fk.."=".._d(e5 or v),aD,jx>=5 and self.LIKELY or self.ORANGE,e5,nil)
end
end
end
end
end
end
function N:CommitVary()
for vk,K0 in _f(self.varyPending or{})do
local aC,k={},0
for m,v in _f(K0)do
local gm=aa.marks[m]
if not self.flagged[m]and not(gm and gm.str>=2.5)and not aa.dead(m)then
if not aC[v]then
k=k+1
end
aC[v]=(aC[v]or 0)+1
end
end
local nn=0
for _,c in _f(aC)do
nn=nn+c
end
if k==1 and nn>=3 then
self.stable=self.stable or{}
self.stable[vk]=(self.stable[vk]or 0)+1
end
if k>=2 then
if _r(vk,1,4)=="has:"then
local eM,mn=nil,-1
for v,c in _f(aC)do
if c>mn then
eM,mn=v,c
end
end
for v in _f(aC)do
if v~=eM then
self.vary[vk.."::"..v]=(self.vary[vk.."::"..v]or 0)+1
end
end
else
self.vary[vk]=(self.vary[vk]or 0)+1
end
end
end
self.varyPending={}
end
function N:Props(bz)
local ad=_g()
local by,oJ,aQ,nM={},{},{},{}
for _,e in U(bz)do
local st=self.per[e.model]
if e.model.Parent and st and ad-st.since>=self.SETTLE*self:Hold()then
local bx={}
if e.rig then
for _,Hv in U({e.rig.arms or{},e.rig.legs or{}})do
for _,lb in U(Hv)do
for _,bp in U(lb.parts or lb.chain or{})do
bx[bp]=true
end
end
end
for _,bp in U({e.rig.head,e.rig.torso})do
bx[bp]=true
end
end
local gt=nil
if e.rig and e.rig.props then
gt={}
for _,pr in U(e.rig.props)do
gt[pr.part]=true
end
end
local fU=iW(e.model,self.volOf and self.volOf[e.model],bx,gt)
aQ[e]=fU
nM[e]=bx
local ys={}
for au,it in _f(fU)do
by[au]=by[au]or{}
_a(by[au],{e=e,it=it})
for y in _f(it.years)do
ys[y]=ys[y]or it.name or true
end
end
for y in _f(ys)do
oJ[y]=(oJ[y]or 0)+1
end
aQ[e].ys=ys
end
end
_j(self.Diff,self,nM,ad)
for au,ac in _f(by)do
local x0,kQ=0,0
for _,r in U(ac)do
if r.it.writing>0 then
x0=x0+1
elseif not r.it.live then
kQ=kQ+1
end
end
local hE=self.write[au]or{w=0,b=0}
for _,r in U(ac)do
if r.it.writing==0 and not r.it.live then
local cd=x0
local yv=hE.w>=5 and hE.b<=hE.w*.05
local ok=(cd>=2 and kQ==1)or(cd>=1 and kQ==1 and hE.w>=3 and hE.b==0)or(yv and kQ==1)
local eW=self.oddSince[r.e.model]or{}
self.oddSince[r.e.model]=eW
local ie=e7(eW,au.."blank",ok,ad)
if ok and ie>=2.5*self:Hold()then
local aD=cd>=1 and _c("Its %s is blank, the others have writing (Blank Notebook)",r.it.name)
or _c("Its %s is blank, it always has writing (Blank Notebook)",r.it.name)
self:Flag(r.e.model,"blank",au,aD,(cd>=2 or yv)and self.LIKELY or self.ORANGE,r.it.name,"blank")
end
end
end
self:Features(au,ac,ad)
if not self.wroteWagon[au]and#ac>=1 then
self.wroteWagon[au]=true
hE.w=hE.w+x0
if kQ>=2 then
hE.b=hE.b+kQ
end
self.write[au]=hE
end
end
local eM,jx,b5=nil,0,0
for y,c in _f(oJ)do
b5=b5+c
if c>jx then
eM,jx=y,c
end
end
local pU,vg,jM=nil,0,0
for y,c in _f(self.years)do
jM=jM+c
if c>vg then
pU,vg=y,c
end
end
local iq,rC=nil,false
if eM and jx>=2 and jx>b5-jx then
iq,rC=eM,jx>=3
elseif pU and vg>=4 and vg>=jM*.8 then
iq=pU
end
for e,fU in _f(aQ)do
local ys=fU.ys
local dK=nil
if iq and next(ys)and not ys[iq]then
for y in _f(ys)do
if(oJ[y]or 0)==1 then
dK=y
end
end
end
local eW=self.oddSince[e.model]or{}
self.oddSince[e.model]=eW
local ie=e7(eW,"year",dK~=nil,ad)
if dK and ie>=2*self:Hold()then
self:Flag(e.model,"year","year",(_z(ys[dK])==_Z and _c("Its %s says %d, everything else says %d (Wrong Year)",ys[dK],dK,iq)or _c("Shows the year %d, everything else says %d (Wrong Year)",dK,iq)),rC and self.RED or self.LIKELY,_z(ys[dK])==_Z and ys[dK]or _d(dK),"year")
end
end
if not self.yearWagon and jx>=2 then
self.yearWagon=true
self.years[eM]=(self.years[eM]or 0)+jx
end
end
local function p9(aP)
if lN[_m(aP.Name)]then
return true
end
local bj=_v.CurrentCamera
if bj and aP:IsDescendantOf(bj)then
return true
end
local a=aP
for _=1,6 do
if not a or a==_v then
return false
end
if dC.isReflection[a]or a:FindFirstChildWhichIsA("Humanoid")or a:FindFirstChildWhichIsA("AnimationController")then
return true
end
a=a.Parent
end
return false
end
local function qu(d)
local aR=d:IsA(_T)and d or(d:FindFirstChildWhichIsA(_T,true))
if not aR then
return false
end
local k=dW(d,aR)
return k=="food"or k=="cup"
end
function N:Tick(bz,jB,BN)
if not self.On then
return
end
if BN then
self:NewWagon()
end
local ad=_g()
if ad-self.lastAt<self.every then
return
end
self.lastAt=ad
local tQ={}
for _,e in U(bz)do
local m=e.model
local st=self.per[m]
local uD=e.head and e.head.Parent and jB.visible(e.head.Position)or false
local bx={}
for _,bp in U(e.rig and e.rig.body or{})do
bx[bp]=true
end
local fO={}
for _,d in U(aa.Desc(m))do
if lT(d)and not nw(d)then
fO[d]={shown=zu(d),look=dG(d)}
end
end
local av=m:GetAttribute(_4)
if not st then
st={since=ad,cur=fO,wasVis=uD,idle=av,seen=false,vol=_q({},{__mode="k"})}
self.per[m]=st
else
if uD and st.wasVis then
for d,a in _f(fO)do
local b=st.cur[d]
if b and(a.look~=b.look or a.shown~=b.shown)then
st.vc=st.vc or _q({},{__mode="k"})
st.vc[d]=(st.vc[d]or 0)+1
if st.vc[d]>=3 or not(d:IsA("TextLabel")or d:IsA("TextBox")or d:IsA("TextButton"))then
st.vol[d]=true
end
end
end
end
self.volOf=self.volOf or _q({},{__mode="k"})
self.volOf[m]=st.vol
local hI=ad-st.since>=self.SETTLE*self:Hold()and ad-self.wagonAt>=self.SETTLE*self:Hold()
if hI and uD and not st.wasVis and st.seen and av==st.idle then
local qK,fS,o4={},{},{}
for d,zL in _f(fO)do
local eS=st.cur[d]
if not st.vol[d]and zL.shown and not(eS and eS.shown)then
_a(qK,d)
elseif not st.vol[d]and zL.shown and eS and eS.shown and zL.look~=eS.look and not bx[d]then
if not qu(d)then
_a(o4,{d=d,was=eS.look,now=zL.look})
else
local c0,s0=_i(eS.look,"^(%w+):(%d+)$")
local c1,s1=_i(zL.look,"^(%w+):(%d+)$")
if c0 and c0==c1 and _s(s1)>=_s(s0)+_e(2,_s(s0)*.08)then
_a(o4,{d=d,was=eS.look,now=zL.look,grew=true})
end
end
end
end
for d,eS in _f(st.cur)do
if eS.shown and not(fO[d]and fO[d].shown)and not qu(d)and not st.vol[d]then
_a(fS,d)
end
end
if#qK>0 or#fS>0 or#o4>0 then
_a(tQ,{e=e,appeared=qK,gone=fS,changed=o4})
end
end
if uD or not hI then
st.cur=fO
st.idle=av
if hI and uD then
st.seen=true
end
end
st.wasVis=uD
end
end
if#tQ>=1 and#tQ<=_e(1,_p(#bz*.15))then
for _,ev in U(tQ)do
if#ev.appeared>0 then
local d=N.Rep(ev.appeared)
self:Flag(ev.e.model,"appear",N.Sig(d),"Something appeared while you looked away (".._d(d.Name)..")",self.ORANGE,d.Name)
elseif#ev.changed>0 then
local c=ev.changed[1]
for _,x in U(ev.changed)do
if x.d:IsA("TextLabel")or x.d:IsA("TextBox")then
c=x
end
end
local xe=c.d:IsA("TextLabel")or c.d:IsA("TextBox")
local eC=c.d:FindFirstAncestorWhichIsA("Accessory")or c.d:FindFirstAncestorWhichIsA("Tool")or c.d
local aD=xe and _c("Its %s now says '%s' (it said '%s')",eC.Name,_r(c.now,1,20),_r(c.was,1,20))
or(c.grew and _c("Its %s grew back while you looked away",eC.Name))
or _c("Its %s changed while you looked away",eC.Name)
self:Flag(ev.e.model,"change",N.Sig(eC),aD,xe and self.ORANGE or 2.2,eC.Name,xe and"Text"or(c.grew and"Grew")or nil)
elseif#ev.gone>0 then
local d=N.Rep(ev.gone)
self:Flag(ev.e.model,"vanish",N.Sig(d),"Something vanished while you looked away (".._d(d.Name)..")",2.0,d.Name)
end
end
end
for _,it in U(dO.list)do
local az=self.items[it.inst]
if not az and p9(it.inst)then
self.items[it.inst]={body=true}
elseif not az then
az={born=ad,bornVis=jB.visible(it.part.Position),late=ad-self.wagonAt>=self.SETTLE+1.5}
self.items[it.inst]=az
if az.late and not az.bornVis and not it.holder then
local ag,bd,aO=nil,5,_A
local dN=it.part.Position
for _,e in U(bz)do
local Ad=_A
for _,bp in U(e.rig and e.rig.body or{})do
if bp.Parent then
Ad=_l(Ad,(bp.Position-dN).Magnitude)
end
end
if Ad<bd then
ag,aO,bd=e,bd,Ad
elseif Ad<aO then
aO=Ad
end
end
if ag then
local fH=aO==_A or bd<aO*.6
self:Flag(ag.model,"appear",N.Sig(it.inst),"A ".._d(it.inst.Name).." appeared next to it while you looked away",
fH and self.ORANGE or 1.8,it.inst.Name)
end
end
end
end
if#bz>=3 and ad-self.printAt>=1 then
self.printAt=ad
self:OddPrints(bz)
end
if ad-(self.propsAt or 0)>=.5 then
self.propsAt=ad
self.wroteWagon=self.wroteWagon or{}
self.featWagon=self.featWagon or{}
self:Props(bz)
end
end
end
function ab:Tick(dt)
local t0=_g()
gH.now=gH.now+dt
aB:Refresh()
local bj=_v.CurrentCamera
if not bj then
return nil
end
local jB=xD()
as:Poll()
wq:Update()
local zH,pJ=gG(af.Character)
local BQ=cJ:Nearest(nil,self.Radius)
dC:Update(BQ,jB.pos)
local bz,hC={},{}
local IH,shared={},{}
for _,n in U(BQ)do
if not dC.isReflection[n.model]then
local e={model=n.model,rig=n.rig,head=n.rig.head}
self:Measure(e,dt,jB)
if pJ>=2 then
local bM=gG(n.model)
IH[e]=bM
for k in _f(bM)do
shared[k]=(shared[k]or 0)+1
end
end
_a(bz,e)
hC[n.model]=true
end
end
for e,bM in _f(IH)do
local fd,d7,qh=0,0,0
for k,w in _f(zH)do
if(shared[k]or 0)<3 then
d7=d7+w
if bM[k]then
fd=fd+w
if w>=2 then
qh=qh+1
end
end
end
end
e.f.doppel=d7>=2 and fd/d7 or 0
if qh>=2 then
e.f.doppel=_e(e.f.doppel,.8)
end
end
local he,m1=0,0
for _,e in U(self.Group)do
m1=m1+1
if hC[e.model]then
he=he+1
end
end
local q3=as.wagonNumber~=nil and as.wagonNumber~=self.lastWagonNumber
if q3 or(#bz>=3 and he/_e(m1,#bz,1)<.3)then
self.lastWagonNumber=as.wagonNumber
self.Wagons=self.Wagons+1
self.WagonStart=_g()
self.Dismissed=_q({},{__mode="k"})
self.NotifiedRed=nil
for k,t in _f(as.eventHits)do
if _g()-t>3 then
as.eventHits[k]=nil
end
end
ai:End(true)
aY:Begin(as.wagonNumber or self.Wagons)
self.newWagonFlag=true
aa.Know:NewWagon()
if as.category and _g()-as.categoryAt>3 then
as.category=nil
end
if _g()-as.familiesAt>3 then
as.families={}
end
if as.caseSeen and _g()-as.caseSeenAt>3 then
as.caseSeen=nil
end
end
if not aY.current then
aY:Begin(as.wagonNumber or self.Wagons)
end
local hL={}
if self.ScanObjects then
dO:Scan(jB.pos,_l(self.Radius,40))
dO:Track(dt,jB,bz)
local cD=0
for _,it in U(dO.list)do
if it.self>.4 then
cD=cD+1
end
end
local uB=cD>_e(2,#dO.list*.25)
for _,it in U(dO.list)do
local s={}
if it.self>.4 and not uB then
s.objectSelfMove=_l(.5+it.self,2)
end
if it.breath>.02 then
s.objectBreath=_l(.8+it.breath*20,2.2)
end
if it.floating then
s.floatingObject=1.5
end
if it.moved>.05 then
s.objectMoved=1.4*it.moved
it.moved=it.moved*.97
end
if next(s)then
local mV=lc(it.inst,"object",(it.kind~="object"and it.kind or"Object"),it.part)
mV.s=s
mV.kinds={[it.kind]=true}
hL[it.inst]=mV
end
end
for _,g in U(dC:GlassFaces())do
local jc=g:IsA(_Y)and(g.PrimaryPart or g:FindFirstChildWhichIsA(_T,true))or g
if jc then
local mV=hL[g]or lc(g,"object","Window face",jc)
mV.s.glassFace=2
hL[g]=mV
end
end
end
_j(aa.Novel.Tick,aa.Novel,bz,jB,self.newWagonFlag)
self.newWagonFlag=nil
local cj=self:BuildContext(bz)
self.ctx,self.ctxKey=cj,cj.key
local fV,bG=self:Evaluate(bz,hL,cj,{learnBaseline=true})
self.Stats=bG
self.Group=bz
self.Cands=fV
for _,e in U(fV)do
if e.kind=="npc"and e.x then
local pk=self.PeakX[e.key]
if not pk then
self.PeakX[e.key]=_K(e.x)
else
for i=1,fI do
local v=e.x[i]or 0
if v>(pk[i]or 0)then
pk[i]=v
end
end
end
end
end
self.Entries={}
for _,e in U(fV)do
self.Entries[e.key]=e
end
local kt=aH.b+(5-self.Sensitivity)*.4
self.nullLogit=kt
local mx=kt
for _,e in U(fV)do
mx=_e(mx,e.logit)
end
local oA=(self.Calibrate~=false)and aH.Conf.T or 1
self.Temp=oA
local cV=math.exp((kt-mx)/oA)
for _,e in U(fV)do
e.p=math.exp((e.logit-mx)/oA)
cV=cV+e.p
end
for _,e in U(fV)do
e.p=e.p/cV
end
self.PNone=math.exp((kt-mx)/oA)/cV
local cp,i2=self:AssignTiers(fV,dt)
self.Top=cp
self.Status=i2
local c8=cp[1]
local function CR(e)
if not e.coreView then
return self:InferCase(e,cj)
end
local aL=_d(e.coreView.why or(e.bestTell and e.bestTell.label)or"")
local n9=_i(aL,"%(([^()]+)%)%s*$")or _i(aL,"^([%a' ]+):")
if n9 and _b(n9,"/",1,true)then
return nil
end
for oC in _F(n9 or"","[^/]+")do
local nm=_o(_o(oC,"^%s+",""),"[%s%?]+$","")
if bB[nm]then
return bB[nm]
end
end
return nil
end
if c8 and c8.tier>0 then
c8.case,c8.case2=CR(c8)
self.Lead=c8
else
self.Lead=nil
end
for _,e in U(cp)do
if e.tier>0 and e~=c8 then
e.case=CR(e)
end
end
local w=aY.current
if w then
w.event=cj.key
local yQ=_g()-self.WagonStart
if i2>=1 and not w.firstTell then
w.firstTell=yQ
end
if i2>=3 and not w.firstRed then
w.firstRed=yQ
end
local L=self.Lead
if L and L.tier>=2 and not(w.final and w.final.key~=L.key and w.final.tier>L.tier)then
w.final={key=L.key,tier=L.tier,name=L.name,case=L.case and L.case.name or nil}
end
end
bN:Update()
ai:Observe(self)
self.Count=#fV
self.TickMs=(_g()-t0)*1000
local gz=nil
if self.Lead and self.Lead.tier==3 and self.NotifiedRed~=self.Lead.key then
self.NotifiedRed=self.Lead.key
gz=self.Lead
end
return gz
end
local v9={screenAway="phone",phoneUpsideDown="phone",screenOdd="phone",longSip="cup",foodNotShrinking="food"}
function ab:Culprit(e)
local a8=e.bestTell
local dI=e.rig
if e.kind~="npc"or not a8 or not dI then
return e.head
end
local k,tO=a8.key,a8.family
if k=="extraHand"or k=="extraLimb"then
for _,mQ in U(dI.arms)do
if#mQ.ends>1 then
return mQ.ends[#mQ.ends]
end
end
return dI.hands[#dI.hands]and dI.hands[#dI.hands].part or dI.torso
end
if k=="handInBody"then
for _,h in U(dI.hands)do
local lp=dI.torso.CFrame:PointToObjectSpace(h.part.Position)
if _k(lp.X)<dI.torso.Size.X*.4 and _k(lp.Z)<dI.torso.Size.Z*.4 then
return h.part
end
end
end
if v9[k]or k=="propWrongWay"then
local d7=v9[k]or e.wrongProp
for _,pr in U(dI.props)do
if pr.kind==d7 then
return pr.part
end
end
end
if tO=="reflection"then
local kG=dC.twinOf[e.model]
return kG and kG.rig.head or dI.head
end
if tO=="hands"and#dI.arms>0 then
local ag,qH=dI.arms[1],-1
for _,mQ in U(dI.arms)do
local v=0
if k=="longArm"or k=="uneven"then
for _,aR in U(mQ.chain)do
v=v+lu(aR)
end
else
local n=#mQ.chain
if n>=2 then
local _,gO=mQ.chain[n-1].CFrame:ToObjectSpace(mQ.chain[n].CFrame):ToAxisAngle()
v=gO
end
end
if v>qH then
ag,qH=mQ,v
end
end
return ag.endPart
end
if tO=="legs"and k~="tall"and dI.legs[1]then
return dI.legs[1].endPart
end
if tO=="head"or tO=="dark"or k=="snapStare"or k=="copycat"or k=="headFollow"or k=="lookAround"or k=="lookalike"then
return dI.head
end
return dI.torso
end
function ab:NextSteps()
local cK={}
local cj=self.ctx
if not cj then
return cK
end
local ad=_g()
if ad-self.WagonStart>6 then
_a(cK,"Look away for 2 seconds, then back (catches The Watcher, Seat Thief, Shuffle).")
end
if#dO.windows>0 and#dC.planes==0 then
_a(cK,"Look at the windows so the reflections are in view (No Reflection, Back of the Head, Watching Glass).")
end
if not cj.dark then
_a(cK,"Glow cases (Afterglow, Night Eyes, Night Stand) only show when the lights go out.")
end
if#lH:Playing()>0 then
_a(cK,"Something is playing a sound: get close and listen (The Murmur, Click Click Click, Bad Playlist).")
end
_a(cK,"Walk along the aisle: heads that follow you or turn with your camera give themselves away.")
return cK
end
function ab:Inspect(au)
local e=au and self.Entries[au]
if not e then
return"Point at a passenger or object inside the scan radius."
end
local aG={
_c("%s · %s · suspicion %d%%",e.name,lG[e.tier or 0],_p((e.p or 0)*100+.5)),
}
if e.rig then
_a(aG,gH.describe(e.rig))
end
local _,ac=self:TellList(e,6)
for i=1,_l(6,#ac)do
local tl=ac[i]
_a(aG,_c("Tell: %s (strength %.2f, weight %.2f)",tl.tell.label,tl.x,aH.w[tl.tell.index]))
end
if#ac==0 then
_a(aG,"No tells on this one.")
end
if e.z then
local zs={}
for k,v in _f(e.z)do
_a(zs,{k=k,v=v})
end
_t(zs,function(a,b)
return _k(a.v)>_k(b.v)
end)
local bi={}
for i=1,_l(4,#zs)do
_a(bi,_c("%s %+.1f",zs[i].k,zs[i].v))
end
_a(aG,"Raw sensors (z): ".._h(bi,", "))
end
if e.reflect then
_a(aG,_c("Reflection: look diff %d°, pitch diff %d°",_p(e.reflect.lookDiff),_p(e.reflect.pitchDiff)))
end
return _h(aG,"\n")
end
local fK=30
local cN={Enabled=true,Objects=true,Highlights={}}
function cN:Clear()
for k,h in _f(self.Highlights)do
h:Destroy()
self.Highlights[k]=nil
end
end
function cN:Paint(mJ,d4)
local h=self.Highlights[mJ]
if not h or not h.Parent then
h=_R("Highlight")
h.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
h.Parent=df
self.Highlights[mJ]=h
end
local c=fi[d4]or fi[0]
h.Adornee=mJ
h.FillColor=c
h.OutlineColor=c
h.FillTransparency=si[d4]or si[0]
h.OutlineTransparency=0
end
function cN:Update()
if not self.Enabled then
self:Clear()
return
end
local bj=_v.CurrentCamera
if df.Parent~=bj then
df.Parent=bj
end
local nu,hR={},0
if ab.Enabled then
for _,e in U(ab.Top)do
if(e.tier or 0)>0 and hR<fK and(e.kind=="npc"or self.Objects)then
local aP=e.key
if _J(aP)==_X and aP.Parent then
self:Paint(aP,e.tier)
nu[aP]=true
hR=hR+1
local kG=e.reflect and e.reflect.twin
if kG and hR<fK then
self:Paint(kG,e.tier)
nu[kG]=true
hR=hR+1
end
end
end
end
end
for _,n in U(cJ:Nearest(fK))do
if hR>=fK then
break
end
if not nu[n.model]then
self:Paint(n.model,0)
nu[n.model]=true
hR=hR+1
end
end
for k,h in _f(self.Highlights)do
if not nu[k]then
h:Destroy()
self.Highlights[k]=nil
end
end
end
aa.World={wagons=0,pax={},idles={},events={},caught={},Use=true}
do
local W=aa.World
local xV={Birthday="clap",SixSeven="67",Frozen="frozen",Mannequins="frozen",NightShift="nightshift",Lights="dark",LightsOut="dark",Blackout="dark",Flashlight="dark"}
local function aA(x)
return(_o(_d(x),"[=~|,;:/]",""))
end
function W:Record(az)
local n=0
for _,w in _f(az.gw or{})do
n=n+1
if _z(w.idleName)==_Z then
local k=aA(w.idleName)
self.idles[k]=(self.idles[k]or 0)+1
end
end
if n<2 then
return
end
self.wagons=self.wagons+1
self.pax[n]=(self.pax[n]or 0)+1
local ev=aA(az.event or"Off")
self.events[ev]=(self.events[ev]or 0)+1
end
local function JQ(t,ok)
local cV=0
for k,v in _f(t)do
if not ok or ok(k)then
cV=cV+v
end
end
if cV<=0 then
return nil
end
local r=math.random()*cV
for k,v in _f(t)do
if not ok or ok(k)then
r=r-v
if r<=0 then
return k
end
end
end
return nil
end
function W:Caught(rY,ah)
if _z(ah)~=_Z or ah==""then
return
end
local ev=aA(rY or"Off")
local t=self.caught[ev]or{}
self.caught[ev]=t
local k=aA(ah)
t[k]=(t[k]or 0)+1
end
function W:TopCaught(rY,n)
local aQ={}
for k,v in _f(self.caught[aA(rY or"Off")]or{})do
_a(aQ,{k=k,v=v})
end
_t(aQ,function(a,b)
return a.v>b.v
end)
local aw={}
for i=1,_l(n or 2,#aQ)do
aw[i]=aQ[i]
end
return aw
end
function W:Ready()
return self.Use and self.wagons>=8
end
function W:Idle(dm)
return JQ(self.idles,function(k)
return dm[k]
end)
end
function W:Mode()
local k=JQ(self.events)
return k and xV[k]or"normal"
end
function W:Export()
local aw={_d(self.wagons)}
for k,v in _f(self.pax)do
_a(aw,"p"..k..":"..v)
end
for k,v in _f(self.idles)do
_a(aw,"i"..k..":"..v)
end
for k,v in _f(self.events)do
_a(aw,"e"..k..":"..v)
end
for ev,t in _f(self.caught)do
for k,v in _f(t)do
_a(aw,"c"..ev.."/"..k..":"..v)
end
end
return _h(aw,",")
end
function W:Import(de)
if _z(de)~=_Z or de==""then
return
end
local fU=_D(de,",")
self.wagons,self.pax,self.idles,self.events,self.caught=_s(fU[1])or 0,{},{},{},{}
for i=2,#fU do
local ak,k,v=_i(fU[i],"^(%a)(.-):(%d+)$")
if ak=="p"and _s(k)then
self.pax[_s(k)]=_s(v)
elseif ak=="i"then
self.idles[k]=_s(v)
elseif ak=="e"then
self.events[k]=_s(v)
elseif ak=="c"then
local ev,nm=_i(k,"^(.-)/(.+)$")
if ev then
self.caught[ev]=self.caught[ev]or{}
self.caught[ev][nm]=_s(v)
end
end
end
end
function W:Summary()
local function aM(t,n)
local aQ={}
for k,v in _f(t)do
_a(aQ,{k=k,v=v})
end
_t(aQ,function(a,b)
return a.v>b.v
end)
local aw={}
for i=1,_l(n,#aQ)do
_a(aw,_c("%s %d",_d(aQ[i].k),aQ[i].v))
end
return#aw>0 and _h(aw,", ")or"-"
end
return _c("Real wagons recorded: %d%s\nPassengers per wagon: %s\nIdles: %s\nEvents: %s",self.wagons,
"",aM(self.pax,5),aM(self.idles,8),aM(self.events,6))
end
end
local am=aT:CreateWindow({
Name="Find the Anomaly Hub",
Subtitle="Something is not right here...",
ToggleKey=Enum.KeyCode.RightShift,
})
as.hubGui=am.Gui
local function vJ()
local vT=af.Character
return vT and vT:FindFirstChildOfClass("Humanoid")
end
local function sY(x)
return _d(_p((x or 0)*100+.5)).."%"
end
local eG={[0]="⚪",[1]="🟡",[2]="🟠",[3]="🔴"}
;(function()
local Ds=am:CreateTab("Main")
Ds:CreateSection("Player")
Ds:CreateSlider({
Name="Walk speed",Range={16,100},Increment=1,Suffix="studs/s",CurrentValue=16,
Callback=function(v)
local h9=vJ()
if h9 then
h9.WalkSpeed=v
end
end,
})
Ds:CreateSlider({
Name="Field of view",Range={50,120},Increment=1,Suffix="°",CurrentValue=70,
Callback=function(v)
_v.CurrentCamera.FieldOfView=v
end,
})
Ds:CreateSlider({
Name="Max camera zoom",Range={10,400},Increment=10,Suffix="studs",CurrentValue=128,
Callback=function(v)
af.CameraMaxZoomDistance=v
end,
})
local Ag=aJ("Frame",{
Size=_w(6,6),Position=_O(.5,.5),AnchorPoint=_I(.5,.5),
Theme={BackgroundColor3="Accent"},Visible=false,Parent=am.Gui,
},{cG(3)})
Ds:CreateToggle({
Name="Crosshair (helps when pointing to inspect)",CurrentValue=false,
Callback=function(on)
Ag.Visible=on
end,
})
end)()
local ao=am:CreateTab("Anomaly Engine")
ao:CreateSection("Detection")
local kX=ao:CreateParagraph({Title="Engine is off",Content="Turn on the engine, then walk into a wagon."})
ao:CreateLabel("<b>Outline colours</b> (locked): ⚪ White = normal · 🟡 Yellow = a Tell is spotted, not sure yet · 🟠 Orange = likely the anomaly · 🔴 Red = confirmed. At most 1 red, 1 orange and 2 yellow at a time.")
ao:CreateToggle({
Name="Enable Anomaly Engine",CurrentValue=true,
Callback=function(on)
ab.Enabled=on
if not on then
ab.Top,ab.Lead,ab.Status={},nil,0
end
end,
})
ao:CreateToggle({
Name="Show tag above the lead suspect",CurrentValue=true,
Callback=function(on)
ab.ShowTag=on
end,
})
ao:CreateToggle({
Name="Point at the exact part the clue is about",CurrentValue=true,
Callback=function(on)
ab.ShowPointer=on
end,
})
ao:CreateSection("Defect safety")
ao:CreateLabel("Roblox NPCs glitch: heads that look too far out during an animation, odd proportions, hats, frames that hang, bodies still loading. With the guard on, a body Tell must last a moment, newly loaded passengers settle first, hats and hair never count as height, and no measurement counts while it is inside the range real normal passengers in this game show.")
ao:CreateToggle({
Name="Defect guard",CurrentValue=true,
Callback=function(on)
ab.DefectGuard=on
end,
})
ao:CreateSlider({
Name="Safety margin",Range={1,1.6},Increment=.05,Suffix="x",CurrentValue=1.15,
Callback=function(v)
ab.SafetyMargin=v
end,
})
ab.GameSignalsOnly=X.saved.gameSignalsOnly~=false
ao:CreateToggle({
Name="Orange / red only from the game's own signals",CurrentValue=ab.GameSignalsOnly,
Callback=function(on)
ab.GameSignalsOnly=on
end,
})
ao:CreateLabel("On: body-shape and motion guesses can only make a passenger yellow (look closer). Orange and red need something the game itself gives away: a tell animation, the game's anomaly markers, a second face, a vanishing limb, a watch that isn't there, a scanner result. Off: the body checks can accuse on their own (more finds, more false alarms). The deadline guess still picks the most suspicious if you turned it on.")
ao:CreateToggle({
Name="Notify when an anomaly is confirmed",CurrentValue=true,
Callback=function(on)
ab.NotifyNew=on
end,
})
ao:CreateToggle({
Name="Scan objects and windows (bags, books, glass)",CurrentValue=true,
Callback=function(on)
ab.ScanObjects=on
end,
})
ao:CreateSlider({
Name="Sensitivity",Range={1,10},Increment=1,CurrentValue=5,
Callback=function(v)
ab.Sensitivity=v
end,
})
ao:CreateSlider({
Name="Scan radius",Range={20,150},Increment=5,Suffix="studs",CurrentValue=60,
Callback=function(v)
ab.Radius=v
end,
})
ao:CreateSection("New anomalies (updates)")
ao:CreateLabel("Anomalies added by updates aren't in the encyclopedia. The inspector watches for things on a passenger that appear or vanish while you look away (a snowman that wasn't there), and for one passenger whose text or print differs from everyone wearing the same item (a hat saying 2028 when the rest say 2027). A first sighting is only orange: check it. Once the game confirms it, that kind of change goes straight to red; one that turns out normal (a game quirk) is silenced.")
ao:CreateToggle({Name="Inspect new things",CurrentValue=true,Callback=function(v)
aa.Novel.On=v
end})
ao:CreateButton({Name="Re-read the game's anomaly index",Callback=function()
local K=aa.Know
K.synced,K.entries=false,0
local kR=0
_j(function()
kR=K:Sync()
end)
local aV={}
for _,c in U(K.added)do
_a(aV,c.name.." ("..(c.category or"?")..")")
end
am:Notify({Title="The game's index",Content=K.synced and _c("%d cases read, %d new this time. Learned from updates: %s",K.entries,kR,#aV>0 and _h(aV,", ")or"none yet")
or"Couldn't read it here (only works inside Find The Anomaly)."})
end})
ao:CreateButton({Name="Anomalies it named itself",Callback=function()
local ac={}
for _,nm in _f(aa.Novel.named)do
_a(ac,nm.real and _c("%s = the game's '%s'",nm.name,nm.real)or _c("%s (%s, waiting for the game's name)",nm.name,a9[nm.cat]or"type unknown"))
end
for ah,c in _f(aa.SelfName.cases)do
_a(ac,c.renamedTo and _c("%s = the game's '%s'",ah,c.renamedTo)
or _c("%s (%s, seen %dx: %s)",ah,a9[c.cat]or"type unknown",c.seen or 1,_o(c.clue or"","^Named by the hub from what it saw: ","")))
end
_t(ac)
for _,l in U(ac)do
bh:Add("learn","Self-named: "..l)
end
am:Notify({Title="Named by the hub",Content=#ac>0 and _h(ac,"\n")or"None yet. When a new anomaly you hadn't seen before turns out to be the anomaly, the hub names it.",Duration=8})
end})
ao:CreateButton({Name="Forget learned new anomalies",Callback=function()
aa.Novel.mem={}
aa.Novel.named={}
for ah,c in _f(aa.SelfName.cases)do
c.renamedTo=c.renamedTo or"(forgotten)"
hz.cases[ah]=nil
end
aa.SelfName.cases={}
bh:Add("learn","Forgot every learned new anomaly and quirk.")
end})
local rN
local b8
local e1
ao:CreateSection("Inspector")
local n8=ao:CreateParagraph({Title="Inspector",Content="Point at a passenger or object and press the Inspect key to see its tells and sensors."})
ao:CreateKeybind({
Name="Inspect what I'm pointing at",
CurrentKeybind="Y",
Callback=function()
if not ab.Enabled then
n8:Set({Title="Inspector",Content="Turn on the engine first."})
return
end
n8:Set({Title="Inspector",Content=ab:Inspect(ab:LookTarget())})
end,
})
ao:CreateSection(_Y)
rN=ao:CreateParagraph({Title=_Y,Content=""})
b8=function()
local cI=aH:Accuracy()
local iV=0
for _ in _f(hz.cases)do
iV=iV+1
end
rN:Set({
Title=_Y,
Content=_c(
"Labels learned: %d · memory: %d wagons · known anomaly patterns: %d\nAccuracy on your last %d labels: %s\nTraining loss: %s · \"not found yet\" bias: %.2f\nWagons seen: %d · last scan: %.1f ms · %d tells",
aH.labels,#aH.buffer,iV,#aH.history,cI and sY(cI)or"-",
aH.lastLoss and _c("%.3f",aH.lastLoss)or"-",aH.b,
ab.Wagons,ab.TickMs,fI),
})
end
b8()
ao:CreateButton({
Name="Consolidate (retrain on everything in memory)",
Callback=function()
aH:Train(nil,200)
b8()
am:Notify({Title="Consolidated",Content="Retrained on all "..#aH.buffer.." stored wagons."})
end,
})
ao:CreateButton({
Name="Save brain code to output (model + patterns + false alarms)",
Callback=function()
print("[Find the Anomaly Hub] Brain code (paste it back after rejoining):\n"..qW.Export())
am:Notify({Title="Brain saved to output",Content="Open the Output/console (F9) and copy the line that starts with FTA5."})
end,
})
ao:CreateInput({
Name="Load brain or model code",PlaceholderText="Paste FTA5|..., FTA4|... or FTA3|...",RemoveTextAfterFocusLost=true,
Callback=function(ax)
if ax==""then
return
end
local ok,ht=qW.Import(ax)
am:Notify({Title=ok and"Brain loaded"or"Load failed",Content=ok and"Weights, patterns and false-alarm memory are restored."or ht})
b8()
end,
})
ao:CreateButton({
Name="Reset model",
Callback=function()
aH:Reset()
hz.cases={}
ab.Global={}
b8()
am:Notify({Title="Model reset",Content="Back to the encyclopedia defaults."})
end,
})
ao:CreateSection("Learning from play")
ao:CreateLabel("No test models needed: just play. The engine watches what happens after each wagon (who vanished, whether you got hurt, lost a life or were sent back, or simply moved on) and learns from it. Normal passengers teach it this game's normal; mistakes teach it what it missed. It also learns the game's own verdict words.")
local BG=ao:CreateParagraph({Title="Learned from play",Content=ai:Summary()})
ao:CreateToggle({
Name="Learn what anomalies are made of",CurrentValue=X.saved.tokOn~=false,
Callback=function(on)
aa.Tok.On=on
end,
})
ao:CreateSection("Train it from real games")
ao:CreateParagraph({Title="How this works",Content="Every wagon you play is written to FindTheAnomalyHub/training in your executor's workspace folder: what each passenger did, what the hub thought, and who the anomaly really was (your shot, a teammate's catch, the game's reveal, or no anomaly). Send those files to the hub's developer to tune its built-in rules on real games. Nothing is uploaded by the hub, and no account info is written. It also reads what your other hub learned (FindTheAnomalyLearn.json in the same folder) so it starts with real experience."})
ao:CreateToggle({
Name="Record games for training",CurrentValue=ai.Rec.On,
Callback=function(on)
ai.Rec.On=on
end,
})
ao:CreateButton({
Name="Where is my training data?",
Callback=function()
local R=ai.Rec
local kO={}
_j(function()
for _,f in U(X.listfiles(R.folder))do
_a(kO,(_i(_d(f),"[^/\\]+$")))
end
end)
_t(kO)
local bD="workspace/"..R.folder
if X.setclipboard then
_j(X.setclipboard,bD)
end
am:Notify({Title="Training data",Duration=12,Content=_c("In your executor's folder: %s\n%d day files%s. This session: %d wagons recorded, %d with a known answer.%s",
bD,#kO,#kO>0 and(" (newest "..kO[#kO]..")")or"",R.count,R.known or 0,X.setclipboard and"\nThe path is copied to your clipboard."or"")})
end,
})
ab.ShowReport=function(DD,DI)
local e=ab.explore
if not e or#e.parts==0 then
return
end
e.at=_B(DI or e.at or 1,1,#e.parts)
local v=ab.viewer
if not(v and v.gui and v.gui.Parent)then
v={}
ab.viewer=v
v.gui=_R("ScreenGui")
v.gui.Name="FTAHub_Report"
v.gui.ResetOnSpawn=false
v.gui.DisplayOrder=200
v.gui.Parent=DD.Gui.Parent
local f=_R("Frame")
f.Size=_y(.9,0,.8,0)
f.Position=_y(.05,0,.1,0)
f.BackgroundColor3=_E(20,20,24)
f.BorderSizePixel=0
f.Parent=v.gui
local st=_R("UIStroke")
st.Color=Color3.new(1,1,1)
st.Parent=f
v.title=_R("TextLabel")
v.title.Size=_y(1,-12,0,26)
v.title.Position=_y(0,6,0,4)
v.title.BackgroundTransparency=1
v.title.TextColor3=Color3.new(1,1,1)
v.title.TextXAlignment=Enum.TextXAlignment.Left
v.title.Font=Enum.Font.GothamBold
v.title.TextSize=14
v.title.Parent=f
local sc=_R("ScrollingFrame")
sc.Size=_y(1,-12,1,-76)
sc.Position=_y(0,6,0,32)
sc.BackgroundColor3=_E(10,10,12)
sc.BorderSizePixel=0
sc.ScrollBarThickness=8
sc.AutomaticCanvasSize=Enum.AutomaticSize.Y
sc.CanvasSize=_y(0,0,0,0)
sc.Parent=f
v.box=_R("TextBox")
v.box.Size=_y(1,-10,0,0)
v.box.AutomaticSize=Enum.AutomaticSize.Y
v.box.BackgroundTransparency=1
v.box.TextColor3=_E(230,230,230)
v.box.Font=Enum.Font.Code
v.box.TextSize=12
v.box.TextWrapped=true
v.box.MultiLine=true
v.box.ClearTextOnFocus=false
v.box.TextXAlignment=Enum.TextXAlignment.Left
v.box.TextYAlignment=Enum.TextYAlignment.Top
v.box.Parent=sc
local function lP(jh,x,cb)
local b=_R("TextButton")
b.Size=_y(.23,0,0,32)
b.Position=_y(x,0,1,-38)
b.BackgroundColor3=_E(40,40,46)
b.TextColor3=Color3.new(1,1,1)
b.Font=Enum.Font.GothamBold
b.TextSize=13
b.Text=jh
b.Parent=f
local bs=_R("UIStroke")
bs.Color=Color3.new(1,1,1)
bs.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
bs.Parent=b
b.MouseButton1Click:Connect(cb)
return b
end
lP("< Prev",.015,function()
ab.ShowReport(DD,ab.explore.at-1)
end)
v.copy=lP("Copy",.26,function()
local ok=X.setclipboard and _j(X.setclipboard,ab.explore.parts[ab.explore.at])
v.copy.Text=ok and"Copied!"or"Hold the text to copy"
_H(2,function()
if v.copy then
v.copy.Text="Copy"
end
end)
end)
lP("Next >",.505,function()
ab.ShowReport(DD,ab.explore.at+1)
end)
lP("Close",.75,function()
v.gui:Destroy()
end)
end
v.title.Text=_c("Game files · part %d of %d · tap Copy, or hold the text and Select All, then paste it to me",e.at,#e.parts)
v.box.Text=e.parts[e.at]
if X.setclipboard then
_j(X.setclipboard,e.parts[e.at])
end
end
ab.Explore=function(DD)
if ab.exploring then
DD:Notify({Title="Explore game files",Content="Already running. Wait for it to finish.",Duration=5})
return
end
ab.exploring=true
_L(function()
local ok,ht=_j(function()
local aw,bo,Du={},0,3500000
local function w(cQ)
if bo<Du then
aw[#aw+1]=cQ
bo=bo+#cQ+1
end
end
local sN={}
for _,pl in U(cm:GetPlayers())do
for _,v in U({pl.Name,pl.DisplayName,_d(pl.UserId)})do
if v and#v>=3 then
sN[#sN+1]=v
end
end
end
_t(sN,function(a,b)
return#a>#b
end)
local function dg(v)
local de=_d(v)
for _,x in U(sN)do
local i=_b(de,x,1,true)
while i do
de=_r(de,1,i-1).."<player>".._r(de,i+#x)
i=_b(de,x,i+8,true)
end
end
de=_o(de,"[%c]"," ")
if#de>120 then
de=_r(de,1,117).."..."
end
return de
end
local pE=_q({},{__mode="k"})
_j(function()
pE[DD.Gui]=true
end)
local function xg(d)
return pE[d]or _b(d.Name,"^FTAHub")~=nil
end
local r7,t4={},{}
for _,c in U(fW)do
for _,v in U({c.name,(_o(c.name,"^The ",""))})do
local k=_m((_o(v,"[^%w]","")))
if#k>=4 then
r7[k]=c.name
end
end
end
local L4={"anomal","template","variant","passenger","npc","idle","wagon","tell","difficulty","nightmare","spawn","index","case","clue","scanner","glitch","possess","decoy"}
local eI,Ho={},0
local function jJ(b7,ax)
local l=_m((_o(_d(ax),"[^%w]","")))
for k,nm in _f(r7)do
if _b(l,k,1,true)then
t4[nm]=t4[nm]or b7
end
end
if Ho<800 then
local ll=_m(_d(ax))
for _,k in U(L4)do
if _b(ll,k,1,true)then
Ho=Ho+1
eI[#eI+1]=b7
break
end
end
end
end
local aS,yZ,cK=0,0,0
local function j7(d)
local a={}
_j(function()
for k,v in _f(d:GetAttributes())do
a[#a+1]=k.."=".._J(v)..":"..dg(_J(v)=="number"and(_p(v*100+.5)/100)or v)
end
end)
_t(a)
return a
end
local function aZ(d)
local bL={}
local a=j7(d)
if#a>0 then
bL[#bL+1]="{".._h(a,", ").."}"
end
_j(function()
if d:IsA("ValueBase")or _b(d.ClassName,"Value$")then
bL[#bL+1]="value="..dg(d.Value)
elseif d:IsA(_T)then
local z=d.Size
bL[#bL+1]=_c("size=%.2f,%.2f,%.2f %s %s%s",z.X,z.Y,z.Z,d.Material.Name,d.BrickColor.Name,d.Transparency>0 and _c(" t=%.2f",d.Transparency)or"")
elseif d:IsA("TextLabel")or d:IsA("TextButton")or d:IsA("TextBox")then
if d.Text~=""then
bL[#bL+1]="text="..dg(d.Text)
end
elseif d:IsA("Decal")or d:IsA("Texture")then
bL[#bL+1]="tex="..dg(d.Texture)
elseif d:IsA("ImageLabel")or d:IsA("ImageButton")then
bL[#bL+1]="img="..dg(d.Image)
elseif d:IsA("Animation")then
bL[#bL+1]="anim="..dg(d.AnimationId)
elseif d:IsA("Sound")then
bL[#bL+1]="snd="..dg(d.SoundId)
elseif d:IsA("MeshPart")then
bL[#bL+1]="mesh="..dg(d.MeshId)
elseif d:IsA(_3)then
bL[#bL+1]="mesh="..dg(d.MeshId).._c(" scale=%.2f,%.2f,%.2f",d.Scale.X,d.Scale.Y,d.Scale.Z)
elseif d:IsA(_2)then
bL[#bL+1]="tex="..dg(d.Texture)
end
end)
return _h(bL," ")
end
local function jA(d,cg,pV,bD)
if xg(d)then
return
end
cK=cK+1
if cK%1500==0 then
_S()
end
aS=aS+1
local nm=dg(d.Name)
local lz=bD.."/"..nm
jJ(lz,d.Name)
local FD=aZ(d)
if FD~=""then
jJ(lz,FD)
end
local Ch=d:IsA(_Y)and d:FindFirstChildOfClass("Humanoid")~=nil
if Ch then
yZ=yZ+1
end
w(string.rep(" ",cg)..nm.." ["..d.ClassName.."]"..(Ch and" [CHARACTER]"or"")..(FD~=""and(" "..FD)or""))
if cg>=pV then
local n=#d:GetChildren()
if n>0 then
w(string.rep(" ",cg+1).."... "..n.." children not listed")
end
return
end
local jT,cW={},{}
for _,ch in U(d:GetChildren())do
local au=ch.Name.."|"..ch.ClassName
if not jT[au]then
jT[au]={}
cW[#cW+1]=au
end
_a(jT[au],ch)
end
for _,au in U(cW)do
local g=jT[au]
jA(g[1],cg+1,pV,lz)
if#g>1 then
w(string.rep(" ",cg+1).."(+"..(#g-1).." more "..dg(g[1].Name).." ["..g[1].ClassName.."] like the one above)")
local gC=0
for i=2,#g do
if gC<3 and#g[i]:GetChildren()~=#g[1]:GetChildren()then
gC=gC+1
jA(g[i],cg+1,pV,lz)
end
end
end
end
end
local function gf(nU)
w("")
w("==== "..nU.." ====")
end
gf("PLACE")
w(_c("PlaceId=%s GameId=%s PlaceVersion=%s",_d(game.PlaceId),_d(game.GameId),_d(game.PlaceVersion)))
_j(function()
w("Event=".._d(aa.event and aa.event()).." Hard=".._d(aa.hard()).." InRun=".._d(aa.inRun()))
end)
local IS={
{"ReplicatedStorage",game:GetService("ReplicatedStorage"),14},
{"ReplicatedFirst",game:GetService("ReplicatedFirst"),10},
{"StarterPlayer",game:GetService("StarterPlayer"),8},
{"StarterGui",game:GetService("StarterGui"),9},
{"Lighting",game:GetService("Lighting"),4},
{"SoundService",game:GetService("SoundService"),5},
{"Teams",game:GetService("Teams"),2},
{"Chat",game:GetService("Chat"),3},
}
for _,r in U(IS)do
gf(r[1])
_j(jA,r[2],0,r[3],"")
end
gf("Workspace (characters of real players skipped)")
_j(function()
local ws=_v
for _,ch in U(ws:GetChildren())do
if not(ch:IsA(_Y)and cm:GetPlayerFromCharacter(ch))and not ch:IsA("Terrain")and not ch:IsA("Camera")then
_j(jA,ch,0,9,"Workspace")
end
end
end)
gf("Your PlayerGui (names scrubbed)")
_j(function()
local H7={Chat=true,BubbleChat=true,ExperienceChat=true,TouchGui=true,Freecam=true}
for _,g in U(af:WaitForChild("PlayerGui",2):GetChildren())do
if not H7[g.Name]then
_j(jA,g,0,12,"PlayerGui")
end
end
end)
gf("Your PlayerScripts (Roblox's PlayerModule skipped)")
_j(function()
for _,g in U(af:FindFirstChild("PlayerScripts"):GetChildren())do
if g.Name~="PlayerModule"and g.Name~="RbxCharacterSounds"and g.Name~="ChatScript"and g.Name~="BubbleChat"then
_j(jA,g,0,8,"PlayerScripts")
end
end
end)
if X.getnilinstances then
gf("Instances outside the game tree (nil-parented: often templates)")
_j(function()
local n=0
for _,d in U(X.getnilinstances())do
if _J(d)==_X and n<400 and not d:IsA("Player")and not d:IsA("PlayerGui")and not d:IsA("Backpack")and not xg(d)then
n=n+1
_j(jA,d,0,6,"nil")
end
end
end)
else
gf("nil instances: your executor has no getnilinstances")
end
gf("Game modules already loaded by the game (their data, read from cache, not re-run)")
local Eg=0
if X.getloadedmodules then
_j(function()
local Fl={}
local wu=0
local function JN(v,cg,bD)
wu=wu+1
if wu%1500==0 then
_S()
end
local FE=string.rep(" ",cg)
if _z(v)~=_V then
return
end
if Fl[v]then
w(FE.."(same table as before)")
return
end
Fl[v]=true
if cg>6 then
w(FE.."... deeper not listed")
return
end
local bU={}
_j(function()
for k in _f(v)do
bU[#bU+1]=k
if#bU>400 then
break
end
end
end)
_t(bU,function(a,b)
return _d(a)<_d(b)
end)
local cC=0
for _,k in U(bU)do
cC=cC+1
if cC>120 then
w(FE.."... "..(#bU-120).." more keys")
break
end
local K9,rq=_j(function()
return rawget(v,k)
end)
rq=K9 and rq or nil
local ks=dg(k)
jJ(bD.."."..ks,k)
local t=_J(rq)
if t==_V then
w(FE..ks.." = {")
JN(rq,cg+1,bD.."."..ks)
w(FE.."}")
elseif t==_Z or t=="number"or t=="boolean"or t=="EnumItem"or t=="Color3"or t=="Vector3"or t=="BrickColor"or t=="UDim2"or t=="NumberRange"or t=="CFrame"then
local vs=dg(rq)
jJ(bD.."."..ks,vs)
w(FE..ks.." = "..t..":"..vs)
elseif t==_X then
w(FE..ks.." = Instance:"..dg(rq:GetFullName()))
else
w(FE..ks.." = "..t)
end
end
end
local A9={CoreGui=true,CorePackages=true,RobloxReplicatedStorage=true}
for _,m7 in U(X.getloadedmodules())do
local dU=""
_j(function()
dU=m7:GetFullName()
end)
local aM=_i(dU,"^([^%.]+)")
if not A9[aM or""]and not _b(dU,"PlayerModule",1,true)and not _b(dU,"ChatScript",1,true)and not xg(m7)and bo<Du then
local Fu,mw=_j(require,m7)
Eg=Eg+1
w("")
w("-- module "..dg(dU).." returns "..(Fu and _J(mw)or"error"))
jJ("module "..dU,dU)
if Fu and _z(mw)==_V then
JN(mw,1,dg(m7.Name))
end
end
end
end)
else
w("Your executor has no getloadedmodules, so module data was not read (names are still in the trees above).")
end
gf("Remote events the game sent you this session (listen only)")
_j(function()
for _,l in U(aa.Reader.Report())do
w(dg(l))
end
w("-- last firings --")
for _,l in U(aa.Reader.log)do
w(dg(l))
end
end)
gf("Passengers right now (one per idle)")
_j(function()
local uQ={}
for _,m in U(ab.Core.passengers())do
local av=_d(m:GetAttribute(_4))
if not uQ[av]then
uQ[av]=true
_j(jA,m,0,4,"Passenger")
local h=m:FindFirstChildOfClass("Humanoid")
local an=h and h:FindFirstChildOfClass("Animator")
for _,tr in U(an and an:GetPlayingAnimationTracks()or{})do
w("  playing "..dg(tr.Name).." "..dg(tr.Animation and tr.Animation.AnimationId or"?"))
end
end
end
end)
local ff={}
for nm,b7 in _f(t4)do
ff[#ff+1]=nm.."  <-  "..b7
end
_t(ff)
local a0={
"Find the Anomaly Hub · game file explorer · "..os.date("%Y-%m-%d %H:%M"),
"Read only. Player names and IDs are replaced by <player>. Roblox core UI and this hub's windows are skipped.",
_c("Objects listed: %d · characters: %d · modules read: %d · known case names found: %d/%d · size %d KB%s",
aS,yZ,Eg,#ff,#fW,_p(bo/1024),bo>=Du and" (cut at the size limit)"or""),
"",
"==== KNOWN CASE NAMES FOUND IN GAME FILES ====",
}
for _,f in U(ff)do
a0[#a0+1]=f
end
a0[#a0+1]=""
a0[#a0+1]="==== WHERE ANOMALY-RELATED WORDS APPEAR (first 800) ===="
for _,h in U(eI)do
a0[#a0+1]=dg(h)
end
local ax=_h(a0,"\n").."\n".._h(aw,"\n")
local bD="FindTheAnomalyHub/gamefiles_"..os.date("%Y%m%d_%H%M%S")..".txt"
local dh=false
if X.writefile then
if X.makefolder and X.isfolder and not X.isfolder(_1)then
X.makefolder(_1)
end
dh=_j(X.writefile,bD,ax)
end
local vH=_h(a0,"\n")
ab.explore={parts={},at=0}
local ri=15000
local cY=_r(vH,1,ri)
_a(ab.explore.parts,cY)
local dQ=_r(vH,#cY+1).."\n".._h(aw,"\n")
while#dQ>0 do
local nF=ri
local nl=_b(_r(dQ,1,ri),"\n[^\n]*$")
if#dQ>ri and nl and nl>ri/2 then
nF=nl
end
_a(ab.explore.parts,_r(dQ,1,nF))
dQ=_r(dQ,nF+1)
end
local n=#ab.explore.parts
for i,GI in U(ab.explore.parts)do
ab.explore.parts[i]=_c("[game files part %d of %d]\n",i,n)..GI
end
local ej=false
if X.setclipboard then
ej=_j(X.setclipboard,ab.explore.parts[1])
ab.explore.at=ej and 1 or 0
end
ab.exploreSummary=_c("%d objects, %d characters, %d modules, %d/%d case names found",aS,yZ,Eg,#ff,#fW)
_j(ab.ShowReport,DD,1)
DD:Notify({Title="Game files explored",Duration=20,Content=ab.exploreSummary..".\n"..(ej and _c("Part 1 of %d (the summary) is copied: paste it to me. Then press 'Copy next part' for the rest if I ask.",n)or"Your executor can't copy to the clipboard.")..(dh and("\nAlso saved to workspace/"..bD)or"")})
bh:Add("learn","Explored game files: "..ab.exploreSummary)
end)
ab.exploring=false
if not ok then
_j(DD.Notify,DD,{Title="Explore game files",Content="Stopped: ".._d(ht),Duration=10})
end
end)
end
ao:CreateButton({
Name="Explore game files (to send me)",
Callback=function()
am:Notify({Title="Explore game files",Content="Reading the game's files. Read only, player names removed. Best done inside a wagon so passengers are included. Takes a few seconds.",Duration=6})
ab.Explore(am)
end,
})
local Ar={on=X.saved.wagonRec~=false,seen=_q({},{__mode="k"}),wag={},cur=nil}
ab.WagonRec=Ar
function Ar.Snap(AA)
local r=ab.Ledger and ab.Ledger.cur
if not r or r.closed or r.x then
return
end
for m,p in _f(r.ms)do
_j(ab.Box.Look,m,p)
end
_j(ab.Box.Parts,r)
_j(function()
local fp,g=aa.Reader.fp,aa.Reader.gc
for m,eC in _f(fp and fp.hits or{})do
if m.Parent then
ab.Box.Event("file match: "..m.Name.." -> "..eC)
end
end
for m,id in _f(g and g.hits or{})do
if m.Parent then
ab.Box.Event("code match: "..m.Name.." -> "..id)
end
end
if AA=="early"then
ab.Box.Event(_c("anomaly files loaded: %s, unique asset ids: %d, game code %s",fp and fp.sig~=""and fp.sig or"none",fp and fp.n or 0,(X.getgc and X.getupvalues)and"readable"or"not readable here"))
end
end)
end
function Ar.Note(cQ)
if ab.Box then
ab.Box.Event(cQ)
end
end
local nY,sS=nil,0
_a(aj,aF.Heartbeat:Connect(function(dt)
sS=sS+(dt or 0)
if sS>=1 then
sS=0
if Ar.on and ab.Core and not cJ.lobbyNow()then
_j(function()
local ps,cF=ab.Core.passengers(),0
for _,m in U(ps)do
if not Ar.seen[m]then
Ar.seen[m]=true
cF=cF+1
end
end
local ad=_g()
if cF>=3 then
Ar.cur={t0=ad,done={}}
end
local fO=Ar.cur
if fO and#ps>=3 then
if ad-fO.t0>=6 and not fO.done.a then
fO.done.a=true
Ar.Snap("early")
elseif ad-fO.t0>=18 and not fO.done.b then
fO.done.b=true
Ar.Snap("late")
end
end
if aa.elimAt and aa.elimAt~=nY then
nY=aa.elimAt
local ls=aa.lastShot
Ar.Note("HINT ANOMALY ELIMINATED"..(ls and ls.m and(" · your last shot: ".._d(ls.m.Name))or""))
end
end)
end
end
end))
ao:CreateToggle({
Name="Read the game's own anomaly code (listen only)",CurrentValue=X.saved.gameCode~=false,
Callback=function(on)
X.saved.gameCode=on
if aa.Reader and aa.Reader.gc then
aa.Reader.gc.on=on
end
_j(aa.SaveSettings)
end,
})
ao:CreateToggle({
Name="Record each wagon in the background (to send me later)",CurrentValue=Ar.on,
Callback=function(on)
Ar.on=on
X.saved.wagonRec=on
_j(aa.SaveSettings)
end,
})
ao:CreateToggle({
Name="Film real wagons for a realistic simulator",CurrentValue=X.saved.filmOn~=false,
Callback=function(on)
X.saved.filmOn=on
if ab.Film then
ab.Film.On=on
end
_j(aa.SaveSettings)
end,
})
ao:CreateButton({
Name="Copy real wagon films (one short copy, under 1,500 lines)",
Callback=function()
if ab.Film.packing then
return
end
ab.Film.packing=true
am:Notify({Title="Real wagon films",Duration=8,Content="Packing them small. This can take up to a minute on a phone, keep playing."})
_L(function()
local ok,ax,n,aG,b3=_j(ab.Film.Short,function()
_S()
end)
ab.Film.packing=nil
if not ok then
bh:Add("error","film: ".._d(ax))
am:Notify({Title="Real wagon films",Duration=10,Content="Packing failed: ".._d(ax)})
return
end
local ej=n>0 and X.setclipboard and _j(X.setclipboard,ax)
if n>0 then
_j(X.writefile,"FindTheAnomalyHub/film.txt",ax)
end
am:Notify({Title="Real wagon films",Duration=14,Content=n==0 and"Nothing filmed yet. Finish a wagon first."or _c("%s %d of %d wagons in %d lines, mistakes first. Copy all of it, from FTAFILM2 to FTAEND. Also in workspace/FindTheAnomalyHub/film.txt.",ej and"Copied."or"Your executor can't copy.",n,b3,aG)})
end)
end,
})
ao:CreateButton({
Name="Copy short report (send me this one)",
Callback=function()
local ax=ab.Box.Short()
local ej=X.setclipboard and _j(X.setclipboard,ax)
_j(function()
X.writefile("FindTheAnomalyHub/short.txt",ax)
end)
am:Notify({Title="Short report",Duration=8,Content=(ej and"Copied. "or"Your executor can't copy. ").._c("%d characters, mistakes first. Also in workspace/FindTheAnomalyHub/short.txt",#ax)})
end,
})
ao:CreateButton({
Name="Copy learning summary (long)",
Callback=function()
local ax=ab.Box.Summary()
local ej=X.setclipboard and _j(X.setclipboard,ax)
_j(function()
X.writefile("FindTheAnomalyHub/summary.txt",ax)
end)
am:Notify({Title="Learning summary",Duration=10,Content=(ej and"Copied. "or"Your executor can't copy to the clipboard. ").._c("%d characters. Also saved to workspace/FindTheAnomalyHub/summary.txt",#ax)})
end,
})
ao:CreateButton({
Name="Copy full wagon recordings (in the lobby)",
Callback=function()
local kO,jj=ab.Box.Files(),{}
for i=_e(1,#kO-39),#kO do
_j(function()
jj[#jj+1]=X.readfile(kO[i])
end)
end
if#jj==0 then
am:Notify({Title="Wagon recordings",Content="Nothing recorded yet. Play a few wagons with the recording on.",Duration=6})
return
end
local ax=_h(jj,"\n")
ab.explore={parts={},at=0}
local ri=15000
while#ax>0 do
local nF=ri
local nl=_b(_r(ax,1,ri),"\n[^\n]*$")
if#ax>ri and nl and nl>ri/2 then
nF=nl
end
_a(ab.explore.parts,_r(ax,1,nF))
ax=_r(ax,nF+1)
end
local n=#ab.explore.parts
for i,GI in U(ab.explore.parts)do
ab.explore.parts[i]=_c("[wagon recordings part %d of %d]\n",i,n)..GI
end
local ej=X.setclipboard and _j(X.setclipboard,ab.explore.parts[1])
ab.explore.at=ej and 1 or 0
_j(ab.ShowReport,am,1)
am:Notify({Title="Wagon recordings",Duration=12,Content=_c("%d parts. %s Use 'Show game files report (next part)' for the rest.%s",n,ej and"Part 1 is copied."or"","\nAll of it is in workspace/"..ab.Box.dir)})
end,
})
ao:CreateButton({
Name="Show game files report (next part)",
Callback=function()
local e=ab.explore
if not e or#e.parts==0 then
am:Notify({Title="Game files",Content="Press 'Explore game files' first.",Duration=5})
return
end
ab.ShowReport(am,e.at%#e.parts+1)
end,
})
ao:CreateButton({
Name="Copy all training data (to send)",
Callback=function()
ai.Rec.Share(am)
end,
})
ao:CreateButton({
Name="Use my other hub's trained data",
Callback=function()
local ok,G2=aa.Tok:ImportOther()
am:Notify({Title=ok and"Trained data loaded"or"Trained data",Content=G2,Duration=9})
if ok then
bh:Add("learn",G2)
end
end,
})
_H(4,function()
local ok,G2=aa.Tok:ImportOther()
if ok then
bh:Add("learn",G2)
_j(am.Notify,am,{Title="Trained data loaded",Content=G2,Duration=7})
end
end)
ao:CreateToggle({
Name="Research log (writes each wagon to a file)",CurrentValue=X.saved.tokResearch==true,
Callback=function(on)
aa.Tok.Research=on
end,
})
ao:CreateButton({
Name="What it has learned",
Callback=function()
local jh=aa.Tok:Summary()
local aV={}
for ah,az in _f(eg.cases)do
local ts={}
for k,v in _f(az.t)do
if v/az.n>=.25 and cM[k]then
_a(ts,{k=cM[k].label,v=v})
end
end
_t(ts,function(a,b)
return a.v>b.v
end)
local h5={}
for i=1,_l(3,#ts)do
h5[i]=ts[i].k
end
_a(aV,_c("%s (%dx): %s",ah,_p(az.n+.5),_h(h5,", ")))
end
_t(aV)
jh=jh.."\n"..(#aV>0 and("How real anomalies looked, by the game's own names:\n".._h(aV,"\n"))or"No anomaly named by the game yet: names come from the encyclopedia until it has seen some.")
for cQ in _F(jh,"[^\n]+")do
bh:Add("learn",cQ)
end
am:Notify({Title="What it has learned",Content=jh,Duration=10})
end,
})
e1=function()
BG:Set({Title="Learned from play",Content=ai:Summary()})
end
ao:CreateToggle({
Name="Learn from my games",CurrentValue=true,
Callback=function(on)
ai.Enabled=on
end,
})
ao:CreateToggle({
Name="Tune tells to this game's passengers",CurrentValue=true,
Callback=function(on)
dM.enabled=on
end,
})
ao:CreateToggle({
Name="Auto-save the brain to a file",CurrentValue=true,
Callback=function(on)
ai.AutoSave=on
end,
})
ao:CreateButton({
Name="Save brain now",
Callback=function()
local ok=ai:Save(true)
if not ok then
print("[Find the Anomaly Hub] Brain code (paste it back after rejoining):\n"..qW.Export())
end
am:Notify({Title=ok and"Brain saved"or"Saved to output instead",Content=ok and("Saved to "..ai.file)or"This executor can't write files. The brain code is in the Output/console (F9)."})
end,
})
ao:CreateButton({
Name="Show what tuning changed",
Callback=function()
local s,f=ai:LearnedWords()
am:Notify({Title="Tuned to this game",Content=dM:Report(5).."\nWin words: "..(#s>0 and _h(s,", ")or"-").."\nLose words: "..(#f>0 and _h(f,", ")or"-"),Duration=8})
end,
})
ao:CreateButton({
Name="Forget play tuning (keep the model)",
Callback=function()
dM.q,dM.n={},{}
ai.words={}
for k in _f(ai.stats)do
ai.stats[k]=0
end
ai.dirty=true
e1()
am:Notify({Title="Play tuning cleared",Content="Tells are back to their encyclopedia strength."})
end,
})
local AA=aJ("BillboardGui",{
Name="FTAHub_SuspectTag",Size=_w(260,58),StudsOffset=_x(0,2.8,0),
AlwaysOnTop=true,Enabled=false,ResetOnSpawn=false,Parent=am.Gui.Parent,
})
local hK=aJ("BillboardGui",{
Name="FTAHub_Pointer",Size=_w(190,22),StudsOffset=_x(0,1.1,0),
AlwaysOnTop=true,Enabled=false,ResetOnSpawn=false,Parent=am.Gui.Parent,
})
local l9=aJ("TextLabel",{
Size=_O(1,1),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=13,
TextStrokeTransparency=.2,TextColor3=fi[2],Text="",Parent=hK,
})
as.ignore={AA,hK}
local uG=aJ("Frame",{
Size=_O(1,1),Theme={BackgroundColor3="Topbar"},BackgroundTransparency=.1,Parent=AA,
},{cG(8),GO(4,8,4,12)})
local A1=aJ("Frame",{
Size=_y(0,4,1,0),Position=_w(-8,0),BorderSizePixel=0,
BackgroundColor3=fi[1],Parent=uG,
},{cG(2)})
local A2=bE({
Size=_O(1,1),Text="",TextSize=12,Weight="Bold",TextWrapped=true,
TextXAlignment=Enum.TextXAlignment.Center,Parent=uG,
})
ab.TagUI={tag=AA,strip=A1,label=A2}
local function oc(cj)
if not cj then
return"-"
end
local bL={}
for k,v in _f(cj.ev)do
if v>.5 and bI[k]then
_a(bL,bI[k].name)
end
end
if cj.dark then
_a(bL,"lights low")
end
if cj.category then
_a(bL,"scanner: "..a9[cj.category])
end
local fT={}
for tO in _f(cj.families)do
_a(fT,tO)
end
if#fT>0 then
_a(bL,"hint: ".._h(fT,"/"))
end
return#bL>0 and _h(bL," · ")or"normal wagon"
end
local function jC(gz)
if not ab.Enabled then
AA.Enabled=false
hK.Enabled=false
kX:Set({Title="Engine is off",Content="Turn on the engine, then walk into a wagon."})
return
end
local ay={}
for i=1,_l(4,#ab.Top)do
local e=ab.Top[i]
_a(ay,eG[e.tier or 0].." "..e.name.." "..sY(e.p))
end
local Cy=_c("\nWagon: %s\nTop: %s · not found yet %s\nScanned %d subjects in %.1f ms",
oc(ab.ctx),#ay>0 and _h(ay,", ")or"-",sY(ab.PNone),ab.Count,ab.TickMs)
local c8=ab.Lead
local d4=ab.Status
if c8 then
local zi=ab:TellList(c8,3)
local Mv=aa.marks[c8.key]
local qB=c8.case and qA(c8.case)or(Mv and("Not named yet: "..Mv.label))or(c8.case2 and("Not sure which anomaly yet (maybe "..c8.case2.name..")")or"Unknown case")
if c8.case and c8.case2 and d4<3 then
qB=qB.."\nOr: "..qA(c8.case2)
end
kX:Set({
Title=eG[d4].." "..lG[d4]..": "..c8.name.."  ("..sY(c8.p)..")",
Content="Likely: "..qB
.."\nClue: "..(c8.case and c8.case.clue or"-")
.."\nTells: "..zi..Cy,
})
local tS=c8.tier>=2 and ab:Culprit(c8)or nil
if ab.ShowPointer and tS and tS.Parent and c8.bestTell then
hK.Adornee=tS
l9.Text="▼ "..c8.bestTell.label
l9.TextColor3=fi[c8.tier]
hK.Enabled=true
else
hK.Enabled=false
end
else
hK.Enabled=false
local Hp=ab.ctx and ab.ctx.vanished>0 and"\nSomething vanished while you looked away: think Shuffle (Case 53)."or""
local cK=ab:NextSteps()
if#cK>0 then
Hp=Hp.."\nTry:\n• ".._h(cK,"\n• ",1,_l(#cK,3))
end
kX:Set({
Title=eG[0].." No Tell yet",
Content="Some anomalies only show over time, in the dark, or in the window reflection. Keep looking around."..Hp..Cy,
})
end
if gz and ab.NotifyNew then
am:Notify({Title="🔴 Anomaly confirmed: "..gz.name,Content=gz.case and qA(gz.case)or"Unknown case",Duration=4})
end
end
local eT=am:CreateTab("Logbook")
eT:CreateLabel("Every wagon is logged. When the game tells you an answer was right or wrong, the engine studies the wagon: where it was wrong, what the real anomaly looked like, and which tells raised false alarms.")
local Er=eT:CreateParagraph({Title="Recent wagons",Content=aY:Recent(8)})
local ve=eT:CreateParagraph({Title="Mistakes studied",Content=aY:Mistakes(5)})
local uL=eT:CreateParagraph({Title="False alarms (silencer)",Content=bm:Report(8)})
local C5=eT:CreateParagraph({Title="Learning from your answers",Content=bN.last})
local function iT()
local s=aY:Stats()
Er:Set({Title=_c("Recent wagons · %d right, %d wrong, %d unknown",s.right,s.wrong,s.unknown),Content=aY:Recent(8)})
ve:Set({Title="Mistakes studied ("..#aY.mistakes..")",Content=aY:Mistakes(5)})
uL:Set({Title="False alarms (silencer)",Content=bm:Report(8)})
C5:Set({Title="Learning from your answers",Content=bN.last..(bN.pending and("\nWaiting for the game's verdict on ".._d(bN.pending.snap.name).."…")or"")})
end
eT:CreateSection("Send your games to improve the hub")
eT:CreateButton({
Name="Copy training data (to send)",
Callback=function()
ai.Rec.Share(am)
end,
})
eT:CreateSection("Careful auto-learning")
eT:CreateToggle({
Name="Learn from my answers automatically",CurrentValue=true,
Callback=function(on)
bN.Enabled=on
end,
})
eT:CreateLabel("It only learns when you pick someone and the game clearly says right or wrong within 4 seconds. These labels count half as much as yours, and you can undo the last one.")
eT:CreateSlider({
Name="Auto-label weight",Range={10,100},Increment=5,Suffix="%",CurrentValue=50,
Callback=function(v)
bN.Weight=v/100
end,
})
eT:CreateButton({
Name="Undo the last automatic label",
Callback=function()
local ok=bN:Undo()
am:Notify({Title=ok and"Undone"or"Nothing to undo",Content=ok and"The model is back to how it was before that label."or"No automatic label to undo."})
iT()
b8()
end,
})
eT:CreateToggle({
Name="Silence tells that keep raising false alarms",CurrentValue=true,
Callback=function(on)
bm.enabled=on
end,
})
eT:CreateLabel("The silencer needs at least 4 false alarms in the same situation. It never turns a tell down below 30% (60% for body-structure tells), and old evidence fades so a tell can recover.")
eT:CreateButton({
Name="Reset the silencer",
Callback=function()
bm.stats={}
bm.seen={}
iT()
end,
})
eT:CreateButton({
Name="Clear the logbook",
Callback=function()
aY.wagons,aY.mistakes,aY.current={},{},nil
iT()
end,
})
local sj=am:CreateTab("World Sensors")
sj:CreateLabel("What the engine reads from the world besides the passengers: event title cards, darkness, colour tints, the scanner, Conductor Radio hints, reflections, objects and sounds.")
local rm=sj:CreateParagraph({Title="World",Content="Turn on the engine."})
local function pI()
if not ab.Enabled or not ab.ctx then
rm:Set({Title="World",Content="Turn on the engine."})
return
end
local cj=ab.ctx
local Lw={}
for _,ev in U(lM)do
local v=cj.ev[ev.key]or 0
if v>.05 then
_a(Lw,_c("%s %s",ev.name,sY(v)))
end
end
local Gz=#lH:Playing()
local po=0
for _ in _f(dC.twinOf)do
po=po+1
end
local ta=0
for _ in _f(dC.missing)do
ta=ta+1
end
rm:Set({
Title="World · event: "..ab.EventName(cj.key),
Content=_c(
"Events: %s\nLight: %.2f (normal %.2f) · %s · tint: %s · camera upside down: %s\nScanner: %s · hints: %s · wagon number: %s\nReflections: %d planes, %d pairs, %d missing, %d viewport figures\nObjects tracked: %d · windows: %d · vanished recently: %d\nSounds playing: %d · freeze %s · crowd motion %s",
#Lw>0 and _h(Lw,", ")or"none",
wq.level,wq.baseline or 0,wq.dark and"DARK"or"lit",_d(wq.tint or"none"),wq.upsideDown and"yes"or"no",
cj.category and a9[cj.category]or"-",oc({ev={},dark=false,families=cj.families}),
_d(as.wagonNumber or"-"),
#dC.planes,po,ta,dC.viewport,
#dO.list,#dO.windows,#dO.vanished,
Gz,sY(cj.freeze),sY(cj.crowd)),
})
end
aa.Light={want={},base=nil,wrote={}}
do
local L=aa.Light
local Dm={"Brightness","ClockTime","FogEnd","GlobalShadows","Ambient","OutdoorAmbient"}
function L:Target()
local dU,FO,pS=false,false,false
for _,m in _f(self.want)do
dU=dU or m=="full"
FO=FO or m=="soft"
pS=pS or m=="noShadow"
end
local aW=self.base or{}
if dU then
return{Brightness=2,ClockTime=14,FogEnd=1e5,GlobalShadows=false,Ambient=_E(178,178,178),OutdoorAmbient=_E(178,178,178)}
end
local t={}
if FO then
t.Ambient,t.OutdoorAmbient=_E(120,120,130),_E(120,120,130)
t.Brightness=_e(_s(aW.Brightness)or 1,1.5)
end
if pS then
t.GlobalShadows=false
end
return t
end
function L:Apply()
if not self.base then
self.base={}
for _,k in U(Dm)do
_j(function()
self.base[k]=eZ[k]
end)
end
end
for _,k in U(Dm)do
_j(function()
if self.wrote[k]~=nil and eZ[k]~=self.wrote[k]then
self.base[k]=eZ[k]
self.wrote[k]=nil
end
end)
end
local sF=self:Target()
for _,k in U(Dm)do
local v=sF[k]
if v~=nil then
if _j(function()
if eZ[k]~=v then
eZ[k]=v
end
end)then
self.wrote[k]=v
end
elseif self.wrote[k]~=nil then
local kL,oH=self.wrote[k],self.base[k]
self.wrote[k]=nil
if oH~=nil then
_j(function()
if eZ[k]==kL then
eZ[k]=oH
end
end)
end
end
end
if next(self.wrote)==nil then
self.base=nil
end
end
function L:Set(Bp,gK)
if self.want[Bp]==gK then
return
end
self.want[Bp]=gK
self:Apply()
end
function L:Active()
return next(self.wrote)~=nil
end
function L:Restore()
self.want={}
self:Apply()
end
end
;(function()
local je=am:CreateTab("Visuals")
je:CreateSection("NPC Vision")
je:CreateToggle({
Name="Outline passengers",CurrentValue=true,
Callback=function(on)
cN.Enabled=on
cN:Update()
end,
})
je:CreateToggle({
Name="Outline suspicious objects and windows",CurrentValue=true,
Callback=function(on)
cN.Objects=on
end,
})
je:CreateLabel("Passengers are outlined in white. With the engine on, the colour shows how sure it is: yellow, orange, red. The colours can't be changed. Coloured outlines come first, then the nearest passengers, 30 in total (Roblox's limit).")
je:CreateSection("Lighting")
je:CreateToggle({
Name="Fullbright",CurrentValue=false,
Callback=function(on)
aa.Light:Set("fullbright",on and"full"or nil)
end,
})
je:CreateLabel("Fullbright can hide Lights Out cases (Afterglow, Night Eyes, Night Stand). The engine notices darkness from the light level, so with fullbright on it may not know the lights went out.")
end)()
;(function()
local wj=am:CreateTab("Anomaly Index")
wj:CreateLabel("All 69 cases: Distorted Limb 19 · Illogical Motion 12 · Supernatural 28 · Event 10. Case 44 is Extra Hand and Case 49 is Out of Body. Each case lists the tells the engine looks for.")
for _,db in U({"DL","IM","SN","EV","?"})do
wj:CreateSection(a9[db])
for _,c in U(fW)do
if c.cat==db then
local id=_z(c.id)=="number"and _c("%02d",c.id)or _d(c.id)
local h5={}
for _,tk in U(c.tells)do
_a(h5,cM[tk].label)
end
local ev=c.event and bI[c.event]and(" · event: "..bI[c.event].name)or""
wj:CreateLabel(_c("<b>%s · %s</b>  %s\n<i>Tells: %s%s</i>",id,c.name,c.clue,#h5>0 and _h(h5,", ")or"-",ev))
end
end
end
wj:CreateSection("Events (17)")
for _,ev in U(lM)do
local i7=ev.undetectable and"can't be spotted from the screen"or("title card: ".._h(ev.words," / "))
wj:CreateLabel(_c("<b>%s</b>  %s",ev.name,i7))
end
end)()
local e8=am:CreateTab("Themes")
local sW={}
local oR={on=false,speed=.15}
local function jF()
for au,p in _f(sW)do
p:Set(T[au],true)
end
end
e8:CreateSection("Presets")
for _,m3 in U(aT.Presets)do
e8:CreateButton({
Name=m3.Name,
Swatches={m3.Text,m3.Accent,m3.Element},
Callback=function()
aT:SetPreset(m3.Name)
jF()
am:Notify({Title="Theme applied",Content=m3.Name,Duration=2})
end,
})
end
e8:CreateSection("Appearance")
e8:CreateSlider({
Name="Window transparency",Range={0,85},Increment=1,Suffix="%",CurrentValue=0,
Callback=function(v)
aT.Transparency=v/100
aT:ApplyTheme()
end,
})
e8:CreateSlider({
Name="UI scale",Range={60,140},Increment=5,Suffix="%",CurrentValue=100,
Callback=function(v)
am:SetScale(v/100)
end,
})
e8:CreateSlider({
Name="Corner rounding",Range={0,200},Increment=10,Suffix="%",CurrentValue=100,
Callback=function(v)
aT.Rounding=v/100
aT:ApplyTheme()
end,
})
e8:CreateDropdown({
Name="Font",Options=aT.FontOrder,CurrentOption="Gotham",
Callback=function(ah)
aT.FontFamily=ah
aT:ApplyTheme()
end,
})
e8:CreateToggle({
Name="Rainbow accent",CurrentValue=false,
Callback=function(on)
oR.on=on
if not on then
T.Accent=sW.Accent.Color
aT:ApplyTheme()
end
end,
})
e8:CreateSlider({
Name="Rainbow speed",Range={1,10},Increment=1,CurrentValue=3,
Callback=function(v)
oR.speed=v*.05
end,
})
e8:CreateSection("Custom colours")
local gS={
{"Accent","Accent"},{"Background","Background"},{"Topbar","Top bar"},{"Sidebar","Sidebar"},
{"Element","Elements"},{"Stroke","Borders"},{"Text","Text"},{"SubText","Secondary text"},
}
for _,pD in U(gS)do
local au=pD[1]
sW[au]=e8:CreateColorPicker({
Name=pD[2],Color=T[au],
Callback=function(c)
T[au]=c
aT:ApplyTheme()
end,
})
end
e8:CreateSection("Share")
e8:CreateButton({
Name="Export theme code to output",
Callback=function()
local Js={}
for _,pD in U(gS)do
_a(Js,T[pD[1]]:ToHex())
end
local db=_c("FTT1|%s|%.2f|%.2f|%s",_h(Js,","),aT.Transparency,aT.Rounding,aT.FontFamily)
print("[Find the Anomaly Hub] Theme code:\n"..db)
am:Notify({Title="Theme exported",Content="Open the Output/console (F9) to copy it."})
end,
})
e8:CreateInput({
Name="Import theme code",PlaceholderText="Paste FTT1|...",RemoveTextAfterFocusLost=true,
Callback=function(ax)
if ax==""then
return
end
local p=_D(ax,"|")
local Js=p[2]and _D(p[2],",")or{}
if p[1]~="FTT1"or#Js~=#gS then
am:Notify({Title="Import failed",Content="That isn't a valid theme code."})
return
end
for i,pD in U(gS)do
local ok,c=_j(Color3.fromHex,Js[i])
if ok then
T[pD[1]]=c
end
end
aT.Transparency=_s(p[3])or 0
aT.Rounding=_s(p[4])or 1
aT.FontFamily=gQ[p[5]or""]and p[5]or"Gotham"
aT:ApplyTheme()
jF()
am:Notify({Title="Theme imported",Content="Applied."})
end,
})
e8:CreateButton({
Name="Reset to default theme",
Callback=function()
aT.Transparency=0
aT.Rounding=1
aT.FontFamily="Gotham"
aT:SetPreset("Anomaly")
jF()
am:Notify({Title="Theme reset",Content="Colours are back to default. Slider positions stay where they are.",Duration=3})
end,
})
;(function()
local fJ=am:CreateTab("Settings")
fJ:CreateSection("What's new")
fJ:CreateParagraph({Title=d0[1][1],Content=d0[1][2].."\nThe full changelog is in the Extras tab."})
fJ:CreateSection("Interface")
fJ:CreateKeybind({
Name="Show / hide hub",CurrentKeybind="RightShift",
ChangedCallback=function(yD)
am:SetToggleKey(Enum.KeyCode[yD])
am:Notify({Title="Keybind updated",Content="Press "..yD.." to show or hide the hub."})
end,
})
fJ:CreateInput({
Name="Test notification",PlaceholderText="Type a message",RemoveTextAfterFocusLost=true,
Callback=function(ax)
if ax~=""then
am:Notify({Title="Your message",Content=ax})
end
end,
})
fJ:CreateButton({
Name="Rejoin server",
Callback=function()
local ok=_j(function()
bS:Teleport(game.PlaceId,af)
end)
if not ok then
am:Notify({Title="Rejoin failed",Content="Teleporting doesn't work in Studio."})
end
end,
})
fJ:CreateButton({Name="Close hub",Callback=function()am:Destroy()end})
fJ:CreateSection("About")
fJ:CreateParagraph({
Title="Find the Anomaly Hub "..d0[1][1],
Content="Drag the top bar or the side bar (mouse or finger) to move the window. Press – to fold it into a small circle with a red dot: tap the circle to open it, drag it to move it. RightShift shows or hides it. Where you leave them is remembered.",
})
end)()
local c7={
Enabled=true,Compact=false,where="lobby",evidence=0,run=nil,lastRun=nil,
mode=nil,endless=false,modeAt=-100,coins=nil,lives=nil,maxLives=nil,timer=nil,timerAt=-100,
popupCoins=0,tipIndex=1,tipAt=0,heartIcons={},numbers=_q({},{__mode="k"}),timerObj=nil,
MODES={
{key="endlessNightmare",name="Endless Nightmare",words={"ENDLESS NIGHTMARE"},lives=1,
notes="One life · no scanner · no stations · no revives · ×2 coins · a Curse Card every 10 wagons",
tips={"One life: only pick when the outline is orange or red.","Curse Cards pay more but you have one life: decline if unsure.","No scanner here: count limbs and check the reflection yourself."}},
{key="endless",name="Endless",words={},notes="Endless: the wagons keep coming",tips={"Endless: only pick on orange or red, the run only ends when you fail."}},
{key="endlessNormal",name="Endless Normal",words={"ENDLESS NORMAL"},
notes="Stations sell a Lucky Coin, Conductor Radio and Revive Ticket · 60 coins per wagon after wagon 20",
tips={"At stations, a Lucky Coin forgives your next wrong pick.","A Conductor Radio gives a hint about the wagon's anomaly.","Encounters get harder over time: slow down after wagon 20."}},
{key="nightmare",name="Nightmare",words={"NIGHTMARE"},wagons=20,
notes="20 wagons · shorter timers · longer darkness · rarer, harder events · no Run Cards",
tips={"Long darkness: look for glowing eyes and anyone still lit.","Timers are short: trust orange/red, check the reflection only if unsure.","Every anomaly shows at least one sign before the timer ends."}},
{key="hard",name="Hard",words={"HARD"},wagons=15,
notes="15 wagons · 500 coins on completion · the Night Shift title",
tips={"15 wagons: protect your hearts, don't guess on yellow.","Use Run Cards like Extra Time on hard wagons."}},
{key="normal",name="Normal",words={"NORMAL"},wagons=10,
notes="10 wagons · finishing it unlocks the other difficulties and Endless",
tips={"Compare passengers with each other: one detail differs.","Wrong picks cost a heart: wait for orange or red."}},
{key="tutorial",name="Tutorial",words={"TUTORIAL"},wagons=4,
notes="4 guided wagons: Extra Hand, Owl Neck, Night Eyes, No Reflection · 100 coins",
tips={"Count the hands, watch the heads, check the dark and the window."}},
},
GENERAL_TIPS={
"Q = Anomaly Scanner · F = Ping · C = Crouch · right mouse = zoom",
"Breathing and small fidgets are normal: anomalies break a rule.",
"Look away and back: some anomalies move only when unwatched.",
"Flashlight event: check every limb. One that turns invisible is the anomaly.",
"Crossed legs? Watch which leg is on top. If it switches, that's Leg Swap.",
"Check the window reflection: it can show what the passenger hides.",
"Listen: some anomalies make a sound only they make.",
},
LOBBY_TIPS={
"Upgrades: Lucky Shot (1%/level to dodge a wrong pick) and Sharpshooter (+2 coins per find).",
"Coin Finder adds 8% coins per level when a run ends.",
"Claim daily rewards and check daily and weekly quests.",
"Finish Normal to unlock Hard, Nightmare and Endless.",
"Codes are redeemed in the lobby (UPDATE1 is a known one).",
},
LOBBY_WORDS={"PLAY","SHOP","UPGRADES","QUESTS","PARTY","LOBBY","DAILY","TITLES","INDEX","START"},
}
c7.Gui=aJ("ScreenGui",{Name="FTAHub_HUD",ResetOnSpawn=false,IgnoreGuiInset=false,DisplayOrder=99,Parent=am.Gui.Parent})
c7.Frame=aJ("Frame",{
Name="Panel",Size=_w(240,30),Position=_w(14,74),AutomaticSize=Enum.AutomaticSize.Y,
BackgroundColor3=T.Background,BackgroundTransparency=.12,BorderSizePixel=0,Active=true,Parent=c7.Gui,
})
aJ("UICorner",{CornerRadius=UDim.new(0,8),Parent=c7.Frame})
c7.Stroke=aJ("UIStroke",{Color=T.Accent,Thickness=1,Transparency=.3,Parent=c7.Frame})
aJ("UIPadding",{PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8),PaddingTop=UDim.new(0,4),PaddingBottom=UDim.new(0,6),Parent=c7.Frame})
aJ("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,2),Parent=c7.Frame})
c7.Title=aJ("TextLabel",{
Name="Title",LayoutOrder=1,Size=_y(1,0,0,15),BackgroundTransparency=1,Font=Enum.Font.GothamBold,
TextSize=11,TextColor3=T.Accent,TextXAlignment=Enum.TextXAlignment.Left,Text="FIND THE ANOMALY HUB",Parent=c7.Frame,
})
c7.Body=aJ("TextLabel",{
Name="Body",LayoutOrder=2,Size=_y(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
Font=Enum.Font.Gotham,TextSize=11,TextColor3=T.Text,TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,RichText=true,Text="",Parent=c7.Frame,
})
_a(as.ignore,c7.Gui)
gh({c7.Frame,c7.Title,c7.Body},c7.Frame,{keep=50})
c7.ClampOnScreen=function()
c7.Frame.Position=aT.ClampOnScreen(c7.Frame,c7.Frame.Position,50)
end
;(function()
local function gu(aP)
if(aP:IsA("ImageLabel")or aP:IsA("ImageButton"))then
local n=_m(aP.Name)
if _b(n,"heart",1,true)or _b(n,"life",1,true)then
c7.heartIcons[aP]=true
end
end
end
for _,d in U(fZ:GetDescendants())do
gu(d)
end
_a(aj,fZ.DescendantAdded:Connect(gu))
_a(aj,fZ.DescendantRemoving:Connect(function(aP)
c7.heartIcons[aP]=nil
end))
end)()
function c7.num(jh)
if not jh then
return nil
end
local aA=_o(jh,",","")
return _s(aA)
end
function c7:ModeInfo()
for _,m in U(self.MODES)do
if m.key==self.mode then
return m
end
end
return nil
end
function c7:Scan()
local ad=_g()
local f5,FS,jN,x7=0,nil,nil,nil
local fB,ds=nil,false
for e5 in _f(as.set)do
if e5.Parent and not(as.hubGui and e5:IsDescendantOf(as.hubGui))and not as:Ignored(e5)then
local oC=e5.Text
if oC~=""and#oC<=60 and qj(e5)then
local t=pj(oC)
local g6=#t<=28 or _b(t,"MODE",1,true)or _b(t,"DIFFICULTY",1,true)
if g6 then
if _b(t,"ENDLESS",1,true)then
ds=true
end
for _,m in U(self.MODES)do
for _,w in U(m.words)do
local i=_b(t,w,1,true)
if i and not fB then
local eS=i==1 or not _b(_r(t,i-1,i-1),"%a")
local mI=_r(t,i+#w,i+#w)
if eS and(mI==""or not _b(mI,"%a"))and not _b(t,"PASSENGER",1,true)then
fB=m.key
end
end
end
end
end
local c=_i(t,"COINS?%s*[:x]?%s*([%d,]+)")or _i(t,"([%d,]+)%s*COINS?")
if not c then
local nm=_m(e5.Name.." "..(e5.Parent and e5.Parent.Name or""))
if(_b(nm,"coin",1,true)or _b(nm,"cash",1,true))and _i(t,"^[%d,]+$")then
c=t
end
end
if c and c7.num(c)then
FS=c7.num(c)
end
local GK=_i(t,"^%+%s*(%d+)$")
if GK and not self.numbers[e5]then
self.popupCoins=self.popupCoins+(_s(GK)or 0)
end
local h=_i(t,"HEARTS?%D-(%d+)")or _i(t,"LIVES?%D-(%d+)")or _i(t,"(%d+)%s*LIVES?")
if h then
jN=_s(h)
end
local mm,ss=_i(t,"^(%d+):(%d%d)$")
if mm then
x7=_s(mm)*60+_s(ss)
elseif _i(t,"^%d%d?$")then
local v=_s(t)
local az=self.numbers[e5]
if az and v~=az.v then
local My=ad-az.t
if v==az.v-1 and My>.5 and My<1.8 then
az.down=az.down+1
else
az.down=0
end
az.v,az.t=v,ad
elseif not az then
self.numbers[e5]={v=v,t=ad,down=0}
az=self.numbers[e5]
end
if az.down>=2 then
self.timerObj=e5
end
if self.timerObj==e5 then
x7=v
end
end
if GK then
self.numbers[e5]=self.numbers[e5]or{v=-1,t=ad,down=0}
end
for _,w in U(self.LOBBY_WORDS)do
if t==w then
f5=f5+1
end
end
end
end
end
if not jN then
local yE=0
for Ih in _f(self.heartIcons)do
if Ih.Parent and Ih.Visible and Ih.ImageTransparency<.8 and qj(Ih)then
yE=yE+1
end
end
if yE>0 then
jN=yE
end
end
if not aa.inRun()and cJ.lobbyNow()then
self.runEndless=nil
end
for _,k in U({"Endless","EndlessOn","IsEndless","EndlessMode"})do
if aa.attr(k)==true then
ds=true
end
end
for _,k in U({"Mode","GameMode","RunMode"})do
local v=aa.attr(k)
if _z(v)==_Z and _b(_m(v),"endless",1,true)then
ds=true
end
end
if ds and aa.inRun()then
self.runEndless=true
end
ds=ds or self.runEndless==true
local gC=aa.attr("Difficulty")
if _z(gC)==_Z and gC~=""then
local d=_m(gC)
fB=(_b(d,"endless")and(_b(d,"nightmare")and"endlessNightmare"or"endless"))
or(_b(d,"nightmare")and"nightmare")or(_b(d,"hard")and"hard")or(_b(d,"tutorial")and"tutorial")or"normal"
self.modeName=(ds and not _b(d,"endless"))and("Endless "..gC)or gC
end
if fB then
if ds and fB=="nightmare"then
fB="endlessNightmare"
elseif ds and fB=="normal"then
fB="endlessNormal"
end
self.mode,self.modeAt=fB,ad
end
self.coins=FS or self.coins
if jN then
self.lives=jN
self.maxLives=_e(self.maxLives or 0,jN)
end
if x7 then
self.timer,self.timerAt=x7,ad
end
return f5
end
function c7:Where(f5)
local ad=_g()
local p8=aa.attr("InRun")
if p8~=nil then
self.knowsRun=true
end
if self.knowsRun then
self.outAt=p8~=true and(self.outAt or ad)or nil
local kL=self.where
if p8==true then
self.where,self.evidence="train",6
elseif ad-self.outAt>6 then
self.where,self.evidence="lobby",-6
self.lobbyCoins=self.coins or self.lobbyCoins
end
if kL~=self.where then
if self.where=="train"then
self:StartRun()
else
self:EndRun("back in the lobby")
end
end
return
end
local e4=#(ab.Group or{})
local nG=ad-self.timerAt<3
local bK=0
if e4>=3 then
bK=(nG or as.wagonNumber)and 2 or 1
elseif nG then
bK=1
end
if f5>=2 then
bK=bK-2
elseif e4==0 and not nG then
bK=bK-1
end
self.evidence=_B(self.evidence+bK,-6,6)
local kL=self.where
if self.evidence>=3 then
self.where="train"
elseif self.evidence<=-4 then
self.where="lobby"
end
if self.where=="lobby"and self.coins then
self.lobbyCoins=self.coins
end
if kL~=self.where then
if self.where=="train"then
self:StartRun()
else
self:EndRun("back in the lobby")
end
end
end
aa.Result={shots={},dead={},TIPS="HeadTurn|Owl Neck|Heads only turn so far.|Teleport|Seat Thief|Remember who sat where.|Smile|The Grin|Study every face.|Hover|Levitator|Look under them.|LongArm|Long Reach|One arm is longer than it should be.|Whisper|The Murmur|Stand still. Listen.|Pale|Cold Skin|Someone looks lifeless.|NoReflection|No Reflection|Check the windows.|PhoneFace|Caller ID|Peek at their screens.|UpsideCall|Wrong Way Up|How are the phones held?|EndlessSip|Bottomless Cup|That sip is taking too long.|LongNeck|The Stretcher|Mind the gap between collar and head.|NoShrink|Endless Lunch|Does the food ever shrink?|PoleWrap|Boneless Grip|Look at the hands on the poles.|NoWatch|Phantom Watch|Check their wrists.|HandsStretch|Long Grief|Trace the hands back to the head.|DeepBag|Bottomless Bag|How deep does that hand go?|ArmsThrough|Through and Through|Where do the folded hands end up?|PageTurn|Self-Reading Paper|Who's turning the pages?|NameNotebook|Familiar Handwriting|Read what they're writing.|Translucent|See-Through|Look through the passengers.|PenSpin|Click Click Click|Get close to the pens. Listen.|Folded|Folded Man|Where are their legs?|FloatBook|Weightless Read|What's holding that book up?|BreathingBag|Breathing Luggage|Keep an eye on the bags.|CeilingBend|Look Up|Heads shouldn't bend back that far.|BalloonHead|Balloon Head|Watch the heads. One swells.|SleepDrop|Dead Asleep|Look closer at the sleepers.|HeadphoneScream|Bad Playlist|Lean in to the headphones.|UprightReflection|Straight Reflection|Compare sleepers to their reflections.|BackFace|Back of the Head|Check the glass behind them.|FaceSlide|Wandering Face|Faces should stay put.|WideMouth|Ear to Ear|Look closely at the smiles.|ArmBend|Backhand|Shoulders bend one way. Check them.|HeadFollow|Sudden Stare|Watch for a head that snaps.|NeckJut|Neck Out|Check how heads sit on necks.|ReflectionLook|Watching Glass|Where are the reflections looking?|ReflectionFace|Glass Face|Watch the glass beside them.|ThirdArm|Extra Hand|Count the arms.|BackKnees|Wrong Knees|Knees bend one way.|WristSpin|Loose Wrist|Watch the wrists.|Backwards|Wrong Way Round|Who's facing the wrong way?|LongLimbs|Uneven|One arm and one leg are longer than the others.|SoulLeak|Out of Body|Something rises out of them.|Twitch|The Twitcher|Watch for a sudden twitch.|StandDark|Night Stand|Watch them when the lights die.|DarkVisible|Afterglow|Nobody should be visible in the dark.|GlowEyes|Night Eyes|When the lights go out, look for glowing eyes.|DarkPose|Shuffle|Memorize poses before the blackout.|Ev_SixSeven|Off Beat|Watch the gestures.|Ev_Run|The Runner|Back off, turn, shoot.|Ev_Empty|Ceiling Crawler|Look up.|Ev_Ticket|Fare Dodger|Watch who the conductor stops at. Then you have 10 seconds.|Ev_Follower|The Ambush|Shoot the one that lunges before it reaches anyone.|Ev_Parasite|Hitchhiker|Shoot the body it is in right now.|Watcher|The Watcher|Look away. Then look back.|Ev_Decouple|Loose End|Shoot it before the timer runs out.|Ev_Brake|Dead Stop|Mash to get up, then shoot.|Ev_Birthday|Uninvited|Who isn't clapping?|Ev_Clones|Misprint|Spot the one difference.|Ev_NightShift|Light Sleeper|Walk past the sleepers. Watch their heads.|Ev_Frozen|Still Breathing|One chest still moves.|Ev_Doppelganger|Doppelganger|That face looks familiar.|Ev_Mannequins|Display Model|One mannequin is breathing.|TallHead|Tall Order|Check how tall the heads are.|BagHand|Carry-On|Watch the bags. Something reaches out.|Mirror|Copycat|Turn your head. Who follows?|LiveFeed|Live Feed|Peek at the phones. Who's filming you?|LegSwap|Leg Swap|Watch the crossed legs.|ReversedPen|Wrong End|How are the pens held?|UpsideCoffee|Upside Cup|Check how the cups are held.|UpsidePaper|Topsy-Turvy|Check how the newspapers are held.|ColdBreath|Cold Breath|Watch for breath in the air.|Gingerbread|Second Helping|Does every cookie shrink?|PocketSnowman|Pocket Snowman|Look away, then check the snowmen.|BoilingCup|Boiling Cup|Look into the cups of cocoa.|WrongYear|Wrong Year|Read the year on every party hat.|BackwardPhone|Wrong Screen|Which way do the screens face?|FrostTouch|Frost Touch|Watch the poles where people hold on.|Ev_Candlelight|Red Flame|Watch the flames.|Ev_ColdSnap|Warm Blooded|Whose breath doesn't show?|Follower|The Ambush|Be ready to shoot the moment it moves.|Stutter|Lag|Someone skips like a glitch.|"}
do
local Z=aa.Result
local function sU(ac,x)
_a(ac,1,x)
while#ac>20 do
_u(ac)
end
end
function Z.Shot(m,fN)
sU(Z.shots,{m=m,who=fN,t=_g()})
end
function Z.Died(m)
for _,d in U(Z.dead)do
if d.m==m then
return
end
end
sU(Z.dead,{m=m,t=_g()})
end
function Z.Stale(m)
for _,d in U(Z.dead)do
if d.m==m then
return _g()-d.t>1
end
end
return aa.dead(m)
end
local function cT(m)
local r=ab.Ledger.of[m]
local p=r and r.ms[m]
return p~=nil and p.truth=="N",p and p.how
end
local function yJ(m,t)
local r=ab.Ledger.of[m]
return not(r and r.x and r.doneAt and t-r.doneAt>1)
end
function Z.FindAnomaly(at,cE)
local io,bx,jq
for _,s in U(Z.shots)do
if s.t<=at+.35 and s.t>at-6 and not cT(s.m)and yJ(s.m,at)then
io=s
break
end
end
for _,d in U(Z.dead)do
if d.t>at-6 and d.t<at+2.8 and yJ(d.m,at)then
local no,i7=cT(d.m)
if not no then
if io and d.m==io.m then
return d.m,true
end
bx=bx or d
elseif i7~="scan"then
jq=jq or d
end
end
end
if bx and(not io or bx.t>=io.t-.3)then
return bx.m,true
end
if not cE then
return nil
end
if io then
local yh=false
for _,s in U(Z.shots)do
if s.m~=io.m and _k(s.t-io.t)<1.2 and not cT(s.m)then
yh=true
end
end
return io.m,not yh
elseif bx then
return bx.m,true
elseif jq then
local r=ab.Ledger.of[jq.m]
r.ms[jq.m].truth,r.wrong[jq.m]=nil,nil
return jq.m,false
end
local r,fS=ab.Ledger.cur,nil
for m,p in _f(r and not r.x and r.ms or{})do
if not m.Parent and p.truth~="N"then
if fS then
return nil
end
fS=m
end
end
return fS,false
end
function Z.ShooterOf(m,at)
for _,s in U(Z.shots)do
if s.m==m and s.t>at-6 then
return s.who
end
end
end
function Z.Elim()
local at=_g()
if Z.stationAt and at-Z.stationAt<60 and not(Z.dead[1]and Z.dead[1].t>Z.stationAt)then
return
end
if Z.elimAt and at-Z.elimAt<3 then
return
end
Z.elimAt,aa.elimAt=at,at
if aa.offerAt and at-aa.offerAt<45 then
local hX,n=nil,0
for _,d in U(Z.dead)do
if d.t>aa.offerAt+.5 and d.t>at-6 and not cT(d.m)then
hX,n=nil,9
elseif d.t>aa.offerAt-6 and d.t<aa.offerAt+.5 and not cT(d.m)and not(ab.Ledger.of[d.m]and ab.Ledger.of[d.m].x)then
hX,n=d,n+1
end
end
if n==1 then
at=hX.t+.3
end
end
local aN=aa.lastShot and at-aa.lastShot.t<6 and aa.lastShot.m or nil
local function f7(x,kC)
local by=x and Z.ShooterOf(x,at)
local me=x~=nil and(by=="you"or(by==nil and x==aN))
if me then
bh:Add("learn",bh:Name(x).." was the anomaly (you shot it and the game said ANOMALY ELIMINATED)")
ai:Verdict(x,"right")
elseif aN and x~=aN then
bh:Add("learn","Not learned from your shot at "..bh:Name(aN)..": the anomaly the game eliminated was "..(x and bh:Name(x)or"someone else"))
end
aa.verdict={kind="success",t=at,m=x}
if x and not me and kC and not(aa.teamKill and aa.teamKill.m==x)then
aa.teamKill={m=x,t=_g()}
bh:Add("learn","A teammate caught "..bh:Name(x)..": learning from it as the anomaly")
end
aa.Score.Elim(x,me and"you"or(by or"a teammate"),kC)
local hw=bT.w
local hs=hw and hw.shot
if hs and x and hs.key~=x then
if not hw.resolved then
hw.resolved=true
bh:Add("hunt","A teammate got the anomaly ("..bh:Name(x).."); your pick "..bh:Name(hs.key).." is not counted as right")
end
else
bT:OnResult(true,nil,"game")
end
end
local n=0
local function Ky()
n=n+1
local x,kC=Z.FindAnomaly(at,n>=4)
if x or n>=4 then
local ok,ht=_j(f7,x,kC)
if not ok then
bh:Add("error","result: ".._d(ht))
end
else
_H(.7,Ky)
end
end
_H(.6,Ky)
end
function Z.Who(ax)
local fm,fN,hb=_m(ax),nil,0
for _,p in U(cm:GetPlayers())do
for _,nm in U({p.Name,p.DisplayName})do
nm=_m(_d(nm or""))
if#nm>hb and _b(fm,nm,1,true)then
fN,hb=p==af and"you"or p.Name,#nm
end
end
end
return fN
end
function Z.Wrong(ax)
local at,fm=_g(),_m(ax)
if Z.wrongText==fm and at-Z.wrongAt<3 then
return
end
Z.wrongText,Z.wrongAt=fm,at
local fN=Z.Who(ax)
if not fN then
local a=Z.shots[1]
fN=a and at-a.t<4 and a.who or(#cm:GetPlayers()<=1 and"you")or"someone"
end
local function kI()
for _,s in U(Z.shots)do
if s.who==fN and s.t>at-6 and not s.used then
local r=ab.Ledger.of[s.m]
if not(r and r.x==s.m)then
s.used=true
return s.m
end
end
end
end
aa.lostAt=at
if fN=="you"then
local y=kI()
if y then
ab.Dismissed[y]=true
bh:Add("learn",bh:Name(y).." was normal (the game said wrong passenger)")
end
aa.verdict={kind="failure",t=at,m=y}
_j(aa.Score.Wrong,y,"you")
if y then
ai:Verdict(y,"wrong")
end
ai:Hurt("wrong pick",true)
bT:OnResult(false,nil,"game")
return
end
bh:Add("game","A teammate shot a normal passenger: not learned as your mistake")
local y=kI()
if y then
_j(aa.Score.Wrong,y,fN)
return
end
_H(1.5,function()
_j(aa.Score.Wrong,kI(),fN)
end)
end
function Z.Station()
local at=_g()
if Z.elimAt and at-Z.elimAt<8 then
return
end
for _,d in U(Z.dead)do
local r=ab.Ledger.of[d.m]
if d.t>at-6 and d.t<=at and r and not r.x then
Z.Elim()
Z.stationAt=at
return
end
end
end
function Z.Text(t)
t=_d(t)
if _b(t,"ANOMALY ELIMINATED",1,true)then
Z.Elim()
elseif _b(_m(t),"wrong passenger",1,true)then
Z.Wrong(t)
elseif _b(t,"^STATION %d")then
Z.Station()
elseif _b(_P(t),"YOU MISSED ONE",1,true)then
Z.MissedText(t)
end
end
local function eU(t)
return(_o(_P(t),"[^%w]",""))
end
Z.plain=eU
function Z.CaseOfTip(t)
if not Z.byTip then
Z.byTip={}
for id,ah,If in _F(Z.TIPS,"([^|]+)|([^|]+)|([^|]+)|")do
Z.byTip[#Z.byTip+1]={id=id,name=ah,tip=eU(If)}
end
_j(function()
for _,a in _f(aa.Info())do
if _z(a)==_V and a.Name then
for _,k in U({"Tip","Clue"})do
if _z(a[k])==_Z and#a[k]>8 then
Z.byTip[#Z.byTip+1]={id=_d(a.Id),name=_d(a.Name),tip=eU(a[k])}
end
end
end
end
end)
end
local p,ag=eU(t),nil
for _,c in U(Z.byTip)do
if#c.tip>=8 and _b(p,c.tip,1,true)and(not ag or#c.tip>#ag.tip)then
ag=c
end
end
return ag
end
function Z.MissedText(t)
local c=Z.CaseOfTip(t)
if c and not(Z.missedAt and _g()-Z.missedAt<20 and Z.missed==c.name)then
Z.missed,Z.missedAt=c.name,_g()
bh:Add("learn","The game said the one you missed was: "..c.name)
_j(aa.Score.MissedCase,c.name)
end
end
function Z.Screen(cF)
if not aa.inRun()and not(Z.lastRunAt and _g()-Z.lastRunAt<30)then
return
end
if aa.inRun()then
Z.lastRunAt=_g()
end
for _,t in U(cF)do
if _b(t,"ANOMALY ELIMINATED",1,true)or _b(t,"WRONG PASSENGER",1,true)or _b(t,"YOU MISSED ONE",1,true)then
Z.Text(t)
end
end
end
end
aa.Score={found=0,missed=0,wrong=0,red=0,orange=0,yellow=0,early=0,unclear=0,log={},EARLY=8}
do
local SC=aa.Score
local AD={"yellow","orange","red"}
local function ah(m)
return m and bh:Name(m)or"?"
end
local function bW(aL)
_a(SC.log,1,aL)
while#SC.log>30 do
_u(SC.log)
end
bh:Add("learn","Engine score: "..aL)
end
local function KS()
local lr=c7.lastRun
if lr and not c7.run then
for _,k in U({"found","missed","wrong","red","orange","yellow","early","unclear"})do
lr[k]=SC[k]
end
end
end
local function aS(r,au,sR,aL)
SC[au]=SC[au]+1
if r then
r.counted,r.result=au,sR
end
bW(aL)
KS()
end
local function e2(r)
return r.t0<(SC.t0 or 0)-10
end
local function vX(r,p,t)
local eb=r.t0
if aa.watchAt and aa.watchAt>eb and aa.watchAt<=t then
eb=aa.watchAt
end
if t-eb>SC.EARLY then
return false
end
for _,h in U(p.h)do
if h[1]<=t and(h[2]>0 or h[3]>0 or h[4]>0 or h[5]>0 or h[6]>0)then
return false
end
end
return true,t-eb
end
local function sL(r,x,p,t,i7)
if r.counted=="life"then
SC.missed,r.counted=_e(0,SC.missed-1),nil
end
if r.counted or e2(r)then
return
end
local L=ab.Ledger
local aN=L.At(p,"f",t)
local dJ,to=L.Lead(r,"f",t,x)
if aN<2 and to<2 and L.First(p,"f",2)and L.First(p,"f",2)<=t then
aN=2
end
if(aN>=2 and aN>=to)or(aN==1 and to<=1)then
SC[AD[aN]]=SC[AD[aN]]+1
aS(r,"found","found "..AD[aN],_c("found: %s was the anomaly and the hub had it %s (%s)",ah(x),AD[aN],i7))
return
end
local fF,mI=vX(r,p,t)
if fF and to<2 then
aS(r,"early","early guess",_c("not counted: %s was shot %.0f seconds in, before the hub had seen a tell (%s)",ah(x),mI,i7))
return
end
aS(r,"missed","missed",_c("missed: %s was the anomaly and the hub had %s (%s)",ah(x),aN==1 and"it only yellow, with "..ah(dJ).." ahead of it"or(to>=1 and"flagged "..ah(dJ).." "..AD[to].." instead"or"flagged nobody"),i7))
end
function SC.Elim(x,iP,kC)
SC.evAt=_g()
if x and not ab.Ledger.of[x]and x.Parent then
_j(ab.Ledger.Watch,x)
end
local r,p,t
if x then
r,p,t=ab.Ledger.Elim(x,iP,false,kC)
end
if r then
sL(r,x,p,t,iP.." shot it")
return
end
local c=ab.Ledger.cur
if c and not c.x and not c.counted and not e2(c)then
aS(c,"unclear","unclear","unclear: the anomaly was eliminated but the hub could not tell which passenger it was")
end
end
function SC.Wrong(y,iP)
SC.evAt=_g()
if not y then
bW("not counted: "..iP.." shot a normal passenger, but the hub could not tell which one")
return
end
if not ab.Ledger.of[y]and y.Parent then
_j(ab.Ledger.Watch,y)
end
local r,p,t=ab.Ledger.Wrong(y,iP)
if not r or e2(r)then
return
end
local v=ab.Ledger.At(p,"f",t)
if v>=1 then
aS(nil,"wrong",nil,_c("wrong pick: the hub had %s %s and it was normal (%s shot it)",ah(y),AD[v],iP))
else
bW(_c("not counted: %s shot %s, which the hub had not flagged, so it is not the hub's mistake",iP,ah(y)))
end
end
local function HN(r,at)
for m,s in _f(aa.Monsters and aa.Monsters.set or{})do
if m.Parent or at-s.t<20 then
return true
end
end
return aa.Monsters~=nil and aa.Monsters.BYEVENT[r.event or"Off"]~=nil
end
function SC.Hurt()
local at,r=_g(),ab.Ledger and ab.Ledger.cur
if not r or r.x or r.counted or r.pend then
return
end
_H(2,function()
if r.x or r.counted or e2(r)or(SC.evAt and _k(SC.evAt-at)<=3)then
return
end
local j=aa.jumper and _k((aa.jumperAt or-99)-at)<=3 and aa.jumper or nil
if j and r.ms[j]and not r.wrong[j]then
local r2,p,t=ab.Ledger.Elim(j,"jumpscare",true)
if r2 then
sL(r2,j,p,_l(t,at),"nobody shot it in time")
end
return
end
if HN(r,at)then
bW("not counted: the life was lost to a chaser event, not to a missed passenger")
return
end
local c8,tl=ab.Ledger.Lead(r,"f",at)
SC.lost={r=r,t=at}
if tl>=1 then
r.pend=true
bW("a life was lost while the hub had "..ah(c8).." "..AD[tl]..": waiting for the game to say what it was")
_H(45,function()
if r.pend and not r.counted and not r.x then
aS(r,"unclear","unclear","unclear: a life was lost while the hub had "..ah(c8).." "..AD[tl]..", the game never said who the anomaly was")
end
end)
else
aS(r,"missed","missed","missed: a life was lost and the hub had flagged nobody")
r.counted="life"
end
end)
end
function SC.MissedCase(bX)
local l=SC.lost
local r=l and _g()-l.t<90 and l.r or ab.Ledger.cur
if not r or r.x or e2(r)or r.counted=="found"then
return
end
r.case=bX
_j(aa.Index.Named,bX,true,r)
_j(ab.Score.Lost,ab.Score,r,bX,l and l.r==r and l.t or _g())
local at=l and l.r==r and l.t or _g()
local ag,bt=nil,0
for m,p in _f(r.ms)do
local v=ab.Ledger.At(p,"f",at)
local w=p.why and p.why.f
if v>bt and w and _b(w,bX,1,true)then
ag,bt=m,v
end
end
if r.counted=="life"or r.counted=="unclear"then
local k=r.counted=="life"and"missed"or"unclear"
SC[k],r.counted=_e(0,SC[k]-1),nil
end
if r.counted then
return
end
r.pend=nil
if ag then
SC[AD[bt]]=SC[AD[bt]]+1
aS(r,"found","found "..AD[bt],_c("found: the game says it was %s and the hub had %s %s for exactly that, but nobody shot it in time",bX,ah(ag),AD[bt]))
else
aS(r,"missed","missed","missed: the game says it was "..bX..", the hub had not found that")
end
end
function SC.Reset()
SC.found,SC.missed,SC.wrong,SC.red,SC.orange,SC.yellow,SC.early,SC.unclear=0,0,0,0,0,0,0,0
SC.t0,SC.lost=_g(),nil
table.clear(SC.log)
end
end
function c7:StartRun()
local st=ai.stats
self.popupCoins=0
self.run={
t0=_g(),coins0=self.lobbyCoins or self.coins,mode=self.mode,maxWagon=0,
found0=st.found,missed0=st.missed,wrong0=st.wrongPicks,wagons0=st.wagons,lives0=self.lives,
}
aa.Score.Reset()
end
function c7:RunStats()
local r=self.run
if not r then
return nil
end
local st=ai.stats
local nC=nil
if r.coins0 and self.coins and self.coins>=r.coins0 then
nC=self.coins-r.coins0
elseif not r.coins0 and self.coins then
r.coins0=self.coins
nC=0
end
if(not nC or nC==0)and self.popupCoins>0 then
nC=self.popupCoins
end
return{
mode=self.mode or r.mode,wagon=r.maxWagon,coins=nC,found=aa.Score.found,
missed=aa.Score.missed,wrong=aa.Score.wrong,red=aa.Score.red,orange=aa.Score.orange,yellow=aa.Score.yellow,early=aa.Score.early,unclear=aa.Score.unclear,learned=st.wagons-r.wagons0,
minutes=(_g()-r.t0)/60,
}
end
function c7:EndRun(aL)
local rs=self:RunStats()
if rs then
rs.why=aL
self.lastRun=rs
end
self.run=nil
end
function c7.line(aD,jg)
return _c('<font color="#%s">%s</font> %s',T.SubText:ToHex(),aD,jg)
end
function c7:Tip(m)
local ad=_g()
local c8=ab.Lead
if self.timer and ad-self.timerAt<2 and self.timer<=6 and c8 and c8.tier>=2 then
return _c("Low time: the best lead is %s (%s).",c8.name,lG[c8.tier])
end
local If=aa.Tips and aa.Tips:First()
if If then
return If
end
if c8 and c8.tier>=2 and c8.case and c8.case.clue then
return c8.case.clue
end
local cK=ab:NextSteps()
if#cK>0 and(not c8 or c8.tier==0)then
return cK[1]
end
if ad-self.tipAt>8 then
self.tipAt=ad
self.tipIndex=self.tipIndex+1
end
local D9={}
for _,t in U(m and m.tips or{})do
_a(D9,t)
end
for _,t in U(self.GENERAL_TIPS)do
_a(D9,t)
end
return D9[(self.tipIndex%#D9)+1]
end
function c7:Milestone(_,gn)
if not gn or gn==0 then
return nil
end
if self.mode=="endlessNightmare"then
local rK=(_p(gn/10)+1)*10
local nU=gn<50 and"Insomniac at wagon 50"or(gn<100 and"Night Terror at wagon 100"or"past wagon 100!")
return _c("Curse Card at wagon %d (%d to go) · %s",rK,rK-gn,nU)
elseif self.mode=="endlessNormal"then
return gn<20 and _c("%d wagons until the 60-coin wagons",20-gn)or"60 coins per wagon now · watch for stations"
end
return nil
end
function c7:Render()
local m=self:ModeInfo()
local aG={}
local cI=T.Accent:ToHex()
if self.where=="train"then
local gn=as.wagonNumber
if self.run and gn then
self.run.maxWagon=_e(self.run.maxWagon,gn)
end
local mc=m and m.name or"mode not seen yet"
self.Title.Text=_c("WAGON %s · %s",gn and _d(gn)or"?",_P(mc))
local bL={}
if self.lives then
_a(bL,string.rep("♥",_l(self.lives,6))..((self.maxLives and self.maxLives>self.lives)and string.rep("♡",_l(self.maxLives-self.lives,6))or""))
end
do
local _,d5,hU=bT:Clock()
if d5 then
local tm=_e(0,_p(d5+.5))
_a(bL,_c('<font color="#%s">⏱ %s%d:%02d</font>',tm<=6 and"ff5050"or T.Text:ToHex(),
hU=="estimate"and"≈"or"",_p(tm/60),tm%60))
end
end
local rs=self:RunStats()
if rs and rs.coins then
_a(bL,_c("🪙 +%d this run%s",rs.coins,self.mode=="endlessNightmare"and" (×2)"or""))
end
if#bL>0 then
_a(aG,_h(bL,"   "))
end
local c8=ab.Lead
if not ab.Enabled then
_a(aG,c7.line("Engine:","off"))
elseif c8 then
local e,a0,kJ,fF=aa.Look.Lines()
if e then
_a(aG,c7.line(a0,_c("%s %s %s",eG[e.tier],e.name,sY(e.p))))
_a(aG,c7.line("Clue:",kJ))
_a(aG,"<b>"..fF.."</b>")
for _,o in U(ab.Top)do
if o.kind=="npc"and o.key~=e.key and(o.tier or 0)>=1 then
_a(aG,c7.line("Also:",_c("%s %s · %s",eG[o.tier],o.name,(aa.Look.Split(o))or"odd")))
end
end
end
else
_a(aG,c7.line("Engine:",eG[0].." no Tell yet · event: "..ab.EventName(ab.ctx and ab.ctx.key)))
end
do
local au=ab.ctx and ab.ctx.key
local ev=au and au~="normal"and bI[au]
if ev then
_a(aG,c7.line("Event:","<b>"..ev.name.."</b>"..(ev.hint and(" · "..ev.hint)or"")..(aa.EvWatch.Active()and" · event engine on"or"")))
end
local fO={}
local hU=aa.curses
for k,on in _f(hU or{})do
if on then
_a(fO,aa.CURSES[k]or k)
end
end
if#fO>0 then
_t(fO)
_a(aG,c7.line("Curses:",_h(fO," · ")))
end
do
local e7={}
for id,c in _f(aa.Cards.held)do
local aZ=aa.Cards.INFO[id]
if c>0 and not aa.CURSES[id]then
_a(e7,(aZ and aZ[1]or id)..(c>1 and(" x"..c)or""))
end
end
if#e7>0 then
_t(e7)
_a(aG,c7.line("Cards:",_h(e7," · ")))
end
end
if bT.status then
_a(aG,c7.line("Hunt:",bT.status))
end
end
_a(aG,c7.line("Tip:",self:Tip(m)or"-"))
if not self.Compact then
if rs then
_a(aG,c7.line("This run:",_c("found %d%s · missed %d · wrong picks %d%s%s",rs.found,rs.found>0 and _c(" (%d red, %d orange%s)",rs.red,rs.orange,rs.yellow>0 and(", "..rs.yellow.." yellow")or"")or"",rs.missed,rs.wrong,rs.early>0 and(" · "..rs.early.." shot too early to judge")or"",rs.unclear>0 and(" · "..rs.unclear.." unclear")or"")))
end
local ms=self:Milestone(m,gn)
if ms then
_a(aG,c7.line("Next:",ms))
end
if m then
_a(aG,_c('<font color="#%s">%s</font>',T.SubText:ToHex(),m.notes))
end
end
else
self.Title.Text="FIND THE ANOMALY HUB · LOBBY"
local st=ai.stats
_a(aG,c7.line("Engine:",(ab.Enabled and'<font color="#'..cI..'">on</font>'or"off")
.._c(" · learned from %d wagon%s · %d normal passengers remembered",st.wagons,st.wagons==1 and""or"s",aB:Size())))
_a(aG,c7.line("Brain:",ai:CanSave()and(ai.savedAt>0 and"saved to file"or"auto-saves to file")
or"this executor can't save files: use \"Save brain now\""))
if m then
_a(aG,c7.line("Mode:","<b>"..m.name.."</b> · "..m.notes))
else
_a(aG,c7.line("Mode:","pick one on the party screen; it shows here"))
end
local lr=self.lastRun
if lr then
local mc="?"
for _,mm in U(self.MODES)do
if mm.key==lr.mode then
mc=mm.name
end
end
_a(aG,c7.line("Last run:",_c("%s · reached wagon %d · %s coins · found %d · wrong %d · missed %d",
mc,lr.wagon or 0,lr.coins and("+"..lr.coins)or"?",lr.found,lr.wrong,lr.missed)))
end
if not self.Compact then
_a(aG,c7.line("Before you go:",""))
for i=1,2 do
_a(aG,"• "..self.LOBBY_TIPS[((self.tipIndex+i)%#self.LOBBY_TIPS)+1])
end
_a(aG,"• "..self.GENERAL_TIPS[1])
if aH.labels<5 then
_a(aG,"• New brain: it gets sharper every wagon you play.")
end
end
if _g()-self.tipAt>10 then
self.tipAt=_g()
self.tipIndex=self.tipIndex+1
end
end
self.Body.Text=_h(aG,"\n")
self.Stroke.Color=T.Accent
self.Title.TextColor3=T.Accent
self.Frame.BackgroundColor3=T.Background
self.Body.TextColor3=T.Text
end
function c7:Update()
self.Gui.Enabled=self.Enabled
if not self.Enabled then
return
end
local f5=self:Scan()
local gn=as.wagonNumber
if self.run and gn and self.run.maxWagon>1 and gn==1 and(as.fromGame or not self.knowsRun)then
self:EndRun("run ended")
self:StartRun()
end
self:Where(f5)
self:Render()
end
_a(am.OnDestroy,function()
c7.Gui:Destroy()
end)
ao:CreateSection("Game HUD")
ao:CreateLabel("A small panel on your screen. Lobby: brain status, selected mode, last run, tips. Train: mode, wagon, hearts, countdown, coins this run, the engine's verdict, a tip and the next milestone. Drag it from anywhere on it (mouse or finger); it always stays on screen.")
ao:CreateToggle({
Name="Show game HUD",CurrentValue=true,
Callback=function(on)
c7.Enabled=on
end,
})
ao:CreateToggle({
Name="Compact HUD",CurrentValue=false,
Callback=function(on)
c7.Compact=on
end,
})
;(function()
local K3,RS=_j(function()
return game:GetService("ReplicatedStorage")
end)
aa.RS=K3 and RS or nil
aa.LOBBIES={[104950695908342]=true,[100215606043861]=true}
aa.EVENT_MAP={
Birthday="birthday",SixSeven="67",Red="run",Run="run",Chase="chase",Frozen="frozen",
Mannequins="mannequins",NightShift="nightshift",UpsideDown="upsidedown",Parasite="parasite",
Brake="brake",Empty="empty",Ticket="ticket",TicketCheck="ticket",Clones="clones",
Flashlight="flashlight",Doppelganger="doppel",Blackout="lights",LightsOut="lights",Lights="lights",
Decoupling="decoupling",Decouple="decoupling",Ambush="ambush",Follower="ambush",ColdSnap="coldsnap",Candlelight="candlelight",Krampus="krampus",NoShoot="trust",Smoke="smoke",
}
aa.SURE_ATTR={
FollowerUp={"Waiting to jump you","The Ambush"},SipForever={"Drinks without stopping","Bottomless Cup"},
CupFlip={"Cup held upside down","Upside Cup"},NoReflection={"No reflection in the window","No Reflection"},
ReflectAnim={"Reflection moves differently","Straight Reflection"},ReflectLook={"Reflection turns to look at you","Watching Glass"},
ReflectFace={"A face in the window that isn't theirs","Glass Face"},NoFaceMirror={"Back of the head in the reflection","Back of the Head"},
}
aa.SURE_SOUND={BoneCrack={"Bones crack"},Whisper={"Whispers when nobody talks","The Murmur"},GlitchStinger={"A glitch sound"}}
aa.EVENT_ACTS={FaintL=true,FaintR=true,LeanL=true,LeanR=true,Stand=true,Lunge=true}
aa.CARD_PRIO={KeenEye=10,LoudTell=9,ExtraTime=8,Bounty=7,CoinBonus=6,Scavenger=5,LuckyCharm=4,LuckyShot=3,FastFeet=2,
Blackout=-2,Crowd=-3,ShortFuse=-4,NoTell=-5}
aa.ACT,aa.curses,aa.event={},{},"Off"
aa.idle0=_q({},{__mode="k"})
aa.scanned=_q({},{__mode="k"})
aa.Auto={
Farm=false,Scan=false,NextWagon=false,Cards=false,Ready=false,Skip=false,AfterRun="Off",
Queue=false,QueueDiff="Normal",QueueSize=1,QueueFriends=false,QueueWait=40,Runner=false,
Radio=false,Coin=false,Scavenge=false,Daily=false,
}
for k,v in _f(_z(X.saved.auto)==_V and X.saved.auto or{})do
if aa.Auto[k]~=nil and _z(v)==_z(aa.Auto[k])then
aa.Auto[k]=v
end
end
if aa.Auto.QueueDiff=="Endless"or aa.Auto.QueueDiff=="Endless Hard"then
aa.Auto.QueueDiff="Endless Normal"
end
aa.Auto.QueueSize=_B(_p(_s(aa.Auto.QueueSize)or 1),1,4)
end)()
function aa.attr(k,d)
local v=af:GetAttribute(k)
if v==nil then
return d
end
return v
end
function aa.remote(n)
return aa.remotes and aa.remotes:FindFirstChild(n)or nil
end
function aa.fire(n,...)
local r=aa.remote(n)
if r and r:IsA("RemoteEvent")then
r:FireServer(...)
return true
end
return false
end
function aa.on(k)
return aa.Auto[k]==true or(aa.Auto.Farm==true and k~="Queue"and _z(aa.Auto[k])=="boolean")
end
function aa.inRun()
return aa.attr("InRun")==true
end
cJ.lobbyNow=function()
return aa.LOBBIES[game.PlaceId]==true and not aa.inRun()
end
function aa.watching()
return aa.inRun()and aa.attr("Phase")=="Watching"and not aa.attr("Down")
end
function aa.timeLeft()
local t=aa.attr("TimeLeft")
return _z(t)=="number"and t or nil
end
function aa.root()
local c=af.Character
return c and c:FindFirstChild(_U)
end
function aa.scans()
if aa.attr("GuideScan")then
return 99
end
return aa.attr("RunScans",0)+aa.attr("SupScannerUses",0)+aa.attr("SupScanner",0)
end
function aa.passengerOf(aP)
local x=_J(aP)==_X and aP or nil
while x and x~=_v do
if x:IsA(_Y)and cJ.set[x]then
return x
end
x=x.Parent
end
return nil
end
function aa:SetEvent(ah)
ah=_d(ah or"Off")
self.event,self.eventAt=ah,_g()
table.clear(self.ctxEv)
local au=self.EVENT_MAP[ah]
if au then
self.ctxEv[au]=1
end
if ah~="Off"then
local ev=au and bI[au]
bh:Add("game","Event: "..(ev and ev.name or ah)..(ev and ev.hint and(" · "..ev.hint)or""))
end
end
function aa:FoundChanged()
local qY={}
for id in _d(af:GetAttribute("Found")or""):gmatch("[^,]+")do
if not self.found[id]then
_a(qY,id)
end
self.found[id]=true
end
if#qY==0 then
return
end
if not aa.Know.synced then
_j(aa.Know.Sync,aa.Know)
end
for _,id in U(qY)do
local c=aa.Know.names[aa.Know.norm(id)]
local ah=c and c.name or _d(id)
local ls=self.lastShot
local m=ls and _g()-ls.t<15 and ls.m or nil
bh:Add("learn","The game's index named the anomaly you just caught: "..ah..(c and c.category and(" ("..c.category..")")or"")..(m and(" · it was "..bh:Name(m))or""))
_j(am.Notify,am,{Title="New anomaly in your index",Content=ah..(c and c.clue and(": "..c.clue)or"").."\nThe hub now knows it by this name.",Duration=7})
if not m and self.teamKill and _g()-self.teamKill.t<15 then
m=self.teamKill.m
end
local w=m and self.W[m]
if w and w.tok then
aa.Tok:NameTokens(w.tok,ah,self.W,m)
end
if m and c and ab.PeakX[m]then
_j(eg.Add,eg,c.name,ab.PeakX[m],1,m)
end
_j(aa.Novel.RealName,aa.Novel,ah)
_j(aa.World.Caught,aa.World,self.event~="Off"and self.event or(ai.cur and ai.cur.event),ah)
end
end
aa.descCache=_q({},{__mode="k"})
function aa.Desc(m)
local c=aa.descCache[m]
local ad=_g()
if c and not c.dirty and ad-c.at<3 then
return c.list
end
if not c then
c={}
aa.descCache[m]=c
_j(function()
local function FN()
c.dirty=true
end
_a(aj,m.DescendantAdded:Connect(FN))
_a(aj,m.DescendantRemoving:Connect(FN))
end)
end
c.list,c.at,c.dirty=m:GetDescendants(),ad,false
return c.list
end
function aa:BrakeSeen()
self.brakeAt=_g()
if self.event=="Off"or self.event=="Red"or self.event=="Run"then
self:SetEvent("Brake")
end
end
function aa.darkEvent()
local e=aa.event
return e=="Flashlight"or e=="Lights"or e=="LightsOut"or e=="Blackout"or aa.curses.Blackout==true
end
aa.hatOff=_q({},{__mode="k"})
function aa.HatName(cI)
local n=_m(cI.Name)
n=_o(n,"accessory","")
n=_o(n,"^%s+","")
return n~=""and n or"hat"
end
function aa.HatOff(m,cI)
local h=cI:FindFirstChild("Handle")
if not(h and h:IsA(_T))or h.Transparency>=.95 then
return nil
end
for _,a in U(h:GetChildren())do
if a:IsA("Attachment")then
for _,aR in U(m:GetChildren())do
if aR:IsA(_T)then
local b=aR:FindFirstChild(a.Name)
if b and b:IsA("Attachment")then
local ok,d=_j(function()
return(a.WorldPosition-b.WorldPosition).Magnitude
end)
if ok and _z(d)=="number"then
return(d>=.75 and d<=6)and d or nil
end
end
end
end
end
end
return nil
end
function aa:Mark(m,aD,bX,de,fy,gF)
local e2=self.marks[m]
de=de or 3
if e2 and e2.label~=aD and e2.str>de and _g()-e2.t<e2.hold then
return
end
if(not e2 or e2.label~=aD)and not gF then
bh:Add("tell",bh:Name(m)..": "..aD..(bX and(" ("..bX..")")or"").." · the game's own marker")
end
self.marks[m]={label=aD,case=bX,str=de,t=_g(),hold=fy or 30}
end
function aa:OnHint(t)
if ab.Core then
_j(ab.Core.Hint,t)
end
local n=_i(t,"^WAGON (%d+)")
if n then
self.wagon=_s(n)
as.wagonNumber,as.fromGame=self.wagon,true
local lb=aY.current
if lb and _g()-(lb.started or 0)<6 then
lb.n=self.wagon
end
local cr=ai.cur
if cr and _g()-(cr.t0 or 0)<6 then
cr.number=self.wagon
end
self.lostAt=nil
self.brakeAt=nil
if self.event~="Off"and self.eventAt and _g()-self.eventAt>3 then
self:SetEvent("Off")
end
end
aa.Result.Text(t)
end
function aa:OnJumpscare(...)
for _,a in U({...})do
local m=aa.passengerOf(a)
if m then
self.jumper,self.jumperAt=m,_g()
bh:Add("learn","Jumpscare by "..bh:Name(m)..": that one was the anomaly")
break
end
end
self.lostAt=self.lostAt or _g()
ai:Hurt("jumpscare",true)
end
function aa:OnScan(ak,hD,aX)
if ak~="Result"then
return
end
local m=(_J(aX)==_X and aa.passengerOf(aX))or self.scanTarget
if not m then
return
end
if ab.Core then
_j(ab.Core.Scan,m,hD)
end
if aa.Exp then
_j(aa.Exp.Scan,m,hD~="Detected")
end
if hD~="Detected"and ab.Ledger then
_j(ab.Ledger.Wrong,m,"scan")
end
if hD=="Detected"then
self:Mark(m,"Scanner: ANOMALY",nil,3.5,120)
else
ab.Dismissed[m]=true
bh:Add("learn",bh:Name(m)..": scanner says normal")
if ab.Entries[m]then
bN:Pick(m,"scan")
aa.verdict={kind="failure",t=_g()}
end
end
end
aa.Cards={
INFO={
KeenEye={"Keen Eye","Rare","Shows the anomaly's type when you enter a wagon: Tells of other types are muted, 'Event' means an event is on"},
LoudTell={"Loud Tell","Common","The anomaly shows its Tell more often"},
ExtraTime={"Extra Time","Common","+3 s in every wagon (the countdown knows)"},
LuckyShot={"Lucky Shot","Common","+3% chance to escape the scare after a wrong pick"},
LuckyCharm={"Lucky Charm","Rare","Easy anomalies come up a little more often"},
Bounty={"Bounty","Common","+2 coins for every right shot"},
CoinBonus={"Coin Bonus","Common","More coins"},
Scavenger={"Scavenger","Common","Hidden seat coins are more likely (auto scavenge pays more)"},
FastFeet={"Fast Feet","Common","Walk 5% faster"},
Blackout={"Blackout","Curse","Dark wagons (fullbright helps). Auto pick always skips curses"},
Crowd={"Crowd","Curse","More passengers per wagon"},
NoTell={"No Tell","Curse","Tells are weaker: the hunter asks you to look closer (and scans) sooner"},
ShortFuse={"Short Fuse","Curse","Less time per wagon (the countdown knows)"},
},
held={},
unknown={},
allow={},
takeUnknown=false,
}
do
local sv=_z(X.saved.cards)==_V and X.saved.cards or{}
for k,v in _f(_z(sv.allow)==_V and sv.allow or{})do
if _z(v)=="boolean"then
aa.Cards.allow[k]=v
end
end
aa.Cards.takeUnknown=sv.takeUnknown==true
end
do
local C=aa.Cards
local function f1(v)
return _m(_o(_d(v),"[^%w]",""))
end
local qD={}
for id,aZ in _f(C.INFO)do
qD[f1(id)]=id
qD[f1(aZ[1])]=id
end
function C.idOf(v)
if _z(v)~=_Z or#v>40 then
return nil
end
local k=f1(v)
return qD[k]or qD[(_o(k,"^cards?",""))]or qD[(_o(k,"cards?$",""))]
end
function C:Count(id)
return self.held[id]or 0
end
function C:Allowed(id)
id=C.idOf(_d(id))or _d(id)
if self.allow[id]~=nil then
return self.allow[id]
end
if aa.CURSES[id]then
return false
end
if not self.INFO[id]then
return self.takeUnknown and not _b(_m(id),"curse",1,true)
end
return true
end
function C:Add(id,n,aL)
if not id then
return
end
local kL=self.held[id]or 0
self.held[id]=n or(kL+1)
if self.held[id]~=kL then
local aZ=self.INFO[id]
bh:Add("game",_c("Card %s: %s x%d (%s)",aL or"held",aZ and aZ[1]or id,self.held[id],aZ and aZ[3]or"unknown card"))
end
if aa.CURSES[id]then
aa.curses[id]=self.held[id]>0 or nil
end
end
function C:Clear()
table.clear(self.held)
table.clear(aa.curses)
end
function C:Score(id)
id=_d(id)
local aW=aa.CARD_PRIO[id]
if aW==nil then
if not self.unknown[id]then
self.unknown[id]=true
bh:Add("game","New card offered: "..id.." (skipped unless you switch it on in the Auto tab)")
if self.newToggle then
_j(self.newToggle,id)
end
end
local MV=_m(id)
return(_b(MV,"curse",1,true)and-1)or 4
end
local gK=c7.mode or"normal"
local g6=gK=="nightmare"or gK=="endlessNightmare"or gK=="hard"
if id=="KeenEye"and self:Count("KeenEye")>0 then
aW=3
elseif id=="ExtraTime"and g6 then
aW=9.5
elseif id=="LuckyShot"and g6 then
aW=7.5
elseif id=="Blackout"and aa.darkHelp then
aW=-1
end
return aW
end
function C:ReadAttributes()
local ok,at=_j(function()
return af:GetAttributes()
end)
if not ok or _z(at)~=_V then
return
end
for k,v in _f(at)do
local id=C.idOf(k)
if id then
local n=(_z(v)=="number"and v)or(v==true and 1)or(v==false and 0)or nil
if n and n~=(self.held[id]or 0)then
self:Add(id,n,"attribute")
end
end
end
local p8=aa.attr("InRun")
if self.inRun and p8==false then
self:Clear()
end
if p8~=nil then
self.inRun=p8
end
end
function C.idsIn(...)
local aw={}
local function dG(v,cg)
if _z(v)==_Z then
local id=C.idOf(v)
if id then
_a(aw,id)
end
elseif _z(v)==_V and cg<2 then
for k,x in _f(v)do
if _z(k)==_Z and(x==true or _z(x)=="number")then
dG(k,cg+1)
end
dG(x,cg+1)
end
end
end
for i=1,select("#",...)do
dG((select(i,...)),0)
end
return aw
end
end
function aa:OnCards(ak,n,a3,a4,a5,oX,fP)
local C=aa.Cards
if ak=="Offer"then
local HA=_z(fP)==_V and fP.curse
local ag,bs=1,nil
n=_s(n)or 3
if _z(oX)==_V then
for i=1,n do
local sc=oX[i]~=nil and C:Score(oX[i])or-99
if oX[i]~=nil and not C:Allowed(oX[i])then
sc=-50
end
if not bs or sc>bs then
ag,bs=i,sc
end
end
end
self.offer={ids=oX,forced=HA,best=ag,t=_g()}
self.offerAt=_g()
if aa.on("Cards")then
_H(1.6,function()
local dj=(not bs or bs<=-50)and 0 or ag
aa.fire("Cards","Pick",dj)
if dj==0 then
bh:Add("game","Skipped the card offer (nothing offered is switched on)")
_H(3,function()
if aa.attr("CardPickOpen")==true and self.offer and self.offer.t and _g()-self.offer.t<30 then
bh:Add("game","The game didn't take the skip: its own timer will pick a card")
_j(function()
am:Notify({Title="Card not skipped",Content="The game doesn't allow skipping this offer. Its own timer will pick one (switch a card on if you'd rather choose).",Duration=6})
end)
end
end)
end
local id=_z(oX)==_V and oX[dj]and _d(oX[dj])
if id then
self.offer.picked=id
C:Add(C.idOf(id)or id,nil,"picked")
end
end)
end
elseif ak=="Result"then
local of=self.offer
if not(of and of.picked)then
local ff=C.idsIn(n,a3,a4,a5,oX,fP)
if#ff>0 then
C:Add(ff[1],nil,"picked")
elseif of and _z(of.ids)==_V then
local pD=_s(n)
if pD and of.ids[pD]then
C:Add(C.idOf(_d(of.ids[pD]))or _d(of.ids[pD]),nil,"picked")
end
end
end
self.offer=nil
if aa.on("Cards")then
_H(1.5,function()
aa.fire("Cards","Done")
end)
end
end
end
function aa:Connect()
local R=self.RS and self.RS:FindFirstChild("Remotes")
self.remotes=R
if not aa.Know.synced then
_L(function()
_j(aa.Know.Sync,aa.Know)
end)
end
if not R then
return false
end
for _,a in U(self.RS:GetDescendants())do
if a:IsA("Animation")and _r(a.Name,1,4)=="Act_"then
self.ACT[a.AnimationId]=_r(a.Name,5)
end
end
local function on(ah,fn)
local r=R:FindFirstChild(ah)
if r and r:IsA("RemoteEvent")then
_a(aj,r.OnClientEvent:Connect(function(...)
local ok,ht=_j(fn,...)
if not ok then
bh:Add("error",ah..": ".._d(ht))
end
end))
end
end
on("EventFX",function(e)
if(e=="Red"or e=="Run")and self.brakeAt and _g()-self.brakeAt<20 then
return
end
self:SetEvent(e)
end)
on("LuckyShot",function(ak,m)
if _z(m)==_Z then
local ah=m
m=nil
for q in _f(cJ.set)do
if q.Name==ah then
m=q
end
end
end
m=ak=="Line"and aa.passengerOf(m)
if m then
bh:Add("game",bh:Name(m).." was shot, but Lucky Shot saved you: it is human, so it is never marked again")
_j(aa.Score.Wrong,m,"Lucky Shot")
end
end)
on("Brake",function()
self:BrakeSeen()
end)
self.found={}
for id in _d(af:GetAttribute("Found")or""):gmatch("[^,]+")do
self.found[id]=true
end
_j(function()
_a(aj,af:GetAttributeChangedSignal("Found"):Connect(function()
local ok,ht=_j(self.FoundChanged,self)
if not ok then
bh:Add("error","Found: ".._d(ht))
end
end))
end)
for _,a in U({"BrakeDown","BrakeCam"})do
_j(function()
_a(aj,af:GetAttributeChangedSignal(a):Connect(function()
if af:GetAttribute(a)then
self:BrakeSeen()
end
end))
end)
end
on("RunEvent",function(e)
self:SetEvent(e)
end)
on("Hint",function(t)
self.hintSeen=true
_j(aa.Know.Scan,aa.Know,{_d(t)})
self:OnHint(_d(t))
end)
_j(function()
local nr=af:GetAttribute("Lives")
_a(aj,af:GetAttributeChangedSignal("Lives"):Connect(function()
local v=af:GetAttribute("Lives")
if _z(v)=="number"and _z(nr)=="number"and v<nr and aa.inRun()then
self.attrSeen=true
ai:Hurt("lost a life",true)
end
nr=v
end))
_a(aj,af:GetAttributeChangedSignal("Down"):Connect(function()
if af:GetAttribute("Down")and aa.inRun()then
self.attrSeen=true
ai:Hurt("went down",true)
end
end))
end)
on("Jumpscare",function(...)
self:OnJumpscare(...)
end)
on("Scanner",function(ak,hD,m)
self:OnScan(ak,hD,m)
end)
on("Cards",function(...)
self:OnCards(...)
end)
on("Parasite",function(ak,_,to,_,Bg)
if ak=="Hop"then
local m=aa.passengerOf(to)
self.parasite={to=m,land=_g()+(_s(Bg)or .8)}
for pm,mk in _f(self.marks)do
if mk.case=="Hitchhiker"then
self.marks[pm]=nil
end
end
elseif ak=="Die"or ak=="Off"then
self.parasite=nil
end
end)
do
local sc=R:FindFirstChild("Scavenge")
if sc and sc:IsA("RemoteEvent")then
_a(aj,sc.OnClientEvent:Connect(function(dN)
if not aa.on("Scavenge")or _J(dN)~="Vector3"or aa.paused then
return
end
_L(function()
local t0=_g()
while _g()-t0<5 do
local r=aa.root()
if not r or(r.Position-dN).Magnitude<5 then
break
end
aa.walk(dN)
_S(.25)
end
sc:FireServer()
end)
end))
end
end
on("PartyUI",function(t)
_j(aa.Queue.OnPartyUI,aa.Queue,t)
end)
_a(aj,af:GetAttributeChangedSignal("Phase"):Connect(function()
if aa.attr("Phase")=="Watching"then
aa.watchAt=_g()
_j(ab.Ledger.Fresh,aa.watchAt)
end
end))
return true
end
function aa:Poll()
local ac=cJ:List()
local ad=_g()
if not self.remotes and ad-(self.connectTry or 0)>5 then
self.connectTry=ad
if _j(self.Connect,self)and self.remotes then
bh:Add("game","Connected to the game's events")
end
end
_j(aa.Cards.ReadAttributes,aa.Cards)
self.pollN=(self.pollN or 0)+1
local xz=self.pollN%2==0
local tc=0
local lS,kT=0,0
for _,m in U(ac)do
if m:GetAttribute("NoFaceMirror")then
tc=tc+1
end
if m:GetAttribute(_4)=="Watch"then
kT=kT+1
if m:FindFirstChild("Watch",true)then
lS=lS+1
end
end
end
if lS>0 then
self.watchProp=true
end
for _,m in U(ac)do
local av=m:GetAttribute(_4)
if av=="Dead"then
self.marks[m]=nil
elseif m.Name=="Chaser"or m.Name=="Crawler"then
self:Mark(m,m.Name=="Chaser"and"The Runner"or"Ceiling Crawler",m.Name=="Chaser"and"The Runner"or"Ceiling Crawler",3.5)
else
for k,aZ in _f(self.SURE_ATTR)do
if m:GetAttribute(k)and not(k=="NoFaceMirror"and(tc>=2 or self.event=="Parasite"))then
self:Mark(m,aZ[1],aZ[2],3.3,2)
end
end
if av~=nil then
local i0=self.idle0[m]
if i0==nil then
self.idle0[m]=av
elseif i0~=av and self.event=="Off"then
self:Mark(m,"Switched from ".._d(i0).." to ".._d(av),"Idle Swap",3.2)
end
end
if av=="Watch"and not m:FindFirstChild("Watch",true)then
if self.watchProp and lS>0 and lS<kT then
self:Mark(m,"Checks a watch that isn't there","Phantom Watch",3.2)
elseif self.watchProp then
self:Mark(m,"Checks a watch that isn't there","Phantom Watch",2.4)
end
end
if xz then
local ef=0
for _,d in U(aa.Desc(m))do
if d:IsA("Decal")then
if _b(d.Name,"BackFace",1,true)then
self:Mark(m,"Face on the back of the head","Back of the Head",3.3)
elseif d.Name=="FaceLines"then
ef=ef+1
end
elseif d:IsA("Accessory")and self.event=="Off"then
local cv=self.HatOff(m,d)
local ho=self.hatOff
if cv then
ho[d]=ho[d]or ad
if ad-ho[d]>=2 then
self:Mark(m,_c("Its %s is not sitting where it is worn (%.1f studs off)",self.HatName(d),cv),nil,2.6,2)
if self.marks[m]then
self.marks[m].src="prop"
end
end
else
ho[d]=nil
end
elseif d.Name=="AfterglowShell"then
self:Mark(m,"Glowing shell around the body","Afterglow",3.2)
elseif d:IsA("SurfaceGui")and d.Name=="NameGui"then
self:Mark(m,"Writes your name","Familiar Handwriting",3.5)
elseif d:IsA("Sound")and d.IsPlaying and self.SURE_SOUND[d.Name]and self.event=="Off"then
local im=self.SURE_SOUND[d.Name]
self:Mark(m,im[1],im[2],3.2)
end
end
if ef>=2 and self.event=="Off"then
self:Mark(m,"A second face",nil,3.2)
end
end
local h9=m:FindFirstChildOfClass("Humanoid")
local an=h9 and h9:FindFirstChildOfClass("Animator")
if an then
for _,tr in U(an:GetPlayingAnimationTracks())do
local ah=tr.Animation and self.ACT[tr.Animation.AnimationId]
if ah=="Lunge"and self.lostAt and ad-self.lostAt<12 then
if self.jumper~=m then
self.jumper,self.jumperAt=m,ad
bh:Add("learn",bh:Name(m).." lunged at you after the loss: that one was the anomaly")
end
elseif ah and not self.EVENT_ACTS[ah]then
self:Mark(m,"Plays the tell animation "..ah,bB[ah]and ah or nil,3.2)
elseif ah=="Stand"and self.event=="Off"and aa.watching()then
self:Mark(m,"Stands up when nobody should",nil,3)
end
end
end
end
end
local p=self.parasite
if p and p.to and not p.told and ad>=p.land then
self:Mark(p.to,"The parasite is in this body","Hitchhiker",3.5,10)
p.told=true
end
for m,mk in _f(self.marks)do
if ad-mk.t>mk.hold or not m.Parent then
self.marks[m]=nil
end
end
if not aa.inRun()and self.remotes then
table.clear(self.curses)
end
end
aa.W=_q({},{__mode="k"})
aa.BODY={
Head=true,UpperTorso=true,LowerTorso=true,LeftUpperArm=true,LeftLowerArm=true,LeftHand=true,
RightUpperArm=true,RightLowerArm=true,RightHand=true,LeftUpperLeg=true,LeftLowerLeg=true,LeftFoot=true,
RightUpperLeg=true,RightLowerLeg=true,RightFoot=true,
Torso=true,["Left Arm"]=true,["Right Arm"]=true,["Left Leg"]=true,["Right Leg"]=true,
}
aa.DEFAULT_FACE="93120045283158"
aa.KNOWN_CAR={Windows=true,Seats=true,Lights=true,tekerlek=true,SeatSpots=true,SideDoors=true,LightsPlot=true,DoorLight=true,
Gangway=true,Floors=true,BaseSubway=true,LightNeon=true,DoorsForPlayer=true,Numbers=true,Tutunma=true,EndCaps=true,Passengers=true}
aa.KNOWN_CAM={AudioListener=true,Reflections=true,FlashlightFill=true,TunnelLights=true}
function aa.calm()
return aa.event=="Off"and _g()-(aa.eventAt or-99)>3
end
function aa.dead(m)
return m:GetAttribute(_4)=="Dead"
end
function aa:Clue(m,aD,bX,de,fy)
local w=self.W[m]
if not w or w.hit or aa.dead(m)then
return
end
if not w.settled and de<3.3 then
return
end
self:Mark(m,aD,bX,de,fy or 20)
end
function aa:Watch(m)
if self.W[m]or not m:IsA(_Y)or not m:FindFirstChildOfClass("Humanoid")then
return
end
local w={t0=_g(),cons={},car=m.Parent,sizes={},idle=m:GetAttribute(_4),vanished={},bites=0}
self.W[m]=w
local function c(bM,fn)
_a(w.cons,bM:Connect(function(...)
_j(fn,...)
end))
end
local function rG(d)
if d:IsA(_T)and aa.BODY[d.Name]and d.Parent==m then
local sz,tr,yW=d.Size,d.Transparency,d.Color
c(d:GetPropertyChangedSignal("Size"),function()
if _k(d.Size.Magnitude-sz.Magnitude)/sz.Magnitude>.04 then
aa:Clue(m,d.Name.." changes size",d.Name==_0 and"Balloon Head"or nil,3.2)
end
end)
c(d:GetPropertyChangedSignal("Transparency"),function()
if d.Transparency>=.9 and tr<.5 then
w.vanished[d]=_g()
local n=0
for _,t in _f(w.vanished)do
if _g()-t<1 then
n=n+1
end
end
if n<=4 then
aa:Clue(m,"A limb turns invisible",nil,3.4)
else
aa.marks[m]=nil
end
elseif _k(d.Transparency-tr)>.3 then
aa:Clue(m,d.Name.." fades","See-Through",2.2)
end
end)
c(d:GetPropertyChangedSignal("Color"),function()
if(_x(d.Color.R,d.Color.G,d.Color.B)-_x(yW.R,yW.G,yW.B)).Magnitude>.08 then
_H(.8,function()
aa:Clue(m,"Skin changes colour","Cold Skin",2.8)
end)
end
end)
local cX=d:FindFirstChildWhichIsA(_3)
if cX then
local ms=cX.Scale
c(cX:GetPropertyChangedSignal("Scale"),function()
if _k(cX.Scale.Magnitude-ms.Magnitude)/ms.Magnitude>.04 then
aa:Clue(m,d.Name.." changes size",d.Name==_0 and"Balloon Head"or nil,3.2)
end
end)
end
elseif d:IsA(_T)and d.Name~=_U then
local sz=d.Size
c(d:GetPropertyChangedSignal("Size"),function()
if d.Size.Magnitude<sz.Magnitude*.97 then
w.ateAt=w.ateAt or _g()
elseif d.Size.Magnitude>sz.Magnitude*1.03 then
if d:FindFirstAncestor("Bag")or _r(d.Name,1,3)=="Bag"then
aa:Clue(m,"The bag breathes","Breathing Luggage",3.4)
else
aa:Clue(m,d.Name.." swells",nil,2.2)
end
end
end)
local cX=d:FindFirstChildWhichIsA(_3)
if cX then
local ms=cX.Scale
c(cX:GetPropertyChangedSignal("Scale"),function()
if cX.Scale.Magnitude<ms.Magnitude*.97 then
w.ateAt=w.ateAt or _g()
end
end)
end
elseif(d:IsA("Shirt")or d:IsA("Pants"))then
c(d.Changed,function()
_H(.8,function()
aa:Clue(m,"Clothes change",nil,3.0)
end)
end)
elseif d:IsA("Decal")and d:FindFirstAncestor(_0)then
local tr=d.Transparency
c(d:GetPropertyChangedSignal("Transparency"),function()
if _k(d.Transparency-tr)>.3 then
_H(.8,function()
aa:Clue(m,"Face changes",nil,3.0)
end)
end
end)
c(d:GetPropertyChangedSignal("Texture"),function()
_H(.8,function()
aa:Clue(m,"Face changes",nil,3.0)
end)
end)
elseif d:IsA("Sound")then
c(d.Played,function()
local im=aa.SURE_SOUND[d.Name]
if im and aa.calm()then
aa:Clue(m,im[1],im[2],3.3)
end
end)
end
end
for _,d in U(m:GetDescendants())do
rG(d)
end
c(m.DescendantAdded,function(d)
rG(d)
if d:IsA(_T)then
task.defer(function()
aa:Ghosts(m)
end)
end
if _g()-w.t0<2 then
return
end
if d:IsA("SurfaceGui")and d.Name=="NameGui"then
aa:Clue(m,"Writes your name","Familiar Handwriting",3.5)
elseif(d:IsA("Decal")or d:IsA("Texture"))and d:FindFirstAncestor(_0)then
_H(.8,function()
if d.Parent then
aa:Clue(m,"Face flashes",nil,3.0)
end
end)
elseif d:IsA(_2)or d:IsA("Beam")or d:IsA("Trail")then
aa:Clue(m,"Gives off something strange",nil,1.6)
elseif d:IsA(_T)and d.Parent==m and(aa.BODY[d.Name]or _b(d.Name,"Arm")or _b(d.Name,"Hand")or _b(d.Name,"Leg"))then
aa:Clue(m,"Grows an extra limb","Extra Hand",3.4)
end
end)
c(m.AttributeChanged,function(k)
if k==_4 and aa.dead(m)then
w.deadAt=_g()
end
end)
_H(1.5,function()
aa:Ghosts(m)
end)
end
function aa:Ghosts(m)
local w=self.W[m]
if not w or not m.Parent or not aa.calm()then
return
end
local aC,o2,nX={},0,0
for _,p in U(aa.Desc(m))do
if p:IsA(_T)and p.Name~=_U then
if aa.BODY[p.Name]then
aC[p.Name]=(aC[p.Name]or 0)+1
if aC[p.Name]>1 then
o2=o2+1
end
end
if p.Transparency>.05 and p.Transparency<.95 then
nX=nX+1
end
end
end
if o2>=2 or nX>=3 then
self:Clue(m,"See-through copies on the body","Afterimage",3.3)
end
end
function aa:Unwatch(m)
local w=self.W[m]
if w then
for _,cn in U(w.cons)do
_j(cn.Disconnect,cn)
end
self.W[m]=nil
end
end
function aa:Settle(m,w)
if w.settled then
return
end
local ie=_g()-w.t0
if ie<1.5 then
return
end
local h9=m:FindFirstChildOfClass("Humanoid")
local an=h9 and h9:FindFirstChildOfClass("Animator")
local tr
for _,t in U(an and an:GetPlayingAnimationTracks()or{})do
if t.Looped then
tr=t
break
end
end
if not tr or tr.Speed==0 or tr.Length<=0 or ie>8 then
w.settled=true
return
end
local p=tr.TimePosition
if w.lastTP then
local dp=p-w.lastTP
if dp<0 then
dp=dp+tr.Length
end
w.played=(w.played or 0)+dp
end
w.lastTP=p
if(w.played or 0)>=tr.Length then
w.settled=true
end
end
function aa.relPos(m,ah)
local ut=m:FindFirstChild(_W)or m:FindFirstChild("Torso")or m:FindFirstChild(_U)
local p=m:FindFirstChild(ah)
if ut and p and p:IsA(_T)then
return ut.CFrame:PointToObjectSpace(p.Position)
end
return nil
end
function aa:Deep()
local ac=cJ:List()
local ad=_g()
local p6=aa.attr("LaneZ")
local jW=aa.event=="UpsideDown"or ad-(aa.eventAt or-99)<3
local me=af.Character
local bV={}
local JU,Fn=_v.CurrentCamera,_v:FindFirstChild("Runs")
local g8={}
for _,m in U(ac)do
if not(JU and m:IsDescendantOf(JU))and(not Fn or m:IsDescendantOf(Fn))then
_a(g8,m)
end
end
ac=g8
local tL=0
for _,m in U(ac)do
local r=m:FindFirstChild(_U)
if r and r.CFrame.UpVector.Y<-.3 then
tL=tL+1
end
end
if tL>=2 then
jW=true
end
local iQ,oK=0,0
for _,m in U(ac)do
local Lp,KO=m:FindFirstChild(_0),m:FindFirstChild(_W)or m:FindFirstChild("Torso")
if Lp and KO and KO:IsA(_T)and Lp:IsA(_T)and not KO.CastShadow and not Lp.CastShadow then
iQ=iQ+1
end
for _,d in U(aa.Desc(m))do
if d:IsA(_Y)and d.Name==_Y and not d:FindFirstChild(_0)then
oK=oK+1
break
end
end
end
local eX=#ac>=3
for _,m in U(ac)do
self:Watch(m)
local w=self.W[m]
if w and not aa.dead(m)and m.Name~="Chaser"and m.Name~="Crawler"then
self:Settle(m,w)
bV[w.car]=bV[w.car]or{}
_a(bV[w.car],m)
local hd,ut,dq=m:FindFirstChild(_0),m:FindFirstChild(_W)or m:FindFirstChild("Torso"),m:FindFirstChild(_U)
if dq and p6 and not jW and aa.calm()and _k(dq.Position.Z-p6)>2.5 then
local lW=p6>dq.Position.Z and 1 or-1
if dq.CFrame.LookVector.Z*lW<-.5 then
self:Clue(m,"Faces the wrong way","Wrong Way Round",2.9)
end
end
local aS={}
for _,d in U(m:GetChildren())do
if d:IsA(_T)and aa.BODY[d.Name]then
aS[d.Name]=(aS[d.Name]or 0)+1
if aS[d.Name]==2 then
self:Clue(m,"Has an extra "..d.Name,"Extra Hand",3.4)
end
end
end
if dq and not jW then
if dq.CFrame.UpVector.Y<-.3 then
self:Clue(m,"Hangs upside down",aa.event=="Empty"and"Ceiling Crawler"or nil,3.2)
end
w.y0=w.y0 or dq.Position.Y
if dq.Position.Y-w.y0>3 then
self:Clue(m,aa.event=="Empty"and"Up on the ceiling"or"Floats out of its seat",aa.event=="Empty"and"Ceiling Crawler"or nil,aa.event=="Empty"and 3.4 or 2.8)
end
end
if dq then
if jW then
w.p0=nil
end
w.p0=w.p0 or dq.Position
local be=((dq.Position-w.p0)*_x(1,0,1)).Magnitude
local ev=aa.event
if(ev=="Red"or ev=="Run"or ev=="Brake")and be>4 then
self:Clue(m,"Runs at you","Dead Stop",3.5)
elseif be>2 and not(aa.lostAt or aa.attr("Down"))and aa.calm()then
self:Clue(m,"Moved seats","Seat Thief",3.1)
end
end
if ut and hd and ut:IsA(_T)and not ut.CastShadow and not hd.CastShadow and iQ<3 then
self:Clue(m,"Casts no shadow",nil,iQ==1 and((eX and w.settled)and 3.4 or 3.0)or 2.4)
end
for _,d in U(aa.Desc(m))do
if d:IsA("SurfaceGui")and d.Parent and d.Parent:IsA(_T)and hd and(d.Parent.Name=="Screen"or _b(d.Parent:GetFullName(),"Phone",1,true))then
local n=d.Parent.CFrame:VectorToWorldSpace(Vector3.FromNormalId(d.Face))
if n:Dot((hd.Position-d.Parent.Position).Unit)<-.3 then
self:Clue(m,"Phone held backwards","Wrong Screen",2.9)
end
elseif d:IsA("TextLabel")or d:IsA("TextBox")then
local tx=_m(d.Text)
if#tx>2 and(_b(tx,_m(af.Name),1,true)or _b(tx,_m(af.DisplayName),1,true))then
self:Clue(m,"Writes your name","Familiar Handwriting",3.5)
end
elseif d:IsA("ImageLabel")and d:FindFirstAncestorOfClass("SurfaceGui")then
if _b(d.Image,"AvatarHeadShot",1,true)and _s(_i(d.Image,"[?&]id=(%d+)"))==af.UserId then
self:Clue(m,"Phone shows your own face","Caller ID",3.5)
end
elseif d:IsA("ViewportFrame")and d:FindFirstAncestorOfClass("SurfaceGui")then
self:Clue(m,"Phone shows you","Live Feed",2.9)
elseif d:IsA("Light")and d.Parent and aa.BODY[d.Parent.Name]then
self:Clue(m,"Body glows","Afterglow",2.9)
elseif d:IsA(_Y)and d~=m and aa.isCopy(d)then
self:Clue(m,"A copy leans out of it","Out of Body",3.0)
elseif d:IsA(_Y)and d.Name==_Y and oK<3 then
self:Clue(m,"Something hidden in its things","Carry-On",oK==1 and((eX and w.settled)and 3.4 or 3.1)or 2.6)
elseif d:IsA("Decal")and d:FindFirstAncestor(_0)and aa.event=="Doppelganger"and d.Face==Enum.NormalId.Front
and not _b(d.Texture,aa.DEFAULT_FACE,1,true)then
self:Clue(m,"Wears your face","Doppelganger",3.5)
elseif d:IsA("FaceControls")and aa.event=="Doppelganger"then
self:Clue(m,"Wears your face","Doppelganger",3.5)
end
end
if m:GetAttribute(_4)=="PhoneCall"and not jW then
local DY,bx=m:FindFirstChild("Phone_Speaker",true),m:FindFirstChild("Phone_Body",true)
if DY and bx and DY:IsA(_T)and bx:IsA(_T)and DY.Position.Y<bx.Position.Y-.15 then
self:Clue(m,"Phone held upside down","Wrong Way Up",2.9)
end
end
if me then
local aN,dF={},0
for _,a in U(me:GetChildren())do
if a:IsA("Accessory")then
aN[a.Name]=true
end
end
for _,a in U(m:GetChildren())do
if a:IsA("Accessory")and aN[a.Name]then
dF=dF+1
end
end
local s1,s2=me:FindFirstChildOfClass("Shirt"),m:FindFirstChildOfClass("Shirt")
local p1,p2=me:FindFirstChildOfClass("Pants"),m:FindFirstChildOfClass("Pants")
local tV=s1 and s2 and p1 and p2 and s1.ShirtTemplate~=""and s1.ShirtTemplate==s2.ShirtTemplate and p1.PantsTemplate==p2.PantsTemplate
if dF>=2 or tV then
self:Clue(m,"Dressed like you","Doppelganger",3.5)
end
end
if m:GetAttribute(_4)=="Sandwich"and w.bites>=2 and not w.ateAt and aa.Food.Lunch(m)then
self:Clue(m,"Bites but the food never shrinks","Endless Lunch",3.4)
end
self:HookBites(m,w)
if not jW then
self:Posture(m,w,hd)
_j(self.Tok.Collect,self.Tok,m,w)
_j(self.Tok.Frozen,self.Tok,m,w)
end
if aa.event=="Off"then
self:EventSample(m,w,ad)
end
end
end
for _,ms in _f(bV)do
self:EventJudge(ms,ad)
if aa.event=="Off"and not jW then
_j(self.Tok.Judge,self.Tok,ms)
end
end
local r=aa.root()
aa.myLast=r and r.Position or nil
self:SoulLeak()
self:Reflections(ac)
if self.pollN and self.pollN%10==0 then
self:Unknown()
end
for m in _f(self.W)do
if not m.Parent then
self:Unwatch(m)
end
end
end
aa.Tok={np=0,nn=0,tok={},base={},caseOf={},other={np=0,nn=0,tok={},n=0},On=X.saved.tokOn~=false,Research=X.saved.tokResearch==true,MIN_NORMALS=5,
FEAT={
neckLong={"neck"},headOffset={"headOff"},owlNeck={"headYaw"},lookUp={"pitchUp"},headSize={"headScale",true},
headPulse={"headPulse"},longArm={"reach"},uneven={"armAsym",false,"legAsym"},wristBend={"wrist"},
wristWobble={"wristVar"},armCurl={"armBend"},legFold={"legFold",true},tall={"height"},hover={"float"},
twitch={"spike"},stutter={"stutter"},running={"speed"},lookAround={"yawVar"},unseenMove={"shift"},
seeThrough={"transp"},glow={"glow"},skinOdd={"skinDist"},
}}
do
local TK=aa.Tok
local J8={}
for _,j0 in U(j8)do
J8[j0[1]]=j0[2]
end
function TK.digits(id)
return _i(_d(id or""),"(%d+)%D*$")or""
end
function TK.clean(s)
return(_o(_d(s or""),"[=~|@;,\n]",""))
end
function TK:Collect(m,w)
if aa.event~="Off"or not w.settled then
return
end
local ad=_g()
w.tok=w.tok or{}
w.tokN=w.tokN or{}
w.jm=w.jm or{}
local t={}
if ad-(w.jmAt or 0)>=.4 then
w.jmAt=ad
local gW=(_s(m:GetAttribute("GestureUntil"))or 0)>(_s(_v.DistributedGameTime)or _A)
if not gW then
w.jmSecs=(w.jmSecs or 0)+.4
for _,d in U(aa.Desc(m))do
if d:IsA("Motor6D")then
local ok,gO=_j(function()
local _,a=d.Transform:ToAxisAngle()
return _C(a)
end)
if ok and gO==gO then
local r=w.jm[d.Name]or{lo=gO,hi=gO}
w.jm[d.Name]=r
r.lo,r.hi=_l(r.lo,gO),_e(r.hi,gO)
end
end
end
end
end
if ad-(w.tokAt or 0)<1 then
return
end
w.tokAt=ad
local av=m:GetAttribute(_4)
if _z(av)==_Z then
w.idleName=av
end
local h9=m:FindFirstChildOfClass("Humanoid")
local an=h9 and h9:FindFirstChildOfClass("Animator")
local Iv,AM=.2,nil
local GQ,eO=_j(function()
return an and an:GetPlayingAnimationTracks()
end)
for _,tr in U(GQ and _z(eO)==_V and eO or{})do
local id=tr.Animation and tr.Animation.AnimationId
if id and id~=""and not aa.ACT[id]and tr.WeightCurrent>.2 then
t["a:"..TK.digits(id)]=true
if tr.WeightCurrent>Iv then
Iv,AM=tr.WeightCurrent,TK.digits(id)
end
end
end
if _z(av)~=_Z and AM and not w.idleName then
w.idleName="anim"..AM
end
local hd=m:FindFirstChild(_0)
for _,d in U(hd and hd:GetChildren()or{})do
if d:IsA("Decal")and _m(d.Name)~="flash"then
t["face:"..TK.digits(d.Texture)]=true
end
end
for _,a in U(m:GetChildren())do
if a:IsA("Accessory")or a:IsA("Tool")then
local cX,mO="",{}
for _,d in U(a:GetDescendants())do
if d:IsA("MeshPart")then
cX=TK.digits(d.MeshId)
_a(mO,TK.digits(d.TextureID))
elseif d:IsA(_3)then
cX=TK.digits(d.MeshId)
_a(mO,TK.digits(d.TextureId))
elseif d:IsA("Decal")or d:IsA("Texture")then
_a(mO,TK.digits(d.Texture))
elseif(d:IsA("TextLabel")or d:IsA("TextBox"))and d.Text~=""then
local tx=_r(d.Text,1,16)
if _b(_m(tx),_m(af.Name),1,true)then
tx="you"
end
_a(mO,TK.clean(tx))
end
end
_t(mO)
local ak=TK.clean(_m(_o(a.Name,"[%d_%s]+","")))..":"..cX
t["acc:"..ak]=true
t["print:"..ak..":".._h(mO,"+")]=true
end
end
for _,d in U(aa.Desc(m))do
if d:IsA("ImageLabel")and d:FindFirstAncestorOfClass("SurfaceGui")then
local Iq=_i(d.Image,"[?&]id=(%d+)")
t["img:"..(Iq and(_s(Iq)==af.UserId and"you"or"avatar")or TK.digits(d.Image))]=true
elseif d:IsA("Sound")and d.IsPlaying then
t["snd:"..TK.clean(d.Name)]=true
end
end
_j(function()
for k in _f(aa.Novel.SigOf(m,{}))do
if _r(k,1,3)=="fx:"then
t[k]=true
end
end
end)
for k in _f(t)do
w.tok[k]=true
w.tokN[k]=(w.tokN[k]or 0)+1
end
end
function TK:Counts(t)
local e,o=self.tok[t],self.other.tok[t]
return(e and e[1]or 0)+(o and o[1]or 0),(e and e[2]or 0)+(o and o[2]or 0)
end
function TK:Totals()
return self.np+self.other.np,self.nn+self.other.nn
end
function TK:Weight(t)
local p,n=self:Counts(t)
local np,nn=self:Totals()
if p==0 and n==0 then
local ak=_i(t,"^print:([^:]+:[^:]*):")
local ke=ak and self.tok["acc:"..ak]
if ke and ke[2]>=6 and self.nn>=25 and self:Variety(ak)<=2 then
return 2.2,0,0,true
end
return nil
end
return _B(math.log(((p+.5)/(np+1))/((n+.5)/(nn+1))),-3,4),p,n
end
function TK:Variety(ak)
if not self.kv then
self.kv={}
for t,e in _f(self.tok)do
local k=e[2]>0 and _i(t,"^print:([^:]+:[^:]*):")
if k then
self.kv[k]=(self.kv[k]or 0)+1
end
end
end
return self.kv[ak]or 0
end
function TK:NameTokens(oL,ah)
local n=0
for t in _f(oL)do
local _,tn=self:Counts(t)
if tn<=1 then
self.caseOf[t]=TK.clean(ah)
n=n+1
end
end
return n
end
function TK:Text(t)
local ak,v=_i(t,"^(%w+):(.*)$")
if ak=="a"then
return"an animation only anomalies have played"
elseif ak=="face"then
return"a face only anomalies have had"
elseif ak=="print"then
local nm=_i(v,"^([^:]+)")
return"its ".._d(nm).." looks different (a print normal passengers don't have)"
elseif ak=="acc"then
return"wears a ".._d(_i(v,"^([^:]+)")).." only anomalies have worn"
elseif ak=="img"then
return"a screen picture only anomalies have shown"
elseif ak=="snd"then
return"a sound only anomalies have made ("..v..")"
elseif ak=="dif"then
local k,wh=_i(v,"^(.-)>(.*)$")
return"differs from everyone else in a way only anomalies have (".._d(k or v).." on its ".._d(wh or"body")..")"
elseif ak=="fx"then
local xA,nm=_i(v,"^([^:]+):([^@]*)")
return"gives off ".._d(nm or v).." (".._d(xA).."), only anomalies have"
end
return t
end
function TK:Judge(ac)
local np,nn=self:Totals()
if not self.On or np<2 or#ac<2 then
return
end
local Hz={}
for _,m in U(ac)do
local w=aa.W[m]
for t in _f(w and w.tok or{})do
Hz[t]=(Hz[t]or 0)+1
end
end
for _,m in U(ac)do
local w=aa.W[m]
local ag,bw,bp,bn,fF=nil,0,0,0,false
for t in _f(w and w.tok or{})do
if(Hz[t]==1 or#ac<3)and(not w.tokN or(w.tokN[t]or 0)>=2)then
local wt,p,n,g=self:Weight(t)
if wt and wt>bw then
ag,bw,bp,bn,fF=t,wt,p,n,g
end
end
end
local de
if ag and not fF and bp>=2 and bn==0 and bw>=3 and nn>=40 then
de=3.0
elseif ag and bw>=2 and(fF or(bn==0 and(bp>=2 or _r(ag,1,2)=="a:"or _r(ag,1,4)=="snd:"))or(bn==1 and bp>=3))then
de=2.5
end
if de and not aa.dead(m)then
local cn=self.caseOf[ag]
aa:LearnedMark(m,(cn and(cn..": ")or"Learned: ")..self:Text(ag),de,cn and bB[cn]and cn or nil)
w.tokFlag=ag
end
end
end
function TK:Add(t,i)
self.kv=nil
local e=self.tok[t]
if not e then
e={0,0}
self.tok[t]=e
end
e[i]=e[i]+1
end
function TK:Push(k,hi,lo)
local b=self.base[k]or{hi={},lo={}}
self.base[k]=b
_a(b.hi,_p(hi*1000+.5)/1000)
_a(b.lo,_p(lo*1000+.5)/1000)
while#b.hi>30 do
_u(b.hi,1)
_u(b.lo,1)
end
end
function TK:LearnNormal(av,D3,w)
if _z(av)~=_Z then
return
end
av=TK.clean(av)
local hi,lo={},{}
for _,ar in U(D3 or{})do
for k,v in _f(ar.f or{})do
if _z(v)=="number"and v==v and _k(v)<1e6 then
hi[k],lo[k]=_e(hi[k]or-_A,v),_l(lo[k]or _A,v)
end
end
end
for k,v in _f(hi)do
self:Push(av.."@"..k,v,lo[k])
end
if w and w.jm and(w.jmSecs or 0)>=6 then
for j,r in _f(w.jm)do
local mv=r.hi-r.lo
self:Push(av.."@jm:"..TK.clean(j),mv,mv)
end
end
if next(hi)or(w and w.jm)then
self.base["#"..av]=(self.base["#"..av]or 0)+1
end
end
function TK:Normals(av)
return _z(av)==_Z and self.base["#"..TK.clean(av)]or 0
end
function TK:Limits(av,k)
if _z(av)~=_Z then
return nil
end
local b=self.base[TK.clean(av).."@"..k]
if not b or#b.hi<self.MIN_NORMALS then
return nil
end
local hi,lo=_K(b.hi),_K(b.lo)
_t(hi)
_t(lo)
local kU=J8[k]or .05
local iz,Cq,iy,B7=hi[#hi],hi[_N(#hi/2)],lo[1],lo[_N(#lo/2)]
return iz+_e(.25*(iz-Cq),.1*_k(iz),kU),iy-_e(.25*(B7-iy),.1*_k(iy),kU),iy
end
function TK:Gate(s,f,av)
if not self.On or _z(av)~=_Z then
return
end
local dm=self:Normals(av)>=self.MIN_NORMALS
for a8,Em in _f(self.FEAT)do
local v0=s[a8]
if _z(v0)=="number"and v0>0 then
local jP,Cd=true,false
for i=1,#Em,2 do
local k,wC=Em[i],Em[i+1]
local v=f[k]
local iA,oW=self:Limits(av,k)
if iA and _z(v)=="number"then
Cd=true
if v>iA or(wC and v<oW)then
jP=false
end
end
end
if Cd and jP then
s[a8]=0
elseif not dm then
s[a8]=v0*.8
end
end
end
end
function TK:Frozen(m,w)
if not self.On or aa.event~="Off"or(w.jmSecs or 0)<8 or not w.jm or not w.idleName then
return
end
for j,r in _f(w.jm)do
local _,_,iy=self:Limits(w.idleName,"jm:"..TK.clean(j))
local mv=r.hi-r.lo
if iy and iy>=3 and mv<iy*.35 and mv<1.5 then
aa:Clue(m,"Part of it doesn't move ("..j.."), unlike every normal "..w.idleName.." passenger",nil,2.7,10)
return
end
end
end
function TK:LearnWagon(az,dN,f3)
local function b4(au,i)
local w=az.gw and az.gw[au]
for t in _f(w and w.tok or{})do
self:Add(t,i)
end
if i==1 then
self.np=self.np+1
else
self.nn=self.nn+1
if w and w.tokFlag then
self:Add(w.tokFlag,2)
self:Add(w.tokFlag,2)
bh:Add("learn","'"..self:Text(w.tokFlag).."' was on a normal passenger: trusted much less now")
w.tokFlag=nil
end
self:LearnNormal(w and w.idleName or(az.idles and az.idles[au]),az.samples and az.samples[au],w)
end
end
if dN~=nil then
b4(dN,1)
end
for _,k in U(f3)do
b4(k,2)
end
local n=0
for _ in _f(self.tok)do
n=n+1
end
if n>5000 then
for t,e in _f(self.tok)do
if e[1]==0 and e[2]<=1 then
self.tok[t]=nil
end
end
end
if self.Research and dN~=nil then
_j(self.Log,self,az,dN,f3)
end
end
function TK:Log(az,dN,f3)
if _z(X.writefile)~="function"then
return
end
local w=az.gw and az.gw[dN]
local ay={}
for _,k in U(f3)do
local ow=az.gw and az.gw[k]
for t in _f(ow and ow.tok or{})do
ay[t]=true
end
end
local aG={os.date("%H:%M:%S").._c(" wagon %s · anomaly %s (%s)",_d(az.number or"?"),_d(az.names and az.names[dN]or"?"),_d(w and w.idleName or"?"))}
local bq={}
for t in _f(w and w.tok or{})do
if not ay[t]then
_a(bq,t)
end
end
_t(bq)
_a(aG,"  only on it: "..(#bq>0 and _h(bq,", ")or"nothing"))
local dK={}
for _,ar in U(az.samples and az.samples[dN]or{})do
for k,v in _f(ar.f or{})do
local iA,oW=self:Limits(w and w.idleName,k)
if iA and _z(v)=="number"and(v>iA or v<oW)and not dK[k]then
dK[k]=_c("%s %.2f (normal %.2f..%.2f)",k,v,oW,iA)
end
end
end
for j,r in _f(w and w.jm or{})do
local _,_,iy=self:Limits(w.idleName,"jm:"..TK.clean(j))
if iy and r.hi-r.lo<iy*.5 then
dK["jm:"..j]=_c("%s barely moves (%.1f deg, normals at least %.1f)",j,r.hi-r.lo,iy)
end
end
local ol={}
for _,v in _f(dK)do
_a(ol,v)
end
_a(aG,"  outside normal range: "..(#ol>0 and _h(ol,"; ")or"nothing"))
local qb={}
for _,k in U(f3)do
local ow=az.gw and az.gw[k]
_a(qb,_d(ow and ow.idleName or"?"))
end
_a(aG,"  normals: ".._h(qb,", "))
local a6="FindTheAnomalyHub/research"
if _z(X.isfolder)=="function"and _z(X.makefolder)=="function"and not X.isfolder(a6)then
_j(X.makefolder,_1)
_j(X.makefolder,a6)
end
local jy=a6.."/"..os.date("%Y-%m-%d")..".txt"
local bx=_h(aG,"\n").."\n"
if _z(X.appendfile)=="function"and _z(X.isfile)=="function"and X.isfile(jy)then
X.appendfile(jy,bx)
else
X.writefile(jy,bx)
end
end
function TK:Export()
local kV={_c("%d,%d",self.np,self.nn)}
for t,e in _f(self.tok)do
if not _b(t,"[=~|]")and(e[1]>0 or e[2]>1)then
local cn=self.caseOf[t]
_a(kV,_c("%s=%d=%d",t,e[1],e[2])..(cn and("="..cn)or""))
end
end
local aW={}
for k,b in _f(self.base)do
if not _b(k,"[=~|]")then
if _z(b)=="number"then
_a(aW,k.."="..b)
else
_a(aW,k.."=".._h(b.hi,";").."=".._h(b.lo,";"))
end
end
end
return _h(kV,"~").."|".._h(aW,"~")
end
function TK:Import(kV,aW)
if kV and kV~=""then
local fU=_D(kV,"~")
local Ms=_D(fU[1]or"",",")
self.np,self.nn,self.tok,self.caseOf=_s(Ms[1])or 0,_s(Ms[2])or 0,{},{}
self.kv=nil
for i=2,#fU do
local b=_D(fU[i],"=")
if#b==3 or#b==4 then
self.tok[b[1]]={_s(b[2])or 0,_s(b[3])or 0}
self.caseOf[b[1]]=b[4]
end
end
end
if aW and aW~=""then
self.base={}
for _,fE in U(_D(aW,"~"))do
local b=_D(fE,"=")
if#b==2 then
self.base[b[1]]=_s(b[2])or 0
elseif#b==3 then
local hi,lo={},{}
for _,v in U(_D(b[2],";"))do
_a(hi,_s(v)or 0)
end
for _,v in U(_D(b[3],";"))do
_a(lo,_s(v)or 0)
end
if#hi==#lo and#hi>0 then
self.base[b[1]]={hi=hi,lo=lo}
end
end
end
end
end
TK.OTHER_FILES={"FindTheAnomalyLearn.json","FindTheAnomalyTrained.json"}
function TK.convert(t)
local ak,v=_i(_d(t),"^(%a+):(.*)$")
if ak=="a"or ak=="face"then
local d=TK.digits(v)
return d~=""and(ak..":"..d)or nil
elseif ak=="img"then
if v=="avatar:self"then
return"img:you"
elseif v=="avatar:other"then
return"img:avatar"
end
local d=TK.digits(v)
return d~=""and("img:"..d)or nil
elseif ak=="snd"then
local c=TK.clean(v)
return c~=""and("snd:"..c)or nil
end
return nil
end
function TK:ImportOther(oC)
local function CK(de)
return game:GetService("HttpService"):JSONDecode(de)
end
local fd
if oC then
local ok,t=_j(CK,oC)
fd=ok and _z(t)==_V and t or nil
else
if _z(X.readfile)~="function"or _z(X.isfile)~="function"then
return false,"This executor can't read files."
end
for _,f in U(self.OTHER_FILES)do
local MM,Ll=_j(X.isfile,f)
if MM and Ll then
local ok,t=_j(function()
return CK(X.readfile(f))
end)
if ok and _z(t)==_V then
fd=t
break
end
end
end
end
local L=fd and(_z(fd.learn)==_V and fd.learn or fd)
if _z(L)~=_V or _z(L.tok)~=_V then
return false,"No trained data from your other hub was found in your executor's workspace folder."
end
local o={np=_e(0,_s(L.np)or 0),nn=_e(0,_s(L.nn)or 0),tok={},n=0}
for t,v in _f(L.tok)do
local k=_z(v)==_V and TK.convert(t)
if k then
local e=o.tok[k]or{0,0}
e[1],e[2]=e[1]+_e(0,_s(v[1])or 0),e[2]+_e(0,_s(v[2])or 0)
if not o.tok[k]then
o.n=o.n+1
end
o.tok[k]=e
end
end
if o.n==0 or o.np<1 then
return false,"Your other hub's file has nothing usable yet. Play a few wagons with it first."
end
self.other=o
self.kv=nil
return true,_c("Took what your other hub learned from %d anomalies and %d normal passengers (%d animations, faces, sounds and screens).",o.np,o.nn,o.n)
end
function TK:Summary()
local aQ,aC={},{}
for _,hU in U({self.tok,self.other.tok})do
for t in _f(hU)do
local p,n=self:Counts(t)
if not aC[t]and p>=1 then
aC[t]=true
local wt=self:Weight(t)
if wt and wt>=2 then
_a(aQ,{t=t,w=wt,p=p,n=n})
end
end
end
end
_t(aQ,function(a,b)
return a.w>b.w
end)
local CO={}
for i=1,_l(6,#aQ)do
local cn=self.caseOf[aQ[i].t]
_a(CO,_c("%s%s (%d anomalies, %d normals)",cn and(cn..": ")or"",self:Text(aQ[i].t),aQ[i].p,aQ[i].n))
end
local qb={}
for k,v in _f(self.base)do
local av=_i(k,"^#(.+)$")
if av then
_a(qb,_c("%s %d",av,v))
end
end
_t(qb)
return _c("Learned from %d anomalies and %d normal passengers%s.\nNormal ranges per idle (%d needed before it judges): %s\nStrongest learned clues:\n%s\nMuted checks:\n%s",
self.np,self.nn,self.other.n>0 and _c(" (plus %d and %d from your other hub)",self.other.np,self.other.nn)or"",self.MIN_NORMALS,#qb>0 and _h(qb,", ")or"none yet",
#CO>0 and _h(CO,"\n")or"none yet (needs 2 caught anomalies)",bm:Report(6))
end
end
function aa:LearnedMark(m,aD,de,bX)
local e2=self.marks[m]
if e2 and not e2.learned and e2.str>=de and _g()-e2.t<e2.hold then
return
end
self:Mark(m,aD,bX,de,4,e2 and e2.learned and e2.label==aD)
local ad=self.marks[m]
if ad and ad.label==aD then
ad.learned=true
end
end
function aa:Posture(m,w,hd)
local cw=aa.event=="Off"and aa.calm()and(_s(m:GetAttribute("GestureUntil"))or 0)<=(_s(_v.DistributedGameTime)or 0)
local ll,rl=aa.relPos(m,"LeftLowerLeg")or aa.relPos(m,"Left Leg"),aa.relPos(m,"RightLowerLeg")or aa.relPos(m,"Right Leg")
if cw and m:GetAttribute(_4)=="LegsCrossed"and ll and rl then
local dy=ll.Y-rl.Y
local mW=dy>.35 and 1 or dy<-.35 and-1 or 0
if mW~=0 and mW==w.legSign then
w.legRun=(w.legRun or 0)+1
else
w.legRun=mW~=0 and 1 or 0
end
w.legSign=mW~=0 and mW or w.legSign
if w.legRun>=3 then
if w.legHeld and w.legHeld~=mW then
self:Clue(m,"Crossed legs switched sides","Leg Swap",3.4)
end
w.legHeld=mW
end
else
w.legRun,w.legSign=0,nil
end
local bj=_v.CurrentCamera
if hd and hd:IsA(_T)and bj then
local dG=hd.CFrame.LookVector
local fX=_C(_M(dG.X,dG.Z))
local to=bj.CFrame.Position-hd.Position
local gB=to.Magnitude>.1 and _C(math.acos(_B(dG:Dot(to.Unit),-1,1)))or 180
if w.yawLast and cw then
local d=_k((fX-w.yawLast+180)%360-180)
if d>25 and gB<15 then
w.snaps=(w.snaps or 0)+1
if w.snaps>=2 then
self:Clue(m,"Head snaps round to stare at you","Sudden Stare",2.9,10)
end
end
end
w.yawLast=fX
for _,d in U(hd:GetChildren())do
if d:IsA("Decal")and d.Name~="Flash"and _m(d.Name)~="flash"then
if d.Face==Enum.NormalId.Back then
self:Clue(m,"Face on the back of the head","Back of the Head",3.3)
elseif d.Face~=Enum.NormalId.Front and(d.Name=="face"or d.Name=="Face")and cw then
self:Clue(m,"Face slid to the side","Wandering Face",3.0)
end
end
end
end
end
function aa:HookBites(m,w)
local h9=m:FindFirstChildOfClass("Humanoid")
local an=h9 and h9:FindFirstChildOfClass("Animator")
w.kf=w.kf or _q({},{__mode="k"})
for _,tr in U(an and an:GetPlayingAnimationTracks()or{})do
if not w.kf[tr]then
w.kf[tr]=true
_a(w.cons,tr.KeyframeReached:Connect(function(k)
if k=="Bite"and m:GetAttribute(_4)=="Sandwich"then
w.bites=w.bites+1
end
end))
end
end
end
function aa:EventSample(m,w,ad)
local lh,rh,hd=aa.relPos(m,"LeftHand")or aa.relPos(m,"Left Arm"),aa.relPos(m,"RightHand")or aa.relPos(m,"Right Arm"),aa.relPos(m,_0)
if not(lh and rh)then
return
end
local h=w.hist or{}
w.hist=h
_a(h,{t=ad,lh=lh,rh=rh,hd=hd,look=m:FindFirstChild(_0)and m.Head.CFrame.LookVector})
while h[1]and ad-h[1].t>6 do
_u(h,1)
end
if w.evAt~=aa.eventAt or not w.moveSecs then
w.evAt,w.sync,w.moveSecs,w.follow,w.yawMin,w.yawMax,w.sepMin,w.sepMax=aa.eventAt,0,{},0,nil,nil,nil,nil
end
local n=#h
if n>=2 then
local a,b=h[n-1],h[n]
local dl,dr=b.lh.Y-a.lh.Y,b.rh.Y-a.rh.Y
if _k(dl)>.05 and _k(dr)>.05 then
w.sync=w.sync+((dl*dr>0)and 1 or-1)
end
local iq
for i=n-1,1,-1 do
if ad-h[i].t>=.9 then
iq=h[i].t>(aa.eventAt or 0)+1.2 and h[i]or nil
break
end
end
if iq then
local mv=(b.lh-iq.lh).Magnitude+(b.rh-iq.rh).Magnitude+((b.hd and iq.hd)and(b.hd-iq.hd).Magnitude or 0)
if mv>.04 then
w.moveSecs[_p(ad)]=true
end
end
if aa.event=="Birthday"then
local DG=(b.lh-b.rh).Magnitude
w.sepMin,w.sepMax=_l(w.sepMin or DG,DG),_e(w.sepMax or DG,DG)
end
if b.hd then
local a0=m:FindFirstChild(_0)
local ut=m:FindFirstChild(_W)or m:FindFirstChild("Torso")
if a0 and ut then
local l=ut.CFrame:VectorToObjectSpace(a0.CFrame.LookVector)
local fX=_C(_M(l.X,-l.Z))
w.yawMin,w.yawMax=_l(w.yawMin or fX,fX),_e(w.yawMax or fX,fX)
end
end
end
local bj=_v.CurrentCamera
local a0=m:FindFirstChild(_0)
local r=aa.root()
if aa.event=="NightShift"and bj and a0 and r then
local be=aa.myLast and(r.Position-aa.myLast).Magnitude>.8
if be then
local hF=_C(math.acos(_B(a0.CFrame.LookVector:Dot((bj.CFrame.Position-a0.Position).Unit),-1,1)))
local h0=w.hist and w.hist[#w.hist-1]
local Mz=h0 and _B(ad-h0.t,0,1)or .15
w.follow=hF<25 and w.follow+Mz or _e(0,w.follow-Mz)
end
end
end
function aa:EventFast()
if aa.event=="Off"then
return
end
local ad=_g()
for m,w in _f(self.W)do
if m.Parent and w.car and not aa.dead(m)then
self:EventSample(m,w,ad)
end
end
end
function aa:EventJudge(ms,ad)
local ev=aa.event
local bJ=ad-(aa.eventAt or ad)
if ev=="Off"or bJ<3 or#ms<3 then
return
end
local function W(m)
return self.W[m]
end
if ev=="Birthday"and bJ>4 then
local n3,cO={},{}
for _,m in U(ms)do
local w=W(m)
local rg=(w.sepMax and w.sepMin)and(w.sepMax-w.sepMin)or nil
if rg then
n3[m]=rg
_a(cO,rg)
end
end
_t(cO)
local d3=cO[_N(#cO/2)]
local gF={}
for m,v in _f(n3)do
if d3 and d3>.35 and v<d3*.25 then
_a(gF,m)
end
end
if#gF>=1 and#gF<=2 then
for _,m in U(gF)do
self:Clue(m,"Not clapping","Uninvited",#gF==1 and 3.3 or 2.6,6)
end
end
elseif ev=="SixSeven"then
for _,m in U(ms)do
if(W(m).sync or 0)>=6 then
self:Clue(m,"Moves both hands together","Off Beat",3.2,6)
end
end
elseif ev=="Frozen"or ev=="Mannequins"then
local cD={}
for _,m in U(ms)do
local n=0
for _ in _f(W(m).moveSecs or{})do
n=n+1
end
if n>=2 then
_a(cD,m)
end
end
if bJ>2 then
for _,m in U(ms)do
local h9=m:FindFirstChildOfClass("Humanoid")
local an=h9 and h9:FindFirstChildOfClass("Animator")
local kq=false
for _,tr in U(an and an:GetPlayingAnimationTracks()or{})do
if tr.IsPlaying and tr.Speed>0 and tr.WeightCurrent>.3 then
kq=true
end
end
if kq and not table.find(cD,m)then
_a(cD,m)
end
end
end
if#cD>=1 and#cD<=2 then
for _,m in U(cD)do
self:Clue(m,"Breathes while everyone is frozen",ev=="Mannequins"and"Display Model"or nil,3.4,6)
end
end
elseif ev=="NightShift"then
for _,m in U(ms)do
if(W(m).follow or 0)>=4 then
self:Clue(m,"Head follows you as you walk","Light Sleeper",3.3,10)
end
end
elseif ev=="Clones"and bJ>4 then
local Br,cO={},{}
for _,m in U(ms)do
local w=W(m)
local rg=(w.yawMax and w.yawMin)and(w.yawMax-w.yawMin)or 0
Br[m]=rg
_a(cO,rg)
end
_t(cO)
local d3=cO[_N(#cO/2)]
for m,rg in _f(Br)do
if rg>25 and rg>d3*2.5+5 then
self:Clue(m,"Looks around (the others don't)","Misprint",3.0,6)
end
end
end
end
function aa:SoulLeak()
if not aa.calm()then
return
end
local eh=_v:FindFirstChild("Runs")
for _,rr in U(eh and eh:GetChildren()or{})do
for _,cA in U(rr:GetChildren())do
for _,c in U(cA:GetChildren())do
local hd=c:IsA(_Y)and c.Name~="Passengers"and c.Name~="Chaser"and c.Name~="Crawler"and c:FindFirstChild(_0)
if hd and hd:IsA(_T)and hd.Transparency>.05 and hd.Transparency<1 then
local ag,bd=nil,3
for m in _f(self.W)do
local h=m.Parent and not aa.dead(m)and m:FindFirstChild(_0)
if h then
local d=(h.Position-hd.Position).Magnitude
if d<bd then
ag,bd=m,d
end
end
end
if ag then
self:Clue(ag,"Something rises out of it","Out of Body",3.4)
end
end
end
end
end
end
function aa:Reflections(ac)
local bj=_v.CurrentCamera
local RF=bj and bj:FindFirstChild("Reflections")
self.orphans={}
if not RF or not aa.calm()then
return
end
local cZ,aV={},{}
for _,c in U(RF:GetChildren())do
if c:IsA(_Y)and c:FindFirstChild(_0)then
cZ[c.Name]=cZ[c.Name]or{}
_a(cZ[c.Name],c)
end
end
local function ef(aX)
local t={}
local h=aX:FindFirstChild(_0)
for _,d in U(h and h:GetChildren()or{})do
if d:IsA("Decal")then
_a(t,d.Texture.."@"..d.Face.Name)
end
end
_t(t)
return _h(t,",")
end
local function ip(aX)
local r,t=aX:FindFirstChild(_U),{}
if not r then
return nil
end
for _,n in U({_0,"LeftHand","RightHand","LeftFoot","RightFoot"})do
local p=aX:FindFirstChild(n)
t[n]=p and(p.Position-r.Position).Magnitude
end
return t
end
local eo,GS={},{}
for _,m in U(ac)do
aV[m.Name]=true
local w=self.W[m]
if w and cZ[m.Name]and not aa.dead(m)then
eo[w.car]=(eo[w.car]or 0)+1
end
end
for _,m in U(ac)do
local w=self.W[m]
if w and w.settled and not aa.dead(m)and m.Name~="Chaser"and m.Name~="Crawler"then
local cl=cZ[m.Name]
if not cl then
if(eo[w.car]or 0)>=2 then
self:Clue(m,"No reflection in the window","No Reflection",3.3,4)
end
else
local f0,s0=ef(m),ip(m)
local cv=0
for _,c in U(cl)do
for _,k in U(c:GetChildren())do
if not m:FindFirstChild(k.Name)and aa.Rules.ExtraFace(m,c,k)then
self:Clue(m,"An extra face in the window","Glass Face",3.3,4)
end
end
if aa.Rules.Held(m,"wrf",ef(c)~=f0,1.5)then
self:Clue(m,"Its reflection has a different face","Back of the Head",3.3,4)
end
local sh=ip(c)
if sh and s0 then
for n,d in _f(s0)do
if sh[n]then
cv=_e(cv,_k(sh[n]-d))
end
end
end
end
GS[m]=cv
end
end
end
local cO={}
for _,v in _f(GS)do
_a(cO,v)
end
_t(cO)
if#cO>=3 then
local d3=cO[_N(#cO/2)]
for m,v in _f(GS)do
local w=self.W[m]
w.reflOdd=(v>_e(.6,d3*4))and(w.reflOdd or 0)+1 or 0
if w.reflOdd>=2 then
local C7=_b(_d(m:GetAttribute(_4)).._d(m:GetAttribute("IdleAnim")),"Sleep",1,true)~=nil
self:Clue(m,"Its reflection moves differently",C7 and"Straight Reflection"or nil,C7 and((w.reflOdd>=4 and w.settled)and 3.4 or 2.9)or 2.5,4)
end
end
end
for n,cl in _f(cZ)do
if not aV[n]then
for _,c in U(cl)do
_a(self.orphans,c)
end
end
end
end
function aa:Unknown()
self.unknownSeen=self.unknownSeen or _q({},{__mode="k"})
local function Bm(o,b7)
if self.unknownSeen[o]then
return
end
self.unknownSeen[o]=true
bh:Add("research",_c("[%s] %s (%s), %d descendants",b7,o:GetFullName(),o.ClassName,#o:GetDescendants()))
end
if aa.calm()then
local eh=_v:FindFirstChild("Runs")
for _,rr in U(eh and eh:GetChildren()or{})do
for _,cA in U(rr:GetChildren())do
for _,c in U(cA:GetChildren())do
if not self.KNOWN_CAR[c.Name]then
Bm(c,"wagon")
end
end
end
end
end
local bj=_v.CurrentCamera
for _,c in U(bj and bj:GetChildren()or{})do
if not self.KNOWN_CAM[c.Name]and not c:IsA("Highlight")then
Bm(c,"camera")
end
end
end
function aa:WatchGun(ch,dJ)
if not ch then
return
end
local function Mt(g)
if g.Name~="Gun"or not g:IsA(_T)then
return
end
_a(aj,g:GetAttributeChangedSignal("Shot"):Connect(function()
local hp=g:GetAttribute("ShotHit")
if _J(hp)~="Vector3"then
return
end
local ag,bd
for m in _f(aa.W)do
if m.Parent and not aa.Result.Stale(m)then
for _,p in U(m:GetChildren())do
if p:IsA(_T)then
local d=(p.Position-hp).Magnitude
if d<3 and(not bd or d<bd)then
ag,bd=m,d
end
end
end
end
end
if ag and dJ then
aa.teamShot={m=ag,t=_g()}
aa.Result.Shot(ag,dJ.Name)
elseif ag then
aa.W[ag].hit=true
if ab.Core and ab.Core.sus[ag]then
ab.Core.sus[ag].hit=true
end
aa.lastShot={m=ag,t=_g()}
aa.Result.Shot(ag,"you")
bh:Add("game","Shot hit "..bh:Name(ag))
bN:Pick(ag,"shot")
end
end))
end
for _,g in U(ch:GetChildren())do
Mt(g)
end
_a(aj,ch.ChildAdded:Connect(Mt))
end
_j(function()
aa:WatchGun(af.Character)
_a(aj,af.CharacterAdded:Connect(function(ch)
aa:WatchGun(ch)
end))
local function AZ(pl)
if pl==af then
return
end
aa:WatchGun(pl.Character,pl)
_a(aj,pl.CharacterAdded:Connect(function(ch)
aa:WatchGun(ch,pl)
end))
end
for _,pl in U(cm:GetPlayers())do
AZ(pl)
end
_a(aj,cm.PlayerAdded:Connect(AZ))
end)
function aa.headOf(m)
return _J(m)==_X and(m:FindFirstChild(_0)or m:FindFirstChild(_W)or m:FindFirstChildWhichIsA(_T))or nil
end
function aa.vim()
local ok,v=_j(function()
return game:GetService("VirtualInputManager")
end)
return ok and v or nil
end
function aa.walk(dN)
aa.walkGoal,aa.walkAt=dN,_g()
end
_a(aj,aF.Heartbeat:Connect(function()
local Hw=aa.walkGoal
if not Hw then
return
end
local r=aa.root()
local h9=r and r.Parent:FindFirstChildOfClass("Humanoid")
if not h9 then
return
end
local d=_x(Hw.X-r.Position.X,0,Hw.Z-r.Position.Z)
if d.Magnitude<1.5 or _g()-aa.walkAt>.6 then
aa.walkGoal=nil
h9:Move(_x(),false)
else
h9:Move(d.Unit,false)
end
end))
function aa.Scan(m)
if aa.scanning or not aa.remote("Scanner")then
return
end
aa.scanning,aa.scanned[m],aa.scanTarget=true,true,m
_L(function()
_j(function()
local bj=_v.CurrentCamera
local aR=aa.headOf(m)
local function AC()
return bj.CFrame.Position,(aR.Position-bj.CFrame.Position).Unit
end
bh:Add("hunt","Scanning "..bh:Name(m))
_j(af.SetAttribute,af,"ScannerOut",true)
aa.fire("Scanner","Out",true)
_S(.45)
local o,d=AC()
aa.fire("Scanner","Start",m,o,d)
_S(2.6)
o,d=AC()
aa.fire("Scanner","Finish",o,d)
_S(1.5)
end)
_j(function()
aa.fire("Scanner","Out",false)
af:SetAttribute("ScannerOut",false)
end)
aa.scanning=false
end)
end
aa.Queue={state="idle",status="Off",cycles=0,seenModes={},members=1}
do
local Q=aa.Queue
Q.MODES={"Tutorial","Normal","Hard","Nightmare","Endless Normal","Endless Nightmare"}
function Q.split(gK)
gK=_d(gK or"Normal")
local hM=_b(gK,"Endless",1,true)~=nil
local gC=_o(gK,"Endless%s*","")
if gC==""then
gC="Normal"
end
if hM and gC~="Nightmare"then
gC="Normal"
end
return gC,hM
end
local function sE(o)
local ok,t=_j(function()
return o.Text
end)
return ok and _z(t)==_Z and _P(t)or""
end
local function qE(o)
if o:IsA("GuiButton")then
return o
end
local p=o.Parent
for _=1,3 do
if p and p:IsA("GuiButton")then
return p
end
p=p and p.Parent
end
return nil
end
function Q.panel()
local pg=af:FindFirstChild("PlayerGui")
if not pg then
return nil
end
for _,sg in U(pg:GetChildren())do
if sg:IsA("ScreenGui")and sg.Enabled~=false and not(am.Gui and sg==am.Gui)then
local iD,yK
for _,d in U(sg:GetDescendants())do
local t=sE(d)
if t~=""and aa.Tap.visible(d)then
if _b(t,"CREATE",1,true)and qE(d)then
iD=qE(d)
elseif _b(t,"FRIENDS",1,true)or _b(t,"PARTY SIZE",1,true)or _b(t,"PLAYERS",1,true)then
yK=true
end
end
end
if iD and yK then
return sg,iD
end
end
end
return nil
end
local function DX(lP)
local bF=lP.Parent or lP
for _,d in U(bF:GetDescendants())do
local t=sE(d)
if t=="ON"or t=="✓"or t=="YES"then
return true
elseif t=="OFF"or t=="NO"then
return false
end
if d:IsA("ImageLabel")or d:IsA("Frame")then
local n=_m(d.Name)
if n=="check"or n=="checkmark"or n=="tick"or n=="on"then
return d.Visible
end
end
end
return nil
end
function Q:SetupGui()
local sg,iD=Q.panel()
if not sg then
return false
end
local A=aa.Auto
local gC,hM=Q.split(A.QueueDiff)
local bo=A.QueueSize
local oO,o3,lC,lB
for _,d in U(sg:GetDescendants())do
local t=sE(d)
local b=t~=""and aa.Tap.visible(d)and qE(d)
if b then
if t==_d(bo)or t==bo.." PLAYER"or t==bo.." PLAYERS"or t==bo.."P"then
oO=oO or b
elseif t==_P(gC)then
o3=o3 or b
elseif _b(t,"ENDLESS",1,true)then
lC=lC or b
elseif _b(t,"FRIENDS",1,true)then
lB=lB or b
end
end
end
local n5=aa.Tap.press
if oO then
n5(oO)
end
if o3 then
n5(o3)
end
local function rA(lP,d7)
if not lP then
return
end
local st=DX(lP)
if st==nil then
st=false
end
if st~=d7 then
n5(lP)
end
end
rA(lC,hM)
rA(lB,A.QueueFriends and bo>1)
_S(.3)
n5(iD)
bh:Add("game",_c("Queue: made a %d-player %s%s party with the game's menu%s",bo,hM and"Endless "or"",gC,
(A.QueueFriends and bo>1)and" (friends only)"or""))
return true
end
function Q:Create()
local A=aa.Auto
local gC,hM=Q.split(A.QueueDiff)
local Jb,r=_j(Q.SetupGui,Q)
local Ja=Jb and r
if not Ja then
local Iy=A.QueueSize==1 or(A.QueueFriends==true)
aa.fire("Party","Create",A.QueueSize,gC,Iy,hM)
bh:Add("game",_c("Queue: made a %d-player %s%s party",A.QueueSize,hM and"Endless "or"",gC))
end
self.createdAt=_g()
self.cycleStart=_g()
if A.QueueSize==1 then
_S(1.2)
aa.fire("Party","Start")
self.state="starting"
self.status="Starting the run"
else
self.state="waiting"
self.status=_c("Waiting for players (%d-player party)",A.QueueSize)
end
end
function Q:OnPartyUI(t)
if _z(t)~=_V then
return
end
local gK=_d(t.Mode or t.mode or"?")
if not self.seenModes[gK]then
self.seenModes[gK]=true
local bU={}
for k,v in _f(t)do
_a(bU,_d(k).."="..(_z(v)==_V and("{"..#v.."}")or _d(v)))
end
bh:Add("game","PartyUI "..gK..": ".._h(bU,", "))
end
local hE=t.Members or t.members or t.Players or t.players
if _z(hE)==_V then
local n=0
for _ in _f(hE)do
n=n+1
end
self.uiMembers,self.uiAt=n,_g()
elseif _s(t.Count or t.count)then
self.uiMembers,self.uiAt=_s(t.Count or t.count),_g()
end
local tl=_s(t.Time or t.time or t.TimeLeft or t.Countdown or t.Timer)
if tl then
self.uiLeft,self.uiLeftAt=tl,_g()
end
if aa.Auto.Queue and gK=="Create"then
_H(.6,function()
_j(Q.Create,Q)
end)
end
end
function Q:Members()
local n=1
local aN=aa.attr("PartyPad")
if aN then
local GR,b3=_j(function()
return cm:GetPlayers()
end)
for _,p in U(GR and b3 or{})do
if p~=af and p:GetAttribute("PartyPad")==aN then
n=n+1
end
end
end
for _,k in U({"PartyCount","PartyMembers","PartyPlayers"})do
local v=_s(aa.attr(k))
if v then
n=_e(n,v)
end
end
if self.uiMembers and _g()-(self.uiAt or 0)<10 then
n=_e(n,self.uiMembers)
end
return n
end
function Q:TimeLeft()
for _,k in U({"PartyTimer","PartyTime","PadTimer","QueueTimer","Countdown"})do
local v=_s(aa.attr(k))
if v then
return v
end
end
if self.uiLeft then
return self.uiLeft-(_g()-self.uiLeftAt)
end
return nil
end
local Dv={LEAVE=true,["LEAVE PARTY"]=true,["EXIT PARTY"]=true,CANCEL=true,["LEAVE PAD"]=true}
function Q:Leave(aL)
aa.fire("Party","Leave")
_H(1,function()
if not aa.attr("PartyPad")then
return
end
_j(function()
for _,d in U(af.PlayerGui:GetDescendants())do
if d:IsA("GuiButton")and Dv[sE(d)]and aa.Tap.visible(d)and not(am.Gui and d:IsDescendantOf(am.Gui))then
aa.Tap.press(d)
return
end
end
end)
_S(1.5)
local r=aa.root()
if aa.attr("PartyPad")and r then
aa.walk(r.Position-r.CFrame.LookVector*14)
end
end)
self.cycles=self.cycles+1
self.state="idle"
self.restAt=_g()+3
self.uiMembers,self.uiLeft=nil,nil
self.status=aL
bh:Add("game","Queue: "..aL)
end
function Q:Tick(ad)
local A=aa.Auto
if not A.Queue then
self.state,self.status="idle","Off"
return
end
if self.state=="starting"then
if ad-(self.createdAt or ad)>15 then
self.state="idle"
end
return
end
if self.state~="waiting"then
self.status=aa.attr("PartyPad")and"On a pad"or"Looking for a pad"
return
end
if not aa.attr("PartyPad")and ad-(self.createdAt or ad)>5 then
self.state,self.status="idle","Left the pad: queueing again"
return
end
local n,bo=self:Members(),A.QueueSize
local d5=self:TimeLeft()
local AG=ad-(self.cycleStart or ad)
self.members=n
self.status=_c("%d/%d players%s · tries %d",n,bo,d5 and _c(" · %d s left",_e(0,_p(d5)))or
_c(" · %d / %d s",_p(AG),A.QueueWait),self.cycles)
if n>=bo then
aa.fire("Party","Start")
self.state,self.createdAt="starting",ad
self.status="Party full: starting"
bh:Add("game",_c("Queue: party full (%d/%d), starting",n,bo))
return
end
local HH=(d5 and d5<=3)or(not d5 and AG>=A.QueueWait)
if HH then
if n>=2 then
aa.fire("Party","Start")
self.state,self.createdAt="starting",ad
self.status=_c("Starting with %d/%d players",n,bo)
bh:Add("game",self.status)
else
self:Leave(_c("Nobody joined the %d-player party: leaving and queueing again",bo))
end
end
end
end
function aa:AutoStep()
if not self.remotes or self.paused then
return
end
local A=self.Auto
local pg=af:FindFirstChild("PlayerGui")
local ad=_g()
if self.LOBBIES[game.PlaceId]then
_j(aa.Queue.Tick,aa.Queue,ad)
if A.Queue and not aa.attr("PartyPad")and aa.Queue.state=="idle"and ad-(self.queueAt or 0)>8 and ad>=(aa.Queue.restAt or 0)then
self.queueAt=ad
aa.fire("Party","Play")
end
if aa.on("Daily")and ad-(self.dailyAt or-1e9)>600 then
self.dailyAt=ad
aa.fire("CoinShop","DailyClaim")
end
return
end
if aa.watching()and not self.itemUsed and aa.watchAt and ad-aa.watchAt>5 and not(ab.Lead and ab.Lead.tier>=2)
and not(aa.attr("ScannerOut")or aa.scanning or aa.attr("CardPickOpen")or aa.attr("TicketPickOpen"))then
if aa.on("Radio")and aa.attr("RunRadios",0)>0 and not aa.attr("RadioOut")then
self.itemUsed=true
aa.fire("Station","Radio")
bh:Add("game","Used a conductor radio (no Tell after 5 s)")
elseif aa.on("Coin")and aa.attr("RunLucky",0)>0 and not aa.attr("LuckyArmed")and not aa.attr("CoinFlip")then
self.itemUsed=true
aa.fire("Station","Coin")
bh:Add("game","Flipped a lucky coin (no Tell after 5 s)")
end
end
if not aa.watching()then
self.itemUsed=nil
end
if aa.on("NextWagon")and aa.inRun()and aa.attr("Phase")~="Watching"and not aa.attr("Down")then
local eh=_v:FindFirstChild("Runs")
local La
for _,rr in U(eh and eh:GetChildren()or{})do
for _,w in U(rr:GetChildren())do
if w:FindFirstChild("Passengers")and w:GetAttribute("DoorStartOpen")==true and w:GetAttribute("DoorLastOpen")~=true then
La=w
end
end
end
local r=aa.root()
if La and r then
local p=La:GetPivot().Position
aa.walk(_x(p.X,0,aa.attr("LaneZ",p.Z)))
end
end
if pg then
local sr=pg:FindFirstChild("StationReady")
local lP=sr and sr:FindFirstChild("Ready")
if aa.on("Ready")and lP and lP.Visible and ad-(self.readyAt or 0)>3 then
self.readyAt=ad
aa.fire("Station","Ready")
end
local Ii=pg:FindFirstChild("HUD")
local sk=Ii and Ii:FindFirstChild("SkipCutscene")
if sk and sk.Visible and aa.on("Skip")and ad-(self.skipAt or 0)>3 then
self.skipAt=ad
aa.fire("CutsceneSkip")
end
local en=Ii and Ii:FindFirstChild("Ending")
local Fv=Ii and Ii:FindFirstChild("ReviveOffer")
local mI=(A.Farm and A.AfterRun=="Off")and"Ride again"or A.AfterRun
if en and en.Visible and not(Fv and Fv.Visible)and mI~="Off"then
if not self.endedAt then
self.endedAt=ad
_H(3,function()
aa.fire(mI=="Ride again"and"Restart"or"ToLobby")
end)
end
elseif not(en and en.Visible)then
self.endedAt=nil
end
end
if aa.on("Runner")and aa.inRun()then
local r=aa.root()
for m,mk in _f(self.marks)do
if mk.case=="The Runner"and m.Parent and r then
local dq=m:FindFirstChild(_U)
if dq then
local v1=_x(r.Position.X-dq.Position.X,0,r.Position.Z-dq.Position.Z)
if v1.Magnitude>.1 then
aa.walk(r.Position+v1.Unit*14)
end
end
end
end
end
end
aa.Tap={}
function aa.Tap.visible(g)
local x=g
while x and not x:IsA("LayerCollector")do
if x:IsA("GuiObject")and not x.Visible then
return false
end
x=x.Parent
end
return x~=nil and x.Enabled~=false
end
function aa.Tap.press(lP)
local f7=false
if X.getconnections then
for _,bM in U({"MouseButton1Down","MouseButton1Click","Activated","MouseButton1Up"})do
_j(function()
for _,cn in U(X.getconnections(lP[bM]))do
if cn.Function then
_L(cn.Function)
f7=true
elseif cn.Fire then
cn:Fire()
f7=true
end
end
end)
end
end
if not f7 then
local rV=_I()
_j(function()
rV=game:GetService("GuiService"):GetGuiInset()
end)
local sg=lP:FindFirstAncestorWhichIsA("ScreenGui")
local c=lP.AbsolutePosition+lP.AbsoluteSize/2+((sg and sg.IgnoreGuiInset)and _I()or rV)
local Kx=game:GetService("VirtualInputManager")
local DQ=a7.TouchEnabled and _j(function()
Kx:SendTouchEvent(7001,0,c.X,c.Y)
_S()
Kx:SendTouchEvent(7001,2,c.X,c.Y)
end)
if not DQ then
_j(function()
Kx:SendMouseButtonEvent(c.X,c.Y,0,true,game,0)
Kx:SendMouseButtonEvent(c.X,c.Y,0,false,game,0)
end)
end
end
end
bh.MAX,bh.Enabled,bh.ToFile,bh.Filter=800,true,true,"All"
bh.alias=_q({},{__mode="k"})
bh.n,bh.pending,bh.savedAt=0,{},_g()
bh.KINDS={"All","Passengers","Tells","Hunt","Learning","Game","Wagons"}
bh.KIND_OF={passenger="Passengers",tell="Tells",hunt="Hunt",learn="Learning",game="Game",wagon="Wagons",error="Game"}
bh.file="FindTheAnomalyHub/logs/"..os.date("%Y-%m-%d")..".txt"
function bh:Name(m)
if _J(m)~=_X then
return _d(m or"?")
end
local a=self.alias[m]
if not a then
self.n=self.n+1
local av=m:GetAttribute(_4)
a="W".._d(self.wagon or 0).."·P"..self.n.." ("..m.Name..(av and(", ".._d(av))or"")..")"
self.alias[m]=a
end
return a
end
function bh:Add(ak,ax)
if not self.Enabled then
return
end
local cQ={t=_g(),clock=os.date("%H:%M:%S"),kind=ak,text=ax}
_a(self.list,cQ)
if#self.list>self.MAX then
_u(self.list,1)
end
_a(self.pending,_c("%s [%s] %s",cQ.clock,ak,ax))
end
function bh:Recent(n,tN)
tN=tN or"All"
local aw={}
for i=#self.list,1,-1 do
local l=self.list[i]
if tN=="All"or self.KIND_OF[l.kind]==tN then
_a(aw,_c("%s  %s",l.clock,l.text))
if#aw>=n then
break
end
end
end
return#aw>0 and _h(aw,"\n")or"Nothing logged yet."
end
function bh:Flush()
if not self.ToFile or#self.pending==0 or not ai:CanSave()then
return false
end
local bx=_h(self.pending,"\n").."\n"
local ok=_j(function()
if not X.isfolder(_1)then
X.makefolder(_1)
end
if not X.isfolder("FindTheAnomalyHub/logs")then
X.makefolder("FindTheAnomalyHub/logs")
end
if X.appendfile and X.isfile(self.file)then
X.appendfile(self.file,bx)
else
local e2=X.isfile(self.file)and X.readfile(self.file)or""
X.writefile(self.file,_r(e2..bx,-400000))
end
end)
if ok then
table.clear(self.pending)
self.savedAt=_g()
end
return ok
end
function bh:Describe(e)
local f,bL=e.f or{},{}
_a(bL,_c("%d hands",f.hands or 0))
if f.height then
_a(bL,_c("%.1f studs tall",f.height))
end
local bQ={}
for k in _f(e.kinds or{})do
_a(bQ,k)
end
if#bQ>0 then
_a(bL,"holds ".._h(bQ,", "))
end
return _h(bL," · ")
end
bT.Enabled,bT.GuessAt,bT.Caution=true,3,0
bT.Alerts=true
do
local sv=_z(X.saved.hunt)==_V and X.saved.hunt or{}
for _,k in U({"GuessAt","Alerts"})do
if sv[k]~=nil and(bT[k]==nil or _z(sv[k])==_z(bT[k]))then
bT[k]=sv[k]
end
end
end
bT.limits={}
bT.DEFAULT_LIMIT={tutorial=90,normal=95,hard=60,nightmare=30,endless=90,endlessNightmare=20}
bT.EVENT_LIMIT={["67"]=15,trust=15,empty=20}
bT.status="Waiting for a wagon."
bT.stats={redRight=0,redWrong=0,guessRight=0,guessWrong=0,timeouts=0}
bT.LOOK={
hands="its hands and wrists (count them, follow each to a sleeve)",head="its head, neck and face",
legs="its legs and knees",motion="how it moves: look away and back",objects="what it's holding",
body="its whole body against the seat",dark="it in the dark",sound="it up close and listen",
reflection="its reflection in the window",
}
function bT:TrustEvent()
if aa.ctxEv.trust then
return true
end
local cj=ab.ctx
return cj~=nil and(cj.ev.trust or 0)>=.6
end
bT.NO_GUESS={trust=true,empty=true,krampus=true}
function bT:Begin()
self.w={seen={},t0=_g(),shot=nil,decided=false,said={}}
table.clear(self.Focus)
self.status="Watching."
bh.wagon,bh.n=aa.wagon or as.wagonNumber or((bh.wagon or 0)+1),0
end
function bT:Observe(b5)
local m=c7.mode or"normal"
local w=self.w
if w and not w.observed and b5>5 then
w.observed=true
local aW=b5-3*aa.Cards:Count("ExtraTime")
if aa.curses.ShortFuse then
aW=aW/.75
end
self.limits[m]=_p(aW+.5)
end
end
function bT:Clock()
local rx=(aa.watchAt and aa.inRun())and aa.watchAt or ab.WagonStart or _g()
local el=_g()-rx
local t=aa.timeLeft()
if t then
self:Observe(el+t)
return el,t,"game"
end
if c7.timer and _g()-(c7.timerAt or 0)<2 then
self:Observe(el+c7.timer)
return el,c7.timer,"screen"
end
local yP=ab.ctx and ab.ctx.key
local nh=self.EVENT_LIMIT[yP]or self.limits[c7.mode or"normal"]or self.DEFAULT_LIMIT[c7.mode or"normal"]
if aa.curses.ShortFuse and nh then
nh=nh*.75
end
if nh then
nh=nh+3*aa.Cards:Count("ExtraTime")
end
return el,nh and(nh-el),nh and"estimate"or nil
end
function bT:Say(id,nU,ax,GX)
if self.w.said[id]then
return
end
self.w.said[id]=true
self.status=ax
bh:Add("hunt",nU..": "..ax)
if GX and self.Alerts then
am:Notify({Title=nU,Content=ax,Duration=4})
end
end
function bT:OnResult(bC,_,aL)
local w=self.w
if not w then
return
end
local io=w.shot
if w.resolved then
return
end
if bC==nil then
return
end
w.resolved=true
local st=self.stats
aL=(io and io.why)or aL
if bC then
self.Caution=_e(0,self.Caution-.5)
if io then
self:LearnOdd(io.key,"right pick")
end
if aL=="red"then
st.redRight=st.redRight+1
elseif io then
st.guessRight=st.guessRight+1
end
bh:Add("hunt","Right: "..(io and bh:Name(io.key)or"the pick").." was the anomaly")
else
self.Caution=_l(3,self.Caution+1)
if aL=="red"then
st.redWrong=st.redWrong+1
elseif aL=="timeout"then
st.timeouts=st.timeouts+1
elseif io then
st.guessWrong=st.guessWrong+1
end
bh:Add("hunt",_c("%s · caution now %.1f (it waits longer before acting)",aL=="timeout"and"Time ran out"or"Wrong pick",self.Caution))
end
end
bT.peerOf=_q({},{__mode="k"})
bT.Odd=bT.Odd or{n=0,k={}}
function bT:LearnOdd(lF,i7)
local w=lF and self.peerOf[lF]
if not w or w.oddLearned or not w.za or not w.za[lF]then
return
end
w.oddLearned=true
local g=0
for _ in _f(w.za)do
g=g+1
end
if g<4 then
return
end
self.Odd.n=self.Odd.n+1
local bU={}
for k in _f(w.za[lF])do
bU[k]=true
end
local cq={}
for k in _f(bU)do
local ag,bv=nil,0
for m,za in _f(w.za)do
local v=za[k]and _k(za[k])or 0
if v>bv then
ag,bv=m,v
end
end
if ag and bv>=1.5 then
local o=self.Odd.k[k]or{hit=0,n=0,g=g}
o.n=o.n+1
o.g=o.g+(g-o.g)*.1
if ag==lF then
o.hit=o.hit+1
_a(cq,k)
end
self.Odd.k[k]=o
end
end
if#cq>0 then
bh:Add("learn",_c("Odd one out (%s): the anomaly stood out on %s",i7 or"?",_h(cq,", ")))
end
end
function bT:BestGuess(el)
local ag,F0=nil,-1
for au,sn in _f(self.w and self.w.seen or{})do
local e=ab.Entries[au]
if e and not ab.Dismissed[au]then
local s=.3*(e.tier or 0)+.35*(e.p or 0)+.25*(sn.recentP or e.p or 0)+.22*(sn.sumP or 0)/_e(el or 1,1)+.18*(sn.peakP or 0)
if s>F0 then
ag,F0=e,s
end
end
end
return ag
end
function bT:Step(dt)
if not self.Enabled or not ab.Enabled then
return
end
if not self.w or self.wagonMark~=ab.WagonStart then
self.wagonMark=ab.WagonStart
self:Begin()
bh:Add("wagon",_c("Wagon %s started%s",_d(as.wagonNumber or ab.Wagons),c7.mode and(" · "..c7.mode)or""))
end
local w=self.w
local el,d5,hU=self:Clock()
self.left,self.leftSrc,self.elapsed=d5,hU,el
if w.resolved then
return
end
for _,e in U(ab.Group or{})do
if not w.seen[e.model]then
w.seen[e.model]={tier=0,tells={},colouredFor=0}
bh:Add("passenger",bh:Name(e.model).." · "..bh:Describe(e))
end
end
w.za=w.za or{}
for au,e in _f(ab.Entries or{})do
if e.z and e.kind~="object"then
local za=w.za[au]
if not za then
za={}
w.za[au]=za
bT.peerOf[au]=w
end
local a=_l(1,dt*.4)
for k,v in _f(e.z)do
za[k]=za[k]and(za[k]+(v-za[k])*a)or v
end
end
end
local aM=ab.Top and ab.Top[1]
for _,e in U(ab.Top or{})do
local sn=w.seen[e.key]
if not sn then
sn={tier=0,tells={},colouredFor=0}
w.seen[e.key]=sn
end
local d4=e.tier or 0
sn.sumP=(sn.sumP or 0)+(e.p or 0)*dt
sn.peakP=_e(sn.peakP or 0,e.p or 0)
sn.recentP=(sn.recentP or e.p or 0)+((e.p or 0)-(sn.recentP or e.p or 0))*_l(1,dt/4)
if d4~=sn.tier then
if d4>sn.tier then
bh:Add("tell",_c("%s → %s · %s",bh:Name(e.key),({[0]="white","yellow","orange","red"})[d4],
e.bestTell and e.bestTell.label or"-"))
end
sn.tier=d4
end
local f=self.Focus[e.key]or 0
if d4>=1 then
f=_l(1,f+dt*.6)
sn.colouredFor=sn.colouredFor+dt
else
f=_e(0,f-dt*.2)
end
self.Focus[e.key]=f>0 and f or nil
local n=0
for i,a8 in U(eN)do
if e.x and e.x[i]>=.75 then
n=n+1
if not sn.tells[a8.key]then
sn.tells[a8.key]=true
if sn.firstTell and d4>=1 then
self:Say("2nd".._d(e.key)..a8.key,"Another Tell on "..(e.name or"?"),
(e.name or"?").." also shows: "..a8.label..". "..(d4>=2 and"Very likely the anomaly."or"Getting more likely."),true)
end
sn.firstTell=sn.firstTell or a8.key
end
end
end
end
if not aM then
return
end
local yP=ab.ctx and ab.ctx.key
local Is=self:TrustEvent()
local vG=Is
local Ed=(self.NO_GUESS[yP]and yP~="trust")or aa.ctxEv.empty or vG
local sn=w.seen[aM.key]
local uS=(aa.hard()and .35 or .75)+(aa.hard()and .25 or .5)*self.Caution
if aM.tier==3 then
self.status=_c("🔴 %s is the anomaly (%s)",aM.name or"?",aM.case and aM.case.name or"certain")
w.redFor=(w.redKey==aM.key)and(w.redFor or 0)+dt or 0
w.redKey=aM.key
local aO=ab.Top[2]
local yh=aO and aO.key~=aM.key and((aO.tier or 0)>=3 or((aO.tier or 0)>=2 and(aO.p or 0)>=(aM.p or 0)-.08))
if yh then
w.redFor=_l(w.redFor,uS*.5)
self.status=_c("🔴 %s and %s both look certain · waiting for one to stand out",aM.name or"?",aO.name or"?")
self:Say("rival".._d(aM.key),"Two suspects",(aM.name or"?").." and "..(aO.name or"?").." both look like the anomaly. Wait until one stands out.",false)
end
elseif aM.tier>=1 then
w.redFor=0
local tO=aM.bestTell and aM.bestTell.family
self.status=_c("%s focusing on %s · %s",eG[aM.tier],aM.name or"?",aM.bestTell and aM.bestTell.label or"")
if sn and sn.colouredFor>=4-_l(self.Caution,2)-(aa.curses.NoTell and 1 or 0)then
self:Say("inspect".._d(aM.key),"Inspect "..(aM.name or"?"),
"Still "..(aM.tier==2 and"orange"or"yellow")..(aM.bestTell and(": "..aM.bestTell.label)or"")..". Look at "..(self.LOOK[tO]or"it closely")..".",true)
if aa.on("Scan")and aa.scans()>0 and not aa.scanned[aM.key]and c7.mode~="nightmare"and c7.mode~="endlessNightmare"and _J(aM.key)==_X then
aa.Scan(aM.key)
end
end
else
self.status="⚪ No Tell yet · watching everyone"
end
if vG then
self.status="🤝 Don't Shoot Anyone · don't shoot (Trust ending)"
end
if d5 and not w.shot and not w.decided then
local at=self.GuessAt
if(c7.mode=="nightmare"or c7.mode=="endlessNightmare")and(aM.tier or 0)<1 then
at=_e(1.5,at*.6)
end
if d5<=at+4 and aM.tier<3 then
self.status=_c("%d s left · best guess %s (%s)",_e(0,_p(d5)),aM.name or"?",sY(aM.p or 0))
end
if d5<=at then
w.decided=true
if Ed then
self:Say("noguess","Not guessing","This event can have no anomaly (or wants you to trust them): no guess.",true)
else
local g=aM.tier==3 and aM or self:BestGuess(el)or aM
self:Say("pick","Time's almost up",_c("Best guess: %s (%s, %s). Pick it now.",g.name or"?",sY(g.p or 0),g.bestTell and g.bestTell.label or"no clear Tell"),true)
end
end
end
if ai.last~=self.lastPL then
self.lastPL=ai.last
bh:Add("learn",_d(ai.last))
end
if bN.last and bN.last~=self.lastAL then
self.lastAL=bN.last
bh:Add("learn","Label: ".._d(bN.last))
end
end
local E5={Labels=false,Distance=true,Idle=true,Players=false,tags=_q({},{__mode="k"})}
aa.ESP=E5
function E5:Tag(au,mJ)
local t=self.tags[au]
if not t or not t.gui.Parent then
local o0=aJ("BillboardGui",{Name="FTAHub_Tag",Size=_w(220,34),StudsOffset=_x(0,2.6,0),AlwaysOnTop=true,Parent=df})
local Hf=aJ("TextLabel",{Size=_O(1,1),BackgroundTransparency=1,TextStrokeTransparency=.4,RichText=true,
Font=Enum.Font.GothamBold,TextSize=12,TextColor3=Color3.new(1,1,1),TextWrapped=true,Parent=o0})
t={gui=o0,lbl=Hf}
self.tags[au]=t
end
t.gui.Adornee=mJ
t.seen=true
return t
end
function E5:Update()
for _,t in _f(self.tags)do
t.seen=false
end
if self.Labels and ab.Enabled then
local bj=_v.CurrentCamera
for _,e in U(ab.Top or{})do
local m=e.key
if _J(m)==_X and e.head then
local t=self:Tag(m,e.head)
local bL={"<b>"..bh:Name(m).."</b>"}
local d4=e.tier or 0
_a(bL,({[0]="no Tell yet","Tell spotted","likely","ANOMALY"})[d4]..(e.bestTell and d4>0 and(" · "..e.bestTell.label)or""))
if self.Distance and bj then
_a(bL,_c("%dm",_p((e.head.Position-bj.CFrame.Position).Magnitude)))
end
t.lbl.Text=_h(bL,"\n")
end
end
end
if self.Players then
for _,p in U(cm:GetPlayers())do
local a0=p~=af and p.Character and p.Character:FindFirstChild(_0)
if a0 then
local t=self:Tag(p,a0)
t.lbl.Text="<b>"..p.DisplayName.."</b>"..(p:GetAttribute("Down")and" · DOWN"or"")
end
end
end
for k,t in _f(self.tags)do
if not t.seen then
t.gui:Destroy()
self.tags[k]=nil
end
end
end
;(function()
local Ko={
lights="look for a glow, red eyes, or someone who changed in the dark",
frozen="everyone freezes: the one still breathing or moving is the anomaly",
birthday="everyone claps: the anomaly is the one NOT clapping",
["67"]="everyone alternates hands: the anomaly moves both hands together",
run="the one running down the aisle: get distance, turn, shoot",
empty="looks empty: look up. It may hold no anomaly, so don't guess",
ticket="the one with no ticket, or who reacts to being asked",
clones="find the one detail that's different; it looks around",
nightshift="everyone sleeps: walk past them; the head that follows you",
mannequins="the figure that breathes",
upsidedown="the wagon flips: judge bodies, not movement",
parasite="it hops between bodies: the body it just landed in",
brake="mash to get up; the one running at you is the anomaly (Dead Stop)",
decoupling="the wagon splits: keep watching the passengers",
doppel="someone looks like you: the copy",
flashlight="check every limb: one that turns invisible is the anomaly",
chase="it comes for you: get distance, turn around, shoot",
ambush="one passenger waits to jump you: press the key the fight shows",
theyseeyou="removed from the game in v1.6",
coldsnap="everyone's breath shows in the cold: the one without breath",
candlelight="every flame burns gold: the one whose flame turns red",
krampus="a boss fight in Line 0, not a find-the-passenger wagon: the hub flags nobody",
trust="don't shoot anyone to get the trust ending",
smoke="you can't trust your eyes",
}
if not bI.trust then
local ev={key="trust",name="Don't Shoot",words={}}
_a(lM,ev)
bI.trust=ev
end
if not bI.smoke then
local ev={key="smoke",name="Smoke",words={}}
_a(lM,ev)
bI.smoke=ev
end
for k,h in _f(Ko)do
if bI[k]then
bI[k].hint=h
end
end
end)()
_j(aa.Connect,aa)
;(function()
local co=am:CreateTab("Auto")
co:CreateSection("Shoot, ping, tap and turn")
co:CreateLabel("Auto shot never fires on Krampus or Don't Shoot. Early = it fires once a sure red stays red; with that off it waits for the last seconds. Auto ping marks only sure reds, never a last-seconds guess. Auto turn looks away and back while you stand still.")
local function Am(ah,au,EM,o1,cv)
local ad=X.saved[au]
if ad==nil then
ad=EM
end
co:CreateToggle({Name=ah,CurrentValue=ad,Callback=function(v)
X.saved[au]=v
local e=o1()
if e then
e.On=v
if cv and not v then
cv(e)
end
end
_j(aa.SaveSettings)
end})
end
Am("Auto shot: normal wagons","autoShot",false,function()
return aa.Shooter
end)
Am("Auto shot: shooting events","autoShotEv",false,function()
return aa.ShotEv
end)
Am("Auto shot: early on a sure red","autoShotEarly",false,function()
return aa.ShotEarly
end)
co:CreateSlider({Name="Auto shot: seconds left",Range={1,6},Increment=1,Suffix="s",CurrentValue=_s(X.saved.autoShotSec)or 2,Callback=function(v)
X.saved.autoShotSec=v
if aa.Shooter then
aa.Shooter.sec=v
end
_j(aa.SaveSettings)
end})
Am("Auto ping: sure reds only","autoPing",false,function()
return aa.Pinger
end)
Am("Auto tap: brake and Ambush","autoTap",true,function()
return aa.Taps
end)
Am("Auto turn","turnUse",false,function()
return aa.Turn
end,function(e)
e.Stop()
end)
co:CreateSection("Hunt (works everywhere)")
co:CreateLabel("The Hunt gets more careful as a wagon goes on: it watches, focuses on yellow / orange passengers (their evidence stays longer, so a Tell that blinks still adds up), tells you to inspect them, alerts you when a second Tell shows, and at the deadline takes the most suspicious one. A wrong pick makes it wait longer before acting next time.")
co:CreateToggle({Name="Hunt alerts (inspect / second Tell / time's up)",CurrentValue=bT.Alerts,Callback=function(v)
bT.Alerts=v
end})
co:CreateSection("Helpers (Find The Anomaly only)")
co:CreateToggle({Name="Everything below at once (you still shoot yourself)",CurrentValue=aa.Auto.Farm==true,Callback=function(v)
aa.Auto.Farm=v
end})
local function AO(ah,au)
co:CreateToggle({Name=ah,CurrentValue=aa.Auto[au],Callback=function(v)
aa.Auto[au]=v
end})
end
AO("Auto scan suspects (scanner)","Scan")
AO("Auto walk to the next wagon","NextWagon")
AO("Auto pick cards (only the ones switched on below; skips the rest)","Cards")
AO("Auto ready at stations","Ready")
AO("Auto skip cutscenes","Skip")
AO("Back away from the Runner","Runner")
AO("Use a conductor radio when nothing shows after 5 s","Radio")
AO("Flip a lucky coin when nothing shows after 5 s","Coin")
AO("Grab hidden seat coins","Scavenge")
co:CreateDropdown({Name="After the run",Options={"Off","Ride again","Back to lobby"},CurrentOption=aa.Auto.AfterRun,Callback=function(v)
aa.Auto.AfterRun=v
end})
co:CreateSection("Cards: take or skip each one")
co:CreateLabel("Auto pick only takes cards switched on here, best first. If none of the three offered is on, it skips the offer (if the game doesn't allow that, the game's own timer picks after ~14 s).")
local xW={"KeenEye","LoudTell","ExtraTime","LuckyShot","LuckyCharm","Bounty","CoinBonus","Scavenger","FastFeet","Blackout","Crowd","NoTell","ShortFuse"}
local function qC(id)
local aZ=aa.Cards.INFO[id]
local aD=aZ and _c("Take %s (%s): %s",aZ[1],aZ[2],aZ[3])or("Take new card '"..id.."' (from an update, unknown effect)")
co:CreateToggle({Name=aD,CurrentValue=aa.Cards:Allowed(id),Callback=function(v)
aa.Cards.allow[id]=v
end})
end
for _,id in U(xW)do
qC(id)
end
co:CreateToggle({Name="Take cards it has never seen (new in an update)",CurrentValue=aa.Cards.takeUnknown,Callback=function(v)
aa.Cards.takeUnknown=v
end})
aa.Cards.newToggle=qC
co:CreateSection("Lobby")
AO("Auto queue","Queue")
co:CreateDropdown({Name="Mode",Options=aa.Queue.MODES,CurrentOption=table.find(aa.Queue.MODES,aa.Auto.QueueDiff)and aa.Auto.QueueDiff or"Normal",Callback=function(v)
aa.Auto.QueueDiff=_z(v)==_V and v[1]or v
end})
local F8={"1 player (solo)","2 players","3 players","4 players"}
co:CreateDropdown({Name="Party size",Options=F8,CurrentOption=F8[aa.Auto.QueueSize],Callback=function(v)
v=_z(v)==_V and v[1]or v
aa.Auto.QueueSize=_s(_i(_d(v),"%d"))or 1
end})
co:CreateToggle({Name="Friends only",CurrentValue=aa.Auto.QueueFriends,Callback=function(v)
aa.Auto.QueueFriends=v
end})
co:CreateSlider({Name="Wait for players (when the pad shows no timer)",Range={15,120},Increment=5,Suffix=" s",CurrentValue=aa.Auto.QueueWait,Callback=function(v)
aa.Auto.QueueWait=v
end})
co:CreateLabel("With 2-4 players it waits on the pad. If the countdown is about to end (or the wait above runs out) and nobody joined, it leaves and queues again, until at least one player joins. With 2 or more it starts even if the party isn't full. Solo starts at once.")
local zB=co:CreateParagraph({Title="Queue",Content="Off"})
aa.Queue.refresh=function()
zB:Set({Title="Queue",Content=aa.Queue.status})
end
AO("Auto claim the daily reward","Daily")
local Cn=co:CreateParagraph({Title="Hunt",Content=bT.status})
bT.refresh=function()
local st=bT.stats
Cn:Set({Title="Hunt · caution ".._c("%.1f",bT.Caution),Content=bT.status.._c(
"\nRed picks: %d right, %d wrong · deadline guesses: %d right, %d wrong · time ran out: %d\nGame link: %s",
st.redRight,st.redWrong,st.guessRight,st.guessWrong,st.timeouts,aa.remotes and"connected"or"not in Find The Anomaly (screen reading only)")})
end
end)()
;(function()
local kg=am:CreateTab("ESP")
kg:CreateSection("Passengers")
kg:CreateLabel("Outline colours are fixed: White = no Tell, Yellow = Tell spotted, Orange = more certain, Red = certain.")
kg:CreateToggle({Name="Outlines on passengers",CurrentValue=cN.Enabled,Callback=function(v)
cN.Enabled=v
if not v then
cN:Clear()
end
end})
kg:CreateToggle({Name="Outlines on odd objects",CurrentValue=cN.Objects,Callback=function(v)
cN.Objects=v
end})
kg:CreateToggle({Name="Name tags (short name, verdict, Tell)",CurrentValue=E5.Labels,Callback=function(v)
E5.Labels=v
end})
kg:CreateToggle({Name="Show distance on tags",CurrentValue=E5.Distance,Callback=function(v)
E5.Distance=v
end})
kg:CreateSection("World")
kg:CreateToggle({Name="Other players' names",CurrentValue=false,Callback=function(v)
E5.Players=v
end})
end)()
;(function()
local fL=am:CreateTab("Logs")
fL:CreateSection("Send your games to improve the hub")
fL:CreateButton({
Name="Copy training data (to send)",
Callback=function()
ai.Rec.Share(am)
end,
})
fL:CreateSection("Everything the hub sees and learns")
fL:CreateLabel("Each passenger gets a short name (P1, P2...) with its model name and idle. Logged: passengers, Tells and tier changes, the game's markers, events, what the Hunt decided, every label and lesson. Saved to FindTheAnomalyHub/logs in your executor folder. Nothing is uploaded.")
local m5=fL:CreateParagraph({Title="Recent",Content=bh:Recent(30,"All")})
fL:CreateDropdown({Name="Show",Options=bh.KINDS,CurrentOption="All",Callback=function(v)
bh.Filter=v
m5:Set({Title="Recent · "..v,Content=bh:Recent(30,v)})
end})
fL:CreateToggle({Name="Logging",CurrentValue=bh.Enabled,Callback=function(v)
bh.Enabled=v
end})
fL:CreateToggle({Name="Save logs to a file",CurrentValue=bh.ToFile,Callback=function(v)
bh.ToFile=v
end})
fL:CreateButton({Name="Save now",Callback=function()
local ok=bh:Flush()
am:Notify({Title="Logs",Content=ok and("Saved to "..bh.file)or"Nothing new to save, or this executor can't write files.",Duration=3})
end})
fL:CreateButton({Name="Copy recent log",Callback=function()
if X.setclipboard then
X.setclipboard(bh:Recent(200,bh.Filter))
am:Notify({Title="Logs",Content="Copied.",Duration=2})
end
end})
fL:CreateButton({Name="Clear",Callback=function()
table.clear(bh.list)
m5:Set({Title="Recent",Content="Nothing logged yet."})
end})
bh.refresh=function()
m5:Set({Title="Recent · "..bh.Filter.._c(" (%d lines)",#bh.list),Content=bh:Recent(30,bh.Filter)})
end
end)()
;(function()
local bY=am:CreateTab("Extras")
bY:CreateSection("General")
local J3
X.afkToggle=bY:CreateToggle({Name="Anti-AFK",CurrentValue=false,Callback=function(v)
X.afkOn=v
if J3 then
J3:Disconnect()
J3=nil
end
if v and _J(af.Idled)=="RBXScriptSignal"then
J3=af.Idled:Connect(function()
_j(function()
local vu=game:GetService("VirtualUser")
vu:CaptureController()
vu:ClickButton2(_I())
end)
end)
_a(aj,J3)
end
end})
bY:CreateToggle({Name="Turn off 3D rendering (AFK, saves GPU)",CurrentValue=false,Callback=function(v)
_j(aF.Set3dRenderingEnabled,aF,not v)
end})
if X.setfpscap then
bY:CreateSlider({Name="FPS cap",Range={30,240},Increment=10,Suffix="fps",CurrentValue=60,Callback=function(v)
_j(X.setfpscap,v)
end})
end
bY:CreateSection("Server")
bY:CreateButton({Name="Rejoin",Callback=function()
_j(bS.TeleportToPlaceInstance,bS,game.PlaceId,game.JobId,af)
end})
bY:CreateButton({Name="New server",Callback=function()
_j(bS.Teleport,bS,game.PlaceId,af)
end})
bY:CreateButton({Name="Copy this server's ID",Callback=function()
if X.setclipboard then
X.setclipboard(_d(game.JobId))
end
end})
bY:CreateSection("Connection")
local Rc={on=false,tries=0,nextAt=0,place=game.PlaceId,status="Off"}
aa.Reconnect=Rc
local Kk={DisconnectConnectionLost=true,DisconnectTimeout=true,DisconnectReceivePacketError=true,
DisconnectReceivePacketStreamError=true,DisconnectSendPacketError=true,DisconnectRaknetErrors=true,
DisconnectNoResponse=true,DisconnectTransportIoInternetError=true,DisconnectIdle=true}
local rP={}
_j(function()
for _,e in U(Enum.ConnectionError:GetEnumItems())do
if Kk[e.Name]then
rP[e.Value]=true
end
end
end)
_L(function()
_j(function()
local t=game:GetService("HttpService"):JSONDecode(game:HttpGet("https://games.roblox.com/v1/games?universeIds=".._d(game.GameId)))
local bF=t and t.data and t.data[1]and t.data[1].rootPlace
if bF and _z(bF.id)=="number"then
Rc.place=bF.id
end
end)
end)
local function Ac()
local ok,db=_j(function()
return game:GetService("GuiService"):GetErrorCode()
end)
if ok and db then
if _J(db)=="EnumItem"then
return Kk[db.Name]and db.Value or(db.Value~=0 and-db.Value or 0)
end
if _s(db)and _s(db)~=0 then
return _s(db)
end
end
local GR,n=_j(function()
local p=game:GetService("CoreGui").RobloxPromptGui.promptOverlay.ErrorPrompt
if p.Visible then
for _,d in U(p:GetDescendants())do
if d:IsA("TextLabel")then
local c=_i(d.Text,"[Ee]rror [Cc]ode:%s*(%d+)")
if c then
return _s(c)
end
end
end
end
end)
return GR and n or 0
end
local GH=bY:CreateParagraph({Title="Auto reconnect",Content="Off"})
function Rc.tick()
if not Rc.on then
return
end
local db=Ac()
if not rP[db]then
Rc.tries,Rc.pending=0,false
Rc.status="Watching the connection"
return
end
local ad=_g()
if not Rc.pending then
Rc.pending,Rc.nextAt=true,ad+5
Rc.status="Connection lost. Reconnecting in 5 s"
end
if ad>=Rc.nextAt and Rc.tries<6 then
Rc.tries=Rc.tries+1
Rc.nextAt=ad+_l(60,5*2^Rc.tries)
Rc.status=_c("Reconnecting (%d/6)",Rc.tries)
_j(function()
bS:Teleport(Rc.place,af)
end)
elseif Rc.tries>=6 then
Rc.status="Gave up after 6 tries: rejoin by hand"
end
end
X.rcToggle=bY:CreateToggle({Name="Auto reconnect (connection loss only, never kicks)",CurrentValue=false,Callback=function(v)
Rc.on=v
Rc.status=v and"Watching the connection"or"Off"
end})
local yj=0
_a(aj,aF.Heartbeat:Connect(function(dt)
yj=yj+dt
if yj<1 then
return
end
yj=0
_j(Rc.tick)
_j(function()
GH:Set({Title="Auto reconnect",Content=Rc.status})
end)
end))
X.extrasTab=bY
bY:CreateSection("Server hop")
local function KE(Fj)
local ok,bx=_j(function()
return game:HttpGet("https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder="..(Fj and"Asc"or"Desc").."&excludeFullGames=true&limit=100")
end)
local K5,t=_j(function()
return game:GetService("HttpService"):JSONDecode(bx)
end)
local rF={}
for _,sv in U(ok and K5 and _z(t)==_V and t.data or{})do
if sv.id~=game.JobId and(sv.maxPlayers or 0)>(sv.playing or 0)then
_a(rF,sv)
end
end
if#rF==0 then
am:Notify({Title="Server hop",Content="No other server found (or this executor can't look them up)."})
return
end
_t(rF,function(a,b)
return(a.playing or 0)<(b.playing or 0)
end)
local dj=Fj and rF[1]or rF[math.random(#rF)]
_j(bS.TeleportToPlaceInstance,bS,game.PlaceId,dj.id,af)
end
bY:CreateButton({Name="Join the smallest server",Callback=function()
_L(KE,true)
end})
bY:CreateButton({Name="Join a random server",Callback=function()
_L(KE,false)
end})
bY:CreateSection("Rewards and codes")
local fM={list={"SORRY4BUGS","LINE0","CHRISTMAS","HOHOHO","UPDATE1"},
done=_z(X.saved.codes)==_V and X.saved.codes or{},busy=false}
aa.Codes=fM
function fM.verdict(jh)
local t=_m(_d(jh or""))
if _b(t,"already",1,true)then
return"claimed"
end
if _b(t,"invalid",1,true)or _b(t,"expired",1,true)or _b(t,"not found",1,true)
or _b(t,"doesn't exist",1,true)or _b(t,"does not exist",1,true)or _b(t,"unknown",1,true)
or _b(t,"no longer",1,true)or _b(t,"not valid",1,true)then
return"dead"
end
if _b(t,"claimed",1,true)or _b(t,"redeemed",1,true)or _b(t,"success",1,true)
or _b(t,"reward",1,true)then
return"claimed"
end
return nil
end
local function wO(db,gF)
local r=aa.remote("RedeemCode")
if not r then
if not gF then
am:Notify({Title="Codes",Content="Open this in the lobby."})
end
return nil,"nolobby"
end
local ok,hD=_j(function()
if r:IsA("RemoteFunction")then
return r:InvokeServer(db)
end
r:FireServer(db)
return"sent"
end)
local jh=ok and(_z(hD)==_V and(hD.Message or hD.message or hD.Error or(hD.Ok and"Redeemed!")or"Done")or _d(hD))or"Failed"
if _z(hD)==_V and hD.Ok==true then
fM.done[db]="claimed"
elseif ok then
fM.done[db]=fM.verdict(jh)or fM.done[db]
end
if not gF then
am:Notify({Title="Code "..db,Content=_d(jh)})
end
return jh
end
fM.redeem=wO
function fM.claimAll()
if fM.busy then
return
end
if aa.inRun and aa.inRun()then
am:Notify({Title="Codes",Content="Codes are redeemed in the lobby. Press it again there."})
return
end
if not aa.remote("RedeemCode")then
am:Notify({Title="Codes",Content="Open this in the lobby."})
return
end
fM.busy=true
local fd,HI,dJ,oN={},{},{},0
for _,c in U(fM.list)do
if fM.done[c]then
oN=oN+1
else
local jh=wO(c,true)
local v=fM.done[c]
_a(v=="claimed"and fd or v=="dead"and HI or dJ,c..(v and""or(": ".._d(jh))))
_S(1.2)
end
end
fM.busy=false
local bi={}
if#fd>0 then _a(bi,"Claimed: ".._h(fd,", "))end
if#HI>0 then _a(bi,"Expired or invalid: ".._h(HI,", "))end
if#dJ>0 then _a(bi,"Unclear answer: ".._h(dJ,"; "))end
if oN>0 then _a(bi,oN.." already done before")end
am:Notify({Title="Claim all codes",Content=#bi>0 and _h(bi,"\n")or"Nothing to claim.",Duration=8})
if aa.SaveSettings then
_j(aa.SaveSettings)
end
end
bY:CreateButton({Name="Claim all codes ("..#fM.list.." known)",Callback=function()
_L(fM.claimAll)
end})
bY:CreateInput({Name="Redeem a code",PlaceholderText="Code, then Enter",RemoveTextAfterFocusLost=true,Callback=function(t)
if#_d(t)>1 then
_L(function()
wO(_d(t))
local c=_d(t)
if fM.done[c]=="claimed"and not table.find(fM.list,c)then
_a(fM.list,c)
end
end)
end
end})
bY:CreateButton({Name="Claim the daily reward",Callback=function()
am:Notify({Title="Daily",Content=aa.fire("CoinShop","DailyClaim")and"Claim sent"or"Open this in the lobby"})
end})
bY:CreateButton({Name="Claim the group reward",Callback=function()
_L(function()
local r=aa.remote("GroupReward")
if not(r and r:IsA("RemoteFunction"))then
am:Notify({Title="Group reward",Content="Open this in the lobby."})
return
end
local ok,hD=_j(r.InvokeServer,r,"Claim",true)
am:Notify({Title="Group reward",Content=(ok and _z(hD)==_V and hD.Ok)and"Claimed!"or"Couldn't claim (join the group and favourite the game first)"})
end)
end})
bY:CreateSection("Quests")
local ko=bY:CreateParagraph({Title="Daily and weekly",Content="Loading…"})
local function Bu()
local aw={}
for _,k in U({"Daily","Weekly"})do
local ok,t=_j(function()
return game:GetService("HttpService"):JSONDecode(aa.attr(k,"{}"))
end)
if ok and _z(t)==_V and _z(t.List)==_V then
_a(aw,k..":")
for _,q in U(t.List)do
_a(aw,_c("%s %s  %d/%d · %d coins",q.Done and"✓"or"•",_d(q.Text),q.Progress or 0,q.Goal or 0,q.Coins or 0))
end
end
end
return#aw>0 and _h(aw,"\n")or"No quests loaded yet (they load in the lobby)."
end
bY:CreateButton({Name="Refresh quests",Callback=function()
ko:Set({Title="Daily and weekly",Content=Bu()})
end})
ko:Set({Title="Daily and weekly",Content=Bu()})
bY:CreateSection("The game's own anomaly guide")
local z3=bY:CreateParagraph({Title="Guide",Content="Press the button to read it from the game."})
bY:CreateButton({Name="Load the guide (🔒 = not found yet, radio lines included)",Callback=function()
local aw,ff={},{}
for id in _d(aa.attr("Found","")):gmatch("[^,]+")do
ff[id]=true
end
_j(function()
local RS=aa.RS
local aZ=aa.Info()
local uU=RS:FindFirstChild("ConductorRadioLines",true)
local n4=uU and require(uU)or{}
for _,e in U(aZ)do
if not e.IndexHidden then
_a(aw,_c("%s%s (%s): %s%s",ff[e.Id]and""or"🔒 ",_d(e.Name),_d(e.Category),_d(e.Clue),n4[e.Id]and(" · Radio: ".._d(n4[e.Id]))or""))
end
end
end)
z3:Set({Title=_c("Guide (%d entries)",#aw),Content=#aw>0 and _h(aw,"\n")or"The guide isn't readable here."})
end})
bY:CreateSection("Performance")
local Dt={on=false,fx=_q({},{__mode="k"}),cons={}}
aa.LowGfx=Dt
local function Ln(d)
return d:IsA(_2)or d:IsA("Trail")or d:IsA("Smoke")or d:IsA("Sparkles")or d:IsA("Fire")
or d:IsA("BloomEffect")or d:IsA("BlurEffect")or d:IsA("SunRaysEffect")or d:IsA("DepthOfFieldEffect")
end
local function u5(d)
local bj=_v.CurrentCamera
if bj and d:IsDescendantOf(bj)then
return true
end
local u=d.Parent
while u and u~=_v do
if u.Name=="Passengers"or(u:IsA(_Y)and u:GetAttribute(_4)~=nil)then
return true
end
u=u.Parent
end
return aa.event=="Candlelight"or aa.event=="ColdSnap"
end
local function gF(d)
if Ln(d)and not u5(d)then
if Dt.fx[d]==nil then
Dt.fx[d]=d.Enabled
end
d.Enabled=false
end
end
function Dt.set(v)
Dt.on=v
_j(function()
settings().Rendering.QualityLevel=v and Enum.QualityLevel.Level01 or Enum.QualityLevel.Automatic
end)
for _,c in U(Dt.cons)do
c:Disconnect()
end
Dt.cons={}
for _,bF in U({_v,eZ})do
if v then
for _,d in U(bF:GetDescendants())do
_j(gF,d)
end
local c=bF.DescendantAdded:Connect(function(d)
_j(gF,d)
end)
_a(Dt.cons,c)
_a(aj,c)
end
end
if not v then
for d,kL in _f(Dt.fx)do
_j(function()
d.Enabled=kL
end)
end
Dt.fx=_q({},{__mode="k"})
end
aa.Light:Set("lowGraphics",v and"noShadow"or nil)
end
bY:CreateToggle({Name="Lag saver (shadows, post effects and train particles off)",CurrentValue=false,Callback=function(v)
Dt.set(v)
end})
bY:CreateLabel("Lag saver never touches passengers or their reflections, because breath, steam and flames on them are tells.")
bY:CreateSection("Ping")
local u0=bY:CreateParagraph({Title="Ping",Content="Measuring..."})
local mL={t=0,v={},fps=60}
aa.Ping=mL
function mL.Now()
local ms
_j(function()
ms=game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
end)
if _z(ms)~="number"then
_j(function()
ms=af:GetNetworkPing()*1000
end)
end
return _z(ms)=="number"and ms or nil
end
function mL.Text()
local ms,v=mL.Now(),mL.v
if not ms then
return"Your executor doesn't show the ping."
end
v[#v+1]=ms
if#v>20 then
_u(v,1)
end
local lo,hi,cV=_A,0,0
for _,x in U(v)do
lo,hi,cV=_l(lo,x),_e(hi,x),cV+x
end
local Ik=cV/#v
local If=mL.fps<28 and"Your phone is the slow part, not the connection: turn on Lag saver."or(hi-lo>120 and"The connection jumps around: move closer to the router or change between Wi-Fi and mobile data.")or(Ik>180 and"The server is far away: try the button below in the lobby.")or"Fine."
return _c("%d ms now · %d average · %d to %d · %d fps\n%s",_p(ms),_p(Ik),_p(lo),_p(hi),_p(mL.fps),If)
end
_a(aj,aF.Heartbeat:Connect(function(dt)
mL.fps=mL.fps*.97+_l(1/_e(dt,.001),240)*.03
mL.t=mL.t+dt
if mL.t>=3 then
mL.t=0
_j(u0.Set,u0,{Title="Ping",Content=mL.Text()})
end
end))
bY:CreateButton({Name="Join the lobby server with the lowest listed ping",Callback=function()
if aa.inRun()then
am:Notify({Title="Ping",Content="Only in the lobby: leaving now would end your run.",Duration=5})
return
end
_L(function()
local ag,aN
local ok=_j(function()
local MH=_c("https://games.roblox.com/v1/games/%s/servers/Public?sortOrder=Desc&excludeFullGames=true&limit=100",_d(game.PlaceId))
for _,s in U(game:GetService("HttpService"):JSONDecode(game:HttpGet(MH)).data or{})do
local ms=_s(s.ping)
if s.id==game.JobId then
aN=ms
elseif ms and ms>0 and(_s(s.playing)or 0)<(_s(s.maxPlayers)or 0)and(not ag or ms<ag.ms)then
ag={ms=ms,id=s.id}
end
end
end)
if not ok or not ag then
am:Notify({Title="Ping",Content="Roblox didn't give a server list. Try again in a minute.",Duration=6})
elseif aN and ag.ms>=aN-15 then
am:Notify({Title="Ping",Content=_c("You are already on a good one (%d ms, best other %d ms).",aN,ag.ms),Duration=6})
else
am:Notify({Title="Ping",Content=_c("Joining a server listed at %d ms.",ag.ms),Duration=6})
_j(bS.TeleportToPlaceInstance,bS,game.PlaceId,ag.id,af)
end
end)
end})
bY:CreateLabel("No script can make your internet faster. This shows what is slow. The listed ping is what the players in that lobby have, so yours can differ. The game picks the server for a run.")
bY:CreateSection("This session")
local IP=bY:CreateParagraph({Title="Session",Content="Play a wagon to fill this in."})
local t0,cI=_g(),0
_a(aj,aF.Heartbeat:Connect(function(dt)
cI=cI+dt
if cI<3 then
return
end
cI=0
local st,pl=bT.stats,ai.stats
local bC=st.redRight+st.guessRight
local f7=bC+st.redWrong+st.guessWrong+st.timeouts
local Lf=(_g()-t0)/60
_j(IP.Set,IP,{Title=_c("Session · %d min",_p(Lf)),Content=_c(
"Hunt: %d / %d right (%d certain, %d guesses) · %d wrong picks, %d timeouts\nLearned from %d wagons · %d found · %d reveals · %d false alarms silenced\nOdd-one-out: %d wagons learned · caution %.1f%s",
bC,f7,st.redRight,st.guessRight,st.redWrong+st.guessWrong,st.timeouts,
pl.wagons or 0,pl.found or 0,pl.revealed or 0,pl.falseAlarms or 0,bT.Odd and bT.Odd.n or 0,bT.Caution or 0,
as.wagonNumber and(" · wagon ".._d(as.wagonNumber))or"")})
end))
bY:CreateSection("Dark events")
aa.darkHelp=false
bY:CreateToggle({Name="Brighten the wagon during Lights Out / Flashlight (restores after)",CurrentValue=false,Callback=function(v)
aa.darkHelp=v
end})
local EZ=0
_a(aj,aF.Heartbeat:Connect(function(dt)
EZ=EZ+dt
if EZ<.5 then
return
end
EZ=0
local hv=aa.darkHelp and(aa.event=="Flashlight"or aa.event=="Lights"or aa.event=="LightsOut"or aa.event=="Blackout"or aa.curses.Blackout)
aa.Light:Set("darkEvent",hv and"soft"or nil)
if aa.Light:Active()then
aa.Light:Apply()
end
end))
bY:CreateLabel("A vanishing limb is easier to see lit. Glowing eyes and afterglow are easier in the dark: turn this off if you hunt those.")
bY:CreateSection("Hub")
aa.pauseKey=Enum.KeyCode.F6
X.pauseToggle=bY:CreateToggle({Name="Pause everything (engine, hunt, helpers)",CurrentValue=false,Callback=function(v)
v=v==true
if v==(aa.paused==true)then
return
end
aa.paused=v
if v then
aa.engineWas=ab.Enabled
ab.Enabled=false
else
ab.Enabled=aa.engineWas~=false
end
am:Notify({Title=v and"Paused"or"Resumed",Content=v and"Switch it off again to resume."or"Everything is running again."})
end})
bY:CreateKeybind({Name="Pause key (keyboard only)",CurrentKeybind="F6",ChangedCallback=function(k)
aa.pauseKey=Enum.KeyCode[k]or aa.pauseKey
end})
_a(aj,a7.InputBegan:Connect(function(ce,mZ)
if mZ or ce.KeyCode~=aa.pauseKey then
return
end
X.pauseToggle:Set(not aa.paused)
end))
bY:CreateButton({Name="Unload the hub",Callback=function()
am:Destroy()
end})
bY:CreateSection("Changelog")
for _,c in U(d0)do
bY:CreateParagraph({Title=c[1],Content=c[2]})
end
end)()
;(function()
local b9=game:GetService("HttpService")
local dh=X.saved or{}
_L(function()
_j(am.waitForScreen)
local ui=_z(dh.ui)==_V and dh.ui or{}
_j(am.SetLayout,am,ui.win)
local hp=am.toU and am.toU(ui.hud)
if hp then
c7.Frame.Position=hp
_j(c7.ClampOnScreen)
end
end)
local Hs=aa.headOf
local function kl(aR)
local bj=_v.CurrentCamera
if not(bj and aR)then
return nil
end
local sp,on=bj:WorldToViewportPoint(aR.Position)
return on and sp.Z>0 and _I(sp.X,sp.Y)or nil,bj
end
local jz={On=dh.tips~=false,Notify=dh.tipsNotify~=false,list={},done={},near={},wagonStart=nil,
lookedAway=false,awayFor=0,walked=0,lastRoot=nil,said={},AutoLook=dh.autoLook==true,looks=0}
aa.Tips=jz
local E6={
{"headphones","Walk right up to %s (headphones) and listen: music only you can hear up close is Bad Playlist."},
{"phone","Look at %s's phone screen up close: facing away, your face or a live feed of you (Wrong Screen, Caller ID, Live Feed)."},
{"pen","Read what %s is writing: your own name is Familiar Handwriting. A pen held the wrong way counts too."},
{"paper","Look at %s's paper: what it reads or writes can give it away."},
{"book","Watch %s's pages: pages turning by themselves, or far too fast, are a Tell."},
{"cup","Watch %s drink for a few sips: a sip that never ends (Bottomless Cup) or a cup held upside down (Upside Cup)."},
{"food","Watch %s eat: food that never gets smaller is Endless Lunch (smaller while you look away is just a bite)."},
{"bag","Look at %s's bag: breathing (Breathing Luggage), something reaching out of it (Carry-On) or a hand going in too deep (Bottomless Bag)."},
{"watch","Watch %s check the time: no watch on the wrist is Phantom Watch."},
{"ticket","Ticket Check: the one without a ticket, or who reacts badly when asked, is the Fare Dodger."},
}
local E7={
Sleep={"Walk past %s: a sleeper whose head turns to follow you is the Light Sleeper."},
Sleeping={"Walk past %s: a sleeper whose head turns to follow you is the Light Sleeper."},
Watch={"Watch %s check the time: no watch on the wrist is Phantom Watch."},
}
local function Et(e)
local k=e and e.kinds or{}
return k
end
function jz:NewWagon()
self.done,self.near,self.said={},_q({},{__mode="k"}),{}
self.lookedAway,self.awayFor,self.walked=false,0,0
self.orangeSince,self.looks={},0
self.wagonStart=ab.WagonStart
end
local Aw={neck="neck length",headOff="head offset",headYaw="head turn",pitchUp="head tilt",headScale="head size",headPulse="head pulsing",
reach="arm reach",armAsym="arm difference",legAsym="leg difference",wrist="wrist bend",wristVar="wrist wobble",armBend="arm curl",legFold="leg fold",
height="height",float="float",spike="twitching",stutter="stutter",speed="speed",yawVar="looking around",shift="moving while unseen",
transp="see-through",glow="glow",skinDist="skin colour"}
function jz:Compare(e,gi)
local tl=e.bestTell
local Em=tl and aa.Tok.FEAT[tl.key]
if not Em or not e.f or _J(e.model)~=_X then
return nil
end
local w=aa.W[e.model]
local av=(w and w.idleName)or e.model:GetAttribute(_4)
local k=Em[1]
local v=e.f[k]
if _z(v)~="number"then
return nil
end
local ay={}
for m,o in _f(gi)do
if o~=e and o.f and _z(o.f[k])=="number"then
local ow=aa.W[m]
local oi=(ow and ow.idleName)or(_J(m)==_X and m:GetAttribute(_4))
if oi==av then
_a(ay,o.f[k])
end
end
end
local ij=Aw[k]or k
local iA,oW=aa.Tok:Limits(av,k)
if#ay>=2 then
_t(ay)
return _c("next to %d others doing %s, its %s is %.2f (theirs %.2f to %.2f)%s",#ay,_d(av or"the same"),ij,v,ay[1],ay[#ay],
iA and(v<=iA and(not oW or v>=oW)and": inside what normal ones do, probably fine"or": outside what normal ones ever do")or"")
elseif iA then
return _c("its %s is %.2f; normal %s passengers stay between %.2f and %.2f%s",ij,v,_d(av),oW,iA,(v>iA or v<oW)and", so it stands out"or", so it's probably fine")
end
return nil
end
function jz:LookAwayForMe(bf)
local mj=aa.hard()
local on=self.AutoLook or aa.Auto.Farm
if not on or self.looking or(self.lookedAway and not aa.Auto.Farm)or self.looks>=(mj and 4 or 2)or not aa.watching()then
return
end
if(bf[1]and(bf[1].tier or 0)>=3)or(bT.w and bT.w.shot)or(bT.left and bT.left<4)or _g()-(ab.WagonStart or _g())<(mj and 3 or 6)or _g()-(self.lookAt or-99)<(mj and 5 or 8)then
return
end
if aa.scanning or aa.attr("ScannerOut")or aa.attr("CardPickOpen")or aa.attr("BrakeDown")or aa.attr("FightCam")then
return
end
local bj=_v.CurrentCamera
if not bj or bj.CameraType==Enum.CameraType.Scriptable then
return
end
self.looking,self.lookAt,self.looks=true,_g(),self.looks+1
local eS=bj.CFrame
local v1=eS*CFrame.Angles(0,math.pi,0)
local ah,t0="FTAHubLookAway",_g()
bh:Add("hunt","Looking away for 2 s so anything that moves while unseen gives itself away")
_j(function()
aF:BindToRenderStep(ah,(Enum.RenderPriority.Camera.Value or 200)+1,function()
if _g()-t0<(mj and 1.5 or 2.2)and not(bT.w and bT.w.shot)then
_j(function()
bj.CFrame=CFrame.new(bj.CFrame.Position)*(v1-v1.Position)
end)
else
_j(aF.UnbindFromRenderStep,aF,ah)
_j(function()
bj.CFrame=CFrame.new(bj.CFrame.Position)*(eS-eS.Position)
end)
self.looking=false
end
end)
end)
_H(3,function()
if self.looking then
_j(aF.UnbindFromRenderStep,aF,ah)
self.looking=false
end
end)
end
function jz:Learned(ac,gi)
local W,TK=aa.World,aa.Tok
local ev=aa.event~="Off"and aa.event or nil
if ev then
local aM=W:TopCaught(ev,2)
if#aM>0 then
local aV={}
for _,r in U(aM)do
local c=bB[r.k]
_a(aV,r.k..(r.v>1 and(" ×"..r.v)or"")..(c and c.clue and(" (".._m(_r(c.clue,1,60))..")")or""))
end
_a(ac,"In "..(bI[aa.EVENT_MAP[ev]or""]and bI[aa.EVENT_MAP[ev]].name or ev).." wagons you've caught ".._h(aV,", ")..". Check for that first.")
end
end
local Bq,rL=nil,false
for m in _f(gi)do
local w=aa.W[m]
local av=w and w.idleName
if av and TK.On then
if TK:Normals(av)<TK.MIN_NORMALS and not Bq then
Bq={m=m,idle=av}
end
if(w.jmSecs or 0)<8 and TK:Normals(av)>=TK.MIN_NORMALS and w.jm and next(w.jm)then
rL=true
end
end
end
if rL then
_a(ac,"Keep everyone in view for about 8 seconds: the hub checks whether any part of them stops moving (frozen joints).")
end
if Bq then
_a(ac,_c("%s is %s, which the hub has seen on fewer than %d normal passengers, so it's careful there. Compare it by eye with others doing the same.",
bh:Name(Bq.m),_d(Bq.idle),TK.MIN_NORMALS))
end
end
function jz:Tick(dt)
if ab.WagonStart~=self.wagonStart then
self:NewWagon()
end
local ac={}
local gi=ab.Entries or{}
local r=aa.root and aa.root()
local F1=false
for m in _f(gi)do
local hd=Hs(m)
local sp=hd and kl(hd)
if sp then
F1=true
end
if r and hd and(hd.Position-r.Position).Magnitude<7 then
self.near[m]=(self.near[m]or 0)+dt
end
end
if next(gi)then
self.awayFor=F1 and 0 or self.awayFor+dt
if self.awayFor>=1.2 then
self.lookedAway=true
end
end
if r then
if self.lastRoot then
self.walked=self.walked+((r.Position-self.lastRoot)*_x(1,0,1)).Magnitude
end
self.lastRoot=r.Position
end
local tY={}
local bf={}
for _,e in _f(gi)do
if(e.tier or 0)>=1 then
_a(bf,e)
end
end
_t(bf,function(a,b)
return(a.p or 0)>(b.p or 0)
end)
self.orangeSince=self.orangeSince or{}
for i=1,_l(2,#bf)do
local e=bf[i]
local tl=e.bestTell
local tO=tl and tl.family
local aR=e.rig and(e.rig.root or e.rig.head)
local hG=(r and aR and aR.Parent)and(aR.Position-r.Position).Magnitude or 0
if(e.tier or 0)>=2 then
self.orangeSince[e.key]=self.orangeSince[e.key]or _g()
end
local e7=self.orangeSince[e.key]and _g()-self.orangeSince[e.key]or 0
if hG>12 then
_a(ac,_c("%s Walk up to %s (%d studs away): small tells only show up close. Then check %s.",eG[e.tier]or"",
e.name or"?",_p(hG+.5),bT.LOOK[tO]or"it closely"))
else
local K7,vS=_j(self.Compare,self,e,gi)
vS=K7 and vS or nil
if(e.tier or 0)==2 and e7>8 then
_a(ac,_c("%s Still not sure about %s%s. Look away from it for 2 seconds and back. Don't shoot on orange alone.",
eG[e.tier]or"",e.name or"?",vS and(": "..vS)or", so compare it with someone doing the same thing"))
else
_a(ac,_c("%s Look closer at %s: %s. Check %s.%s",eG[e.tier]or"",e.name or"?",
tl and _m(tl.label)or"something is off",bT.LOOK[tO]or"it closely",vS and(" ".._P(_r(vS,1,1)).._r(vS,2)..".")or""))
end
end
end
if#bf==0 or(bf[1].tier or 0)<2 then
_j(self.Learned,self,ac,gi)
local ie=_g()-(ab.WagonStart or _g())
if ie>4 and aa.Copy.turns<4 then
_a(ac,#bf==0 and 1 or#ac+1,"Turn left and right 3 or 4 times: Copycat only gives itself away when you turn your head.")
end
if ie>4 and not self.lookedAway then
_a(ac,"Look away for 2 seconds, then back: some only move when nobody watches (The Watcher, Seat Thief, things appearing).")
end
local l5={}
tY={}
for m,e in _f(gi)do
local k=Et(e)
for _,ar in U(E6)do
local ak,ax=ar[1],ar[2]
if k[ak]and not l5[ak]and(self.near[m]or 0)<1.5 then
l5[ak]=true
tY[m]=ak
_a(ac,_c(ax,e.name or"them"))
end
end
local av
_j(function()
av=_J(m)==_X and m:GetAttribute(_4)
end)
local ar=av and E7[_d(av)]
if ar and not l5["idle:".._d(av)]and(self.near[m]or 0)<1.5 then
l5["idle:".._d(av)]=true
tY[m]=_d(av)
_a(ac,_c(ar[1],e.name or"them"))
end
end
local MN,kq=_j(function()
return#lH:Playing()
end)
if MN and kq>0 then
_a(ac,"Something is making a sound: get close to each passenger and listen (The Murmur, Click Click Click, Bad Playlist).")
end
if#dO.windows>0 and#dC.planes==0 then
_a(ac,"Look at the windows: a missing or wrong reflection gives it away (No Reflection, Back of the Head, Watching Glass).")
end
if self.walked<6 and ie>6 then
_a(ac,"Walk up and down the aisle: heads that follow you or turn with your camera give themselves away.")
end
if ab.ctx and ab.ctx.dark then
_a(ac,"It's dark: look for what still glows (Afterglow, Night Eyes, Night Stand).")
end
end
_j(self.LookAwayForMe,self,bf)
while#ac>5 do
_u(ac)
end
self.list=ac
self.checks=tY
if self.Notify and bT.Alerts and#bf==0 and ac[1]and _g()-(ab.WagonStart or 0)>6 and not self.said[ac[1]]then
self.said[ac[1]]=true
if not self.said._n or self.said._n<2 then
self.said._n=(self.said._n or 0)+1
_j(function()
am:Notify({Title="Tip",Content=ac[1],Duration=5})
end)
end
end
end
function jz:First()
return self.On and self.list[1]or nil
end
local cH={
Claim=dh.lobby and dh.lobby.Claim==true,Spin=dh.lobby and dh.lobby.Spin==true,
Chest=dh.lobby and dh.lobby.Chest==true,Gifts=dh.lobby and dh.lobby.Gifts==true,
Group=dh.lobby and dh.lobby.Group==true,Keep=(dh.lobby and _s(dh.lobby.Keep))or 500,
at={},pressed=_q({},{__mode="k"}),found={},groupDone=false,
}
aa.Lobby=cH
local Nb={"quest","reward","daily","weekly","christmas","xmas","advent","calendar","gift","present","event",
"candy","season","winter","snow","spin","wheel","chest","crate","box","case","mission","task","challenge"}
local Ki={"R$","ROBUX","BUY WITH","PURCHASE","PREMIUM","VIP","GAMEPASS","GAME PASS","\u{E002}"}
local Ku={CLAIM=true,["CLAIM!"]=true,COLLECT=true,["CLAIM REWARD"]=true,["CLAIM ALL"]=true,["COLLECT ALL"]=true,REDEEM=true}
function cH.here()
return aa.LOBBIES and aa.LOBBIES[game.PlaceId]and not aa.inRun()
end
local function jb(b)
local bi={}
if b:IsA("TextButton")then
_a(bi,b.Text)
end
for _,d in U(b:GetDescendants())do
if d:IsA("TextLabel")then
_a(bi,d.Text)
end
end
return _P(_h(bi," "))
end
local function yV(b)
local aV,a={},b
for _=1,9 do
if not a or a:IsA("PlayerGui")then
break
end
_a(aV,_m(a.Name))
a=a.Parent
end
return _h(aV,"/")
end
local function jR(s,ec,eU)
for _,w in U(ec)do
if _b(s,eU and w or _m(w),1,true)then
return w
end
end
return nil
end
local function GN(b)
local aU=b.Parent
local t=jb(b).." "..((aU and aU:IsA("GuiObject"))and jb(aU)or"")
return jR(t,Ki,true)~=nil
end
local function AV(b)
local a=b
for _=1,9 do
if not a then
return false
end
local n=_m(a.Name)
if _b(n,"template",1,true)or _b(n,"prefab",1,true)or _b(n,"example",1,true)then
return true
end
a=a.Parent
end
return false
end
local function ES()
local pg=af:FindFirstChild("PlayerGui")
local aw={}
for _,d in U(pg and pg:GetDescendants()or{})do
if d:IsA("GuiButton")and not AV(d)and not(am.Gui and d:IsDescendantOf(am.Gui))and aa.Tap.visible(d)then
_a(aw,d)
end
end
return aw
end
local function n5(b,aL)
if cH.pressed[b]and _g()-cH.pressed[b]<6 then
return false
end
cH.pressed[b]=_g()
_j(aa.Tap.press,b)
bh:Add("game",_c("Lobby: %s (%s)",aL,b:GetFullName()))
return true
end
local we={"total","earned","lifetime","spent","gained","run","bonus","per","multi","max","best"}
function cH.balance(ij)
local yO,dJ
local function gu(ah,v)
local n=_m(ah)
if _z(v)~="number"or not _b(n,ij,1,true)or jR(n,we)then
return
end
if n==ij or n==ij.."s"then
yO=v
elseif dJ==nil then
dJ=v
end
end
local ok,at=_j(function()
return af:GetAttributes()
end)
for k,v in _f(ok and at or{})do
gu(k,v)
end
local ls=af:FindFirstChild("leaderstats")
for _,v in U(ls and ls:GetChildren()or{})do
if v:IsA("IntValue")or v:IsA("NumberValue")then
gu(v.Name,v.Value)
end
end
return yO or dJ
end
local function zo()
local ok,at=_j(function()
return af:GetAttributes()
end)
for k,v in _f(ok and at or{})do
local lk=_m(k)
if _z(v)=="number"and v>0 and _b(lk,"spin",1,true)and not _b(lk,"time",1,true)and not _b(lk,"cooldown",1,true)then
return v
end
end
return 0
end
local function D8(aU)
local t=jb(aU)
local ag
for yp in _F(t,"(%d[%d,]*)")do
local n=_s((_o(yp,",","")))
if n and n>=10 then
ag=_e(ag or 0,n)
end
end
return ag,_b(t,"CANDY",1,true)and"candy"or"coin"
end
function cH:Tick()
if not self.here()then
return
end
local ad=_g()
if self.Group and not self.groupDone and(not self.at.group or ad-self.at.group>60)then
self.at.group=ad
local rf=aa.remote("GroupReward")
if rf and rf:IsA("RemoteFunction")then
local ok,st=_j(rf.InvokeServer,rf,"Status")
if ok and _z(st)==_V and st.Claimed then
self.groupDone=true
elseif ok and _z(st)==_V and st.InGroup~=false then
local K9,hD=_j(rf.InvokeServer,rf,"Claim",true)
if K9 and _z(hD)==_V and hD.Ok then
self.groupDone=true
bh:Add("game","Claimed the Free Rewards chest")
end
end
end
end
if self.at.scan and ad-self.at.scan<2 then
return
end
self.at.scan=ad
local ac=ES()
local tX={}
for _,b in U(ac)do
local jh=_o(jb(b),"^%s*(.-)%s*$","%1")
local cj=yV(b)
local Jq=jR(cj,Nb)~=nil
if self.Claim and Jq and Ku[jh]and b.Active~=false and not GN(b)then
n5(b,"claimed "..jh)
elseif self.Spin and(_b(cj,"spin",1,true)or _b(cj,"wheel",1,true))and _b(jh,"SPIN",1,true)
and not GN(b)and(_b(jh,"FREE",1,true)or zo()>0)then
n5(b,"spun the wheel")
elseif self.Chest and(_b(cj,"chest",1,true)or _b(cj,"crate",1,true)or _b(cj,"lootbox",1,true)
or _b(cj,"present",1,true))and(jh=="OPEN"or jh=="UNLOCK"or _b(jh,"^OPEN")or _b(jh,"^BUY"))and not GN(b)then
local aU=b.Parent
local Fp,fO=D8(aU or b)
if Fp then
_a(tX,{b=b,price=Fp,cur=fO})
end
end
end
if self.Chest and#tX>0 and(not self.at.chest or ad-self.at.chest>10)then
_t(tX,function(a,b)
return a.price>b.price
end)
for _,c in U(tX)do
local M0=cH.balance(c.cur)or 0
if M0-c.price>=self.Keep then
self.at.chest=ad
n5(c.b,_c("opened the best chest it could afford (%d %s)",c.price,c.cur))
break
end
end
end
if self.Gifts and X.fireproximityprompt and(not self.at.gifts or ad-self.at.gifts>5)then
self.at.gifts=ad
for _,d in U(_v:GetDescendants())do
if d:IsA("ProximityPrompt")and d.Enabled then
local cj=yV(d)
local EY=_P(_d(d.ActionText).." ".._d(d.ObjectText))
if jR(cj,{"gift","present","chest","candy","reward","advent","stocking"})and not jR(EY,Ki,true)and not _b(EY,"BUY",1,true)then
if not self.pressed[d]or _g()-self.pressed[d]>30 then
self.pressed[d]=_g()
_j(X.fireproximityprompt,d)
bh:Add("game","Lobby: pressed ".._d(d.ActionText).." on "..d.Parent:GetFullName())
end
end
end
end
end
end
function cH.Discover()
local aw={}
local function b4(s)
_a(aw,s)
end
local Fu,RS=_j(function()
return aa.RS or game:GetService("ReplicatedStorage")
end)
RS=Fu and RS or nil
local ec={"quest","spin","wheel","chest","crate","gift","present","advent","calendar","christmas","xmas","candy","snow","winter","reward","claim","event","season"}
for _,d in U(RS and RS:GetDescendants()or{})do
if(d:IsA("RemoteEvent")or d:IsA("RemoteFunction")or d:IsA("ModuleScript")or d:IsA("Folder"))and jR(_m(d.Name),ec)then
b4(d.ClassName.."  "..d:GetFullName())
end
end
local pg=af:FindFirstChild("PlayerGui")
for _,d in U(pg and pg:GetChildren()or{})do
if jR(_m(d.Name),ec)then
b4("Menu  "..d.Name)
end
end
local ok,at=_j(function()
return af:GetAttributes()
end)
for k,v in _f(ok and at or{})do
if jR(_m(k),ec)or _z(v)==_Z and _r(v,1,1)=="{"then
b4(_c("Attribute  %s = %s",k,_r(_d(v),1,80)))
end
end
_t(aw)
return aw
end
function cH.Quests()
local aG={}
local ok,at=_j(function()
return af:GetAttributes()
end)
for k,v in _f(ok and at or{})do
if _z(v)==_Z and _r(v,1,1)=="{"then
local K5,t=_j(b9.JSONDecode,b9,v)
if K5 and _z(t)==_V and _z(t.List)==_V then
_a(aG,"<b>"..k.."</b>")
for _,q in U(t.List)do
_a(aG,_c("%s %s  %s/%s%s",q.Done and"✓"or"•",_d(q.Text or q.Name or"?"),_d(q.Progress or 0),_d(q.Goal or"?"),
q.Coins and(" · "..q.Coins.." coins")or(q.Candy and(" · "..q.Candy.." candy")or"")))
end
end
end
end
return#aG>0 and _h(aG,"\n")or"No quests loaded yet (they show in the lobby)."
end
local qX="https://raw.githubusercontent.com/mapleleaf27/anomaly-hub/main/hub.lua"
local AL={on=dh.alV~=2 or dh.autoload~=false,queued=false,
url=(_z(dh.loaderUrl)==_Z and dh.loaderUrl~=""and not _b(dh.loaderUrl,"kAMm4v85",1,true)and not _b(dh.loaderUrl,"NAG9jPzD",1,true))and dh.loaderUrl or qX}
local lL="if game.GameId == 10774254581 or game.GameId == 10779792441 then "
local Dh="local okS, sF = pcall(readfile, '"..X.SETTINGS_FILE.."') "
.."if not (okS and type(sF) == 'string' and string.find(sF, '\"autoload\":false', 1, true)) then\n"
function AL.body()
local G=X.genv()
if _z(G.FTAHubLoader)==_Z and#G.FTAHubLoader>0 then
return G.FTAHubLoader
end
local wait="if not game:IsLoaded() then game.Loaded:Wait() end local P = game:GetService('Players') while not P.LocalPlayer do task.wait(0.1) end task.wait(1) "
if _i(AL.url,"^https?://")then
return lL.."task.spawn(function() "..wait.."local src for i = 1, 4 do local u = ".._c("%q",AL.url).." u = u .. (string.find(u, '?', 1, true) and '&' or '?') .. 'nc=' .. tostring(os.time()) .. tostring(i) "
.."local ok, r = pcall(game.HttpGet, game, u, true) if ok and type(r) == 'string' and #r > 1000 then src = r break end task.wait(i * 2) end "
.."if src and writefile and isfile and isfile('FindTheAnomalyHub.lua') then pcall(writefile, 'FindTheAnomalyHub.lua', src) end "
.."if not src and isfile and isfile('FindTheAnomalyHub.lua') then src = readfile('FindTheAnomalyHub.lua') end if src then loadstring(src)() end end) end"
end
if X.isfile and X.isfile("FindTheAnomalyHub.lua")then
return lL.."task.spawn(function() "..wait.."loadstring(readfile('FindTheAnomalyHub.lua'))() end) end"
end
return nil
end
function AL.loader()
local b=AL.body()
return b and(Dh..b.."\nend")or nil
end
function AL.queue()
if not AL.on or AL.queued then
return AL.queued
end
local Mk,db=X.queue_on_teleport,AL.loader()
if Mk and db then
local ok=_j(Mk,db)
AL.queued=ok
if ok then
bh:Add("game","Auto-load is queued: the hub starts again in the next server")
end
end
return AL.queued
end
_j(function()
_a(aj,af.OnTeleport:Connect(function(jl)
if jl==Enum.TeleportState.Started or jl==Enum.TeleportState.InProgress then
AL.queue()
elseif jl==Enum.TeleportState.Failed then
AL.queued=false
end
end))
end)
local rT
local function EO()
return{
auto=aa.Auto,
hunt={GuessAt=bT.GuessAt,Alerts=bT.Alerts},
cards={allow=aa.Cards.allow,takeUnknown=aa.Cards.takeUnknown},
tips=jz.On,autoLook=jz.AutoLook,tipsNotify=jz.Notify,
codes=aa.Codes and aa.Codes.done or nil,
lobby={Claim=cH.Claim,Spin=cH.Spin,Chest=cH.Chest,Gifts=cH.Gifts,Group=cH.Group,Keep=cH.Keep},
ui={win=am.GetLayout and am:GetLayout()or nil,hud=am.udim and am.udim(c7.Frame.Position)or nil},
gameSignalsOnly=ab.GameSignalsOnly,gameCode=X.saved.gameCode,autoShot=X.saved.autoShot,autoShotEv=X.saved.autoShotEv,autoShotEarly=X.saved.autoShotEarly,autoShotSec=X.saved.autoShotSec,autoPing=X.saved.autoPing,autoTap=X.saved.autoTap,pingForm=X.saved.pingForm,filmOn=X.saved.filmOn,turnUse=X.saved.turnUse,bpOn=X.saved.bpOn,expOn=X.saved.expOn,sigOn=X.saved.sigOn,phOn=X.saved.phOn,ixOn=X.saved.ixOn,ghOn=X.saved.ghOn,twOn=X.saved.twOn,jgOn=X.saved.jgOn,lastSec=X.saved.lastSec,eeOn=X.saved.eeOn,corePure=X.saved.corePure,who=X.saved.who,wagonRec=X.saved.wagonRec,
tokOn=aa.Tok.On,tokResearch=aa.Tok.Research,recOn=ai.Rec.On,
autoload=AL.on,alV=2,loaderUrl=(AL.url~=""and AL.url~=qX)and AL.url or nil,afk=X.afkOn==true,reconnect=aa.Reconnect and aa.Reconnect.on==true,
}
end
local function fC()
if not(X.writefile and aa.Auto)then
return
end
local ok,bx=_j(b9.JSONEncode,b9,EO())
if ok and bx~=rT then
rT=bx
_j(X.writefile,X.SETTINGS_FILE,bx)
end
end
aa.SaveSettings=fC
local kE=am:CreateTab("Tips")
kE:CreateSection("Right now")
local DT=kE:CreateParagraph({Title="Tips",Content="Walk into a wagon."})
kE:CreateToggle({Name="Tips (also on the HUD)",CurrentValue=jz.On,Callback=function(v)
jz.On=v
end})
kE:CreateToggle({Name="Pop up a tip when nothing shows for a while (2 per wagon at most)",CurrentValue=jz.Notify,Callback=function(v)
jz.Notify=v
end})
kE:CreateSection("Playing with others")
kE:CreateLabel("Use the game's own ping (the ping button on a phone, F on a keyboard) on a passenger to mark it for your team (a yellow outline with your name). Mark a suspect and let a teammate check its Tell before anyone shoots; one wrong shot costs a heart for the run.")
local dD=am:CreateTab("Lobby")
dD:CreateLabel("Everything here works only in the lobby and switches itself off in a run. It never spends Robux: anything showing R$, Robux or a game pass is skipped, and Roblox's purchase prompt is never pressed.")
dD:CreateSection("Rewards")
dD:CreateToggle({Name="Auto claim quests and rewards (Christmas ones too)",CurrentValue=cH.Claim,Callback=function(v)
cH.Claim=v
end})
dD:CreateToggle({Name="Auto spin (free spins only)",CurrentValue=cH.Spin,Callback=function(v)
cH.Spin=v
end})
dD:CreateToggle({Name="Auto claim the Free Rewards chest (group + favourite)",CurrentValue=cH.Group,Callback=function(v)
cH.Group=v
end})
dD:CreateToggle({Name="Collect gifts and chests standing in the lobby (E prompts)",CurrentValue=cH.Gifts,Callback=function(v)
cH.Gifts=v
end})
dD:CreateButton({Name="Claim all codes",Callback=function()
if aa.Codes then
_L(aa.Codes.claimAll)
end
end})
dD:CreateSection("Chests")
dD:CreateToggle({Name="Auto open the best chest you can afford (coins or candy)",CurrentValue=cH.Chest,Callback=function(v)
cH.Chest=v
end})
dD:CreateSlider({Name="Always keep at least",Range={0,5000},Increment=50,Suffix="",CurrentValue=cH.Keep,Callback=function(v)
cH.Keep=v
end})
dD:CreateSection("Quests")
local ko=dD:CreateParagraph({Title="Quests",Content=cH.Quests()})
dD:CreateSection("What's in this update")
dD:CreateButton({Name="Find what the game has (Christmas menus, quests, spins, chests)",Callback=function()
local ff=cH.Discover()
for _,l in U(ff)do
bh:Add("game","Found: "..l)
end
if X.setclipboard and#ff>0 then
_j(X.setclipboard,_h(ff,"\n"))
end
am:Notify({Title=_c("Found %d things",#ff),Content=#ff>0 and(_h(ff,"\n",1,_l(8,#ff))..(X.setclipboard and"\n(the full list is copied to your clipboard and in the Logs tab)"or""))or"Nothing with those names here. Try it in the lobby.",Duration=10})
end})
local Ex=X.extrasTab
if Ex then
Ex:CreateSection("Auto-load in every new server")
local xI=Ex:CreateParagraph({Title="Auto-load",Content="Off"})
local function qL()
local db=AL.loader()
if not AL.on then
return"Off"
elseif not X.queue_on_teleport then
return"Your executor has no queue_on_teleport: use its auto-execute folder (see below)."
elseif not db then
return"Needs to know where the hub is: paste a raw link to your copy below, or save this script as FindTheAnomalyHub.lua in your executor's workspace folder."
end
return AL.queued and"Queued: the hub starts again after the next teleport (queue, new wagon server, lobby, hop, reconnect)."or"Waiting for a teleport."
end
Ex:CreateToggle({Name="Load the hub again after every teleport",CurrentValue=AL.on,Callback=function(v)
AL.on=v
if v then
AL.queue()
end
_j(fC)
xI:Set({Title="Auto-load",Content=qL()})
end})
Ex:CreateInput({Name="Link to your copy of the hub (raw)",CurrentValue=AL.url,PlaceholderText="https://.../raw (optional)",Callback=function(ax)
ax=_o(ax or"","%s","")
if ax~=""and not _i(ax,"^https?://")then
am:Notify({Title="Not a link",Content="Paste a raw link that starts with https://, or leave it empty to use the FindTheAnomalyHub.lua file."})
return
end
AL.url,AL.queued=ax,false
AL.queue()
_j(fC)
xI:Set({Title="Auto-load",Content=qL()})
end})
Ex:CreateButton({Name="Save it so auto-load always works (writes FindTheAnomalyHub.lua)",Callback=function()
if not(AL.url~=""and X.writefile)then
am:Notify({Title="Needs a link",Content="Put a raw link to your copy above first (or save the script as FindTheAnomalyHub.lua in your executor's workspace folder yourself).",Duration=7})
return
end
local ok,hU=_j(game.HttpGet,game,AL.url..(_b(AL.url,"?",1,true)and"&"or"?").."nc="..os.time(),true)
if ok and _z(hU)==_Z and#hU>1000 and _j(X.writefile,"FindTheAnomalyHub.lua",hU)then
am:Notify({Title="Saved",Content="FindTheAnomalyHub.lua is in your workspace folder. Auto-load uses it if the link is down."})
else
am:Notify({Title="Couldn't download it",Content="Check the link opens as plain text."})
end
end})
Ex:CreateLabel("Leaving the game and joining again is not a teleport: for that, put the line below in your executor's auto-execute folder (it only starts the hub in Find The Anomaly, and never twice).")
Ex:CreateButton({Name="Copy the auto-execute line",Callback=function()
local cQ=AL.body()or(lL.."task.spawn(function() if not game:IsLoaded() then game.Loaded:Wait() end loadstring(readfile('FindTheAnomalyHub.lua'))() end) end")
if X.setclipboard then
_j(X.setclipboard,cQ)
am:Notify({Title="Copied",Content="Paste it into a file in your executor's autoexec folder. It reads FindTheAnomalyHub.lua from your workspace folder."})
else
bh:Add("game","Auto-execute line: "..cQ)
am:Notify({Title="No clipboard here",Content="The line is in the Logs tab."})
end
end})
Ex:CreateLabel("Your settings (auto queue, auto farm, card switches, lobby helpers, auto-load...) are saved by themselves and come back in the next server.")
_a(aj,aF.Heartbeat:Connect(function()
if(cH.alAt or 0)+2<_g()then
cH.alAt=_g()
_j(function()
xI:Set({Title="Auto-load",Content=qL()})
end)
end
end))
end
local cI,qZ=0,0
_a(aj,aF.Heartbeat:Connect(function(dt)
cI,qZ=cI+dt,qZ+dt
if cI<.5 then
return
end
local uJ=cI
cI=0
_j(jz.Tick,jz,uJ)
_j(cH.Tick,cH)
if qZ>=3 then
qZ=0
_j(function()
DT:Set({Title="Tips",Content=#jz.list>0 and _h(jz.list,"\n")or"Nothing to add: keep watching."})
end)
_j(function()
ko:Set({Title="Quests",Content=cH.Quests()})
end)
fC()
end
end))
if dh.afk and X.afkToggle then
_j(X.afkToggle.Set,X.afkToggle,true)
end
if dh.reconnect and X.rcToggle then
_j(X.rcToggle.Set,X.rcToggle,true)
end
if AL.on then
AL.queue()
if X.queue_on_teleport and not AL.loader()then
_H(6,function()
_j(am.Notify,am,{Title="Auto-load needs one step",Content="To start again by itself in the train and back in the lobby, paste a raw link to your copy in Extras > Auto-load, or save this script as FindTheAnomalyHub.lua in your executor's workspace folder.",Duration=9})
end)
end
end
local G=X.genv()
local yf=true
G.FTAHubLive={at=_g(),alive=function()
return yf
end,close=function()
am:Destroy()
end}
_a(am.OnDestroy,function()
yf=false
fC()
end)
end)()
_a(am.OnDestroy,function()
_j(bh.Flush,bh)
for _,t in _f(E5.tags)do
_j(t.gui.Destroy,t.gui)
end
aa.walkGoal=nil
end)
local jf=game:GetService("ProximityPromptService")
_a(aj,jf.PromptTriggered:Connect(function(GJ)
local aP=GJ.Parent
while aP and aP~=_v do
if ab.Entries[aP]then
bN:Pick(aP,"prompt")
return
end
aP=aP.Parent
end
end))
_a(aj,a7.InputBegan:Connect(function(ce,mZ)
if mZ or not ab.Enabled then
return
end
if ce.UserInputType==Enum.UserInputType.MouseButton1 or ce.UserInputType==Enum.UserInputType.Touch then
local dN=ce.UserInputType==Enum.UserInputType.Touch and _I(ce.Position.X,ce.Position.Y)or a7:GetMouseLocation()
bN:Pick(ab:SubjectAt(dN),"click")
end
end))
;(function()
local ok,ht=ai:Load()
if ok then
am:Notify({Title="Brain loaded",Content=_c("Welcome back. Restored learning from %d wagons.",ai.stats.wagons),Duration=4})
b8()
e1()
elseif ht~="files unsupported"and ht~="no saved brain"then
am:Notify({Title="Saved brain not loaded",Content=_d(ht),Duration=4})
end
end)()
function aa.hard()
local d=_m(_d(aa.attr and aa.attr("Difficulty")or""))
return(c7.mode=="nightmare"or c7.mode=="endlessNightmare")or _b(d,"nightmare",1,true)~=nil or _b(d,"insane",1,true)~=nil
end
function aa.isCopy(d)
if d:GetAttribute("Prop")or d:FindFirstAncestorWhichIsA(_Y)and d:FindFirstAncestorWhichIsA(_Y):GetAttribute("Prop")then
return false
end
local hd=d:FindFirstChild(_0)
if not(hd and hd:IsA(_T))then
return false
end
if d:FindFirstChildOfClass("Humanoid")then
return true
end
local bx=0
for _,q in U(d:GetChildren())do
if q:IsA(_T)and aa.BODY and aa.BODY[q.Name]then
bx=bx+1
end
end
return bx>=3 and hd.Size.Magnitude>1
end
ab.Core=(function()
local hB=game:GetService("HttpService")
local LP=af
local C={On=true,Learn=true,sus={},run={orphans={}},t={a=0,b=0,c=0,f=0},
dir=_1,np0=0}
local bf,iS=C.sus,C.run
local function A(k,d)
local v=LP:GetAttribute(k)
if v==nil then
return d
end
return v
end
local function ev()
return aa.event or"Off"
end
local function oj(x,a,b)
return _e(a,_l(b,x))
end
local function r3(v)
return _p(v*1000+.5)/1000
end
local function eA(f)
local ok,t=_j(function()
return X.isfile(f)and hB:JSONDecode(X.readfile(f))or nil
end)
return ok and _z(t)==_V and t or nil
end
local function gT(f,t)
_j(function()
if X.makefolder and X.isfolder and not X.isfolder(C.dir)then
X.makefolder(C.dir)
end
X.writefile(f,hB:JSONEncode(t))
end)
end
local Az,fj={},{}
_j(function()
for _,a in U((aa.RS or game:GetService("ReplicatedStorage")):GetDescendants())do
if a:IsA("Animation")then
if _r(a.Name,1,4)=="Act_"then
Az[a.AnimationId]=_r(a.Name,5)
elseif _r(a.Name,1,5)=="Idle_"then
fj[a.AnimationId]=true
end
end
end
end)
for id,nm in _f(aa.ACT or{})do
Az[id]=Az[id]or nm
end
local uw={FaintL=0,FaintR=0,LeanL=0,LeanR=0,Stand=1}
local kc={Chaser=true,Crawler=true}
local Dg={
FollowerUp="Waiting to lunge (The Ambush)",SipForever="Drinks without stopping (Bottomless Cup)",CupFlip="Cup held upside down (Upside Cup)",
NoReflection="No reflection in the window (No Reflection)",ReflectAnim="Reflection moves differently",ReflectLook="Reflection turns to look at you (Watching Glass)",
ReflectFace="A face in the window that isn't theirs (Glass Face)",NoFaceMirror="Reflection shows a face on the back of the head (Back of the Head)",
}
local hy={BoneCrack="Bones crack",Whisper="Whispers when nobody is talking (The Murmur)",GlitchStinger="Makes a glitch sound"}
local qV={Frozen=true,Mannequins=true}
local eL={Head=true,UpperTorso=true,LowerTorso=true,LeftUpperArm=true,LeftLowerArm=true,LeftHand=true,RightUpperArm=true,RightLowerArm=true,RightHand=true,
LeftUpperLeg=true,LeftLowerLeg=true,LeftFoot=true,RightUpperLeg=true,RightLowerLeg=true,RightFoot=true}
local function bZ(n)
for _,w in U({"Neck","Shoulder","Elbow","Wrist","Hip","Knee","Ankle","Waist","Root"})do
if _b(n,w,1,true)then
return w
end
end
return n
end
local function dS(p)
return(_o(p,"_.*",""))
end
local BL={file=C.dir.."/core_baseline.json",d={}}
local aI={np=0,nn=0,tok={}}
C.BL,C.files=BL,{learn=C.dir.."/core_learn.json"}
do
local b=eA(BL.file)
local l=eA(C.files.learn)
if not b and not l then
b,l=eA("FindTheAnomalyBaseline.json"),eA("FindTheAnomalyLearn.json")
C.imported=(b or l)and true or nil
end
if b then
BL.d=b
end
if l and _z(l.tok)==_V then
aI=l
end
for _,v in _f(BL.d)do
if _z(v)==_V and v.hi then
while#v.hi>30 do
_u(v.hi,1)
_u(v.lo,1)
end
end
end
end
C.learn=aI
local O={bl={},learn=nil,normals=0}
do
local b=eA("FindTheAnomalyBaseline.json")
local l=eA("FindTheAnomalyLearn.json")
if _z(b)==_V then
for k,v in _f(b)do
if _z(v)==_V and _z(v.hi)==_V then
if _z(v.lo)==_V and#v.lo==#v.hi then
O.bl[k]=v
end
else
O.bl[k]=v
end
end
end
if _z(l)==_V and _z(l.tok)==_V then
l.ki=_z(l.ki)==_V and l.ki or{}
l.idl=_z(l.idl)==_V and l.idl or{}
l.np,l.nn=_s(l.np)or 0,_s(l.nn)or 0
O.learn=l
end
for k,v in _f(O.bl)do
if _r(k,1,1)=="#"and _z(v)=="number"then
O.normals=O.normals+v
end
end
end
C.O=O
local function xF(k)
local bq,o=BL.d[k],O.bl[k]
bq=_z(bq)==_V and _z(bq.hi)==_V and _z(bq.lo)==_V and bq or nil
o=_z(o)==_V and _z(o.hi)==_V and o or nil
if not o then
return bq
end
if not bq then
return o
end
local hi,lo=_K(o.hi),_K(o.lo)
for i=1,_l(#bq.hi,#bq.lo)do
hi[#hi+1],lo[#lo+1]=bq.hi[i],bq.lo[i]
end
return{hi=hi,lo=lo}
end
local function ET(av)
return(_s(BL.d["#"..av])or 0)+(_s(O.bl["#"..av])or 0)
end
local function FZ(av)
local aw={}
for _,hC in U({BL.d["snd|"..av],O.bl["snd|"..av]})do
if _z(hC)==_V then
for k,v in _f(hC)do
if v then
aw[k]=true
end
end
end
end
return aw
end
local function DR(t)
local e=aI.tok[t]
local p,n=e and(_s(e[1])or 0)or 0,e and(_s(e[2])or 0)or 0
local oe=O.learn and O.learn.tok[t]
if _z(oe)==_V then
return p+(_s(oe[1])or 0),n+(_s(oe[2])or 0),aI.np+O.learn.np,aI.nn+O.learn.nn
end
return p,n,aI.np,aI.nn
end
local function q2(a,b)
local x,y=_z(a)==_V and a or nil,_z(b)==_V and b or nil
if not(x or y)then
return nil
end
return{(x and _s(x[1])or 0)+(y and _s(y[1])or 0),(x and _s(x[2])or 0)+(y and _s(y[2])or 0)}
end
local function F3()
return aI.np+(O.learn and O.learn.np or 0),aI.nn+(O.learn and O.learn.nn or 0)
end
C.FLAGS={"bridge","crowd","orient","fastBL","hardBL","motionGuard","fastLearn","hardView","weakCap"}
C.DEFAULT={bridge=true,crowd=true,orient=true,fastBL=false,hardBL=false,motionGuard=true,fastLearn=false,hardView=false,weakCap=true}
C.cfg={}
function C.SetPure(on)
C.pure=on and true or false
for _,f in U(C.FLAGS)do
local v=X.saved["core_"..f]
if v==nil then
v=C.DEFAULT[f]
end
C.cfg[f]=not C.pure and v==true
end
if C.pure then
C.cfg.motionGuard=false
end
end
C.SetPure(X.saved.corePure==true)
BL.kind={
swing={"hi",3,function(j)return bZ(j).." bends further than normal"end},
c0off={"hi",.05,function(j)return bZ(j).." pulled out of place"end},
c0pos={"both",.05,function(j)return bZ(j).." sits in the wrong place"end},
c1pos={"both",.05,function(j)return bZ(j).." sits in the wrong place"end},
tr={"hi",.05,function(j)return bZ(j).." stretched out (Long Reach / Neck Out)"end},
flips={"hi",1,function(j)return bZ(j).." twitches (The Twitcher)"end},
spin={"hi",15,function(p)
local n=_m(dS(p))
local bX=(_b(n,"pen",1,true)and" (Click Click Click)")or((_b(n,"page",1,true)or _b(n,"book",1,true)or _b(n,"paper",1,true)or _b(n,"news",1,true))and" (Self-Reading Paper)")or""
return dS(p).." moves faster than normal"..bX
end},
grip={"both",.2,function(p)return(_i(p,"^%S+")or p).." held the wrong way round (Wrong End)"end},
faceup={"both",5,function()return"Head points the wrong way (Look Up / Dead Asleep)"end},
faceturn={"hi",5,function()return"Head turned too far round (Owl Neck)"end},
neck={"both",.05,function()return"Head not on its neck (Neck Out / Stretcher / Tall Order)"end},
reach={"hi",.05,function()return"Arm reaches too far (Long Reach)"end},
chest={"lo",.05,function()return"Hand inside the body (Through and Through)"end},
prophand={"hi",.1,function(p)
local n=_m(p)
local eW=_b(n,"book",1,true)or _b(n,"paper",1,true)or _b(n,"news",1,true)or _b(n,"page",1,true)
return(_i(p,"^[^/]+")or p)..(eW and" not in the hands (Weightless Read)"or" not in the hands")
end},
dwell={"hi",.5,function(p)
local n=_m(p)
local AB=_b(n,"cup",1,true)or _b(n,"coffee",1,true)or _b(n,"cocoa",1,true)or _b(n,"mug",1,true)
return(_i(p,"^[^/]+")or p)..(AB and" held at the face too long (Bottomless Cup)"or" held at the face too long")
end},
seaty={"both",.05,function()return"Sits at the wrong height (Levitator)"end},
size={"both",.02,function(p)return p.." is the wrong size"end},
asym={"hi",.02,function(l)return"One ".._m(l).." longer than the other"..(_b(_m(l),"arm",1,true)and" (Long Reach)"or" (Uneven)")end},
skin={"hi",.02,function()return"Different skin (Cold Skin)"end},
stares={"hi",1,function()return"Keeps looking at you (Sudden Stare)"end},
unseen={"hi",.2,function()return"Moved while you looked away (The Watcher)"end},
still={"hi",1,function()return"Doesn't move at all (Bottomless Cup / Statue)"end},
nparts={"both",1,function()return"Missing or extra object (Phantom Watch / Carry-On)"end},
reflpose={"hi",.1,function()return"Reflection moves differently (Straight Reflection / Watching Glass)"end},
pose={"hi",8,function(j)return bZ(j).." changes pose (Leg Swap / Shuffle)"end},
jitter={"hi",.5,function(j)return bZ(j).." shivers (The Twitcher)"end},
snap={"hi",10,function()return"Head snaps round (Sudden Stare / Light Sleeper)"end},
}
BL.GLOBAL={size=true,asym=true,skin=true,reflpose=true}
BL.MOTION={jitter=true,flips=true,swing=true,pose=true,spin=true,snap=true,stares=true,unseen=true,still=true,dwell=true,faceturn=true,reflpose=true}
BL.LAGGY={jitter=true,pose=true,spin=true,snap=true,stares=true,unseen=true,still=true,dwell=true,faceturn=true,reflpose=true}
BL.FLOOR={skin={hi=.06},faceturn={hi=85},faceup={hi=140,lo=40}}
BL.STATIC={size=true,asym=true,grip=true,skin=true,c1pos=true,seaty=true}
BL.FIRST={back=true,extra=true,ghost=true,face2=true,backface=true,hidden=true,copy=true,afterglow=true,feed=true,myface=true,frost=true}
function BL.lag()
local ok,JB=_j(function()
return _v:GetRealPhysicsFPS()
end)
if ok and _z(JB)=="number"then
BL.fpsAvg=BL.fpsAvg and(BL.fpsAvg*.98+JB*.02)or JB
if JB<30 or JB<BL.fpsAvg*.75 then
BL.lagAt=_g()
end
end
return _g()-(BL.lagAt or-99)<1.5
end
function BL.obs(s,f,v,Jk)
if not v or v~=v or v==_A or ev()~="Off"or not(s.settled or BL.STATIC[_i(f,"^[^:]+")])then
return
end
Jk=Jk or v
if C.cfg.motionGuard and BL.LAGGY[_i(f,"^[^:]+")]and BL.lag()then
return
end
if(f=="reach"or _r(f,1,5)=="grip:")and s.m and(_s(s.m:GetAttribute("GestureUntil"))or 0)>(_v.DistributedGameTime or 0)then
return
end
local e=s.f[f]
if not e then
s.f[f]={v,Jk,at=_g()-v}
else
if v>e[1]then
e[1]=v
end
if Jk<e[2]then
e[2]=Jk
end
end
end
function BL.key(av,f)
return(BL.GLOBAL[_i(f,"^[^:]+")]and"*"or _d(av)).."|"..f
end
function BL.learnInside(s)
local av=_d(s.idle)
local n=0
for f,e in _f(s.f)do
if f~="shrinkwait"then
local iA,oW=BL.limits(s.idle,f)
local kd=BL.kind[_i(f,"^[^:]+")]
local jP=not iA or((not kd or kd[1]=="lo"or e[1]<=iA)and(not kd or kd[1]=="hi"or e[2]>=oW))
if jP then
local k=BL.key(av,f)
for _,kk in U(_r(k,1,1)~="*"and{k,"*|"..f}or{k})do
local b=BL.d[kk]or{hi={},lo={}}
BL.d[kk]=b
_a(b.hi,r3(e[1]))
_a(b.lo,r3(e[2]))
if#b.hi>30 then
_u(b.hi,1)
_u(b.lo,1)
end
end
n=n+1
end
end
end
if n>0 then
BL.d["#"..av]=(BL.d["#"..av]or 0)+1
BL.dirty,BL.since,BL.at=true,(BL.since or 0)+1,_g()
end
end
function BL.learn(s)
local av=_d(s.idle)
BL.sawFor(s)
local function sU(k,e)
local b=BL.d[k]or{hi={},lo={}}
BL.d[k]=b
_a(b.hi,r3(e[1]))
_a(b.lo,r3(e[2]))
if#b.hi>30 then
_u(b.hi,1)
_u(b.lo,1)
end
end
for f,e in _f(s.f)do
if f~="shrinkwait"or s.ateAt then
local k=BL.key(av,f)
sU(k,e)
if _r(k,1,1)~="*"then
sU("*|"..f,e)
end
local pi=BL.POSE[_i(f,"^[^:]+")]and BL.poseIdle(s)
if pi then
sU(BL.key(pi,f),e)
end
end
end
local hC=BL.d["snd|"..av]or{}
BL.d["snd|"..av]=hC
for n in _f(s.snd)do
hC[n]=true
end
BL.d["#"..av]=(BL.d["#"..av]or 0)+1
BL.dirty,BL.since,BL.at=true,(BL.since or 0)+1,_g()
end
function BL.limits(av,f)
local k=BL.key(av,f)
local bq=xF(k)
local hi,lo
local hY=BL.MOTION[_i(f,"^[^:]+")]
local HD=C.cfg.fastBL
if bq and#bq.hi>=(_r(k,1,1)=="*"and(HD and 8 or 10)or(HD and(hY and 6 or 4)or 5))then
hi,lo=_K(bq.hi),_K(bq.lo)
else
if _r(k,1,1)~="*"and not(bq and#bq.hi>0)then
return
end
local b=xF("*|"..f)
if not b or#b.hi<(HD and(hY and 14 or 10)or 15)then
return
end
hi,lo=_K(b.hi),_K(b.lo)
if bq and _r(k,1,1)~="*"then
for i=1,#bq.hi do
hi[#hi+1],lo[#lo+1]=bq.hi[i],bq.lo[i]
end
end
end
local kd=BL.kind[_i(f,"^[^:]+")]
if not kd then
return
end
local kU=kd[2]
_t(hi)
_t(lo)
aa.Rules.Trim(hi,lo,kU)
if#hi>=10 and hi[#hi]-hi[#hi-1]>_e(2*kU,hi[#hi-1]-hi[1])then
_u(hi)
end
if#lo>=10 and lo[2]-lo[1]>_e(2*kU,lo[#lo]-lo[2])then
_u(lo,1)
end
local iz,Cq,iy,B7=hi[#hi],hi[_N(#hi/2)],lo[1],lo[_N(#lo/2)]
local hk=(C.cfg.hardBL and aa.hard()and not hY)and .5 or 1
return iz+_e(.25*hk*(iz-Cq),.1*hk*_k(iz),kU),iy-_e(.25*hk*(B7-iy),.1*hk*_k(iy),kU),iz
end
local wl={a=true,snd=true,face=true,img=true}
local function mT(t,av)
local p,n,NP,NN=DR(t)
local ak=_i(t,"^(%w+):")
if p==0 and n==0 then
if ak=="fx"or ak=="mat"or ak=="pobj"or ak=="at"or ak=="gd"then
return 0
end
local _,Je=F3()
return Je>=25 and 1 or 0
end
local w=oj(math.log(((p+.5)/(NP+1))/((n+.5)/(NN+1))),-3,4)
if w>0 then
w=w*_l(1,(p+n)/4)
if wl[ak]and av then
local ic=aI.idl and aI.idl[_d(av)]
local FF=q2(ic,O.learn and O.learn.idl[_d(av)])
local nI=FF and FF[2]or 0
local ti=aI.it and aI.it[_d(av).."|"..t]
if ti and ti[2]>0 then
w=_l(w,oj(math.log(((ti[1]+.5)/((ic and ic[1]or 0)+1))/((ti[2]+.5)/((ic and ic[2]or 0)+1))),-3,4))
end
if nI<3 then
w=w*nI/3
end
end
end
return w
end
local function gA(s)
local L,ag,bw=0,nil,0
local cT=FZ(_d(s.idle))
local shared=s.car and C.carTok and C.carTok[s.car]
for t in _f(s.tok)do
local sn=_i(t,"^snd:(.+)")
local w=_r(t,1,2)~="i:"and not(sn and cT[sn])and mT(t,s.idle)or 0
if w>0 and shared and(shared[t]or 0)>=2 then
w=(shared[t]or 0)>=3 and 0 or w*.3
end
if w>0 then
L=L+w
if w>bw then
ag,bw=t,w
end
end
end
return L,ag
end
local function f6()
local np=F3()
return C.Learn and oj(C.cfg.fastLearn and np/5 or(np-2)/8,0,1)or 0
end
local function lV(s,t)
local ak,v=_i(t,"^(%w+):(.*)$")
if ak=="k"then
return s.whys[v]or v
elseif ak=="a"then
return Az["rbxassetid://"..v]and("tell "..Az["rbxassetid://"..v])or"unusual animation"
elseif ak=="snd"then
return"sound "..v
elseif ak=="face"then
return"unusual face"
elseif ak=="img"then
return"unusual screen"
elseif ak=="pobj"then
return"odd "..(_i(v,":(.*)$")or v)
elseif ak=="fx"then
return"an effect on it ("..(_i(v,"^[^:]+")or v)..")"
elseif ak=="mat"then
return"made of "..(_i(v,":(.*)$")or v)
elseif ak=="rem"then
return"the game sent '"..(_i(v,"^[^:]+")or v).."' about it only"
end
return t
end
local function ue(t)
local id=_i(t,"^img:rbxthumb://.-[?&]id=(%d+)")
if id then
return"img:avatar:"..(_s(id)==LP.UserId and"self"or"other")
end
return t
end
local function cu(au,av)
if not C.Learn then
return 1
end
local ki=av and q2(aI.ki and aI.ki[_d(av).."|"..au],O.learn and O.learn.ki[_d(av).."|"..au])
local ic=av and q2(aI.idl and aI.idl[_d(av)],O.learn and O.learn.idl[_d(av)])
if ki and ic and ki[2]>=2 then
return oj(((ki[1]+.5)/(ic[1]+1))/((ki[2]+.5)/(ic[2]+1))/2,0,1)
end
local p,n,NP,NN=DR("k:"..au)
if n<2 then
return 1
end
return oj(((p+.5)/(NP+1))/((n+.5)/(NN+1))/2,0,1)
end
C.ruleTrust=cu
function C.Muted()
local t,aC={},{}
for _,hU in U({aI.tok,O.learn and O.learn.tok or{}})do
for tk in _f(hU)do
local k=_i(tk,"^k:(.+)")
if k and not aC[k]and cu(k)<.5 then
aC[k]=true
t[#t+1]=(aI.why and aI.why[k])or(O.learn and O.learn.why and O.learn.why[k])or k
end
end
end
return t
end
local function kw(dN,f3)
aI.why,aI.ki,aI.idl=aI.why or{},aI.ki or{},aI.idl or{}
aI.it=aI.it or{}
local f9={}
if dN and#f3>=2 then
for t in _f(dN.tok)do
local c=0
for _,n in U(f3)do
if n.tok[t]then
c=c+1
end
end
if c*2>=#f3 then
f9[t]=true
end
end
end
local function b4(s,i)
local av=_d(s.idle)
local ic=aI.idl[av]or{0,0}
aI.idl[av]=ic
ic[i]=ic[i]+1
for t in _f(s.tok)do
if i==2 or not f9[t]then
local e=aI.tok[t]or{0,0}
aI.tok[t]=e
e[i]=e[i]+1
local ak=_i(t,"^(%w+):")
if wl[ak]then
local ti=aI.it[av.."|"..t]or{0,0}
aI.it[av.."|"..t]=ti
ti[i]=ti[i]+1
end
local k=_i(t,"^k:(.+)")
if k then
local ke=aI.ki[av.."|"..k]or{0,0}
aI.ki[av.."|"..k]=ke
ke[i]=ke[i]+1
end
end
end
for k,w in _f(s.whys)do
aI.why[k]=w
end
end
if dN then
b4(dN,1)
aI.np=aI.np+1
local cs=as.caseSeen
local nm=cs and(as.caseSeenAt or 0)>=(aa.elimAt or _A)-1 and cs.name
if nm then
aI.cname=aI.cname or{}
for t in _f(dN.tok)do
if _r(t,1,2)~="i:"and not f9[t]then
local ar=aI.cname[t]or{}
aI.cname[t]=ar
ar[nm]=(ar[nm]or 0)+1
end
end
end
end
for _,s in U(f3)do
b4(s,2)
aI.nn=aI.nn+1
end
gT(C.files.learn,aI)
end
local function aK(m,au,iH,aL)
local s=bf[m]
if s and not aa.Rules.Key(m,au,aL)then
return
end
if s and not s.settled and _r(au,1,4)~="attr"and au~="swap"and au~="lunch"and _r(au,1,5)~="prop:"and _r(au,1,4)~="val:"and au~="sndsure"and au~="name"and not(BL.FIRST[au]or BL.STATIC[_i(au,"^bl:([^:]+)")or""])then
return
end
if s and not s.dead then
s.tok["k:"..au]=true
s.whys[au]=aL
end
if not s or s.dead or s.keys[au]or iH<=0 then
return
end
s.keys[au]=true
s.keysList=s.keysList or{}
s.keysList[#s.keysList+1]=au
s.score=s.score+iH
s.pts[au]=iH
s.why=aL
end
local function cy(s,aL)
s.sure=s.sure or aL
end
BL.POSE={swing=true,c0off=true,tr=true,flips=true,faceup=true,faceturn=true,neck=true,reach=true,chest=true,dwell=true,stares=true,still=true,pose=true,jitter=true,snap=true,unseen=true}
function BL.poseIdle(s)
if s.pidle==nil then
local a=s.m and s.m:GetAttribute("IdleAnim")
a=_z(a)==_Z and _i(a,"^Idle_(.+)$")or nil
if a then
local bq=_d(s.idle)
if a==bq or a==bq.."L"or a==bq.."R"then
a=nil
else
a=_i(a,"^(.*%l)[LR]$")or a
end
end
s.pidle=a or false
end
return s.pidle or nil
end
function BL.sawFor(s)
for f,e in _f(s.f)do
local kn=_i(f,"^[^:]+")
if e.at and(kn=="still"or kn=="dwell")then
for _,k in U({"@".._d(s.idle).."|"..f,"@*|"..f})do
local b=BL.d[k]or{hi={},lo={}}
BL.d[k]=b
b.hi[#b.hi+1],b.lo[#b.lo+1]=r3((s.goneAt or _g())-e.at),0
if#b.hi>30 then
_u(b.hi,1)
_u(b.lo,1)
end
end
end
end
end
function BL.longEnough(m,s,f,v)
if v<(f=="still"and 20 or 2.5)then
return false
end
local bq=BL.d["@".._d(s.idle).."|"..f]
local b=bq and#bq.hi>=4 and bq or BL.d["@*|"..f]
if not b or#b.hi<4 then
return true
end
local n=0
for _,t in U(b.hi)do
n=n+(t>=v and 1 or 0)
end
if n>=3 then
return true
end
n=0
for m2,o in _f(bf)do
if m2~=m and o.car==s.car and o.idle==s.idle and not o.dead and o.t0<=s.t0+2 and o.f[f]then
if o.f[f][1]>v*.5 then
return false
end
n=n+1
end
end
return n>=2
end
function BL.check(m,s,JM)
if ev()~="Off"or s.monster then
return
end
for f,e in _f(s.f)do
local kn,lE=_i(f,"^([^:]+):?(.*)$")
local ak=BL.kind[kn]
local iA,oW,iz=BL.limits(s.idle,f)
local pi=iA and BL.POSE[kn]and BL.poseIdle(s)
if pi then
local hA,lA,hm=BL.limits(pi,f)
if hA then
iA,oW,iz=_e(iA,hA),_l(oW,lA),_e(iz,hm)
elseif#((xF(BL.key(s.idle,f))or{hi={}}).hi)<12 then
iA=nil
end
end
if iA and(kn=="still"or kn=="dwell")and not BL.longEnough(m,s,f,e[1])then
iA=nil
end
if ak and iA and not(kn=="dwell"and iz>=10)and not(JM and not BL.STATIC[kn])then
local w1=ak[1]~="lo"and e[1]>iA
local wZ=ak[1]~="hi"and e[2]<oW
local fl=BL.FLOOR[kn]
if fl then
w1=w1 and(fl.hi==nil or e[1]>fl.hi)
wZ=wZ and(fl.lo==nil or e[2]<fl.lo)
end
local kH=w1 or wZ
if kH and kn=="grip"and _e(e[1]-iA,oW-e[2])<.3 then
kH=false
end
s.blh=s.blh or{}
s.blh[f]=kH and(s.blh[f]or 0)+1 or 0
local hY=BL.MOTION[kn]
local shared=0
if kH and hY and C.cfg.motionGuard then
s.blOver=s.blOver or{}
s.blOver[kn]=_g()
for _,o in _f(bf)do
if o~=s and o.car==s.car and o.blOver and _g()-(o.blOver[kn]or-99)<3 then
shared=shared+1
end
end
end
local mg=C.cfg.motionGuard
if kH and shared<2 and not(mg and BL.LAGGY[kn]and BL.lag())and(s.blh[f]>=2 or not((C.cfg.hardBL and aa.hard())or(mg and hY)))then
local aD=ak[3](lE)
if(kn=="faceup"or kn=="faceturn")and s.headCase then
aD=s.headCase
end
if(kn=="grip"and _r(lE,1,3)=="Pen")or(kn=="reach"and e[1]>1.0)then
cy(s,aD)
aK(m,"bl:"..f,5,aD)
else
aK(m,"bl:"..f,3,aD)
end
end
end
end
local hC,n=FZ(_d(s.idle)),ET(_d(s.idle))
if n>=3 then
for ah in _f(s.snd)do
if not hC[ah]then
aK(m,"snd:"..ah,2,"Sound normal ".._d(s.idle).." passengers don't make (The Murmur)")
end
end
end
end
C.gone=_q({},{__mode="k"})
local function sB(m)
local s=bf[m]
if s then
s.goneAt=_g()
C.gone[m]=s
for k,g in _f(C.gone)do
if s.goneAt-(g.goneAt or s.goneAt)>90 then
C.gone[k]=nil
end
end
for _,c in U(s.cons)do
_j(c.Disconnect,c)
end
bf[m]=nil
end
end
local function qG(d,m)
return d:IsA(_T)and eL[d.Name]and d.Parent==m
end
local function iZ(d)
return d:FindFirstAncestor(_0)~=nil
end
local function h7(m)
return m:GetAttribute(_4)=="Dead"
end
local function nT(m)
if bf[m]or not m:IsA(_Y)or not m:FindFirstChildOfClass("Humanoid")then
return
end
local s={score=0,keys={},t0=_g(),cons={},kf={},monster=kc[m.Name]==true,tok={},whys={},pts={},f={},snd={},props={},car=m.Parent,idle=m:GetAttribute(_4),m=m}
bf[m]=s
s.tok["i:".._d(s.idle)]=true
local function c(bM,f)
if not bM then
return
end
s.cons[#s.cons+1]=bM:Connect(function(...)
_j(f,...)
end)
end
for _,d in U(m:GetDescendants())do
if d:IsA("Motor6D")then
local b0=d.C0
c(d:GetPropertyChangedSignal("C0"),function()
if not s.settled then
b0=d.C0
return
end
local _,gO=(b0:Inverse()*d.C0):ToAxisAngle()
local lO,cv=_C(gO),(b0.Position-d.C0.Position).Magnitude
s.swing=s.swing or{}
s.swing[d.Name]=_e(s.swing[d.Name]or 0,lO)
s.cur=s.cur or{}
s.cur[d.Name]=d.C0.Position.Y+select(2,d.C0:ToEulerAnglesXYZ())
if qV[ev()]then
if not s.frzSecs or s.frzAt~=aa.eventAt then
s.frzAt,s.frzSecs=aa.eventAt,{}
end
s.frzSecs[_p(_g())]=true
local n=0
for _ in _f(s.frzSecs)do
n=n+1
end
if n>=2 and not s.dead then
cy(s,"Breathes while everyone is frozen (Still Breathing)")
aK(m,"frz",5,s.sure)
end
return
end
BL.obs(s,"swing:"..d.Name,lO)
BL.obs(s,"c0off:"..d.Name,cv)
s.tw=s.tw or{}
local j=s.tw[d.Name]or{last=lO,dir=0,flips={}}
s.tw[d.Name]=j
local dd=lO-j.last
if _k(dd)>.5 then
local rb=dd>0 and 1 or-1
if j.dir~=0 and rb~=j.dir then
local ad=_g()
_a(j.flips,ad)
while j.flips[1]and ad-j.flips[1]>2 do
_u(j.flips,1)
end
BL.obs(s,"flips:"..d.Name,#j.flips)
end
j.dir,j.last=rb,lO
end
end)
elseif qG(d,m)then
local sz,tr=d.Size,d.Transparency
c(d:GetPropertyChangedSignal("Size"),function()
if _k(d.Size.Magnitude-sz.Magnitude)/sz.Magnitude>.04 then
aK(m,"s"..d.Name,3,d.Name.." changes size (Balloon Head)")
end
end)
local cX=d:FindFirstChildWhichIsA(_3)
if cX then
local ms=cX.Scale
c(cX:GetPropertyChangedSignal("Scale"),function()
if _k(cX.Scale.Magnitude-ms.Magnitude)/ms.Magnitude>.04 then
aK(m,"s"..d.Name,3,d.Name.." changes size (Balloon Head)")
end
end)
end
c(d:GetPropertyChangedSignal("Transparency"),function()
if h7(m)or s.dead then
return
end
if d.Transparency>=.9 and tr<.5 then
s.vanish={d=d,t=_g()}
elseif _k(d.Transparency-tr)>.3 then
aK(m,"t"..d.Name,2,d.Name.." fades")
end
end)
local HM=d.Color
c(d:GetPropertyChangedSignal("Color"),function()
local cn=d.Color
if not h7(m)and ev()=="Off"and _k(cn.R-HM.R)+_k(cn.G-HM.G)+_k(cn.B-HM.B)>.15 then
aK(m,"colour",3,_o(d.Name,"(%l)(%u)","%1 %2").." changes colour")
end
end)
elseif d:IsA("Shirt")or d:IsA("Pants")then
c(d.Changed,function()
if not h7(m)then
aK(m,"colour",3,"Clothes change colour")
end
end)
elseif d:IsA("Weld")then
local cE=d.C0
local pn=(d.Part1 and d.Part1.Name)or d.Name
if d.Part1 and not(d.Part0 and d.Part0.Name==_0)and not d.Part1:FindFirstAncestor("YearHat")then
_a(s.props,d.Part1)
end
c(d:GetPropertyChangedSignal("C0"),function()
if not s.settled then
cE=d.C0
return
end
local _,gO=(cE:Inverse()*d.C0):ToAxisAngle()
cE=d.C0
local ad=_g()
s.spin=s.spin or{}
local sp=s.spin[pn]or{}
s.spin[pn]=sp
_a(sp,{ad,_C(gO)})
while sp[1]and ad-sp[1][1]>3 do
_u(sp,1)
end
end)
elseif d:IsA(_T)and d.Name~=_U then
local sz=d.Size
c(d:GetPropertyChangedSignal("Size"),function()
if d.Size.Magnitude>sz.Magnitude*1.03 then
if d:FindFirstAncestor("Bag")or _r(d.Name,1,3)=="Bag"then
cy(s,"Bag breathes (Breathing Luggage)")
aK(m,"bagbreath",5,"Bag breathes (Breathing Luggage)")
else
aK(m,"prop"..d.Name,3,dS(d.Name).." swells")
end
end
local En=d.Size.Magnitude
s.minSz=s.minSz or{}
if En<sz.Magnitude*.97 then
s.ateAt=s.ateAt or _g()
s.minSz[d]=_l(s.minSz[d]or En,En)
end
end)
local cX=d:FindFirstChildWhichIsA(_3)
if cX then
local ms=cX.Scale
c(cX:GetPropertyChangedSignal("Scale"),function()
local En=cX.Scale.Magnitude
s.minSz=s.minSz or{}
if En<ms.Magnitude*.97 then
s.ateAt=s.ateAt or _g()
s.minSz[cX]=_l(s.minSz[cX]or En,En)
end
end)
end
elseif d:IsA("Decal")and iZ(d)then
s.tok["face:".._d(d.Texture)]=true
C.faceSeen=C.faceSeen or{}
local fs=C.faceSeen[_d(d.Texture)]or _q({},{__mode="k"})
C.faceSeen[_d(d.Texture)]=fs
fs[m]=true
local tr=d.Transparency
local function jX(Gh)
local mO=_d(d.Texture)
local aC=C.faceSeen[mO]or _q({},{__mode="k"})
C.faceSeen[mO]=aC
aC[m]=true
C.faceFlick=C.faceFlick or _q({},{__mode="k"})
local at=_g()
C.faceFlick[m]=at
_H(.8,function()
if s.hit or s.dead or(aa.W[m]and aa.W[m].hit)or h7(m)or ev()~="Off"then
return
end
local ay,oa=0,0
if Gh then
for o in _f(C.faceSeen[_d(d.Texture)]or{})do
if o~=m and o.Parent and bf[o]and bf[o].car==s.car then
ay=ay+1
end
end
end
for o,t in _f(C.faceFlick)do
if o~=m and _k(t-at)<2 and o.Parent and bf[o]and bf[o].car==s.car then
oa=oa+1
end
end
if ay<2 and oa<2 then
aK(m,"face",2,"Face changes")
end
end)
end
c(d:GetPropertyChangedSignal("Transparency"),function()
if _k(d.Transparency-tr)>.3 then
jX(false)
end
end)
c(d:GetPropertyChangedSignal("Texture"),function()
jX(true)
end)
end
end
s.hs=_q({},{__mode="k"})
local function fc(im)
if s.hs[im]then
return
end
s.hs[im]=true
local function wS()
if not s.dead and ev()=="Off"then
s.snd[im.Name],s.tok["snd:"..im.Name]=true,true
if hy[im.Name]and not s.hit then
cy(s,hy[im.Name])
aK(m,"sndsure",5,hy[im.Name])
end
end
end
if im.Played then
c(im.Played,wS)
end
c(im:GetPropertyChangedSignal("Playing"),function()
if im.Playing then
wS()
end
end)
if im.IsPlaying then
_H(_e(0,2.05-(_g()-s.t0)),function()
if im.Parent and im.IsPlaying then
wS()
end
end)
end
end
for _,d in U(m:GetDescendants())do
if d:IsA("Sound")then
fc(d)
end
end
local function iB()
if s.dead or s.hit or h7(m)then
return
end
local aC,o2,nX={},0,0
for _,p in U(m:GetDescendants())do
if p:IsA(_T)and p.Name~=_U then
if eL[p.Name]then
aC[p.Name]=(aC[p.Name]or 0)+1
if aC[p.Name]>1 then
o2=o2+1
end
end
if p.Transparency>.05 and p.Transparency<.95 then
nX=nX+1
end
end
end
if(o2>=2 or nX>=3)and ev()=="Off"then
cy(s,"See-through copies on the body")
aK(m,"ghostcopies",5,"See-through copies on the body")
end
end
_H(1.5,iB)
_H(2.2,function()
local g=m.Parent and m:FindFirstChild("NameGui",true)
if not(g and g:IsA("SurfaceGui"))or s.dead then
return
end
for _,t in U(g:GetDescendants())do
if t:IsA("TextLabel")or t:IsA("TextBox")then
local tx=_m(_d(t.Text))
if#tx>=3 and(_b(tx,_m(LP.Name),1,true)or _b(tx,_m(LP.DisplayName),1,true))then
cy(s,"Writes your name (Familiar Handwriting)")
aK(m,"name",6,"Writes your name (Familiar Handwriting)")
return
end
end
end
end)
c(m.DescendantAdded,function(d)
if d:IsA(_T)then
task.defer(iB)
end
if d:IsA("Sound")then
fc(d)
end
if _g()-s.t0<2 then
return
end
if d:IsA("Sound")then
return
elseif d:IsA("SurfaceGui")and d.Name=="NameGui"then
cy(s,"Writes your name (Familiar Handwriting)")
aK(m,"name",6,"Writes your name (Familiar Handwriting)")
elseif(d:IsA("Decal")or d:IsA("Texture"))and iZ(d)then
_H(.8,function()
if d.Parent and not h7(m)and not(s.dead or s.hit)and ev()=="Off"then
local ay=0
for o in _f(C.faceSeen and C.faceSeen[_d(d.Texture)]or{})do
if o~=m and o.Parent and bf[o]and bf[o].car==s.car then
ay=ay+1
end
end
if ay<2 then
aK(m,"add",3,"Face flashes")
end
end
end)
elseif d:IsA(_2)or d:IsA("Beam")or d:IsA("Trail")then
local zW=d:FindFirstAncestorWhichIsA(_T)
s.tok["fx:"..d.ClassName..":"..d.Name]=true
if zW and eL[zW.Name]and zW.Parent==m then
aK(m,"fx",2,"Something comes off its ".._m(zW.Name))
end
elseif d:IsA(_T)and d.Parent==m and(eL[d.Name]or _b(d.Name,"Arm")or _b(d.Name,"Hand")or _b(d.Name,"Leg")or _b(d.Name,_0))then
_H(.4,function()
if not d.Parent or s.dead or h7(m)then
return
end
local dF=0
for _,q in U(m:GetChildren())do
if q:IsA(_T)and q.Name==d.Name then
dF=dF+1
end
end
local rH=(_r(d.Name,1,4)=="Left"and("Right".._r(d.Name,5)))or(_r(d.Name,1,5)=="Right"and("Left".._r(d.Name,6)))or nil
local dJ=rH and m:FindFirstChild(rH)
local p3=_m((_o((_o(d.Name,"^Left","")):gsub("^Right",""),"(%l)(%u)","%1 %2")))
if dF>1 or not eL[d.Name]then
aK(m,"part",3,"Grows an extra limb (Extra Hand)")
elseif dJ and dJ~=d and dJ:IsA(_T)and _k(d.Size.Magnitude-dJ.Size.Magnitude)/_e(d.Size.Magnitude,dJ.Size.Magnitude)>.05 then
aK(m,"uneven",3,"One "..p3.." is longer than the other"..((_b(p3,"arm",1,true)or _b(p3,"hand",1,true))and" (Long Reach)"or" (Uneven)"))
else
aK(m,"swappart",2,"Its ".._m(d.Name).." was swapped")
end
end)
end
end)
local function uH()
for k,aL in _f(Dg)do
local on=m:GetAttribute(k)and not s.dead
if on and k=="FollowerUp"then
on,aL=aa.Rules.Follow(m)
end
if on and k=="NoFaceMirror"then
local n=0
for mm in _f(bf)do
if mm.Parent and mm:GetAttribute(k)then
n=n+1
end
end
if n>=2 or ev()=="Parasite"then
on=false
end
end
if on then
s.sure,s.sureAttr=aL,k
aK(m,"attr"..k,5,aL)
elseif s.sureAttr==k then
s.sure,s.sureAttr=nil,nil
if s.keys["attr"..k]then
s.keys["attr"..k]=nil
s.score=s.score-(s.pts["attr"..k]or 0)
s.pts["attr"..k]=nil
end
end
end
end
local function fD()
if m:GetAttribute(_4)=="Watch"and not m:FindFirstChild("Watch")and not s.dead then
s.sure="Checks a watch that isn't there (Phantom Watch)"
aK(m,"nowatch",5,s.sure)
end
end
_H(1.5,fD)
uH()
c(m.AttributeChanged,function(k)
local v=m:GetAttribute(_4)
if k==_4 then
if v=="Dead"then
s.dead,s.deadAt=true,_g()
return
end
_H(1,fD)
if s.dead then
return
end
if not s.idle then
s.idle=v
elseif v~=s.idle and ev()=="Off"then
s.sure="Switched from ".._d(s.idle).." to ".._d(v).." (Idle Swap)"
aK(m,"swap",5,s.sure)
end
elseif Dg[k]then
_H(.4,uH)
end
end)
c(m.AncestryChanged,function()
if not m:IsDescendantOf(_v)then
task.defer(sB,m)
end
end)
s.dead=h7(m)
end
local function e4()
local t={}
local eh=_v:FindFirstChild("Runs")
for _,r in U(eh and eh:GetChildren()or{})do
for _,w in U(r:GetChildren())do
local P=w:FindFirstChild("Passengers")
for _,m in U(P and P:GetChildren()or{})do
if m:IsA(_Y)and m:FindFirstChildOfClass("Humanoid")then
t[#t+1]=m
end
end
end
end
return t
end
local function k3(t)
if not C.Learn then
return false
end
local p,n,NP=DR(t)
return p>=4 and p>=8*n and p/(NP+1)>=.04
end
local function Bw(s)
for t in _f(s.tok)do
if _r(t,1,2)~="i:"and k3(t)then
return t
end
end
end
C.proven=k3
local H1={["rare:"]=true,["prop:only"]=true,["prop:fx"]=true,["prop:diff"]=true,["frostprop"]=true,["fx"]=true,["swappart"]=true}
local function DN(k)
return H1[k]or H1[_i(k,"^%w+:")or""]or H1[_i(k,"^prop:%w+")or""]or false
end
C.weak=DN
local function cU(s)
local t,ag,bp,iL,sw=0,nil,0,0,0
for k,iH in _f(s.pts)do
local v=iH*cu(k,s.idle)
local wk=C.cfg.weakCap and DN(k)
if wk and not k3("k:"..k)then
v=_l(v,1.5)
sw=sw+v
else
t=t+v
if v>=1.5 then
iL=iL+1
end
if v>bp then
ag,bp=k,v
end
end
end
if not ag then
for k,iH in _f(s.pts)do
if iH>bp then
ag,bp=k,iH
end
end
end
return t+_l(sw,1.5),ag,iL
end
local function Co(s)
local p=aa.parasite
if p and _g()-(p.land or 0)<10 then
return _g()>=(p.land or 0)and p.to==s.m
end
end
local function ir(s)
local h=Co(s)
if h~=nil then
return h and 100 or 0
end
if s.confirmed or s.sure or s.monster or s.provenT then
return 100
end
local c=f6()
return cU(s)*(1-.6*c)+(s.L or 0)*2*c
end
local function s7(t)
local ar=aI.cname and aI.cname[t]
local nm,nb,wu=nil,0,0
for k,v in _f(ar or{})do
wu=wu+v
if v>nb then
nm,nb=k,v
end
end
if nm and nb>=2 and nb>=.6*wu then
return nm
end
end
local function o7(s,ax,au)
if not au then
for k,w in _f(s.whys)do
if w==ax then
au=k
break
end
end
end
local nm=au and s7("k:"..au)
if not nm then
return ax
end
if _b(ax,"%([^()]+%)%s*$")then
return(_o(ax,"%([^()]+%)%s*$","("..nm..")"))
end
return ax.." ("..nm..")"
end
local function uz(s)
if Co(s)then
return"The Hitchhiker is in this body right now"
end
if s.confirmed then
return"Scanner: ANOMALY"
end
if s.sure then
return o7(s,s.sure)
end
if s.provenT then
local nm=s7(s.provenT)
return"Proven in your games · "..lV(s,s.provenT)..(nm and(" ("..nm..")")or"")
end
if s.hardProp then
return o7(s,s.hardProp)
end
local c=f6()
local st,ag=cU(s)
local qH=ag and(s.pts[ag]or 0)*cu(ag,s.idle)or 0
if c>0 and s.Lbest and(s.L or 0)*2*c>st*(1-.6*c)and(qH<2 or DN(ag))then
local nm=s7(s.Lbest)
return"Learned · "..lV(s,s.Lbest)..(nm and(" ("..nm..")")or"")
end
return o7(s,_d(ag and s.whys[ag]or s.why or"odd"),ag)
end
C.rank,C.whyOf=ir,uz
local function zn()
for _,m in U(e4())do
nT(m)
local s=bf[m]
local h=s and m:FindFirstChildOfClass("Humanoid")
local an=h and h:FindFirstChildOfClass("Animator")
local eO=an and an:GetPlayingAnimationTracks()or{}
if s and an and not s.apHook then
s.apHook=true
_j(function()
s.cons[#s.cons+1]=an.AnimationPlayed:Connect(function(tr)
s.newTr=s.newTr or{}
s.newTr[#s.newTr+1]=tr
end)
end)
end
if s and s.newTr then
local d9={}
for _,t in U(eO)do
d9[t]=true
end
for _,t in U(s.newTr)do
if not d9[t]then
eO[#eO+1]=t
end
end
s.newTr=nil
end
if s and not s.settled then
local tr
for _,t in U(eO)do
if t.Animation and fj[t.Animation.AnimationId]then
tr=t
elseif not tr and t.Looped then
tr=t
end
end
local f7=s.monster or not tr or tr.Speed==0 or(tr.Length or 0)<=0 or(C.cfg.hardView and aa.hard()and _g()-s.t0>2.5)
if not f7 then
local p=tr.TimePosition
if s.lastTP then
local dp=p-s.lastTP
if dp<0 then
dp=dp+tr.Length
end
s.played=(s.played or 0)+dp
end
s.lastTP=p
f7=(s.played or 0)>=tr.Length
end
if f7 then
s.settled=true
s.f,s.swing,s.tw,s.spin,s.lastRel,s.movedAt,s.jerk={},nil,nil,nil,nil,nil,nil
end
end
if s then
local gw=aa.W and aa.W[m]
local ts=aa.teamShot
if(gw and gw.hit)or(ts and ts.m==m)then
s.hit=true
end
local v=s.vanish
if v and _g()-v.t>=.3 then
s.vanish=nil
local cC,fS=0,0
for _,p in U(m:GetChildren())do
if eL[p.Name]and p:IsA(_T)then
if p.Transparency>=.9 then
fS=fS+1
else
cC=cC+1
end
end
end
if not s.dead and not h7(m)and cC>fS and v.d.Transparency>=.9 then
cy(s,"A limb vanishes")
aK(m,"vanish",5,"A limb vanishes")
end
end
end
if s and not s.dead and ev()=="SixSeven"and s.cur then
local l,r=s.cur.LeftShoulder or s.cur.LeftElbow,s.cur.RightShoulder or s.cur.RightElbow
if l and r and s.lastL then
local dl,dr=l-s.lastL,r-s.lastR
if _k(dl)>.02 and _k(dr)>.02 then
s.sync=(s.sync or 0)+((dl*dr>0)and 1 or-1)
end
end
s.lastL,s.lastR=l,r
end
if s and not s.dead and not s.hit then
for _,tr in U(eO)do
local id=tr.Animation and tr.Animation.AnimationId
local ah=id and Az[id]
if id and not fj[id]then
s.tok["a:"..(_i(id,"%d+$")or id)]=true
end
if not s.kf[tr]and tr.KeyframeReached then
s.kf[tr]=true
s.cons[#s.cons+1]=tr.KeyframeReached:Connect(function(k)
if k~="Bite"or s.dead or s.hit or s.ateAt or m:GetAttribute(_4)~="Sandwich"or not aa.Food.Lunch(m)then
return
end
s.bites=(s.bites or 0)+1
if s.bites>=2 then
s.sure="Bites but the food never shrinks (Endless Lunch)"
aK(m,"lunch",5,s.sure)
end
end)
end
if ah=="Lunge"then
s.tok["a:"..(_i(id,"%d+$")or id)]=nil
elseif ah=="Stand"and ev()=="Off"and A("Phase")=="Watching"then
cy(s,"Stands up when nobody should")
aK(m,"aStand",5,"Stands up when nobody should")
elseif ah then
aK(m,"a"..ah,uw[ah]or 3,"Tell: "..ah)
elseif qV[ev()]and _g()-s.t0>2 and tr.IsPlaying and tr.Speed>0 then
aK(m,"frz",3,"Moves while everyone is frozen")
end
end
end
end
end
local function lY()
local eh=_v:FindFirstChild("Runs")
if ev()=="Off"and eh then
for _,r in U(eh:GetChildren())do
for _,w in U(r:GetChildren())do
for _,c in U(w:GetChildren())do
local hd=c:IsA(_Y)and c.Name~="Passengers"and not kc[c.Name]and c:FindFirstChild(_0)
if hd and hd:IsA(_T)and hd.Transparency>.05 and hd.Transparency<1 then
local ag,bd=nil,3
for m,st in _f(bf)do
local h=m.Parent and not st.dead and m:FindFirstChild(_0)
if h then
local d=(h.Position-hd.Position).Magnitude
if d<bd then
ag,bd=m,d
end
end
end
if ag then
cy(bf[ag],"Something rises out of them (Out of Body)")
aK(ag,"soulleak",5,"Something rises out of them (Out of Body)")
end
end
end
end
end
end
if not aa.inRun()or A("Phase")~="Watching"or _g()-(C.watchAt or 0)<5 then
return
end
local As={LeftHip=true,RightHip=true,LeftKnee=true,RightKnee=true,Waist=true}
local M9={Neck=true,Waist=true,LeftShoulder=true,RightShoulder=true,LeftElbow=true,RightElbow=true,LeftWrist=true,RightWrist=true,LeftHip=true,RightHip=true,LeftKnee=true,RightKnee=true}
local function FL(j)
local x,y,z=j.Transform:ToEulerAnglesYXZ()
return _x(_C(x),_C(y),_C(z))
end
local function CY(s,f,v)
local nh=BL.limits(s.idle,f)
return not nh or v>nh
end
local bj=_v.CurrentCamera
local cD,lT=0,0
for m,s in _f(bf)do
local mo=m.Parent and not s.dead and s.mo
if mo then
lT=lT+1
mo.prev=mo.prev or{}
local be=false
for _,j in U(mo.joints)do
local e=FL(j)
local p=mo.prev[j.Name]
if p and(e-p).Magnitude>12 then
be=true
end
mo.prev[j.Name]=e
end
if be then
cD=cD+1
end
end
end
if cD>=_e(3,_N(lT*.6))then
return
end
for m,s in _f(bf)do
if m.Parent and s.settled and not s.dead and not s.hit and not s.monster then
local mo=s.mo
if not mo then
mo={base={},hist={},joints={}}
for _,j in U(m:GetDescendants())do
if j:IsA("Motor6D")and M9[j.Name]then
mo.joints[#mo.joints+1]=j
end
end
s.mo=mo
end
local ty=0
for _,j in U(mo.joints)do
local e=FL(j)
if As[j.Name]then
local b0=mo.base[j.Name]
if not b0 then
mo.base[j.Name]=e
else
local d=(e-b0).Magnitude
BL.obs(s,"pose:"..j.Name,d)
if(j.Name=="LeftHip"or j.Name=="RightHip")and CY(s,"pose:"..j.Name,d)then
ty=_e(ty,d)
end
end
end
local h=mo.hist[j.Name]or{}
mo.hist[j.Name]=h
h[#h+1]=e
if#h>12 then
_u(h,1)
end
if#h>=8 then
local cV=0
for i=2,#h do
cV=cV+(h[i]-h[i-1]).Magnitude
end
s.jerk=s.jerk or{}
s.jerk[j.Name]=_e(s.jerk[j.Name]or 0,aa.Rules.Jerk(h))
BL.obs(s,"jitter:"..j.Name,cV/(#h-1))
end
if j.Name=="Neck"then
if mo.lastNeck then
local sp=(e-mo.lastNeck).Magnitude
BL.obs(s,"snap",sp)
local a0=m:FindFirstChild(_0)
if sp>25 and a0 and bj and CY(s,"snap",sp)and _C(math.acos(oj(a0.CFrame.LookVector:Dot((bj.CFrame.Position-a0.Position).Unit),-1,1)))<15 then
s.snaps=(s.snaps or 0)+1
if s.snaps>=2 then
aK(m,"stare",4,"Head snaps toward you (Sudden Stare)")
end
end
end
mo.lastNeck=e
end
end
if m:GetAttribute(_4)=="LegsCrossed"and ev()=="Off"and(m:GetAttribute("GestureUntil")or 0)<=(_v.DistributedGameTime or 0)then
s.legHits=ty>25 and(s.legHits or 0)+1 or 0
if s.legHits>=3 then
aK(m,"legpose",3,"Legs change pose")
end
local dq,ll,rl=m:FindFirstChild(_U),m:FindFirstChild("LeftLowerLeg"),m:FindFirstChild("RightLowerLeg")
if dq and ll and rl then
local dy=dq.CFrame:PointToObjectSpace(ll.Position).Y-dq.CFrame:PointToObjectSpace(rl.Position).Y
if _k(dy)>.35 then
local sg=dy>0 and 1 or-1
s.legRun=s.legSide==sg and(s.legRun or 0)+1 or 1
s.legSide=sg
if s.legRun>=3 then
if s.legHeld and s.legHeld~=sg then
cy(s,"Crossed legs switched sides (Leg Swap)")
aK(m,"legswap",5,s.sure)
end
s.legHeld=sg
end
end
end
end
end
end
end
local function A5()
local p6=A("LaneZ")
local jW=ev()=="UpsideDown"or _g()-(aa.eventAt or-99)<3
local bj=_v.CurrentCamera
local Ep=LP.Character
local bV={}
local ad=_g()
for m,s in _f(bf)do
if m.Parent and not s.dead and aa.Ready.Old(m,s.t0,1.5)then
bV[s.car]=bV[s.car]or{}
_a(bV[s.car],m)
local hd,ut,dq=m:FindFirstChild(_0),m:FindFirstChild(_W),m:FindFirstChild(_U)
if dq and p6 and not jW and _k(dq.Position.Z-p6)>2.5 then
local lW=p6>dq.Position.Z and 1 or-1
if dq.CFrame.LookVector.Z*lW<-.5 then
aK(m,"back",3,"Faces the wrong way (Wrong Way Round)")
end
end
local aS,o2={},nil
for _,d in U(m:GetChildren())do
if d:IsA(_T)and eL[d.Name]then
aS[d.Name]=(aS[d.Name]or 0)+1
if aS[d.Name]>1 then
o2=d.Name
end
end
end
s.dupN=o2 and(s.dupN or 0)+1 or 0
if o2 and s.dupN>=2 then
aK(m,"extra",3,"Has an extra ".._m((_o(o2,"(%l)(%u)","%1 %2"))).." (Extra Hand)")
end
if dq then
s.p0=not jW and(s.p0 or dq.Position)or nil
if s.p0 and(ev()=="Red"or ev()=="Brake")and((dq.Position-s.p0)*_x(1,0,1)).Magnitude>4 then
cy(s,"Runs at you (Dead Stop)")
aK(m,"deadstop",5,"Runs at you (Dead Stop)")
end
if A("Phase")~="Watching"then
s.p0=nil
end
local mv=s.p0 and(dq.Position-s.p0).Magnitude>2 and ev()=="Off"and not(aa.lostAt or A("Down"))
if mv then
local HY=0
for om,o in _f(bf)do
local oh=o~=s and o.car==s.car and o.p0 and om:FindFirstChild(_U)
if oh and(oh.Position-o.p0).Magnitude>2 then
HY=HY+1
end
end
if HY>=2 then
mv=false
for om,o in _f(bf)do
local oh=o.car==s.car and om:FindFirstChild(_U)
if oh then
o.p0=oh.Position
end
end
end
end
s.movedN=mv and(s.movedN or 0)+1 or 0
if s.movedN>=2 then
aK(m,"moved",3,"Moved seats (Seat Thief)")
end
end
local Ix=false
for _,n in U({_0,_W,"LowerTorso"})do
local bp=m:FindFirstChild(n)
if bp and bp:IsA(_T)and bp.Transparency>.25 and bp.Transparency<1 then
Ix=true
end
end
s.thruN=Ix and ev()=="Off"and(s.thruN or 0)+1 or 0
if s.thruN>=2 then
aK(m,"seethru",3,"Body is see-through (See-Through)")
end
if ut and hd and ut:IsA(_T)and not ut.CastShadow and not hd.CastShadow then
local DC,wu=0,0
for om,o in _f(bf)do
local aw=o~=s and o.car==s.car and not o.dead and om:FindFirstChild(_W)
if aw and aw:IsA(_T)then
wu=wu+1
DC=DC+(aw.CastShadow and 1 or 0)
end
end
if wu>=3 and DC>=.75*wu then
aK(m,"shadow",3,"Casts no shadow")
end
end
local jU,k8,ef=0,0,0
for _,d in U(m:GetDescendants())do
if d:IsA(_T)then
k8=k8+1
end
if d:IsA("Decal")and d.Name=="FaceLines"then
ef=ef+1
end
if d:IsA(_T)and(d.Material==Enum.Material.Ice or d.Material==Enum.Material.Glacier or d.Material==Enum.Material.Snow)then
s.tok["mat:"..d.Name..":"..d.Material.Name]=true
if ev()~="Frozen"and ev()~="Frost"then
if eL[d.Name]then
aK(m,"frost",4,"Frost on its ".._m(d.Name).." (Frost Touch)")
else
aK(m,"frostprop",2,"Frost on its ".._m(dS(d.Name)).." (Frost Touch?)")
end
end
elseif d:IsA(_2)or d:IsA("Smoke")or d:IsA("Fire")or d:IsA("Sparkles")or d:IsA("Trail")or d:IsA("Beam")then
s.tok["fx:"..d.ClassName..":"..d.Name]=true
end
if d.Name=="AfterglowShell"then
cy(s,"Glowing shell around the body (Afterglow)")
aK(m,"afterglow",5,"Glowing shell around the body (Afterglow)")
end
if d:IsA(_T)and d.Transparency>.2 and d.Transparency<.95 then
jU=jU+1
elseif d:IsA("Decal")and _b(d.Name,"BackFace",1,true)then
cy(s,"Face on the back of the head (Back of the Head)")
aK(m,"backface",5,s.sure)
elseif ev()=="Doppelganger"and((d:IsA("Decal")and iZ(d)and d.Face==Enum.NormalId.Front and d.Texture~="rbxassetid://".._d(aa.DEFAULT_FACE or"93120045283158"))or d:IsA("FaceControls"))then
cy(s,"Wears your face (Doppelganger)")
aK(m,"dopple",5,s.sure)
elseif d:IsA("Decal")and iZ(d)and d.Face~=Enum.NormalId.Front and d.Name~="Flash"then
if d.Face==Enum.NormalId.Back then
cy(s,"Face on the back of the head (Back of the Head)")
aK(m,"backface",5,"Face on the back of the head (Back of the Head)")
else
aK(m,"backface",3,"Face slides off the front of the head (Wandering Face)")
end
elseif d:IsA("SurfaceGui")and hd and d.Parent and d.Parent:IsA(_T)and(d.Parent.Name=="Screen"or _b(d.Parent:GetFullName(),"Phone",1,true))
and d.Parent.CFrame:VectorToWorldSpace(Vector3.FromNormalId(d.Face)):Dot((hd.Position-d.Parent.Position).Unit)<-.3 then
aK(m,"screen",4,"Phone held backwards (Wrong Screen)")
elseif d:IsA("TextLabel")or d:IsA("TextBox")then
local tx=_m(_d(d.Text))
if#tx>2 and(_b(tx,_m(LP.Name),1,true)or _b(tx,_m(LP.DisplayName),1,true))then
cy(s,"Writes your name (Familiar Handwriting)")
aK(m,"name",6,"Writes your name (Familiar Handwriting)")
end
elseif d:IsA("ImageLabel")and d:FindFirstAncestorOfClass("SurfaceGui")then
s.tok[ue("img:".._d(d.Image))]=true
if(_b(_d(d.Image),"AvatarHeadShot",1,true)or _b(_d(d.Image),"rbxthumb",1,true))and _s(_i(_d(d.Image),"[?&]id=(%d+)"))==LP.UserId then
s.sure="Phone shows your own face (Caller ID)"
aK(m,"myface",5,s.sure)
end
elseif d:IsA("ViewportFrame")and d:FindFirstAncestorOfClass("SurfaceGui")then
aK(m,"feed",3,"Phone shows you (Live Feed)")
elseif d:IsA("Light")and d.Enabled and d.Brightness>0 and d.Parent and eL[d.Parent.Name]and d.Parent.Parent==m then
local FB=0
for om,o in _f(bf)do
if o~=s and o.car==s.car then
for _,q in U(om:GetChildren())do
if q:IsA(_T)and eL[q.Name]and q:FindFirstChildWhichIsA("Light")then
FB=FB+1
break
end
end
end
end
if FB==0 then
aK(m,"glow",3,"Body glows (Afterglow)")
end
elseif d:IsA(_Y)and d~=m and aa.isCopy(d)then
aK(m,"copy",3,"A copy leans out of it (Out of Body)")
elseif d:IsA(_Y)and d.Name==_Y then
aK(m,"hidden",4,"Something hidden in its things (Carry-On)")
elseif d:IsA("Motor6D")then
BL.obs(s,"tr:"..d.Name,d.Transform.Position.Magnitude)
BL.obs(s,"c0pos:"..d.Name,d.C0.Position.Magnitude)
BL.obs(s,"c1pos:"..d.Name,d.C1.Position.Magnitude)
end
end
if jU>=3 then
aK(m,"ghost",4,"Body is see-through (See-Through)")
end
if ef>=2 and ev()=="Off"then
cy(s,"A second face appears")
aK(m,"face2",5,"A second face appears")
end
BL.obs(s,"nparts",k8)
if s.idle=="PhoneCall"then
local DY,bx=m:FindFirstChild("Phone_Speaker",true),m:FindFirstChild("Phone_Body",true)
if DY and bx and not jW and DY.Position.Y<bx.Position.Y-.15 then
aK(m,"upside",3,"Phone held upside down (Wrong Way Up)")
end
end
if Ep then
local aN,dF={},0
for _,a in U(Ep:GetChildren())do
if a:IsA("Accessory")then
aN[a.Name]=true
end
end
for _,a in U(m:GetChildren())do
if a:IsA("Accessory")and aN[a.Name]then
dF=dF+1
end
end
local GB,IN=Ep:FindFirstChildOfClass("Shirt"),m:FindFirstChildOfClass("Shirt")
local I7,I6=Ep:FindFirstChildOfClass("Pants"),m:FindFirstChildOfClass("Pants")
if dF>=2 or(GB and IN and I7 and I6 and GB.ShirtTemplate~=""and GB.ShirtTemplate==IN.ShirtTemplate and I7.PantsTemplate==I6.PantsTemplate)then
aK(m,"dopple",6,"Dressed like you (Doppelganger)")
end
end
if ev()=="Birthday"and ad-(aa.eventAt or 0)>4 and ad-s.t0>4 then
local be=0
for j,lO in _f(s.swing or{})do
if(_b(j,"Shoulder")or _b(j,"Elbow"))and lO>10 then
be=be+1
end
end
if be==0 then
aK(m,"noclap",5,"Not clapping (Uninvited)")
end
end
if ev()=="SixSeven"and(s.sync or 0)>=6 then
aK(m,"sync",5,"Moves both hands together (Off Beat)")
end
if hd and ut then
local lk=hd.CFrame.LookVector
local fu=_C(math.acos(oj(lk:Dot(ut.CFrame.UpVector),-1,1)))
local ft=_C(math.acos(oj(lk:Dot(ut.CFrame.LookVector),-1,1)))
local hp=s.headPrev
s.headPrev={fu,ft}
if hp then
local JA,Hy,EA=_l(fu,hp[1]),_e(fu,hp[1]),_l(ft,hp[2])
BL.obs(s,"faceup",JA,Hy)
BL.obs(s,"faceturn",EA,_e(ft,hp[2]))
if EA>85 or JA>140 or Hy<40 then
local hu=hd.CFrame.UpVector:Dot(ut.CFrame.UpVector)
local cc=_v.CurrentCamera
local gE=cc and(cc.CFrame.Position-hd.Position)
if gE and gE.Magnitude>.1 and lk:Dot(gE.Unit)>.92 and hu>.3 then
s.headCase="Head snapped round to look at you (Sudden Stare)"
elseif hu>.6 and EA>85 then
s.headCase="Head turned too far round (Owl Neck)"
elseif Hy<40 or(EA>85 and lk:Dot(ut.CFrame.UpVector)>-.3)then
s.headCase="Head bent back too far (Look Up)"
else
s.headCase="Head fell forward (Dead Asleep)"
end
end
end
BL.obs(s,"neck",(hd.Position-ut.Position).Magnitude/((ut.Size.Y+hd.Size.Y)/2))
local cg=_A
for _,hn in U({"LeftHand","RightHand"})do
local h2=m:FindFirstChild(hn)
if h2 then
local lp=ut.CFrame:PointToObjectSpace(h2.Position)
cg=_l(cg,_e(_k(lp.X)/ut.Size.X,_k(lp.Y)/ut.Size.Y,_k(lp.Z)/ut.Size.Z))
end
end
BL.obs(s,"chest",cg)
end
for _,ba in U({"Left","Right"})do
local ua,la,h2=m:FindFirstChild(ba.."UpperArm"),m:FindFirstChild(ba.."LowerArm"),m:FindFirstChild(ba.."Hand")
if ua and la and h2 then
BL.obs(s,"reach",(h2.Position-ua.Position).Magnitude/(ua.Size.Y+la.Size.Y))
end
end
for _,bO in U({"UpperArm","LowerArm","Hand","UpperLeg","LowerLeg","Foot"})do
local L,R=m:FindFirstChild("Left"..bO),m:FindFirstChild("Right"..bO)
if L and R and L:IsA(_T)and R:IsA(_T)then
BL.obs(s,"asym:"..bO,_k(L.Size.Magnitude-R.Size.Magnitude)/_e(L.Size.Magnitude,R.Size.Magnitude))
end
end
for n in _f(eL)do
local bp=m:FindFirstChild(n)
if bp and bp:IsA(_T)then
BL.obs(s,"size:"..n,bp.Size.Magnitude/aa.Body.Scale(m))
local cX=bp:FindFirstChildWhichIsA(_3)
if cX then
BL.obs(s,"size:"..n.." mesh",cX.Scale.Magnitude)
end
end
end
for pn,sp in _f(s.spin or{})do
local b={0,0,0}
for i=1,#sp do
local k=_p(ad-sp[i][1])+1
if b[k]then
b[k]=b[k]+sp[i][2]
end
end
_t(b)
BL.obs(s,"spin:"..pn,b[2])
end
for _,pm in U(m:GetChildren())do
local w=pm:IsA(_Y)and pm:GetAttribute("Prop")and pm.PrimaryPart and pm:FindFirstChildWhichIsA("Weld")
if w and w.Part1==pm.PrimaryPart then
local r=w.C0*w.C1:Inverse()
BL.obs(s,"grip:"..pm.Name.." x",r.RightVector.X)
BL.obs(s,"grip:"..pm.Name.." y",r.UpVector.Y)
BL.obs(s,"grip:"..pm.Name.." z",r.LookVector.Z)
end
end
if hd then
local BT=(hd.CFrame*CFrame.new(0,-.3,-.6)).Position
local lh,rh=m:FindFirstChild("LeftHand"),m:FindFirstChild("RightHand")
s.pm=s.pm or{}
for _,p in U(s.props)do
if p.Parent then
if lh and rh then
BL.obs(s,"prophand:"..((p.Parent and p.Parent:IsA(_Y)and p.Parent~=m)and(p.Parent.Name.."/")or"")..p.Name,_l((p.Position-lh.Position).Magnitude,(p.Position-rh.Position).Magnitude))
end
local hG=(p.Position-BT).Magnitude
local q=s.pm[p]or{min=hG}
s.pm[p]=q
q.min=_l(q.min,hG)
if hG<q.min+.3 then
q.since=q.since or ad
BL.obs(s,"dwell:"..((p.Parent and p.Parent:IsA(_Y)and p.Parent~=m)and(p.Parent.Name.."/")or"")..p.Name,ad-q.since)
else
q.since=nil
end
end
end
end
if dq then
s.lastRel=s.lastRel or{}
local be=false
for _,pn in U({_0,"LeftHand","RightHand"})do
local p=m:FindFirstChild(pn)
if p then
local gU=dq.CFrame:PointToObjectSpace(p.Position)
if s.lastRel[pn]and(gU-s.lastRel[pn]).Magnitude>.03 then
be=true
end
s.lastRel[pn]=gU
end
end
if be or not s.movedAt then
s.movedAt=ad
end
BL.obs(s,"still",ad-s.movedAt)
end
if hd and ut and bj then
local gE=bj.CFrame.Position-hd.Position
local lZ=gE.Magnitude<45 and hd.CFrame.LookVector:Dot(gE.Unit)>.92 and ut.CFrame.LookVector:Dot(gE.Unit)<.7
if lZ and not s.staring then
s.stares=(s.stares or 0)+1
end
s.staring=lZ
BL.obs(s,"stares",s.stares or 0)
local vp,on=bj:WorldToViewportPoint(hd.Position)
if on and vp.Z>0 and dq then
local gU=dq.CFrame:PointToObjectSpace(hd.Position)
if jW then
s.seenPos=nil
end
if s.offAt and ad-s.offAt>1 and s.seenPos then
BL.obs(s,"unseen",aa.Body.Away(m)>=2 and _e((dq.Position-s.seenPos).Magnitude,(gU-s.seenRel).Magnitude)or 0)
end
s.seenPos,s.seenRel,s.offAt=dq.Position,gU,nil
else
s.offAt=s.offAt or ad
end
end
end
end
for _,ac in _f(bV)do
local ys,vs,ss={},{},{}
for _,m in U(ac)do
local dq,hd=m:FindFirstChild(_U),m:FindFirstChild(_0)
if dq then
ys[#ys+1]=dq.Position.Y
end
if hd and hd:IsA(_T)then
local _,sa,va=hd.Color:ToHSV()
vs[#vs+1],ss[#ss+1]=va,sa
end
end
local function d3(t)
if#t<2 then
return
end
local v=_K(t)
_t(v)
return v[_N(#v/2)]
end
local my,mv,ms=d3(ys),d3(vs),d3(ss)
for _,m in U(ac)do
local s,dq,hd=bf[m],m:FindFirstChild(_U),m:FindFirstChild(_0)
if my and dq then
BL.obs(s,"seaty",dq.Position.Y-my)
end
if mv and hd and hd:IsA(_T)then
local _,sa,va=hd.Color:ToHSV()
BL.obs(s,"skin",_k(va-mv)+_k(sa-ms))
end
end
end
if C.cfg.crowd then
C.Crowd(bV)
end
if C.cfg.orient then
_j(C.Orient,bV)
end
local RF=bj and bj:FindFirstChild("Reflections")
iS.orphans={}
if RF then
local cZ,aV,dK={},{},{}
for _,c in U(RF:GetChildren())do
if c:IsA(_Y)and c:FindFirstChild(_0)then
cZ[c.Name]=cZ[c.Name]or{}
_a(cZ[c.Name],c)
elseif c.Name~="Seats"and not(c.Name=="Part"and c:FindFirstChildOfClass("PointLight"))then
dK[#dK+1]=c
end
end
local function yN(aX)
local t,h={},aX:FindFirstChild(_0)
for _,d in U(h and h:GetChildren()or{})do
if d:IsA("Decal")then
t[#t+1]=_d(d.Texture).."@".._d(d.Face)
end
end
_t(t)
return _h(t,",")
end
local function ip(aX)
local r,t=aX:FindFirstChild(_U),{}
if not r then
return
end
for _,n in U({_0,"LeftHand","RightHand","LeftFoot","RightFoot"})do
local p=aX:FindFirstChild(n)
t[n]=p and(p.Position-r.Position).Magnitude
end
return t
end
local eo={}
for m,s in _f(bf)do
aV[m.Name]=true
if not s.dead and not s.monster and cZ[m.Name]then
eo[s.car]=(eo[s.car]or 0)+1
end
end
for m,s in _f(bf)do
if m.Parent and not s.dead and not s.hit and not s.monster and ad-s.t0>3 then
local ac=cZ[m.Name]
if not ac then
s.noRefl=(eo[s.car]or 0)>=2 and(s.noRefl or 0)+1 or 0
if s.noRefl>=3 then
aK(m,"norefl",4,"No reflection in the window (No Reflection)")
end
else
s.noRefl=0
local f0,IO=yN(m),ip(m)
local cv=0
for _,c in U(ac)do
for _,k in U(c:GetChildren())do
if not m:FindFirstChild(k.Name)and aa.Rules.ExtraFace(m,c,k)then
aK(m,"reflextra",4,"An extra face in the window (Glass Face)")
end
end
if aa.Rules.Held(m,"rf",yN(c)~=f0,1.5)then
aK(m,"reflface",4,"Reflection shows the wrong face (Back of the Head)")
end
local sh=ip(c)
if sh and IO then
for n,d in _f(IO)do
if sh[n]then
cv=_e(cv,_k(sh[n]-d))
end
end
end
end
BL.obs(s,"reflpose",cv)
end
end
end
for n,ac in _f(cZ)do
if not aV[n]then
for _,c in U(ac)do
_a(iS.orphans,c)
end
end
end
if ev()=="Off"then
for _,c in U(dK)do
if c:FindFirstChild(_0,true)or c:FindFirstChildWhichIsA("Decal",true)then
_a(iS.orphans,c)
end
end
end
end
if C.cfg.bridge then
C.Bridge()
end
local ag={}
for _,s in _f(bf)do
if not s.dead and not s.clean and not s.hit then
local r=ir(s)
local b=ag[s.car]or{r1=0,r2=0}
ag[s.car]=b
if r>b.r1 then
b.r2,b.r1,b.s=b.r1,r,s
elseif r>b.r2 then
b.r2=r
end
end
s.lead=nil
end
for _,b in _f(ag)do
if b.s and b.r1>=3 and b.r1<100 and b.r2<=b.r1*.5 then
b.s.leadN=(b.s.leadN or 0)+1
b.s.lead=C.cfg.hardView and b.s.leadN>=2 or nil
end
end
C.carTok={}
for _,s in _f(bf)do
if not s.dead and s.car then
local ct=C.carTok[s.car]or{}
C.carTok[s.car]=ct
for t in _f(s.tok)do
ct[t]=(ct[t]or 0)+1
end
end
end
for _,s in _f(bf)do
if not s.dead then
s.L,s.Lbest=gA(s)
local pt=not s.clean and Bw(s)
s.provenN=pt and(s.provenT==pt or s.provenC==pt)and(s.provenN or 0)+1 or(pt and 1 or 0)
s.provenC=pt or nil
s.provenT=pt and s.provenN>=2 and pt or nil
end
end
if(ev()=="Off"or ev()=="Flashlight"or ev()=="NightShift")and ad-(aa.eventAt or-99)>3 then
for m,s in _f(bf)do
if m.Parent and not s.dead and aa.Ready.Old(m,s.t0,1.5)then
BL.check(m,s,ad-s.t0<=3)
end
end
end
end
local LY={img=true,face=true,fx=true,mat=true,pobj=true}
function C.Crowd(bV)
if ev()~="Off"then
return
end
for _,ac in _f(bV)do
if#ac>=5 then
local qn,kV={},{}
for _,m in U(ac)do
local s=bf[m]
if s and s.settled and not s.hit then
for f,e in _f(s.f)do
local kn=_i(f,"^[^:]+")
local kd=not BL.MOTION[kn]and BL.kind[kn]
if kd then
local g=(BL.GLOBAL[kn]and"*"or _d(s.idle)).."|"..f
local t=qn[g]or{}
qn[g]=t
t[#t+1]={s=s,m=m,hi=e[1],lo=e[2],kd=kd,f=f}
end
end
local ig=_d(s.idle)
local tg=kV[ig]or{n=0,by={}}
kV[ig]=tg
tg.n=tg.n+1
for t in _f(s.tok)do
local ak=_i(t,"^(%w+):")
if LY[ak]then
local fN=tg.by[t]or{}
tg.by[t]=fN
fN[#fN+1]=m
end
end
end
end
for _,t in _f(qn)do
if#t>=5 then
for _,rb in U({"hi","lo"})do
local kd=t[1].kd
if kd[1]==rb or kd[1]=="both"then
local v={}
for i,x in U(t)do
v[i]=rb=="hi"and x.hi or x.lo
end
_t(v)
local d3=v[_N(#v/2)]
local KJ={}
for i,y in U(v)do
KJ[i]=_k(y-d3)
end
_t(KJ)
local Eo=KJ[_N(#KJ/2)]
local hY=BL.MOTION[_i(t[1].f,"^[^:]+")]
local mj=aa.hard()and not hY
local gX=_e((mj and 4.5 or 6)*Eo,(mj and 1.5 or 2)*kd[2],(mj and .18 or .25)*_k(d3))
if hY and BL.lag()then
gX=_A
end
local dK,n=nil,0
local fl=BL.FLOOR[_i(t[1].f,"^[^:]+")]
for _,x in U(t)do
local y=rb=="hi"and x.hi or x.lo
local EE=not fl or(rb=="hi"and(fl.hi==nil or y>fl.hi))or(rb=="lo"and(fl.lo==nil or y<fl.lo))
if EE and((rb=="hi"and y>d3+gX)or(rb=="lo"and y<d3-gX))then
dK,n=x,n+1
end
end
if n==1 then
local iA,oW=BL.limits(dK.s.idle,dK.f)
local y=rb=="hi"and dK.hi or dK.lo
if iA and((rb=="hi"and y<=iA)or(rb=="lo"and y>=oW))then
n=0
end
end
if n==1 then
local ck="crowd:"..dK.f..rb
dK.s.ch=dK.s.ch or{}
dK.s.ch[ck]=(dK.s.ch[ck]or 0)+1
if dK.s.ch[ck]>=(hY and 3 or 2)then
local lE=_i(dK.f,"^[^:]+:(.*)$")or""
local Mo=_i(dK.f,"^[^:]+")
local aD=((Mo=="faceup"or Mo=="faceturn")and dK.s.headCase)or kd[3](lE)
aK(dK.m,ck,3,aD.." (unlike everyone else here)")
end
end
end
end
end
end
for _,tg in _f(kV)do
if tg.n>=5 then
for t,fN in _f(tg.by)do
if#fN==1 then
local s=bf[fN[1]]
s.rc=s.rc or{}
s.rc[t]=(s.rc[t]or 0)+1
local ep,en=DR(t)
if s.rc[t]>=3 and ep>=2 and ep>=3*en then
local ak=_i(t,"^(%w+):")
aK(fN[1],"rare:"..ak,2,"Only one here with "..lV(s,t).." (seen on anomalies in your games)")
end
end
end
end
end
end
end
end
function C.OrMem()
local D=ab.Fuse and ab.Fuse.D
if not D then
return{}
end
D.ori=D.ori or{}
return D.ori
end
function C.OrLearn(s)
local b3=C.OrMem()
for au,bq in _f(s.orOwn or{})do
local v=bq[#bq]
if v and#bq>=3 then
local ac=b3[au]or{}
b3[au]=ac
if#ac>=12 then
_u(ac,1)
end
ac[#ac+1]={_p(v.X*100+.5)/100,_p(v.Y*100+.5)/100,_p(v.Z*100+.5)/100}
end
end
end
local function By(pm)
if pm.PrimaryPart then
return pm.PrimaryPart
end
local ag,bv=nil,0
for _,d in U(pm:GetDescendants())do
if d:IsA(_T)then
local v=d.Size.X*d.Size.Y*d.Size.Z
if v>bv then
ag,bv=d,v
end
end
end
return ag
end
function C.Orient(bV)
if ev()~="Off"or _g()-(aa.eventAt or-99)<3 or BL.lag()then
return
end
local ad,fO=_g(),{}
for _,ac in _f(bV)do
for _,m in U(ac)do
local s,dq=bf[m],m:FindFirstChild(_U)
local Ls=(_s(m:GetAttribute("GestureUntil"))or 0)>(_v.DistributedGameTime or 0)
if s and dq and(s.settled or s.looked)and not(s.dead or s.hit or s.monster or Ls)then
for _,pm in U(m:GetChildren())do
if(pm:IsA(_Y)and pm:GetAttribute("Prop"))or pm:IsA("Tool")then
local pp=pm.Name~="Watch"and By(pm)or nil
if pp then
local au=_d(s.idle).."|"..pm.Name
local g=fO[au]or{}
fO[au]=g
g[#g+1]={s=s,m=m,v=dq.CFrame:VectorToObjectSpace(pp.CFrame.UpVector),name=pm.Name}
end
end
end
end
end
end
for au,g in _f(fO)do
local hE={}
for _,h in U(C.OrMem()[au]or{})do
hE[#hE+1]=_x(h[1],h[2],h[3])
end
for _,x in U(g)do
local ez={}
for _,y in U(g)do
if y~=x then
ez[#ez+1]=y.v
end
end
for _,v in U(hE)do
ez[#ez+1]=v
end
x.s.orOwn=x.s.orOwn or{}
local bq=x.s.orOwn[au]or{}
x.s.orOwn[au]=bq
for _,v in U(bq)do
ez[#ez+1]=v
end
local dK=false
local cV=Vector3.zero
for _,v in U(ez)do
cV=cV+v
end
local qq=1
if#ez>=3 and cV.Magnitude>.01 then
local gL=cV.Unit
local hx=0
for _,v in U(ez)do
if v:Dot(gL)>.8 then
hx=hx+1
end
end
qq=x.v:Dot(gL)
dK=hx>=.8*#ez and qq<-.3
end
x.s.orSince=x.s.orSince or{}
if dK then
x.s.orSince[au]=x.s.orSince[au]or ad
local e7=ad-x.s.orSince[au]
if e7>=((aa.hard()or(#ez>=5 and qq<-.8))and 1 or 2.5)then
local pZ=_m(x.name)
local bX=(_b(pZ,"cup")or _b(pZ,"mug")or _b(pZ,"coffee")or _b(pZ,"tea")or _b(pZ,"cacao")or _b(pZ,"drink"))and"Upside Cup"or(_b(pZ,"phone")and"Wrong Way Up")or"Wrong Way Up?"
local aL=dS(x.name).." held upside down, unlike everyone else's ("..bX..")"
aK(x.m,"orient",4,aL)
if qq<-.8 and#ez>=5 and e7>=4 then
cy(x.s,aL)
end
end
else
x.s.orSince[au]=nil
if#bq<4 and x.s.settled then
bq[#bq+1]=x.v
end
end
end
end
end
C.HARD={year=true,blank=true,text=true,print=true,blankblank=true,yearyear=true,named=true,remote=true,propstate=true,module=true,gamecode=true,attr=true}
function C.Bridge()
local ad,dH,iY=_g(),{},{}
for m,mk in _f(aa.marks or{})do
local s=bf[m]
if s and m.Parent and not(s.dead or s.hit or s.clean or s.monster)and mk.label and ad-(mk.t or 0)<(mk.hold or 20)and ad-s.t0>3 then
local e6=mk.src=="prop"
if(e6 and(mk.str or 0)>=2)or(mk.str or 0)>=3.3 then
local nf=e6 and aa.Novel and aa.Novel.flagged[m]
local au=(e6 and"prop:"or"val:")..(nf and nf.kind or _m(_o(_r(mk.label,1,40),"[%d%.]+","#")))
if nf then
s.tok["pobj:".._d(nf.kind)..":".._m(_d(nf.obj or"?"))]=true
end
local gd=e6 and aa.Reader and aa.Reader.IsGame(nf)
dH[#dH+1]={m=m,s=s,key=au,mk=mk,prop=e6,hard=nf and C.HARD[nf.kind],nstr=nf and nf.str or 0,game=gd}
local c=iY[s.car]or{}
iY[s.car]=c
c[au]=(c[au]or 0)+1
local ck=e6 and(gd and"#g"or"p")or"v"
c["#"..ck]=(c["#"..ck]or 0)+1
end
end
end
for _,x in U(dH)do
local s,c=x.s,iY[x.s.car]
s.vh=s.vh or{}
s.vh[x.key]=(s.vh[x.key]or 0)+1
if c[x.key]==1 then
if x.prop and x.game then
if(c["##g"]or 0)<=1 then
local cq=x.nstr>=aa.Novel.ORANGE
aK(x.m,x.key..(cq and""or"?"),cq and 4 or 1.2,x.mk.label..(cq and""or" · check it"))
if cq then
s.hardProp=x.mk.label
end
if x.nstr>=aa.Novel.RED and s.vh[x.key]>=2 and cu(x.key,s.idle)>=.6 then
cy(s,x.mk.label)
end
end
elseif x.prop then
if(c["#p"]or 0)<=1 and(c["##g"]or 0)==0 and(s.vh[x.key]>=2 or(aa.hard()and x.nstr>=aa.Novel.LIKELY))then
aK(x.m,x.key,x.hard and 4 or 3,x.hard and x.mk.label or(x.mk.label.." · guess"))
if x.hard and cu(x.key,s.idle)>=.6 then
s.hardProp=x.mk.label
end
if x.nstr>=aa.Novel.RED and s.vh[x.key]>=3 and cu(x.key,s.idle)>=.8 then
cy(s,x.mk.label)
end
end
elseif c["#v"]<=1 and s.vh[x.key]>=2 and cu(x.key,s.idle)>=.6 then
s.tok["k:"..x.key]=true
s.whys[x.key]=x.mk.label
if s.vh[x.key]>=3 or cU(s)>=2 or(s.L or 0)>=1 then
cy(s,x.mk.label)
aK(x.m,x.key,5,x.mk.label)
end
end
end
end
for _,s in _f(bf)do
for k in _f(s.vh or{})do
local aC=false
for _,x in U(dH)do
if x.s==s and x.key==k then
aC=true
break
end
end
if not aC then
s.vh[k]=nil
end
end
end
end
function C.Hint(t)
t=_d(t)
if _i(t,"^WAGON %d+")then
C.watchAt=_g()
end
if not C.Learn then
return
end
end
function C.Scan(m,hD)
local s=m and bf[m]
if not s then
return
end
if hD=="Detected"then
s.confirmed=true
else
s.clean,s.sure=true,nil
if C.Learn and not s.learned and not s.monster then
s.learned=true
kw(nil,{s})
BL.learn(s)
end
end
end
function C.View(m)
local s=bf[m]
if not s or s.dead or h7(m)then
return{tier=0,p=0,r=0,why="Dead"}
end
if s.clean then
return{tier=0,p=.01,why=s.wrong and"Trusted · game said normal"or"Trusted · scan clean",clean=true}
end
local r=ir(s)
if r>=100 then
return{tier=3,p=.99,why=uz(s),r=r}
end
if r<=.5 then
return{tier=0,p=.02+_e(0,r)*.05,r=r}
end
local c=f6()
local st,ag,iL=cU(s)
local MJ,lw=st*(1-.6*c),(s.L or 0)*2*c
local nL=MJ>.5 and lw>.5 and iL>=1
local iM=nL or lw>=3 or s.hardProp~=nil or(s.lead and aa.hard()and iL>=1)or(st>=3 and ag and not DN(ag)and(k3("k:"..ag)or(st>=5 and iL>=2)))
s.strongN=iM and(s.strongN or 0)+1 or 0
local aL=uz(s)
if iM and s.strongN>=2 then
s.latchWhy=C.cfg.hardView and aL or nil
end
if s.latchWhy and not iM then
return{tier=2,p=_l(.95,r/(r+4)),why=s.latchWhy,r=r,both=nL,latched=true}
end
return{tier=(iM and s.strongN>=2)and 2 or 1,p=_l(.95,r/(r+4)),why=nL and("Suspect + Learned · ".._o(aL,"^Learned · ",""))or aL,r=r,both=nL}
end
local D7=C.View
function C.View(m)
local v=D7(m)
if v.tier>=1 and v.tier<3 and aa.Closer then
local lv,ax=aa.Head.Gate(m,v.why)
if lv then
v.tier,v.why=_l(v.tier,lv),ax
v.p=v.tier==0 and _l(v.p,.05)or v.p
end
end
if v.tier>=2 and aa.Closer and aa.Closer.Soft(v.why)and not(bf[m]and bf[m].sure)then
v.tier,v.p=1,_l(v.p,.4)
end
return v
end
function C.Active()
return C.On and next(bf)~=nil
end
function C.Step(dt)
if cJ.lobbyNow()then
return
end
local tm=C.t
tm.a,tm.b,tm.c,tm.f=tm.a+dt,tm.b+dt,tm.c+dt,tm.f+dt
if tm.a>=.2 then
tm.a=0
zn()
end
if tm.b>=.25 then
tm.b=0
lY()
end
for m,s in _f(bf)do
if not s.looked and aa.Ready.Old(m,s.t0,1.5)then
s.looked,tm.c=true,1
end
if tm.c>=.5 and aa.Hot(m,_g())then
tm.c=1
end
end
if tm.c>=1 then
tm.c=0
A5()
end
if tm.f>=2 then
tm.f=0
if BL.dirty and _g()-(BL.at or 0)>6 and((BL.since or 0)>=3 or not aa.inRun())then
BL.dirty,BL.since=false,0
gT(BL.file,BL.d)
end
end
end
function C.Report()
local n=0
for k,v in _f(BL.d)do
if _r(k,1,1)=="#"then
n=n+(_s(v)or 0)
end
end
local u9=C.Muted()
return _c("Learned from %d anomalies and %d normal passengers; normal ranges from %d passengers%s.\nMuted false alarms: %s",
aI.np,aI.nn,n,C.imported and" (started from your other hub's training)"or"",#u9>0 and _r(_h(u9,", "),1,300)or"none yet")
end
function C.RuleReport(n)
local aQ={}
for t,e in _f(aI.tok)do
local k=_i(t,"^k:(.+)")
if k and e[1]+e[2]>=2 then
aQ[#aQ+1]={k=k,a=e[1],n=e[2],tr=cu(k)}
end
end
_t(aQ,function(x,y)
return x.a+x.n>y.a+y.n
end)
local aw={}
for i=1,_l(n or 25,#aQ)do
local r=aQ[i]
aw[#aw+1]=_c("%s: on %d anomalies, %d normal · %s",_d((aI.why and aI.why[r.k])or r.k),r.a,r.n,
r.tr>=.8 and"trusted"or(r.tr>=.5 and"partly trusted"or"muted"))
end
return#aw>0 and _h(aw,"\n")or"No rule has fired in a judged wagon yet."
end
function C.Reset()
aI.np,aI.nn,aI.tok,aI.ki,aI.idl=0,0,{},{},{}
gT(C.files.learn,aI)
end
function C.Teach(tk,bU,ca)
if not C.Learn or not(tk or ca=="clean"or _z(ca)==_V)then
return
end
if ca=="clean"and not tk then
for _,k in U(bU or{})do
local s=bf[k]
if s and s.settled and not s.learned and not s.monster and not s.hit and not s.dead and not s.sure and cU(s)<2 and not(aa.Novel and aa.Novel.flagged[k])then
s.learned=true
BL.learnInside(s)
end
end
return
end
local dN=tk and(bf[tk]or C.gone[tk])or nil
if dN and(dN.learned or dN.monster)then
dN=nil
end
local f3={}
for _,k in U(bU or{})do
local s=bf[k]or C.gone[k]
if s and k~=tk and not s.learned and not s.monster then
s.learned=true
f3[#f3+1]=s
if not tk then
s.clean,s.wrong,s.sure=true,true,nil
end
end
end
if dN then
dN.learned=true
end
if dN or#f3>0 then
kw(dN,f3)
for _,n in U(f3)do
BL.learn(n)
C.OrLearn(n)
aa.Pen.Learn(n.m)
end
bh:Add("learn",tk and _c("Core: studied anomaly #%d (vs %d normal passengers)",aI.np,aI.nn)or("Core: "..bh:Name(bU[1]).." was normal, the rules that flagged it lose trust"))
end
end
C.passengers,C.watch,C.bump=e4,nT,aK
return C
end)()
aa.Reader=(function()
local R={log={},remotes={},normal={},found=_q({},{__mode="k"}),on=true}
local J5={"horror","scary","creep","spook","glitch","anomal","cursed","curse","haunt","demon","evil","scream","jumpscare","distort","eerie","ominous","stinger","possess","corrupt","sinister","ghost","fake","imposter","impostor"}
local ze={}
for _,c in U(fW)do
for _,v in U({c.name,(_o(c.name,"^The ",""))})do
local k=_m((_o(v,"[^%w]","")))
if#k>=5 then
ze[k]=c.name
end
end
end
local function f1(t)
return _m((_o(_d(t or""),"[^%w]","")))
end
local function t3(t)
local l=f1(t)
for k,nm in _f(ze)do
if _b(l,k,1,true)then
return nm
end
end
end
local function o6(t)
local l=_m(_d(t or""))
for _,w in U(J5)do
if _b(l,w,1,true)then
return w
end
end
end
function R.Spooky(ax)
return o6(ax)~=nil
end
local function xB(Ec)
local o=_m((_o(_d(Ec or""),"[%d_]+","")))
if#o<3 then
return nil
end
local b6,n=nil,0
for _,c in U(fW)do
local kJ=_m(_d(c.clue or""))
if _b(kJ,o,1,true)or(_r(o,-1)=="s"and _b(kJ,_r(o,1,-2),1,true))then
b6,n=c.name,n+1
end
end
return n==1 and b6 or nil
end
local function bA(d,m)
local p=d.Parent
while p and p~=m do
if p:IsA(_Y)and p:GetAttribute("Prop")then
return p.Name,true
end
if p:IsA(_T)and p.Parent==m then
return p.Name,false
end
p=p.Parent
end
return"body",false
end
local function eV()
return ab.Core
end
function R.active()
local C,N=ab.Core,aa.Novel
return R.on and C and N and N.On and not C.pure and not cJ.lobbyNow()
end
local function n6(aP)
local C=eV()
local p=_J(aP)==_X and aP or nil
while p and p~=_v do
if C and C.sus[p]then
return p
end
p=p.Parent
end
end
local Dj={Sound=true,Animation=true,Decal=true,Texture=true,ParticleEmitter=true,StringValue=true}
function R.Names(m)
local aw,ip={},{}
for _,d in U(m:GetDescendants())do
if Dj[d.ClassName]then
ip[d.ClassName..":"..(bA(d,m))]=true
end
if not _b(d.Name,"FTAHub",1,true)and d~=m then
local jj={d.Name}
_j(function()
for k in _f(d:GetAttributes())do
jj[#jj+1]=k
end
end)
for _,t in U(jj)do
local bX,w=t3(t),o6(t)
if bX or w then
local b7,e6=bA(d,m)
local bM=d.ClassName..":"..f1(t)
aw[bM]={text=_d(t),cls=d.ClassName,where=b7,isProp=e6,case=bX or xB(b7),direct=bX~=nil,word=w~=nil,obj=d}
break
end
end
end
end
local st=eV()and eV().sus[m]
for ah in _f(st and st.snd or{})do
local bM="Sound:"..f1(ah)
local bX,w=t3(ah),o6(ah)
if not aw[bM]and(bX or w)then
aw[bM]={text=_d(ah),cls="Sound",where="body",isProp=false,case=bX,direct=bX~=nil,word=w~=nil}
end
end
return aw,ip
end
function R.IsGame(nf)
return nf~=nil and(nf.kind=="named"or nf.kind=="remote"or nf.kind=="propstate"or nf.kind=="module"or nf.kind=="gamecode"or nf.kind=="attr"or(nf.kind=="year"and(nf.how=="texture"or nf.how=="attribute")))
end
local function xA(c)
return({Sound="a sound",Animation="an animation",Decal="a picture",Texture="a picture",StringValue="a value",ParticleEmitter="an effect"})[c]or("a ".._m(c))
end
function R.ScanCars()
local C,N=eV(),aa.Novel
if not(C and N and R.active())then
return
end
local bV={}
for m,st in _f(C.sus)do
if m.Parent and not st.dead and not st.monster then
local cA=bV[st.car]or{}
bV[st.car]=cA
local aV,ip=R.Names(m)
cA[m]=aV
cA[m].__shape=ip
end
end
for _,cA in _f(bV)do
local n,ek=0,{}
for _,aV in _f(cA)do
n=n+1
for bM in _f(aV)do
if bM~="__shape"then
ek[bM]=(ek[bM]or 0)+1
end
end
end
for bM,k in _f(ek)do
if k>=2 then
R.normal[bM]=true
end
end
if n>=3 then
for m,aV in _f(cA)do
for bM,x in _f(aV)do
local cd=0
if bM~="__shape"and not x.direct then
for m2,n2 in _f(cA)do
if m2~=m and n2.__shape and n2.__shape[x.cls..":"..x.where]then
cd=cd+1
end
end
end
if bM~="__shape"and ek[bM]==1 and not R.normal[bM]and(x.direct or cd>=2)then
local aD=_c("Only it has %s named '%s' on its %s%s",xA(x.cls),x.text,_m(x.where),x.case and(" ("..x.case..((x.direct or x.word)and""or"?")..")")or"")
R.Kind(m,"named")
local jp=ab.Fuse and ab.Fuse.ReaderLevel("named",x.direct)or 2.3
if jp>0 then
_j(N.Flag,N,m,"named",bM,aD,(x.direct or(x.case and x.word))and jp or _l(jp,(x.case or x.word)and 2.3 or 2.1),x.where,x.cls)
end
local st=C.sus[m]
if st then
st.tok["gname:"..bM]=true
end
R.found[m]=aD
end
end
end
end
end
end
function R.Year()
local C,N=eV(),aa.Novel
if not(C and N and R.active())then
return
end
local gM={}
for m,st in _f(C.sus)do
if m.Parent and not st.dead then
for _,pm in U(m:GetDescendants())do
if pm:IsA(_Y)and pm:GetAttribute("Prop")and _s(pm:GetAttribute("Year"))then
local y,aC=_s(pm:GetAttribute("Year")),nil
local C6={}
for k,v in _f(pm:GetAttributes())do
local yy=_s(_i(k,"^Year(%d%d%d%d)$"))
if yy and _z(v)==_Z then
C6[_i(v,"%d+$")or v]=yy
end
end
for _,d in U(pm:GetDescendants())do
local mO
_j(function()
mO=(d:IsA("MeshPart")and d.TextureID)or((d:IsA("Decal")or d:IsA("Texture"))and d.Texture)or(d:IsA(_3)and d.TextureId)or nil
end)
local cC=mO and C6[_i(_d(mO),"%d+$")or""]
aC=cC or aC
if cC and cC~=y then
_j(N.Flag,N,m,"year",pm.Name..":"..cC,_c("Its %s shows %d but the game set it to %d (Wrong Year)",_m(pm.Name),cC,y),N.RED,pm.Name,"texture")
end
end
gM[#gM+1]={m=m,y=aC or y,name=pm.Name,car=st.car}
end
end
end
end
for _,o in U(aa.Rules.Hats(gM))do
_j(N.Flag,N,o.h.m,"year",o.h.name..":"..o.h.y,_c("Its party hat says %d, it should say %d (Wrong Year)",o.h.y,o.want),o.sure and N.RED or N.LIKELY,o.h.name,"attribute")
end
end
R.cookie=_q({},{__mode="k"})
R.flash=_q({},{__mode="k"})
local function zX(pm,ah)
local f=R.flash[pm]
if f then
return f
end
f={at=nil,turn=nil}
R.flash[pm]=f
local d=pm:FindFirstChild(ah,true)
if d and d:IsA(_T)then
local t0=d.Transparency
d:GetPropertyChangedSignal("Transparency"):Connect(function()
if d.Transparency<.99 and d.Transparency<t0-.05 then
f.at=_g()
end
end)
for _,l in U(d:GetDescendants())do
if l:IsA("Light")then
local Mn=l.Enabled and l.Brightness>0
l:GetPropertyChangedSignal("Enabled"):Connect(function()
if l.Enabled and l.Brightness>0 and not Mn then
f.at=_g()
end
end)
l:GetPropertyChangedSignal("Brightness"):Connect(function()
if l.Enabled and l.Brightness>0 and not Mn then
f.at=_g()
end
end)
end
end
end
local hd,bx=pm:FindFirstChild(_0),pm:FindFirstChild("Body")
if ah=="EyeGlow"and hd and bx and hd:IsA(_T)and bx:IsA(_T)then
f.rel=bx.CFrame:ToObjectSpace(hd.CFrame)
f.hd,f.body=hd,bx
end
return f
end
local function cC(pm,ah)
local f=zX(pm,ah)
if f.hd and f.hd.Parent and f.body.Parent then
local r=f.body.CFrame:ToObjectSpace(f.hd.CFrame)
local _,gO=(f.rel:Inverse()*r):ToAxisAngle()
if _C(_k(gO))>25 then
f.turn=_g()
end
end
local d=pm:FindFirstChild(ah,true)
local ad=_g()
return(d~=nil and d:IsA(_T)and d.Transparency<.9)or(f.at~=nil and ad-f.at<30)or(f.turn~=nil and ad-f.turn<30)
end
function R.Props()
local C,N=eV(),aa.Novel
if not(C and N and R.active())then
return
end
local bV={}
for m,st in _f(C.sus)do
if m.Parent and not st.dead and not st.monster then
for _,pm in U(m:GetDescendants())do
if pm:IsA(_Y)then
local ak=(pm:FindFirstChild("EyeGlow",true)and"snow")or(pm:FindFirstChild("Bubble",true)and"cocoa")or nil
if ak then
local c=bV[st.car]or{}
bV[st.car]=c
local ac=c[ak]or{}
c[ak]=ac
local on
if ak=="snow"then
on=cC(pm,"EyeGlow")
else
on=cC(pm,"Bubble")
end
ac[#ac+1]={m=m,on=on}
end
end
end
end
end
local ME={snow={"Its toy snowman's eyes lit up or it turned to look (Pocket Snowman)","Snowman"},cocoa={"Its cocoa is bubbling, still boiling (Boiling Cup)","Cocoa"}}
for _,c in _f(bV)do
for ak,ac in _f(c)do
do
local FB={}
for _,h in U(ac)do
if h.on then
FB[#FB+1]=h
end
end
if#FB==1 then
_j(N.Flag,N,FB[1].m,"propstate",ak,ME[ak][1],#ac>=2 and N.RED or N.LIKELY,ME[ak][2],"attribute")
end
end
end
end
end
R.fp={ids={},names={},loaded={},n=0,at=-99,sig="",hits=_q({},{__mode="k"})}
local function dZ(v,aw)
if _z(v)=="number"then
if v>=1e6 and v<1e15 and v==_p(v)then
aw[_c("%d",v)]=true
end
elseif _z(v)==_Z and#v<300 then
for d in _F(v,"%d%d%d%d%d%d%d+")do
aw[d]=true
end
end
end
local function kz(v,aw,cg,aC)
if cg>5 then
return
end
local tv=_z(v)
if tv=="number"or tv==_Z then
dZ(v,aw)
elseif tv==_V then
if aC[v]then
return
end
aC[v]=true
local n=0
for k,x in _f(v)do
n=n+1
if n>400 then
break
end
dZ(k,aw)
kz(x,aw,cg+1,aC)
end
elseif tv=="function"then
if aC[v]then
return
end
aC[v]=true
if X.getconstants then
local ok,cs=_j(X.getconstants,v)
if ok and _z(cs)==_V then
for _,c in _f(cs)do
if _z(c)=="function"or _z(c)==_V then
kz(c,aw,cg+1,aC)
else
dZ(c,aw)
end
end
end
end
if X.getupvalues then
local ok,us=_j(X.getupvalues,v)
if ok and _z(us)==_V then
for _,u in _f(us)do
kz(u,aw,cg+1,aC)
end
end
end
elseif _J(v)==_X then
_j(function()
local RS=aa.RS or game:GetService("ReplicatedStorage")
local a6=RS:FindFirstChild("Anomalies")
local ac={}
if v:IsA("Sound")or v:IsA("Animation")or v:IsA("Decal")or v:IsA("Texture")or v:IsA("ImageLabel")then
ac={v}
elseif a6 and(v==a6 or v:IsDescendantOf(a6))and v~=a6 then
ac=v:GetDescendants()
elseif aC.normal and(v:IsDescendantOf(RS))then
ac=v:GetDescendants()
end
for _,d in U(ac)do
for _,dS in U({"SoundId","AnimationId","Texture","TextureID","Image"})do
local ok,x=_j(function()
return d[dS]
end)
if ok then
dZ(x,aw)
end
end
end
end)
end
end
function R.BuildFp()
local RS=aa.RS or game:GetService("ReplicatedStorage")
local a6=RS:FindFirstChild("Anomalies")
if not(a6 and X.getloadedmodules)then
return
end
local nc={}
local ok,ac=_j(X.getloadedmodules)
for _,m7 in U(ok and ac or{})do
if _J(m7)==_X and m7.Parent==a6 then
nc[m7]=true
end
end
local bU={}
for m7 in _f(nc)do
bU[#bU+1]=m7.Name
end
_t(bU)
local bM=_h(bU,",")
if bM==R.fp.sig then
return
end
R.fp.sig=bM
_j(function()
local aZ=aa.Info()
for _,e in _f(aZ)do
if _z(e)==_V and e.Id then
R.fp.names[e.Id]=_d(e.Name or e.Id)
end
end
end)
local k5={}
for m7 in _f(nc)do
local Fu,mw=_j(require,m7)
if Fu then
local aw={}
kz(mw,aw,0,{})
kz(m7,aw,0,{})
for id in _f(aw)do
k5[id]=k5[id]or{}
k5[id][m7.Name]=true
end
end
R.fp.loaded[m7.Name]=true
end
local cT={}
_j(function()
cT[_d(aa.DEFAULT_FACE)]=true
for _,nm in U({"Props","EventProps"})do
local f=RS:FindFirstChild(nm)
if f then
kz(f,cT,0,{normal=true})
end
end
local F2=RS:FindFirstChild("Anims")
for _,a in U(F2 and F2:GetChildren()or{})do
_j(function()
dZ(a.AnimationId,cT)
end)
end
for _,m7 in U(a6:GetChildren())do
if not nc[m7]then
local aw={}
for _,d in U(m7:GetDescendants())do
for _,dS in U({"SoundId","AnimationId","Texture","TextureID","Image"})do
local GR,x=_j(function()
return d[dS]
end)
if GR then
dZ(x,aw)
end
end
end
for id in _f(aw)do
k5[id]=k5[id]or{}
k5[id][m7.Name]=true
end
end
end
end)
local oX,n={},0
for id,hC in _f(k5)do
local ju,c=nil,0
for k in _f(hC)do
ju,c=k,c+1
end
if c==1 and not cT[id]and ju~="Follower"and ju~="Ev_Follower"then
oX[id]=ju
n=n+1
end
end
R.fp.ids,R.fp.n=oX,n
bh:Add("game",_c("Read %d anomaly files the game loaded; %d asset ids belong to exactly one anomaly.",#bU,n))
end
local function oE(m)
local aw={}
for _,d in U(m:GetDescendants())do
_j(function()
if d:IsA("Decal")or d:IsA("Texture")then
dZ(d.Texture,aw)
elseif d:IsA("Sound")then
dZ(d.SoundId,aw)
elseif d:IsA("MeshPart")then
dZ(d.TextureID,aw)
elseif d:IsA(_3)then
dZ(d.TextureId,aw)
elseif d:IsA("ImageLabel")or d:IsA("ImageButton")then
dZ(d.Image,aw)
elseif d:IsA(_2)or d:IsA("Beam")or d:IsA("Trail")then
dZ(d.Texture,aw)
elseif d:IsA("Animator")then
for _,tr in U(d:GetPlayingAnimationTracks())do
dZ(tr.Animation and tr.Animation.AnimationId,aw)
end
end
end)
end
return aw
end
function R.Mods()
local C,N=eV(),aa.Novel
if not(C and N and R.active())then
return
end
local ad=_g()
if ad-R.fp.at>=8 then
R.fp.at=ad
_j(R.BuildFp)
end
if R.fp.n==0 then
return
end
local bV={}
for m,st in _f(C.sus)do
if m.Parent and not st.dead and not st.monster then
local c=bV[st.car]or{}
bV[st.car]=c
c[m]=oE(m)
end
end
for _,c in _f(bV)do
local aS={}
for _,a in _f(c)do
for id in _f(a)do
aS[id]=(aS[id]or 0)+1
end
end
for m,a in _f(c)do
for id in _f(a)do
local eC=R.fp.ids[id]
if eC and aS[id]==1 then
local nm=R.fp.names[eC]or eC
R.fp.hits[m]=eC
R.Kind(m,"module")
local jp=ab.Fuse and ab.Fuse.ReaderLevel("module")or N.LIKELY
if jp>0 then
_j(N.Flag,N,m,"module",eC,_c("Has an asset from the game's own %s file (%s)",eC,nm),jp,nm,"module")
end
end
end
end
end
end
R.ID={by={},n=0,props={},seen={},full=false}
local v4={Idle=true,IdleAnim=true,Seed=true,GestureUntil=true,Prop=true,Stage=true,Year=true,BaseScale=true,RId=true,Hat=true,Outfit=true,Skin=true}
local function i1(v)
if _z(v)~=_Z or#v<3 then
return
end
local w=_o(v,"^Idle_","")
R.ID.seen[f1(v)],R.ID.seen[f1(w)]=true,true
local aW=_i(w,"^(.*%l)[LR]$")
if aW then
R.ID.seen[f1(aW)]=true
end
end
function R.LearnWords(m)
i1(m:GetAttribute(_4))
i1(m:GetAttribute("IdleAnim"))
for _,c in U(m:GetChildren())do
if c:IsA(_Y)or c:IsA("Accessory")then
i1(c.Name)
end
end
end
function R.BuildIds()
local RS=aa.RS or game:GetService("ReplicatedStorage")
local by,n,bQ={},0,{}
local a6=RS:FindFirstChild("Anomalies")
for _,m7 in U(a6 and a6:GetChildren()or{})do
local k=f1(m7.Name)
if#k>=4 and not by[k]then
by[k]={id=m7.Name,name=m7.Name}
n=n+1
end
end
_j(function()
local aZ=aa.Info()
for _,e in _f(aZ)do
if _z(e)==_V and e.Id then
local k=f1(e.Id)
local x=by[k]
if not x then
x={id=_d(e.Id)}
by[k]=x
n=n+1
end
x.name=_d(e.Name or e.Id)
local kn=f1(e.Name)
if#kn>=6 and not by[kn]then
by[kn]=x
end
end
end
end)
for _,nm in U({"Props","EventProps"})do
local f=RS:FindFirstChild(nm)
for _,c in U(f and f:GetChildren()or{})do
bQ[f1(c.Name)]=true
R.ID.full=true
end
end
_j(function()
for _,a in U(RS:GetDescendants())do
if a:IsA("Animation")and _r(a.Name,1,5)=="Idle_"then
i1(a.Name)
end
end
end)
R.ID.by,R.ID.n,R.ID.props=by,n,bQ
end
local function jQ(v,Gx)
if _z(v)~=_Z or#v<4 or#v>40 then
return nil
end
local k=f1(v)
local x=R.ID.by[k]
if not x or _r(x.id,1,3)=="Ev_"or(Gx and(R.ID.props[k]or R.ID.seen[k]))then
return nil
end
return x
end
R.idOf=jQ
local function ne(aP)
local m=n6(aP)
local C=eV()
local st=m and C and C.sus[m]
if st and m.Parent and not st.dead and not st.monster then
return m,st
end
end
R.kinds=_q({},{__mode="k"})
function R.Kind(m,ak)
local t=R.kinds[m]or{}
R.kinds[m]=t
t[ak]=true
end
local function qm(m,ak,au,aD,i7)
local N=aa.Novel
if not(N and R.active())then
return
end
R.Kind(m,ak)
local jp=ab.Fuse and ab.Fuse.ReaderLevel(ak)or N.LIKELY
if jp<=0 then
return
end
_j(N.Flag,N,m,ak,au,aD,jp,i7,ak)
local mk=aa.marks[m]
if mk and i7 and bB[i7]then
mk.case=i7
end
local st=eV()and eV().sus[m]
if st then
st.tok["gd:"..ak]=true
end
R.found[m]=aD
if not R.said[m]or R.said[m]~=aD then
R.said[m]=aD
if#R.log>=300 then
_u(R.log,1)
end
R.log[#R.log+1]=ak.." · "..m.Name.." · "..aD
bh:Add("game",aD.." · "..bh:Name(m))
end
end
R.said=_q({},{__mode="k"})
R.attrNormal={}
local function EW(m)
local aw={}
local function IV(aP,b7)
local ok,at=_j(aP.GetAttributes,aP)
for k,v in _f(ok and at or{})do
aw[b7.."."..k]=v
end
end
IV(m,"")
for _,c in U(m:GetChildren())do
if c:IsA(_T)or c:IsA("Humanoid")or(c:IsA(_Y)and not c:GetAttribute("Prop"))then
IV(c,c.Name)
end
end
return aw
end
function R.Attrs()
local C=eV()
if not(C and R.active())then
return
end
local bV={}
for m,st in _f(C.sus)do
if m.Parent and not st.dead and not st.monster then
local c=bV[st.car]or{}
bV[st.car]=c
R.LearnWords(m)
c[m]=EW(m)
end
end
for _,cA in _f(bV)do
local n,aV,wX=0,{},{}
for _,at in _f(cA)do
n=n+1
for k,v in _f(at)do
aV[k]=(aV[k]or 0)+1
local pk=k.."=".._d(v)
wX[pk]=(wX[pk]or 0)+1
end
end
for k,c in _f(aV)do
if c>=2 then
R.attrNormal[k]=true
end
end
if n>=3 then
for m,at in _f(cA)do
local st=C.sus[m]
for k,v in _f(at)do
local xG=_i(k,"([^%.]+)$")
local x=not v4[xG or k]and jQ(v,true)
if x and wX[k.."=".._d(v)]==1 then
qm(m,"attr",x.id,_c("The game marked it as %s (%s)",x.name or x.id,x.id),x.name or x.id)
end
if aV[k]==1 and not R.attrNormal[k]and not(xG and v4[xG])and st and st.settled then
st.tok["at:"..k]=true
if not R.said[m]then
R.said[m]="attr "..k
if#R.log>=300 then
_u(R.log,1)
end
R.log[#R.log+1]="attribute only it has · "..m.Name.." · "..k.."=".._r(_d(v),1,30)
end
end
end
end
end
end
end
R.gc={on=X.saved.gameCode~=false,runs=0,wagon=nil,list=nil,i=0,src=_q({},{__mode="k"}),hits=_q({},{__mode="k"}),seen=0,n=0}
local Di={"PlayerModule","RbxCharacterSounds","CoreGui","CorePackages","ChatScript","BubbleChat","Packages.Icon","PlayerScriptsLoader"}
local Dy={"Players.","ReplicatedStorage.","ReplicatedFirst.","StarterPlayer.","Workspace.","workspace."}
local function IC(f)
local c=R.gc.src[f]
if c~=nil then
return c
end
local hU=false
local ok,v=_j(function()
local KI=getfenv and getfenv(0)or _G
local dl=KI.debug
local di=_z(dl)==_V and dl.info or nil
if di then
return di(f,"s")
end
local FD=X.getinfo and X.getinfo(f)
return FD and(FD.source or FD.short_src)
end)
if ok and _z(v)==_Z then
hU=_o(v,"^[@=]","")
end
R.gc.src[f]=hU
return hU
end
local function zT(hU)
local ok=false
for _,p in U(Dy)do
if _r(hU,1,#p)==p then
ok=true
break
end
end
if not ok then
return false
end
for _,p in U(Di)do
if _b(hU,p,1,true)then
return false
end
end
return true
end
local zb={"Id","ID","Anomaly","AnomalyId","Type","Kind","Case","Name"}
local xO={_Y,"Passenger","Character","Rig","Target","Npc","NPC"}
local function qN(cI,x,m,i7)
local e=cI[x.id]or{x=x,ms={},how=i7}
cI[x.id]=e
e.ms[m]=true
end
local function zw(t,cI)
local k0,cK=nil,0
while cK<48 do
local ok,k,v=_j(next,t,k0)
if not ok or k==nil then
break
end
k0,cK=k,cK+1
local mk=_J(k)==_X and ne(k)
local mv=_J(v)==_X and ne(v)
if mk then
local x=jQ(v,true)
if not x and _z(v)==_V then
for _,f in U(zb)do
local I9,iv=_j(rawget,v,f)
x=I9 and jQ(iv,true)or nil
if x then
break
end
end
end
if x then
qN(cI,x,mk,_V)
end
elseif mv and _z(k)==_Z then
local x=jQ(k,true)
if x then
qN(cI,x,mv,_V)
end
elseif _z(v)==_V then
local pm
for _,f in U(xO)do
local I9,iv=_j(rawget,v,f)
pm=I9 and _J(iv)==_X and ne(iv)or nil
if pm then
break
end
end
if pm then
for _,f in U(zb)do
local I9,iv=_j(rawget,v,f)
local x=I9 and jQ(iv,true)
if x then
qN(cI,x,pm,_V)
break
end
end
end
end
end
end
local function GE(f,cI)
local hU=IC(f)
if not hU then
return
end
local yu=_i(hU,"%.Anomalies%.([%w_]+)")
local x=yu and(R.ID.by[f1(yu)]or{id=yu,name=yu})
if x and _r(x.id,1,3)=="Ev_"then
return
end
if not x and not zT(hU)then
return
end
local ok,Me=_j(X.getupvalues,f)
if not ok or _z(Me)~=_V then
return
end
R.gc.seen=R.gc.seen+1
local ms,oX={},{}
for _,v in _f(Me)do
local tv=_J(v)
if tv==_X then
local m=ne(v)
if m then
ms[m]=true
end
elseif tv==_V then
if x then
local k0,cK=nil,0
while cK<24 do
local ML,k,iv=_j(next,v,k0)
if not ML or k==nil then
break
end
k0,cK=k,cK+1
local m=(_J(iv)==_X and ne(iv))or(_J(k)==_X and ne(k))
if m then
ms[m]=true
end
end
else
zw(v,cI)
end
elseif tv==_Z and not x then
local ix=jQ(v,true)
if ix then
oX[ix.id]=ix
end
end
end
if x then
for m in _f(ms)do
qN(cI,x,m,"code")
end
else
local n,hX=0,nil
for _,ix in _f(oX)do
n,hX=n+1,ix
end
if n==1 then
for m in _f(ms)do
qN(cI,hX,m,"call")
end
end
end
end
function R.GcFinish(cI)
local C=eV()
if not C then
return
end
local iY={}
for _,e in _f(cI)do
for m in _f(e.ms)do
local st=C.sus[m]
if st then
local k=_d(e.x.id).."|".._d(st.car)
iY[k]=iY[k]or{e=e,ms={}}
iY[k].ms[#iY[k].ms+1]=m
end
end
end
for _,pc in _f(iY)do
if#pc.ms==1 then
local m,x=pc.ms[1],pc.e.x
R.gc.hits[m]=x.id
local aD=pc.e.how=="code"and _c("The game's own %s code is running on it (%s)",x.id,x.name or x.id)or _c("The game's own data lists it as %s (%s)",x.name or x.id,x.id)
qm(m,"gamecode",x.id,aD,x.name or x.id)
elseif#R.log<300 then
R.log[#R.log+1]=_c("code · %s · on %d passengers (not used)",_d(pc.e.x.id),#pc.ms)
end
end
end
function R.GcStep()
local g=R.gc
if not(g.on and X.getgc and X.getupvalues and R.active())then
g.list=nil
return
end
if g.wagon~=ab.WagonStart then
g.wagon,g.runs,g.list=ab.WagonStart,0,nil
end
local ie=_g()-(ab.WagonStart or _g())
if not g.list then
local JO=({4,12,24})[g.runs+1]
if not JO or ie<JO or aa.event~="Off"then
return
end
if R.ID.n==0 then
_j(R.BuildIds)
end
local ok,ac=_j(X.getgc)
if not ok or _z(ac)~=_V then
g.on=false
return
end
g.list,g.i,g.acc,g.runs,g.seen=ac,1,{},g.runs+1,0
g.n=#ac
return
end
local IA=_l(#g.list,g.i+2999)
for i=g.i,IA do
local f=g.list[i]
if _z(f)=="function"then
_j(GE,f,g.acc)
end
end
g.i=IA+1
if g.i>#g.list then
local cI=g.acc
g.list,g.acc=nil,nil
_j(R.GcFinish,cI)
end
end
_a(aj,aF.Heartbeat:Connect(function()
_j(R.GcStep)
end))
local function nH(de)
local C=eV()
if not C or _z(de)~=_Z or#de<3 then
return nil
end
local b6
for m,st in _f(C.sus)do
if m.Parent and not st.dead and m.Name==de then
if b6 then
return nil
end
b6=m
end
end
return b6
end
local function HR(n)
local C=eV()
if not C or _z(n)~="number"or n==0 or _k(n)<1000 then
return nil
end
local b6
for m,st in _f(C.sus)do
if m.Parent and not st.dead and m:GetAttribute("Seed")==n then
if b6 then
return nil
end
b6=m
end
end
return b6
end
local function uR(LN,cg,ms,g3)
for _,a in U(LN)do
local t=_J(a)
if t==_X then
local m=n6(a)
if m then
ms[m]=true
end
g3[#g3+1]=a.Name
elseif t=="Vector3"or t=="CFrame"then
local dN=t=="CFrame"and a.Position or a
local ag,bd,aO=nil,_A,_A
for m,st in _f(eV()and eV().sus or{})do
local h=m.Parent and not st.dead and m:FindFirstChild(_W)
if h then
local x=(h.Position-dN).Magnitude
if x<bd then
ag,bd,aO=m,x,bd
elseif x<aO then
aO=x
end
end
end
if ag and bd<2.2 and aO>bd+1.5 then
ms[ag]=true
end
elseif t=="number"then
local m=HR(a)
if m then
ms[m]=true
end
elseif t==_Z then
local m=nH(a)
if m then
ms[m]=true
end
g3[#g3+1]=a
elseif t==_V and cg<2 then
local ac={}
for k,v in _f(a)do
ac[#ac+1]=v
if _z(k)==_Z and _z(v)=="boolean"then
g3.flags=g3.flags or{}
_a(g3.flags,k.."=".._d(v))
end
if _z(k)==_Z then
g3[#g3+1]=k
end
if#ac>30 then
break
end
end
uR(ac,cg+1,ms,g3)
end
end
end
function R.OnRemote(KY,...)
if not R.on then
return
end
local az=R.remotes[KY]or{name=KY.Name,n=0,targets=_q({},{__mode="k"}),tn=0,wagon=nil}
R.remotes[KY]=az
az.n=az.n+1
local GD=_p(_g())
if az.sec~=GD then
az.sec,az.ps=GD,0
end
az.ps=az.ps+1
if az.ps>20 then
return
end
local ms,g3={},{}
_j(uR,table.pack(...),0,ms,g3)
if az.wagon~=ab.WagonStart then
az.wagon,az.tn=ab.WagonStart,0
az.targets=_q({},{__mode="k"})
end
local hX,k=nil,0
for m in _f(ms)do
hX,k=m,k+1
if not az.targets[m]then
az.targets[m]=true
az.tn=az.tn+1
end
end
if#R.log>=300 then
_u(R.log,1)
end
do
local ss={}
for i=1,_l(4,#g3)do
ss[i]=_r(_d(g3[i]),1,40)
end
R.log[#R.log+1]=_c("%s · %s passengers · %s",az.name,k,_h(ss,", "))
end
if ab.Box then
local ss,aV={},{}
for i=1,_l(5,#g3)do
ss[i]=_r(_d(g3[i]),1,30)
end
for m in _f(ms)do
aV[#aV+1]=m.Name
end
_j(ab.Box.Event,az.name.."(".._h(ss,", ")..")"..(#aV>0 and(" about "..(#aV<=3 and _h(aV,"+")or(#aV.." passengers")))or""))
end
if az.name=="Ping"and aa.Pinger and _g()-aa.Pinger.at<3 then
return
end
local ls=aa.lastShot
if k~=1 or not R.active()or(ls and ms[ls.m]and _g()-ls.t<4)then
return
end
if aa.Signals then
_j(aa.Signals.Remote,az.name,hX,g3)
end
local C,N=eV(),aa.Novel
local st=C and C.sus[hX]
if st and not _b(az.name,"^Ping")and az.name~="LuckyShot"then
st.tok["rem:"..az.name]=true
end
if az.tn>2 then
return
end
local wv
for _,t in U(g3)do
wv=wv or jQ(t,true)
end
if wv then
qm(hX,"attr",wv.id,_c("The game's '%s' named it: %s (%s)",az.name,wv.name or wv.id,wv.id),wv.name or wv.id)
return
end
local bX,w
for _,t in U(g3)do
bX=bX or t3(t)
w=w or o6(t)
end
bX=bX or t3(az.name)
w=w or o6(az.name)
if N and(bX or w)then
R.Kind(hX,"remote")
local jp=ab.Fuse and ab.Fuse.ReaderLevel("remote")or N.LIKELY
if jp>0 then
_j(N.Flag,N,hX,"remote",az.name..":".._d(bX or w),_c("The game sent '%s' about it only%s",az.name,bX and(" ("..bX..")")or""),bX and jp or _l(jp,N.LIKELY),az.name,"remote")
end
R.found[hX]=az.name
end
end
local xh=_q({},{__mode="k"})
local function ia(d)
if xh[d]then
return
end
if d:IsA("RemoteEvent")or d:IsA("UnreliableRemoteEvent")then
xh[d]=true
_j(function()
_a(aj,d.OnClientEvent:Connect(function(...)
_j(R.OnRemote,d,...)
end))
end)
elseif d:IsA("BindableEvent")and not _b(d:GetFullName(),"FTAHub",1,true)then
xh[d]=true
_j(function()
_a(aj,d.Event:Connect(function(...)
_j(R.OnRemote,d,...)
end))
end)
end
end
local function mS(bF)
_j(function()
for _,d in U(bF:GetDescendants())do
ia(d)
end
_a(aj,bF.DescendantAdded:Connect(ia))
end)
end
_j(function()
mS(game:GetService("ReplicatedStorage"))
mS(game:GetService("ReplicatedFirst"))
local lp=game:GetService("Players").LocalPlayer
for _,nm in U({"PlayerScripts","PlayerGui"})do
local f=lp:FindFirstChild(nm)
if f then
mS(f)
end
end
end)
local cI=0
_a(aj,aF.Heartbeat:Connect(function(dt)
cI=cI+dt
if cI<1.2 or not R.active()then
return
end
cI=0
_j(R.ScanCars)
_j(R.Year)
_j(R.Props)
_j(R.Mods)
if(R.ID.n==0 or not R.ID.full)and _g()-(R.ID.at or-_A)>(R.ID.n==0 and 20 or 45)then
R.ID.at=_g()
_j(R.BuildIds)
end
_j(R.Attrs)
end))
function R.Report()
local aw={}
for _,az in _f(R.remotes)do
aw[#aw+1]=_c("%s: fired %d times",az.name,az.n)
end
_t(aw)
return aw
end
return R
end)()
aa.Food=(function()
local F={s=_q({},{__mode="k"}),top=_q({},{__mode="k"}),NAME={Gingerbread="Second Helping",Sandwich="Endless Lunch"}}
local function hE(ak)
local D=ab.Fuse and ab.Fuse.D
if not D then
return{}
end
D.food=D.food or{}
D.food[ak]=D.food[ak]or{}
return D.food[ak]
end
local function dG(pm)
local IB,bo,cC=_s(pm:GetAttribute("Stage")),0,nil
for _,d in U(pm:GetDescendants())do
if d:IsA(_T)then
local n=_s(_i(d.Name,"_S(%d+)$")or"")
if n then
if d.Transparency<.5 then
cC=_e(cC or 0,n)
end
else
local ms=d:FindFirstChildWhichIsA(_3)
bo=bo+d.Size.Magnitude*(ms and ms.Scale.Magnitude or 1)
end
end
end
return _e(IB or 0,cC or 0),bo
end
local function kI(m)
for _,d in U(m:GetDescendants())do
if d:IsA(_Y)and F.NAME[d.Name]then
return d
end
end
end
local function ia(x,m)
local h9=m:FindFirstChildOfClass("Humanoid")
local an=h9 and h9:FindFirstChildOfClass("Animator")
if not an then
return
end
for _,tr in U(an:GetPlayingAnimationTracks())do
if not x.tr[tr]and tr.KeyframeReached then
x.tr[tr]=true
x.cons[#x.cons+1]=tr.KeyframeReached:Connect(function(k)
if k=="Bite"then
x.bit(x)
end
end)
end
end
end
local function DJ(x)
local ad=_g()
if ad-(x.bat or-9)>.6 then
x.bat,x.bites=ad,x.bites+1
end
end
local function h4(x)
for _,d in U(x.pm:GetDescendants())do
if d:IsA("Sound")and _b(_m(d.Name),"bite",1,true)and not x.tr[d]then
x.tr[d]=true
if d.IsPlaying then
DJ(x)
end
x.cons[#x.cons+1]=d.Played:Connect(function()
DJ(x)
end)
end
end
end
local function yX(m,x)
for _,c in U(x.cons)do
_j(function()
c:Disconnect()
end)
end
F.s[m]=nil
end
local function MD(m)
for _,ea in U({ab.Core or false,aa.Exp or false})do
local st=ea and ea.sus and ea.sus[m]
if st then
st.ateAt=st.ateAt or _g()
end
end
end
function F.Step(ac)
local ad,cS=_g(),{}
for _,m in U(ac)do
local x=F.s[m]
if m:GetAttribute(_4)~="Dead"then
if not x and(not F.top[m]or ad-F.top[m]>1.5)then
F.top[m]=ad
local pm=kI(m)
if pm then
local lv,sz=dG(pm)
x={pm=pm,staged=pm:GetAttribute("Stage")~=nil,kind=pm.Name,t0=ad,bites=0,steps=0,lv=lv,sz=sz,max=sz,at=0,bit=DJ,tr=_q({},{__mode="k"}),cons={}}
x.small=lv>0
F.s[m]=x
end
end
if x and x.pm.Parent then
_j(ia,x,m)
_j(h4,x)
local lv,sz=dG(x.pm)
if lv~=x.lv or _k(sz-x.sz)>.03*_e(x.max,.01)then
if x.steps==0 and not x.small and x.bites>0 then
local q=hE(x.kind)
_a(q,x.bites)
while#q>30 do
_u(q,1)
end
end
x.lv,x.sz,x.max,x.steps=lv,sz,_e(x.max,sz),x.steps+1
MD(m)
end
if x.small then
MD(m)
end
local cA=m.Parent
if cA then
cS[cA]=cS[cA]or{}
local k=cS[cA][x.kind]or{}
cS[cA][x.kind]=k
k[#k+1]={m=m,x=x}
end
end
end
end
for m,x in _f(F.s)do
if not m.Parent or m:GetAttribute(_4)=="Dead"or not x.pm.Parent then
yX(m,x)
end
end
for _,mh in _f(cS)do
for ak,k in _f(mh)do
F.Judge(ak,k)
end
end
end
function F.Judge(ak,k)
local N=aa.Novel
local q=hE(ak)
local aM,vY,ay=0,0,0
for _,b in U(q)do
aM=_e(aM,b)
end
for _,h in U(k)do
vY=_e(vY,h.x.max)
if h.x.steps>0 or h.x.small then
ay=ay+1
end
end
local jK=#q>=4 and _e(3,aM+2)or 4
local qZ=0
for _,b in U(q)do
qZ=qZ+(b>=2 and 1 or 0)
end
local uX=qZ<=.1*#q and(ak=="Gingerbread"or#q>=4)
local b6,jY=nil,0
for _,h in U(k)do
local x=h.x
local xG=uX and x.staged and x.bites>=2 and _g()-(x.bat or 0)>=.8
if x.steps==0 and not x.small and x.max>=vY*.97 and(xG or(x.bites>=jK and(ay>=1 or#q>=4 or x.bites>=8)))then
b6,jY=h,jY+1
end
end
for _,h in U(k)do
local f=N and N.flagged and N.flagged[h.m]
local on=jY==1 and b6==h
h.x.never=on or nil
if on then
local jp=(ay>=2 or#q>=8)and b6.x.bites>jK and N.RED or N.LIKELY
_j(N.Flag,N,h.m,"propstate","food".._m(ak),_c("Bit its %s %d times and it never gets smaller (%s)",ak=="Gingerbread"and"cookie"or _m(ak),h.x.bites,F.NAME[ak]),jp,ak,"attribute")
elseif f and f.kind=="propstate"and _b(f.sig,"/food",1,true)then
N.flagged[h.m]=nil
local mk=aa.marks[h.m]
if mk and mk.src=="prop"then
aa.marks[h.m]=nil
end
end
end
end
function F.Lunch(m)
local x=F.s[m]
return not x or(x.kind=="Sandwich"and x.steps==0 and not x.small)
end
local cI=0
_a(aj,aF.Heartbeat:Connect(function(dt)
cI=cI+(dt or 0)
if cI<.25 then
return
end
cI=0
if not cJ.lobbyNow()then
_j(F.Step,cJ:List())
end
end))
return F
end)()
aa.Float=(function()
local W={on=_q({},{__mode="k"}),at=_q({},{__mode="k"})}
local function eW(m)
for _,p in U(m:GetChildren())do
local n=p:IsA(_Y)and _m(p.Name)
if n and(_b(n,"book",1,true)or _b(n,"paper",1,true))then
local vY,v=nil,0
for _,d in U(p:GetDescendants())do
if d:IsA(_T)and d.Transparency<.9 and d.Size.Magnitude>v then
vY,v=d,d.Size.Magnitude
end
end
return p,vY
end
end
end
local function kK(f)
local cV,n=_x(0,0,0),0
for _,d in U(f.all)do
if d.Parent then
local v=d.Size.X*d.Size.Y*d.Size.Z
cV,n=cV+d.Position*v,n+v
end
end
return n>0 and cV/n or f.part.Position
end
function W.See(m,av,ez,ad,rz,xn,qc)
local f=W.at[m]
if not f then
f={t0=ad,idle=av}
W.at[m]=f
end
if f.idle~=av then
f.idle,f.g0,f.t0,f.t,f.g,f.gap0,f.loose,f.own,f.carried=av,nil,ad,nil,nil,nil,nil,nil,nil
end
if not f.part or not f.part.Parent then
f.prop,f.part=eW(m)
f.all={}
for _,d in U(f.prop and f.prop:GetDescendants()or{})do
if d:IsA(_T)and d.Transparency<.9 and d.Name~="Turning"then
f.all[#f.all+1]=d
end
end
f.g0,f.t,f.gap0,f.loose,f.own=nil,nil,nil,nil,nil
end
f.yes,f.no=0,0
for _,v in U(qc or{})do
f.yes,f.no=f.yes+(v==1 and 1 or 0),f.no+(v==2 and 1 or 0)
end
local ut,l,r=m:FindFirstChild(_W),m:FindFirstChild("LeftHand"),m:FindFirstChild("RightHand")
local gN=(_s(m:GetAttribute("GestureUntil"))or 0)>(_v.DistributedGameTime or 0)
if not f.part or not(ut and l and r)or gN or ad-f.t0<.5 then
f.t=nil
return nil
end
local k=_e(aa.Body.Scale(m)or 1,.1)
local cf=ut.CFrame
local b,L,R=cf:PointToObjectSpace(kK(f))/k,cf:PointToObjectSpace(l.Position)/k,cf:PointToObjectSpace(r.Position)/k
local g=b-(L+R)/2
if not f.g0 then
f.g0,f.b0,f.L0,f.R0=g,b,L,R
end
local et=(L-f.L0).Magnitude<.12 and(R-f.R0).Magnitude<.12
local dK=et and(g-f.g0).Magnitude>.22 and(b-f.b0).Magnitude>.2
if not dK and#ez>=3 then
local dT,iN=_A,0
for i,a in U(ez)do
dT=_l(dT,(g-a).Magnitude)
for j=i+1,#ez do
iN=_e(iN,(a-ez[j]).Magnitude)
end
end
dK=iN<.15 and dT>.3
if dK then
local dl,dr,d9=_A,_A,0
for _,a in U(rz or{})do
dl,dr,d9=_l(dl,(b-L-a[1]).Magnitude),_l(dr,(b-R-a[2]).Magnitude),d9+1
end
dK=d9>=3 and dl>.25 and dr>.25 or(d9<3 and et)
end
end
local function gX(h)
local ag=_A
for _,d in U(f.all)do
if d.Parent then
local q,z=d.CFrame:PointToObjectSpace(h.Position),d.Size/2
ag=_l(ag,_x(_e(_k(q.X)-z.X,0),_e(_k(q.Y)-z.Y,0),_e(_k(q.Z)-z.Z,0)).Magnitude/k)
end
end
return ag
end
local u7=_l(gX(l),gX(r))
f.gap0=_l(f.gap0 or u7,u7)
local z7=nil
if xn and#xn>=2 then
z7=0
for _,v in U(xn)do
z7=_e(z7,v)
end
end
f.near,f.known=u7,z7~=nil
f.loose=(u7>f.gap0+.3 or(z7 and u7>z7+.3))and(f.loose or ad)or nil
if#ez>=3 and#(rz or{})<3 and not dK and f.loose then
local dT,iN=_A,0
for i,a in U(ez)do
dT=_l(dT,(g-a).Magnitude)
for j=i+1,#ez do
iN=_e(iN,(a-ez[j]).Magnitude)
end
end
dK=iN<.15 and dT>.3
end
f.own=f.own or{}
local bq,aC,qY=f.own,0,true
local A6=kK(f)
local lv,rv=l.CFrame:PointToObjectSpace(A6)/k,r.CFrame:PointToObjectSpace(A6)/k
local gl,gr=gX(l),gX(r)
for _,o in U(bq)do
if(gl<.3 and(lv-o[5]).Magnitude<.08 and(b-L-o[1]).Magnitude>.2)or(gr<.3 and(rv-o[6]).Magnitude<.08 and(b-R-o[2]).Magnitude>.2)then
f.carried=ad
break
end
end
for _,o in U(bq)do
if ad-o[4]>1.2 then
aC=aC+1
qY=qY and(b-L-o[1]).Magnitude>.25 and(b-R-o[2]).Magnitude>.25 and((b-o[3]).Magnitude>.2 or f.loose~=nil)
end
end
dK=dK or(qY and aC>=16)
if f.carried and ad-f.carried<.5 then
dK=false
end
if not dK and(#bq==0 or ad-bq[#bq][4]>=.4)then
bq[#bq+1]={b-L,b-R,b,ad,lv,rv}
if#bq>45 then
_u(bq,1)
end
end
f.g,f.gl,f.gr=g,b-L,b-R
f.t=dK and(f.t or ad)or nil
if f.t and ad-f.t>=.7 then
W.on[m]=true
end
return W.on[m]
end
function W.Mates(m,f)
for o,q in _f(W.at)do
if o~=m and o.Parent and o.Parent==m.Parent and q.idle==f.idle and q.hold==2 and not aa.dead(o)then
return true
end
end
return false
end
function W.Watch(m,ad)
local f=W.at[m]
local ut=m:FindFirstChild(_W)
if not(f and ut and f.part and f.part.Parent)or W.on[m]then
return
end
if f.fpart~=f.part or f.fidle~=f.idle then
f.fpart,f.fidle,f.pos,f.stuck,f.fn,f.hold,f.free=f.part,f.idle,{},nil,0,nil,nil
end
local k=_e(aa.Body.Scale(m)or 1,.1)
f.fn=f.fn+1
local et,fy=false,false
for _,d in U(m:GetChildren())do
if d:IsA(_T)and d.Name~=_U then
local v=d.CFrame:PointToObjectSpace(f.part.Position)/k
if f.stuck then
fy=fy or(f.stuck[d.Name]~=nil and(v-f.stuck[d.Name]).Magnitude<.12)
else
local q=f.pos[d.Name]or{}
f.pos[d.Name]=q
q[#q+1]=v
if#q>8 then
_u(q,1)
end
local e3=0
for _,o in U(q)do
e3=_e(e3,(o-v).Magnitude)
end
et=et or e3<.06
end
end
end
local at=ut.CFrame:PointToObjectSpace(f.part.Position)/k
if not f.stuck and f.fn>=8 and et then
local fd={}
for n,q in _f(f.pos)do
local e3=0
for _,o in U(q)do
e3=_e(e3,(o-q[#q]).Magnitude)
end
fd[n]=e3<.03 and q[#q]or nil
end
if next(fd)then
f.stuck,f.home,fy=fd,at,true
end
end
local FY=f.stuck~=nil and not fy and(at-f.home).Magnitude>.2
local FA=not f.stuck and f.fn>=15 and not et
if fy then
f.hold=f.hold or 1
elseif FY or FA then
f.hold=2
end
local DC,no=f.yes or 0,f.no or 0
f.free=no==0 and not W.Mates(m,f)and(FY or(FA and DC>=2))and(f.free or ad)or nil
if f.free and ad-f.free>=(DC>=2 and .5 or .9)then
W.on[m]=true
end
end
function W.Alike(m)
local f=W.at[m]
for o,q in _f(W.at)do
if o~=m and o.Parent and o.Parent==m.Parent and f and q.near and f.near and q.idle==f.idle and not aa.dead(o)and _k(q.near-f.near)<.25 then
return true
end
end
return false
end
function W.Loose(m)
local f=W.at[m]
return W.on[m]or(f and f.loose and _g()-f.loose>=.8)or false
end
return W
end)()
aa.Ready=(function()
local R={st=_q({},{__mode="k"}),at=_q({},{__mode="k"}),acc=0}
function R.Step(dt)
R.acc=R.acc+(dt or 0)
if R.acc<.15 or not ab.Enabled then
return
end
R.acc=0
local ad,cS=_g(),{}
for _,m in U(ab.Core.passengers())do
local aC=R.st[m]
if m.Parent and R.at[m]and ad-aC.t0<6 and ad-(aC.look or 0)>.4 then
local n=#m:GetDescendants()
aC.look,aC.late=ad,aC.late or n>aC.n
aC.n=n
elseif m.Parent and not R.at[m]then
local s,n=aC,#m:GetDescendants()
if not s then
s={t0=ad,n=n,t=ad}
R.st[m]=s
elseif s.n~=n then
s.late=s.late or(n>s.n and ad-s.t0>.5)
s.n,s.t=n,ad
end
local c=cS[m.Parent]or{t=0,list={}}
cS[m.Parent]=c
c.t=_e(c.t,s.t)
c.list[#c.list+1]=m
end
end
for _,c in _f(cS)do
if ad-c.t>=.5 then
for _,m in U(c.list)do
R.at[m]=ad
end
end
end
end
function R.Came(m,aL)
local s=R.st[m]
if not(s and s.late and _J(m)==_X)then
return false
end
local aR=_i(aL,"^Is missing its ([%w_]+)$")
if aR then
return m:FindFirstChild(aR,true)~=nil or m:FindFirstChildWhichIsA(aR,true)~=nil
end
local dK=_b(aL,"Has a different face from everyone",1,true)
if not dK and not _b(aL,"Reflection shows the wrong face",1,true)and not _b(aL,"Its reflection has a different face",1,true)then
return false
end
local rf=_v.CurrentCamera and _v.CurrentCamera:FindFirstChild("Reflections")
local function ef(q)
local t,h={},q:FindFirstChild(_0)
for _,d in U(h and h:GetChildren()or{})do
if d:IsA("Decal")then
t[#t+1]=_d(d.Texture).."@"..d.Face.Name
end
end
_t(t)
return _h(t,",")
end
local bq,mF=ef(m),false
if dK then
local dF=0
for _,o in U(ab.Core.passengers())do
dF=dF+((o~=m and o.Parent==m.Parent and ef(o)==bq)and 1 or 0)
end
return dF>=2
end
for _,c in U(rf and rf:GetChildren()or{})do
if c.Name==m.Name and c:IsA(_Y)then
mF=true
if ef(c)~=bq then
return false
end
end
end
return mF
end
function R.Old(m,t0,x)
local ad=_g()
return ad-t0>x or(R.at[m]~=nil and ad-R.at[m]>.3*x)
end
_a(aj,aF.Heartbeat:Connect(function(dt)
if not cJ.lobbyNow()then
_j(R.Step,dt)
end
end))
return R
end)()
aa.Burst=(function()
local W={st=_q({},{__mode="k"}),on=_q({},{__mode="k"}),small=_q({},{__mode="k"}),acc=0}
local wa={{_0,_W,1},{_W,"LowerTorso",1},{"LeftUpperArm",_W,2},{"RightUpperArm",_W,2},{"LeftLowerArm","LeftUpperArm",2},{"RightLowerArm","RightUpperArm",2},{"LeftUpperLeg","LowerTorso",3},{"RightUpperLeg","LowerTorso",3},{"LeftLowerLeg","LeftUpperLeg",3},{"RightLowerLeg","RightUpperLeg",3}}
local Kj={Brake=true,Krampus=true,ColdSnap=true,UpsideDown=true,SixSeven=true,Birthday=true,Run=true,Red=true,Chase=true,Parasite=true,NoShoot=true}
local function fH(s)
for _,q in U(s.j)do
q.lk,q.up,q.dl,q.du=nil,nil,nil,nil
for i=#q.t,1,-1 do
q.t[i]=nil
end
end
s.b0,s.b1,s.turn,s.odd=nil,nil,0,0
end
local function nX(m,ad,gX)
local s=W.st[m]
if not s then
s={t0=ad,j={},pose=m:GetAttribute("IdleAnim")}
for i in U(wa)do
s.j[i]={t={}}
end
W.st[m]=s
end
local cP=m:GetAttribute("IdleAnim")
if cP~=s.pose then
s.pose,s.set=cP,ad
end
if not aa.Ready.Old(m,s.t0,1.5)or ad-(s.set or-99)<1 then
fH(s)
return
end
if not s.at or ad-s.atT>1 then
s.at,s.atT={},ad
for _,d in U(m:GetChildren())do
if d:IsA(_T)then
s.at[d.Name]=d
end
end
end
local at=s.at
local n,b3,ak=0,0,{}
for i,p in U(wa)do
local q,a,c=s.j[i],at[p[2]],at[p[1]]
if a and c then
local lk,up=a.CFrame:VectorToObjectSpace(c.CFrame.LookVector),a.CFrame:VectorToObjectSpace(c.CFrame.UpVector)
if q.lk then
local dl,du=lk-q.lk,up-q.up
local by=_e(dl.Magnitude,du.Magnitude)
if by>=.06 and by/gX>=1.2 then
if q.dl then
local bo=_Q((q.dl:Dot(q.dl)+q.du:Dot(q.du))*(dl:Dot(dl)+du:Dot(du)))
local lR=(q.dl:Dot(dl)+q.du:Dot(du))/_e(bo,1e-6)
if lR<.35 then
q.t[#q.t+1]=ad
s.turn,s.odd=(s.turn or 0)*.98+1,(s.odd or 0)*.98+(lR>-.9 and 1 or 0)
end
end
q.dl,q.du=dl,du
end
end
q.lk,q.up=lk,up
end
while q.t[1]and ad-q.t[1]>.95 do
_u(q.t,1)
end
if#q.t>=2 then
n,b3,ak[p[3]]=n+1,b3+#q.t,true
end
end
local gN=(_s(m:GetAttribute("GestureUntil"))or 0)>(_v.DistributedGameTime or 0)
s.n,s.all,s.wild=n,b3,(n>=5 and b3>=12 and s.odd>=.4*s.turn and ak[2]and(ak[3]or(ak[1]and not gN)))and true or false
if n>=1 and b3>(s.most and s.most[2]or 3)then
s.most={n,b3}
end
s.fit=not s.wild and n>=(gN and 4 or 3)and b3>=(gN and 11 or 8)and s.odd>=.5*s.turn
end
function W.Step(dt)
W.acc=W.acc+(dt or 0)
if W.acc<.03 or not ab.Enabled then
return
end
local gX,ad=W.acc,_g()
W.acc=0
if gX>.2 then
for _,s in _f(W.st)do
for _,q in U(s.j)do
q.lk,q.up,q.dl,q.du=nil,nil,nil,nil
end
end
end
local cv=Kj[aa.event]or ad-(aa.eventAt or-99)<1
local ac=ab.Core.passengers()
local gN,aM,aO=0,0,0
for _,m in U(ac)do
if m.Parent and not aa.dead(m)and m.Name~="Chaser"and m.Name~="Crawler"then
if cv then
if W.st[m]then
fH(W.st[m])
W.st[m].wild,W.st[m].fit,W.st[m].n,W.st[m].all=false,false,0,0
end
else
nX(m,ad,gX)
local s=W.st[m]
gN=gN+((s.n or 0)>=3 and 1 or 0)
local v=(s.n or 0)>=1 and s.all or 0
if v>aM then
aM,aO=v,aM
elseif v>aO then
aO=v
end
end
end
end
for _,m in U(cv and{}or ac)do
local s=W.st[m]
if s and(s.wild or s.fit)and(gN==1 or(s.all==aM and aM>=2*aO))and not aa.dead(m)then
s.b0,s.b1=s.b0 or ad,ad
if s.wild then
s.w0=s.w0 or ad
end
if s.w0 and ad-s.w0>=.18 and W.small[m]then
W.small[m]=nil
end
if ad-s.b0>=(s.wild and .18 or .25)and not W.on[m]then
W.on[m],W.small[m]=ad,not s.wild or nil
bh:Add("tell",bh:Name(m)..": jerks about in all directions (The Twitcher)")
end
elseif s and s.b0 and ad-s.b1>.5 then
s.b0,s.w0=nil,nil
end
end
end
function W.Other(m)
for o in _f(W.on)do
if o~=m and o.Parent and o.Parent==m.Parent then
return true
end
end
return false
end
_a(aj,aF.Heartbeat:Connect(function(dt)
if not cJ.lobbyNow()then
_j(W.Step,dt)
end
end))
return W
end)()
aa.Pen=(function()
local W={st=_q({},{__mode="k"}),acc=0}
local function hE()
local D=ab.Fuse and ab.Fuse.D
if not D then
return{c={},r={}}
end
D.pen=D.pen or{c={},r={}}
return D.pen
end
local function aM(ac,rR)
local v=rR
for _,x in U(ac)do
v=_e(v,x)
end
return v
end
local function b4(s,ad)
if ad-(s.lastClick or-99)>.07 then
s.lastClick=ad
s.c[#s.c+1]=ad
if#s.c>40 then
_u(s.c,1)
end
end
end
local function aS(s,ad,Bg)
local n=0
for _,t in U(s.c)do
n=n+(ad-t<=Bg and 1 or 0)
end
return n
end
local function dG(m,ad)
local pm=m:FindFirstChild("Pen")
if not pm or not pm.Parent then
W.st[m]=nil
return
end
local s=W.st[m]
if not s or s.pm~=pm then
if s then
s.con:Disconnect()
end
s={pm=pm,t0=ad,c={},r={},topC=0,topR=0}
W.st[m]=s
local function Ju(d,qY)
if d:IsA("Sound")and _b(d.Name,"Click",1,true)then
if qY then
b4(s,_g())
end
d.Played:Connect(function()
b4(s,_g())
end)
end
end
s.con=pm.DescendantAdded:Connect(function(d)
Ju(d,true)
end)
for _,d in U(pm:GetDescendants())do
Ju(d,false)
end
end
local Cs,d=m:FindFirstChild("RightHand"),pm:FindFirstChild("Pen_Barrel",true)or pm.PrimaryPart
if not(Cs and d)then
return
end
local gU=Cs.CFrame:ToObjectSpace(d.CFrame)
if s.rel and ad-s.at<.2 then
local _,a=(s.rel:Inverse()*gU):ToAxisAngle()
s.r[#s.r+1]={ad,_C(_k(a))}
else
s.r={}
end
s.rel,s.at=gU,ad
while s.r[1]and ad-s.r[1][1]>2.5 do
_u(s.r,1)
end
if ad-s.t0<2 then
return
end
local cV=0
for _,x in U(s.r)do
cV=cV+x[2]
end
s.spin=(s.r[1]and ad-s.r[1][1]>2)and cV/2.5 or 0
s.n=aS(s,ad,6)
s.topC,s.topR=_e(s.topC,s.n),_e(s.topR,s.spin)
end
function W.Of(m)
local s=W.st[m]
if not s or not s.n or(aa.event or"Off")~="Off"then
return 0
end
local D=hE()
local pd=aM(D.c,4)
local ay,aC=90,#D.r
for o,x in _f(W.st)do
if o~=m and o.Parent==m.Parent and x.n then
ay,aC=_e(ay,x.topR),aC+1
end
end
ay=aM(D.r,ay)
local ad=_g()
if s.spin>=2.2*ay then
s.fast=s.fast or ad
s.long=s.long or ad-s.fast>=5 or s.n>=5
else
s.fast=nil
end
if s.n>=_e(10,2*pd)then
s.hot={ad,2,"Its pen clicks far more often than a normal pen"}
elseif s.n>=_e(7,1.5*pd)and not(s.hot and s.hot[2]==2 and ad-s.hot[1]<6)then
s.hot={ad,1,"Its pen clicks more often than a normal pen"}
elseif s.spin>=2.2*ay and aC>=3 then
s.hot={ad,s.spin>=3*ay and aC>=6 and 2 or 1,"Its pen spins much faster than a normal pen"}
end
if s.hot and ad-s.hot[1]<20 then
return s.hot[2],s.hot[3]
end
return 0
end
function W.Brief(m)
local s=W.st[m]
return s~=nil and s.hot~=nil and _b(s.hot[3],"spins",1,true)~=nil and not s.long
end
function W.Rest(m)
local s=W.st[m]
return not s or(s.spin or 0)<25
end
function W.Learn(m)
local s=W.st[m]
if s and s.n and not s.taught and _g()-s.t0>8 then
s.taught=true
local D=hE()
for _,q in U({{D.c,s.topC},{D.r,_p(s.topR)}})do
_a(q[1],q[2])
if#q[1]>25 then
_u(q[1],1)
end
end
end
end
function W.Step(dt)
W.acc=W.acc+(dt or 0)
if W.acc<.05 or not ab.Enabled then
return
end
W.acc=0
for _,m in U(ab.Core.passengers())do
if m.Parent and not aa.dead(m)then
dG(m,_g())
end
end
end
_a(aj,aF.Heartbeat:Connect(function(dt)
if not cJ.lobbyNow()then
_j(W.Step,dt)
end
end))
return W
end)()
aa.Copy=(function()
local W={st=_q({},{__mode="k"}),on=_q({},{__mode="k"}),src={},acc=0,turns=0,k=0,tm={}}
local Dw=100
local function sC(q,v)
local k,tm=W.k,W.tm
local d=q.last and((v-q.last+180)%360)-180 or 0
q.last,q.y=v,(q.y or 0)+d
q.v[k],q.v[k-Dw]=q.y,nil
q.a=q.a or{k,q.y}
if not q.way then
if _k(q.y-q.a[2])>=18 then
q.way,q.e=q.y>q.a[2]and 1 or-1,{k,q.y}
elseif k-q.a[1]>5 then
q.a={k-4,q.v[k-4]or q.y}
end
return
end
if(q.y-q.e[2])*q.way>.5 then
q.e={k,q.y}
elseif(q.e[2]-q.y)*q.way>=8 or k-q.e[1]>3 then
local by=q.e[2]-q.a[2]
if _k(by)>=18*_e(1,tm[q.e[1]]-(tm[q.a[1]]or 0))then
q.todo[#q.todo+1]={q.a[1],q.e[1],by}
W.turns=W.turns+(q==W.src.cam and 1 or 0)
end
q.a,q.way,q.e=q.e,nil,nil
end
end
local function yz(q,s,t,q8)
local n,sx,sy=0,0,0
local a,b=t[1]-5,t[2]+6
for i=a,b do
local x,y=q.v[i],s.v[i+q8]
if not(x and y)then
return nil
end
n,sx,sy=n+1,sx+x,sy+y
end
local xx,yy,xy=0,0,0
for i=a,b do
local x,y=q.v[i]-sx/n,s.v[i+q8]-sy/n
xx,yy,xy=xx+x*x,yy+y*y,xy+x*y
end
return xy/_Q(_e(xx*yy,1e-6)),xy/_e(xx,1e-6)
end
local function rU(c,jK)
local aM,b3=0,0
for _,t in U(c)do
jK=(t.stray and not t.full)and _e(jK,5)or jK
end
for q8=0,6 do
for _,mW in U({1,-1})do
local cq,n,l,r,lo,hi=0,0,0,0,_A,0
for _,t in U(c)do
local z=t[q8]
if z[1]*mW>=.93 and _k(z[2]*t.by)>=t.need then
cq,n=cq+1,n+1
l,r=l+(t.by>0 and 1 or 0),r+(t.by<0 and 1 or 0)
lo,hi=_l(lo,_k(z[2])),_e(hi,_k(z[2]))
elseif not t.full and cq>0 then
n=n+1
end
end
if cq>aM then
aM,b3=cq,n
end
if cq>=jK and cq>=.75*n and l>=1 and r>=1 and hi<=(q8<2 and 2.5 or 1.6)*lo and(q8<2 or(cq>=4 and cq>=.85*n))then
return cq,n,true
end
end
end
return aM,b3,false
end
local function JP(s)
local d={}
for i=1,#s.d do
d[i]=s.d[i]
end
_t(d)
return d[_N(#d/2)]or 0
end
local function lF(q,au,t)
for m,s in _f(W.st)do
if m.Parent and not(s.busy and s.busy>t[1]-5)and s.v[t[1]-5]then
local ar,ok={by=t[3],need=_e(7,3*JP(s))},true
local aM,lo,hi=0,_A,-_A
for q8=0,6 do
local r,by=yz(q,s,t,q8)
ok=ok and r~=nil
ar[q8]={r or 0,by or 0}
aM=_e(aM,_k(r or 0))
end
if ok then
local y0,y1=s.v[t[1]],s.v[t[2]+6]
for i=t[1]-5,t[2]+12 do
lo,hi=_l(lo,s.v[i]or lo),_e(hi,s.v[i]or hi)
end
ar.stray=aM<.93 and hi-lo>=_e(12,ar.need)
ar.full=_k(y0)>40 and _k(y1-y0)<5
s.by[au]=s.by[au]or{}
local c=s.by[au]
c[#c+1]=ar
if#c>14 then
_u(c,1)
end
local k,n,DC=rU(c,q.me and 3 or 4)
if au=="cam"then
s.k,s.n=k,n
end
if DC and W.on[m]and t[1]>W.on[m].at then
W.on[m].again=true
end
if DC and not W.on[m]then
W.on[m]={me=q.me,k=k,at=W.k}
W.on[m].key=au
bh:Add("tell",_c("%s: its head answered %d of %d turns of %s (Copycat)",bh:Name(m),k,n,q.me and"yours"or"a teammate"))
elseif W.on[m]and W.on[m].key==au and not DC and n>=5 and k<.65*n then
W.on[m]=nil
end
end
end
end
end
local function tI(s,q,W0)
local k,a=W.k,W.k-W0+1
if not q.v[a-9]or(s.busy and s.busy>a-5)then
return 0,0
end
local aM,fm=-_A,_A
for i=a,k do
local y=s.v[i]
if not y then
return 0,0
end
aM,fm=_e(aM,y),_l(fm,y)
end
if aM-fm<9 then
return 0,0
end
local ag,eI=0,0
for q8=0,9 do
for sg=1,-1,-2 do
local uu,vv,uv,lR,cV,cq,l,r=0,0,0,0,0,0,0,0
local function yX()
if cV>=6 then
cq,l,r=cq+1,l+(lR>0 and 1 or 0),r+(lR<0 and 1 or 0)
end
end
for i=a+1,k do
local u,y=sg*(q.v[i-q8]-q.v[i-q8-1]),s.v[i]
local v=y-s.v[i-1]
if _k(v)<1 and((aM>30 and y>=aM-3 and u>0)or(fm<-30 and y<=fm+3 and u<0))then
u=0
end
uu,vv,uv=uu+u*u,vv+v*v,uv+u*v
local w=u>1.5 and 1 or(u<-1.5 and-1 or 0)
if w~=0 and w~=lR then
yX()
lR,cV=w,0
end
cV=cV+v*lR
end
yX()
if uv>0 and uu>=60 and vv>=40 then
local c=uv/_Q(uu*vv)
if c>ag then
ag,eI=c,(l>0 and r>0)and cq or _l(cq,1)
end
end
end
end
return ag,eI
end
local function Lu()
local q=W.src.cam
if not q or W.k%3~=0 then
return
end
local up,EK=0,0
for i=W.k-54,W.k do
local d=q.v[i]and q.v[i-1]and q.v[i]-q.v[i-1]or 0
up,EK=up+_e(d,0),EK-_l(d,0)
end
if up<8 or EK<8 then
return
end
for _,s in _f(W.st)do
local r1,h1=tI(s,q,35)
local r2,h2=tI(s,q,55)
local r3,h3=tI(s,q,80)
s.fit=_e(r1,r2)
s.redN=(h2>=2 and((r1>=.96 and h1>=2)or r2>=.9 or(r3>=.85 and h3>=2)or(r2>=.85 and h2>=3)))and(s.redN or 0)+1 or 0
s.yes=(r1>=.94 and h1>=2)or(r2>=.85 and h2>=2)
s.no=(up>40 and EK>40 and s.fit<.3)and(s.no or 0)+1 or 0
local f=W.on[_]
if f and not f.again and W.k-f.at>=20 then
local r,h=tI(s,q,_l(80,W.k-f.at))
f.again=r>=.85 and h>=1
end
end
for m,s in _f(W.st)do
local f=W.on[m]
if s.yes then
local eX=true
for o,x in _f(W.st)do
eX=eX and(o==m or(x.fit or 0)<.6 or o.Parent~=m.Parent)
end
if eX then
if not f then
f={me=true,k=2,key="flow",at=W.k}
W.on[m]=f
bh:Add("tell",_c("%s: its head moves together with yours (Copycat)",bh:Name(m)))
end
f.sure=f.sure or s.redN>=2
end
elseif f and f.key=="flow"and(s.no or 0)>=10 then
W.on[m]=nil
end
end
end
local function D0()
local aC={}
local bj=_v.CurrentCamera
local function b4(au,v,me)
if v then
local q=W.src[au]or{v={},todo={},me=me}
W.src[au],aC[au]=q,true
sC(q,_k(v.Y)<.9 and _C(_M(v.X,v.Z))or q.last or 0)
end
end
b4("cam",bj and bj.CFrame.LookVector,true)
for i,p in U(cm:GetPlayers())do
local hd=i<=8 and p.Character and p.Character:FindFirstChild(_0)
b4(p,hd and hd.CFrame.LookVector,p==af)
end
for au in _f(W.src)do
if not aC[au]then
W.src[au]=nil
end
end
end
function W.Step(dt)
W.acc=W.acc+(dt or 0)
if W.acc<.1 or not ab.Enabled then
return
end
W.acc=0
local ad=_g()
if ab.WagonStart~=W.wagon then
W.wagon,W.turns=ab.WagonStart,0
end
W.k=W.k+1
W.tm[W.k],W.tm[W.k-Dw]=ad,nil
D0()
for _,m in U(ab.Core.passengers())do
local hd,ut=m:FindFirstChild(_0),m:FindFirstChild(_W)
if hd and ut and m.Parent and not aa.dead(m)then
local s=W.st[m]
if not s then
s={v={},by={},d={}}
W.st[m]=s
end
if(_s(m:GetAttribute("GestureUntil"))or 0)>(_v.DistributedGameTime or 0)then
s.busy=W.k
end
local l=ut.CFrame:VectorToObjectSpace(hd.CFrame.LookVector)
s.v[W.k],s.v[W.k-Dw]=_k(l.Y)<.9 and _C(_M(-l.X,-l.Z))or nil,nil
if W.k%5==0 and s.v[W.k]and s.v[W.k-5]then
s.d[#s.d+1]=_k(s.v[W.k]-s.v[W.k-5])
if#s.d>40 then
_u(s.d,1)
end
end
else
W.st[m]=nil
end
end
_j(Lu)
for au,q in _f(W.src)do
while q.todo[1]and W.k>=q.todo[1][2]+13 do
lF(q,au,_u(q.todo,1))
end
end
end
function W.Fit(m)
return W.st[m]and W.st[m].fit or 0
end
function W.Note(m)
local s=W.st[m]
return s and _c("answered %d of %d turns",s.k or 0,s.n or 0)or nil
end
_a(aj,aF.Heartbeat:Connect(function(dt)
if not cJ.lobbyNow()then
_j(W.Step,dt)
end
end))
return W
end)()
aa.Blueprint=(function()
local hB=game:GetService("HttpService")
local B={On=X.saved.bpOn~=false,sus=_q({},{__mode="k"}),t={a=0,b=0,c=0},file="FindTheAnomalyHub/blueprint.json",
kfs={},stats={kfsOk=0,kfsFail=0,notes=0},last=nil,sess={ok={},bad={}}}
local bf=B.sus
local function cF()
return{v=2,wagons=0,kind={},ki={},norm={},dyn={},rel={},attach={},idleProp={},idleN={},idleAnim={},speed={},snd={},val={},tab={},animOK={}}
end
local D=cF()
_j(function()
if X.isfile and X.isfile(B.file)then
local t=hB:JSONDecode(X.readfile(B.file))
if _z(t)==_V and(t.v==1 or t.v==2)then
for k,v in _f(t)do
if _z(D[k])==_z(v)and k~="v"and not(t.v==1 and k=="kind")then
D[k]=v
end
end
if t.v==1 then
for f,K in _f(_z(t.kind)==_V and t.kind or{})do
D.kind[f..":2"]={r=(_s(K.r)or 0)*.5,w=_s(K.w)or 0}
end
end
end
end
end)
B.D=D
local pG=-99
function B.Save(ml)
if not X.writefile or(not ml and _g()-pG<20)then
return
end
pG=_g()
_j(function()
if X.makefolder and X.isfolder and not X.isfolder(_1)then
X.makefolder(_1)
end
X.writefile(B.file,hB:JSONEncode(D))
end)
end
local function RS()
return aa.RS or game:GetService("ReplicatedStorage")
end
local wp={HeadTurn="Owl Neck",CeilingBend="Look Up",SleepDrop="Dead Asleep",HeadFollow="Sudden Stare",Twitch="The Twitcher",Stutter="Lag",LongNeck="The Stretcher",NeckJut="Neck Out",
ArmBend="Backhand",BackKnees="Wrong Knees",WristSpin="Loose Wrist",Folded="Folded Man",LegSwap="Leg Swap",TallHead="Tall Order",BalloonHead="Balloon Head",LongArm="Long Reach",
LongLimbs="Uneven",HandsStretch="Long Grief",Pale="Cold Skin",Translucent="See-Through",FaceSlide="Wandering Face",ThirdArm="Extra Hand",BagHand="Carry-On",BreathingBag="Breathing Luggage",
GlowEyes="Night Eyes",DarkVisible="Afterglow",SoulLeak="Out of Body",StandDark="Night Stand",Hover="Levitator",Teleport="Seat Thief",Watcher="The Watcher",Backwards="Wrong Way Round",
NoWatch="Phantom Watch",FloatBook="Weightless Read",NoShrink="Endless Lunch",EndlessSip="Bottomless Cup",UpsideCall="Wrong Way Up",BackwardPhone="Wrong Screen",UpsideCoffee="Upside Cup",
UpsidePaper="Topsy-Turvy",ReversedPen="Wrong End",NameNotebook="Familiar Handwriting",LiveFeed="Live Feed",PhoneFace="Caller ID",NoReflection="No Reflection",BackFace="Back of the Head",
ReflectionLook="Watching Glass",UprightReflection="Straight Reflection",ReflectionFace="Glass Face",ArmsThrough="Through and Through",DeepBag="Bottomless Bag"}
aa.IdName=wp
local ou={}
local function BR(id)
local R=aa.Reader
return id and(ou[id]or(R and R.fp and R.fp.names[id])or wp[id]or _i(aa.Result and aa.Result.TIPS or"","%f[%w_]"..id.."|([^|]+)|"))or nil
end
local function eP(ax,id)
local n=BR(id)
return n and(ax.." ("..n..")")or ax
end
B.nameOf=BR
local function EX(v)
if _z(v)=="number"then
return _c("%d",_p(v))
end
return _z(v)==_Z and _i(v,"(%d%d%d%d%d+)")or nil
end
local function Cw(v)
local R,a=aa.Reader,EX(v)
return a and R and R.fp and R.fp.ids[a]or nil
end
local function vt(v)
local t=_J(v)
if t~=_V then
return t
end
if rawget(v,"__v3")then
return"Vector3"
elseif rawget(v,"__cf")then
return"CFrame"
elseif rawget(v,"_props")then
return _X
elseif v.EnumType~=nil then
return"EnumItem"
elseif v.R~=nil and v.G~=nil and v.B~=nil then
return"Color3"
end
return _V
end
local function oD(cf)
local _,_,_,a,b,c,d,e,f,g,h,i=cf:GetComponents()
local tr=a+e+i
local x,y,z,w
if tr>0 then
local s=_Q(tr+1)*2
w,x,y,z=s/4,(h-f)/s,(c-g)/s,(d-b)/s
elseif a>e and a>i then
local s=_Q(1+a-e-i)*2
w,x,y,z=(h-f)/s,s/4,(b+d)/s,(c+g)/s
elseif e>i then
local s=_Q(1+e-a-i)*2
w,x,y,z=(c-g)/s,(b+d)/s,s/4,(f+h)/s
else
local s=_Q(1+i-a-e)*2
w,x,y,z=(d-b)/s,(c+g)/s,(f+h)/s,s/4
end
if w<0 then
x,y,z,w=-x,-y,-z,-w
end
return{x,y,z,w}
end
local function mY(p,q)
local d=_k(p[1]*q[1]+p[2]*q[2]+p[3]*q[3]+p[4]*q[4])
return _C(2*math.acos(_l(1,d)))
end
local function IY(a,b)
return{a[4]*b[1]+a[1]*b[4]+a[2]*b[3]-a[3]*b[2],a[4]*b[2]-a[1]*b[3]+a[2]*b[4]+a[3]*b[1],a[4]*b[3]+a[1]*b[2]-a[2]*b[1]+a[3]*b[4],a[4]*b[4]-a[1]*b[1]-a[2]*b[2]-a[3]*b[3]}
end
local function IW(q,v)
local r=IY(IY(q,{v[1],v[2],v[3],0}),{-q[1],-q[2],-q[3],q[4]})
return{r[1],r[2],r[3]}
end
local function Bv(q)
local m=_Q(q[1]*q[1]+q[2]*q[2]+q[3]*q[3]+q[4]*q[4])
if m<1e-9 then
return{0,0,0,1}
end
return{q[1]/m,q[2]/m,q[3]/m,q[4]/m}
end
local function IG(p,q,t)
local d,sg=p[1]*q[1]+p[2]*q[2]+p[3]*q[3]+p[4]*q[4],1
if d<0 then
d,sg=-d,-1
end
if d>.9995 then
return Bv({p[1]+(sg*q[1]-p[1])*t,p[2]+(sg*q[2]-p[2])*t,p[3]+(sg*q[3]-p[3])*t,p[4]+(sg*q[4]-p[4])*t})
end
local th=math.acos(d)
local sn=math.sin(th)
local ka,kb=math.sin((1-t)*th)/sn,sg*math.sin(t*th)/sn
return{ka*p[1]+kb*q[1],ka*p[2]+kb*q[2],ka*p[3]+kb*q[3],ka*p[4]+kb*q[4]}
end
B.quat,B.qang=oD,mY
local function bM(v)
local t=vt(v)
if t=="number"then
return _c("%.2f",v)
elseif t=="Vector3"then
return _c("%.2f,%.2f,%.2f",v.X,v.Y,v.Z)
elseif t=="Color3"then
return _c("%d,%d,%d",_p(v.R*255+.5),_p(v.G*255+.5),_p(v.B*255+.5))
elseif t=="EnumItem"then
return _d(v.Name)
elseif t=="CFrame"then
local p,q=v.Position,oD(v)
return _c("%.2f,%.2f,%.2f/%.1f,%.1f,%.1f",p.X,p.Y,p.Z,q[1],q[2],q[3])
elseif t==_Z then
return EX(v)or v
end
return _d(v)
end
local function qs(a,b)
local t=vt(a)
if t~=vt(b)then
return 1
end
if t=="number"then
local d=_k(a-b)
return d>.04 and d or 0
elseif t=="Vector3"then
local d=(a-b).Magnitude/_e(a.Magnitude,b.Magnitude,.05)
return d>.03 and d or 0
elseif t=="Color3"then
local d=_k(a.R-b.R)+_k(a.G-b.G)+_k(a.B-b.B)
return d>.09 and d or 0
elseif t=="CFrame"then
local dp,da=(a.Position-b.Position).Magnitude,mY(oD(a),oD(b))
return(dp>.05 or da>4)and _e(dp,da/90)or 0
elseif t==_Z then
return(EX(a)or a)~=(EX(b)or b)and 1 or 0
elseif t=="EnumItem"then
return a.Name~=b.Name and 1 or 0
end
return a~=b and 1 or 0
end
B.differ=qs
local function en(v)
if v==nil then
return nil
end
local ok,n=_j(function()
return v.Name
end)
return ok and n or _d(v)
end
local Ay,xX,C9={},{},-99
local function xE()
_j(function()
for _,a in U(RS():GetDescendants())do
if a:IsA("Animation")then
local id=EX(a.AnimationId)
if id then
Ay[id]=Ay[id]or a.Name
xX[a.Name]=xX[a.Name]or id
end
end
end
end)
end
local xM={Humanoid=true,Animator=true,Highlight=true,BillboardGui=true,SelectionBox=true,BoxHandleAdornment=true,SurfaceAppearance=true,Script=true,LocalScript=true,
ModuleScript=true,Sound=true,Attachment=true,Animation=true,ProximityPrompt=true,ClickDetector=true}
local wf={Weld=true,WeldConstraint=true,Motor6D=true,ManualWeld=true,Snap=true}
local function aE(bF,e6)
local aw,bQ={},{}
local function az(aP,bD)
for _,c in U(aP:GetChildren())do
local xA=c.ClassName
if xM[xA]or _b(c.Name,"FTAHub",1,true)then
bQ.skipped=(bQ.skipped or 0)+1
elseif aP==bF and not e6 and(c:IsA(_Y)or c:IsA("Accessory")or c:IsA("Tool")or c:IsA("Folder"))then
bQ[#bQ+1]=c
elseif not(e6 and wf[xA])then
local p=bD==""and c.Name or(bD.."/"..c.Name)
if aw[p]then
p=p.."#"..xA
end
aw[p]=c
az(c,p)
end
end
end
az(bF,"")
return aw,bQ
end
local function iW(d)
local o={}
if d:IsA(_T)then
o.Size,o.Transparency,o.Color,o.Material=d.Size,d.Transparency,d.Color,d.Material
if d:IsA("MeshPart")then
o.MeshId,o.TextureID=d.MeshId,d.TextureID
end
elseif d:IsA(_3)then
o.Scale,o.MeshId,o.TextureId=d.Scale,d.MeshId,d.TextureId
elseif d:IsA("Decal")then
o.Texture,o.Face,o.Transparency=d.Texture,d.Face,d.Transparency
elseif d:IsA("Motor6D")then
o.C0,o.C1=d.C0,d.C1
elseif d:IsA("Light")then
o.Enabled=d.Enabled
elseif d:IsA(_2)or d:IsA("Fire")or d:IsA("Smoke")or d:IsA("Sparkles")or d:IsA("Beam")or d:IsA("Trail")or d:IsA("SurfaceGui")then
o.Enabled=d.Enabled
elseif d:IsA("TextLabel")or d:IsA("TextBox")or d:IsA("TextButton")then
o.Text=d.Text
elseif d:IsA("ImageLabel")or d:IsA("ImageButton")then
o.Image=d.Image
end
return o
end
local function uF(aX,e6)
local fO=aE(aX,e6)
local t={s={},n=0}
for p,d in _f(fO)do
local ok,pr=_j(iW,d)
t.s[p]={cls=d.ClassName,props=ok and pr or{}}
t.n=t.n+1
end
return t
end
local sf,xN,Ff=nil,{},-99
local function EH()
local r=RS()
local a=r and r:FindFirstChild("Assets")
local p=a and a:FindFirstChild("Passenger")
if p and p:IsA(_Y)then
sf=uF(p,false)
B.tplN,B.tplFrom=sf.n,"game"
end
end
local function r6(ac)
local ek,cO,n={},{},#ac
for _,t in U(ac)do
for bD,x in _f(t.s)do
local c=ek[bD]or{n=0,cls=x.cls}
ek[bD]=c
c.n=c.n+1
for k,v in _f(x.props)do
local vk=bD.."|"..k
local e=cO[vk]or{}
cO[vk]=e
local sg=bM(v)
e[sg]=e[sg]or{n=0,v=v}
e[sg].n=e[sg].n+1
end
end
end
local aw={s={},n=0}
for bD,c in _f(ek)do
local pr={}
for vk,e in _f(cO)do
local MK,k=_i(vk,"^(.*)|(%w+)$")
if MK==bD then
for _,x in _f(e)do
if x.n>=.6*c.n and x.n>=3 then
pr[k]=x.v
end
end
end
end
if c.n>=2 then
aw.s[bD]={cls=c.cls,props=pr,opt=c.n<.8*n}
aw.n=aw.n+1
end
end
return aw
end
local function Ca(ac,ad)
if#ac<4 or ad-(B.madeAt or-99)<15 then
return
end
B.madeAt=ad
local nM,bQ={},{}
for _,s in U(ac)do
nM[#nM+1]=uF(s.m,false)
for _,c in U(s.m:GetChildren())do
if c:IsA(_Y)and not _b(c.Name,"FTAHub",1,true)then
bQ[c.Name]=bQ[c.Name]or{}
_a(bQ[c.Name],uF(c,true))
end
end
end
if not sf or B.tplFrom=="passengers"then
sf=r6(nM)
B.tplN,B.tplFrom=sf.n,"passengers"
end
for nm,l in _f(bQ)do
if not xN[nm]and#l>=4 and not aa.Food.NAME[nm]then
xN[nm]=r6(l)
B.ownProps=(B.ownProps or 0)+1
end
end
end
local function yk(ah)
local t=xN[ah]
if t~=nil then
return t or nil
end
xN[ah]=false
for _,f in U({"Props","EventProps"})do
local r=RS()
local a6=r and r:FindFirstChild(f)
local m=a6 and a6:FindFirstChild(ah)
if m then
xN[ah]=uF(m,true)
break
end
end
return xN[ah]or nil
end
local Na={["P:Sandwich"]=true,["P:Gingerbread"]=true,["P:Cocoa"]=true,["P:Notebook/Ink"]=true,["P:Newspaper"]="|Text",["P:Ticket"]="|Text"}
local function rB(au)
for BD,v in _f(Na)do
if _r(au,1,#BD)==BD and(v==true or _b(au,v,1,true))then
return true
end
end
return false
end
local function LG(a,es,ed)
if es=="Constant"then
return 0
end
if es~="Cubic"and es~="CubicV2"then
return a
end
local rb=ed
if es=="Cubic"then
rb=(ed=="In"and"Out")or(ed=="Out"and"In")or ed
end
if rb=="In"then
return a*a*a
elseif rb=="Out"then
local b=1-a
return 1-b*b*b
end
return a<.5 and 4*a*a*a or 1-((-2*a+2)^3)/2
end
local function vW(Bc)
local eO,cE={},0
for _,kf in U(Bc:GetChildren())do
if kf:IsA("Keyframe")then
local t=kf.Time or 0
cE=_e(cE,t)
for _,p in U(kf:GetDescendants())do
if p:IsA("Pose")and(p.Weight==nil or p.Weight>0)and p.CFrame then
local tr=eO[p.Name]or{}
eO[p.Name]=tr
tr[#tr+1]={t=t,q=oD(p.CFrame),p=p.CFrame.Position,es=en(p.EasingStyle),ed=en(p.EasingDirection)}
end
end
end
end
for _,tr in _f(eO)do
_t(tr,function(a,b)
return a.t<b.t
end)
end
return{tr=eO,len=cE}
end
B.buildKfs=vW
local function BF(tr,t)
local n=#tr
if n==0 then
return nil
end
if n==1 or t<=tr[1].t then
return tr[1].q,tr[1].p
end
if t>=tr[n].t then
return tr[n].q,tr[n].p
end
local lo,hi=1,n
while hi-lo>1 do
local hZ=_p((lo+hi)/2)
if tr[hZ].t<=t then
lo=hZ
else
hi=hZ
end
end
local a,b=tr[lo],tr[hi]
local al=LG((t-a.t)/_e(b.t-a.t,1e-4),a.es,a.ed)
return IG(a.q,b.q,al),a.p+(b.p-a.p)*al
end
B.poseAt=BF
local function Hi(id)
local st=B.kfs[id]
if _z(st)==_V then
return st
end
if st~=nil or B.kfsBusy or B.stats.kfsFail>=8 then
return nil
end
B.kfs[id],B.kfsBusy="loading",true
_L(function()
local Bc
_j(function()
Bc=game:GetService("KeyframeSequenceProvider"):GetKeyframeSequenceAsync("rbxassetid://"..id)
end)
if not(Bc and Bc.IsA and Bc:IsA("KeyframeSequence"))then
_j(function()
local o=game:GetObjects("rbxassetid://"..id)
Bc=o and o[1]
end)
end
local ok,mw=false,nil
if Bc and Bc.IsA and Bc:IsA("KeyframeSequence")then
ok,mw=_j(vW,Bc)
end
if ok and _z(mw)==_V and next(mw.tr)then
B.kfs[id]=mw
B.stats.kfsOk=B.stats.kfsOk+1
else
B.kfs[id]="fail"
B.stats.kfsFail=B.stats.kfsFail+1
end
B.kfsBusy=false
end)
return nil
end
local function Ip(nQ,fa)
local k=nQ.."|"..fa
local v=D.val[k]
local ok=(v and v.ok or 0)+(B.sess.ok[k]and B.sess.ok[k].n or 0)
local gj=v and v.bad or 0
if gj>=3 and ok<=gj then
return-1
end
local sb=B.sess.bad[k]
if sb and sb.n>=2 and ok<=sb.n then
return-1
end
return ok
end
local function iC()
if B.trustN and _g()-(B.trustAt or 0)<5 then
return B.trustN>=6
end
local n,aC=0,{}
for k,v in _f(D.val)do
if(v.ok or 0)>=2 and(v.bad or 0)<(v.ok or 0)then
n,aC[k]=n+1,true
end
end
for k,v in _f(B.sess.ok)do
if not aC[k]and v.n+((D.val[k]or{}).ok or 0)>=2 then
n=n+1
end
end
B.trustN,B.trustAt=n,_g()
return n>=6
end
local function zk(nQ,fa,tp)
local t=D.tab[nQ]
local j=t and t[fa]
local b=j and j["b".._p(tp/.4)]
if not b or b[5]<3 then
return nil
end
return Bv({b[1],b[2],b[3],b[4]}),_e(25,(b[6]or 0)+12),b[5]
end
local H9=_q({},{__mode="k"})
B.LIVE=H9
local function w9(s,nQ,fa,tp,tq,ad)
if not s.car then
return nil
end
local cA=H9[s.car]or{}
H9[s.car]=cA
local k=nQ.."|"..fa.."|".._p(tp/.4)
local b=cA[k]or{list={},own={},mem={},cnt=0}
cA[k]=b
local bq=b.own[s.m]
if not bq then
bq={q=tq,t=ad,m=s.m}
b.own[s.m]=bq
b.list[#b.list+1]=bq
b.cnt=0
for _,x in U(b.list)do
local hE,c={},0
for _,y in U(b.list)do
if mY(x.q,y.q)<18 then
hE[y.m],c=true,c+1
end
end
if c>b.cnt then
b.best,b.mem,b.cnt=x.q,hE,c
end
end
end
local ay=b.cnt-(b.mem[s.m]and 1 or 0)
if ay>=2 and ay>=.6*(#b.list-1)then
return b.best,30,2
end
if ad-bq.t>1 then
return bq.q,35,mY(tq,bq.q)>45 and 2 or 1
end
return nil
end
local function iu(aR,bj)
if not(aR and bj)then
return false
end
local ok,uD=_j(function()
local _,on=bj:WorldToViewportPoint(aR.Position)
return on and(aR.Position-bj.CFrame.Position).Magnitude<90
end)
return ok and uD or false
end
local function hv()
return aa.darkEvent and aa.darkEvent()or false
end
local function cw()
return(aa.event=="Off"and _g()-(aa.eventAt or-99)>3)or hv()
end
local v5={Pole=true,WindowLean=true}
local Ib={HeadTurnL="HeadTurn",HeadTurnR="HeadTurn",LongNeck="LongNeck",ArmBend="ArmBend",Folded="Folded"}
local DB={LeanL=true,LeanR=true,FaintL=true,FaintR=true}
local gx={Head=_0,UpperTorso="Upper body",LowerTorso="Whole body",RightUpperArm="Right arm",LeftUpperArm="Left arm",RightLowerArm="Right elbow",LeftLowerArm="Left elbow",
RightHand="Right wrist",LeftHand="Left wrist",RightUpperLeg="Right leg",LeftUpperLeg="Left leg",RightLowerLeg="Right knee",LeftLowerLeg="Left knee"}
local function jJ(s,e)
local WR=ab.WagonRec
if not(WR and WR.on and WR.Note)or B.stats.notes>=14 then
return
end
B.stats.notes=B.stats.notes+1
_j(WR.Note,_c("blueprint: %s: %s [%s]",_d(s.m.Name),e.label,e.lvl>=3 and"certain"or(e.lvl==2 and"strong"or"weak")))
end
local function ev(s,ak,jp,aD,id,En)
if not aa.Rules.Clue(s,ak,aD,id)then
return
end
local e=s.ev[ak]
local ad=_g()
if not e then
e={n=0,t0=ad,lvl=0}
s.ev[ak]=e
end
local up=jp>e.lvl or(jp==e.lvl and id and not e.id)
e.lvl,e.label,e.id,e.mag,e.t,e.n=_e(e.lvl,jp),up and aD or(e.label or aD),up and id or(e.id or id),_e(e.mag or 0,En or 0),ad,e.n+1
if up and e.lvl>=2 then
aa.Wake(0)
jJ(s,e)
end
return e
end
B.ev,B.lab=ev,eP
function B.Gone(k)
if _r(k,1,4)~="chg:"or _r(k,1,6)=="chg:P:"or not _b(k,"|Transparency",1,true)then
return false
end
return _b(k,"Hand",1,true)~=nil or _b(k,"Arm",1,true)~=nil or _b(k,"Leg",1,true)~=nil or _b(k,"Suit",1,true)~=nil
end
local Dv={Head=true,LeftUpperArm=true,RightUpperArm=true,LeftLowerArm=true,RightLowerArm=true,LeftHand=true,RightHand=true}
function B.Leave(k,e,av)
local kd,ah=_i(k,"^(%a+):(%a+)$")
if not((kd=="pose"or kd=="subtle")and Dv[ah])or e.id=="WristSpin"or e.id=="ArmsThrough"then
return false
end
local K=D.ki[(kd=="pose"and k or kd).."|".._d(av)]
return not(K and K.r>=2 and K.r>=2*K.w)
end
function B.Usual(c)
c=c or 0
if c<1 then
return false
end
local n=0
for _,k in _f(D.idleN)do
n=n+k
end
return c>=2 or n<60
end
local function nT(m,ad)
local s=bf[m]
if s then
return s
end
s={m=m,t0=ad,ev={},car=m.Parent,jo={},js={},jv={},chg={},cur={},base={},cons={},blips={},pv={},samp={},snd={},wrist={}}
bf[m]=s
return s
end
B.gone=_q({},{__mode="k"})
local function lD(m,s)
for _,c in U(s.cons)do
_j(function()
c:Disconnect()
end)
end
s.cons,s.goneAt={},_g()
bf[m]=nil
B.gone[m]=s
end
local function BU(s,m)
local t={}
for _,p in U(m:GetChildren())do
if p:IsA(_T)then
for _,j in U(p:GetChildren())do
if j:IsA("Motor6D")and j.Part1 then
t[j.Part1.Name]=j
end
end
end
end
s.motors=t
return t
end
local function s4(s,au,rq,ad)
local sg=rq
local hW=s.cur[au]
if hW==nil then
s.cur[au],s.base[au]=sg,sg
return
end
if hW==sg then
return
end
s.cur[au]=sg
if s.dead or aa.dead(s.m)then
return
end
local c=s.chg[au]or{n=0,back=0,t0=ad}
s.chg[au]=c
c.n,c.t,c.to=c.n+1,ad,sg
if sg==s.base[au]then
c.back=c.back+1
end
if aa.Signals then
_j(aa.Signals.Change,s.m,au)
end
end
local function ia(s,au,d,bQ)
for _,pr in U(bQ)do
local ok,sg=_j(function()
return d:GetPropertyChangedSignal(pr)
end)
if ok and sg then
s.cons[#s.cons+1]=sg:Connect(function()
s.blips[#s.blips+1]={au.."|"..pr,d,pr}
end)
end
end
end
local function yG(s,fO,k4)
for p,d in _f(fO)do
if d:IsA("Decal")then
ia(s,k4..p,d,{"Texture","Transparency","Face"})
elseif d:IsA("Light")then
ia(s,k4..p,d,{"Enabled"})
elseif d:IsA(_3)then
ia(s,k4..p,d,{"Scale"})
elseif d:IsA("MeshPart")then
ia(s,k4..p,d,{"Transparency","Size","Color","Material","TextureID"})
elseif d:IsA(_T)then
ia(s,k4..p,d,{"Transparency","Size","Color","Material"})
elseif d:IsA(_2)or d:IsA("Beam")or d:IsA("Trail")or d:IsA("SurfaceGui")then
ia(s,k4..p,d,{"Enabled"})
elseif d:IsA("ImageLabel")or d:IsA("ImageButton")then
ia(s,k4..p,d,{"Image"})
end
end
end
local function CW(s,m,ad)
local fO,bQ=aE(m,false)
local mu={}
for p,d in _f(fO)do
local t=sf.s[p]
if not t then
mu["extra:"..p]={kind="extra",path=p,inst=d,sig=d.ClassName,mag=1}
elseif t.cls==d.ClassName then
local ok,pr=_j(iW,d)
if ok then
for k,v in _f(t.props)do
local mg=qs(v,pr[k])
local au=p.."|"..k
local sg=mg>0 and bM(pr[k])or"T"
s4(s,au,sg,ad)
if mg>0 then
mu["tpl:"..au]={kind="tpl",path=p,prop=k,mag=mg,sig=sg,val=pr[k],ref=v,inst=d}
end
end
end
end
end
for p in _f(sf.s)do
if not fO[p]and not sf.s[p].opt then
mu["miss:"..p]={kind="miss",path=p,sig="missing",mag=1}
end
end
if not s.hooked then
s.hooked=true
yG(s,fO,"")
end
return mu,bQ
end
local function BA(s,p,ad,mu)
local ah=p.Name
local t=yk(ah)
if not t then
return
end
local sc=_s(p:GetAttribute("BaseScale"))or 1
local fO=aE(p,true)
local BD="P:"..ah.."/"
for bD,d in _f(fO)do
local tt=t.s[bD]
if not tt then
if not wf[d.ClassName]then
mu["pextra:"..ah.."/"..bD]={kind="pextra",path=bD,prop=ah,inst=d,sig=d.ClassName,mag=1}
end
elseif tt.cls==d.ClassName then
local ok,pr=_j(iW,d)
if ok then
for k,v in _f(tt.props)do
local iq=v
if k=="Size"and sc~=1 then
iq=v*sc
end
local mg=qs(iq,pr[k])
local au=BD..bD.."|"..k
local sg=mg>0 and bM(pr[k])or"T"
s4(s,au,sg,ad)
if mg>0 then
mu["ptpl:"..au]={kind="ptpl",path=bD,prop=ah,field=k,mag=mg,sig=sg,val=pr[k],ref=iq,inst=d}
end
end
end
end
end
s.phook=s.phook or _q({},{__mode="k"})
if not s.phook[p]then
s.phook[p]=true
yG(s,fO,BD)
end
end
local function CX(s,ad)
if#s.blips==0 then
return
end
local ac=s.blips
s.blips={}
for _,b in U(ac)do
local au,d,pr=b[1],b[2],b[3]
local iq
local bD,cR=_i(au,"^(.-)|(%w+)$")
if _r(au,1,2)=="P:"then
local nm,dQ=_i(bD,"^P:([^/]+)/(.+)$")
local t=nm and yk(nm)
local tt=t and t.s[dQ]
iq=tt and tt.props[cR]
local pm=d.Parent
while pm and not(pm:IsA(_Y)and pm.Name==nm)do
pm=pm.Parent
end
local sc=pm and _s(pm:GetAttribute("BaseScale"))or 1
if iq and cR=="Size"and sc~=1 then
iq=iq*sc
end
else
local tt=sf and sf.s[bD]
iq=tt and tt.props[cR]
end
if iq~=nil then
local ok,v=_j(function()
return d[pr]
end)
if ok then
s4(s,au,qs(iq,v)>0 and bM(v)or"T",ad)
end
end
end
end
local function yq(dv,s)
local p,k=dv.path or"",dv.prop
local av=s.idle
if dv.kind=="extra"then
local d=dv.inst
if d and d:IsA(_T)then
local nh=_b(d.Name,"Arm")or _b(d.Name,"Hand")
if not nh and d:IsA("MeshPart")then
for _,t in _f(sf.s)do
if t.props.MeshId and qs(t.props.MeshId,d.MeshId)==0 and _b(_d(t.props.MeshId),"%d")then
nh=true
break
end
end
end
if nh then
return eP("Has an extra arm or hand","ThirdArm"),"ThirdArm"
end
return"Has an extra part ("..d.Name..")"
elseif d and d:IsA("Decal")then
return"A face appeared on it",Cw(d.Texture)
elseif d and d:IsA("Light")then
return hv()and eP("Gives off light in the dark","GlowEyes")or"Gives off light",hv()and"GlowEyes"or nil
elseif d and(d:IsA(_2)or d:IsA("Smoke")or d:IsA("Fire"))then
return eP("Something leaks out of it","SoulLeak"),"SoulLeak"
end
return"Has something extra on it (".._d(d and d.Name)..")"
elseif dv.kind=="miss"then
return"Is missing its "..(_i(p,"([^/]+)$")or p)
end
local aR=_i(p,"^([^/]+)")or p
local ei=_i(p,"([^/]+)$")or p
if ei=="FaceLines"or(dv.inst and dv.inst:IsA("Decal"))then
if k=="Face"then
return eP("Its face moved off the front of the head","FaceSlide"),"FaceSlide"
elseif k=="Texture"then
local id=Cw(dv.val)
return id and eP("Its face changed",id)or"Its face changed",id
end
return"Its face fades"
end
if k=="Transparency"then
if(dv.val or 0)>=.95 then
return"Part of it turned invisible ("..ei..")"
end
return eP("Is see-through","Translucent"),"Translucent"
elseif k=="Color"then
if aR==_0 or ei=="HandMesh"then
return eP("Its skin is a different colour","Pale"),"Pale"
end
return"Its "..ei.." is a different colour"
elseif k=="Material"then
return hv()and eP("Glows in the dark","DarkVisible")or("Its "..ei.." is made of a different material"),hv()and"DarkVisible"or nil
elseif k=="C0"or k=="C1"then
if ei=="Neck"then
local d=vt(dv.val)=="CFrame"and vt(dv.ref)=="CFrame"and(dv.val.Position-dv.ref.Position)or _x(0,0,0)
if k=="C1"then
d=-d
end
if _k(d.Z)>_k(d.Y)then
return eP("Its head sits off its neck","NeckJut"),"NeckJut"
end
return eP("Its neck is longer","LongNeck"),"LongNeck"
end
return"A joint is out of place ("..ei..")"
elseif k=="Size"or k=="Scale"then
if aR==_0 then
local v,r=dv.val,dv.ref
if vt(v)=="Vector3"and vt(r)=="Vector3"and r.X>0 and r.Y>0 and(v.Y/r.Y)>(v.X/r.X)*1.12 then
return eP("Its head is too tall","TallHead"),"TallHead"
end
return eP("Its head is a different size","BalloonHead"),"BalloonHead"
end
if _b(aR,"Arm")or _b(aR,"Hand")then
if av=="HeadInHands"then
return eP("Its arms are stretched","HandsStretch"),"HandsStretch"
end
return eP("One arm is longer","LongArm"),"LongArm"
end
if _b(aR,"Leg")or _b(aR,"Foot")then
return"One leg is longer"
end
return"Its "..ei.." is a different size"
end
return"Its "..ei.." ".._d(k).." is different"
end
local function u8(dv)
local nm,f,ei=dv.prop,dv.field,_i(dv.path or"","([^/]+)$")or""
if dv.kind=="pextra"then
local d=dv.inst
if d and d:IsA("ViewportFrame")then
return eP("Its phone screen shows a live picture","LiveFeed"),"LiveFeed"
end
if nm=="Bag"and d and d:IsA(_T)then
return eP("Something reaches out of its bag","BagHand"),"BagHand"
end
return"Its ".._m(nm).." has something extra (".._d(d and d.Name)..")"
end
if f=="Enabled"or(f=="Transparency"and(dv.val or 1)<(dv.ref or 1))then
if nm=="Snowman"and(ei=="EyeGlow"or ei=="Glow")then
return eP("Its toy snowman's eyes light up","PocketSnowman"),"PocketSnowman"
end
return"Its ".._m(nm).." lights up or shows a hidden part ("..ei..")"
end
if f=="TextureID"or f=="Texture"or f=="Image"then
local id=Cw(dv.val)
if nm=="Phone"and ei=="Screen"then
return eP("Something is on its phone screen",id or"PhoneFace"),id or"PhoneFace"
end
return id and eP("Its ".._m(nm).." looks different",id)or("Its ".._m(nm).." looks different ("..ei..")"),id
end
if f=="Size"and nm=="Bag"then
return eP("Its bag changes size","BreathingBag"),"BreathingBag"
end
if f=="Text"then
return"Its ".._m(nm).." says something different"
end
return"Its ".._m(nm).." is different ("..ei.." ".._d(f)..")"
end
local function IT(a,b)
local ok,r=_j(function()
return a.CFrame:ToObjectSpace(b.CFrame)
end)
return ok and r or nil
end
local function Bz(m,p)
local Il,gU,vq,yH
for _,d in U(p:GetDescendants())do
if d:IsA(_T)then
yH=true
end
if not Il and(d:IsA("JointInstance")or d:IsA("WeldConstraint"))then
local p0,p1=d.Part0,d.Part1
local bx,bq
if p0 and p0.Parent==m then
bx,bq=p0,p1
elseif p1 and p1.Parent==m then
bx,bq=p1,p0
end
if bx and bq and bq:IsDescendantOf(p)then
Il,vq=bx.Name,bq.Name
gU=IT(bx,bq)
end
end
end
return Il or(yH and"none"or nil),gU,vq
end
local function C8(s,m,ad,bj)
local an=s.an
if not(an and an.Parent)then
local h=m:FindFirstChildOfClass("Humanoid")
an=h and h:FindFirstChildOfClass("Animator")
s.an=an
end
if not an then
return
end
local ok,eO=_j(an.GetPlayingAnimationTracks,an)
if not ok or _z(eO)~=_V then
return
end
local i6,vE,h8,ay=nil,0,nil,0
local HZ={}
for _,tr in U(eO)do
local a=tr.Animation
local id=a and EX(a.AnimationId)
local nm=id and Ay[id]
local w=tr.WeightCurrent or 1
if nm and _r(nm,1,5)=="Idle_"then
if w>vE then
i6,vE,h8=tr,w,id
end
elseif w>.05 then
ay=ay+1
if nm and _r(nm,1,4)=="Act_"then
HZ[#HZ+1]=_r(nm,5)
elseif id and not nm and not D.animOK[id]then
s.unk=id
local EI=Cw(id)
ev(s,"anim:"..id,EI and 2 or 1,EI and eP("Plays an animation from the game's anomaly file",EI)or"Plays an animation that isn't one of the game's passenger animations",EI,1)
end
end
end
s.inm=i6 and Ay[h8]or nil
s.idleId=h8
local uD=iu(m:FindFirstChild(_0),bj)
if s.vis and not uD then
s.offAt,s.offClean=ad,not s.anyOff
elseif uD and not s.vis and s.offAt then
s.backAt=ad
end
local Gf=s.vis
s.vis=uD
for _,a in U(HZ)do
if not DB[a]then
local id=Ib[a]
if a=="Stand"then
id=hv()and"StandDark"or nil
end
if a=="Stretch"then
ev(s,"act:"..a,1,"Does the game's stretch, nobody else does",nil,1)
else
ev(s,"act:"..a,2,eP("Plays the game's "..a.." move",id),id,2)
end
end
end
if s.inm and vE>=.9 and ad-s.t0>2.5 then
local d7=m:GetAttribute("IdleAnim")
local au=_d(s.idle).."|"..s.inm
if _z(d7)==_Z and xX[d7]and d7~=s.inm and(D.idleAnim[au]or 0)<1 then
s.mis=(s.mis or 0)+.1
if s.mis>=2 then
ev(s,"idle",2,_c("Plays the %s pose, but the game gave it the %s pose",_r(s.inm,6),_r(d7,6)),nil,2)
end
else
s.mis=0
end
end
if not i6 then
s.noAnim=(s.noAnim or 0)+.1
return
end
s.noAnim=0
local tp,KU=i6.TimePosition or 0,i6.Speed or 1
s.spd=KU
local hb=i6.Length or 0
if s.ltr~=i6 then
s.ltr,s.ltp=i6,nil
end
if s.ltp and Gf and uD and hb>.5 and vE>=.9 and KU>.05 then
local CE=s.ltp+(ad-s.ltpAt)*KU
local ht=_k(tp-CE)
if i6.Looped~=false then
ht=_k(((tp-CE)+hb/2)%hb-hb/2)
end
if ht>.3 and ad-s.ltpAt<.35 and ad-(B.lagAt or-99)>1 then
s.skip=ad
end
end
s.ltp,s.ltpAt=tp,ad
if ay>0 or vE<.95 or ad-s.t0<2.5 or ad-(B.lagAt or-99)<.6 then
return
end
if(_s(m:GetAttribute("GestureUntil"))or 0)>(_v.DistributedGameTime or 0)then
s.gestAt=ad
end
if ad-(s.gestAt or-99)<1.5 then
s.jo={}
return
end
if not uD then
return
end
local mw=Hi(h8)
local BV=s.motors or BU(s,m)
local DP=iC()
local hD,GT,Fb,wA={},0,0,0
for ah,mo in _f(BV)do
if gx[ah]then
local GQ,TF=_j(function()
return mo.Transform
end)
if GQ and TF then
wA=_e(wA,mY(oD(TF),{0,0,0,1}))
end
end
end
B.stats.poses=(B.stats.poses or 0)+1
if wA<1.5 then
B.stats.flat=(B.stats.flat or 0)+1
return
end
for ah,mo in _f(BV)do
if gx[ah]then
local GQ,TF=_j(function()
return mo.Transform
end)
if GQ and TF then
local tq=oD(TF)
local eq,ep,DE,jp
if mw and mw.tr[ah]then
local xq,xp=BF(mw.tr[ah],tp)
if xq and mY(xq,{0,0,0,1})>15 then
local dX=mY(tq,xq)
local pv=s.pv[ah]or{n=0,good=0,bad=0}
s.pv[ah]=pv
pv.n=pv.n+1
if dX<12 and(not xp or(TF.Position-xp).Magnitude<.15)then
pv.good=pv.good+1
elseif dX>25 then
pv.bad=pv.bad+1
end
if pv.n==12 then
local to=pv.good>=10 and B.sess.ok or(pv.bad>=10 and B.sess.bad)or nil
if to then
local k=h8.."|"..ah
local so=to[k]or{n=0,who=_q({},{__mode="k"})}
to[k]=so
if not so.who[s.m]then
so.who[s.m]=true
so.n=so.n+1
end
end
end
end
local vo=Ip(h8,ah)
if vo>=2 or(vo>=0 and DP)then
eq,ep,DE,jp=xq,xp,25,2
end
end
if not eq then
local q,tl,n=zk(h8,ah,tp)
if q then
eq,DE,jp=q,tl,n>=5 and 2 or 1
else
eq,DE,jp=w9(s,h8,ah,tp,tq,ad)
end
local sp=s.samp[h8]or{}
s.samp[h8]=sp
local jn=sp[ah]or{}
sp[ah]=jn
jn[_p(tp/.4)]=tq
end
if eq then
local dA=mY(tq,eq)
local dP=ep and(TF.Position-ep).Magnitude or 0
hD[ah]={dA=dA,dP=dP,tq=tq,eq=eq,ep=ep,T=TF,lvl=jp,tol=DE}
Fb=_e(Fb,dA)
if dA>DE or dP>.3 then
GT=GT+1
end
if ah=="RightHand"or ah=="LeftHand"then
local w=s.wrist[ah]or{}
s.wrist[ah]=w
w[#w+1]={ad,dA}
if#w>30 then
_u(w,1)
end
end
end
end
end
end
s.poseRes,s.poseAt=hD,ad
s.anyOff=GT>0
return hD
end
local function Ce(s,ah,r)
local av=s.idle
local L=gx[ah]or ah
local lO=_p(r.dA+.5)
if ah==_0 then
local le,lt=IW(r.eq,{0,0,-1}),IW(r.tq,{0,0,-1})
local ye,yt=_C(_M(-le[1],-le[3])),_C(_M(-lt[1],-lt[3]))
local dy=((yt-ye+180)%360)-180
local dp=_C(math.asin(_B(lt[2],-1,1)))-_C(math.asin(_B(le[2],-1,1)))
local hd=s.m:FindFirstChild(_0)
local bj=_v.CurrentCamera
if hd and bj then
local ok,dG=_j(function()
return hd.CFrame.LookVector:Dot((bj.CFrame.Position-hd.Position).Unit)
end)
if ok and dG>.92 and _k(dy)>=35 then
return eP("Its head snapped round to look at you","HeadFollow"),"HeadFollow"
end
end
if r.dP>.3 and r.ep then
local d=r.T.Position-r.ep
if d.Y>.2 and d.Y>=_k(d.Z)then
return eP("Its neck stretches","LongNeck"),"LongNeck"
end
return eP("Its head slides off its neck","NeckJut"),"NeckJut"
end
if _k(dy)>=70 then
return eP(_c("Its head turned %d° past its pose",_p(_k(dy))),"HeadTurn"),"HeadTurn"
elseif dp>=40 then
return eP(_c("Its head bent back %d° past its pose",_p(dp)),"CeilingBend"),"CeilingBend"
elseif dp<=-40 then
local sl=_z(av)==_Z and _b(av,"Sleep")
return eP(_c("Its head fell %d° forward",_p(-dp)),sl and"SleepDrop"or nil),sl and"SleepDrop"or nil
end
return _c("Its head is %d° out of its pose",lO)
elseif ah=="RightLowerLeg"or ah=="LeftLowerLeg"or ah=="RightLowerArm"or ah=="LeftLowerArm"then
local ae,at=2*_M(r.eq[1],r.eq[4]),2*_M(r.tq[1],r.tq[4])
if ae*at<0 and _k(_C(at))>20 then
if _b(ah,"Leg")then
return eP(L.." bends the wrong way","BackKnees"),"BackKnees"
end
return L.." bends the wrong way"
end
elseif ah=="RightHand"or ah=="LeftHand"then
local w,Cz=s.wrist[ah]or{},0
for i=2,#w do
if w[i][1]-w[1][1]<6 and _k(w[i][2]-w[i-1][2])>60 then
Cz=Cz+1
end
end
if Cz>=3 then
return eP("Its wrist spins round","WristSpin"),"WristSpin"
end
elseif(ah=="RightUpperArm"or ah=="LeftUpperArm"or ah=="RightLowerArm"or ah=="LeftLowerArm")and av=="ArmsCrossed"then
return eP("Its folded arms sink into its body","ArmsThrough"),"ArmsThrough"
end
return _c("%s is %d° out of its animation pose",L,lO)
end
local function zG(s,hD,ad,xC)
if not hD then
return
end
local av=s.idle
for ah,r in _f(hD)do
local cv=r.dA>(r.tol or 25)or r.dP>.3
if(r.lvl or 1)>=2 then
s.near=s.near or{}
if not cv and not xC and r.dA>.55*(r.tol or 25)then
s.near[ah]=(s.near[ah]or 0)+1
if s.near[ah]%12==0 then
ev(s,"subtle:"..ah,1,(gx[ah]or ah).." is slightly out of its pose the whole time",nil,r.dA/30)
end
elseif not cv then
s.near[ah]=_e(0,(s.near[ah]or 0)-2)
end
end
if cv and not xC then
s.jo[ah]=(s.jo[ah]or 0)+1
if s.jo[ah]==3 then
local aD,id=Ce(s,ah,r)
local jp=r.lvl or 1
if s.backAt and ad-s.backAt<1.2 and s.offClean and aa.Body.Away(s.m)>=2 then
aD,id=eP("Its pose changed while you looked away","Watcher"),"Watcher"
end
ev(s,"pose:"..ah,jp,aD,id,r.dA/30)
end
else
local n=s.jo[ah]or 0
if n>=1 and n<=2 and not xC then
local js=s.js[ah]or{}
s.js[ah]=js
js[#js+1]=ad
local c=0
for _,t in U(js)do
if ad-t<12 then
c=c+1
end
end
local mQ=_b(ah,"Arm")or _b(ah,"Hand")
if c>=((r.lvl or 1)>=2 and not mQ and 2 or 4)then
ev(s,"twitch",r.lvl or 1,eP((gx[ah]or ah).." twitches out of its pose","Twitch"),"Twitch",c)
end
end
s.jo[ah]=0
end
end
local lh,rh=s.jo.LeftUpperLeg or 0,s.jo.RightUpperLeg or 0
local ll,rl=hD.LeftUpperLeg,hD.RightUpperLeg
if lh>=3 and rh>=3 and not s.ev.legs and ll and rl and ll.lvl>=2 and rl.lvl>=2 then
if av=="LegsCrossed"then
ev(s,"legs",2,eP("Its crossed legs switched","LegSwap"),"LegSwap",2)
elseif hD.LeftUpperLeg and hD.LeftUpperLeg.dA>60 and hD.RightUpperLeg and hD.RightUpperLeg.dA>60 then
ev(s,"legs",2,eP("Its legs left their pose","Folded"),"Folded",2)
end
end
end
local function Bj(s,m,bj)
local dq=m:FindFirstChild(_U)
if not dq then
return
end
local wg=m.Parent and m.Parent.Parent
local gU=dq.CFrame
if wg and wg:IsA(_Y)then
local ok,pv=_j(wg.GetPivot,wg)
if ok and pv then
gU=pv:ToObjectSpace(dq.CFrame)
end
end
s.rel=gU
if not aa.Ready.Old(s.m,s.t0,2)then
return
end
if not s.root0 then
s.root0=gU
return
end
local dv=gU.Position-s.root0.Position
local JR=mY(oD(gU),oD(s.root0))
local uD=iu(m:FindFirstChild(_0),bj)
local Be=uD and s.rvis
s.rvis=uD
s.moved=nil
if dv.Magnitude>.3 or JR>15 then
s.moved={d=dv,a=JR,vis=Be}
end
end
local function zy(s)
local mv=s.moved
if not mv then
return
end
local d=mv.d
if d.Magnitude>2.5 then
ev(s,"move",2,mv.vis and"Moved to a different spot"or eP("Moved to a different seat while you looked away","Teleport"),not mv.vis and"Teleport"or nil,d.Magnitude)
elseif d.Y>1 then
ev(s,"stand",2,hv()and eP("Stood up in the dark","StandDark")or"Stood up from its seat",hv()and"StandDark"or nil,d.Y)
elseif not mv.vis then
local w=aa.Body.Away(s.m)>=2
ev(s,"shift",w and 2 or 1,w and eP("Moved while you looked away","Watcher")or"Shifted in its seat",w and"Watcher"or nil,d.Magnitude+mv.a/30)
else
ev(s,"shift",1,"Shifts in its seat",nil,d.Magnitude)
end
s.root0=s.rel
s.moved=nil
end
local function Ak(ac,ad)
local dE,pX={},{}
for _,s in U(ac)do
if s.rel and not v5[s.idle]and ad-s.t0>3 then
dE[#dE+1]=s
end
end
if#dE>=5 then
local ys={}
for i,s in U(dE)do
ys[i]=s.rel.Position.Y
pX[i]=s.rel.LookVector
end
_t(ys)
local d3=ys[_N(#ys/2)]
for i,s in U(dE)do
local y=s.rel.Position.Y
local dT=0
for _,o in U(dE)do
if o~=s and _k(o.rel.Position.Y-d3)<.15 then
dT=dT+1
end
end
if y-d3>.35 and y-d3<4 and dT>=4 then
ev(s,"hover",2,eP("Sits higher than everyone else","Hover"),"Hover",y-d3)
end
local cV=_x(0,0,0)
for j,o in U(dE)do
if o~=s then
cV=cV+pX[j]
end
end
local Ik=cV/(#dE-1)
local Dc=0
for _,o in U(dE)do
if o~=s then
Dc=Dc+(s.rel.Position-o.rel.Position):Dot(Ik)/(#dE-1)
end
end
if Ik.Magnitude>=.8 and pX[i]:Dot(Ik.Unit)<-.5 and Dc<1.2 then
ev(s,"back",1,eP("Faces the other way from every seat","Backwards"),"Backwards",2)
end
end
end
end
local function zp(s,m)
local oX={}
for _,d in U(m:GetDescendants())do
if d:IsA("Sound")and d.IsPlaying then
local id=EX(d.SoundId)
if id then
oX[id]=true
end
end
end
s.snd=oX
end
local function Bo(ac,bj)
for _,s in U(ac)do
for _,q in U(aa.Labels.Of(s.m))do
ev(s,"attr:"..q.k,2,q.text.." ("..q.name..")",q.id,2)
end
end
local RF=bj and bj:FindFirstChild("Reflections")
if not RF then
return
end
local cZ={}
for _,c in U(RF:GetChildren())do
if c:IsA(_Y)and c:FindFirstChild(_0)then
cZ[c.Name]=c
end
end
local d9=0
for _,s in U(ac)do
if cZ[s.m.Name]then
d9=d9+1
end
end
for _,s in U(ac)do
local c,m=cZ[s.m.Name],s.m
if not c then
if d9>=3 and d9>=.8*(#ac-1)and _g()-s.t0>4 then
ev(s,"refl:none",2,eP("Has no reflection in the window","NoReflection"),"NoReflection",2)
end
else
local h,ch=m:FindFirstChild(_0),c:FindFirstChild(_0)
local function ef(hd)
local t={}
for _,d in U(hd and hd:GetChildren()or{})do
if d:IsA("Decal")then
t[#t+1]=_d(EX(d.Texture)).."@".._d(en(d.Face))
end
end
_t(t)
return _h(t,",")
end
local bq=h and ef(h)
local aW=bq
if sf then
local t={}
for p,e in _f(sf.s)do
if e.cls=="Decal"and _i(p,"^Head/[^/]+$")then
t[#t+1]=_d(EX(e.props.Texture)).."@".._d(en(e.props.Face))
end
end
_t(t)
aW=_h(t,",")
end
if h and ch and bq==aW and bq~=ef(ch)then
ev(s,"refl:face",2,eP("Its reflection shows a different face","BackFace"),"BackFace",2)
end
local hr,cr=m:FindFirstChild(_U),c:FindFirstChild(_U)
if h and ch and hr and cr then
local D1=_b(_d(s.idle),"Sleep")~=nil
local dy=_k((h.Position.Y-hr.Position.Y)-(ch.Position.Y-cr.Position.Y))
if dy>.5 then
s.reflOdd=(s.reflOdd or 0)+1
if s.reflOdd>=3 then
if D1 then
ev(s,"refl:pose",2,eP("Its reflection sits differently from it","UprightReflection"),"UprightReflection",dy)
else
ev(s,"refl:pose",1,"Its reflection does not match how it sits",nil,dy)
end
end
else
s.reflOdd=0
end
if bj then
local ok,a,b=_j(function()
return ch.CFrame.LookVector:Dot((bj.CFrame.Position-ch.Position).Unit),h.CFrame.LookVector:Dot((bj.CFrame.Position-h.Position).Unit)
end)
local u,v=hr.CFrame:VectorToObjectSpace(h.CFrame.LookVector),cr.CFrame:VectorToObjectSpace(ch.CFrame.LookVector)
local sC=_k(_k(_C(_M(u.X,-u.Z)))-_k(_C(_M(v.X,-v.Z))))
if ok and a>.9 and b<.5 and sC>25 then
s.reflLook=(s.reflLook or 0)+1
if s.reflLook>=2 then
ev(s,"refl:look",1,eP("Its reflection looks at you","ReflectionLook"),"ReflectionLook",2)
end
else
s.reflLook=0
end
end
end
end
end
end
local function AU(s,m)
local me=af
local n1,n2=_m(me.Name or""),_m(me.DisplayName or"")
for _,d in U(m:GetDescendants())do
if d:IsA("TextLabel")or d:IsA("TextBox")then
local t=_m(_d(d.Text or""))
if(#n1>=3 and _b(t,n1,1,true))or(#n2>=3 and _b(t,n2,1,true))then
ev(s,"text",3,eP("Has your name written on it","NameNotebook"),"NameNotebook",3)
end
end
end
end
local function uK(ac,ad)
local CT={}
for _,s in U(ac)do
for k,dv in _f(s.devs or{})do
local e=CT[k]or{same={},n=0}
CT[k]=e
e.n=e.n+1
e.same[dv.sig]=(e.same[dv.sig]or 0)+1
end
end
local f7=0
for _,s in U(ac)do
if s.devs then
f7=f7+1
end
end
if f7<3 and(D.wagons<3 or B.tplFrom~="game")then
return
end
for _,s in U(ac)do
for k,dv in _f(s.devs or{})do
local au=_i(k,"^%a+:(.+)$")or k
local e=CT[k]
local cT=aa.Blueprint.Usual(D.norm[au.."="..dv.sig])or e.same[dv.sig]>=2 or e.n>=2
local MY=aa.Blueprint.Usual(D.dyn[au])or rB(au)
if not cT and not s.chg[au]and(s.dn and s.dn[k]or 0)>=2 and(dv.kind~="miss"or(s.dn[k]>=3 and not aE(s.m,false)[dv.path]))then
local cd=0
if dv.kind=="tpl"or dv.kind=="miss"or dv.kind=="extra"then
cd=f7-e.n
else
for _,o in U(ac)do
if o~=s and o.propNames and o.propNames[dv.prop]then
cd=cd+1
end
end
end
local aD,id
if dv.kind=="ptpl"or dv.kind=="pextra"then
aD,id=u8(dv)
else
aD,id=yq(dv,s)
end
local q9=D.wagons>=2
if dv.kind=="ptpl"or dv.kind=="pextra"then
local Bd=0
for kk,n in _f(D.idleProp)do
if _r(kk,1,#dv.prop+1)==dv.prop.."|"then
Bd=Bd+n
end
end
q9=Bd>=3
end
local jp=((cd>=2 or q9)and not MY)and 2 or 1
if dv.kind=="ptpl"and dv.field=="Text"then
jp=1
end
if not(dv.kind=="ptpl"and dv.field=="Text"and aa.Novel.Printed(dv.prop))then
ev(s,k,jp,aD,id,dv.mag)
end
end
end
for au,c in _f(s.chg)do
if ad-(c.t or 0)<30 and not((D.dyn[au]or 0)>=2 or rB(au))then
local ay=0
for _,o in U(ac)do
if o~=s and o.chg[au]then
ay=ay+1
end
end
if ay==0 and c.n>=1 then
local bD,cR=_i(au,"^(.-)|(%w+)$")
local Lm=_r(au,1,2)=="P:"
local nm=Lm and _i(bD,"^P:([^/]+)/")or nil
local ei=_i(bD or"","([^/]+)$")or"?"
local aD,id
if c.n>=2 and c.back>=1 then
if Lm then
aD=(nm=="Bag"and cR=="Size")and eP("Its bag swells and shrinks","BreathingBag")or("Its ".._m(nm or"prop").." flashes ("..ei..")")
id=(nm=="Bag"and cR=="Size")and"BreathingBag"or nil
elseif _b(bD,"^Head")and(cR=="Size"or cR=="Scale")then
aD,id=eP("Its head swells and shrinks","BalloonHead"),"BalloonHead"
elseif cR=="Transparency"and(ei=="FaceLines"or _b(bD,"Decal"))then
aD="Its face flickers"
else
aD="Its "..ei..(cR=="Color"and" keeps changing colour"or((cR=="Size"or cR=="Scale")and" keeps changing size")or(cR=="Transparency"and" flickers")or" keeps changing")
end
else
local dv=s.devs and(s.devs["tpl:"..au]or s.devs["ptpl:"..au])
if dv then
if dv.kind=="ptpl"then
aD,id=u8(dv)
else
aD,id=yq(dv,s)
end
else
aD=Lm and("Its ".._m(nm or"prop").." changed ("..ei..")")or("Its "..ei..(cR=="Color"and" changed colour"or((cR=="Size"or cR=="Scale")and" changed size")or(cR=="Transparency"and" vanished for a moment")or" changed"))
if cR=="Face"then
aD,id=eP("Its face moved off the front of the head","FaceSlide"),"FaceSlide"
end
end
end
ev(s,"chg:"..au,(D.dyn[au]or 0)>=1 and 1 or 2,aD,id,c.n)
end
end
end
end
end
local function zE(ac,ad)
local ny,oY,Bn={},{},{}
for _,s in U(ac)do
local av=_d(s.idle)
ny[av]=(ny[av]or 0)+1
for nm,aZ in _f(s.propInfo or{})do
local k=nm.."|"..av
oY[k]=(oY[k]or 0)+1
if aZ.rel and aZ.att~="none"then
local rk=nm.."|"..aZ.att.."|".._d(aZ.main).."|"..av
local r=Bn[rk]or{}
Bn[rk]=r
r[#r+1]={s=s,q=oD(aZ.rel),p=aZ.rel.Position}
end
end
end
for _,s in U(ac)do
local av=_d(s.idle)
if aa.Ready.Old(s.m,s.t0,4)and s.propNames then
local q9=D.idleN[av]or 0
for k,n in _f(D.idleProp)do
local nm,Lo=_i(k,"^([^|]+)|(.+)$")
if Lo==av and q9>=4 and n/q9>=.9 and not s.propNames[nm]then
local cd=oY[nm.."|"..av]or 0
ev(s,"pmiss:"..nm,cd>=1 and 2 or 1,nm=="Watch"and eP("Checks the time with no watch","NoWatch")or("Has no ".._m(nm)..", but everyone in this pose holds one"),nm=="Watch"and"NoWatch"or nil,2)
end
end
for k,ek in _f(oY)do
local nm,Lo=_i(k,"^([^|]+)|(.+)$")
if Lo==av and ek>=2 and ek==(ny[av]or 0)-1 and not s.propNames[nm]and q9<4 then
ev(s,"pmiss:"..nm,1,nm=="Watch"and eP("Checks the time with no watch","NoWatch")or("Has no ".._m(nm)..", unlike the others in its pose"),nm=="Watch"and"NoWatch"or nil,1)
end
end
end
for nm,aZ in _f(s.propInfo or{})do
local k=nm.."|"..av
local qt={}
for a,n in _f(D.attach[k]or{})do
qt[a]=(qt[a]or 0)+n
end
for _,o in U(ac)do
local oi=o~=s and _d(o.idle)==av and o.propInfo and o.propInfo[nm]
if oi then
qt[oi.att]=(qt[oi.att]or 0)+1
end
end
local ag,op,wu=nil,0,0
for a,n in _f(qt)do
wu=wu+n
if n>op then
ag,op=a,n
end
end
if ag and ag~=aZ.att and not s.stood and op>=2 and op>=.8*wu then
local e7=_b(ag,"Hand")~=nil
local eW=nm=="Notebook"or nm=="Newspaper"or _b(_m(nm),"book")~=nil
ev(s,"pattach:"..nm,2,(e7 and eW)and eP("Its ".._m(nm).." floats with nothing holding it","FloatBook")or("Its ".._m(nm).." isn't held the way everyone holds it"),(e7 and eW)and"FloatBook"or nil,2)
end
if aZ.rel and aZ.att~="none"and not s.stood and ad-(s.gestAt or-99)>2 then
local rk=nm.."|"..aZ.att.."|".._d(aZ.main).."|"..av
local q,dN=oD(aZ.rel),aZ.rel.Position
local ez,q9=0,0
local e3=_A
for _,r in U(Bn[rk]or{})do
if r.s~=s then
ez=ez+1
e3=_l(e3,mY(q,r.q)+((dN-r.p).Magnitude>.6 and 90 or 0))
end
end
for _,h in U(D.rel[rk]or{})do
ez=ez+1
q9=q9+1
e3=_l(e3,mY(q,{h[1],h[2],h[3],h[4]})+((dN-_x(h[5],h[6],h[7])).Magnitude>.6 and 90 or 0))
end
if ez>=1 and e3>50 then
local id=nil
if nm=="Phone"then
id=(av=="PhoneCall")and"UpsideCall"or"BackwardPhone"
elseif nm=="Coffee"or nm=="Cocoa"then
id="UpsideCoffee"
elseif nm=="Newspaper"then
id="UpsidePaper"
elseif nm=="Pen"then
id="ReversedPen"
end
ev(s,"prel:"..nm,(ez>=2 or q9>=1)and nm~="Coffee"and nm~="Cocoa"and 2 or 1,eP("Holds its ".._m(nm).." a different way round from everyone",id),id,e3/45)
end
end
end
if s.propStage then
for nm,st in _f(s.propStage)do
local be,et=0,ad-(st.t or ad)
for _,o in U(ac)do
local GP=o~=s and o.propStage and o.propStage[nm]
if GP and GP.n>=1 then
be=be+1
end
end
if st.n==0 and be>=1 and et>20 and not aa.Food.NAME[nm]then
ev(s,"shrink:"..nm,1,"Its ".._m(nm).." never changes, everyone else's does",nil,2)
end
end
end
end
end
local L8={{"BoneCrack","Its bones crack"},{"GlitchStinger","It makes a glitch sound"},{"PageTurn","Its pages turn by themselves","PageTurn"},{"HeadphoneHorror","Its headphones play something horrible","HeadphoneScream"}}
local function z8(ac)
for _,s in U(ac)do
if aa.Burst.on[s.m]then
ev(s,"burst",2,eP("It jerks about in all directions","Twitch"),"Twitch",aa.Burst.small[s.m]and 2 or 3)
end
if s.idle=="Watch"and not s.stood and aa.Signals.Watchless(s)then
ev(s,"nowatch",2,eP("Checks the time with no watch","NoWatch"),"NoWatch",2)
end
local g=aa.Signals and aa.Signals.sus[s.m]
for k in _f(g and g.keys or{})do
for _,q in U(_r(k,1,4)=="snd:"and L8 or{})do
if _b(k,q[1],1,true)then
ev(s,"heard",2,q[3]and eP(q[2],q[3])or q[2],q[3],2)
end
end
end
end
end
local function xo(ac,ad)
D.flo2=_z(D.flo2)==_V and D.flo2 or{}
for _,s in U(ac)do
if not s.stood and aa.Ready.Old(s.m,s.t0,2)then
local av,ez,rz,xn,qc=_d(s.idle),{},{},{},{}
for _,h in U(D.flo2[av]or{})do
ez[#ez+1]=_x(h[1]/100,h[2]/100,h[3]/100)
qc[#qc+1]=h[11]
xn[#xn+1]=h[10]and h[10]/100 or nil
if h[9]then
rz[#rz+1]={_x(h[4]/100,h[5]/100,h[6]/100),_x(h[7]/100,h[8]/100,h[9]/100)}
end
end
if aa.Float.See(s.m,av,ez,ad,rz,xn,qc)then
ev(s,"float",2,eP("Its book or paper floats away from its hands","FloatBook"),"FloatBook",3)
end
end
end
end
local function An(ac,ad)
local t5={}
for _,s in U(ac)do
if s.inm and s.spd then
local t=t5[s.inm]or{}
t5[s.inm]=t
t[#t+1]=s.spd
end
end
for _,s in U(ac)do
local il=0
if s.skip and s.skip~=s.skipSeen then
for _,o in U(ac)do
if o~=s and o.skip and _k(o.skip-s.skip)<.3 then
il=il+1
end
end
end
if s.skip and s.skip~=s.skipSeen and il<2 then
s.skipSeen=s.skip
s.skips=s.skips or{}
s.skips[#s.skips+1]=ad
local c=0
for _,t in U(s.skips)do
if ad-t<15 then
c=c+1
end
end
if c>=2 then
ev(s,"lag",2,eP("Its animation skips like a glitch","Stutter"),"Stutter",c)
end
end
if s.inm and s.spd then
local h=D.speed[s.inm]
local cd={}
for _,v in U(t5[s.inm]or{})do
cd[#cd+1]=v
end
local lo,hi,n=h and h[1]or _A,h and h[2]or-_A,h and h[3]or 0
local pn=0
for _,v in U(cd)do
if v~=s.spd then
lo,hi,pn=_l(lo,v),_e(hi,v),pn+1
end
end
if n+pn>=2 and lo<=hi then
local DE=_e(.3,(hi-lo)*1.5)
if s.spd<lo-DE or s.spd>hi+DE then
local Cv=s.spd<.05
local MA=s.idle=="Coffee"and Cv
ev(s,"speed",(n>=3)and 2 or 1,Cv and eP("Is frozen mid-move",MA and"EndlessSip"or nil)or _c("Moves at %.1fx the normal speed",s.spd/_e(.05,(lo+hi)/2)),MA and"EndlessSip"or nil,1)
end
end
end
if(s.noAnim or 0)>=3 and ad-s.t0>5 then
local nP=0
for _,o in U(ac)do
if o~=s and(o.noAnim or 0)==0 and o.inm then
nP=nP+1
end
end
if nP>=3 then
ev(s,"noanim",1,"Stopped animating while everyone else moves",nil,1)
end
end
end
local pC={}
for _,s in U(ac)do
for id in _f(s.snd or{})do
pC[id]=(pC[id]or 0)+1
end
end
for _,s in U(ac)do
for id in _f(s.snd or{})do
if pC[id]==1 and(D.snd[_d(s.idle).."|"..id]or 0)<1 then
local EI=Cw(id)
ev(s,"snd:"..id,EI and 2 or 1,EI and eP("Plays a sound from the game's anomaly file",EI)or"Makes a sound nobody else here makes",EI,1)
end
end
end
end
local function z4(s,m)
local R=aa.Reader
if not R then
return
end
local id=R.fp and R.fp.hits and R.fp.hits[m]
if id then
ev(s,"game",2,eP("Carries an asset from the game's own anomaly file",id),id,3)
end
end
local function tO(k)
local f=_i(k,"^(%a+)")or k
if f=="pose"or f=="act"or f=="refl"then
return k
end
if f=="tpl"or f=="chg"then
return f..":"..(_i(k,"|(%w+)$")or"")
end
return f
end
B.fam=tO
local M3={{.4,4},{1.2,2.4},{3,2}}
local DA=-2.1972
local H4={2,2.2}
function B.Prec(f,jp,av,iM)
local P,K=jp==2 and iM and H4 or M3[jp],D.kind[f..":"..jp]
local ki=D.ki[f.."|".._d(av)]
if ki and ki.w>=2 and ki.r==0 then
return 0
end
return((K and K.r or 0)+P[1])/((K and K.r+K.w or 0)+P[1]+P[2]),K and K.r or 0
end
B.DYN={pose=true,subtle=true,twitch=true,speed=true,lag=true,chg=true,shift=true,act=true,snd=true}
function B.Persist(k,f,e)
if e.lvl~=1 or not B.DYN[_i(k,"^(%a+)")or k]or e.n<2 or e.t-e.t0<4 then
return 0
end
local K=D.kind[f..":1"]
if K and K.w>=2 and K.w>=K.r then
return 0
end
return _l(.55+.15*(e.n-2),1.15)
end
function B.Rare(f,jp,cd)
if jp<2 then
return 0
end
local K,nn=D.kind[f..":"..jp],0
for _,c in _f(D.idleN)do
nn=nn+c
end
local aC=_l(nn,400)+_l(cd,25)
return _B(math.log(.04*(aC+25)/((K and K.w or 0)+1)),0,1.4)
end
local function tF(s)
local ad=_g()
local K6,mu,bQ=_j(CW,s,s.m,ad)
if K6 then
s.propNames,s.propInfo={},{}
s.propStage=s.propStage or{}
for _,p in U(bQ)do
s.propNames[p.Name]=true
local Il,gU,c9=Bz(s.m,p)
if Il then
s.propInfo[p.Name]={att=Il,rel=gU,main=c9}
end
_j(BA,s,p,ad,mu)
local KT=p:GetAttribute("Stage")
local sz
for _,d in U(p:GetDescendants())do
if d:IsA(_T)then
sz=(sz or 0)+d.Size.Magnitude
end
end
local au=KT~=nil and("s".._d(KT))or(sz and _c("%.1f",sz))or nil
if(p.Name=="Sandwich"or p.Name=="Gingerbread"or KT~=nil)and au then
local st=s.propStage[p.Name]
if not st then
s.propStage[p.Name]={k=au,n=0,t=ad}
elseif st.k~=au then
st.k,st.n=au,st.n+1
end
end
end
local dn={}
local w5=false
for k,dv in _f(mu)do
local ot=dv.kind~="miss"or(ad-s.t0>=2.5 and ad-(s.missAt or-99)>=1.4)
dn[k]=(s.dn and s.dn[k]or 0)+(ot and 1 or 0)
w5=w5 or(ot and dv.kind=="miss")
end
s.missAt=w5 and ad or s.missAt
s.devs,s.dn=mu,dn
_j(zp,s,s.m)
_j(AU,s,s.m)
end
end
local function CL(ac,ad)
local ek,cd={},0
for _,s in U(ac)do
if ad-s.t0>5 and not s.dead then
cd=cd+1
end
end
for _,s in U(ac)do
for k in _f(s.ev)do
ek[k]=(ek[k]or 0)+1
end
end
for _,s in U(ac)do
local ag={}
for k,e in _f(s.ev)do
e.c=_e(e.c or 1,ek[k])
if ek[k]<=2 and e.lvl>=1 and not B.Leave(k,e,s.idle)then
local f=tO(k)
local pr,bC=B.Prec(f,e.lvl,s.idle,(e.id and(e.mag or 0)>=2)or B.Gone(k))
local L=pr>0 and _e(0,math.log(pr/_e(1-pr,.01))-DA)or 0
if ek[k]==2 then
L=L*.4
elseif cd>=3 and e.lvl==1 then
L=_e(L,B.Persist(k,f,e))
elseif L>.05 then
L=L+B.Rare(f,e.lvl,cd-1)
end
if L>.05 and(not ag[f]or L>ag[f].L or(L==ag[f].L and e.id and not ag[f].e.id))then
ag[f]={L=L,e=e,f=f,right=bC}
end
end
end
local aQ={}
for _,b in _f(ag)do
aQ[#aQ+1]=b
end
_t(aQ,function(a,b)
if a.L~=b.L then
return a.L>b.L
elseif(a.e.id~=nil)~=(b.e.id~=nil)then
return a.e.id~=nil
elseif(a.e.mag or 0)~=(b.e.mag or 0)then
return(a.e.mag or 0)>(b.e.mag or 0)
end
return a.f<b.f
end)
local L=(aQ[1]and aQ[1].L or 0)+.6*(aQ[2]and aQ[2].L or 0)+.3*(aQ[3]and aQ[3].L or 0)
if not aa.Ready.Old(s.m,s.t0,2)then
L=_l(L,1.2)
end
L=_l(L,5)
s.nf=#aQ
if L>.05 then
local p=1/(1+math.exp(-(DA+L)))
local d4=(p>=.88 and aQ[1].right>=3)and 3 or(p>=.42 and 2)or(p>=.13 and 1)or 0
local aL=aQ[1].e
if not aL.id and aQ[2]and aQ[2].e.id and aQ[2].L>=.7*aQ[1].L then
aL=aQ[2].e
end
s.view={tier=d4,p=p,L=L,why=aL.label,case=aL.id,kind=aQ[1].f,lvl=aQ[1].e.lvl}
else
s.view=nil
end
end
end
local rr=0
function B.Step(dt)
if not B.On or(cJ.lobbyNow and cJ.lobbyNow())then
return
end
local TT=B.t
TT.a,TT.b,TT.c=TT.a+dt,TT.b+dt,TT.c+dt
if TT.a<.1 then
return
end
local ad=_g()
if TT.a>.35 then
B.lagAt=ad
end
TT.a=0
if(not sf or B.tplFrom=="passengers")and ad-Ff>10 then
Ff=ad
EH()
if not next(ou)then
_j(function()
local aZ=aa.Info()
for _,e in _f(aZ)do
if _z(e)==_V and e.Id then
ou[_d(e.Id)]=_d(e.Name or e.Id)
end
end
end)
end
end
if not next(Ay)and ad-C9>15 then
C9=ad
xE()
end
local C=ab.Core
local ac=C and C.passengers and C.passengers()or{}
local bj=_v.CurrentCamera
local ok=cw()
local aC,bV={},{}
for _,m in U(ac)do
if m.Name~="Chaser"and m.Name~="Crawler"then
local s=nT(m,ad)
aC[m]=true
local av=m:GetAttribute(_4)
if av~=nil and av~="Dead"then
s.idle=_d(av)
end
local gw,Mf=aa.W and aa.W[m],aa.teamShot
if aa.dead(m)or(gw and gw.hit)or(Mf and Mf.m==m)then
s.dead=true
elseif not s.dead then
local c=bV[s.car]or{}
bV[s.car]=c
c[#c+1]=s
if ok then
CX(s,ad)
local K8,hD=_j(C8,s,m,ad,bj)
if K8 then
s.pendingPose=hD
else
B.fail,s.pendingPose=(B.fail or 0)+1,nil
B.lastFail=_d(hD)
end
local st=aa.Stand.Of(m)
if st and not s.stood then
s.stood=true
ev(s,"stand",2,st.dark and eP("Stood up in the dark","StandDark")or"Stood up from its seat",st.dark and"StandDark"or nil,3)
end
else
s.root0,s.ltp=nil,nil
end
end
end
end
if ok then
for _,cl in _f(bV)do
local pP=0
for _,s in U(cl)do
if s.pendingPose and s.anyOff then
pP=pP+1
end
end
for _,s in U(cl)do
if s.pendingPose then
if not s.stood then
_j(zG,s,s.pendingPose,ad,pP>=3)
end
s.pendingPose=nil
end
end
end
end
if ok and ad-(B.floatAt or-99)>=.2 then
B.floatAt=ad
for _,cl in _f(bV)do
_j(xo,cl,ad)
end
end
if ok and sf then
for m,s in _f(bf)do
if aC[m]and not s.hooked and not s.dead and aa.Ready.Old(m,s.t0,1)then
tF(s)
s.hooked=true
break
end
end
end
if TT.b<.5 then
return
end
TT.b=0
for m,s in _f(bf)do
if not aC[m]or not m.Parent then
lD(m,s)
end
end
for m,s in _f(B.gone)do
if ad-(s.goneAt or ad)>90 then
B.gone[m]=nil
end
end
if not ok then
for _,cl in _f(bV)do
CL(cl,ad)
end
return
end
for _,cl in _f(bV)do
local be=0
for _,s in U(cl)do
_j(Bj,s,s.m,bj)
if s.moved then
be=be+1
end
end
for _,s in U(cl)do
if be>=3 then
s.root0,s.moved=s.rel,nil
else
zy(s)
end
z4(s,s.m)
end
end
local b3={}
for _,cl in _f(bV)do
for _,s in U(cl)do
b3[#b3+1]=s
end
end
if#b3>=4 then
local GQ,Lx=_j(Ca,b3,ad)
if not GQ then
B.lastFail=_d(Lx)
end
end
local jY=0
for _,s in U(b3)do
if jY<2 and aa.Hot(s.m,ad)and aa.Ready.Old(s.m,s.t0,2)and sf then
jY=jY+1
s.sawAt=ad
tF(s)
end
end
local K0=_e(1,_N(#b3/3))
for _=1,K0 do
rr=rr%_e(1,#b3)+1
local s=b3[rr]
if s and s.sawAt~=ad and aa.Ready.Old(s.m,s.t0,2)and sf then
tF(s)
end
end
if TT.c>=1 then
TT.c=0
_j(Bo,b3,bj)
end
for _,cl in _f(bV)do
_j(uK,cl,ad)
_j(zE,cl,ad)
_j(An,cl,ad)
_j(z8,cl)
_j(Ak,cl,ad)
CL(cl,ad)
end
end
function B.View(m)
local s=bf[m]
return s and not s.dead and s.view or nil
end
function B.Clues(m)
local s,aw=bf[m]or B.gone[m],{}
for k,e in _f(s and s.ev or{})do
if e.lvl>=1 then
aw[#aw+1]=_c("%s=%d%s:%s",k,e.lvl,(e.c or 1)>=2 and("x"..e.c)or"",e.label)
end
end
_t(aw)
return aw,s
end
local function HK(s)
local av=_d(s.idle)
local n=0
for _ in _f(D.norm)do
n=n+1
end
for k,dv in _f(s.devs or{})do
local au=(_i(k,"^%a+:(.+)$")or k).."=".._d(dv.sig)
if D.norm[au]or n<3000 then
D.norm[au]=(D.norm[au]or 0)+1
n=n+1
end
end
for au,c in _f(s.chg)do
if c.n>=1 and c.t0<(s.cut or _A)then
D.dyn[au]=(D.dyn[au]or 0)+1
end
end
D.idleN[av]=(D.idleN[av]or 0)+1
local fl=aa.Float.at[s.m]
if fl and fl.g and not aa.Float.on[s.m]then
D.flo2=_z(D.flo2)==_V and D.flo2 or{}
local he=D.flo2[av]or{}
D.flo2[av]=he
local ar={}
for _,v in U({fl.g,fl.gl,fl.gr})do
for _,x in U({v.X,v.Y,v.Z})do
ar[#ar+1]=_p(x*100+.5)
end
end
ar[10]=fl.near and _p(fl.near*100+.5)or 0
ar[11]=fl.hold
he[#he+1]=ar
if#he>8 then
_u(he,1)
end
end
for nm in _f(s.propNames or{})do
local k=nm.."|"..av
D.idleProp[k]=(D.idleProp[k]or 0)+1
end
for nm,aZ in _f(s.propInfo or{})do
local k=nm.."|"..av
D.attach[k]=D.attach[k]or{}
D.attach[k][aZ.att]=(D.attach[k][aZ.att]or 0)+1
if aZ.rel and aZ.att~="none"then
local rk=nm.."|"..aZ.att.."|".._d(aZ.main).."|"..av
local q,p=oD(aZ.rel),aZ.rel.Position
local ac=D.rel[rk]or{}
D.rel[rk]=ac
local o2=false
for _,h in U(ac)do
if mY(q,{h[1],h[2],h[3],h[4]})<8 then
o2=true
end
end
if not o2 and#ac<6 then
ac[#ac+1]={_p(q[1]*1000)/1000,_p(q[2]*1000)/1000,_p(q[3]*1000)/1000,_p(q[4]*1000)/1000,_p(p.X*100)/100,_p(p.Y*100)/100,_p(p.Z*100)/100}
end
end
end
if s.inm then
local k=av.."|"..s.inm
D.idleAnim[k]=(D.idleAnim[k]or 0)+1
if s.spd then
local h=D.speed[s.inm]or{s.spd,s.spd,0}
D.speed[s.inm]={_l(h[1],s.spd),_e(h[2],s.spd),h[3]+1}
end
end
if s.unk then
D.animOK[s.unk]=true
end
for id in _f(s.snd or{})do
local k=av.."|"..id
D.snd[k]=(D.snd[k]or 0)+1
end
if s.idleId then
for ah,pv in _f(s.pv)do
if pv.n>=10 then
local k=s.idleId.."|"..ah
local v=D.val[k]or{ok=0,bad=0}
D.val[k]=v
if pv.good>=.8*pv.n then
v.ok=v.ok+1
elseif pv.bad>=.6*pv.n then
v.bad=v.bad+1
end
end
end
end
for nQ,hg in _f(s.samp)do
if _z(B.kfs[nQ])~=_V then
local t=D.tab[nQ]or{}
D.tab[nQ]=t
for fa,bs in _f(hg)do
local j=t[fa]or{}
t[fa]=j
for b,q in _f(bs)do
local e=j["b"..b]or{0,0,0,0,0,0}
j["b"..b]=e
local sg=1
if e[5]>=1 then
local gL=Bv({e[1],e[2],e[3],e[4]})
if gL[1]*q[1]+gL[2]*q[2]+gL[3]*q[3]+gL[4]*q[4]<0 then
sg=-1
end
e[6]=_l(45,_e((e[6]or 0)*.9,mY(q,gL)))
end
if e[5]>=50 then
for i=1,4 do
e[i]=e[i]*.98
end
else
e[5]=e[5]+1
end
for i=1,4 do
e[i]=_p((e[i]+sg*q[i])*1000)/1000
end
end
end
end
end
end
function B.Teach(tk,cz)
local function o1(k)
return k and(bf[k]or B.gone[k])
end
local function aK(s,cR,by)
by=by or 1
local aC={}
for k,e in _f(s.ev)do
if e.lvl>=1 and(e.c or 1)<=2 and e.t0<s.cut then
local f=tO(k)
if not aC[f]or e.lvl>aC[f]then
aC[f]=e.lvl
end
end
end
for f,jp in _f(aC)do
local au,ik=f..":"..jp,f.."|".._d(s.idle)
local K,I=D.kind[au]or{r=0,w=0},D.ki[ik]or{r=0,w=0}
D.kind[au],D.ki[ik]=K,I
K[cR],I[cR]=K[cR]+by,I[cR]+by
if K.r+K.w>60 then
K.r,K.w=K.r*.5,K.w*.5
end
end
return next(aC)~=nil
end
local ts=o1(tk)
if ts and not ts.taught then
ts.taught,ts.cut=true,ab.Ledger.Cut(tk)
local mF=aK(ts,"r")
B.last=mF and("The anomaly was ".._d(tk.Name)..": Blueprint had "..(ts.view and ts.view.why or"a weak clue"))or("The anomaly was ".._d(tk.Name)..": Blueprint saw nothing on it")
D.wagons=D.wagons+1
end
for _,k in U(cz or{})do
local s=o1(k)
if s and not s.taught and k~=tk then
s.taught,s.cut=true,ab.Ledger.Cut(k)
aK(s,"w",tk and 1 or 1.5)
_j(HK,s)
end
end
B.Save(true)
B.stats.notes=0
end
function B.Report()
local aG={}
aG[#aG+1]=_c("Passenger template: %s · prop templates read: %d · game animations known: %d",sf and(sf.n.." parts")or"not found yet (it loads in a run)",(function()
local n=0
for _,v in _f(xN)do
if v then
n=n+1
end
end
return n
end)(),(function()
local n=0
for _ in _f(Ay)do
n=n+1
end
return n
end)())
local vn=0
for _,v in _f(D.val)do
if(v.ok or 0)>=2 then
vn=vn+1
end
end
aG[#aG+1]=_c("Exact animation blueprints read: %d (failed %d) · joints confirmed against real passengers: %d · learned from %d answered wagons",B.stats.kfsOk,B.stats.kfsFail,vn,D.wagons)
local Fq,hq=B.stats.poses or 0,B.stats.flat or 0
aG[#aG+1]="Pose check: "..(Fq==0 and"no passengers watched yet"or(hq>Fq*.8 and"OFF, this executor or game does not show joint angles"or(iC()and"exact, using the game's own animations"or"comparing passengers with each other (the game's own animations are not confirmed yet)")))
local cq,gj={},{}
for f,K in _f(D.kind)do
local nm=_o(_o(f,":2$",""),":[13]$",function(x)
return x==":1"and" (weak)"or" (sure)"
end)
if K.r>=2 and K.r>=2*K.w then
cq[#cq+1]=_c("%s %d/%d",nm,_p(K.r+.5),_p(K.r+K.w+.5))
elseif K.w>=3 and K.w>2*K.r then
gj[#gj+1]=_c("%s (%d wrong)",nm,_p(K.w+.5))
end
end
_t(cq)
_t(gj)
aG[#aG+1]="Clue types that proved right in your games: "..(#cq>0 and _h(cq,", ")or"none yet")
aG[#aG+1]="Clue types it stopped trusting: "..(#gj>0 and _h(gj,", ")or"none")
if B.last then
aG[#aG+1]="Last: "..B.last
end
return _h(aG,"\n")
end
function B.Reset()
D=cF()
B.D=D
B.sess.ok,B.sess.bad,B.trustN={},{},nil
B.Save(true)
end
B.snap,B.tplOf,B.propsOf,B.TPL=aE,uF,iW,function()
return sf
end
return B
end)()
aa.wakes={}
aa.focus=_q({},{__mode="k"})
aa.Hot=function(m,ad)
return ad-(aa.focus[m]or-99)<4
end
aa.Wake=function(mI)
if#aa.wakes<8 then
_a(aa.wakes,_g()+mI)
end
end
aa.Woken=function()
local ad,JO=_g(),false
for i=#aa.wakes,1,-1 do
if aa.wakes[i]<=ad then
_u(aa.wakes,i)
JO=true
end
end
return JO
end
aa.Signals=(function()
local hB=game:GetService("HttpService")
local G={On=X.saved.sigOn~=false,file="FindTheAnomalyHub/signals.json",sus=_q({},{__mode="k"}),gone=_q({},{__mode="k"}),cars=_q({},{__mode="k"}),log={},t=0}
local bf=G.sus
local function cF()
return{v=1,N=0,A=0,novN=0,novA=0,n={},a={},u={},pose={},pk={},keys=0,rt={0,0},fr={}}
end
local D=cF()
_j(function()
if X.isfile and X.isfile(G.file)then
local t=hB:JSONDecode(X.readfile(G.file))
if _z(t)==_V and t.v==1 and _z(t.n)==_V and _z(t.a)==_V then
for k,v in _f(t)do
if _z(D[k])==_z(v)then
D[k]=v
end
end
end
end
end)
G.D=D
local pG=-99
function G.Save(ml)
if not X.writefile or not G.dirty or(not ml and _g()-pG<15)then
return
end
pG,G.dirty=_g(),false
_j(function()
if X.makefolder and X.isfolder and not X.isfolder(_1)then
X.makefolder(_1)
end
X.writefile(G.file,hB:JSONEncode(D))
end)
end
local function ej(v,n)
local s=_o(_d(v),"[%d%.]+","#")
s=_o(s,"[%c|~]","_")
return _r(s,1,n or 28)
end
G.clip=ej
local function cj()
local e=aa.event or"Off"
return e=="Off"and""or(e.."~")
end
local function uW(s)
local m,ad,ls,ts=s.m,_g(),aa.lastShot,aa.teamShot
return aa.dead(m)or(ls and ls.m==m and ad-ls.t<30)or(ts and ts.m==m and ad-ts.t<30)or(aa.lostAt and ad-aa.lostAt<12 and s.t0<aa.lostAt)or(aa.elimAt and ad-aa.elimAt<12 and s.t0<aa.elimAt)or false
end
local function jZ(s,au,ax,Ge)
local ad=_g()
if s.closed or uW(s)or(aa.eventAt and ad-aa.eventAt<1.5)or(cJ.lobbyNow and cJ.lobbyNow())then
return
end
local k=cj()..au
local e=s.keys[k]
if e then
e.n=e.n+1
if _b(k,"snd:",1,true)then
e.from=(e.from and ad-e.from<3)and e.from or ad
e.runs=e.from==ad and 1 or(e.runs or 1)+((ad-e.t>.06)and 1 or 0)
e.fast=_e(e.fast or 1,e.runs)
end
e.t=ad
return
end
local xz=_r(au,1,5)=="deep:"
if xz and(s.dk or 0)>=40 or s.nk>=160 then
return
end
if xz then
s.dk=(s.dk or 0)+1
else
s.nk=s.nk+1
end
e={n=1,t=ad,t0=ad,text=ax,w=Ge or 1}
s.keys[k]=e
if G.Known(k)then
G.Wake(s,k)
end
local c=G.cars[s.car]or{cnt={}}
G.cars[s.car],s.c=c,c
c.cnt[k]=(c.cnt[k]or 0)+1
end
local function ia(s,bM,fn)
s.cons[#s.cons+1]=bM:Connect(function(...)
if G.On then
_j(fn,...)
end
end)
end
local kh
local function mH(id)
if not kh or(not next(kh)and _g()-(G.animAt or-99)>15)then
kh,G.animAt={},_g()
_j(function()
for _,a in U((aa.RS or game:GetService("ReplicatedStorage")):GetDescendants())do
if a:IsA("Animation")then
kh[_i(_d(a.AnimationId),"%d%d%d%d+")or a.AnimationId]=a.Name
end
end
end)
end
return kh[id]
end
local v6={Stage=true,GestureUntil=true,Seed=true}
local Dn={Idle=true,IdleAnim=true,Seed=true,GestureUntil=true,Prop=true,BaseScale=true,RId=true,Stage=true,Year=true,Year2027=true,Year2028=true,Hat=true,Outfit=true,Skin=true}
local function A6(d,m)
local p=d.Parent
while p and p~=m do
if p:IsA(_Y)and p:GetAttribute("Prop")then
return p.Name
end
if p.Parent==m then
return p.Name
end
p=p.Parent
end
return"body"
end
function G.Wake(s,k)
aa.focus[s.m]=_g()
if not s.hot and aa.event=="Off"and not uW(s)then
s.hot=_g()
end
aa.Wake(0)
aa.Wake(_b(k,"anim:Act_",1,true)and .13 or .36)
end
local function ym(s,tr)
local id=tr.Animation and _i(_d(tr.Animation.AnimationId),"%d%d%d%d+")
if not id then
return
end
local nm=mH(id)
local bq=s.m:GetAttribute("IdleAnim")
if nm and nm==bq then
return
end
if nm and G.Swap("anim:"..nm)then
jZ(s,"anim:"..nm,"Moves like someone in another pose (".._o(nm,"^Idle_","").." instead of ".._o(_d(bq),"^Idle_","")..") now")
return
end
jZ(s,"anim:"..(nm or id),"Plays "..(nm and("the animation "..nm)or"an animation the game doesn't list")..", nobody else here does")
end
local function yo(s,d)
if d.IsPlaying then
jZ(s,"snd:"..ej(d.Name),"Makes the sound '"..d.Name.."', nobody else here does")
end
end
local function fc(s,d)
ia(s,d.Played,function()
jZ(s,"snd:"..ej(d.Name),"Makes the sound '"..d.Name.."', nobody else here does")
end)
_j(function()
ia(s,d:GetPropertyChangedSignal("Playing"),function()
yo(s,d)
end)
end)
yo(s,d)
end
local function m6(d)
return _b(d.Name,"FTAHub",1,true)~=nil or d:IsA("Highlight")or d:IsA("SelectionBox")or d:IsA("BillboardGui")
end
local function rW(s,d,b7)
local cE={}
for k,v in _f(d:GetAttributes())do
cE[k]=v
if not Dn[k]then
jZ(s,"has:"..b7.."."..ej(k)..(v==true and"=true"or""),_c("Has the attribute '%s' and nobody else does",k))
end
end
ia(s,d.AttributeChanged,function(k)
if v6[k]then
return
end
local v,KF=d:GetAttribute(k),cE[k]~=nil
cE[k]=v
if v=="Dead"then
return
end
local rq=(_z(v)=="boolean"or _z(v)==_Z)and("="..ej(v,20))or""
jZ(s,"attr:"..b7.."."..ej(k)..(KF and"~"or"+")..rq,_c("The game changed its '%s' and nobody else's",k),1.15)
end)
end
local function dI(m)
local t={}
for _,d in U(m:GetDescendants())do
if d:IsA("Motor6D")then
t[d.Name]=d
end
end
return t
end
local function gX(a,b)
local r=a:ToObjectSpace(b)
local _,w=r:ToAxisAngle()
return _C(_k(w)),(a.Position-b.Position).Magnitude
end
function G.Usual(s,d)
local up=d.Parent
if not up then
return true
end
local function aS(m)
local n=0
for _,q in U(m:GetDescendants())do
if q.Name==d.Name and q.ClassName==d.ClassName and q.Parent and(q.Parent.Name==up.Name or(up==s.m and q.Parent==m))then
n=n+1
end
end
return n
end
local bq=aS(s.m)
for m,o in _f(bf)do
if o~=s and o.car==s.car and m.Parent and aS(m)>=bq then
return true
end
end
return false
end
local function nT(m)
local s=bf[m]
if s then
return s
end
s={m=m,t0=_g(),car=m.Parent,keys={},nk=0,cons={},seenTr=_q({},{__mode="k"})}
local eX=true
for o,q in _f(bf)do
if o~=m and q.car==s.car and o.Parent==s.car then
eX=false
break
end
end
if eX then
G.cars[s.car]=nil
end
bf[m]=s
_j(rW,s,m,"")
_j(function()
s.base={}
s.rig=dI(m)
for n,d in _f(s.rig)do
s.base[n]=d.C0
end
end)
for _,d in U(m:GetDescendants())do
if not m6(d)then
if d:IsA("Sound")then
_j(fc,s,d)
elseif d:IsA(_Y)or d.Parent==m then
_j(rW,s,d,ej(d.Name))
elseif d:IsA(_T)and(s.parts or 0)<60 then
s.parts=(s.parts or 0)+1
ia(s,d.AttributeChanged,function(k)
if not v6[k]then
jZ(s,"deep:attr."..ej(d.Name).."."..ej(k),_c("The game changed '%s' on its %s only",k,d.Name))
end
end)
end
end
end
ia(s,m.DescendantAdded,function(d)
if m6(d)then
return
end
if d:IsA("Sound")then
fc(s,d)
end
if not aa.Ready.Old(m,s.t0,1)then
return
end
if d:IsA("JointInstance")or d:IsA("WeldConstraint")or d:IsA("Attachment")or d:IsA("Animation")or G.Usual(s,d)then
return
end
jZ(s,"add:"..d.ClassName..":"..A6(d,m).."/"..ej(d.Name),_c("A %s appeared on it (%s)",d.ClassName,d.Name))
end)
_j(function()
s.did=m:GetAttribute(_4)
ia(s,m:GetAttributeChangedSignal(_4),function()
local v=m:GetAttribute(_4)
if v and s.did and v~=s.did and v~="Dead"then
s.swap=aa.event=="Off"and{_g(),"Switched from ".._d(s.did).." to ".._d(v)}or nil
end
s.did=v or s.did
end)
end)
ia(s,m.DescendantRemoving,function(d)
if not aa.Ready.Old(m,s.t0,1)or m6(d)or d:IsA("JointInstance")or d:IsA("Attachment")or not m.Parent or d:IsA("Sound")then
return
end
local sp=A6(d,m)
task.defer(function()
if m.Parent and m:IsDescendantOf(_v)then
jZ(s,"del:"..d.ClassName..":"..sp.."/"..ej(d.Name),sp=="body"and"Something on it disappeared ("..d.Name..")"or"Its ".._m(sp).." lost its "..d.Name)
end
end)
end)
_j(function()
for _,tg in U(game:GetService("CollectionService"):GetTags(m))do
jZ(s,"tag:"..ej(tg),"The game tagged it '"..tg.."' and nobody else")
end
end)
return s
end
local function lD(m,s)
for _,c in U(s.cons)do
_j(function()
c:Disconnect()
end)
end
s.cons,s.goneAt={},_g()
bf[m],G.gone[m]=nil,s
end
function G.Remote(ah,m,g3)
local s=bf[m]
if not s or not G.On then
return
end
local k="rem:"..ej(ah)
jZ(s,k,_c("The game sent '%s' about it only",ah),1.25)
for i,t in U(g3 and g3.flags or{})do
if i<=8 then
jZ(s,"deep:msg."..ej(ah).."."..ej(t,40),_c("The game sent '%s %s' about it only",ah,t))
end
end
local n=0
for _,t in U(g3 or{})do
t=_d(t)
if#t>=2 and#t<=40 and t~=m.Name and not aa.BODY[t]and n<3 then
n=n+1
jZ(s,k..":"..ej(t,24),_c("The game sent '%s %s' about it only",ah,_r(t,1,24)),1.25)
end
end
end
function G.Tags(s)
for _,tg in U(game:GetService("CollectionService"):GetTags(s.m))do
s.tags=s.tags or{}
if not s.tags[tg]then
s.tags[tg]=true
jZ(s,"deep:tag."..ej(tg),"The game tagged it '"..tg.."' and nobody else")
end
end
end
function G.Change(m,au)
local s=bf[m]
if s and G.On then
jZ(s,"chg:"..ej(au,60),"Its ".._o(_o(au,"^P:",""),"|"," ").." changed, nobody else's did")
end
end
local y2=_q({},{__mode="k"})
local function Ew(a6)
local cA=a6 and a6.Parent
if not cA or y2[cA]then
return
end
y2[cA]=true
local t0=_g()
_a(aj,cA.DescendantAdded:Connect(function(d)
if not G.On or _g()-t0<3 or aa.event~="Off"or m6(d)or d:IsDescendantOf(a6)then
return
end
if not(d:IsA(_T)or d:IsA("Sound")or d:IsA(_2)or d:IsA("Light"))then
return
end
local at=d:IsA(_T)and d or d:FindFirstAncestorWhichIsA(_T)
if not at then
return
end
task.defer(function()
local ag,bd,aO=nil,_A,_A
for m,s in _f(bf)do
local h=s.car==a6 and m:FindFirstChild(_W)
if h then
local x=(h.Position-at.Position).Magnitude
if x<bd then
ag,bd,aO=s,x,bd
elseif x<aO then
aO=x
end
end
end
if ag and bd<3 and aO>bd+1.5 then
jZ(ag,"near:"..d.ClassName..":"..ej(d.Name),_c("Something appeared right at it (%s)",d.Name))
end
end)
end))
end
local function iU(k)
return D.n[k]or 0,D.a[k]or 0,D.u[k]or 0
end
local function MU(k)
local n,a,u=iU(k)
local nn=n+.4*u
if nn+a==0 then
local pn,pa=(D.novN+1)/(D.N+2),(D.novA+1)/(D.A+3)
return _B(math.log(pa/pn),0,3.5),true
end
local v=math.log(((a+.3)/(D.A+2))/((nn+.3)/(D.N+3)))
if a==0 then
v=_l(0,v)
end
return _B(v,-2,4),false
end
G.AnimName=mH
function G.Swap(k)
return _i(k,"^anim:Idle_")~=nil and k~="anim:Idle_Still"
end
function G.Known(k)
return G.Swap(k)or _b(k,"^anim:Act_HeadTurn[LR]$")~=nil or k=="anim:Act_ArmBend"or k=="anim:Act_LongNeck"or _b(k,"BoneCrack",1,true)~=nil or _b(k,"AfterglowShell",1,true)~=nil or _b(k,"GlitchStinger",1,true)~=nil or _b(k,"snd:PageTurn",1,true)~=nil or _b(k,"BackFace",1,true)~=nil
end
function G.Noise(k)
if _b(k,"[Pp]ing")and _b(k,"rem:",1,true)or _b(k,"RId",1,true)or _b(k,"PenClick",1,true)or _b(k,"MainOff",1,true)or _b(k,"snd:Bite",1,true)or _b(k,"snd:Scribble",1,true)or(_b(k,"NearEq",1,true)and not _b(k,":Head/NearEq",1,true))then
return true
end
return false
end
function G.Joint(k)
return _i(k,"^chg:.-(%a+)_C#$")
end
local hg={at=-1}
function G.Joints()
if hg.at~=D.A+D.N then
hg={at=D.A+D.N,a=0,n=0}
for _,q in U({{D.a,"a"},{D.n,"n"},{D.u,"n"}})do
for k,c in _f(q[1])do
hg[q[2]]=hg[q[2]]+(G.Joint(k)and c or 0)
end
end
end
return hg.a,hg.n
end
local E8={Neck="Its head sits wrong on its neck",Waist="Its upper body is twisted",Root="Its whole body leans the wrong way",Shoulder="Its %s arm is bent strangely at the shoulder",Elbow="Its %s elbow is bent strangely",Wrist="Its %s hand is twisted",Hip="Its %s leg is bent strangely at the hip",Knee="Its %s knee is bent strangely",Ankle="Its %s foot is twisted"}
local Km={Neck="Its head has moved away from its body",Shoulder="Its %s arm is out of its shoulder",Elbow="Its %s arm is too long",Wrist="Its %s hand is away from its arm",Hip="Its %s leg is out of place",Knee="Its %s leg is too long",Ankle="Its %s foot is away from its leg"}
local uk={Head="head",UpperTorso="body",LowerTorso="body",HumanoidRootPart="body"}
for _,sd in U({"Left","Right"})do
for _,q in U({{"UpperArm","arm"},{"LowerArm","arm"},{"Hand","arm"},{"UpperLeg","leg"},{"LowerLeg","leg"},{"Foot","leg"}})do
uk[sd..q[1]]=q[2]
end
end
local LW={["chg:head:Scale"]=2,["chg:head:Transparency"]=3,["chg:arm:Size"]=2,["chg:arm:Transparency"]=2,["add:Part:self"]=11,["add:Frame:self"]=6,["chg:head:Color"]=3}
local KL={
["chg:head:Scale"]="Its head changes size",["chg:head:Transparency"]="Its face fades or flashes",["chg:head:Texture"]="Its face changed",["chg:head:Color"]="Its head changed colour",
["chg:arm:Size"]="Its arm changes length",["chg:arm:Transparency"]="Part of its arm vanished",["chg:leg:Size"]="Its leg changes length",["chg:leg:Transparency"]="Part of its leg vanished",["chg:body:Transparency"]="Part of its body vanished",
["chg:Bag:Size"]="Its bag changes size (Breathing Luggage)",["chg:Snowman:Transparency"]="Its toy snowman changed (Pocket Snowman)",["chg:Snowman:Enabled"]="Its toy snowman changed (Pocket Snowman)",
["add:Part:self"]="Something new appeared on its body",["add:Frame:self"]="A second face appeared on it",["add:ParticleEmitter:self"]="Something is coming off it, like breath or smoke",
}
function G.Fam(k)
if _b(k,"~",1,true)or G.Noise(k)then
return nil
end
local at,dS=_i(k,"^chg:P?:?(.+)_(%u%a+)$")
if at then
local cY=_i(at,"^[^/]+")
return"chg:"..(uk[cY]or cY)..":"..dS,cY
end
local xA,on=_i(k,"^add:(%a+):([^/]+)/")
if xA and xA~="Sound"and xA~=_Y and xA~="WeldConstraint"and xA~="EqualizerSoundEffect"and xA~="Decal"then
return"add:"..xA..":"..((uk[on]or on=="body")and"self"or on),on
end
end
local fT={at=-1,a={},n={}}
function G.Fams()
if fT.at~=D.A+D.N then
fT={at=D.A+D.N,a={},n={}}
for f,c in _f(LW)do
fT.a[f]=c
end
for _,q in U({{D.a,"a",1},{D.n,"n",1},{D.u,"n",.4}})do
for k,c in _f(q[1])do
local f=G.Fam(k)
if f then
fT[q[2]][f]=_e(fT[q[2]][f]or 0,c*q[3])
end
end
end
end
return fT.a,fT.n
end
function G.Kind(s,c)
if D.N<40 or not aa.Ready.Old(s.m,s.t0,1)then
return nil
end
local a,n=G.Fams()
local ag,au,Mr=nil,nil,{}
for _,o in _f(bf)do
if o~=s and o.car==s.car then
for k in _f(o.keys)do
local f=G.Fam(k)
if f then
Mr[f]=true
end
end
end
end
for k,e in _f(s.keys)do
local f,b7=G.Fam(k)
if f and not Mr[f]and(n[f]or 0)==0 and(a[f]or 0)>=1 and(c.cnt[k]or 1)==1 and _g()-e.t0>.4 then
local v=(a[f]>=2 and 2.3 or 1.3)+(KL[f]and .05 or 0)
if not ag or v>ag[1]or(v==ag[1]and f<au)then
local fE=_m(_d(b7))
ag,au={v,G.Say(k)or KL[f]or(uk[b7]and _c("Something about its %s changed",uk[b7]))or(_r(f,1,4)=="add:"and _c("Something new appeared on its %s",fE))or _c("Its %s changed",fE),"kind:"..f},f
end
end
end
return ag
end
function G.Bent(s,ah)
s.rig=s.rig or dI(s.m)
local j=s.rig[ah]
if not(j and j.Parent)then
s.rig=nil
return nil
end
local c,lO,cv=j.C0,0,0
local b=s.base and s.base[ah]
if b then
lO,cv=gX(b,c)
end
local nd,no=_A,_A
for _,o in _f(bf)do
if o~=s and o.car==s.car then
o.rig=o.rig or dI(o.m)
local q=o.rig[ah]
if q and q.Parent then
local d,p=gX(q.C0,c)
nd,no=_l(nd,d),_l(no,p)
end
end
end
lO,cv=_e(lO,nd<_A and nd or 0),_e(cv,no<_A and no or 0)
s.most=s.most or{}
local w=s.most[ah]or{0,0}
s.most[ah]=w
w[1],w[2]=_e(w[1],lO),_e(w[2],cv)
local m9=0
for k in _f(s.keys)do
m9=m9+(G.Joint(k)and 1 or 0)
end
if w[1]<(m9>=3 and 15 or 25)and w[2]<.22 then
return nil
end
local ba=_i(ah,"^Left")and"left"or"right"
local aR=_o(_o(ah,"^Left",""),"^Right","")
local t=w[1]<25 and Km[aR]or E8[aR]or Km[aR]
return t and _c(t,ba),w[1]/25+w[2]/.22
end
function G.Fact(s)
local m=s.m
local q=aa.Labels.Of(m)[1]
if q then
return 4.4,q.text.." ("..q.name..")","label:"..q.k
end
local c=G.cars[s.car]or{cnt={}}
if aa.event~="Off"then
return nil
end
local sJ,fa,bq=0,nil,nil
for k,e in _f(s.keys)do
if(c.cnt[k]or 1)==1 and _g()-e.t0>.4 then
sJ=sJ+((k=="chg:Head_Color"or k=="chg:LeftHand_Color"or k=="chg:RightHand_Color")and 1 or 0)
fa=fa or G.Joint(k)
if(D.n[k]or 0)+(D.u[k]or 0)==0 then
bq=(_i(k,"^add:Model:.+/Model$")and{2.3,"Something was put into its things (Carry-On)",k})or(_i(k,"^add:ViewportFrame:Phone/")and{2.6,"You are on its phone screen (Live Feed)",k})or bq
end
end
end
if bq then
return bq[1],bq[2],bq[3]
end
for k,e in _f(s.keys)do
if(e.fast or 0)>=5 and D.N>=40 then
local aM=(D.fast or{})[k]or 1
for _,o in _f(bf)do
aM=_e(aM,o~=s and o.car==s.car and o.keys[k]and o.keys[k].fast or 0)
end
if e.fast>=2*aM+1 then
return 2.6,"It repeats the same sound over and over",k.."*"
end
end
end
if sJ>=2 then
return 2.3,"Its skin changed colour (Cold Skin)","skin"
end
if fa then
local a,n=G.Joints()
local aC,e3=nil,0
for k in _f(a>=3 and n==0 and s.keys or{})do
local j=(c.cnt[k]or 1)==1 and G.Joint(k)
if j then
local ax,v=G.Bent(s,j)
if ax and(v>e3 or(v==e3 and ax<aC))then
aC,e3=ax,v
end
end
end
if aC then
return 2.6,aC,"joint"
end
end
if aa.Float.on[s.m]then
return 2.6,"Its book or paper floats away from its hands (Weightless Read)","float"
end
if aa.Burst.on[s.m]then
return aa.Burst.small[s.m]and 2.2 or 3.2,"It jerks about in all directions (The Twitcher)","burst"
end
if s.m:GetAttribute(_4)=="Watch"and aa.Signals.Watchless(s)then
return 2.6,"Checks the time without a watch (Phantom Watch)","nowatch"
end
local pf=aa.Novel and aa.Novel.flagged and aa.Novel.flagged[s.m]
if pf and pf.str>=aa.Novel.LIKELY and(pf.kind=="year"or(pf.kind=="propstate"and _b(_d(pf.sig),"/food",1,true)))then
return pf.str>=aa.Novel.RED and 2.6 or 1.6,pf.kind=="year"and"Shows a different year from everyone else (Wrong Year)"or"It keeps biting, but the food never gets smaller",pf.kind=="year"and"year"or"food"
end
if s.seat then
return s.seat=="up"and 2.4 or 2.6,s.seat=="up"and"Sits higher than everyone else (Levitator)"or"It is in another seat now (Seat Thief)","seat"..s.seat
end
local ak=G.Kind(s,c)
if ak then
return ak[1],ak[2],ak[3]
end
end
function G.OwnAnim(m)
local s,av,mF=bf[m],m:GetAttribute(_4),false
if not s or _z(av)~=_Z or av=="Dead"then
return false
end
for tr in _f(s.seenTr)do
local a=tr.Animation
local n=a and mH(_i(_d(a.AnimationId),"%d%d%d%d+")or"")
if not n or _b(n,"Idle_"..av,1,true)~=1 then
return false
end
mF=true
end
return mF
end
function G.Watchless(s)
local a=_d(s.m:GetAttribute("IdleAnim")or"Idle_Watch")
if aa.watchProp and not D.watch then
D.watch,G.dirty=true,true
end
return(a=="Idle_Watch"or(a=="Idle_Still"and D.watch==true))and aa.Ready.Old(s.m,s.t0,4)and not s.m:FindFirstChild("Watch",true)
end
function G.Counts(k)
if G.Noise(k)then
return false
end
if G.Known(k)then
return true
end
if(D.a[k]or 0)>=2 and(D.n[k]or 0)==0 and(_b(k,"rem:",1,true)or _b(k,"snd:",1,true))then
return true
end
if(D.a[k]or 0)>=(D.N>=60 and 2 or 3)and(D.n[k]or 0)==0 then
return true
end
if not G.ids and aa.Result then
G.ids={}
for id,ah in _F(aa.Result.TIPS,"([^|]+)|([^|]+)|[^|]+|")do
for _,w in U({id,(_o(ah,"[^%w]",""))})do
if#w>=6 and _m(w)~="follower"and _m(w)~="theambush"then
G.ids[_m(w)]=true
end
end
end
end
local kd,dQ=_i(_i(k,"[^~]*$"),"^(%a+):(.*)$")
if kd=="chg"or kd=="add"or kd=="del"or kd=="near"then
return false
end
for w in _F(_m(dQ or""),"%w+")do
if G.ids and G.ids[w]then
return true
end
end
return kd=="snd"and aa.Reader~=nil and aa.Reader.Spooky(dQ)or false
end
function G.Pose(m)
return _d(m:GetAttribute("IdleAnim")or m:GetAttribute(_4)or"?")
end
function G.Odd(s,k,e)
if G.Noise(k)then
return false
end
if not(_b(k,"snd:",1,true)or _b(k,"rem:",1,true))or _g()-e.t0<1 or(D.a[k]or 0)<1 then
return false
end
local ps=G.Pose(s.m)
return(D.pose[ps]or 0)>=20 and not D.pk[ps.."|"..k]and(D.n[k]or 0)<=.05*D.N
end
function G.New(s,k,e)
if G.Noise(k)then
return false
end
local kd=_i(_i(k,"[^~]*$"),"^(%a+):")
if not(kd=="snd"or kd=="anim"or kd=="rem")or _b(k,"anim:Act_",1,true)or _g()-e.t0<1 or(D.n[k]or 0)+(D.u[k]or 0)>0 then
return false
end
return((D.pose or{})[G.Pose(s.m)]or 0)>=12 or(kd=="rem"and D.N>=20)
end
local Au={{"anim:Act_ArmBend","Its arm bends the wrong way (Backhand)"},{"anim:Act_LongNeck","Its neck stretches (The Stretcher)"},{"anim:Act_HeadTurn","It turns its head all the way round (Owl Neck)"},{"BoneCrack","Its bones crack"},{"GlitchStinger","It makes a glitch sound"},{":Head/NearEq","A strange sound comes from its head"},{"AfterglowShell","See-through copies of its body (Afterglow)"},{"BackFace","A face on the back of its head (Back of the Head)"},{"PageTurn","Its pages turn by themselves (Self-Reading Paper)"},{"Whisper","It whispers (The Murmur)"},{"/face","A second face appeared"},{"FaceLines","A second face appeared"},{"CupFlip","Its cup is upside down (Upside Cup)"}}
function G.Say(k,ax)
for _,q in U(Au)do
if _b(k,q[1],1,true)then
return q[2]
end
end
return ax
end
function G.Swapped(m)
local s=bf[m]
return s and s.swap and s.swap[1]-s.t0>2 and s.swap[2]or nil
end
function G.View(m)
local s=bf[m]
if not s or not G.On then
return nil
end
local fl,ft,fk=G.Fact(s)
if fl then
local ak=_i(fk,"^[^:]*:?[^:/]*")
s.said=s.said or{}
s.said[ak]=s.said[ak]or _g()
local r=D.fr[ak]
if fl>=2.2 and r and r[1]>=3 and r[2]==0 then
fl=_e(fl,4.2)
end
return{L=fl,why=ft,seen=3,key=fk,proven=fl>4,n=1,official=true}
end
local c=G.cars[s.car]
local ac={}
for k,e in _f(s.keys)do
local ek=c and c.cnt[k]or 1
if ek==1 and G.Counts(k)then
local v,pQ=MU(k)
if pQ then
v=v*_l(1,D.N/30)
if _b(k,"rem:",1,true)or _b(k,"attr:",1,true)then
v=_e(v,_b(k,"rem:",1,true)and(D.N<15 and .8 or 1.3)or .6)
end
if e.spooky==nil then
local kd,dQ=_i(_i(k,"[^~]*$"),"^(%a+):(.*)$")
e.spooky=aa.Reader~=nil and(kd=="snd"or kd=="rem"or kd=="attr"or kd=="anim")and aa.Reader.Spooky(dQ)or false
end
v=(e.spooky or G.Known(k))and _e(v,1.9)or v
if _g()-e.t0<(G.Known(k)and(_b(k,"anim:Act_",1,true)and .12 or .35)or 1)then
v=0
end
end
v=v*(v>0 and e.w or 1)
if v>.3 then
ac[#ac+1]={v=v,e=e,k=k,a=D.a[k]or 0,n=(D.n[k]or 0)}
end
elseif ek==1 and(G.New(s,k,e)or G.Odd(s,k,e))then
ac[#ac+1]={v=.4,e={text="Something no normal passenger did in this pose: "..e.text,w=1,t0=e.t0},k=k,a=D.a[k]or 0,n=0,hint=true}
end
end
if#ac==0 then
return nil
end
_t(ac,function(p,q)
return p.v==q.v and p.k<q.k or p.v>q.v
end)
local aM=ac[1]
local L=aM.v+.5*(ac[2]and ac[2].v or 0)
if aM.hint then
L=aM.a>=2 and 1.3 or(_b(aM.k,"rem:",1,true)and .8 or .4)
end
local k3=aM.a>=3 and aM.n==0
if not G.ids and aa.Result then
G.ids={}
for id,ah in _F(aa.Result.TIPS,"([^|]+)|([^|]+)|[^|]+|")do
for _,w in U({id,(_o(ah,"[^%w]",""))})do
if#w>=6 and _m(w)~="follower"and _m(w)~="theambush"then
G.ids[_m(w)]=true
end
end
end
end
local pO=false
for _,x in U(ac)do
for w in _F(_m(x.k),"%w+")do
pO=pO or(G.ids~=nil and G.ids[w]==true)
end
end
L=_l(L,k3 and 4.6 or 2.6)
return{L=L,why=G.Say(aM.k,aM.e.text),seen=aM.a,key=aM.k,proven=k3,n=#ac,official=pO}
end
local function xc(s)
local c,aw=s.c or G.cars[s.car],{}
for k in _f(s.keys)do
aw[k]=c and c.cnt[k]or 1
end
return aw
end
G.keysOf=xc
local function b4(Kz,k)
if Kz[k]==nil and Kz~=D.a then
if D.keys>=5000 then
return
end
D.keys=D.keys+1
end
Kz[k]=(Kz[k]or 0)+1
end
function G.Teach(tk,cz)
local function o1(m)
return m and(bf[m]or G.gone[m])
end
for _,m in U(cz or{})do
local s=o1(m)
if s and not s.taught and m~=tk then
s.taught=true
for ak in _f(s.said or{})do
D.fr[ak]=D.fr[ak]or{0,0}
D.fr[ak][2]=D.fr[ak][2]+1
end
local pQ=false
for k,ek in _f(xc(s))do
local n,a,u=iU(k)
if ek==1 and n+a+u==0 then
pQ=true
end
end
local ps=G.Pose(m)
D.fast=D.fast or{}
for k,e in _f(s.keys)do
if e.fast then
D.fast[k]=_e(D.fast[k]or 1,e.fast)
end
b4(D.n,k)
if _b(k,"snd:",1,true)or _b(k,"rem:",1,true)then
D.pk[ps.."|"..k]=(D.pk[ps.."|"..k]or 0)+1
end
end
D.pose=D.pose or{}
D.pose[ps]=(D.pose[ps]or 0)+1
D.N,D.novN=D.N+1,D.novN+(pQ and 1 or 0)
end
end
local s=o1(tk)
if s and not s.taught then
s.taught=true
local pQ=false
local nF=ab.Ledger and ab.Ledger.Cut(tk)or _A
for ak,at in _f(s.said or{})do
if at<nF then
D.fr[ak]=D.fr[ak]or{0,0}
D.fr[ak][1]=D.fr[ak][1]+1
end
end
for k,ek in _f(xc(s))do
local n,a,u=iU(k)
if ek==1 and n+a+u==0 and s.keys[k].t0<nF then
pQ=true
end
if ek==1 and s.keys[k].t0<nF then
b4(D.a,k)
end
end
D.A,D.novA=D.A+1,D.novA+(pQ and 1 or 0)
end
G.dirty=true
G.Save(true)
end
function G.Close(ac)
for _,m in U(ac or{})do
local s=bf[m]or G.gone[m]
if s and not s.taught then
s.taught=true
for k in _f(s.keys)do
b4(D.u,k)
end
G.dirty=true
end
end
end
local E0={Pole=true,Ceiling=true,WindowLean=true}
local function lj(v)
_t(v)
return v[_N(#v/2)]
end
function G.Seats(aC,ad)
local cS={}
for m in _f(aC)do
local s=bf[m]
if s and(not s.hrp or s.hrp.Parent~=m)then
s.hrp=m:FindFirstChild(_U)
end
if s and s.hrp and not aa.dead(m)and m:GetAttribute(_4)~="Dead"then
cS[s.car or m]=cS[s.car or m]or{}
_a(cS[s.car or m],s)
elseif s then
s.pos0,s.off,s.upAt=nil,nil,nil
end
end
for _,l in _f(cS)do
local xs,zs,ys,be,zY={},{},{},{},{}
for _,s in U(l)do
local p=s.hrp.Position
if aa.event~="Off"then
s.pos0=nil
elseif not s.pos0 and aa.Ready.Old(s.m,s.t0,1)then
s.pos0=p
end
if s.pos0 then
xs[#xs+1],zs[#zs+1]=p.X-s.pos0.X,p.Z-s.pos0.Z
end
s.up=E0[_d(s.m:GetAttribute(_4))]
if not s.up then
ys[#ys+1]=p.Y
end
end
local dx,dz,y=lj(xs),lj(zs),lj(ys)
for _,s in U(l)do
local p=s.hrp.Position
if s.pos0 and#xs>=3 and _x(p.X-s.pos0.X-dx,0,p.Z-s.pos0.Z-dz).Magnitude>(s.up and 2.6 or 1.3)then
be[#be+1]=s
else
s.off=nil
end
if y and not s.up and _k(p.Y-y)>.12 then
zY[#zY+1]=s
else
s.upAt=nil
end
end
if#be==1 then
local s=be[1]
s.off=s.off or ad
if ad-s.off>=.6 then
s.seat="moved"
end
end
local h=zY[1]
if#zY==1 and#ys>=3 and aa.Ready.Old(h.m,h.t0,2)and h.hrp.Position.Y-y>.35 and h.hrp.Position.Y-y<3 and aa.event=="Off"then
h.upAt=h.upAt or ad
if ad-h.upAt>=.5 then
h.seat=h.seat or"up"
end
end
end
end
local xZ,fY=_q({},{__mode="k"}),{n=0}
local function wF(b7,au,v)
if not G.On or not aa.inRun()then
return
end
local cA=ab.WagonStart
if fY.car~=cA then
fY={car=cA,n=0}
end
local id=b7.."."..ej(au)
local n=(fY[id]or 0)+1
fY[id]=n
if n>4 then
return
end
local hX=nil
for m,s in _f(bf)do
if(_J(v)==_X and(v==m or v:IsDescendantOf(m)))or(_z(v)==_Z and#m.Name>=6 and _b(v,m.Name,1,true))then
if hX then
hX=nil
break
end
hX=s
end
end
if hX then
jZ(hX,"ref:"..id,"The game points at it only ("..au..")")
end
if fY.n<80 and ab.Film and ab.Film.World then
fY.n=fY.n+1
ab.Film.World(id,_J(v)==_X and v.Name or v)
end
end
local function h4(d,b7)
if xZ[d]then
return
end
xZ[d]=true
_j(function()
_a(aj,d.AttributeChanged:Connect(function(k)
_j(wF,b7,k,d:GetAttribute(k))
end))
end)
if d:IsA("ValueBase")then
_j(function()
_a(aj,d.Changed:Connect(function(v)
_j(wF,b7,d.Name,v)
end))
end)
end
end
local xY=-99
function G.World()
if _g()-xY<5 then
return
end
xY=_g()
h4(_v,"world")
_j(function()
h4(game:GetService("Lighting"),"light")
end)
for _,p in U(game:GetService("Players"):GetPlayers())do
h4(p,p==af and"me"or"player")
end
local rs=aa.RS or game:GetService("ReplicatedStorage")
h4(rs,"store")
if not xZ.rs then
xZ.rs=true
local n=0
for _,d in U(rs:GetDescendants())do
if n<200 and(d:IsA("ValueBase")or d:IsA("Folder")or d:IsA("Configuration"))then
n=n+1
h4(d,"store/"..ej(d.Name))
end
end
end
local cS={}
for _,s in _f(bf)do
local cA=s.car and s.car.Parent
if cA and cA~=_v and cA~=game and not cS[cA]then
cS[cA]=true
h4(cA,"car")
h4(s.car,"car/"..ej(s.car.Name))
local n=0
for _,d in U(cA:GetChildren())do
if n<40 and d~=s.car then
n=n+1
h4(d,"car/"..ej(d.Name))
end
end
end
end
end
function G.React(m,d4)
local s=bf[m]
if s and d4>=2 and not s.told then
s.told=true
if s.hot then
D.rt[1],D.rt[2],G.dirty=D.rt[1]+1,D.rt[2]+_l(5,_g()-s.hot),true
end
end
end
function G.Step(dt)
G.t=G.t+dt
if not G.On or G.t<.2 or(cJ.lobbyNow and cJ.lobbyNow())then
return
end
G.t=0
G.beat=((G.beat or 0)+1)%5
G.slow=G.beat==0
local C=ab.Core
local aC={}
for _,m in U(C and C.passengers and C.passengers()or{})do
if m.Name~="Chaser"and m.Name~="Crawler"then
aC[m]=true
local s=nT(m)
Ew(s.car)
local an=s.an
if not(an and an.Parent)then
local h=m:FindFirstChildOfClass("Humanoid")
an=h and h:FindFirstChildOfClass("Animator")
s.an=an
if an then
_j(function()
ia(s,an.AnimationPlayed,function(tr)
local id=tr.Animation and _i(_d(tr.Animation.AnimationId),"%d%d%d%d+")
local nm=id and mH(id)
if nm and _r(nm,1,4)=="Act_"and not s.seenTr[tr]then
s.seenTr[tr]=true
ym(s,tr)
end
end)
end)
end
end
if G.slow then
_j(G.Tags,s)
end
for _,tr in U(an and an:GetPlayingAnimationTracks()or{})do
if not s.seenTr[tr]then
s.seenTr[tr]=true
_j(ym,s,tr)
end
end
end
end
_j(G.Seats,aC,_g())
_j(G.World)
for m,s in _f(bf)do
if not aC[m]then
lD(m,s)
end
end
for m,s in _f(G.gone)do
if _g()-s.goneAt>90 then
G.gone[m]=nil
end
end
G.Save()
end
function G.Top(n)
local aQ={}
for k,a in _f(D.a)do
local nn=D.n[k]or 0
local v=(a+.3)/(D.A+2)/((nn+.3)/(D.N+3))
if a>=1 and v>1.5 then
aQ[#aQ+1]={k=k,a=a,n=nn,v=v*_l(3,a)}
end
end
_t(aQ,function(p,q)
return p.v==q.v and p.k<q.k or p.v>q.v
end)
local aw={}
for i=1,_l(n or 12,#aQ)do
aw[i]=_c("%s: %d anomalies, %d normal",aQ[i].k,aQ[i].a,aQ[i].n)
end
return aw
end
function G.Report()
local aM=G.Top(10)
return _c("Learned from %d anomalies and %d normal passengers (%d different signals).\n%s",D.A,D.N,D.keys,#aM>0 and("Signals anomalies give and normal passengers don't: ".._h(aM," · "))or"No signal has given an anomaly away yet. It starts to trust rare signals after about 30 normal passengers.")
end
function G.Reset()
D=cF()
G.D,G.dirty=D,true
G.Save(true)
end
return G
end)()
aa.Exp=(function()
local hB=game:GetService("HttpService")
local E={On=X.saved.expOn~=false,loops={},gone=_q({},{__mode="k"})}
local S={Detect=true,Learn=true}
local wc={}
local iS=_q({},{__index=function(_,k)
if k=="event"then
return aa.event or"Off"
elseif k=="eventAt"then
return aa.eventAt
elseif k=="lostAt"then
return aa.lostAt
elseif k=="parasite"then
return wc.p
end
end})
local function A(k,d)
return aa.attr(k,d)
end
local function eA(f)
local ok,t=_j(function()
return X.isfile and X.isfile(f)and hB:JSONDecode(X.readfile(f))or nil
end)
return ok and _z(t)==_V and t or nil
end
local function gT(f,t)
if not X.writefile then
return
end
_j(function()
if X.makefolder and X.isfolder and not X.isfolder(_1)then
X.makefolder(_1)
end
X.writefile(f,hB:JSONEncode(t))
end)
end
local mK={}
do
local BX,Ev=eA("FindTheAnomalyHub/exp_learn.json"),eA("FindTheAnomalyLearn.json")
local mn,hn=BX and _s(BX.np)or-1,Ev and _s(Ev.np)or-1
if Ev and hn>mn then
mK.learn,mK.bl,E.imported=Ev,eA("FindTheAnomalyBaseline.json"),true
else
mK.learn,mK.bl=BX,eA("FindTheAnomalyHub/exp_baseline.json")
end
end
local Az,fj,F5={},{},-99
local function Al()
if next(fj)or _g()-F5<12 then
return
end
F5=_g()
_j(function()
for _,a in U((aa.RS or game:GetService("ReplicatedStorage")):GetDescendants())do
if a:IsA("Animation")then
if _r(a.Name,1,4)=="Act_"then
Az[a.AnimationId]=_r(a.Name,5)
elseif _r(a.Name,1,5)=="Idle_"then
fj[a.AnimationId]=true
end
end
end
end)
end
local function B2(JJ,fn)
E.loops[#E.loops+1]={every=JJ,fn=fn,acc=-.17*#E.loops}
end
local uw={FaintL=0,FaintR=0,LeanL=0,LeanR=0,Stand=1}
local kc={Chaser=true,Crawler=true}
local Dg={
FollowerUp="Waiting to lunge (The Ambush)",SipForever="Drinks without stopping (Bottomless Cup)",CupFlip="Cup held upside down (Upside Cup)",NoReflection="No reflection in the window (No Reflection)",
ReflectAnim="Reflection moves differently",ReflectLook="Reflection turns to look at you (Watching Glass)",ReflectFace="A face in the window that isn't theirs (Glass Face)",NoFaceMirror="Reflection shows a face on the back of the head (Back of the Head)",
}
local hy={BoneCrack="Bones crack",Whisper="Whispers when nobody is talking (The Murmur)",GlitchStinger="Makes a glitch sound"}
local qV={Frozen=true,Mannequins=true}
local bf={}
local function bZ(n)
for _,w in U({"Neck","Shoulder","Elbow","Wrist","Hip","Knee","Ankle","Waist","Root"})do if n:find(w)then return w end end
return n
end
local BL={file="FindTheAnomalyHub/exp_baseline.json",d={}}
local function r3(v)return math.round(v*1000)/1000 end
if _z(mK.bl)==_V then BL.d=mK.bl end
for _,b in _f(BL.d)do if _z(b)==_V and b.hi then while#b.hi>30 do _u(b.hi,1)_u(b.lo,1)end for i=1,#b.hi do b.hi[i],b.lo[i]=r3(b.hi[i]),r3(b.lo[i])end end end
local function dS(p)return(p:gsub("_.*",""))end
BL.kind={
swing={"hi",3,function(j)return bZ(j).." bends further than normal"end},
c0off={"hi",.05,function(j)return bZ(j).." pulled out of place"end},
c0pos={"both",.05,function(j)return bZ(j).." sits in the wrong place"end},
c1pos={"both",.05,function(j)return bZ(j).." sits in the wrong place"end},
tr={"hi",.05,function(j)return bZ(j).." stretched out (Long Reach / Neck Out)"end},
flips={"hi",1,function(j)return bZ(j).." twitches (The Twitcher)"end},
spin={"hi",15,function(p)return dS(p).." moves faster than normal"end},
grip={"both",.2,function(p)return p:match("^%S+").." held the wrong way round (Wrong End)"end},
faceup={"both",5,function()return"Head points the wrong way (Look Up / Dead Asleep)"end},
faceturn={"hi",5,function()return"Head turned too far round (Owl Neck)"end},
neck={"both",.05,function()return"Head not on its neck (Neck Out / Stretcher / Tall Order)"end},
reach={"hi",.05,function()return"Arm reaches too far (Long Reach)"end},
chest={"lo",.05,function()return"Hand inside the body (Through and Through)"end},
prophand={"hi",.1,function(p)return dS(p).." not in the hands (Weightless Read)"end},
dwell={"hi",.5,function(p)return dS(p).." held at the face too long (Bottomless Cup)"end},
seaty={"both",.05,function()return"Sits at the wrong height (Levitator)"end},
size={"both",.02,function(p)return p.." is the wrong size"end},
asym={"hi",.02,function(l)return"One "..l:lower().." longer than the other"..(l:lower():find("arm",1,true)and" (Long Reach)"or" (Uneven)")end},
skin={"hi",.02,function()return"Different skin (Cold Skin)"end},
stares={"hi",1,function()return"Keeps looking at you (Sudden Stare)"end},
unseen={"hi",.2,function()return"Moved while you looked away (The Watcher)"end},
still={"hi",1,function()return"Doesn't move at all (Bottomless Cup / Statue)"end},
nparts={"both",1,function()return"Missing or extra object (Phantom Watch / Carry-On)"end},
reflpose={"hi",.1,function()return"Reflection moves differently (Straight Reflection / Watching Glass)"end},
pose={"hi",8,function(j)return bZ(j).." changes pose (Leg Swap / Shuffle)"end},
jitter={"hi",.5,function(j)return bZ(j).." shivers (The Twitcher)"end},
snap={"hi",10,function()return"Head snaps round (Sudden Stare / Light Sleeper)"end},
}
BL.GLOBAL={size=true,asym=true,skin=true,reflpose=true}
function BL.obs(s,f,v)
if not v or v~=v or v==_A or iS.event~="Off"or not s.settled then return end
if(f=="reach"or f:sub(1,5)=="grip:")and s.m and(_s(s.m:GetAttribute("GestureUntil"))or 0)>_v.DistributedGameTime then return end
local e=s.f[f]
if not e then s.f[f]={v,v,at=_g()-v}else if v>e[1]then e[1]=v end if v<e[2]then e[2]=v end end
end
function BL.key(av,f)return(BL.GLOBAL[f:match("^[^:]+")]and"*"or _d(av)).."|"..f end
function BL.learn(s)
local av=_d(s.idle)
BL.sawFor(s)
local function sU(k,e)local b=BL.d[k]or{hi={},lo={}}BL.d[k]=b _a(b.hi,r3(e[1]))_a(b.lo,r3(e[2]))if#b.hi>30 then _u(b.hi,1)_u(b.lo,1)end end
for f,e in _f(s.f)do
if f~="shrinkwait"or s.ateAt then
local k=BL.key(av,f)
sU(k,e)
if k:sub(1,1)~="*"then sU("*|"..f,e)end
end
end
local hC=BL.d["snd|"..av]or{}
BL.d["snd|"..av]=hC
for n in _f(s.snd)do hC[n]=true end
BL.d["#"..av]=(BL.d["#"..av]or 0)+1
end
function BL.save()BL.dirty=true BL.since=(BL.since or 0)+1 BL.at=_g()end
function BL.flush()if BL.dirty then BL.dirty,BL.since=false,0 gT(BL.file,BL.d)end end
function BL.limits(av,f)
local k=BL.key(av,f)
local bq=BL.d[k]
local hi,lo
if bq and#bq.hi>=(k:sub(1,1)=="*"and 10 or 5)then hi,lo=_K(bq.hi),_K(bq.lo)
else
if k:sub(1,1)~="*"and not(bq and#bq.hi>0)then return end
local b=BL.d["*|"..f]
if not b or#b.hi<15 then return end
hi,lo=_K(b.hi),_K(b.lo)
if bq and k:sub(1,1)~="*"then table.move(bq.hi,1,#bq.hi,#hi+1,hi)table.move(bq.lo,1,#bq.lo,#lo+1,lo)end
end
local kU=BL.kind[f:match("^[^:]+")][2]
_t(hi)_t(lo)
aa.Rules.Trim(hi,lo,kU)
local iz,Cq,iy,B7=hi[#hi],hi[_N(#hi/2)],lo[1],lo[_N(#lo/2)]
return iz+_e(.25*(iz-Cq),.1*_k(iz),kU),iy-_e(.25*(B7-iy),.1*_k(iy),kU),iz
end
function BL.normals()local n=0 for k,v in _f(BL.d)do if k:sub(1,1)=="#"then n=n+v end end return n end
local xP="FindTheAnomalyHub/exp_learn.json"
local aI={np=0,nn=0,tok={}}
if _z(mK.learn)==_V and _z(mK.learn.tok)==_V then aI=mK.learn end
local function mT(t)
local e=aI.tok[t]
local p,n=e and e[1]or 0,e and e[2]or 0
if p==0 and n==0 then return aI.nn>=25 and 1 or 0 end
return _B(math.log(((p+.5)/(aI.np+1))/((n+.5)/(aI.nn+1))),-3,4)
end
local function gA(s)
local L,ag,bw=0,nil,0
local cT=BL.d["snd|".._d(s.idle)]or{}
for t in _f(s.tok)do local sn=t:match("^snd:(.+)")local w=t:sub(1,2)~="i:"and not(sn and cT[sn])and mT(t)or 0 if w>0 then L=L+w if w>bw then ag,bw=t,w end end end
return L,ag
end
local function f6()return S.Learn and _l(1,_e(0,(aI.np-2)/8))or 0 end
local function lV(s,t)
local ak,v=t:match("^(%w+):(.*)$")
if ak=="k"then return s.whys[v]or v
elseif ak=="a"then return Az["rbxassetid://"..v]and("tell "..Az["rbxassetid://"..v])or"unusual animation"
elseif ak=="snd"then return"sound "..v
elseif ak=="face"then return"unusual face"
elseif ak=="img"then return"unusual screen"
elseif ak=="i"then return"this idle ("..v..")"
elseif ak=="sw"or ak=="flip"or ak=="tr"then return(bZ(v:match("^[^:]+")or v)).." moves oddly"end
return t
end
local function zx()gT(xP,aI)end
local function ue(t)
local id=t:match("^img:rbxthumb://.-[?&]id=(%d+)")
if id then return"img:avatar:"..(_s(id)==af.UserId and"self"or"other")end
return t
end
local function cu(au,av)
if not S.Learn then return 1 end
local ki,ic=av and aI.ki and aI.ki[_d(av).."|"..au],av and aI.idl and aI.idl[_d(av)]
if ki and ic and ki[2]>=2 then return _B(((ki[1]+.5)/(ic[1]+1))/((ki[2]+.5)/(ic[2]+1))/2,0,1)end
local e=aI.tok["k:"..au]
local p,n=e and e[1]or 0,e and e[2]or 0
if n<2 then return 1 end
return _B(((p+.5)/(aI.np+1))/((n+.5)/(aI.nn+1))/2,0,1)
end
local function w4()
local t={}
for tk in _f(aI.tok)do local k=tk:match("^k:(.+)")if k and cu(k)<.5 then t[#t+1]=(aI.why and aI.why[k])or k end end
for ik in _f(aI.ki or{})do local av,k=ik:match("^(.-)|(.+)$")if k and cu(k)>=.5 and cu(k,av)<.5 then t[#t+1]=((aI.why and aI.why[k])or k).." ("..av..")"end end
return t
end
local function kw(dN,f3)
aI.why=aI.why or{}
aI.ki,aI.idl=aI.ki or{},aI.idl or{}
local function b4(s,i)
local av=_d(s.idle)
local ic=aI.idl[av]or{0,0}aI.idl[av]=ic ic[i]=ic[i]+1
for t in _f(s.tok)do
local e=aI.tok[t]or{0,0}aI.tok[t]=e e[i]=e[i]+1
local k=t:match("^k:(.+)")if k then local ke=aI.ki[av.."|"..k]or{0,0}aI.ki[av.."|"..k]=ke ke[i]=ke[i]+1 end
end
for k,w in _f(s.whys)do aI.why[k]=w end
end
if dN then b4(dN,1)aI.np=aI.np+1 end
for _,s in U(f3)do b4(s,2)aI.nn=aI.nn+1 end
zx()
end
local function aK(m,au,iH,aL)
local s=bf[m]
if s and not aa.Rules.Key(m,au,aL)then
return
end
if s and not s.settled and au:sub(1,4)~="attr"and au~="swap"and au~="lunch"then return end
if s and not s.dead then s.tok["k:"..au]=true s.whys[au]=aL end
if not s or s.dead or s.keys[au]or iH<=0 then return end
s.keys[au]=true
s.score=s.score+iH
s.pts[au]=iH
s.why=aL
end
BL.PEER={grip=true,neck=true,faceup=true,faceturn=true,reach=true,prophand=true}
function BL.peer(m,s,f,x9)
if _g()-s.t0<8 then return end
local hi,lo,n
for m2,o in _f(bf)do
local e=m2~=m and o.car==s.car and not o.dead and _g()-o.t0>6 and o.idle==s.idle and o.f[f]
if e then hi,lo,n=_e(hi or e[1],e[1]),_l(lo or e[2],e[2]),(n or 0)+1 end
end
if not n or n<4 then return end
local l6=_e(x9*2,(hi-lo)*.5)
return hi+l6,lo-l6,hi
end
function BL.sawFor(s)
for f,e in _f(s.f)do
local kn=_i(f,"^[^:]+")
if e.at and(kn=="still"or kn=="dwell")then
for _,k in U({"@".._d(s.idle).."|"..f,"@*|"..f})do
local b=BL.d[k]or{hi={},lo={}}
BL.d[k]=b
b.hi[#b.hi+1],b.lo[#b.lo+1]=r3((s.goneAt or _g())-e.at),0
if#b.hi>30 then
_u(b.hi,1)
_u(b.lo,1)
end
end
end
end
end
function BL.longEnough(m,s,f,v)
if v<(f=="still"and 5 or 2.5)then
return false
end
local bq=BL.d["@".._d(s.idle).."|"..f]
local b=bq and#bq.hi>=4 and bq or BL.d["@*|"..f]
if not b or#b.hi<4 then
return true
end
local n=0
for _,t in U(b.hi)do
n=n+(t>=v and 1 or 0)
end
if n>=3 then
return true
end
n=0
for m2,o in _f(bf)do
if m2~=m and o.car==s.car and o.idle==s.idle and not o.dead and o.t0<=s.t0+2 and o.f[f]then
if o.f[f][1]>v*.5 then
return false
end
n=n+1
end
end
return n>=2
end
function BL.check(m,s)
if iS.event~="Off"or s.monster then return end
for f,e in _f(s.f)do
local kn,lE=f:match("^([^:]+):?(.*)$")
local ak=BL.kind[kn]
local iA,oW,iz=BL.limits(s.idle,f)
local pK=false
if ak and not iA and BL.PEER[kn]and not s.dead then iA,oW,iz=BL.peer(m,s,f,ak[2])pK=iA~=nil end
if pK and not aa.Stand.Of(m)and((ak[1]~="lo"and e[1]>iA)or(ak[1]~="hi"and e[2]<oW))and(aa.Rules.Pose(m,s,f,kn,lE,e,iA,oW)or not aa.Rules.Mute(m,"bl:"..f))then aK(m,"bl:"..f,2,ak[3](lE))iA=nil elseif pK then iA=nil end
if iA and(kn=="still"or kn=="dwell")and not BL.longEnough(m,s,f,e[1])then
iA=nil
end
if ak and iA and not(kn=="dwell"and iz>=10)then
if((ak[1]~="lo"and e[1]>iA)or(ak[1]~="hi"and e[2]<oW))and(aa.Rules.Pose(m,s,f,kn,lE,e,iA,oW)or not aa.Rules.Mute(m,"bl:"..f))then
if(kn=="grip"and lE:sub(1,3)=="Pen")or(kn=="reach"and e[1]>1.0 and iS.event=="Off")then s.sure=s.sure or ak[3](lE)aK(m,"bl:"..f,5,ak[3](lE))else aK(m,"bl:"..f,3,ak[3](lE))end
end
end
end
local hC,n=BL.d["snd|".._d(s.idle)],BL.d["#".._d(s.idle)]or 0
if n>=3 then for ah in _f(s.snd)do if not(hC and hC[ah])then aK(m,"snd:"..ah,2,"Sound normal ".._d(s.idle).." passengers don't make (The Murmur)")end end end
end
local function sB(m)
local s=bf[m]
if not s then return end
for _,c in U(s.cons)do _j(c.Disconnect,c)end
bf[m]=nil
end
local eL={Head=true,UpperTorso=true,LowerTorso=true,LeftUpperArm=true,LeftLowerArm=true,LeftHand=true,RightUpperArm=true,RightLowerArm=true,RightHand=true,
LeftUpperLeg=true,LeftLowerLeg=true,LeftFoot=true,RightUpperLeg=true,RightLowerLeg=true,RightFoot=true}
local function qG(d,m)return d:IsA(_T)and eL[d.Name]and d.Parent==m end
local function iZ(d)local h=d:FindFirstAncestor(_0)return h~=nil end
local function nT(m)
if bf[m]or not m:IsA(_Y)or not m:FindFirstChildOfClass("Humanoid")then return end
local s={score=0,keys={},t0=_g(),cons={},kf={},monster=kc[m.Name]==true,tok={},whys={},pts={},f={},snd={},props={},car=m.Parent,idle=m:GetAttribute(_4)}
bf[m]=s
s.m=m
s.tok["i:".._d(s.idle)]=true
local function c(bM,f)s.cons[#s.cons+1]=bM:Connect(function(...)if S.Detect and not E.paused then _j(f,...)end end)end
for _,d in U(m:GetDescendants())do
if d:IsA("Motor6D")then
local b0=d.C0
c(d:GetPropertyChangedSignal("C0"),function()
if not s.settled then b0=d.C0 return end
local _,gO=(b0:Inverse()*d.C0):ToAxisAngle()
local lO,cv=_C(gO),(b0.Position-d.C0.Position).Magnitude
s.swing=s.swing or{}
s.swing[d.Name]=_e(s.swing[d.Name]or 0,lO)
s.cur=s.cur or{}
s.cur[d.Name]=d.C0.Position.Y+select(2,d.C0:ToEulerAnglesXYZ())
if qV[iS.event]then
if not s.frzSecs or s.frzAt~=iS.eventAt then s.frzAt,s.frzSecs=iS.eventAt,{}end
s.frzSecs[_p(_g())]=true
if#(function()local t={}for k in _f(s.frzSecs)do t[#t+1]=k end return t end)()>=2 and not s.dead then s.sure="Breathes while everyone is frozen (Still Breathing)"aK(m,"frz",5,s.sure)end
return
end
BL.obs(s,"swing:"..d.Name,lO)
BL.obs(s,"c0off:"..d.Name,cv)
local tw=s.tw or{}
s.tw=tw
local j=tw[d.Name]or{last=lO,dir=0,flips={}}
tw[d.Name]=j
local dd=lO-j.last
if _k(dd)>.5 then
local rb=dd>0 and 1 or-1
if j.dir~=0 and rb~=j.dir then
local ad=_g()
_a(j.flips,ad)
while j.flips[1]and ad-j.flips[1]>2 do _u(j.flips,1)end
BL.obs(s,"flips:"..d.Name,#j.flips)
end
j.dir,j.last=rb,lO
end
end)
elseif qG(d,m)then
local sz,tr=d.Size,d.Transparency
c(d:GetPropertyChangedSignal("Size"),function()if _k(d.Size.Magnitude-sz.Magnitude)/sz.Magnitude>.04 then aK(m,"s"..d.Name,3,d.Name.." changes size (Balloon Head)")end end)
local cX=d:FindFirstChildWhichIsA(_3)
if cX then local ms=cX.Scale c(cX:GetPropertyChangedSignal("Scale"),function()if _k(cX.Scale.Magnitude-ms.Magnitude)/ms.Magnitude>.04 then aK(m,"s"..d.Name,3,d.Name.." changes size (Balloon Head)")end end)end
c(d:GetPropertyChangedSignal("Transparency"),function()
if m:GetAttribute(_4)=="Dead"then return end
local ss=bf[m]
if d.Transparency>=.9 and tr<.5 and ss and not ss.dead then ss.sure=ss.sure or"A limb vanishes"aK(m,"vanish",5,"A limb vanishes")
elseif _k(d.Transparency-tr)>.3 then aK(m,"t"..d.Name,2,d.Name.." fades")end
end)
c(d:GetPropertyChangedSignal("Color"),function()if m:GetAttribute(_4)~="Dead"then aK(m,"colour",3,"Changes colour")end end)
elseif d:IsA("Shirt")or d:IsA("Pants")then
c(d.Changed,function()if m:GetAttribute(_4)~="Dead"then aK(m,"colour",3,"Clothes change colour")end end)
elseif d:IsA("Weld")then
local cE=d.C0
local pn=(d.Part1 and d.Part1.Name)or d.Name
if d.Part1 and not(d.Part0 and d.Part0.Name==_0)and not d.Part1:FindFirstAncestor("YearHat")then _a(s.props,d.Part1)end
c(d:GetPropertyChangedSignal("C0"),function()
if not s.settled then cE=d.C0 return end
local _,gO=(cE:Inverse()*d.C0):ToAxisAngle()
cE=d.C0
local ad=_g()
s.spin=s.spin or{}
local sp=s.spin[pn]or{}
s.spin[pn]=sp
_a(sp,{ad,_C(gO)})
while sp[1]and ad-sp[1][1]>3 do _u(sp,1)end
end)
elseif d:IsA(_T)and d.Name~=_U then
local sz=d.Size
c(d:GetPropertyChangedSignal("Size"),function()
if d.Size.Magnitude>sz.Magnitude*1.03 then if d:FindFirstAncestor("Bag")or d.Name:sub(1,3)=="Bag"then s.sure=s.sure or"Bag breathes (Breathing Luggage)"aK(m,"bagbreath",5,"Bag breathes (Breathing Luggage)")else aK(m,"prop"..d.Name,3,dS(d.Name).." swells")end end
if d.Size.Magnitude<sz.Magnitude*.97 then s.ateAt=s.ateAt or _g()end
end)
elseif d:IsA("Decal")and iZ(d)then
s.tok["face:"..d.Texture]=true
local tr=d.Transparency
local function jX()_H(.8,function()if not(s.hit or s.dead)and m:GetAttribute(_4)~="Dead"then aK(m,"face",2,"Face changes")end end)end
c(d:GetPropertyChangedSignal("Transparency"),function()if _k(d.Transparency-tr)>.3 then jX()end end)
c(d:GetPropertyChangedSignal("Texture"),jX)
end
end
local function fc(im)
c(im.Played,function()if not s.dead and iS.event=="Off"then s.snd[im.Name]=true s.tok["snd:"..im.Name]=true if hy[im.Name]and not s.hit then s.sure=s.sure or hy[im.Name]aK(m,"sndsure",5,hy[im.Name])end end end)
if im.IsPlaying and iS.event=="Off"then s.snd[im.Name]=true end
end
for _,d in U(m:GetDescendants())do if d:IsA("Sound")then fc(d)end end
local function iB()
if s.dead or s.hit or m:GetAttribute(_4)=="Dead"then return end
local aC,o2,nX={},0,0
for _,p in U(m:GetDescendants())do
if p:IsA(_T)and p.Name~=_U then
if eL[p.Name]then aC[p.Name]=(aC[p.Name]or 0)+1 if aC[p.Name]>1 then o2=o2+1 end end
if p.Transparency>.05 and p.Transparency<.95 then nX=nX+1 end
end
end
if(o2>=2 or nX>=3)and iS.event=="Off"then s.sure=s.sure or"See-through copies on the body"aK(m,"ghostcopies",5,"See-through copies on the body")end
end
_H(1.5,iB)
local function ro(d)
if eL[d.Name]or d.Name==_U then return end
local sz=d.Size
c(d:GetPropertyChangedSignal("Size"),function()if d.Size.Magnitude<sz.Magnitude*.97 then s.ateAt=s.ateAt or _g()end end)
local cX=d:FindFirstChildWhichIsA(_3)
if cX then local ms=cX.Scale c(cX:GetPropertyChangedSignal("Scale"),function()if cX.Scale.Magnitude<ms.Magnitude*.97 then s.ateAt=s.ateAt or _g()end end)end
end
for _,d in U(m:GetDescendants())do if d:IsA(_T)and d:FindFirstChildWhichIsA(_3)then ro(d)end end
c(m.DescendantAdded,function(d)
if d:IsA(_T)then task.defer(iB)ro(d)end
if _g()-s.t0<2 then return end
if d:IsA("Sound")then fc(d)
elseif d:IsA("SurfaceGui")and d.Name=="NameGui"then do s.sure=s.sure or"Writes your name (Familiar Handwriting)"aK(m,"name",6,"Writes your name (Familiar Handwriting)")end
elseif(d:IsA("Decal")or d:IsA("Texture"))and iZ(d)then
_H(.8,function()if d.Parent and m:GetAttribute(_4)~="Dead"and not(s.dead or s.hit)then aK(m,"add",3,"Face flashes")end end)
elseif d:IsA(_2)or d:IsA("Beam")or d:IsA("Trail")then aK(m,"fx",2,"Gives off something strange")
elseif d:IsA(_T)and d.Parent==m and(eL[d.Name]or d.Name:find("Arm")or d.Name:find("Hand")or d.Name:find("Leg")or d.Name:find(_0))then aK(m,"part",3,"Grows an extra limb (Extra Hand)")end
end)
c(m.AttributeChanged,function(k)if k==_4 and m:GetAttribute(_4)=="Dead"then s.dead=true s.deadAt=_g()end end)
local function cy()
for k,aL in _f(Dg)do
local on=m:GetAttribute(k)and not s.dead
if on and k=="FollowerUp"then
on,aL=aa.Rules.Follow(m)
end
if on and k=="NoFaceMirror"then
local n=0 for mm in _f(bf)do if mm.Parent and mm:GetAttribute(k)then n=n+1 end end
if n>=2 or iS.event=="Parasite"then on=false end
end
if on then s.sure,s.sureAttr=aL,k aK(m,"attr"..k,5,aL)
elseif s.sureAttr==k then
s.sure,s.sureAttr=nil,nil
if s.keys["attr"..k]then s.keys["attr"..k]=nil s.score=s.score-(s.pts["attr"..k]or 0)s.pts["attr"..k]=nil end
end
end
end
local function fD()
if m:GetAttribute(_4)=="Watch"and not m:FindFirstChild("Watch")and not s.dead then s.sure="Checks a watch that isn't there (Phantom Watch)"aK(m,"nowatch",5,s.sure)end
end
_H(1.5,fD)c(m.AttributeChanged,function(k)if k==_4 then _H(1,fD)end end)
cy()c(m.AttributeChanged,function(k)if Dg[k]then _H(.4,cy)end end)
c(m.AttributeChanged,function(k)
local v=m:GetAttribute(_4)
if k~=_4 or v=="Dead"or s.dead then return end
if not s.idle then s.idle=v return end
if v~=s.idle and iS.event=="Off"then s.sure="Switched from ".._d(s.idle).." to ".._d(v).." (Idle Swap)"aK(m,"swap",5,s.sure)end
end)
c(m.AncestryChanged,function()if not m:IsDescendantOf(_v)then task.defer(sB,m)end end)
s.dead=m:GetAttribute(_4)=="Dead"
end
local function e4()
local t={}
local eh=_v:FindFirstChild("Runs")
if not eh then return t end
for _,r in U(eh:GetChildren())do
for _,w in U(r:GetChildren())do
local P=w:FindFirstChild("Passengers")
if P then for _,m in U(P:GetChildren())do if m:IsA(_Y)and m:FindFirstChildOfClass("Humanoid")then t[#t+1]=m end end end
end
end
return t
end
local function cU(s)
local t,ag,bp=0,nil,0
for k,iH in _f(s.pts)do local v=iH*cu(k,s.idle)t=t+v if v>bp then ag,bp=k,v end end
return t,ag
end
local mM="The Hitchhiker is in this body right now"
local function ir(s)
local p=iS.parasite
if p and _g()-p.land<10 then return s.sure==mM and 100 or 0 end
if s.confirmed or s.sure or s.monster then return 100 end
local c=f6()
return cU(s)*(1-.6*c)+(s.L or 0)*2*c
end
local function uz(s)
local c=f6()
local st,ag=cU(s)
if c>0 and s.Lbest and(s.L or 0)*2*c>st*(1-.6*c)then return"Learned · "..lV(s,s.Lbest)end
return _d(ag and s.whys[ag]or s.why or"odd")
end
local function wE(zO)
local ag,bs
for m,s in _f(bf)do
if m.Parent and not s.dead and not s.clean and ir(s)>=(zO or 1)and(not bs or ir(s)>bs)then ag,bs=m,ir(s)end
end
return ag,bs
end
B2(.25,function()
if not S.Detect or iS.event~="Off"then return end
local eh=_v:FindFirstChild("Runs")
if not eh then return end
for _,r in U(eh:GetChildren())do
for _,w in U(r:GetChildren())do
for _,c in U(w:GetChildren())do
local hd=c:IsA(_Y)and c.Name~="Passengers"and not kc[c.Name]and c:FindFirstChild(_0)
if hd and hd:IsA(_T)and hd.Transparency>.05 and hd.Transparency<1 then
local ag,bd=nil,3
for m,st in _f(bf)do
local h=m.Parent and not st.dead and m:FindFirstChild(_0)
if h then local d=(h.Position-hd.Position).Magnitude if d<bd then ag,bd=m,d end end
end
if ag then bf[ag].sure=bf[ag].sure or"Something rises out of them (Out of Body)"aK(ag,"soulleak",5,"Something rises out of them (Out of Body)")end
end
end
end
end
end)
B2(.2,function()
if not S.Detect then return end
for _,m in U(e4())do
nT(m)
local s=bf[m]
if s and not s.settled then
local h=m:FindFirstChildOfClass("Humanoid")
local an=h and h:FindFirstChildOfClass("Animator")
local tr
for _,t in U(an and an:GetPlayingAnimationTracks()or{})do if t.Animation and fj[t.Animation.AnimationId]then tr=t elseif not tr and t.Looped then tr=t end end
local f7=s.monster or not tr or tr.Speed==0 or tr.Length<=0
if not f7 then
local p=tr.TimePosition
if s.lastTP then local dp=p-s.lastTP if dp<0 then dp=dp+tr.Length end s.played=(s.played or 0)+dp end
s.lastTP=p
f7=(s.played or 0)>=tr.Length
end
if f7 then s.settled=true s.f,s.swing,s.tw,s.spin,s.lastRel,s.movedAt={},nil,nil,nil,nil,nil end
end
if s and not s.dead and iS.event=="SixSeven"and s.cur then
local l,r=s.cur.LeftShoulder or s.cur.LeftElbow,s.cur.RightShoulder or s.cur.RightElbow
if l and r and s.lastL then
local dl,dr=l-s.lastL,r-s.lastR
if _k(dl)>.02 and _k(dr)>.02 then s.sync=(s.sync or 0)+((dl*dr>0)and 1 or-1)end
end
s.lastL,s.lastR=l,r
end
if s and not s.dead and not s.hit then
local h=m:FindFirstChildOfClass("Humanoid")
local an=h and h:FindFirstChildOfClass("Animator")
if an then
for _,tr in U(an:GetPlayingAnimationTracks())do
local id=tr.Animation and tr.Animation.AnimationId
local ah=id and Az[id]
if id and not fj[id]then s.tok["a:"..(id:match("%d+$")or id)]=true end
if not s.kf[tr]then s.kf[tr]=true s.cons[#s.cons+1]=tr.KeyframeReached:Connect(function(k)
if k~="Bite"or s.dead or s.hit or s.ateAt or m:GetAttribute(_4)~="Sandwich"or not aa.Food.Lunch(m)then return end
s.bites=(s.bites or 0)+1
if s.bites>=2 then s.sure="Bites but the food never shrinks (Endless Lunch)"aK(m,"lunch",5,s.sure)end
end)end
if ah=="Lunge"and((iS.lostAt and _g()-iS.lostAt<12)or A("Down"))then s.lunged=_g()
elseif ah=="Stand"and iS.event=="Off"and A("Phase")=="Watching"then s.sure=s.sure or"Stands up when nobody should"aK(m,"aStand",5,"Stands up when nobody should")
elseif ah then aK(m,"a"..ah,(ah=="Stand"and iS.event=="Off")and 3 or uw[ah]or 3,"Tell: "..ah)
elseif qV[iS.event]and _g()-s.t0>2 and tr.IsPlaying and tr.Speed>0 then aK(m,"frz",3,"Moves while everyone is frozen")end
end
end
end
end
end)
B2(1,function()
if not S.Detect then return end
local p6=A("LaneZ")
local jW=iS.event=="UpsideDown"or _g()-(iS.eventAt or-99)<3
local bj=_v.CurrentCamera
local Ep=af.Character
local bV={}
for m,s in _f(bf)do
if m.Parent and not s.dead and _g()-s.t0>1.5 then
bV[s.car]=bV[s.car]or{}
_a(bV[s.car],m)
local MO,Ly=_j(function()
local hd,ut,dq=m:FindFirstChild(_0),m:FindFirstChild(_W),m:FindFirstChild(_U)
if dq and p6 and not jW and _k(dq.Position.Z-p6)>2.5 then
local lW=p6>dq.Position.Z and 1 or-1
if dq.CFrame.LookVector.Z*lW<-.5 then aK(m,"back",3,"Faces the wrong way (Wrong Way Round)")end
end
local aS={}
for _,d in U(m:GetChildren())do if d:IsA(_T)and eL[d.Name]then aS[d.Name]=(aS[d.Name]or 0)+1 if aS[d.Name]>1 then aK(m,"extra",3,"Has an extra "..d.Name.." (Extra Hand)")end end end
if dq then
s.p0=not jW and(s.p0 or dq.Position)or nil
if s.p0 and(iS.event=="Red"or iS.event=="Brake")and((dq.Position-s.p0)*_x(1,0,1)).Magnitude>4 and not s.dead then s.sure=s.sure or"Runs at you (Dead Stop)"aK(m,"deadstop",5,"Runs at you (Dead Stop)")end
if s.p0 and(dq.Position-s.p0).Magnitude>2 and not(iS.lostAt or A("Down"))then aK(m,"moved",3,"Moved seats (Seat Thief)")end
end
for _,n in U({_0,_W,"LowerTorso"})do
local bp=m:FindFirstChild(n)
if bp and bp:IsA(_T)and bp.Transparency>.25 and bp.Transparency<1 then aK(m,"seethru",3,"Body is see-through (See-Through)")end
end
if ut and hd and ut:IsA(_T)and not ut.CastShadow and not hd.CastShadow then aK(m,"shadow",3,"Casts no shadow")end
local jU,k8,ef=0,0,0
for _,d in U(m:GetDescendants())do
if d:IsA(_T)then k8=k8+1 end
if d:IsA("Decal")and d.Name=="FaceLines"then ef=ef+1 end
if d.Name=="AfterglowShell"and not s.dead then s.sure=s.sure or"Glowing shell around the body (Afterglow)"aK(m,"afterglow",5,"Glowing shell around the body (Afterglow)")end
if d:IsA(_T)and d.Transparency>.2 and d.Transparency<.95 then jU=jU+1
elseif d:IsA("Decal")and d.Name:find("BackFace",1,true)and not s.dead then s.sure=s.sure or"Face on the back of the head (Back of the Head)"aK(m,"backface",5,s.sure)
elseif iS.event=="Doppelganger"and not s.dead and((d:IsA("Decal")and iZ(d)and d.Face==Enum.NormalId.Front and d.Texture~="rbxassetid://93120045283158")or d:IsA("FaceControls"))then s.sure=s.sure or"Wears your face (Doppelganger)"aK(m,"dopple",5,s.sure)
elseif d:IsA("Decal")and iZ(d)and d.Face~=Enum.NormalId.Front and d.Name~="Flash"then if d.Face==Enum.NormalId.Back and not s.dead then s.sure=s.sure or"Face on the back of the head (Back of the Head)"aK(m,"backface",5,"Face on the back of the head (Back of the Head)")else aK(m,"backface",3,"Face slides off the front of the head (Wandering Face)")end
elseif d:IsA("SurfaceGui")and hd and d.Parent and d.Parent:IsA(_T)and(d.Parent.Name=="Screen"or(d.Parent:FindFirstAncestor("Phone")~=nil or d.Parent.Name:find("Phone")~=nil))and d.Parent.CFrame:VectorToWorldSpace(Vector3.FromNormalId(d.Face)):Dot((hd.Position-d.Parent.Position).Unit)<-.3 then aK(m,"screen",4,"Phone held backwards (Wrong Screen)")
elseif d:IsA("TextLabel")or d:IsA("TextBox")then
local tx=d.Text:lower()
if#tx>2 and(tx:find(af.Name:lower(),1,true)or tx:find(af.DisplayName:lower(),1,true))then do s.sure=s.sure or"Writes your name (Familiar Handwriting)"aK(m,"name",6,"Writes your name (Familiar Handwriting)")end end
elseif d:IsA("ImageLabel")and d:FindFirstAncestorOfClass("SurfaceGui")then s.tok[ue("img:"..d.Image)]=true
if d.Image:find("AvatarHeadShot",1,true)and _s(d.Image:match("[?&]id=(%d+)"))==af.UserId and not s.dead then s.sure="Phone shows your own face (Caller ID)"aK(m,"myface",5,s.sure)end
elseif d:IsA("ViewportFrame")and d:FindFirstAncestorOfClass("SurfaceGui")then aK(m,"feed",3,"Phone shows you (Live Feed)")
elseif d:IsA("Light")and d.Enabled and d.Brightness>0 and d.Parent and eL[d.Parent.Name]then aK(m,"glow",3,"Body glows (Afterglow)")
elseif d:IsA(_Y)and d:FindFirstChild(_0)and(d:FindFirstChild(_W)or d:FindFirstChildOfClass("Humanoid"))then aK(m,"copy",3,"A copy leans out of it (Out of Body)")
elseif d:IsA(_Y)and d.Name==_Y then aK(m,"hidden",4,"Something hidden in its things (Carry-On)")
elseif d:IsA("Motor6D")then
BL.obs(s,"tr:"..d.Name,d.Transform.Position.Magnitude)
BL.obs(s,"c0pos:"..d.Name,d.C0.Position.Magnitude)
BL.obs(s,"c1pos:"..d.Name,d.C1.Position.Magnitude)
end
end
if jU>=3 then aK(m,"ghost",4,"Body is see-through (See-Through)")end
if ef>=2 and not s.dead and iS.event=="Off"then s.sure=s.sure or"A second face appears"aK(m,"face2",5,"A second face appears")end
BL.obs(s,"nparts",k8)
if s.idle=="PhoneCall"then
local DY,bx=m:FindFirstChild("Phone_Speaker",true),m:FindFirstChild("Phone_Body",true)
if DY and bx and not jW and DY.Position.Y<bx.Position.Y-.15 then aK(m,"upside",3,"Phone held upside down (Wrong Way Up)")end
end
if Ep then
local aN,dF={},0
for _,a in U(Ep:GetChildren())do if a:IsA("Accessory")then aN[a.Name]=true end end
for _,a in U(m:GetChildren())do if a:IsA("Accessory")and aN[a.Name]then dF=dF+1 end end
local GB,IN=Ep:FindFirstChildOfClass("Shirt"),m:FindFirstChildOfClass("Shirt")
local I7,I6=Ep:FindFirstChildOfClass("Pants"),m:FindFirstChildOfClass("Pants")
local tV=GB and IN and I7 and I6 and GB.ShirtTemplate~=""and GB.ShirtTemplate==IN.ShirtTemplate and I7.PantsTemplate==I6.PantsTemplate
if dF>=2 or tV then aK(m,"dopple",6,"Dressed like you (Doppelganger)")end
end
if iS.event=="Birthday"and _g()-(iS.eventAt or 0)>4 and _g()-s.t0>4 then
local be=0
for j,lO in _f(s.swing or{})do if(j:find("Shoulder")or j:find("Elbow"))and lO>10 then be=be+1 end end
if be==0 then aK(m,"noclap",5,"Not clapping (Uninvited)")end
end
if iS.event=="SixSeven"and(s.sync or 0)>=6 then aK(m,"sync",5,"Moves both hands together (Off Beat)")end
if hd and ut then
BL.obs(s,"faceup",_C(math.acos(_B(hd.CFrame.LookVector:Dot(ut.CFrame.UpVector),-1,1))))
BL.obs(s,"faceturn",_C(math.acos(_B(hd.CFrame.LookVector:Dot(ut.CFrame.LookVector),-1,1))))
BL.obs(s,"neck",(hd.Position-ut.Position).Magnitude/((ut.Size.Y+hd.Size.Y)/2))
local cg=_A
for _,hn in U({"LeftHand","RightHand"})do
local h2=m:FindFirstChild(hn)
if h2 then local lp=ut.CFrame:PointToObjectSpace(h2.Position)cg=_l(cg,_e(_k(lp.X)/ut.Size.X,_k(lp.Y)/ut.Size.Y,_k(lp.Z)/ut.Size.Z))end
end
BL.obs(s,"chest",cg)
end
for _,ba in U({"Left","Right"})do
local ua,la,h2=m:FindFirstChild(ba.."UpperArm"),m:FindFirstChild(ba.."LowerArm"),m:FindFirstChild(ba.."Hand")
if ua and la and h2 then BL.obs(s,"reach",(h2.Position-ua.Position).Magnitude/(ua.Size.Y+la.Size.Y))end
end
for _,bO in U({"UpperArm","LowerArm","Hand","UpperLeg","LowerLeg","Foot"})do
local L,R=m:FindFirstChild("Left"..bO),m:FindFirstChild("Right"..bO)
if L and R and L:IsA(_T)and R:IsA(_T)then BL.obs(s,"asym:"..bO,_k(L.Size.Magnitude-R.Size.Magnitude)/_e(L.Size.Magnitude,R.Size.Magnitude))end
end
for n in _f(eL)do local bp=m:FindFirstChild(n)if bp and bp:IsA(_T)then BL.obs(s,"size:"..n,bp.Size.Magnitude/aa.Body.Scale(m))local cX=bp:FindFirstChildWhichIsA(_3)if cX then BL.obs(s,"size:"..n.." mesh",cX.Scale.Magnitude)end end end
if s.spin then
for pn,sp in _f(s.spin)do
local ad,b=_g(),{0,0,0}
for i=1,#sp do local k=_p(ad-sp[i][1])+1 if b[k]then b[k]=b[k]+sp[i][2]end end
_t(b)
BL.obs(s,"spin:"..pn,b[2])
end
end
for _,pm in U(m:GetChildren())do
local w=pm:IsA(_Y)and pm:GetAttribute("Prop")and pm.PrimaryPart and pm:FindFirstChildWhichIsA("Weld")
if w and w.Part1==pm.PrimaryPart then
local r=w.C0*w.C1:Inverse()
BL.obs(s,"grip:"..pm.Name.." x",r.RightVector.X)BL.obs(s,"grip:"..pm.Name.." y",r.UpVector.Y)BL.obs(s,"grip:"..pm.Name.." z",r.LookVector.Z)
end
end
if hd then
local BT=(hd.CFrame*CFrame.new(0,-.3,-.6)).Position
local lh,rh=m:FindFirstChild("LeftHand"),m:FindFirstChild("RightHand")
s.pm=s.pm or{}
for _,p in U(s.props)do
if p.Parent then
if lh and rh then BL.obs(s,"prophand:"..p.Name,_l((p.Position-lh.Position).Magnitude,(p.Position-rh.Position).Magnitude))end
local hG=(p.Position-BT).Magnitude
local q=s.pm[p]or{min=hG}
s.pm[p]=q
q.min=_l(q.min,hG)
if hG<q.min+.3 then q.since=q.since or _g()BL.obs(s,"dwell:"..p.Name,_g()-q.since)else q.since=nil end
end
end
end
if dq then
s.lastRel=s.lastRel or{}
local be=false
for _,pn in U({_0,"LeftHand","RightHand"})do local p=m:FindFirstChild(pn)if p then local gU=dq.CFrame:PointToObjectSpace(p.Position)if s.lastRel[pn]and(gU-s.lastRel[pn]).Magnitude>.03 then be=true end s.lastRel[pn]=gU end end
if be or not s.movedAt then s.movedAt=_g()end
BL.obs(s,"still",_g()-s.movedAt)
end
if hd and ut and bj then
local gE=bj.CFrame.Position-hd.Position
local lZ=gE.Magnitude<45 and hd.CFrame.LookVector:Dot(gE.Unit)>.92 and ut.CFrame.LookVector:Dot(gE.Unit)<.7
if lZ and not s.staring then s.stares=(s.stares or 0)+1 end
s.staring=lZ
BL.obs(s,"stares",s.stares or 0)
local vp,on=bj:WorldToViewportPoint(hd.Position)
if on and vp.Z>0 and dq then
local gU=dq.CFrame:PointToObjectSpace(hd.Position)
if jW then s.seenPos=nil end
if s.offAt and _g()-s.offAt>1 and s.seenPos then BL.obs(s,"unseen",_e((dq.Position-s.seenPos).Magnitude,(gU-s.seenRel).Magnitude))end
s.seenPos,s.seenRel,s.offAt=dq.Position,gU,nil
else s.offAt=s.offAt or _g()end
end
end)
if not MO and not E.err then
E.err=_d(Ly)
bh:Add("error","Experimental engine: "..E.err)
end
end
end
for _,ac in _f(bV)do
local ys,vs,ss={},{},{}
for _,m in U(ac)do
local dq,hd=m:FindFirstChild(_U),m:FindFirstChild(_0)
if dq then ys[#ys+1]=dq.Position.Y end
if hd and hd:IsA(_T)then local _,sa,va=hd.Color:ToHSV()vs[#vs+1]=va ss[#ss+1]=sa end
end
local function d3(t)if#t<2 then return end local v=_K(t)_t(v)return v[_N(#v/2)]end
local my,mv,ms=d3(ys),d3(vs),d3(ss)
for _,m in U(ac)do
local s,dq,hd=bf[m],m:FindFirstChild(_U),m:FindFirstChild(_0)
if my and dq then BL.obs(s,"seaty",dq.Position.Y-my)end
if mv and hd and hd:IsA(_T)then local _,sa,va=hd.Color:ToHSV()BL.obs(s,"skin",_k(va-mv)+_k(sa-ms))end
end
end
for _,s in _f(bf)do if not s.dead then s.L,s.Lbest=gA(s)end end
local RF=_v.CurrentCamera and _v.CurrentCamera:FindFirstChild("Reflections")
if RF then
local cZ={}
for _,c in U(RF:GetChildren())do
if c:IsA(_Y)and c:FindFirstChild(_0)then cZ[c.Name]=cZ[c.Name]or{}_a(cZ[c.Name],c)end
end
local function ef(aX)local t={}local h=aX:FindFirstChild(_0)for _,d in U(h and h:GetChildren()or{})do if d:IsA("Decal")then t[#t+1]=d.Texture.."@"..d.Face.Name end end _t(t)return _h(t,",")end
local function ip(aX)local r,t=aX:FindFirstChild(_U),{}if not r then return end for _,n in U({_0,"LeftHand","RightHand","LeftFoot","RightFoot"})do local p=aX:FindFirstChild(n)t[n]=p and(p.Position-r.Position).Magnitude end return t end
local eo={}
for m,s in _f(bf)do if not s.dead and not s.monster and cZ[m.Name]then eo[s.car]=(eo[s.car]or 0)+1 end end
for m,s in _f(bf)do
if m.Parent and not s.dead and not s.monster and _g()-s.t0>3 then
local ac=cZ[m.Name]
if not ac then
if(eo[s.car]or 0)>=2 then aK(m,"norefl",4,"No reflection in the window (No Reflection)")end
else
local f0,IO=ef(m),ip(m)
local cv=0
for _,c in U(ac)do
for _,k in U(c:GetChildren())do if not m:FindFirstChild(k.Name)and aa.Rules.ExtraFace(m,c,k)then aK(m,"reflextra",4,"An extra face in the window (Glass Face)")end end
if aa.Rules.Held(m,"xrf",ef(c)~=f0,1.5)then aK(m,"reflface",4,"Reflection shows the wrong face (Back of the Head)")end
local sh=ip(c)
if sh and IO then for n,d in _f(IO)do if sh[n]then cv=_e(cv,_k(sh[n]-d))end end end
end
BL.obs(s,"reflpose",cv)
end
end
end
end
if(iS.event=="Off"or iS.event=="Flashlight"or iS.event=="NightShift")and _g()-(iS.eventAt or-99)>3 then for m,s in _f(bf)do if m.Parent and not s.dead and _g()-s.t0>3 then BL.check(m,s)end end end
end)
E.sus,E.learn,E.BL=bf,aI,BL
local function KE()
local p=aa.parasite
if p and p.to and wc.src~=p then
wc.src,wc.p=p,{to=p.to,land=p.land}
elseif not p then
wc.p,wc.src=nil,nil
end
local q=wc.p
if q and _g()-q.land>10 then
wc.p=nil
q=nil
end
local zW=q and _g()>=q.land and q.to or nil
for m,st in _f(bf)do
if m==zW and not st.dead then
st.sure,st.why=mM,mM
elseif st.sure==mM then
st.sure=nil
end
end
end
function E.Step(dt)
if not E.On or(cJ.lobbyNow and cJ.lobbyNow())then
return
end
Al()
local FH=false
for _,l in U(E.loops)do
l.acc=l.acc+dt
if l.acc>=l.every and not FH then
FH,l.acc=true,0
local ok,ht=_j(l.fn)
if not ok and not E.err then
E.err=_d(ht)
bh:Add("error","Experimental engine: "..E.err)
end
end
end
E.tb=(E.tb or 0)+dt
if E.tb>=.1 then
E.tb=0
KE()
for m,s in _f(bf)do
E.gone[m]=s
local w=aa.W and aa.W[m]
if w and w.hit then
s.hit=true
end
end
for m,s in _f(E.gone)do
if not bf[m]then
s.goneAt=s.goneAt or _g()
if _g()-s.goneAt>90 then
E.gone[m]=nil
end
end
end
end
if BL.dirty and _g()-(BL.at or 0)>6 and((BL.since or 0)>=3 or not aa.inRun())then
BL.flush()
end
end
function E.View(m)
local s=bf[m]
if not E.On or not s or s.dead or aa.dead(m)then
return nil
end
if s.clean then
return{tier=0,clean=true}
end
if s.monster or s.confirmed or s.sure then
return{tier=3,why=s.confirmed and"Scanner"or s.sure or(m.Name=="Crawler"and"Ceiling Crawler"or"The Runner"),r=100}
end
local r=ir(s)
if r<=.5 then
return nil
end
local c=f6()
local nL=cU(s)*(1-.6*c)>.5 and(s.L or 0)*2*c>.5
local _,ag=cU(s)
local t=ag and aI.tok["k:"..ag]
local wC=0
for k,iH in _f(s.pts)do
if iH>=3 and cu(k,s.idle)>=.8 then
wC=wC+1
end
end
nL=nL or(t and t[1]>=2 and t[1]>2*t[2])or wC>=3
if nL and m~=E.top then
nL=false
end
return{tier=nL and 2 or 1,why=(_o(uz(s),"^Learned · ","")),r=r}
end
function E.Tick()
E.top=wE(.5)
end
function E.Scan(m,aA)
local s=m and bf[m]
if not s then
return
end
if aA then
s.clean,s.sure=true,nil
else
s.confirmed=true
end
end
function E.Teach(tk,cz,lQ)
local function o1(m)
return m and(bf[m]or E.gone[m])
end
local dN,f3=o1(tk),{}
if dN and(dN.learned or dN.monster)then
dN=nil
end
for _,m in U(cz or{})do
local s=o1(m)
if s and m~=tk then
if lQ and lQ[m]then
s.clean,s.wrong,s.sure=true,true,nil
end
if not s.learned and not s.monster and(not s.dead or(lQ and lQ[m]))then
s.learned=true
f3[#f3+1]=s
end
end
end
if not dN and#f3==0 then
return
end
if dN then
dN.learned=true
end
kw(dN,f3)
for _,n in U(f3)do
BL.learn(n)
end
BL.save()
end
function E.Report()
local u9=w4()
return _c("Your original hub engine%s. Learned from %d anomalies and %d normal passengers.\nMuted false alarms: %s",E.imported and" (it started from your own hub's training files, which it never writes to)"or"",aI.np or 0,aI.nn or 0,#u9>0 and _r(_h(u9,", "),1,300)or"none yet")
end
return E
end)()
aa.Monsters={set=_q({},{__mode="k"}),NAME={Chaser="The Runner",Crawler="Ceiling Crawler"},
BYEVENT={Decouple="Loose End",Decoupling="Loose End",Brake="Dead Stop",Run="The Runner",Red="The Runner",Chase="The Runner",Empty="Ceiling Crawler"},gui=_q({},{__mode="k"})}
do
local M=aa.Monsters
local H3={["The Runner"]="Runs down the aisle",["Ceiling Crawler"]="On the ceiling",["Loose End"]="Stands on the half that is leaving",["Dead Stop"]="Runs at you after the brake"}
local function aR(m)
return m:FindFirstChild(_U)or m:FindFirstChild(_0)or m.PrimaryPart or m:FindFirstChildWhichIsA(_T,true)
end
M.part=aR
local function b4(m,bX)
if m and not M.set[m]and m:IsA(_Y)and not cm:GetPlayerFromCharacter(m)then
M.set[m]={case=bX,t=_g()}
bh:Add("game","Spotted "..bX.." ("..m.Name..")")
end
end
local function gu(d)
if M.NAME[d.Name]and d:IsA(_Y)then
b4(d,M.NAME[d.Name])
end
end
local pH
local function Cp(r)
if pH==r then
return
end
pH=r
for _,d in U(r:GetDescendants())do
gu(d)
end
_a(aj,r.DescendantAdded:Connect(function(d)
_j(gu,d)
end))
end
local xM={"conductor","ftahub","camera"}
function M.Search()
local bX=M.BYEVENT[aa.event]
local eh=_v:FindFirstChild("Runs")
if eh then
Cp(eh)
end
if not bX or _g()-(aa.eventAt or 0)<.3 then
return
end
local r=aa.root()
local function dG(c)
if not c:IsA(_Y)or c.Name=="Passengers"or M.set[c]then
return
end
local fm=_m(c.Name)
for _,w in U(xM)do
if _b(fm,w,1,true)then
return
end
end
local Hc=c:FindFirstChildOfClass("Humanoid")or c:FindFirstChildOfClass("AnimationController")
local p=Hc and aR(c)
if not p or cm:GetPlayerFromCharacter(c)then
return
end
if bX=="Ceiling Crawler"and r and p.Position.Y-r.Position.Y<2.5 then
return
end
b4(c,bX)
end
for _,rr in U(eh and eh:GetChildren()or{})do
for _,cA in U(rr:GetChildren())do
dG(cA)
for _,c in U(cA:GetChildren())do
dG(c)
end
end
end
for _,c in U(_v:GetChildren())do
if c~=eh then
dG(c)
end
end
end
local function aD(m,x)
local g=M.gui[m]
local cC=ab.Entries and ab.Entries[m]~=nil
if cC or not ab.Enabled then
if g then
g.hl.Enabled,g.bb.Enabled=false,false
end
return
end
if not g then
local hl=_R("Highlight")
hl.Name,hl.FillColor,hl.FillTransparency,hl.OutlineColor="FTAHub_Monster",_E(255,60,60),.45,_E(255,255,255)
hl.Adornee,hl.Parent=m,m
local bb=_R("BillboardGui")
bb.Name,bb.AlwaysOnTop,bb.Size,bb.StudsOffset="FTAHub_MonsterTag",true,_w(200,30),_x(0,3,0)
local tx=_R("TextLabel")
tx.BackgroundTransparency,tx.Size,tx.Font,tx.TextSize,tx.TextColor3,tx.TextStrokeTransparency=1,_O(1,1),Enum.Font.GothamBold,14,_E(255,90,90),.3
tx.Text,tx.Parent=x.case,bb
bb.Adornee,bb.Parent=aR(m),m
g={hl=hl,bb=bb}
M.gui[m]=g
end
g.hl.Enabled,g.bb.Enabled=true,true
end
function M.Step()
if not aa.inRun()then
return
end
_j(M.Search)
for m,x in _f(M.set)do
if not m.Parent or aa.dead(m)then
local g=M.gui[m]
if g then
_j(function()
g.hl:Destroy()
g.bb:Destroy()
end)
M.gui[m]=nil
end
M.set[m]=nil
else
aa:Mark(m,"Event: "..(H3[x.case]or x.case),x.case,3.6,2,true)
if aa.marks[m]then
aa.marks[m].src="event"
end
_j(aD,m,x)
end
end
end
local cI=0
_a(aj,aF.Heartbeat:Connect(function(dt)
cI=cI+(dt or 0)
if cI>=.2 then
cI=0
_j(M.Step)
end
end))
end
aa.Look=(function()
local L={WIDE=14,HIGH=50,FAR=60,at=-9,key=nil,on=false}
local Dn={
{"^Suspect %+ Learned · ",""},{"^Learned · ",""},{"^Proven in your games · ",""},
{"^Something no normal passenger did in this pose: ",""},{"%s*%(seen on [^()]*%)?",""},{"%s*%(name not known%)",""},
{"^Its head is %d+° out of its pose$","Its head points somewhere it shouldn't"},
{"^(.-) is %d+° out of its animation pose$","%1 is held in a way nobody else's is"},
{"^(.-) is slightly out of its pose the whole time$","%1 looks a little off"},
{"^Its head turned %d+° past its pose","Its head is turned too far to the side"},
{"^Its head bent back %d+° past its pose","Its head is bent too far back"},
{"^Its head fell %d+° forward","Its head hangs much too low"},
{"^Its head is turned %d+°, further than anyone in this pose","Its head is turned further than anyone else's"},
{"^Its head is turned %d+°, normal in this pose is %d+°","Its head is turned further than it can normally go"},
{"^Its head is turned %d+° round","Its head is turned far round"},{"^Its head is turned %d+°","Its head is turned far round"},
{"^Bones crack","You can hear its bones crack"},{"^Its bones crack","You can hear its bones crack"},
{"^the game (%l+)","The game %1"},{"^The game sent '[^']*[Ff]ace[^']*' about it only","Watch its face: the game does something there only to this one"},
{"^The game sent '[^']*[Hh]ead[^']*' about it only","Watch its head: the game does something there only to this one"},
{"^The game sent '[^']*' about it only","The game is doing something only to this one: keep watching it"},
{"^The game changed its '[^']*' and nobody else's","The game changed something only on this one: keep watching it"},
{"^Has the attribute '[^']*' and nobody else does","The game marks this one and nobody else: keep watching it"},
{"^A EqualizerSoundEffect appeared on it%s*%(?N?e?a?r?E?q?%)?","A strange sound comes from it"},{"^Has something extra on it %(NearEq%)","A strange sound comes from it"},
{"^A Sound appeared on it","It started making a sound"},{"^A face appeared on it","A second face appeared on it"},{"^A %u%a+ appeared on it","Something new appeared on it"},
{"^Makes the sound '([^']*)', nobody else here does","Listen: only this one makes a '%1' sound"},
{"^Sound normal .- passengers don't make","Listen: it makes a sound others in its pose don't"},
{"^Only it has: sound BoneCrack","You can hear its bones crack"},{"^Only it has: sound (.-)$","Listen: only this one makes a '%1' sound"},
{"^Only it has: object .*$","It has something on it that nobody else has"},
{"^Only it has: animation .*$","It moves unlike anyone else in its pose"},{"^Only it has: picture .*$","It has a picture nobody else has"},
{"^Plays the game's %S+ move","It makes a move only an anomaly makes"},{"^Plays the animation [^,]*, nobody else here does","It moves unlike anyone else"},
{"^Its legs held unlike the others","Its legs sit differently from the others"},{"^Its (%a+) held unlike the others","Its %1 is held differently from the others"},
{"^Its (%a+) bent unlike the others","Its %1 is bent differently from the others"},{"^Its (%a+) t(%a+)ed unlike the others","Its %1 is t%2ed differently from the others"},
{"^Its (arms) longer than the others","Its %1 are longer than the others'"},{"^Its (legs) longer than the others","Its %1 are longer than the others'"},{"^Its (feet) higher than the others","Its %1 are higher than the others'"},
}
function L.Human(aL)
if not aL then
return nil
end
local a0=_i(aL,"^%d+ engines.- · ")or _i(aL,"^%u%a+ · ")
if a0=="Learned · "then
a0=nil
end
local w=a0 and _r(aL,#a0+1)or aL
local ah=aa.Names.Of(w)
if ah then
w=_o(w,"%s*%([^()]+%)%s*$","")
end
if ah and _r(w,1,#ah+2)==ah..": "then
w=_r(w,#ah+3)
end
local _,KX=aa.Names.Code(w)
w=KX or w
for _,q in U(Dn)do
w=_o(w,q[1],q[2])
end
return(a0 or"")..w..(ah and" ("..ah..")"or"")
end
function L.Split(e)
local v=e.coreView
local mk=aa.marks[e.key]
local aL=(v and v.why)or(mk and mk.label)or(e.bestTell and e.bestTell.label)
if not aL then
return nil
end
aL=_o(L.Human(_d(aL)),"^%d+ engines.- · ","")
aL=_o(aL,"^%u%a+ · ","")
local nq=_i(aL,"^Last seconds, [^:]*: ")
if nq then
aL=_o(_o(L.Human(_r(aL,#nq+1)),"^%d+ engines.- · ",""),"^%u%a+ · ","")
end
local ah=aa.Names.Of(aL)or(e.case and e.case.name)
local kJ=aa.Names.Of(aL)and _o(aL,"%s*%([^()]+%)%s*$","")or aL
if kJ==ah then
kJ="Something is wrong with it"
end
return kJ,ah,nq~=nil
end
function L.Join(e,kJ,ah)
return(kJ or"Something is wrong with it").." • "..(ah and((e.tier or 0)>=3 and ah or"maybe "..ah)or"name not known yet")
end
function L.Guess(e,ah)
return ah and((e.tier or 0)>=3 and"Likely: "or"Maybe: ")..ah or"Not sure which anomaly yet"
end
local function AC(e,cf)
local h=e.head
if not(h and h.Parent)then
return nil
end
local gU=cf:PointToObjectSpace(h.Position)
local hq=_x(cf.LookVector.X,0,cf.LookVector.Z)
local to=_x(h.Position.X-cf.Position.X,0,h.Position.Z-cf.Position.Z)
if gU.Magnitude>L.FAR or hq.Magnitude<.15 or to.Magnitude<.5 then
return nil
end
local ba=_C(math.acos(_B(hq.Unit:Dot(to.Unit),-1,1)))
local up=_C(math.asin(_B(cf.LookVector.Y,-1,1)))-_C(_M(h.Position.Y-1-cf.Position.Y,to.Magnitude))
return ba,_k(up),to.Magnitude
end
function L.Pick(ad)
local bj=_v.CurrentCamera
if not bj or not ab.Enabled then
L.key=nil
return nil
end
local ag,bs=nil,_A
for m,e in _f(ab.Entries or{})do
if(e.tier or 0)>=1 and e.kind=="npc"and _J(m)==_X and m.Parent and not aa.dead(m)then
local ba,up,e3=AC(e,bj.CFrame)
local e7=m==L.key
local jt=_e(L.WIDE,_C(_M(1.6,e3 or 99)))*(e7 and 1.35 or 1)
if ba and ba<=jt and up<=L.HIGH*(e7 and 1.2 or 1)then
local v=ba+.15*up-(e7 and 4 or 0)
if v<bs then
ag,bs=e,v
end
end
end
end
if ag then
L.key,L.at=ag.key,ad
elseif L.key and ad-L.at<.6 then
local e=ab.Entries[L.key]
ag=e and(e.tier or 0)>=1 and L.key.Parent and e or nil
end
if not ag then
L.key=nil
end
return ag
end
function L.Show(ml)
local ad=_g()
local ui=ab.TagUI
local e=L.Pick(ad)
local aC=e~=nil
e=e or ab.Lead
if not ui then
return
end
if not ab.Enabled or not e or(e.tier or 0)<1 then
ui.tag.Enabled=false
if L.shown then
L.shown,L.on=nil,false
_j(c7.Render,c7)
end
return
end
local kJ,ah=L.Split(e)
local ax=eG[e.tier].." "..L.Join(e,kJ,ah)
ui.tag.Adornee=e.head
ui.strip.BackgroundColor3=fi[e.tier]
if ui.label.Text~=ax then
ui.label.Text=ax
end
ui.tag.Enabled=ab.ShowTag and e.head~=nil and e.head.Parent~=nil
if L.shown~=e.key or L.on~=aC or ml then
L.shown,L.on=e.key,aC
_j(c7.Render,c7)
end
end
function L.Lines()
local e=L.on and L.shown and ab.Entries[L.shown]or nil
if not(e and(e.tier or 0)>=1)then
e=ab.Lead
L.line="Most suspicious:"
else
L.line="Looking at:"
end
if not e then
return nil
end
local kJ,ah=L.Split(e)
return e,L.line,kJ or"Something is wrong with it",L.Guess(e,ah)
end
local cI=0
_a(aj,aF.Heartbeat:Connect(function(dt)
cI=cI+(dt or 0)
if cI>=.1 then
cI=0
_j(L.Show)
end
end))
return L
end)()
aa.EvEngine=(function()
local E={On=X.saved.eeOn~=false,st=_q({},{__mode="k"}),at=nil,acc=0,said=_q({},{__mode="k"}),last={}}
E.CAP=3.2
E.met=_z(X.saved.evMet)==_V and X.saved.evMet or{}
function E.Met(ev,aC)
if ev and ev~="Off"then
local c=E.met[ev]or{0,0}
E.met[ev]=c
c[aC and 1 or 2]=c[aC and 1 or 2]+1
X.saved.evMet=E.met
if aa.SaveSettings then
_j(aa.SaveSettings)
end
end
end
function E.Tested()
local a,b={},{}
for id in _F(aa.Result.TIPS,"Ev_(%w+)|")do
local c=E.met[id]
if c then
a[#a+1]=_c("%s %d/%d",id,c[1],c[1]+c[2])
else
b[#b+1]=id
end
end
return"Events caught/met: "..(#a>0 and _h(a,", ")or"none yet")..". Never met: ".._h(b,", ")
end
E.RUN_EV={Run=true,Red=true,Chase=true}
local function H0()
local C=ab.Core
return E.On and aa.event~="Off"and aa.event~="NoShoot"and aa.event~="Brake"and aa.event~="Krampus"and not(C and C.pure)and not cJ.lobbyNow()
end
local function CS(m)
local p=m.Parent
if p and p.Name=="Passengers"then
p=p.Parent
end
return p
end
local function kB(m)
local h=m:FindFirstChild(_0)
local d=h and(h:FindFirstChild("face")or h:FindFirstChildWhichIsA("Decal"))
return d and _d(d.Texture)or nil
end
local function dG(m)
local bM={}
for _,d in U(m:GetChildren())do
if d:IsA(_T)and aa.BODY[d.Name]then
local c=d.Color
bM[#bM+1]=d.Name.._c("%d%d%d",_p(c.R*10),_p(c.G*10),_p(c.B*10))
elseif d:IsA("Accessory")then
bM[#bM+1]="A"..d.Name
elseif d:IsA("Shirt")then
bM[#bM+1]="S".._d(d.ShirtTemplate)
elseif d:IsA("Pants")then
bM[#bM+1]="P".._d(d.PantsTemplate)
end
end
bM[#bM+1]="F".._d(kB(m))
_t(bM)
return _h(bM,"|")
end
local function i8(m)
local h=m:FindFirstChild(_0)
for _,d in U(h and h:GetDescendants()or{})do
if(d:IsA("PointLight")or d:IsA("SpotLight")or d:IsA("SurfaceLight"))and d.Enabled and d.Brightness>.2 then
return true
end
end
for _,d in U(m:GetDescendants())do
if d:IsA(_T)and d.Material==Enum.Material.Neon and d.Transparency<.8 and(d.Name:lower():find("eye")or(d.Parent and d.Parent.Name:lower():find("eye")))then
return true
end
end
return false
end
local function IU(d)
local c
_j(function()
c=d:IsA(_2)and d.Color.Keypoints[1].Value or d.Color
end)
if c and c.R>.4 then
return c.G/c.R<.42
end
end
local function fx(m,x)
for _,d in U(m:GetDescendants())do
if d:IsA(_2)and d.Enabled then
local fm=_m(d.Name.." "..(d.Parent and d.Parent.Name or""))
if _b(fm,"breath",1,true)or _b(fm,"cold",1,true)or _b(fm,"mist",1,true)or _b(fm,"head",1,true)or _b(fm,"mouth",1,true)then
x.breath=true
end
end
if(d:IsA(_2)or d:IsA("Fire")or d:IsA("PointLight"))and d.Enabled and IU(d)then
x.redAt=x.redAt or _g()
end
end
end
local function iR(m,x,dt)
local dq=aa.Monsters.part(m)
local e=0
for _,j in U(x.joints)do
if j.Parent then
local t=j.Transform
local cE=x.lt[j]
if cE then
local _,a=(cE:Inverse()*t):ToAxisAngle()
e=e+_k(a)
end
x.lt[j]=t
end
end
if dq then
local p=dq.Position
x.dp=x.lp and _x(p.X-x.lp.X,0,p.Z-x.lp.Z)or Vector3.zero
x.lp=p
x.above=E.originY and(p.Y-E.originY)or 0
x.y0=x.y0 or p.Y
x.up=dq.CFrame.UpVector.Y
x.rise=p.Y-x.y0
end
local Go=m:FindFirstChild(_W)
if Go and(aa.event=="SixSeven"or aa.event=="Clones")then
local a,b,h=m:FindFirstChild("LeftHand"),m:FindFirstChild("RightHand"),m:FindFirstChild(_0)
if a and b then
local ly,ry=Go.CFrame:PointToObjectSpace(a.Position).Y,Go.CFrame:PointToObjectSpace(b.Position).Y
if x.ly then
local dl,dr=ly-x.ly,ry-x.ry
x.reach=(x.reach or 0)+_k(dl)+_k(dr)
if _k(dl)>.02 and _k(dr)>.02 then
x.hn,x.hs=(x.hn or 0)+1,(x.hs or 0)+(dl*dr>0 and 1 or-1)
end
end
x.ly,x.ry=ly,ry
end
if h then
local lv=Go.CFrame:VectorToObjectSpace(h.CFrame.LookVector)
if _k(lv.Y)<.9 then
local fX=_C(_M(-lv.X,-lv.Z))
x.yawLo,x.yawHi=_l(x.yawLo or fX,fX),_e(x.yawHi or fX,fX)
end
end
end
x.energy,x.t,x.dt=x.energy+e,x.t+dt,dt
x.n=(x.n or 0)+1
if x.n%4==0 then
x.face,x.look0,x.glow,x.ticket=kB(m),dG(m),i8(m),m:FindFirstChild("Ticket",true)~=nil
if aa.event=="ColdSnap"or aa.event=="Candlelight"then
_j(fx,m,x)
end
end
local bj,h=_v.CurrentCamera,m:FindFirstChild(_0)
if bj and h then
local to=bj.CFrame.Position-h.Position
if to.Magnitude>.1 and h.CFrame.LookVector:Dot(to.Unit)>.9 then
x.look=x.look+dt
end
end
local h9=m:FindFirstChildOfClass("Humanoid")
local an=h9 and h9:FindFirstChildOfClass("Animator")
for _,tr in U(an and an:GetPlayingAnimationTracks()or{})do
local id=tr.Animation and tr.Animation.AnimationId
if id and tr.WeightCurrent>.3 then
x.anim[id]=(x.anim[id]or 0)+dt
end
end
end
local function c9(t)
local ag,bv=nil,0
for k,v in _f(t)do
if v>bv then
ag,bv=k,v
end
end
return ag
end
local function na(ac,rq,jH,G3)
if#ac<4 then
return nil
end
local cO={}
for _,x in U(ac)do
cO[#cO+1]=rq(x)
end
_t(cO)
local d3=cO[_N(#cO/2)]
for _,x in U(ac)do
local v=rq(x)
if v==cO[#cO]and v>=G3 and v>=d3*jH and cO[#cO-1]<=v*.5 then
return x
end
end
end
local function tu(ac,rq,jH)
if#ac<4 then
return nil
end
local cO={}
for _,x in U(ac)do
cO[#cO+1]=rq(x)
end
_t(cO)
local d3=cO[_N(#cO/2)]
for _,x in U(ac)do
local v=rq(x)
if v==cO[1]and d3>0 and v<=d3*jH and cO[2]>=d3*.6 then
return x
end
end
end
local function lU(ac,rq)
if#ac<4 then
return nil
end
local ek,of={},{}
for _,x in U(ac)do
local v=rq(x)
if v~=nil then
ek[v]=(ek[v]or 0)+1
of[v]=x
end
end
local aM=0
for _,n in _f(ek)do
aM=_e(aM,n)
end
if aM<#ac-1 then
return nil
end
for v,n in _f(ek)do
if n==1 and aM==#ac-1 then
return of[v]
end
end
end
E.RULE={["Not clapping"]=true,["Moves both hands together"]=true,["Breathes while everyone is frozen"]=true,["Head follows you as you walk"]=true,["Looks around (the others don't)"]=true}
function E.Judge(ac,ev,bJ)
local bM={}
local function b4(x,de,aD,bX,Lv,dF)
if not x then
return
end
local t=bM[x.m]or{n=0,str=0,labels={},fact=false}
bM[x.m]=t
t.n=(dF and t.n>0)and t.n or t.n+1
t.labels[#t.labels+1]=aD
if de>t.str then
t.str,t.label,t.case=de,aD,bX
end
t.fact=t.fact or Lv or false
end
local function iU(x)
return x.energy/_e(x.t,.5)
end
if ev=="Empty"then
for _,x in U(ac)do
if aa.Monsters.set[x.m]or x.m.Name=="Crawler"or(x.up or 1)<-.3 or(x.rise or 0)>3 or(x.above or 0)>4.5 then
b4(x,3.5,"On the ceiling in an empty wagon","Ceiling Crawler",true)
end
end
return bM
end
if E.RUN_EV[ev]then
for _,x in U(ac)do
if aa.Monsters.set[x.m]or x.m.Name=="Chaser"or(x.speed or 0)>9 then
b4(x,3.5,"Runs down the aisle","The Runner",true)
end
end
return bM
end
for _,x in U(ac)do
local BW=aa.Monsters.set[x.m]
if BW then
b4(x,3.5,BW.case=="Loose End"and"Stands on the half that is leaving"or"Is the event's monster",BW.case,true)
end
if _J(x.m)==_X and x.m:GetAttribute("FollowerUp")and _b(select(2,aa.Rules.Follow(x.m)),"Ambush",1,true)then
b4(x,3.5,"Waiting to jump you","The Ambush",true)
end
end
local ag=aa.EvWatch.Judge(ac,ev,bJ)
if next(ag)then
for m,t in _f(bM)do
if t.fact then
ag[m]=t
end
end
return ag
end
if bJ<1.5 then
return bM
end
if ev=="ColdSnap"then
local B6=lU(ac,function(x)return x.breath or false end)
if B6 and not B6.breath then
b4(B6,3.1,"No breath in the cold","Warm Blooded")
end
elseif ev=="Candlelight"then
local D5={}
for _,x in U(ac)do
if x.redAt then
D5[#D5+1]=x
end
end
if#D5==1 and#ac>=3 then
b4(D5[1],3.3,"Its flame burns red","Red Flame")
end
elseif ev=="Doppelganger"then
b4(lU(ac,function(x)return x.face end),3.1,"Its face isn't the one everyone else has","Doppelganger")
b4(lU(ac,function(x)return _J(x.m)==_X and x.m:FindFirstChildWhichIsA("FaceControls",true)~=nil end),3.0,"Has a player's face","Doppelganger")
elseif ev=="NightShift"then
b4(lU(ac,function(x)return x.face end),3.0,"Eyes open while everyone sleeps","Light Sleeper")
b4(lU(ac,function(x)
local id=c9(x.anim)
local n=id and aa.Signals.AnimName(_i(id,"%d%d%d%d+")or id)or id
return n and _b(n,"Sleep",1,true)and"Sleep"or id
end),2.9,"Not doing the sleeping animation","Light Sleeper")
b4(na(ac,iU,3,.15),2.9,"Moves while everyone sleeps","Light Sleeper")
elseif ev=="Frozen"or ev=="Mannequins"then
local bX=ev=="Mannequins"and"Display Model"or"Still Breathing"
b4(na(ac,iU,4,.05),3.0,"Moves while everyone is frozen",bX)
b4(lU(ac,function(x)return c9(x.anim)end),2.9,"Its animation keeps playing",bX)
elseif ev=="Birthday"then
b4(tu(ac,iU,.25),3.0,"Not clapping","Uninvited")
b4(lU(ac,function(x)return c9(x.anim)end),2.9,"Not doing the clapping animation","Uninvited")
elseif ev=="SixSeven"then
b4(lU(ac,function(x)return c9(x.anim)end),2.9,"Different 67 animation","Off Beat")
if bJ>2.5 then
b4(lU(ac,function(x)
if(x.hn or 0)<8 then
return nil
end
local c=x.hs/x.hn
return c>.5 and"together"or(c<-.5 and"alternate"or"mixed")
end),3.1,"Its hands don't do the 67 like everyone else's","Off Beat")
b4(tu(ac,function(x)return(x.reach or 0)/_e(x.t,.5)end,.12),2.9,"Barely does the 67 gesture","Off Beat")
end
elseif ev=="Clones"then
b4(lU(ac,function(x)return x.look0 end),3.1,"A detail differs from the other clones","Misprint")
b4(na(ac,function(x)return x.look end,4,1.2),2.8,"Keeps looking around","Misprint")
if bJ>3 then
b4(na(ac,function(x)return(x.yawHi or 0)-(x.yawLo or 0)end,2.5,25),3.0,"Looks around while the other clones don't","Misprint")
end
elseif ev=="Ticket"or ev=="TicketCheck"then
b4(lU(ac,function(x)return x.ticket end),3.0,"No ticket when everyone has one","Fare Dodger")
b4(na(ac,iU,3,.2),2.8,"Flinches at the ticket check","Fare Dodger")
elseif ev=="Brake"then
b4(tu(ac,iU,.2),2.7,"Doesn't sway with the brake",nil)
elseif ev=="Lights"or ev=="LightsOut"or ev=="Blackout"or ev=="Flashlight"then
b4(lU(ac,function(x)return x.glow end),3.1,"Glowing eyes in the dark","Night Eyes")
end
local aC,ns=nil,0
for _,x in U(ac)do
local mk=aa.marks[x.m]
if mk and mk.src~="prop"and E.RULE[mk.label]and _g()-mk.t<(mk.hold or 6)then
aC,ns=x,ns+1
end
end
if ns==1 and#ac>=3 then
local mk=aa.marks[aC.m]
b4(aC,mk.str,mk.label,mk.case,nil,true)
end
if not({Krampus=true,ColdSnap=true,Candlelight=true,Follower=true,Decouple=true,Parasite=true,Doppelganger=true,NightShift=true,Frozen=true,Mannequins=true,Birthday=true,SixSeven=true,Clones=true})[ev]then
b4(lU(ac,function(x)return x.face end),2.7,"Different face from everyone during the event",nil)
b4(lU(ac,function(x)return c9(x.anim)end),2.7,"Only one doing a different animation in the event",nil)
end
return bM
end
function E.Step(dt)
if not H0()then
if E.at then
E.at,E.st=nil,_q({},{__mode="k"})
end
return
end
if E.at~=aa.eventAt then
E.at,E.st,E.hold=aa.eventAt,_q({},{__mode="k"}),{}
E.live=_q({},{__mode="k"})
end
local r,bj=aa.root(),_v.CurrentCamera
local pL=(r and r.Position)or(bj and bj.CFrame.Position)
if not pL then
return
end
E.originY=r and r.Position.Y or(pL.Y-1.5)
local cS={}
local b3,d9={},{}
for _,m in U(cJ:List())do
b3[#b3+1],d9[m]=m,true
end
for m in _f(aa.Monsters.set)do
if not d9[m]then
b3[#b3+1]=m
end
end
for _,m in U(b3)do
local dq=aa.Monsters.part(m)
if dq and m.Parent and not aa.dead(m)and(dq.Position-pL).Magnitude<(aa.Monsters.set[m]and 90 or 45)then
local x=E.st[m]
if not x then
x={m=m,joints={},lt=_q({},{__mode="k"}),energy=0,t=0,look=0,speed=0,anim={}}
for _,d in U(m:GetDescendants())do
if d:IsA("Motor6D")then
x.joints[#x.joints+1]=d
end
end
x.face,x.look0,x.glow,x.ticket=kB(m),dG(m),i8(m),m:FindFirstChild("Ticket",true)~=nil
E.st[m]=x
end
_j(iR,m,x,dt)
local c=CS(m)
if c then
cS[c]=cS[c]or{}
_a(cS[c],x)
end
end
end
for _,ac in _f(cS)do
local xs,zs={},{}
for _,x in U(ac)do
xs[#xs+1],zs[#zs+1]=(x.dp or Vector3.zero).X,(x.dp or Vector3.zero).Z
end
_t(xs)
_t(zs)
local d3=_x(xs[_N(#xs/2)]or 0,0,zs[_N(#zs/2)]or 0)
for _,x in U(ac)do
local d=((x.dp or Vector3.zero)-d3).Magnitude
x.speed=_e(x.speed*.8,d/_e(x.dt or dt,.05))
x.energy=x.energy+d
end
end
local ev,bJ=aa.event,_g()-(aa.eventAt or _g())
local ad=_g()
for _,ac in _f(cS)do
local ok,bM=_j(E.Judge,ac,ev,bJ)
for m,t in _f(ok and bM or{})do
local de=t.fact and t.str or _l(E.CAP,t.str+.15*(t.n-1))
local aD="Event: "..t.label..(t.n>=2 and(" + "..(t.n-1).." more")or"")
E.live[m]={label=aD,case=t.case,str=de,t=ad,hold=6,src="event"}
local e2=aa.marks[m]
if not(e2 and e2.src~="event"and ad-e2.t<(e2.hold or 20))then
_j(aa.Mark,aa,m,aD,t.case,de,6,true)
if aa.marks[m]and aa.marks[m].label==aD then
aa.marks[m].src="event"
end
end
if E.said[m]~=aD then
E.said[m]=aD
bh:Add("tell","Event engine · "..bh:Name(m)..": ".._h(t.labels,", ")..(t.case and(" ("..t.case..")")or""))
end
local h=E.hold[m]or 0
E.hold[m]=h+dt
end
for m in _f(E.hold)do
if not(ok and bM[m])and E.st[m]and table.find(ac,E.st[m])then
E.hold[m]=0
end
end
end
E.lastAt=ad
end
_a(aj,aF.Heartbeat:Connect(function(dt)
E.acc=E.acc+dt
if E.acc>=.25 then
local d=E.acc
E.acc=0
_j(E.Step,d)
end
end))
return E
end)()
aa.EvWatch=(function()
local V={st=_q({},{__mode="k"}),acc=0,sleep=34}
local xM={Off=true,NoShoot=true,Krampus=true,Brake=true}
V.NAME={NightShift="Night Shift",SixSeven="67",Ticket="Ticket Check",TicketCheck="Ticket Check",ColdSnap="Cold Snap",Follower="The Ambush",Decouple="Decoupling",Empty="Empty or not?",Lights="Lights Out",LightsOut="Lights Out",Flashlight="Lights Out",UpsideDown="Upside Down",Frozen="Frozen",Birthday="Birthday",Red="Run"}
function V.Active()
local C=ab.Core
return aa.EvEngine.On and not xM[aa.event]and not(C and C.pure)and not cJ.lobbyNow()
end
local function bi(m)
local p={}
for _,n in U({_0,_W,"LowerTorso",_U,"LeftHand","RightHand","LeftLowerArm","RightLowerArm","LeftUpperArm","RightUpperArm"})do
p[n]=m:FindFirstChild(n)
end
p.suit=p.UpperTorso and p.UpperTorso:FindFirstChildWhichIsA("MeshPart")
for _,d in U(p.Head and m:GetDescendants()or{})do
if d:IsA("Motor6D")and d.Name=="Neck"then
p.neck=d
end
end
return p
end
local function az(m,ad)
local r=V.st[m]
if not r then
r={m=m,t0=ad,p=bi(m),over=0,most=0,fit={},sec={},hand=0,handT=0,hn=0,hs=0,stop=0}
V.st[m]=r
end
return r
end
local function Fa(v)
return _C(_M(-v.X,-v.Z))
end
local function GL()
local aw={}
for _,pl in U(cm:GetPlayers())do
local c=pl.Character
local h=c and(c:FindFirstChild(_0)or c:FindFirstChild(_U))
if h then
aw[pl]=h.Position
end
end
return aw
end
local function Jv(r,fN,dt)
local hd,ut=r.p.Head,r.p.UpperTorso
if not(hd and ut)then
return
end
local lk=ut.CFrame:VectorToObjectSpace(hd.CFrame.LookVector)
if _k(lk.Y)>.94 then
return
end
local fX=Fa(lk)
local by=_b(_d(r.m:GetAttribute("IdleAnim")or r.m:GetAttribute(_4)),"Sleep",1,true)and _k(fX)-V.sleep or 0
if by>5 and _k(fX)<100 then
r.over=r.over+dt
if r.over>=.2 then
r.most=_e(r.most,by)
end
else
r.over=_e(0,r.over-dt)
end
if r.p.neck then
local c=r.p.neck.C0
r.c0=r.c0 or c
local _,a=(r.c0:Inverse()*c):ToAxisAngle()
r.neck=_e(r.neck or 0,_C(_k(a)))
end
for pl,dN in _f(fN)do
local to=dN-hd.Position
local l=ut.CFrame:VectorToObjectSpace(to)
local b=Fa(l)
if to.Magnitude<40 and _k(b)<115 then
b=_B(b,-58,58)
local f=r.fit[pl]or{n=0,b=0,y=0,bb=0,yy=0,by=0}
r.fit[pl]=f
local k=.985
f.n,f.b,f.y,f.bb,f.yy,f.by=f.n*k+1,f.b*k+b,f.y*k+fX,f.bb*k+b*b,f.yy*k+fX*fX,f.by*k+b*fX
local vb,vy,c=f.bb/f.n-(f.b/f.n)^2,f.yy/f.n-(f.y/f.n)^2,f.by/f.n-f.b*f.y/f.n^2
f.ok=false
if f.n>=12 and vb>80 and vy>170 then
local gU,Fk=c/_Q(vb*vy),c/vb
f.ok=gU>=.86 and Fk>=.35 and Fk<=1.8
end
f.hold=f.ok and(f.hold or 0)+dt or 0
if f.hold>=.5 then
r.follow=_e(r.follow or 0,f.hold)
end
end
end
end
local function vd(r,ad,bJ)
local a,hd,h=r.p.UpperTorso,r.p.Head,r.p.HumanoidRootPart
if not(a and h)then
return
end
local cf=h.CFrame
local q={cf:PointToObjectSpace(a.Position),cf:VectorToObjectSpace(a.CFrame.LookVector),a.Size}
if hd then
q[4],q[5]=cf:PointToObjectSpace(hd.Position),cf:VectorToObjectSpace(hd.CFrame.LookVector)
end
if r.p.suit then
q[6]=r.p.suit.Size
end
local d=0
for i,v in _f(q)do
d=d+((r.q and r.q[i])and(v-r.q[i]).Magnitude or 0)
end
if r.q and bJ>2.5 then
local k=_p(ad)
r.sec[k]=(r.sec[k]or 0)+d
end
r.q=q
end
local function Jx(r,dt,bJ)
local ut,a,b=r.p.UpperTorso,r.p.LeftHand,r.p.RightHand
if not(ut and a and b)then
return
end
local l,q=ut.CFrame:PointToObjectSpace(a.Position),ut.CFrame:PointToObjectSpace(b.Position)
if r.l and bJ>2 then
local dl,dr=l-r.l,q-r.r
r.hand,r.handT=r.hand+dl.Magnitude+dr.Magnitude,r.handT+dt
for i,n in U({"LeftLowerArm","RightLowerArm","LeftUpperArm","RightUpperArm"})do
local v=r.p[n]and ut.CFrame:VectorToObjectSpace(r.p[n].CFrame.UpVector+r.p[n].CFrame.LookVector)
if v and r.arm and r.arm[i]then
r.hand=r.hand+(v-r.arm[i]).Magnitude
end
r.arm=r.arm or{}
r.arm[i]=v
end
if _k(dl.Y)>.015 and _k(dr.Y)>.015 then
r.hn,r.hs=r.hn+1,r.hs+(dl.Y*dr.Y>0 and 1 or-1)
end
end
r.l,r.r=l,q
end
local function Iu(m)
local t={}
local function q(c)
return _c("%d.%d.%d",_p(c.R*12+.5),_p(c.G*12+.5),_p(c.B*12+.5))
end
local eL=aa.BODY
for _,d in U(m:GetDescendants())do
local up=d.Parent
local on=up and up~=m and(up.Name.."/"..d.Name)or d.Name
local m6=_b(d.Name,"FTAHub",1,true)~=nil
if d:IsA("Accessory")then
t["wears "..d.Name]=1
elseif d:IsA("Shirt")then
t["its shirt"]=d.ShirtTemplate
elseif d:IsA("Pants")then
t["its trousers"]=d.PantsTemplate
elseif d:IsA("Decal")then
t[(d.Name=="FaceLines"or d.Name=="face")and"its face"or"its "..d.Name]=_d(d.Texture)
elseif d:IsA(_3)then
t["the shape of its "..(up and up.Name or"?")]=_c("%s %.2f %.2f %.2f",_d(d.MeshId),d.Scale.X,d.Scale.Y,d.Scale.Z)
elseif d:IsA(_T)and(eL[d.Name]or(up and eL[up.Name]))then
t["the colour of its "..on]=q(d.Color)
t["the size of its "..on]=_c("%.1f %.1f %.1f",d.Size.X,d.Size.Y,d.Size.Z)
t["how solid its "..on.." is"]=d.Transparency>.5 and 1 or 0
elseif d:IsA(_T)and not m6 and(up==m or(up and up:IsA("Accessory")))then
t["it has "..on]=1
t["the colour of "..on]=q(d.Color)
end
end
return t
end
local function GU(ac)
local aC,bU={},{}
for i,r in U(ac)do
aC[i]=Iu(r.m)
for k in _f(aC[i])do
bU[k]=true
end
end
local iH,hQ,cW={},{},{}
for k in _f(bU)do
cW[#cW+1]=k
end
_t(cW)
for _,k in U(cW)do
local ek,fN={},{}
for i in U(ac)do
local v=aC[i][k]==nil and"none"or aC[i][k]
ek[v],fN[v]=(ek[v]or 0)+1,i
end
for v,n in _f(ek)do
if n==1 then
for _,c in _f(ek)do
if c==#ac-1 then
iH[fN[v]]=(iH[fN[v]]or 0)+1
hQ[fN[v]]=hQ[fN[v]]or k
end
end
end
end
end
local ag,n=nil,0
for i in _f(iH)do
ag,n=i,n+1
end
if n==1 then
return ac[ag],hQ[ag]
end
end
local function pW(ac,o1,rR,uP)
local fm,lv,dQ=nil,_A,_A
for _,r in U(ac)do
local v=o1(r)
if v==nil then
return nil
end
if v<lv then
fm,lv,dQ=r,v,lv
else
dQ=_l(dQ,v)
end
end
if fm and dQ>=rR and lv<=dQ*uP then
return fm,lv,dQ
end
end
local function dK(ac,o1)
local ek,fN={},{}
for _,r in U(ac)do
local v=o1(r)
if v==nil then
return nil
end
ek[v],fN[v]=(ek[v]or 0)+1,r
end
for v,n in _f(ek)do
if n==1 then
for _,c in _f(ek)do
if c==#ac-1 and c>=2 then
return fN[v],v
end
end
end
end
end
local function ew(r,au,ad,Bg)
r.keep=r.keep or{}
local k=r.keep[au]
if not k or ad-k[2]>.8 then
k={ad,ad}
r.keep[au]=k
end
k[2]=ad
return ad-k[1]>=Bg
end
local lJ={}
function lJ.NightShift(ac,bW,ad,bJ)
local iH,aM,aO,jt={},0,0,0
for _,r in U(ac)do
jt=jt+(r.most>0 and 1 or 0)
end
if jt>=2 then
for _,r in U(ac)do
V.sleep=_l(44,_e(V.sleep,V.sleep+r.most*.5))
r.most,r.over=0,0
end
return
end
for _,r in U(ac)do
local v=(r.most>=5 and 2 or 0)+(r.follow and 2 or 0)+((r.neck or 0)>=10 and 1 or 0)
iH[r]=v
if v>aM then
aM,aO=v,aM
else
aO=_e(aO,v)
end
end
for _,r in U(ac)do
if iH[r]==aM and aM>=1 and aO<=aM-2 or(iH[r]==aM and aM>=1 and aO==0)then
bW(r,aM>=4 and 3.5 or(aM>=2 and 3.18 or 2.9),r.follow and"Its head follows you while it pretends to sleep"or(r.most>=5 and"Its head is turned too far for someone asleep")or"Its head is being moved while it sleeps","Light Sleeper",aM>=4)
end
end
local s=bJ>1.5 and dK(ac,function(r)
local d=r.p.Head and(r.p.Head:FindFirstChild("FaceLines")or r.p.Head:FindFirstChildWhichIsA("Decal"))
return d and _d(d.Texture)or"none"
end)
if s and ew(s,"eyes",ad,.6)then
bW(s,3.18,"Its eyes are open while everyone sleeps","Light Sleeper")
end
end
function lJ.Frozen(ac,bW,ad,bJ)
if bJ<5 or#ac<2 then
return
end
local eI,ag,bn,ay={},nil,0,0
local k=_p(ad)
for _,r in U(ac)do
local n,cV=0,0
for i=1,5 do
local v=r.sec[k-i]or 0
n,cV=n+(v>.012 and 1 or 0),cV+v
end
eI[r]={n,cV}
end
for r,h in _f(eI)do
if h[1]>bn then
ag,bn=r,h[1]
end
end
for r,h in _f(eI)do
if r~=ag then
ay=_e(ay,h[1])
if ag and h[2]>.3*eI[ag][2]then
ay=9
end
end
end
if ag and bn>=3 and ay<=1 then
local ok=bn>=4 and ay==0 and bJ>7
bW(ag,ok and 3.5 or 3.18,aa.event=="Mannequins"and"It breathes, plastic doesn't"or"Its chest still moves while time is stopped",aa.event=="Mannequins"and"Display Model"or"Still Breathing",ok)
end
end
lJ.Mannequins=lJ.Frozen
function lJ.Birthday(ac,bW,ad,bJ)
if bJ<4 or#ac<3 then
return
end
local r=pW(ac,function(r)
return r.handT>1.2 and r.hand/r.handT or nil
end,.4,.12)
if r and ew(r,"clap",ad,.8)then
bW(r,3.18,"It isn't clapping","Uninvited")
end
end
function lJ.SixSeven(ac,bW,ad,bJ)
if bJ<3.5 or#ac<3 then
return
end
local r=dK(ac,function(r)
if r.hn<14 then
return nil
end
local c=r.hs/r.hn
return c>.45 and"together"or(c<-.45 and"turns"or nil)
end)
if r and ew(r,"hands",ad,.8)then
bW(r,3.18,"Its hands don't do the 67 like everyone else's","Off Beat")
return
end
r=pW(ac,function(o)
return o.handT>1.2 and o.hand/o.handT or nil
end,.4,.12)
if r and ew(r,"still",ad,1.5)then
bW(r,3.0,"It doesn't do the 67","Off Beat")
end
end
function lJ.Clones(ac,bW,ad,bJ)
if bJ<1 or#ac<3 then
return
end
if ad-(V.cloneAt or-99)>.9 then
V.cloneAt=ad
V.clone,V.cloneWhat=GU(ac)
end
if V.clone and ew(V.clone,"clone",ad,1.2)then
local w=_d(V.cloneWhat)
w=_o(_o(w,"HandMesh","hand"),"[%w_]+/","")
bW(V.clone,3.18,_b(w,"^wears ")and"It is the only clone that "..w or _b(w,"^it has ")and"Only this clone has ".._r(w,8)or"This clone is different: "..w,"Misprint")
end
end
function lJ.Doppelganger(ac,bW,ad,bJ)
if bJ<.8 or#ac<3 then
return
end
local r=dK(ac,function(o)
local d=o.p.Head and(o.p.Head:FindFirstChild("face")or o.p.Head:FindFirstChildWhichIsA("Decal"))
return d and _d(d.Texture)or"none"
end)
if r and ew(r,"face",ad,.6)then
bW(r,3.18,"Its face isn't the one everyone else has","Doppelganger")
end
end
local function Ah(ac)
local cA=ac[1]and ac[1].m.Parent
cA=cA and cA.Name=="Passengers"and cA.Parent or cA
for _,d in U(cA and cA:GetChildren()or{})do
if d:IsA(_Y)and d.Name~="Passengers"and d:FindFirstChildOfClass("Humanoid")and not cm:GetPlayerFromCharacter(d)and not aa.Monsters.set[d]then
return d:FindFirstChild(_U)or d:FindFirstChild(_0)
end
end
end
function lJ.Ticket(ac,bW,ad,bJ)
if#ac<3 then
return
end
local r,fR=dK(ac,function(o)
return o.m:FindFirstChild("Ticket",true)~=nil and"yes"or"no"
end)
if r and fR=="no"and bJ>1.5 and ew(r,"ticket",ad,1)then
bW(r,3.18,"Everyone has a ticket except this one","Fare Dodger")
end
local c=Ah(ac)
if not c then
return
end
local p,dt=c.Position,V.condT and ad-V.condT or 0
local et=V.cond and dt>0 and dt<1 and(p-V.cond).Magnitude/dt<.8
V.walked=(V.walked or 0)+(V.cond and dt<1 and(p-V.cond).Magnitude or 0)
V.cond,V.condT=p,ad
if et and V.walked>3 then
local dT,nd,aO=nil,_A,_A
for _,o in U(ac)do
local h=o.p.HumanoidRootPart
local d=h and(h.Position-p).Magnitude or _A
if d<nd then
dT,nd,aO=o,d,nd
else
aO=_l(aO,d)
end
end
if dT and nd<7 and aO>nd+.8 then
dT.stop=dT.stop+dt
end
end
local ag,bv,dQ=nil,0,0
for _,o in U(ac)do
if o.stop>bv then
ag,bv,dQ=o,o.stop,bv
else
dQ=_e(dQ,o.stop)
end
end
if ag and bv>=2.5 and bv>=2*dQ+.8 then
bW(ag,3.1,"The conductor stopped at this one","Fare Dodger")
end
end
lJ.TicketCheck=lJ.Ticket
function lJ.ColdSnap(ac,bW,ad,bJ)
if bJ<2 or#ac<3 then
return
end
local r,fR=dK(ac,function(o)
for _,d in U(o.m:GetDescendants())do
if d:IsA(_2)and d.Enabled then
local at=_m(d.Name.." "..(d.Parent and d.Parent.Name or""))
if _b(at,"breath",1,true)or _b(at,"cold",1,true)or _b(at,"mist",1,true)or _b(at,"head",1,true)or _b(at,"mouth",1,true)then
return"yes"
end
end
end
return"no"
end)
if r and fR=="no"and ew(r,"breath",ad,1.5)then
bW(r,3.18,"No breath in the cold","Warm Blooded")
end
end
function lJ.Parasite(ac,bW,ad)
local p=aa.parasite
if not(p and p.to)then
V.host=nil
return
end
V.host=p
for _,r in U(ac)do
if r.m==p.to and ad>=p.land then
bW(r,3.5,"The parasite is in this body","Hitchhiker",true)
end
end
end
function V.Claps(m)
local r=V.st[m]
if aa.event~="Birthday"or not r or r.handT<.8 or r.hand/r.handT<.4 then
return false
end
local v={}
for _,o in _f(V.st)do
if o.handT>.8 and o.m.Parent==m.Parent then
v[#v+1]=o.hand/o.handT
end
end
_t(v)
return#v>=3 and r.hand/r.handT>=.5*v[_N(#v/2)]
end
function V.Judge(ac,ev,bJ)
local aw={}
if not lJ[ev]or not V.Active()then
return aw,false
end
local ad,rs=_g(),{}
for _,x in U(ac)do
if _J(x.m)==_X and not aa.Monsters.set[x.m]and x.m:FindFirstChild(_0)then
rs[#rs+1]=az(x.m,ad)
end
end
lJ[ev](rs,function(r,de,aD,bX,cy)
local o=aw[r.m]
if not o or o.str<de then
aw[r.m]={n=1,str=de,labels={aD},label=aD,case=bX,fact=cy or false}
end
end,ad,bJ)
local ag,n=nil,0
for m,o in _f(aw)do
n=n+1
if not ag or o.str>aw[ag].str then
ag=m
end
end
if n>=2 then
local nu=aw[ag]
for m,o in _f(aw)do
if m~=ag and o.str>=nu.str then
return{},true
end
end
aw={[ag]=nu}
end
return aw,true
end
function V.Step(dt)
V.acc=V.acc+(dt or 0)
if V.acc<.09 then
return
end
local d=V.acc
V.acc=0
if not V.Active()then
if V.at then
V.at,V.st,V.clone,V.cond,V.walked=nil,_q({},{__mode="k"}),nil,nil,0
end
return
end
if V.at~=aa.eventAt then
V.sleep=34
V.at,V.st,V.clone,V.cloneAt,V.cond,V.condT,V.walked=aa.eventAt,_q({},{__mode="k"}),nil,nil,nil,nil,0
end
local ev,ad=aa.event,_g()
local bJ=ad-(aa.eventAt or ad)
local A8,et,JT=ev=="NightShift",ev=="Frozen"or ev=="Mannequins",ev=="Birthday"or ev=="SixSeven"
if not(A8 or et or JT)or d>.6 then
return
end
local fN=A8 and GL()or nil
for _,m in U(ab.Core.passengers())do
if m.Parent and not aa.dead(m)and m.Name~="Chaser"and m.Name~="Crawler"then
local r=az(m,ad)
if A8 and bJ>2 then
Jv(r,fN,d)
elseif et then
vd(r,ad,bJ)
elseif JT then
Jx(r,d,bJ)
end
end
end
end
_a(aj,aF.Heartbeat:Connect(function(dt)
local ok,ht=_j(V.Step,dt)
if not ok and not V.warned then
V.warned=true
warn("[Find the Anomaly Hub] event engine error: ".._d(ht))
end
end))
return V
end)()
aa.Rules=(function()
local R={file="FindTheAnomalyHub/rules.json",quiet=_q({},{__mode="k"}),said=_q({},{__mode="k"}),holds=_q({},{__mode="k"}),muted=0}
local b9=game:GetService("HttpService")
local D={v=1,k={},years={},hats=0,n=0,moved=false}
_j(function()
if X.isfile and X.isfile(R.file)then
local t=b9:JSONDecode(X.readfile(R.file))
if _z(t)==_V and t.v==1 then
for k,v in _f(t)do
if _z(D[k])==_z(v)then
D[k]=v
end
end
end
end
end)
R.D=D
function R.Save()
if X.writefile then
_j(function()
X.writefile(R.file,b9:JSONEncode(D))
end)
end
end
function R.Reset()
D.k,D.years,D.hats,D.n={},{},0,0
R.Save()
end
local LZ={
{"yearhat",{year=1}},{"phone",{orient=1,print=1,text=1}},{"pen",{orient=1,spin=1}},
{"coffee",{orient=1,dwell=1}},{"cocoa",{orient=1,dwell=1}},{"mug",{orient=1,dwell=1}},{"cup",{orient=1,dwell=1}},
{"newspaper",{orient=1,away=1,spin=1,text=1,print=1}},{"notebook",{away=1,spin=1,text=1,print=1}},
{"page",{away=1,spin=1}},{"book",{away=1,spin=1,text=1,print=1}},{"bag",{size=1,extra=1}},{"snowman",{light=1}},{"watch",{missing=1}},
}
function R.Prop(ah,hQ)
local n=_m(_d(ah or""))
if _b(n,"headphone",1,true)then
return false
end
for _,p in U(LZ)do
if _b(n,p[1],1,true)then
return p[2][hQ]~=nil
end
end
return false
end
function R.Proven(au)
local e=D.k[au]
return e~=nil and D.n>=30 and e[1]>=4 and e[2]==0
end
function R.Mute(m,au)
if R.Proven(au)then
return false
end
local q=R.quiet[m]or{}
R.quiet[m]=q
if not q[au]then
q[au],R.muted=_g(),R.muted+1
end
return true
end
function R.Teach(x,cz)
local nF=x and ab.Ledger.Cut(x)or _A
local function rU(m,i,Gp)
if R.said[m]then
return
end
R.said[m]=true
for au,t in _f(R.quiet[m]or{})do
if t<Gp then
local e=D.k[au]or{0,0}
D.k[au]=e
e[i]=_l(e[i]+1,99)
end
end
end
if x then
rU(x,1,nF)
end
for _,m in U(cz or{})do
if m~=x then
if not R.said[m]then
D.n=_l(D.n+1,9999)
end
rU(m,2,_A)
end
end
R.Save()
end
function R.Held(m,au,on,GD)
local h=R.holds[m]or{}
R.holds[m]=h
if not on then
h[au]=nil
return false
end
h[au]=h[au]or _g()
return _g()-h[au]>=GD
end
local function fR(t,...)
t=_m(_d(t or""))
for _,w in U({...})do
if _b(t,w,1,true)then
return true
end
end
return false
end
local function eV(m)
return ab.Core and ab.Core.sus[m]
end
function R.Jerk(h)
local n,cE=0,nil
for i=2,#h do
local d=h[i]-h[i-1]
if d.Magnitude>=6 then
if cE and d.Unit:Dot(cE)<-.5 then
n=n+1
end
cE=d.Unit
end
end
return n
end
function R.Owner(m,lE)
local cY=_i(lE,"^%S+")or lE
for _,c in U(m:GetChildren())do
if(c:IsA(_Y)or c:IsA("Tool"))and c.Name~=cY and c:FindFirstChild(cY,true)then
return c.Name.." "..lE
end
end
return lE
end
function R.Pose(m,s,f,kn,lE,e,hi,lo)
local av=_d(s.idle)
if kn=="grip"or kn=="prophand"or kn=="spin"or kn=="dwell"then
lE=R.Owner(m,lE)
end
local kH,Fc=e[1]-hi,lo-e[2]
local by=_e(kH,Fc)
if kn=="still"then
return false
elseif(kn=="flips"or kn=="jitter")and not aa.Body.Real(m,"Twitch")then
return false
elseif kn=="flips"or kn=="jitter"then
local cs=eV(m)
local Lk=kn=="flips"and(e[1]>=4 and((s.swing and s.swing[lE])or 0)>=8)or(cs and cs.jerk and(cs.jerk[lE]or 0)>=3)
if not Lk then
return false
end
for o,GP in _f(ab.Core.sus)do
if o~=m and o.Parent==m.Parent and GP.idle==s.idle and not GP.dead and GP.f[f]and GP.f[f][1]>=.6*e[1]then
return false
end
end
return true
elseif kn=="pose"then
return fR(av,"legscrossed")and fR(lE,"hip","knee")and kH>=15
elseif kn=="spin"then
return R.Prop(lE,"spin")
elseif kn=="grip"then
return R.Prop(_i(lE,"^%S+"),"orient")and by>=.5
elseif kn=="prophand"then
return R.Prop(lE,"away")and kH>=.3
elseif kn=="dwell"then
return R.Prop(lE,"dwell")and e[1]>=6
elseif kn=="faceup"or kn=="faceturn"then
local cs=eV(m)
local c=cs and cs.f[f]
if kn=="faceturn"then
return kH>=3 and e[1]>=72 and(not c or c[1]>=68)
elseif Fc>=4 and e[2]<48 then
return not c or c[2]<52
end
return fR(av,"sleep")and kH>=20
elseif kn=="swing"then
return fR(lE,"neck","shoulder","knee","wrist","elbow")and e[1]>=(fR(lE,"elbow")and 25 or 12)
elseif kn=="c0off"or kn=="c0pos"or kn=="c1pos"or kn=="tr"then
return not fR(lE,"root","waist","hip","ankle")and(kn=="tr"or by>=.2)
elseif kn=="chest"then
return fR(av,"armscrossed")
elseif kn=="nparts"then
return fR(av,"watch","bag","rummage")
elseif kn=="seaty"then
return by>=.15
elseif kn=="size"then
return fR(lE,"head","arm","hand","leg","foot")
elseif kn=="stares"then
return kH>=2
elseif kn=="unseen"then
return kH>=.3 and aa.Body.Away(m)>=2
elseif kn=="snap"then
return e[1]>=35
end
return true
end
function R.Key(m,au,aL)
local av=m:GetAttribute(_4)
local gj=false
if _b(au,"^prop[^:]")or au=="shadow"or(au=="colour"and _b(aL,"^Clothes"))then
gj=true
elseif au=="hidden"then
gj=not fR(av,"bag","rummage")
elseif _b(au,"^snd:")then
gj=not(aa.Reader and aa.Reader.Spooky and aa.Reader.Spooky(_r(au,5)))
end
return not(gj and R.Mute(m,au))
end
local L9={year=true,blank=true,text=true,named=true,remote=true,propstate=true,module=true,gamecode=true,attr=true}
local qS={upright="orient",parts="extra",size="size",print="print"}
function R.Flag(m,ak,bM,e5)
if L9[ak]then
return true
end
if qS[ak]and R.Prop(e5,qS[ak])then
return true
end
if ak=="diff"and _b(bM,"MeshPart",1,true)and(_b(bM,"Arm",1,true)or _b(bM,"Hand",1,true))then
return true
end
local ks=_m(ak.."/".._d(bM))
if fR(ks,"clear","see-through","transp","colour","material","reflect","shadow")and not fR(ks,"head","torso","arm","leg","hand","body","suit")then
return false
end
local e=aa.Novel.mem[(_o(ak.."/"..bM,"[=;~|\n]",""))]
if e and e.hit>=4 and e.miss==0 then
return true
end
return not R.Mute(m,"flag:"..ak.."/".._o(_d(bM),"[%d%.]+","#"))
end
function R.Clue(s,ak,aD,id)
if(_b(ak,"Size",1,true)or _b(ak,"|C0",1,true)or _b(ak,"|C1",1,true)or _b(ak,"Scale",1,true))and _k(aa.Body.Scale(s.m)-1)>.03 then
return false
end
if _b(aD or"","joint is out of place",1,true)then
return false
end
if id then
return _b(ak,"^act:")~=nil or aa.Body.Real(s.m,id)or not R.Mute(s.m,"bp:".._o(ak,"[%d%.]+","#").."/"..id)
end
local w=_m(aD or"")
local ok
if _b(ak,"^chg:P:")or _b(ak,"^ptpl:")or _b(ak,"^pextra:")then
ok=_b(w,"snowman's eyes",1,true)~=nil
elseif _b(ak,"^p%a+:")or ak=="idle"or ak=="speed"or ak=="noanim"or _b(ak,"^snd:")or _b(ak,"^anim:")or _b(ak,"^shrink:")then
ok=false
if _b(ak,"^pose:")then
ok=(_b(ak,_0,1,true)~=nil or _b(ak,"UpperArm",1,true)~=nil)and(_s(_i(aD,"(%d+)°"))or 0)>=65
end
elseif _b(ak,"^subtle:")or ak=="shift"then
ok=false
elseif _b(ak,"Color",1,true)or _b(ak,"Material",1,true)or _b(w,"colour",1,true)or _b(w,"material",1,true)then
ok=_b(ak,_0,1,true)~=nil or _b(ak,"HandMesh",1,true)~=nil
else
ok=true
end
return ok or not R.Mute(s.m,"bp:".._o(ak,"[%d%.]+","#"))
end
function R.ExtraFace(m,yY,k)
local hF=(k:IsA(_T)or k:IsA(_Y))and(k.Name==_0 or k:FindFirstChildWhichIsA("Decal",true)~=nil or _b(_m(k.Name),"face",1,true)~=nil)
if hF then
for _,c in U(yY.Parent and yY.Parent:GetChildren()or{})do
if c~=yY and c.Name~=yY.Name and c:FindFirstChild(k.Name)then
hF=false
end
end
end
return R.Held(m,"xf:"..k.Name,hF,2)
end
function R.Expected()
local b3,ag,bn=0,nil,0
for y,c in _f(D.years)do
b3=b3+c
if c>bn then
ag,bn=_s(y),c
end
end
if b3>=8 and bn>=.8*b3 then
return ag,true
end
if b3>=3 and bn==b3 then
return ag,false
end
local t=os.date("*t")
return t.month>=7 and t.year+1 or t.year,false
end
function R.Hats(gM)
local cS={}
for _,h in U(gM)do
local c=cS[h.car]or{n=0,y={}}
cS[h.car]=c
c.n=c.n+1
c.y[h.y]=(c.y[h.y]or 0)+1
if not R.holds[h.m]or not R.holds[h.m].hat then
R.Held(h.m,"hat",true,0)
D.years[_d(h.y)]=(D.years[_d(h.y)]or 0)+1
end
end
local aw={}
local CE,cy=R.Expected()
for _,h in U(gM)do
local c=cS[h.car]
local eM,mn=nil,0
for y,k in _f(c.y)do
if k>mn then
eM,mn=y,k
end
end
local d7=c.n>=3 and mn==c.n-1 and eM or CE
local dK=h.y~=d7 and c.y[h.y]==1
if R.Held(h.m,"year",dK,1)then
aw[#aw+1]={h=h,want=d7,sure=(cy and h.y~=CE)or(c.n>=3 and mn==c.n-1)}
end
end
return aw
end
function R.Ambush()
local ev=_m(_d(aa.event))
return _b(ev,"follower",1,true)~=nil or _b(ev,"ambush",1,true)~=nil
end
function R.Follow(m)
if R.Ambush()then
return true,"Waiting to lunge (The Ambush)"
end
for _,o in U(m.Parent and m.Parent:GetChildren()or{})do
if o~=m and o:GetAttribute("FollowerUp")then
return false,""
end
end
return true,"The game marked this passenger"
end
function R.Trim(hi,lo,kU)
local n=#hi
if n<10 then
return
end
local hZ,k=hi[_N(n*.75)],_p(n*.12)
local gX=_e(2*kU,1.2*(hZ-hi[1]))
for i=n-k+1,n do
if hi[i]-hi[i-1]>gX then
for j=n,i,-1 do
_u(hi,j)
end
break
end
end
n=#lo
k=_p(n*.12)
hZ=lo[_e(1,_p(n*.25))]
gX=_e(2*kU,1.2*(lo[n]-hZ))
for i=k,1,-1 do
if lo[i+1]-lo[i]>gX then
for _=1,i do
_u(lo,1)
end
break
end
end
end
R.bent=_q({},{__mode="k"})
function R.HeadName(m,aL)
if not _b(aL,"not on its neck",1,true)then
return aL
end
local hd,ut=m:FindFirstChild(_0),m:FindFirstChild(_W)
local nk=hd and hd:FindFirstChild("Neck")
if ut and nk and nk:IsA("Motor6D")and nk.Transform.Position.Magnitude<.15 then
local up=hd.CFrame.LookVector:Dot(ut.CFrame.UpVector)
if up>.75 then
R.bent[m]="Its head is bent right back (Look Up)"
elseif up<-.75 and fR(m:GetAttribute(_4),"sleep")then
R.bent[m]="Its head dropped too far (Dead Asleep)"
end
end
return R.bent[m]or aL
end
function R.Report()
local ag={}
for k,e in _f(D.k)do
if e[1]>=4 and e[2]==0 then
ag[#ag+1]=k
end
end
_t(ag)
return _c("Clues kept silent because no anomaly in the game's list works like that: %d this session. %s",R.muted,#ag>0 and("Your games proved these, so they count now: ".._h(ag,", ",1,_l(#ag,8)))or"None of them has proved itself yet.")
end
return R
end)()
aa.Stand=(function()
local K={of=_q({},{__mode="k"}),acc=0}
local xM={Pole=true,WindowLean=true,Dead=true}
function K.Up(m)
local dq,n=m:FindFirstChild(_U),0
if not dq then
return nil
end
local up=dq.CFrame.UpVector
for _,ba in U({"Left","Right"})do
local a,b,c=m:FindFirstChild(ba.."UpperLeg"),m:FindFirstChild(ba.."LowerLeg"),m:FindFirstChild(ba.."Foot")
if not(a and b and c)then
return nil
end
local u,v=a.Position-b.Position,b.Position-c.Position
if u.Magnitude>.05 and v.Magnitude>.05 and u.Unit:Dot(up)>.85 and v.Unit:Dot(up)>.8 then
n=n+1
end
end
return n==2
end
function K.Of(m)
local r=K.of[m]
return r and r.at and r or nil
end
function K.Text(m)
local r=K.Of(m)
return r and(r.dark and"Stood up in the dark (Night Stand)"or"Stood up from its seat")or nil
end
function K.Step(dt)
K.acc=K.acc+dt
if K.acc<.25 then
return
end
K.acc=0
local ad,hv=_g(),aa.darkEvent()
if hv then
K.darkAt=ad
end
if not hv and aa.event~="Off"then
for _,r in _f(K.of)do
if not r.at then
r.up=nil
end
end
return
end
local up={}
for _,m in U(ab.Core.passengers())do
local av=m:GetAttribute(_4)
if not xM[av]and not aa.dead(m)then
local r=K.of[m]
if not r then
r={t0=ad}
K.of[m]=r
end
local u=K.Up(m)
if u==false then
r.sat,r.up=(r.sat or 0)+1,nil
elseif u and(r.sat or 0)>=4 then
r.up=r.up or ad
up[#up+1]=r
end
end
end
if#up>2 then
for _,r in U(up)do
r.at,r.dark=nil,nil
end
return
end
for _,r in U(up)do
if not r.at and ad-r.up>=.5 then
r.at,r.dark=ad,K.darkAt~=nil and r.up-K.darkAt<2
end
end
end
return K
end)()
aa.Photo=(function()
local P={On=X.saved.phOn~=false,file="FindTheAnomalyHub/photo.json",acc=0,rr=0,taken=0}
local b9=game:GetService("HttpService")
local bf=_q({},{__mode="k"})
P.sus=bf
local D
local function cF()
D={mem={},kind={},wagons=0}
end
cF()
_j(function()
if X.isfile and X.isfile(P.file)then
local d=b9:JSONDecode(X.readfile(P.file))
if _z(d)==_V and _z(d.mem)==_V and _z(d.kind)==_V then
D={mem=d.mem,kind=d.kind,wagons=_s(d.wagons)or 0}
end
end
end)
function P.Save()
if X.writefile then
_j(function()
X.writefile(P.file,b9:JSONEncode(D))
end)
end
end
function P.Reset()
cF()
P.Save()
end
local zd={gap=.45,tilt=80,face=80,front=80,size=.25,pieces=.9,pictures=.9,wobble=.02}
local As={gap=true,tilt=true,face=true,front=true}
local F7={size=true,pieces=true,pictures=true}
local Kw={UpsideDown=true,Parasite=true,Brake=true,Clones=true,Krampus=true,NoShoot=true,Red=true,Run=true}
local function lO(x)
return _C(math.acos(_B(x,-1,1)))
end
local Dw={"coffee","cocoa","cup","mug","paper","pen","book","bag"}
function P.Keep(nm)
nm=_m(nm)
if _b(nm,"phone",1,true)and not _b(nm,"head",1,true)then
return true
end
for _,w in U(Dw)do
if _b(nm,w,1,true)then
return true
end
end
return false
end
local Kc=_q({},{__mode="k"})
local Kr={Phone=true,Newspaper=true,Book=true}
local function IK(s,m,dS)
local G9,cV,vY,JX=0,_x(0,0,0),nil,-1
local f,ad,q={pieces=0,size=0,pictures=0},_g(),Kc[dS]
if not q or ad-q.at>1 then
q={at=ad}
Kc[dS]=q
for _,d in U(dS:GetDescendants())do
local k=(d:IsA(_T)and 1)or(d:IsA("ViewportFrame")and 2)or(d:IsA("ImageLabel")and 3)or nil
if k then
q[#q+1]={d,k}
end
end
end
for _,x in U(q)do
local d,k=x[1],x[2]
if not d.Parent then
q.at=-99
elseif k==1 then
if d.Transparency<.9 then
local z=d.Size
local v=_e(z.X*z.Y+z.Y*z.Z+z.X*z.Z,.001)
G9,cV=G9+v,cV+d.Position*v
f.pieces,f.size=f.pieces+1,f.size+z.Magnitude
if v>JX then
vY,JX=d,v
end
end
elseif k==2 or(d.Image~=""and d.ImageTransparency<.9)then
f.pictures=f.pictures+1
end
end
if not vY then
return nil
end
s.main=s.main or{}
local c9=s.main[dS.Name]and dS:FindFirstChild(s.main[dS.Name],true)or vY
s.main[dS.Name]=c9.Name
f.size=f.size/_e(_s(dS:GetAttribute("BaseScale"))or 1,.05)
local hZ,dq=cV/G9,m:FindFirstChild(_U)
for _,nm in U({"LeftHand","RightHand"})do
local h=m:FindFirstChild(nm)
if h then
f.gap=_l(f.gap or _A,(hZ-h.Position).Magnitude)
end
end
if dq then
f.tilt=lO(c9.CFrame.UpVector:Dot(dq.CFrame.UpVector))
f.face=lO(c9.CFrame.LookVector:Dot(dq.CFrame.LookVector))
local hd=m:FindFirstChild(_0)
local to=hd and Kr[dS.Name]and hd.Position-c9.Position
if to and to.Magnitude>.3 then
f.front=lO(c9.CFrame.LookVector:Dot(to.Unit))
end
end
return f
end
local function d3(t)
local v={}
for i,x in U(t)do
v[i]=x
end
_t(v)
return v[_N(#v/2)]
end
local function KQ(m,ad)
local s=bf[m]
if not s then
s={t0=ad,car=m.Parent,film={},now={},first={},odd={},ev={},idle=_d(m:GetAttribute("IdleAnim")or m:GetAttribute(_4))}
bf[m]=s
end
if not aa.Ready.Old(m,s.t0,2)then
return
end
if(_s(m:GetAttribute("GestureUntil"))or 0)>(_v.DistributedGameTime or 0)then
s.busy=ad
end
if ad-(s.busy or-99)<1 then
s.film={}
return
end
s.shots=(s.shots or 0)+1
P.taken=P.taken+1
for _,dS in U(m:GetChildren())do
if(dS:IsA(_Y)or dS:IsA("Tool"))and not _b(dS.Name,"FTAHub",1,true)and P.Keep(dS.Name)and not dS:FindFirstChildWhichIsA("Humanoid")then
local ok,f=_j(IK,s,m,dS)
if ok and f then
local HB=s.film[dS.Name]or{}
s.film[dS.Name]=HB
local fO,CH={},false
for k,v in _f(f)do
local r=HB[k]or{}
HB[k]=r
r[#r+1]=v
if#r>5 then
_u(r,1)
end
if#r>=3 then
fO[k],CH=d3((F7[k]and#r>3)and{r[#r-2],r[#r-1],r[#r]}or r),true
end
if k=="size"and#r==5 then
local lo,hi,ji,lR=r[1],r[1],0,0
for i=2,5 do
local w=r[i]>r[i-1]*1.002 and 1 or(r[i]<r[i-1]*.998 and-1 or 0)
ji=ji+((w~=0 and lR~=0 and w~=lR)and 1 or 0)
lR=w~=0 and w or lR
lo,hi=_l(lo,r[i]),_e(hi,r[i])
end
fO.wobble=ji>=1 and hi>lo*1.02 and hi<lo*1.6 and(hi-lo)/hi or 0
end
end
if CH then
s.now[dS.Name]=fO
s.first[dS.Name]=s.first[dS.Name]or fO
end
end
end
end
end
local function n3(hE,k)
if not hE then
return nil
end
if not hE.v then
return hE[1],hE[2],hE[3]or 0
end
local v=_K(hE.v)
_t(v)
local n=#v
local nF=n>=20 and 2 or(n>=10 and 1)or 0
local lo,hi=v[1],v[n]
if nF>0 then
local a,b=v[1+nF],v[n-nF]
local l6=(k=="size"and zd.size*_e(_k(b),.1)or zd[k])*.6
lo,hi=_e(lo,a-l6),_l(hi,b+l6)
end
return lo,hi,n
end
P.Range=n3
local function oT(k,x,lo,hi)
local fl=zd[k]
if k=="size"then
fl=fl*_e(_k(hi),.1)
end
return x>hi+fl or x<lo-fl
end
local function fm(nm)
return _m((_o(nm,"_"," ")))
end
local function aD(m,nm,k,x,iq)
local n,av=fm(nm),_d(m:GetAttribute(_4))
local eP=aa.Blueprint.lab
if k=="gap"then
local eW=_b(n,"book",1,true)or _b(n,"paper",1,true)
if x>iq then
return eW and eP("Its "..n.." isn't in its hands","FloatBook")or("Its "..n.." is further from its hands than everyone else's")
end
return"Its "..n.." is held closer than everyone else's"
elseif k=="tilt"then
local id=(n=="phone"and av=="PhoneCall"and"UpsideCall")or((n=="coffee"or n=="cocoa")and"UpsideCoffee")or(n=="newspaper"and"UpsidePaper")or nil
return id and eP("Its "..n.." is upside down",id)or("Its "..n.." is tilted unlike everyone else's")
elseif k=="face"or k=="front"then
return(n=="phone"and av~="PhoneCall")and eP("Its phone faces the wrong way","BackwardPhone")or("Its "..n.." faces another way than everyone else's")
elseif k=="size"then
return"Its "..n.." is "..(x>iq and"bigger"or"smaller").." than everyone else's"
elseif k=="wobble"then
return n=="bag"and eP("Its bag keeps growing and shrinking","BreathingBag")or("Its "..n.." keeps changing size")
elseif k=="pictures"then
return"Its "..n..(x>iq and" shows a picture nobody else's does"or" is missing its picture")
elseif k=="pieces"then
return"Its "..n..(x>iq and" has something extra on it"or" is missing a piece")
elseif k=="glow"then
return"Its "..n..(x>iq and" glows, nobody else's does"or" doesn't glow like everyone else's")
end
return"Its "..n.." is a different colour from everyone else's"
end
local function shared(k)
return(k=="red"or k=="green"or k=="blue")and"colour"or k
end
local qS={gap="away",tilt="orient",face="orient",front="orient",size="size",wobble="size",pieces="extra",pictures="print",glow="light"}
local function B1(s,m,nm,k,x,iq,ad,AS)
if not aa.Rules.Prop(nm,qS[k]or"colour")and aa.Rules.Mute(m,"photo:"..shared(k).."|"..nm)then
return
end
local au=shared(k)..(AS and"+"or"").."|"..nm
local e=s.ev[au]
if not e then
local jh=AS and("Its "..fm(nm).." changed since the first look ("..shared(k)..")")or aD(m,nm,k,x,iq)
e={t0=ad,label=jh,obj=nm,kind=shared(k)..(AS and"+"or"")}
s.ev[au]=e
end
e.t=ad
end
local function rU(ac,ad)
local bz={}
for _,x in U(ac)do
for nm,fO in _f(x.s.now)do
local g=bz[nm.."|"..x.s.idle]or{nm=nm}
bz[nm.."|"..x.s.idle]=g
g[#g+1]={x=x,cur=fO,first=x.s.first[nm]}
end
end
for gk,g in _f(bz)do
local EC=aa.Food.NAME[g.nm]~=nil
for k in _f(zd)do
if not(EC and not As[k])then
local hE=D.mem[gk.."|"..k]
local Le,Lh,mn=n3(hE,k)
local aw,be={},{}
for i,a in U(g)do
local v=a.cur[k]
local nV=As[k]and aa.Stand.Of(a.x.m)
if v and not nV then
local o={}
for j,b in U(g)do
if j~=i and b.cur[k]then
o[#o+1]=b.cur[k]
end
end
_t(o)
local dm=hE~=nil and mn>=5
local gj,iq=false,0
if#o>=3 or(#o>=1 and dm)or(#o==2 and not oT(k,o[1],o[2],o[2]))then
local lo,hi=o[1],o[#o]
if#o>=5 and not dm then
lo,hi=o[2],o[#o-1]
end
if dm then
lo,hi=_l(lo,Le),_e(hi,Lh)
end
gj,iq=oT(k,v,lo,hi),o[_N(#o/2)]
elseif dm then
gj,iq=oT(k,v,Le,Lh),(Le+Lh)/2
end
if gj then
aw[#aw+1]={a=a,v=v,ref=iq,sure=dm and k~="gap"}
end
if F7[k]and a.first and a.first[k]and oT(k,v,a.first[k],a.first[k])then
be[#be+1]=a
end
if not gj then
a.x.s.odd[g.nm..k]=0
end
end
end
if#aw==1 then
local o=aw[1]
local s=o.a.x.s
local ok=g.nm..k
s.odd[ok]=(s.odd[ok]or 0)>0 and s.odd[ok]or ad
if ad-s.odd[ok]>=(As[k]and not o.sure and 1.9 or .9)then
B1(s,o.a.x.m,g.nm,k,o.v,o.ref,ad)
end
end
if#be==1 and#g>=2 then
B1(be[1].x.s,be[1].x.m,g.nm,k,0,0,ad,true)
end
end
end
end
end
function P.Prec(ak)
local K=D.kind[ak]
return((K and K[1]or 0)+.5)/((K and K[1]+K[2]or 0)+2)
end
function P.View(m)
local s=bf[m]
if not(P.On and s)then
return nil
end
local ad,ac=_g(),{}
local nf=aa.Novel and aa.Novel.flagged[m]
for _,e in _f(s.ev)do
if ad-e.t<25 and not(e.kind=="gap"or e.kind=="tilt"or e.kind=="face"or e.kind=="front")or ad-e.t<8 then
local p=P.Prec(e.kind)
local L=_e(0,math.log(p/(1-p))+2.1972)
local hx=L>.5 and nf and nf.obj and _b(fm(_d(nf.obj)),fm(e.obj),1,true)~=nil
ac[#ac+1]={L=L+(hx and 1.2 or 0),e=e,agree=hx}
end
end
if#ac==0 then
return nil
end
_t(ac,function(a,b)
return a.L==b.L and a.e.label<b.e.label or a.L>b.L
end)
local L=_l(ac[1].L+.35*(ac[2]and ac[2].L or 0),3.6)
if aa.event~="Off"and not aa.darkEvent()then
L=_l(L,.9)
end
return L>.05 and{L=L,why=ac[1].e.label,obj=ac[1].e.obj,agree=ac[1].agree}or nil
end
function P.Step(dt)
P.acc=P.acc+dt
if P.acc<.25 or(cJ.lobbyNow and cJ.lobbyNow())then
return
end
P.acc=0
local ad,b3=_g(),ab.Core.passengers()
if Kw[aa.event]or ad-(aa.eventAt or-99)<2 then
for _,s in _f(bf)do
s.film={}
end
return
end
local dH={}
for _,m in U(b3)do
local gw=aa.W and aa.W[m]
if m.Name~="Chaser"and m.Name~="Crawler"and not aa.dead(m)and not(gw and gw.hit)then
dH[#dH+1]=m
end
end
for _=1,_N(#dH/2)do
P.rr=P.rr%_e(#dH,1)+1
if dH[P.rr]then
_j(KQ,dH[P.rr],ad)
end
end
P.tick=(P.tick or 0)+1
if P.tick%2==0 then
local cS={}
for _,m in U(dH)do
local s=bf[m]
if s then
local c=cS[s.car]or{}
cS[s.car]=c
c[#c+1]={s=s,m=m}
end
end
for _,c in _f(cS)do
rU(c,ad)
end
for m,s in _f(bf)do
if not m.Parent then
s.goneAt=s.goneAt or ad
if ad-s.goneAt>90 then
bf[m]=nil
end
end
end
end
end
function P.Teach(x,cz)
local function aK(m,i)
local s,aC=bf[m],{}
local nF=ab.Ledger.Cut(m)
for _,e in _f(s.ev)do
if not aC[e.kind]and e.t0<nF then
aC[e.kind]=true
local K=D.kind[e.kind]or{0,0}
D.kind[e.kind]=K
K[i]=K[i]+1
if K[1]+K[2]>40 then
K[1],K[2]=K[1]/2,K[2]/2
end
end
end
end
if x and bf[x]and not bf[x].taught then
bf[x].taught=true
aK(x,1)
D.wagons=D.wagons+1
end
for _,m in U(cz or{})do
local s=bf[m]
if s and m~=x and not s.taught then
s.taught=true
aK(m,2)
for nm,f in _f(s.now)do
for k,v in _f(f)do
if not(As[k]and aa.Stand.Of(m))then
local au=nm.."|"..s.idle.."|"..k
local r=D.mem[au]or{v={}}
if not r.v then
r={v={r[1],r[2]}}
end
D.mem[au]=r
r.v[#r.v+1]=_p(v*100+.5)/100
if#r.v>30 then
_u(r.v,1)
end
end
end
end
end
end
P.Save()
end
function P.Clues(m)
local aw={}
for k in _f(bf[m]and bf[m].ev or{})do
aw[#aw+1]=k
end
_t(aw)
return aw
end
function P.Report()
local r,bQ,aC={},0,{}
for k,v in _f(D.kind)do
r[#r+1]=_c("%s %d right / %d wrong",k,_p(v[1]+.5),_p(v[2]+.5))
end
for k in _f(D.mem)do
local nm=_i(k,"^([^|]+)|")
if nm and not aC[nm]then
aC[nm],bQ=true,bQ+1
end
end
_t(r)
return _c("Learned what %d kinds of props normally look like from %d wagons.\n%s",bQ,D.wagons,#r>0 and _h(r," · ")or"None of its clues judged yet.")
end
return P
end)()
aa.Body=(function()
local B={On=X.saved.phOn~=false,file="FindTheAnomalyHub/body.json",acc=0,sus=_q({},{__mode="k"}),cars=_q({},{__mode="k"})}
local b9=game:GetService("HttpService")
local bf=B.sus
local D={v=1,k={},r={},n={}}
_j(function()
if X.isfile and X.isfile(B.file)then
local t=b9:JSONDecode(X.readfile(B.file))
if _z(t)==_V and t.v==1 and _z(t.k)==_V then
t.r,t.n=_z(t.r)==_V and t.r or{},_z(t.n)==_V and t.n or{}
D=t
end
end
end)
function B.Lim(s,k,aW,l6)
local v=D.r[s.anim.."|"..k]
if not v or#v<6 then
return aW
end
v=_K(v)
_t(v)
return _e(aW,v[#v-(#v>=12 and 1 or 0)]+l6)
end
function B.Save()
if X.writefile then
_j(function()
X.writefile(B.file,b9:JSONEncode(D))
end)
end
end
function B.Reset()
D={v=1,k={},r={},n={}}
B.Save()
end
local xJ=_x(0,0,0)
function B.Drop(s)
for _,c in U(s.con)do
_j(function()
c:Disconnect()
end)
end
s.con={}
end
_a(aj,{Disconnect=function()
for _,s in _f(bf)do
B.Drop(s)
end
for _,c in _f(B.cars)do
B.Drop(c)
end
end})
local Kj={UpsideDown=true,Parasite=true,Brake=true,Krampus=true,NoShoot=true,Red=true,Run=true,Chase=true,SixSeven=true,Birthday=true,Mannequins=true,Doppelganger=true,Clones=true}
local v5={WindowLean=true}
local function gO(a,b)
return _C(math.acos(_B(a:Dot(b),-1,1)))
end
local function d3(t)
_t(t)
return t[_N(#t/2)]
end
local function wF(m)
local h=m:FindFirstChildOfClass("Humanoid")
local an=h and h:FindFirstChildOfClass("Animator")
for _,tr in U(an and an:GetPlayingAnimationTracks()or{})do
local n=tr.Animation and aa.ACT and aa.ACT[tr.Animation.AnimationId]
if n and(_b(n,"HeadTurn",1,true)or _b(n,"LongNeck",1,true))then
return n
end
end
end
local function b6(s,id,L,ax,ad,ah)
s.raw[id]={L=L,text=ax,name=ah==nil and id or ah,t=ad}
end
local function dG(m,ad)
local s=bf[m]
if not s then
s={m=m,t0=ad,car=m.Parent,on={},ev={},raw={},yaw={},spin={},cup={},con={},away=0,snaps=0}
bf[m]=s
local hd=m:FindFirstChild(_0)
for _,d in U(hd and hd:GetDescendants()or{})do
if d:IsA("Decal")then
local aW,bJ,cv=_d(d.Texture),ad,nil
s.con[#s.con+1]=d:GetPropertyChangedSignal("Texture"):Connect(function()
local at,mO=_g(),_d(d.Texture)
s.faceN=(s.faceN or 0)+1
if mO==aW then
if cv and at-cv<1.2 and cv-bJ>1.5 and not aa.dead(m)then
s.flash=at
end
cv=nil
elseif not cv then
cv=at
elseif at-cv>1.2 then
aW,bJ,cv=mO,at,nil
end
end)
end
end
end
local p={}
for _,d in U(m:GetChildren())do
if d:IsA(_T)and not p[d.Name]then
p[d.Name]=d
end
end
s.p=p
s.idle=_d(m:GetAttribute(_4))
s.anim=_d(m:GetAttribute("IdleAnim")or s.idle)
return s
end
function B.Peak(s,k,x)
s.peak=s.peak or{}
s.peak[k]=_e(s.peak[k]or-1,x)
end
local H8={{_0,_W,"H"},{_W,"LowerTorso","T"},{"RightUpperArm",_W,"RA"},{"LeftUpperArm",_W,"LA"},{"RightLowerArm","RightUpperArm","RE"},{"LeftLowerArm","LeftUpperArm","LE"}}
function B.Track(s)
s.mv=s.mv or{}
for _,j in U(H8)do
local a,c=s.p[j[2]],s.p[j[1]]
if a and c then
local lk,up,rt=a.CFrame:VectorToObjectSpace(c.CFrame.LookVector),a.CFrame:VectorToObjectSpace(c.CFrame.UpVector),a.CFrame:VectorToObjectSpace(c.CFrame.RightVector)
local r=s.mv[j[3]]
local q={_C(_M(lk.Y,up.Y)),_C(_M(-rt.Z,rt.X)),_C(math.asin(_B(rt.Y,-1,1)))}
if not r then
r={q[1],q[1],q[2],q[2],q[3],q[3]}
s.mv[j[3]]=r
end
for i=1,3 do
r[2*i-1],r[2*i]=_l(r[2*i-1],q[i]),_e(r[2*i],q[i])
end
end
end
s.mvN=(s.mvN or 0)+1
end
function B.Moves()
local aw={}
for cP,e in _f(D.n)do
local t={}
for _,j in U(H8)do
local r=e.m[j[3]]
t[#t+1]=r and(j[3].." ".._h(r,","))or nil
end
aw[#aw+1]=_c("%s n%d g%d: %s",_o(cP,"Idle_",""),e.c,e.g or 0,_h(t," "))
end
_t(aw)
return aw
end
local function fa(s,CQ,ah)
local d=s.p[CQ]
local j=d and d:FindFirstChild(ah)
return j and j:IsA("Motor6D")and j or nil
end
local KM={{"UpperArm","Shoulder",_W},{"LowerArm","Elbow","UpperArm"},{"Hand","Wrist","LowerArm"}}
local function xm(s)
local hd,ut=s.p.Head,s.p.UpperTorso
local r={gap={},len={},torso=ut and ut.Size.Y}
local nk=fa(s,_0,"Neck")
if hd and ut and nk then
s.c00=s.c00 or nk.C0
r.c0,r.c1=nk.C0.Position,nk.C1.Position
local sm=hd:FindFirstChildWhichIsA(_3)
r.hh,r.hw=hd.Size.Y*(sm and sm.Scale.Y or 1),hd.Size.X*(sm and sm.Scale.X or 1)
end
for _,ba in U({"Left","Right"})do
for _,a in U(KM)do
local d,up=s.p[ba..a[1]],s.p[a[3]==_W and a[3]or ba..a[3]]
local j=fa(s,ba..a[1],ba..a[2])
if d and up and j then
r.gap[ba..a[1]]={j.C0.Position,j.C1.Position,d,up}
end
end
for _,n in U({"UpperArm","LowerArm","UpperLeg","LowerLeg"})do
local d=s.p[ba..n]
r.len[ba..n]=d and d.Size.Y or nil
end
end
return r
end
local function gJ(ac,o1)
local v={}
for _,s in U(ac)do
local x=o1(s)
if x then
v[#v+1]=x
end
end
return v
end
local function tf(v)
local x,y,z={},{},{}
for i,q in U(v)do
x[i],y[i],z[i]=q.X,q.Y,q.Z
end
return _x(d3(x),d3(y),d3(z))
end
local function HE(s,hd,ad)
local lk,e3,mO=hd.CFrame.LookVector,0,{}
local b3=hd:GetDescendants()
for _,c in U(s.m:GetChildren())do
if c:IsA(_T)and s.p[c.Name]~=c and(c.Position-hd.Position).Magnitude<.6 then
for _,d in U(c:GetChildren())do
b3[#b3+1]=d
end
end
end
for _,d in U(b3)do
if d:IsA("Decal")and d.Transparency<.9 and d.Parent:IsA(_T)then
e3=_e(e3,gO(d.Parent.CFrame:VectorToWorldSpace(Vector3.FromNormalId(d.Face)),lk))
mO[#mO+1]=d.Name.."=".._d(d.Texture)
end
end
_t(mO)
local bM=_h(mO,",")
if ad-s.t0>1.5 then
s.face0=s.face0 or bM
s.faceNew=bM~=s.face0
end
if s.flash and ad-s.flash<3 then
b6(s,"Flash",2.6,"Its face flashed for a moment",ad,false)
end
if e3>150 then
b6(s,"BackFace",3.4,"Has a face on the back of its head",ad)
elseif e3>22 then
b6(s,"FaceSlide",3.2,"Its face slid off the front of its head",ad)
end
return e3
end
local Kn={{_0,_W,15,"head"},{_W,"LowerTorso",15,"body"},{"LeftUpperArm",_W,24,"left arm"},{"RightUpperArm",_W,24,"right arm"},
{"LeftLowerArm","LeftUpperArm",28,"left arm"},{"RightLowerArm","RightUpperArm",28,"right arm"},{"LeftUpperLeg","LowerTorso",18,"left leg"},{"RightUpperLeg","LowerTorso",18,"right leg"}}
local function uI(a,b)
local l,u=b[2]-a[2],b[3]-a[3]
local b3=.2*(l.Magnitude+u.Magnitude)
return u.Magnitude<b3 or _k(l.Y)+_k(u.Y)<b3 or _k(l.X)+_k(u.X)<b3
end
local function se(a,b)
return _e(gO(a[2],b[2]),gO(a[3],b[3]))
end
local function Hk(s,ad)
if not s.p or not aa.Ready.Old(s.m,s.t0,2)or(_s(s.m:GetAttribute("GestureUntil"))or 0)>(_v.DistributedGameTime or 0)or ad-(s.gest or-99)<1 then
s.jr,s.jo=nil,nil
return
end
s.jr,s.jo=s.jr or{},s.jo or{}
local hd,ut=s.p.Head,s.p.UpperTorso
if hd and ut then
local lk,up=ut.CFrame:VectorToObjectSpace(hd.CFrame.LookVector),ut.CFrame:VectorToObjectSpace(hd.CFrame.UpVector)
if up.Y>.5 and _k(_C(_M(-lk.X,-lk.Z)))>B.Lim(s,"yaw",105,20)then
s.farAt=s.farAt or ad
s.quick=ad-s.farAt>=.2 and ad or s.quick
else
s.farAt=nil
end
end
for i,j in U(Kn)do
local a,c=s.p[j[2]],s.p[j[1]]
if a and c then
local h=s.jr[i]or{}
s.jr[i]=h
local e={ad,a.CFrame:VectorToObjectSpace(c.CFrame.LookVector),a.CFrame:VectorToObjectSpace(c.CFrame.UpVector)}
h[#h+1]=e
while#h>2 and ad-h[2][1]>.13 do
_u(h,1)
end
local o=h[1]
local by=#h>1 and ad-o[1]<=.24 and se(o,e)or 0
local k=s.jo[i]
if k and ad-k.t>.7 then
k,s.jo[i]=nil,nil
end
if k then
k.amp=_e(k.amp,se(k.ref,e))
if se(k.ref,e)>=.5*k.amp and not uI(k.ref,e)then
k.bent=true
end
if se(k.ref,e)<=.35*k.amp and by>=.6*j[3]then
s.jo[i]=nil
s.tw=s.tw or{}
local cE=s.tw[#s.tw]
if cE and ad-cE.t<.35 then
cE.k=cE.k+1
cE.line=cE.line and i<=2 and not k.bent
else
s.tw[#s.tw+1]={t=ad,amp=k.amp,part=j[4],k=1,line=i<=2 and not k.bent}
end
s.jr[i]={e}
end
elseif by>=j[3]then
s.jo[i]={t=ad,ref=o,amp=by}
end
end
end
end
local function EF(s,ad)
if not s.p or ad-s.t0<2 or(_s(s.m:GetAttribute("GestureUntil"))or 0)>(_v.DistributedGameTime or 0)or ad-(s.gest or-99)<1 then
s.fh,s.fo=nil,nil
return
end
s.fh,s.fo,s.fb,s.fw=s.fh or{},s.fo or{},s.fb or{},s.fw or{}
for i,j in U(Kn)do
local a,c=s.p[j[2]],s.p[j[1]]
if a and c then
local h=s.fh[i]or{t=ad}
s.fh[i]=h
local e={ad,a.CFrame:VectorToObjectSpace(c.CFrame.LookVector),a.CFrame:VectorToObjectSpace(c.CFrame.UpVector)}
local by,eb=0,e
for q=#h,1,-1 do
if ad-h[q][1]>.17 then
_u(h,q)
else
local d=se(h[q],e)
if d>by then
by,eb=d,h[q]
end
end
end
h[#h+1]=e
B.Peak(s,"flick"..i,0)
local k,aW=s.fo[i],s.fb[i]or 0
if k then
local d=se(k.ref,e)
if d>=.5*k.amp and not uI(k.ref,e)then
k.bent=true
end
k.amp=_e(k.amp,d)
if d<=.4*k.amp then
s.fo[i]=nil
B.Peak(s,"flick"..i,k.amp)
local cE=s.fw[#s.fw]
if cE and ad-cE.t<.35 then
cE.k,cE.amp=cE.k+1,_e(cE.amp,k.amp)
cE.line=cE.line and i<=2 and not k.bent
else
s.fw[#s.fw+1]={t=ad,amp=k.amp,part=j[4],k=1,line=i<=2 and not k.bent}
end
s.fh[i]={e,t=h.t}
elseif ad-k.t>.45 then
s.fo[i],s.fb[i]=nil,_e(aW,k.by)
end
elseif ad-h.t>1.5 and by>=_e(B.Lim(s,"flick"..i,4.8,3),1.6*aW+2)then
s.fo[i]={t=ad,ref=eb,amp=by,by=by}
else
s.fb[i]=_e(aW*.997,by)
end
end
end
end
local function z6(ac,ad)
local n,aM,bz={},{},{}
for _,s in U(ac)do
local w=s.fw or{}
while w[1]and ad-w[1].t>30 do
_u(w,1)
end
for _,x in U(w)do
for _,o in U(ac)do
for _,u in U(o~=s and o.fw or{})do
x.shared=x.shared or _k(u.t-x.t)<.3
end
end
end
local HG,lo,hi=0,_A,0
for q=_e(2,#w-5),#w do
local g=w[q].t-w[q-1].t
HG,lo,hi=HG+1,_l(lo,g),_e(hi,g)
end
local Da=0
for q=2,#w do
local c,g=0,w[q].t-w[q-1].t
for z=2,#w do
c=c+(_k(w[z].t-w[z-1].t-g)<=.12*g and 1 or 0)
end
Da=_e(Da,c)
end
local Jy=(HG>=3 and hi-lo<=.3*hi)or Da>=4 or(#w>=9 and w[#w].t-w[#w-8].t<9)
local c=0
for _,x in U(w)do
local HW=false
for _,u in U(x.part=="head"and w or{})do
HW=HW or(u~=x and u.part=="head"and _k(u.t-x.t)<.9 and _k(u.amp-x.amp)<.25*_e(u.amp,x.amp))
end
if not x.shared and not x.line and not Jy and not HW then
c=c+1
bz[s]=_e(bz[s]or 0,x.k)
if not aM[s]or x.amp>aM[s].amp then
aM[s]=x
end
end
end
n[s]=c
end
for _,s in U(ac)do
local f4=0
for _,o in U(ac)do
if o~=s then
f4=_e(f4,(o.anim==s.anim and 2 or 1)*n[o])
end
end
local c,x=n[s],aM[s]
if x and c>2*f4 and not aa.Burst.Other(s.m)and not s.dance and not(s.quick and ad-s.quick<40)then
if c>=2 or bz[s]>=3 then
s.twitchy=true
b6(s,"Twitch",c>=3 and 2.7 or 2.1,"Its "..x.part.." twitches",ad)
elseif x.amp>=11 and f4==0 then
b6(s,"Twitch1",1.2,"Its "..x.part.." twitched once",ad,"Twitch")
end
end
end
end
local function Cf(dt)
B.jacc=(B.jacc or 0)+dt
if B.jacc<.03 then
return
end
local gX=B.jacc
B.jacc=0
local ad=_g()
local cv=gX>.16 or Kj[aa.event]or ad-(aa.eventAt or-99)<2 or ad-(B.lag or-99)<.5
for m,s in _f(bf)do
if cv or not m.Parent or aa.dead(m)then
s.jr,s.jo,s.fh,s.fo=nil,nil,nil,nil
else
Hk(s,ad)
EF(s,ad)
end
end
end
local function J0(s,ad)
local tw,i,ew,eh=s.tw or{},1,false,{}
while i<=#tw do
local j,lo,hi,g0,g1=i,tw[i].amp,tw[i].amp,_A,0
while tw[j+1]and tw[j+1].t-tw[j].t<.9 do
j=j+1
lo,hi=_l(lo,tw[j].amp),_e(hi,tw[j].amp)
g0,g1=_l(g0,tw[j].t-tw[j-1].t),_e(g1,tw[j].t-tw[j-1].t)
end
local sZ=j>i and ad-tw[j].t<.9
ew=ew or(j-i>=4 and tw[j].t-tw[i].t>2)
eh[#eh+1]={i,j,sZ and(j==i+1 or hi-lo<=.12*hi or g1-g0<=.15*g1)}
i=j+1
end
ew=ew and aa.Burst.on[s.m]==nil
for _,r in U(eh)do
for q=r[1],r[2]do
tw[q].beat=ew or r[3]
end
end
return ew
end
local function wD(ac,ad)
local b3={}
for _,s in U(ac)do
for i=#(s.tw or{}),1,-1 do
if ad-s.tw[i].t>40 then
_u(s.tw,i)
end
end
s.dance=J0(s,ad)
for _,x in U(s.tw or{})do
b3[#b3+1]={s,x}
end
end
for _,a in U(b3)do
for _,c in U(b3)do
if a[1]~=c[1]and _k(a[2].t-c[2].t)<.25 then
a[2].shared=true
end
end
end
local n,fN={},0
for _,s in U(ac)do
local k=0
for _,x in U(s.tw or{})do
k=k+((x.shared or x.beat or x.line)and 0 or 1)
end
n[s]=k
fN=fN+(k>0 and 1 or 0)
end
for _,s in U(ac)do
local k,f4,LO,aR=n[s],0,0,nil
for _,o in U(ac)do
if o~=s then
f4=_e(f4,(o.anim==s.anim and 2 or 1)*n[o])
end
end
for _,x in U(s.tw or{})do
if not x.shared and not x.beat and not x.line and x.amp>LO then
LO,aR=x.amp,x.part
end
end
s.twitchy=k>=2 and k>f4 and fN<=3
if aa.Burst.Other(s.m)then
s.twitchy,k=false,0
s.ev.Twitch,s.ev.Twitch1=nil,nil
end
if s.twitchy and not(s.quick and ad-s.quick<40)then
b6(s,"Twitch",k>=3 and 3.2 or 2.7,"Its "..aR.." jerks suddenly and snaps back",ad)
elseif s.dance and k==0 then
s.ev.Twitch,s.ev.Twitch1=nil,nil
elseif k==1 and f4==0 and LO>=30 and ad-s.tw[#s.tw].t>.9 then
b6(s,"Twitch1",1.2,"Its "..aR.." jerked once",ad,"Twitch")
end
end
end
local function wY(s,ac,ad)
local bk=s.m:FindFirstChild("Notebook")
local ln=bk and bk:FindFirstChild("Notebook_Lines",true)
if not bk or ad-s.t0<4 then
return
end
s.lined=s.lined or(ln~=nil and ln.Transparency<.9)
local B8=s.lined
for _,o in U(ac)do
local ob=o~=s and o.m:FindFirstChild("Notebook")
local ol=ob and ob:FindFirstChild("Notebook_Lines",true)
B8=B8 or(ol~=nil and ol.Transparency<.9)
end
if B8 and(ln==nil or ln.Transparency>=.9)then
b6(s,"Page",2.4,"The lines on its notebook page are gone",ad,false)
end
end
local function xk(s,r,aW,ad,bj,cw)
local hd,ut=s.p.Head,s.p.UpperTorso
if not(hd and ut)then
return
end
local e3=HE(s,hd,ad)
local lk,up=ut.CFrame:VectorToObjectSpace(hd.CFrame.LookVector),ut.CFrame:VectorToObjectSpace(hd.CFrame.UpVector)
local fX=_C(_M(-lk.X,-lk.Z))
local A7=_b(s.idle..s.anim,"Sleep",1,true)~=nil
s.upY=up.Y
if cw then
B.Peak(s,"yaw",up.Y>.3 and _k(fX)or 0)
B.Peak(s,"tip",1-up.Y)
s.upMin,s.yawMax=_l(s.upMin or 1,up.Y),_e(s.yawMax or 0,up.Y>.3 and _k(fX)or 0)
end
local uX=s.quick and ad-s.quick<1 and up.Y>.5 and _k(fX)<=85
if uX then
b6(s,"HeadTurn",2.4,"Its head turned right round for a moment",ad)
end
if cw and 1-up.Y>B.Lim(s,"tip",.7,.12)then
local Fh=up.Y<.12
if up.Z>.5 then
b6(s,"CeilingBend",Fh and 3.2 or 2.4,"Its head is bent right back",ad)
elseif up.Z<-.5 then
b6(s,A7 and"SleepDrop"or"HeadDown",Fh and 3.0 or 2.0,"Its head dropped much too far",ad,A7 and"SleepDrop"or false)
end
elseif up.Y>.5 and _k(fX)>B.Lim(s,"yaw",85,12)and(cw or _k(fX)>150)and e3<22 then
local nk=fa(s,_0,"Neck")
local HP=nk and s.c00 and gO((s.c00:Inverse()*nk.C0).LookVector,_x(0,0,-1))or 0
local qZ=s.slowTurn and HP>40
local t=_c("%s",_k(fX)>150 and"Its head is turned to face its own back"or"Its head is turned ".._p(_k(fX)).."° round")
if qZ then
b6(s,"FaceSlide",3.0,"Its face drifted round to the side of its head",ad)
else
b6(s,"HeadTurn",_k(fX)>100 and 3.2 or 2.0,t,ad)
end
end
local h=s.yaw
h[#h+1]={ad,fX,hd.CFrame.LookVector}
if#h>40 then
_u(h,1)
end
local KR
for i=#h,1,-1 do
if _k(h[i][2])<=25 then
KR=h[i][1]
break
end
end
if _k(fX)>80 and not s.turned then
s.turned,s.slowTurn=true,KR~=nil and ad-KR>1.4
elseif _k(fX)<30 then
s.turned=nil
end
if bj and cw then
local to=bj.CFrame.Position-hd.Position
local d=to.Magnitude
local on=d>1 and d<45 and hd.CFrame.LookVector:Dot(to.Unit)>.94
local q1=h[#h-2]
if on and q1 and not s.onYou and gO(q1[3],hd.CFrame.LookVector)>30 and ut.CFrame.LookVector:Dot(to.Unit)<.85 then
if ad-(s.snapAt or-99)>1.5 then
s.snaps,s.snapAt=s.snaps+1,ad
end
end
if q1 and not on and gO(q1[3],hd.CFrame.LookVector)>30 and ad-(s.elseAt or-99)>1.5 and ad-(s.snapAt or-99)>1.5 and not s.onYou then
s.elsew,s.elseAt=(s.elsew or 0)+1,ad
end
s.onYou=on
s.stares=s.snaps>=2 and s.snaps>2*(s.elsew or 0)
if s.stares then
b6(s,"HeadFollow",2.8,"Its head keeps snapping round to look at you",ad)
end
end
if aW.c0 and r.c0 then
local k=r.k or 1
local cv=(ut.CFrame:PointToObjectSpace((hd.CFrame*CFrame.new(aW.c1*k)).Position)-aW.c0*k)/k
local hq=_x(cv.X,0,cv.Z).Magnitude
if _e(_k(cv.Y),hq)>.3 then
if cv.Y>.25 and cv.Y>=hq then
b6(s,"LongNeck",cv.Y>.45 and 3.2 or 2.6,"Its neck is stretched",ad)
elseif hq>.3 then
b6(s,"NeckJut",hq>.45 and 3.2 or 2.6,"Its head is off its neck",ad)
end
end
end
if aW.hh and r.hh then
local hS,jt=r.hh/aW.hh/(r.k or 1),r.hw/aW.hw/(r.k or 1)
s.big=_e(_k(hS-1),_k(jt-1),s.big or 0)
local hs=s.m:FindFirstChild(_0)and s.m.Head:FindFirstChildWhichIsA(_3)
if hs~=s.hmesh then
s.hmesh,s.hmin,s.hmax=hs,nil,nil
end
s.hmin,s.hmax=_l(s.hmin or hS,hS),_e(s.hmax or hS,hS)
if s.hmax-s.hmin>.06 and ad-s.t0>2 then
b6(s,"BalloonHead",3.0,"Its head changes size",ad)
elseif hS>1.25 and jt<1.15 then
b6(s,"TallHead",3.0,"Its head is too tall",ad)
end
end
end
local function xb(s,r,aW,ad,cw)
local ut=s.p.UpperTorso
if not ut then
return
end
local dK={}
for bO,js in _f({arm={{"LowerArm","Elbow"},{"Hand","Wrist"}},leg={{"LowerLeg","Knee"},{"Foot","Ankle"}}})do
local cV,n={Left=0,Right=0},0
for ba in _f(cV)do
for _,j in U(js)do
local mo=fa(s,ba..j[1],ba..j[2])
if mo then
cV[ba],n=cV[ba]+mo.C0.Position.Magnitude+mo.C1.Position.Magnitude,n+1
end
end
end
local lo,hi=_l(cV.Left,cV.Right),_e(cV.Left,cV.Right)
if n==4 and lo>0 and hi/lo>1.07 and hi-lo>.08 then
dK[bO]=cV.Left>cV.Right and"left"or"right"
end
end
if dK.arm and dK.leg then
b6(s,"LongLimbs",2.9,"One arm and one leg are longer than the others",ad)
elseif dK.arm then
local id=_b(s.idle,"Rummage",1,true)and"DeepBag"or"LongArm"
b6(s,id,2.8,"Its "..dK.arm.." arm is longer than the other",ad)
elseif dK.leg then
b6(s,"LongLimbs",2.6,"Its "..dK.leg.." leg is longer than the other",ad)
end
local i4,g6={},0
for n,l in _f(r.len)do
local b=aW.len[n]
b=b and b*(r.k or 1)
if b and l>b*1.12 then
i4[#i4+1]=n
elseif b and l<b*.88 then
g6=g6+1
end
end
if#i4>=1 and g6==0 then
local a,l=nil,nil
for _,n in U(i4)do
a,l=a or _b(n,"Arm"),l or _b(n,"Leg")
end
if a and l then
b6(s,"LongLimbs",3.0,"One arm and one leg are longer than the others",ad)
elseif a then
b6(s,"LongArm",3.0,"One arm is longer than it should be",ad)
else
b6(s,"LongLimbs",2.4,"One leg is longer than the other",ad)
end
end
for _,ba in U({"Left","Right"})do
local cV=0
for _,a in U(KM)do
local g,b=r.gap[ba..a[1]],aW.gap[ba..a[1]]
if g and b then
local k=r.k or 1
cV=cV+((g[3].CFrame*CFrame.new(b[2]*k)).Position-(g[4].CFrame*CFrame.new(b[1]*k)).Position).Magnitude/k
end
end
if cV>.5 then
local id=(_b(s.idle,"HeadInHands",1,true)and"HandsStretch")or(_b(s.idle,"Rummage",1,true)and"DeepBag")or(s.idle=="ArmsCrossed"and"ArmsThrough")or"LongArm"
b6(s,id,cV>.8 and 3.2 or 2.4,id=="DeepBag"and"Its arm goes far too deep into the bag"or"Its arm stretches past its joints",ad)
end
if cw then
local ul,ll,ua,la=s.p[ba.."UpperLeg"],s.p[ba.."LowerLeg"],s.p[ba.."UpperArm"],s.p[ba.."LowerArm"]
if ul and ll then
local v=ul.CFrame:VectorToObjectSpace(-ll.CFrame.UpVector)
B.Peak(s,"knee",-v.Z)
if-v.Z>B.Lim(s,"knee",.45,.12)then
b6(s,"BackKnees",2.9,"Its ".._m(ba).." knee bends the wrong way",ad)
end
end
if ua and la then
local v=ua.CFrame:VectorToObjectSpace(-la.CFrame.UpVector)
B.Peak(s,"elbow",_k(v.X)<.6 and v.Z or 0)
if v.Z>B.Lim(s,"elbow",.5,.12)and _k(v.X)<.6 then
b6(s,"ArmBend",s.alone and 1.7 or 2.8,"Its ".._m(ba).." arm bends backwards",ad)
end
end
local Cs=s.p[ba.."Hand"]
if Cs and la then
local fw,h=la.CFrame:VectorToObjectSpace(Cs.CFrame.LookVector),s.spin[ba]or{}
s.spin[ba]=h
h[#h+1]=fw
if#h>16 then
_u(h,1)
end
local b5,cE=0,nil
for i=2,#h do
local c=h[i-1]:Cross(h[i])
local a=gO(h[i-1],h[i])
if a>6 then
b5=b5+((cE and c:Dot(cE)<0)and-a or a)
cE=cE or c
end
end
if _k(b5)>400 then
b6(s,"WristSpin",3.0,"Its wrist spins all the way round",ad)
end
end
end
end
local lt,lf,rf=s.p.LowerTorso,s.p.LeftFoot,s.p.RightFoot
if cw and lt and lf and rf and not v5[s.idle]then
local a,b=lt.CFrame:PointToObjectSpace(lf.Position).Y,lt.CFrame:PointToObjectSpace(rf.Position).Y
if a>.35 and b>.35 then
b6(s,"Folded",3.0,"Its legs are folded up off the floor",ad)
end
end
end
local function Af(s,ac,ad)
for _,pm in U(s.m:GetChildren())do
if pm:IsA(_Y)then
local KB,HT=pm:FindFirstChild("Mug"),pm:FindFirstChild("Bubble")
local aM=KB and pm:FindFirstChild("Surface")or pm:FindFirstChild("Coffee_Lid")
local AB=KB or pm:FindFirstChild("Coffee_Cup")
if AB and aM and(aM.Position-AB.Position).Magnitude>.05 and(aM.Position-AB.Position).Unit.Y<-.35 then
b6(s,"UpsideCoffee",3.0,"Its cup is upside down",ad)
end
local ut=s.p.UpperTorso
if AB and ut then
s.cupV=ut.CFrame:VectorToObjectSpace(AB.CFrame.UpVector)
local e3,dT,iq=0,0,nil
for _,o in U(ac)do
if o~=s and o.cupV and o.anim==s.anim then
iq=iq or o.cupV
e3,dT=e3+(gO(o.cupV,s.cupV)>120 and 1 or 0),dT+((gO(o.cupV,s.cupV)<=120 or gO(o.cupV,iq)>60)and 1 or 0)
end
end
if e3>=2 and dT==0 then
b6(s,"UpsideCoffee",2.8,"Its cup is upside down",ad)
end
end
if KB and HT then
local n,fx,sK=0,0,HT.Transparency<.9
for _,d in U(pm:GetDescendants())do
if d:IsA(_T)then
n=n+1
sK=sK or(_b(d.Name,"Bubble",1,true)~=nil and d.Transparency<.9)
elseif d:IsA(_2)and d.Enabled then
fx=fx+1
end
end
local c=s.cup
c.n0=ad-s.t0>5 and c.n0 or n
local bM=0
for _,d in U({HT,pm:FindFirstChild("Surface")})do
bM=bM+KB.CFrame:PointToObjectSpace(d.Position).Magnitude+d.Size.Magnitude
end
if c.sig and _k(bM-c.sig)>.015 then
c.moves,c.movedAt=(c.moves or 0)+1,ad
elseif ad-(c.movedAt or ad)>4 then
c.moves=0
end
c.sig,c.fx,c.has,c.n=bM,fx,true,n
local ay,nW,f4=0,0,c.n0
for _,o in U(ac)do
if o~=s and o.cup.has then
ay=ay+1
nW=nW+(o.cup.fx>0 and 1 or 0)
f4=_e(f4,o.cup.n or 0)
end
end
if sK or n>f4 then
b6(s,"BoilingCup",3.4,"Its cocoa is bubbling, still boiling",ad)
elseif(c.moves or 0)>=4 then
b6(s,"BoilingCup",2.8,"Its cocoa is moving, still boiling",ad)
elseif fx>0 and nW==0 and ay>=1 then
b6(s,"BoilingCup",2.8,"Its cocoa steams like it is boiling",ad)
end
end
end
end
end
local function C4(s,ad,bj,gN)
local hd,dq=s.p.Head,s.p.HumanoidRootPart
if not(hd and dq and bj)then
return
end
local v,on=bj:WorldToViewportPoint(hd.Position)
on=on and v.Z>0
local iH={}
for i,n in U({_0,"LeftHand","RightHand"})do
iH[i]=s.p[n]and dq.CFrame:PointToObjectSpace(s.p[n].Position)
end
iH[4]=dq.CFrame:VectorToObjectSpace(hd.CFrame.LookVector)*.7
if gN then
s.busyAt=ad
end
if not on then
s.offAt,s.backAt,s.offN=s.offAt or ad,nil,0
return
end
s.box=s.box or{}
if s.offAt then
if ad-s.offAt>.8 and s.seenFor and s.seenFor>4 then
s.backAt,s.offN=ad,0
end
s.offAt=nil
end
local aw=0
for i,q in _f(iH)do
local b=s.box[i]
if b then
local lo,hi=b[1],b[2]
aw=_e(aw,lo.X-q.X,q.X-hi.X,lo.Y-q.Y,q.Y-hi.Y,lo.Z-q.Z,q.Z-hi.Z)
end
end
if s.backAt and ad-s.backAt<1.6 then
s.offN=aw>.3 and s.offN+1 or s.offN
return
elseif s.backAt then
if s.offN>=5 and ad-(s.busyAt or-99)>ad-s.backAt+2.5 then
s.away=s.away+1
end
s.backAt=nil
end
s.seenFor=(s.seenFor or 0)+.2
for i,q in _f(iH)do
local b=s.box[i]
s.box[i]=b and{_x(_l(b[1].X,q.X),_l(b[1].Y,q.Y),_l(b[1].Z,q.Z)),_x(_e(b[2].X,q.X),_e(b[2].Y,q.Y),_e(b[2].Z,q.Z))}or{q,q}
end
if s.away>=2 then
b6(s,"Watcher",2.7,"It only moves while you look away",ad)
end
end
local function w6(s,ad,bj,gN)
if gN then
s.mir,s.mirAt=nil,nil
return
end
local hd=s.p.Head
local l=bj and bj.CFrame.LookVector
if not(hd and l)or _k(l.Y)>.8 then
return
end
s.mir=s.mir or{}
local h=s.mir
h[#h+1]={_C(_M(l.X,l.Z)),s.yaw[#s.yaw]and s.yaw[#s.yaw][2]or 0}
if#h>45 then
_u(h,1)
end
if#h<30 then
return
end
local x,y,aW,cE={},{},0,h[1][1]
for i,q in U(h)do
local d=((q[1]-cE+180)%360)-180
aW,cE=aW+d,q[1]
x[i],y[i]=aW,q[2]
end
local mx,my=0,0
for i=1,#x do
mx,my=mx+x[i]/#x,my+y[i]/#x
end
local xx,yy,xy=0,0,0
for i=1,#x do
xx,yy,xy=xx+(x[i]-mx)^2,yy+(y[i]-my)^2,xy+(x[i]-mx)*(y[i]-my)
end
local ji,lR,eb=0,0,x[1]
for i=2,#x do
if _k(x[i]-eb)>15 then
local w=x[i]>eb and 1 or-1
ji,lR,eb=ji+(w~=lR and 1 or 0),w,x[i]
elseif(x[i]-eb)*lR>0 then
eb=x[i]
end
end
if ji>=3 and _Q(xx/#x)>12 and _Q(yy/#x)>8 and _k(xy)/_Q(xx*yy)>.93 and(aa.Copy.turns<4 or aa.Copy.on[s.m])then
s.mirAt=s.mirAt or ad
if ad-s.mirAt>=1.2 then
b6(s,"Mirror",3.0,"Its head follows yours",ad)
end
else
s.mirAt=nil
end
end
local function Ao(s,ac,ad,cA)
local hd=s.p.Head
if not hd then
return
end
local zC,ay=false,0
for _,d in U(hd:GetDescendants())do
zC=zC or(d:IsA(_2)and d.Enabled)
end
s.puff=zC
for _,o in U(ac)do
ay=ay+(o~=s and o.puff and 1 or 0)
end
if zC and ay==0 and#ac>=4 and aa.event~="ColdSnap"then
b6(s,"ColdBreath",2.7,"Its breath shows in the warm wagon",ad)
end
if cA.at~=ad then
cA.at,cA.own=ad,{}
for d in _f(cA.frost)do
if d.Parent and d.Transparency<.9 then
local ag,bd=nil,2.6
for _,o in U(ac)do
for _,n in U({"LeftHand","RightHand"})do
local q=o.p[n]and(o.p[n].Position-d.Position).Magnitude
if q and q<bd then
ag,bd=o,q
end
end
end
if ag then
cA.own[ag]=(cA.own[ag]or 0)+1
end
end
end
end
if aa.Frost.of[s.m]then
b6(s,"FrostTouch",3.2,aa.Frost.of[s.m],ad)
end
s.frost,s.frostN=(s.frost or 0)+(cA.own[s]or 0),(s.frostN or 0)+((cA.own[s]or 0)>0 and 1 or 0)
local f4,b3,z5=0,0,0
for _,o in U(ac)do
f4,b3=_e(f4,o~=s and o.frost or 0),b3+(cA.own[o]or 0)
end
for d in _f(cA.frost)do
z5=z5+((d.Parent and d.Transparency<.9)and 1 or 0)
end
if s.frostN>=2 and s.frost>=2*f4 and z5-b3<=b3 and aa.event~="ColdSnap"then
b6(s,"FrostTouch",3.0,"Frost spreads from where it holds on",ad)
end
end
local function zg(cA,ac,ad)
local Ic=cA.Parent
local c=Ic and B.cars[Ic]
if not c then
return
end
local Fs=aa.attr and aa.attr("Phase")
if aa.lostAt or(Fs~=nil and Fs~="Watching")then
c.names={}
for _,s in U(ac)do
s.seat,s.seatN=nil,0
end
return
end
c.names=c.names or{}
if not c.spots or#c.spots==0 then
c.spots={}
local f=Ic:FindFirstChild("SeatSpots",true)
for _,d in U(f and f:GetChildren()or{})do
if d:IsA(_T)then
c.spots[#c.spots+1]=d
end
end
end
local dx,dz={},{}
for _,s in U(ac)do
local h=s.p.HumanoidRootPart
if h and s.pos0 then
dx[#dx+1],dz[#dz+1]=h.Position.X-s.pos0.X,h.Position.Z-s.pos0.Z
end
end
local mx,mz=#dx>=3 and d3(dx)or 0,#dz>=3 and d3(dz)or 0
local cD={}
for _,s in U(ac)do
local h=s.p.HumanoidRootPart
if h then
local q,ag,bd=h.Position,nil,1.6
for i,d in U(c.spots)do
local e=((d.Position-q)*_x(1,0,1)).Magnitude
if e<bd then
ag,bd=i,e
end
end
local cw=not s.lastQ or((q-s.lastQ)*_x(1,0,1)).Magnitude<.6
s.lastQ=q
local at=ag or 0
s.seatN=(cw and at==s.seatAt)and(s.seatN or 0)+1 or 0
s.seatAt=at
if s.seatN>=3 then
local kL=s.seat or c.names[s.m.Name]
if kL==nil then
s.seat,s.pos0=at,q
else
s.seat,s.pos0=kL,s.pos0 or q
local cv=_Q((q.X-s.pos0.X-mx)^2+(q.Z-s.pos0.Z-mz)^2)
if(at>0 and kL>0 and at~=kL and(cv>.8 or s.pos0==q))or cv>(v5[s.idle]and 1.2 or 1.8)then
cD[#cD+1]=s
end
end
c.names[s.m.Name]=s.seat
end
end
end
if#cD>=3 then
for _,s in U(cD)do
s.seat,s.pos0=s.seatAt,s.lastQ
c.names[s.m.Name]=s.seat
end
return
end
for _,s in U(cD)do
b6(s,"Teleport",#cD==1 and 3.1 or 2.4,"It is in a different seat than before",ad)
end
end
local function wL(ac,ad)
local dE={}
for _,s in U(ac)do
if s.p.HumanoidRootPart and not v5[s.idle]and not(aa.Stand and aa.Stand.Of(s.m))then
dE[#dE+1]=s
end
end
if#dE<5 then
return
end
local hZ,ys=xJ,{}
for i,s in U(dE)do
hZ,ys[i]=hZ+s.p.HumanoidRootPart.Position/#dE,s.p.HumanoidRootPart.Position.Y
end
local y0,dF,xa,cq=d3(ys),0,0,0
for _,s in U(dE)do
local h=s.p.HumanoidRootPart
dF=dF+(_k(h.Position.Y-y0)<.12 and 1 or 0)
xa=xa+(_k(h.CFrame.LookVector.X)>.7 and 1 or-1)
end
local function gB(s)
local h=s.p.HumanoidRootPart
local cv,l=hZ-h.Position,h.CFrame.LookVector
local a,b=xa>0 and cv.X or cv.Z,xa>0 and l.X or l.Z
return _k(a)>1.2 and b*(a>0 and 1 or-1)or 0
end
for _,s in U(dE)do
cq=cq+(gB(s)>.7 and 1 or 0)
end
for _,s in U(dE)do
local dy=s.p.HumanoidRootPart.Position.Y-y0
if dy>.28 and dy<3 and dF>=_e(4,.6*(#dE-1))then
b6(s,"Hover",dy>.4 and 3.0 or 2.3,"Sits above its seat",ad)
end
if gB(s)<-.7 and cq>=_e(4,.7*(#dE-1))then
b6(s,"Backwards",3.1,"Faces the wrong way in its seat",ad)
end
end
end
function B.Weight(id,av,L)
local e,b3=D.k[id.."|"..av],D.k[id.."|*"]
if e and e[2]>=2 and e[2]>e[1]then
return 0
elseif e and e[2]==1 and e[1]==0 then
L=L*.6
end
if b3 and b3[2]>=6 and b3[2]>3*b3[1]then
L=L*.5
end
return L
end
local L2={Twitch=true,BackFace=true,FaceSlide=true,BoilingCup=true,HeadFollow=true,Watcher=true,Mirror=true,WristSpin=true,FrostTouch=true,BalloonHead=true}
local function sL(s,ad,ek)
for id,x in _f(s.raw)do
if x.t==ad then
local o=s.on[id]
if not o or ad-o[2]>.7 then
o={ad,ad}
s.on[id]=o
end
o[2]=ad
if ad-o[1]>=(L2[id]and .15 or(x.L>=3 and .35)or .75)and(ek[id]or 0)<=(id=="Teleport"and 2 or 1)then
local e=s.ev[id]or{t0=ad,L=0}
s.ev[id]=e
if x.L>=e.L then
e.L,e.text,e.name=x.L,x.text,x.name
end
e.t=ad
end
end
end
for id in _f(s.ev)do
if(ek[id]or 0)>=(id=="Teleport"and 3 or 2)then
s.ev[id]=nil
end
end
end
local function EB(cA)
local c=B.cars[cA]
if not c then
c={frost=_q({},{__mode="k"})}
B.cars[cA]=c
local function nX(d)
if d:IsA(_T)and _b(_m(d.Name),"frost",1,true)then
c.frost[d]=true
end
end
for _,d in U(cA:GetDescendants())do
nX(d)
end
c.con={cA.DescendantAdded:Connect(function(d)
_j(nX,d)
end)}
end
return c
end
function B.Step(dt)
if not(cJ.lobbyNow and cJ.lobbyNow())then
Cf(dt)
end
B.acc=B.acc+dt
if B.acc<.2 or(cJ.lobbyNow and cJ.lobbyNow())then
return
end
B.lag=B.acc>.6 and _g()or B.lag
B.acc=0
local ad,bj=_g(),_v.CurrentCamera
if Kj[aa.event]or ad-(aa.eventAt or-99)<2 or ad-(B.lag or-99)<.5 then
for _,s in _f(bf)do
s.box,s.seenFor,s.offAt,s.backAt,s.yaw,s.mir=nil,nil,nil,nil,{},nil
end
return
end
local cS={}
for _,m in U(ab.Core.passengers())do
local gw=aa.W and aa.W[m]
if m.Name~="Chaser"and m.Name~="Crawler"and not aa.dead(m)and not(gw and gw.hit)then
local s=dG(m,ad)
cS[s.car]=cS[s.car]or{}
_a(cS[s.car],s)
end
end
B.n=(B.n or 0)+1
for cA,ac in _f(cS)do
local az,aW={},{gap={},len={}}
for _,s in U(ac)do
az[s]=xm(s)
end
if#ac>=3 then
local a=gJ(ac,function(s)return az[s].c0 end)
if#a>=3 then
aW.c0,aW.c1=tf(a),tf(gJ(ac,function(s)return az[s].c1 end))
aW.hh,aW.hw=d3(gJ(ac,function(s)return az[s].hh end)),d3(gJ(ac,function(s)return az[s].hw end))
end
for _,ba in U({"Left","Right"})do
for _,n in U({"UpperArm","LowerArm","Hand"})do
local k=ba..n
local x=gJ(ac,function(s)return az[s].gap[k]end)
if#x>=3 then
aW.gap[k]={tf(gJ(ac,function(s)return az[s].gap[k]and az[s].gap[k][1]end)),tf(gJ(ac,function(s)return az[s].gap[k]and az[s].gap[k][2]end))}
end
end
for _,n in U({"UpperArm","LowerArm","UpperLeg","LowerLeg"})do
local x=gJ(ac,function(s)return az[s].len[ba..n]end)
aW.len[ba..n]=#x>=3 and d3(x)or nil
end
end
end
local Go=gJ(ac,function(s)return az[s].torso end)
local mt=#Go>=3 and d3(Go)
for _,s in U(ac)do
local x=az[s]
x.k=mt and x.torso and x.torso/mt or 1
end
local Ic=cA.Parent
local fr=Ic and EB(Ic)or{frost={}}
for _,s in U(ac)do
if aa.Ready.Old(s.m,s.t0,2)then
local gN=(_s(s.m:GetAttribute("GestureUntil"))or 0)>(_v.DistributedGameTime or 0)
if gN then
if ad-(s.gest or-99)>1 then
s.gestN=(s.gestN or 0)+1
end
s.gest=ad
end
local cw=ad-(s.gest or-99)>1 and not(aa.Stand and aa.Stand.Of(s.m))
s.alone=true
for _,o in U(ac)do
s.alone=s.alone and(o==s or o.anim~=s.anim)
end
local ok,ht=_j(function()
if cw then
_j(B.Track,s)
_j(aa.Float.Watch,s.m,ad)
end
xk(s,az[s],aW,ad,bj,cw)
xb(s,az[s],aW,ad,cw)
Af(s,ac,ad)
wY(s,ac,ad)
C4(s,ad,bj,not cw)
w6(s,ad,bj,not cw)
local pl,pw=aa.Pen.Of(s.m)
if pl>0 then
b6(s,"PenSpin",pl==2 and 3.6 or 2.6,pw,ad)
end
local JD=aa.Copy.on[s.m]
if JD then
b6(s,"Mirror",JD.sure and 4.2 or 3.0,"Its head follows yours",ad)
end
local K8,EY=_j(wF,s.m)
if K8 and EY and _b(EY,"HeadTurn",1,true)then
b6(s,"HeadTurn",4.2,"The game plays its head-turn move",ad)
end
local GR,tr=_j(aa.Playing,s.m)
local sp=GR and cw and tr and _s(tr.Speed)
if sp and sp>.05 then
s.sp=sp
local v=D.r["*|speed"]or{}
if#v>=6 then
local lo,hi=_A,0
for _,a in U(v)do
lo,hi=_l(lo,a),_e(hi,a)
end
if sp>2*hi or sp<.4*lo then
b6(s,"Speed",2.4,_c("Its animation runs %.1f times as fast as on normal passengers",sp>hi and sp/hi or sp/lo),ad,false)
end
end
end
if B.n%3==0 then
Ao(s,ac,ad,fr)
end
end)
if not ok and not B.err then
B.err=_d(ht)
bh:Add("error","Photo body check: "..B.err)
end
end
end
wL(ac,ad)
zg(cA,ac,ad)
wD(ac,ad)
z6(ac,ad)
local ek={}
for _,s in U(ac)do
for id,x in _f(s.raw)do
ek[id]=(ek[id]or 0)+((x.t==ad or s.ev[id])and 1 or 0)
end
end
for _,s in U(ac)do
sL(s,ad,ek)
end
end
if B.n%25==0 then
for cA,c in _f(B.cars)do
if not cA.Parent then
B.Drop(c)
B.cars[cA]=nil
end
end
for m,s in _f(bf)do
if not m.Parent then
s.goneAt=s.goneAt or ad
if ad-s.goneAt>90 then
B.Drop(s)
bf[m]=nil
end
end
end
end
end
local M4={"FaceSlide","BackFace","BoilingCup"}
function B.View(m)
local s=bf[m]
if not s or Kj[aa.event]then
return nil
end
local ag,aO,MC=nil,0,nil
for id,e in _f(s.ev)do
local L=B.Weight(id,s.idle,e.L)
if _g()-e.t>60 then
L=L*.7
end
if L>.05 and(not ag or L>ag.L)then
aO,ag,MC=ag and ag.L or aO,{L=L,e=e},id
elseif L>aO then
aO=L
end
end
if not ag then
return nil
end
for _,id in U(M4)do
if s.ev[id]and MC~=id and B.Weight(id,s.idle,s.ev[id].L)>=.8*ag.L then
ag.e=s.ev[id]
end
end
local e=ag.e
return{L=_l(ag.L+.2*aO,3.8),why=e.name and aa.Blueprint.lab(e.text,e.name)or e.text}
end
local Kp={HeadTurn="Owl Neck",CeilingBend="Look Up",SleepDrop="Dead Asleep",FaceSlide="Wandering Face",BackFace="Back of the Head",LongNeck="The Stretcher",NeckJut="Neck Out",TallHead="Tall Order",BalloonHead="Balloon Head"}
local uk={LongArm="Long Reach",LongLimbs="Uneven",DeepBag="Bottomless Bag",HandsStretch="Long Grief"}
local Dl={"FaceSlide","BackFace","BalloonHead","TallHead","SleepDrop","CeilingBend","HeadTurn","LongNeck","NeckJut"}
local Kf={["Owl Neck"]="HeadTurn",["Look Up"]="CeilingBend",["Dead Asleep"]="SleepDrop",["Sudden Stare"]="HeadFollow",["The Stretcher"]="LongNeck",["Neck Out"]="NeckJut",["The Twitcher"]="Twitch"}
function B.Name(m,aL)
local s,ah=bf[m],_i(aL,"%(([^()]+)%)%s*$")
if ah=="The Ambush"and not aa.Rules.Ambush()then
return(_o(aL,"%s*%([^()]+%)%s*$",""))
end
if not(s and ah)then
return aL
end
local jK=Kf[ah]
if jK and not B.Real(m,jK)and not _b(aL,"move (",1,true)and not _b(aL,"Tell:",1,true)then
local ok,EY=_j(wF,m)
if not(ok and EY)then
local aC=false
for _,n in _f(Kp)do
aC=aC or n==ah
end
for _,id in U(aC and Dl or{})do
local e=s.ev[id]
if e and e.name then
return aa.Blueprint.lab(e.text,id)
end
end
return(_o(aL,"%s*%([^()]+%)%s*$",""))
end
end
local function DW(hC,cW)
local aN=false
for id,n in _f(hC)do
if n==ah then
aN=true
if s.ev[id]and cW~=Dl then
return nil
end
end
end
if not aN then
return nil
end
for _,id in U(cW)do
local e=s.ev[id]
if e and e.name then
return hC[id]~=ah and aa.Blueprint.lab(e.text,id)or nil
end
end
end
return DW(Kp,Dl)or DW(uk,{"LongLimbs","DeepBag","HandsStretch","LongArm"})or aL
end
function B.Real(m,id)
local s=bf[m]
if not s then
return true
elseif id=="HeadTurn"then
return(s.yawMax or 0)>=85 or s.quick~=nil
elseif id=="CeilingBend"then
return(s.upMin or 1)<(s.idle=="Ceiling"and .25 or .42)
elseif id=="SleepDrop"then
return(s.upMin or 1)<.3
elseif id=="HeadFollow"then
return s.stares==true
elseif id=="Twitch"then
return aa.Burst.on[m]~=nil or(s.twitchy==true and not aa.Burst.Other(m))
elseif id=="LongNeck"or id=="NeckJut"then
return s.ev.LongNeck~=nil or s.ev.NeckJut~=nil or s.raw.LongNeck~=nil or s.raw.NeckJut~=nil
elseif id=="BalloonHead"then
return(s.big or 0)>.12
end
return true
end
local Ba=_q({},{__mode="k"})
function B.Scale(m)
local c=Ba[m]
if c and _g()-c[2]<4 then
return c[1]
end
local ut,v=m:FindFirstChild(_W),{}
for _,o in U(ut and m.Parent and m.Parent:GetChildren()or{})do
local t=o~=m and o:IsA(_Y)and o:FindFirstChild(_W)
if t then
v[#v+1]=t.Size.Y
end
end
Ba[m]={#v>=2 and ut.Size.Y/d3(v)or 1,_g()}
return Ba[m][1]
end
local function kB(m)
local hd=m:FindFirstChild(_0)
local d=hd and hd:FindFirstChildWhichIsA("Decal")
return d and _d(d.Texture)
end
function B.Loaded(m)
local s=bf[m]
if not s or s.faceN~=1 then
return false
end
local aN,dF,b3=kB(m),0,0
for _,o in U(m.Parent and m.Parent:GetChildren()or{})do
local t=o~=m and o:IsA(_Y)and kB(o)
if t then
b3,dF=b3+1,dF+(t==aN and 1 or 0)
end
end
return b3>=2 and dF>b3/2
end
function B.Restart(m)
local s=bf[m]
if s then
B.Drop(s)
bf[m]=nil
end
end
function B.Out(m)
local s=bf[m]
local e=s and s.mv and D.n[s.anim]
if not e or e.c<5 then
return nil
end
local aw={}
for _,j in U(H8)do
local r,o=s.mv[j[3]],e.m[j[3]]
for i=1,3 do
if r and o and(r[2*i-1]<o[2*i-1]-8 or r[2*i]>o[2*i]+8)then
aw[#aw+1]=_c("%s%s %d..%d (normal %d..%d)",j[3],({" up/down"," turn"," tilt"})[i],_p(r[2*i-1]+.5),_p(r[2*i]+.5),o[2*i-1],o[2*i])
end
end
end
return#aw>0 and _h(aw,", ",1,_l(#aw,5))or nil
end
function B.Note(m)
local s=bf[m]
if not s then
return nil
end
local aw,bq={},0
for _,x in U(s.tw or{})do
bq=bq+(x.shared and 0 or 1)
end
if bq>0 then
aw[1]=_c("jerks=%d",bq)
end
local bu=aa.Burst.st[m]
if bu and bu.most then
aw[#aw+1]=_c("fit=%d/%d",bu.most[1],bu.most[2])
end
if(s.yawMax or 0)>=45 then
aw[#aw+1]=_c("headturn=%d",_p(s.yawMax))
end
for id,e in _f(s.ev)do
aw[#aw+1]=_c("body:%s=%.1f",id,e.L)
end
return#aw>0 and _h(aw,",")or nil
end
function B.Away(m)
return bf[m]and bf[m].away or 0
end
function B.FaceNew(m)
return bf[m]~=nil and bf[m].faceNew==true
end
function B.Teach(x,cz)
local function b4(m,i)
local s=bf[m]
if not s or s.taught then
return
end
s.taught=true
local nF=ab.Ledger.Cut(m)
if i==2 and s.sp and(aa.event or"Off")=="Off"then
local v=D.r["*|speed"]or{}
D.r["*|speed"]=v
v[#v+1]=_p(s.sp*100+.5)/100
if#v>24 then
_u(v,1)
end
end
if i==2 and(s.mvN or 0)>=20 then
for k,aM in _f(s.peak or{})do
local v=D.r[s.anim.."|"..k]or{}
D.r[s.anim.."|"..k]=v
v[#v+1]=_p(aM*100+.5)/100
if#v>24 then
_u(v,1)
end
end
local e=D.n[s.anim]or{c=0,g=0,m={}}
D.n[s.anim]=e
e.c,e.g=e.c+1,(e.g or 0)+(s.gestN or 0)
for j,r in _f(s.mv or{})do
local o=e.m[j]
for q=1,6 do
r[q]=_p(r[q]+.5)
if o then
o[q]=_p(o[q]+(r[q]-o[q])/_l(e.c,10)+.5)
end
end
e.m[j]=o or r
end
end
for id,e in _f(s.ev)do
if e.t0<nF then
for _,k in U({id.."|"..s.idle,id.."|*"})do
local q=D.k[k]or{0,0}
D.k[k]=q
q[i]=q[i]+1
if q[1]+q[2]>20 then
q[1],q[2]=q[1]/2,q[2]/2
end
end
end
end
end
if x then
b4(x,1)
end
for _,m in U(cz or{})do
if m~=x then
b4(m,2)
end
end
B.Save()
end
function B.Report()
local a,n=0,0
for k,e in _f(D.k)do
if _r(k,-2)=="|*"then
a,n=a+e[1],n+e[2]
end
end
return _c("Whole-body check: right %d times, wrong %d times.%s",_p(a+.5),_p(n+.5),B.err and(" Error: "..B.err)or"")
end
return B
end)()
aa.Index=(function()
local I={On=X.saved.ixOn~=false,file="FindTheAnomalyHub/index.json",sus=_q({},{__mode="k"}),cars=_q({},{__mode="k"}),fast=0,slow=0,n=0,pace=.12}
local hB=game:GetService("HttpService")
local bf=I.sus
local function cF()
return{v=1,wagons=0,seen=0,ver=0,k={},n={},o={},j={},snd={},year={},r={},rn={},tk={},new={},had={},missed={},duel={},tp={{0,0},{0,0},{0,0}},news={},again=0,pc={n={},c={},late={},gone={},obj={}}}
end
local D=cF()
_j(function()
if X.isfile and X.isfile(I.file)then
local t=hB:JSONDecode(X.readfile(I.file))
if _z(t)==_V and t.v==1 then
for k,v in _f(t)do
if _z(D[k])==_z(v)then
D[k]=v
end
end
end
end
end)
if D.again<1 then
D.again=1
for _,id in U({"PenSpin","ReversedPen"})do
D.k[id.."|Idle_Pen"],D.k[id.."|*"]=nil,nil
end
end
function I.Usual(ah)
ah=_d(ah)
return ah~=_Y and ah~="Part"and ah~="MeshPart"and(D.tk["object "..ah]or 0)>=3
end
function I.Save()
I.stale=true
if X.writefile then
_j(function()
X.writefile(I.file,hB:JSONEncode(D))
end)
end
end
function I.Reset()
D=cF()
D.again=1
I.stale=true
I.Save()
end
local eY={}
for id,ah in _F(aa.Result.TIPS,"([^|]+)|([^|]+)|[^|]+|")do
eY[id]=ah
end
eY.BlankNotebook="Blank Notebook"
eY.Bones,eY.Puff,eY.HeadSound,eY.OtherPose="name not known","name not known","name not known","name not known"
I.NAME=eY
for id in _f(D.new)do
if eY[id]then
D.new[id]=nil
end
end
local Df={Watcher=true,PoleWrap=true,PageTurn=true,Whisper=true,PenSpin=true,HeadphoneScream=true,PhoneFace=true,Odd=true,Puff=true,HeadSound=true,Ev_Ticket=true,BoilingCup=true,ReversedPen=true}
local Do={TallHead={"BalloonHead"},LongLimbs={"LongArm"},HandsStretch={"LongArm"},DeepBag={"LongArm"},PoleWrap={"LongArm"},Folded={"LegSwap","BackKnees"},FaceSlide={"HeadTurn","Smile"},BackFace={"HeadTurn","Smile"},
HeadTurn={"Twitch","Watcher","Odd"},CeilingBend={"Twitch","Watcher","Odd"},SleepDrop={"Twitch","Watcher","Odd"},HeadFollow={"Twitch","HeadTurn","Watcher","Odd"},Mirror={"Twitch","HeadTurn","HeadFollow","Watcher","Odd"},
LongNeck={"NeckJut","Watcher","Odd"},NeckJut={"Watcher","Odd"},BalloonHead={"TallHead"},StandDark={"Hover","Teleport","DarkPose","BackKnees","Folded","LegSwap"},Teleport={"Watcher"},SoulLeak={"ThirdArm"},BagHand={"ThirdArm"},Twitch={"Watcher"},WristSpin={"UpsideCoffee","LegSwap"},ArmsThrough={"LongArm"},LiveFeed={"PhoneFace"},LegSwap={"BackKnees"}}
Do.ArmBend=Do.ArmBend or{}
for _,id in U({"UpsideCoffee","UpsidePaper","UpsideCall","WristSpin"})do
_a(Do.ArmBend,id)
end
I.OVER=Do
local Az={HeadTurnL="HeadTurn",HeadTurnR="HeadTurn",LongNeck="LongNeck",ArmBend="ArmBend",Folded="Folded"}
local qP={WindowLean=true}
local y9={Run=true,Red=true,Chase=true,Empty=true,Brake=true,Decouple=true,Decoupling=true,Parasite=true,Krampus=true,NoShoot=true,UpsideDown=true}
local xJ=_x(0,0,0)
local function gO(a,b)
return _C(math.acos(_B(a:Dot(b),-1,1)))
end
local function d3(v)
_t(v)
return v[_N(#v/2)]
end
local function fm(x)
return _m(_d(x))
end
local function aC(d)
return d.Transparency<.9
end
local function m6(d)
return _b(d.Name,"FTAHub",1,true)~=nil or d:IsA("Highlight")or d:IsA("SelectionBox")or d:IsA("BillboardGui")
end
local function gW(m)
return(_s(m:GetAttribute("GestureUntil"))or 0)>(_v.DistributedGameTime or 0)
end
local LR,E3={},{}
local function Jo(cP,k)
local q=E3[cP]
if not q then
q={}
E3[cP]=q
end
local x=q[k]
if not x then
x=cP.."|"..k
q[k]=x
end
return x
end
local function tz(cP,k)
local au=Jo(cP,k)
local q=LR[au]
if not q then
local v,a,b=D.n[au],-_A,-_A
for _,x in U(v or{})do
if x>a then
a,b=x,a
elseif x>b then
b=x
end
end
q={v and#v or 0,a,(v and#v>=12)and b or a}
LR[au]=q
end
return q
end
local function is(s,k,x)
s.held[k]=x
s.peak[k]=_e(s.peak[k]or-_A,x)
end
local function ee(s,ac,k,aW,l6)
local v,aM=tz(s.pose,k),aW
if v[1]>=4 then
aM=_e(aM,v[3]+l6)
end
for _,o in U(ac)do
if o~=s and o.pose==s.pose and o.peak[k]then
aM=_e(aM,o.peak[k]+l6)
end
end
return aM
end
local DK={yaw={"head",28},up={"head",24},down={"head",24},roll={"head",20},lift={"head",.16},jut={"head",.18},tall={"head",.14},wide={"head",.14},
arm={"arm",.1},elbow={"arm",.3},shoulder={"arm",.3},leg={"leg",.1},knee={"leg",.3},feet={"leg",.3},lean={"body",22},seat={"body",.25},item={"prop",.35},itemturn={"prop",50},itemsize={"prop",.12},
reach={"arm",.08},stride={"leg",.08},hip={"leg",16},shin={"leg",18},foot={"leg",25},upper={"arm",28},fore={"arm",28},wrist={"arm",45},waist={"body",18},often={"sound",3},uneaten={"prop",1.2}}
local LV={Cocoa=true,Coffee=true,Sandwich=true,Gingerbread=true}
local um={yaw="head turned further than",up="head tipped back further than",down="head hangs lower than",roll="head tilted further than",lift="neck longer than",jut="head further out than",tall="head taller than",wide="head wider than",
arm="one arm longer than",elbow="elbow bent unlike",shoulder="shoulder bent unlike",leg="one leg longer than",knee="knee bent unlike",feet="feet higher than",lean="body leans further than",seat="sits higher than",item="item moved further than",itemturn="item turned further than",itemsize="item changed size unlike",
reach="arms longer than",stride="legs longer than",hip="legs held unlike",shin="knee bent unlike",foot="foot turned unlike",upper="arm held unlike",fore="elbow bent unlike",wrist="hand turned unlike",waist="body twisted unlike",often="sound repeats more than",uneaten="food lasts longer than"}
local H2={LeftUpperLeg={"LowerTorso","hip"},RightUpperLeg={"LowerTorso","hip"},LeftLowerLeg={"LeftUpperLeg","shin"},RightLowerLeg={"RightUpperLeg","shin"},LeftFoot={"LeftLowerLeg","foot"},RightFoot={"RightLowerLeg","foot"},
LeftUpperArm={_W,"upper"},RightUpperArm={_W,"upper"},LeftLowerArm={"LeftUpperArm","fore"},RightLowerArm={"RightUpperArm","fore"},LeftHand={"LeftLowerArm","wrist"},RightHand={"RightLowerArm","wrist"},UpperTorso={"LowerTorso","waist"}}
local J4={head={"head","neck","skull","face"},arm={"arm","hand","elbow","shoulder","finger","wrist"},leg={"leg","knee","foot","feet","ankle"},body={"body","seat","chest","stand","lean","sit","float","back"},
prop={"phone","cup","bag","book","hat","pen","paper","watch","toy","gift","candle","umbrella","hold","holding","item","food"},sound={"listen","hear","sound","music","sing","voice","noise"}}
local Av={}
for k in _f(DK)do
Av[k]="g:"..k
end
local function fG(s,k,x)
s.cur[k]=x
is(s,Av[k],x)
end
local function wI(s,ac,dH)
local aw={}
for k,g in _f(DK)do
local v=s.peak[Av[k]]
if dH then
v=s.cur[k]
end
if v then
local aM,n,mF=-_A,0,-_A
for _,o in U(ac)do
local w=o~=s and o.peak[Av[k]]
if w then
mF=_e(mF,w)
if o.pose==s.pose then
aM,n=_e(aM,w),n+1
end
end
end
local l=tz(s.pose,Av[k])
aM,n=_e(aM,l[2]),n+l[1]
if(n>=3 and v>aM+g[2])or(n<3 and mF>-_A and v>_e(mF,aM)+2*g[2])then
aw[k]=(v-_e(aM,n<3 and mF or aM))/g[2]
end
end
end
if D.seen>=40 then
for oL,at in _f(s.tok)do
if(D.tk[oL]or 0)==0 then
local eX=true
for _,o in U(ac)do
eX=eX and(o==s or not o.tok[oL])
end
if eX then
aw["tok:"..oL]=at>3 and 1 or .5
end
end
end
end
return aw
end
local function B5(s)
return(s.idle=="HeadInHands"and"HandsStretch")or(s.idle=="Rummage"and"DeepBag")or(s.idle=="ArmsCrossed"and"ArmsThrough")or(s.idle=="Pole"and"PoleWrap")or"LongArm"
end
local function Jm(s)
return s.idle=="LegsCrossed"and"LegSwap"or"BackKnees"
end
local function HU()
return"ArmBend"
end
local qS={reach=B5,arm=B5,stride=function()return"LongLimbs"end,leg=function()return"LongLimbs"end,lift=function()return"LongNeck"end,jut=function()return"NeckJut"end,tall=function()return"TallHead"end,
up=function(s)return s.f.pitch>55 and"CeilingBend"or nil end,down=function(s)return s.f.pitch<-40 and _b(s.idle..s.pose,"Sleep",1,true)and"SleepDrop"or nil end,
knee=Jm,shin=Jm,hip=function(s)return(s.idle=="LegsCrossed"and"LegSwap")or(s.cur["feet"]and s.cur["feet"]>-.4 and"Folded")or nil end,feet=function(s)return(s.cur.shin or 0)>40 and(s.cur.hip or 0)<20 and"BackKnees"or"Folded"end,elbow=HU,shoulder=HU,upper=HU,wrist=function()return"WristSpin"end,
often=function(s)return(s.props.pen and(aa.Pen.Of(s.m)>0 and"PenSpin"or false))or((s.props.paper or s.props.book)and"PageTurn")or(s.props.headphones and"HeadphoneScream")or nil end,uneaten=function(s)return s.props.cookie and"Gingerbread"or"NoShrink"end}
local M1={yaw={Mirror="Its head copies yours",HeadFollow="Its head turns to look at you",Watcher="It turned its head while you looked away"},uneaten="It keeps biting but its food never shrinks",often="It repeats the same sound over and over"}
local function FV(s,k)
if k=="yaw"then
local q=s.oy
if not q or q.n<2 then
return nil
end
local gB=q.on>=.5*q.n
return((s.copy or 0)>.55 and"Mirror")or(gB and s.snaps>=(q.hid and 2 or 1)and s.elsew<=s.snaps and"HeadFollow")or(q.hid and(gB or q.n>=8)and"Watcher")or nil
end
return qS[k]and qS[k](s)
end
local function dm(s,k)
return tz(s.pose,k)[1]
end
local function bW(s,id,w,fy,ax,ad,mj)
local h=s.hold[id]
if not h or ad-h.t>_e(.9,7*I.pace)then
h={t0=ad,t=ad,first=s.began~=nil and ad-s.began<.15}
s.hold[id]=h
end
h.t=ad
if ad-h.t0>=(h.first and .5 or 1)*fy then
local e=s.ev[id]
if not e then
e={t0=ad,w=0}
s.ev[id]=e
end
e.t,e.hard=ad,e.hard or mj
if w>=e.w then
e.w,e.text=w,ax
end
end
end
local function lD(s)
for _,c in U(s.cons)do
_j(function()
c:Disconnect()
end)
end
s.cons={}
end
_a(aj,{Disconnect=function()
for _,s in _f(bf)do
lD(s)
end
for _,c in _f(I.cars)do
lD(c)
end
end})
local eL={Head=true,UpperTorso=true,LowerTorso=true,HumanoidRootPart=true}
for _,a in U({"Left","Right"})do
for _,b in U({"UpperArm","LowerArm","Hand","UpperLeg","LowerLeg","Foot"})do
eL[a..b]=true
end
end
local function uZ(n)
n=fm(n)
if _b(n,"headphone",1,true)then
return"headphones"
elseif _b(n,"phone",1,true)then
return"phone"
elseif _b(n,"coffee",1,true)or _b(n,"cocoa",1,true)or _b(n,"cup",1,true)then
return"cup"
elseif _b(n,"news",1,true)then
return"paper"
elseif _b(n,"book",1,true)then
return"book"
elseif _b(n,"pen",1,true)==1 then
return"pen"
elseif _b(n,"bag",1,true)then
return"bag"
elseif _b(n,"watch",1,true)then
return"watch"
elseif _b(n,"snowman",1,true)then
return"snowman"
elseif _b(n,"sandwich",1,true)then
return"sandwich"
elseif _b(n,"ginger",1,true)or _b(n,"cookie",1,true)then
return"cookie"
elseif _b(n,"ticket",1,true)then
return"ticket"
elseif _b(n,"hat",1,true)then
return"hat"
end
return n
end
local E2=_q({},{__mode="k"})
local function wK(d)
local k=E2[d]
if not k then
k=(d:IsA(_T)and"part")or(d:IsA("Decal")and"decal")or(d:IsA("Sound")and"sound")or(d:IsA(_2)and"puff")or(d:IsA("Light")and"light")or(d:IsA("Fire")and"fire")or((d:IsA("TextLabel")or d:IsA("TextBox"))and"label")or((d:IsA("ViewportFrame")or d:IsA("ImageLabel"))and"show")or(d:IsA(_Y)and"model")or"-"
E2[d]=k
end
return k
end
local LQ={sound="sound ",puff="effect ",decal="picture ",light="light ",part="object ",model="object "}
local ou={}
local function x6(s,k,d,ie)
local w=ou[k]
if not w then
w={}
ou[k]=w
end
local n=d.Name
local oL=w[n]
if not oL then
oL=LQ[k].._o(n,"%d+","#")
w[n]=oL
end
s.tok[oL]=s.tok[oL]or ie
end
local LT={_W,"LowerTorso","LeftUpperArm","RightUpperArm","LeftLowerArm","RightLowerArm","LeftUpperLeg","RightUpperLeg","LeftLowerLeg","RightLowerLeg",_0,"LeftHand","RightHand"}
local function I1(s,ad)
local ie=ad-s.t0
s.scanAt=ad
for k in _f(s.m:GetAttributes())do
local oL=ou[k]
if _z(oL)~=_Z then
oL="attribute ".._o(k,"%d+","#")
ou[k]=oL
end
s.tok[oL]=s.tok[oL]or ie
end
for _,d in U(s.snds)do
if d.IsPlaying then
x6(s,"sound",d,ie)
end
end
for _,d in U(s.allPuffs)do
if d.Enabled then
x6(s,"puff",d,ie)
end
end
for _,d in U(s.lights)do
if d.Enabled and E2[d]=="light"then
x6(s,"light",d,ie)
end
end
s.arms=0
for _,d in U(s.spare)do
s.arms=s.arms+(aC(d)and 1 or 0)
end
end
local function KW(s,ad)
s.fullAt,s.dirty=ad,false
local m,p,bQ=s.m,{},{}
s.p,s.j,s.skin,s.props,s.snds,s.text,s.spare,s.allPuffs,s.extra,s.lights,s.solid,s.decs,s.puffs=p,{},{},bQ,{},{},{},{},0,{},{},{},{}
local Hh=m:GetChildren()
for _,d in U(Hh)do
if wK(d)=="part"and eL[d.Name]and not p[d.Name]then
p[d.Name]=d
end
end
for _,d in _f(p)do
for _,j in U(d:GetChildren())do
if wK(j)=="-"and j:IsA("Motor6D")then
s.j[j.Name]=j
end
end
end
for _,n in U(LT)do
if p[n]then
s.skin[#s.skin+1]=p[n]
for _,c in U(p[n]:GetChildren())do
if wK(c)=="part"and c:IsA("MeshPart")then
s.skin[#s.skin+1]=c
end
end
end
end
local aS,ie=0,ad-s.t0
local function jA(ac,pr,Ck)
aS=aS+#ac
for _,d in U(ac)do
local k=wK(d)
if k=="part"then
s.solid[#s.solid+1]=d
if pr then
pr.list[#pr.list+1]=d
local z=d.Size
local a=z.X*z.Y+z.Y*z.Z+z.X*z.Z
if a>pr.big and d.Transparency<.95 then
pr.top,pr.big=d,a
end
end
if d.Name==_W and p.UpperTorso~=d then
s.extra=s.extra+1
end
elseif k=="decal"then
if Ck then
s.decs[#s.decs+1]=d
end
if pr then
pr.shows[#pr.shows+1]=d
end
elseif k=="puff"then
s.allPuffs[#s.allPuffs+1]=d
if Ck then
s.puffs[#s.puffs+1]=d
end
if pr then
pr.puffs[#pr.puffs+1]=d
end
elseif k=="light"or k=="fire"then
s.lights[#s.lights+1]=d
elseif k=="sound"then
s.snds[#s.snds+1]=d
elseif k=="label"then
s.text[#s.text+1]=d
elseif k=="show"and pr then
pr.shows[#pr.shows+1]=d
end
if k=="decal"or((k=="part"or k=="model")and not eL[d.Name]and not m6(d))then
x6(s,k,d,ie)
end
end
end
jA(Hh)
for _,d in U(Hh)do
local k=wK(d)
local pr=(k=="model"or d:IsA("Accessory"))and not m6(d)and{m=d,list={},shows={},puffs={},big=0}or nil
jA(d:GetDescendants(),pr,d==p.Head or(k=="part"and p[d.Name]~=d and p.Head~=nil and d.Size.Magnitude<4*p.Head.Size.Magnitude and(d.Position-p.Head.Position).Magnitude<.6))
if pr and#pr.list>0 then
local ak=uZ(d.Name)
local e2=s.pr[ak]
pr.main=e2 and e2.m==d and e2.main or pr.top
bQ[ak],s.pr[ak]=pr,pr
elseif k=="part"and p[d.Name]~=d and not m6(d)and(_b(d.Name,"Arm",1,true)or _b(d.Name,"Hand",1,true))then
s.spare[#s.spare+1]=d
end
end
if s.count and aS>s.count+3 and ie<12 then
s.loadAt=ad
end
s.count=aS
local h9=m:FindFirstChildOfClass("Humanoid")
s.an=h9 and h9:FindFirstChildOfClass("Animator")
if s.hd~=p.Head and p.Head then
s.hd=p.Head
for _,d in U(s.decs)do
s.cons[#s.cons+1]=d:GetPropertyChangedSignal("Texture"):Connect(function()
local at,mO=_g(),_d(d.Texture)
if s.common and mO~=s.common then
s.offFace=s.offFace or at
elseif s.offFace then
if at-s.offFace<1.5 and at-s.t0>3 and not aa.dead(m)then
s.flash,s.flashes=at,(s.flashes or 0)+1
end
s.offFace=nil
end
end)
end
for _,n in U({"LeftHand","RightHand"})do
local h=p[n]and p[n]:FindFirstChild("HandMesh")
if h then
local aW=h.Transparency
s.cons[#s.cons+1]=h:GetPropertyChangedSignal("Transparency"):Connect(function()
if aW<.5 and h.Transparency>.8 and _g()-s.t0>3 and not aa.dead(m)then
s.blink=_g()
end
end)
end
end
end
I1(s,ad)
end
local function dG(m,ad)
local s=bf[m]
if not s then
s={m=m,t0=ad,car=m.Parent,ev={},hold={},peak={},cons={},pr={},tok={},cur={},held={},jk={},tw={},sk={},yaws={},en=0,enT=0,snaps=0,elsew=0,acts={}}
bf[m]=s
s.beats={}
s.cons[1]=m.DescendantRemoving:Connect(function()
s.dirty=true
end)
s.cons[2]=m.DescendantAdded:Connect(function(d)
s.dirty=true
if d:IsA("Sound")then
local h=s.beats[d.Name]or{}
s.beats[d.Name]=h
h[#h+1]=_g()
if#h>12 then
_u(h,1)
end
end
end)
end
s.idle=_d(m:GetAttribute(_4))
s.pose=_d(m:GetAttribute("IdleAnim")or s.idle)
local ie=ad-(s.fullAt or-99)
if(ie>6 or(s.dirty and ie>.5))and I.scans<3 then
I.scans=I.scans+1
KW(s,ad)
elseif s.fullAt and ad-s.scanAt>.6 then
I1(s,ad)
end
return s
end
local function rE(d,j,aO)
return d.CFrame*(aO and j.C1.Position or j.C0.Position)
end
local function bO(s,ba,a)
local up,lo,ed=s.p[ba..a[1]],s.p[ba..a[2]],s.p[ba..a[3]]
local j1,j2,j3,bF=s.j[ba..a[4]],s.j[ba..a[5]],s.j[ba..a[6]],s.p[a[7]]
if not(up and lo and ed and j1 and j2 and j3 and bF)then
return nil
end
local a1,a2,b1,b2,c1,c2=rE(bF,j1),rE(up,j1,true),rE(up,j2),rE(lo,j2,true),rE(lo,j3),rE(ed,j3,true)
return(a1-a2).Magnitude+(a2-b1).Magnitude+(b1-b2).Magnitude+(b2-c1).Magnitude+(c1-c2).Magnitude,up.Size.Y+lo.Size.Y
end
local KM={"UpperArm","LowerArm","Hand","Shoulder","Elbow","Wrist",_W}
local M8={"UpperLeg","LowerLeg","Foot","Hip","Knee","Ankle","LowerTorso"}
local L3,F9={},{"Left","Right"}
local function xm(s,aN)
if not s.p then
return false
end
local p,f=s.p,(aN or not s.f)and{}or s.f
local dU,e2=f~=s.f,s.f
s.f=f
local ut,hd,lt=p.UpperTorso,p.Head,p.LowerTorso
if not(ut and hd)then
return false
end
local lk,up=ut.CFrame:VectorToObjectSpace(hd.CFrame.LookVector),ut.CFrame:VectorToObjectSpace(hd.CFrame.UpVector)
f.yaw=_C(_M(-lk.X,-lk.Z))
f.upY,f.pitch=up.Y,_C(_M(lk.Y,up.Y))
if not dU then
return true
end
f.size=ut.Size.Y
local nk=s.j.Neck
if nk then
s.c00=s.c00 or nk.C0
f.c0,f.c1=nk.C0.Position,nk.C1.Position
f.turn=gO((s.c00:Inverse()*nk.C0).LookVector,_x(0,0,-1))
end
local sm=hd:FindFirstChildWhichIsA(_3)
f.hh,f.hw=hd.Size.Y*(sm and sm.Scale.Y or 1),hd.Size.X*(sm and sm.Scale.X or 1)
s.lap=(s.lap or 0)+1
local ot=s.lap%2==0 and e2 and e2.arm and s.fullAt==s.limbAt
s.limbAt=s.fullAt
f.arm,f.leg,f.armS,f.legS=ot and e2.arm or{},ot and e2.leg or{},ot and e2.armS or{},ot and e2.legS or{}
for _,ba in U(ot and L3 or F9)do
f.arm[ba],f.armS[ba]=bO(s,ba,KM)
f.leg[ba],f.legS[ba]=bO(s,ba,M8)
end
f.skin=hd.Color
local mO,e3,n={},0,0
for _,d in U(s.decs)do
if d.Transparency<.9 and d.Parent and d.Parent:IsA(_T)then
n=n+1
mO[#mO+1]=_d(d.Texture)
e3=_e(e3,gO(d.Parent.CFrame:VectorToWorldSpace(Vector3.FromNormalId(d.Face)),hd.CFrame.LookVector))
end
end
_t(mO)
f.face,f.far,f.faces=_h(mO,","),e3,n
f.puff=false
for _,d in U(s.puffs)do
f.puff=f.puff or(d.Parent~=nil and d.Enabled)
end
if lt and p.LeftFoot and p.RightFoot then
f.fl,f.fr=lt.CFrame:PointToObjectSpace(p.LeftFoot.Position),lt.CFrame:PointToObjectSpace(p.RightFoot.Position)
end
return true
end
local function ez(ac,o1)
local v={}
for _,s in U(ac)do
local x=o1(s)
if x then
v[#v+1]=x
end
end
return v
end
local function aW(ac)
local b={n=#ac}
if#ac<3 then
return b
end
for _,k in U({"size","hh","hw"})do
local v=ez(ac,function(s)return s.f[k]end)
b[k]=#v>=3 and d3(v)or nil
end
for _,k in U({"c0","c1"})do
local v=ez(ac,function(s)return s.f[k]end)
if#v>=3 then
local x,y,z={},{},{}
for i,q in U(v)do
x[i],y[i],z[i]=q.X,q.Y,q.Z
end
b[k]=_x(d3(x),d3(y),d3(z))
end
end
for _,k in U({"arm","leg","armS","legS"})do
local v={}
for _,s in U(ac)do
for _,x in _f(s.f[k])do
v[#v+1]=x/(s.f.size or 1)
end
end
b[k]=#v>=6 and d3(v)or nil
end
local ek={}
for _,s in U(ac)do
ek[s.f.face]=(ek[s.f.face]or 0)+1
end
for k,c in _f(ek)do
if(c>=3 and c>=.6*#ac)or(c==2 and#ac==3)then
b.face=k
end
end
return b
end
local function zZ(s,ac,b,ad,cw)
local f,hd=s.f,s.p.Head
local fX=_k(f.yaw)
if cw then
is(s,"yaw",f.upY>.3 and fX or 0)
is(s,"up",f.pitch)
is(s,"down",-f.pitch)
end
if f.far>150 then
bW(s,"BackFace",1,.2,"Has a face on the back of its head",ad)
elseif f.far>22 then
bW(s,"FaceSlide",1,.2,"Its face isn't on the front of its head",ad)
end
if cw and f.upY>.45 and fX>ee(s,ac,"yaw",88,12)then
if(f.turn or 0)>40 and fX<150 then
bW(s,"FaceSlide",.9,1.5,"Its face drifted to the side of its head",ad)
else
bW(s,"HeadTurn",fX>100 and 1 or .85,fX>100 and .25 or .9,_c("Its head is turned %d°",_p(fX)),ad)
end
end
if s.quick and ad-s.quick<1 then
bW(s,"HeadTurn",.85,.3,"Its head turned right round for a moment",ad)
end
if cw and f.pitch>ee(s,ac,"up",72,14)then
bW(s,"CeilingBend",f.pitch>85 and 1 or .85,.5,"Its head is bent back too far",ad)
elseif cw and f.pitch<-ee(s,ac,"down",_b(s.pose,"Sleep",1,true)and 68 or 78,14)then
if _b(s.idle..s.pose,"Sleep",1,true)then
bW(s,"SleepDrop",1,.5,"Its head fell much too far while asleep",ad)
else
bW(s,"Odd",1,.8,"Its head hangs much too far down",ad)
end
elseif cw and dm(s,"up")>=6 and f.pitch>ee(s,ac,"up",-90,45)then
bW(s,"Odd",1,1,"Its head is far out of this pose",ad)
end
if b.c0 and f.c0 then
local k=b.size and f.size/b.size or 1
local cv=(s.p.UpperTorso.CFrame:PointToObjectSpace((hd.CFrame*CFrame.new(b.c1*k)).Position)-b.c0*k)/k
local hq=_x(cv.X,0,cv.Z).Magnitude
if cv.Y>.28 and cv.Y>=hq then
bW(s,"LongNeck",cv.Y>.42 and 1 or .85,.4,"Its neck is stretched",ad)
elseif hq>.32 then
bW(s,"NeckJut",hq>.45 and 1 or .85,.4,"Its head isn't on top of its neck",ad)
end
end
if b.hh and b.size then
local k=f.size/b.size
local hS,jt=f.hh/b.hh/k,f.hw/b.hw/k
local hs=hd:FindFirstChildWhichIsA(_3)
if hs~=s.hmesh then
s.hmesh,s.hlo,s.hhi=hs,nil,nil
end
s.hlo,s.hhi=_l(s.hlo or hS,hS),_e(s.hhi or hS,hS)
if hS>1.22 and jt<1.12 then
bW(s,"TallHead",1,.6,"Its head is too tall",ad)
elseif ad-s.t0>2.5 and s.hhi-s.hlo>.07 and jt>.5*(1+hS)-.06 then
bW(s,"BalloonHead",1,.3,"Its head changes size",ad)
elseif hS>1.25 and jt>1.2 then
bW(s,"BalloonHead",.85,.6,"Its head is too big",ad)
end
end
end
local function z9(s,ac,b,ad)
local f=s.f
s.common=b.face or s.common
if b.face and f.face~=b.face and ad-s.t0>3 and f.far<22 then
s.face0=s.face0 or f.face
if f.faces>=2 then
bW(s,"WideMouth",1,.6,"Has an extra mouth",ad)
elseif s.wasPlain then
local bq=false
for _,d in U(s.decs)do
bq=bq or(d.Transparency<.9 and d.Name=="FaceLines")
end
bW(s,bq and"WideMouth"or"Smile",1,.6,bq and"Its mouth changed"or"Its face changed",ad)
else
bW(s,"WideMouth",.85,1.5,"Has a different face from everyone",ad)
end
elseif b.face and f.face==b.face then
s.wasPlain=true
end
is(s,"flashes",s.flashes or 0)
if s.flash and ad-s.flash<2 and(s.flashes or 0)>ee(s,ac,"flashes",0,0)then
local ay=0
for _,o in U(ac)do
ay=ay+((o~=s and o.flash)and 1 or 0)
end
if ay==0 then
bW(s,"Smile",s.flashes>=2 and .9 or .6,.2,"Its face flashed for a moment",ad)
end
elseif s.flash and s.ev.Smile and s.ev.Smile.text=="Its face flashed for a moment"then
local ay=0
for _,o in U(ac)do
ay=ay+((o~=s and o.flash)and 1 or 0)
end
if ay>=2 then
s.ev.Smile=nil
end
end
if s.blink and ad-s.blink<2 then
bW(s,s.idle=="Pole"and"PoleWrap"or"Odd",1,.2,"Its hand vanished",ad)
end
end
local function Lr(s,ac,ad)
local f,ag=s.f,0
s.len0=s.len0 or{}
for _,ba in U(F9)do
local j,v=s.j[ba.."Wrist"],f.arm and f.arm[ba]
if j and j.Parent and v then
v=(v+j.C1.Position.Magnitude)/f.size
local o=s.len0[ba]
if not o or o[2]~=j then
s.len0[ba]={v,j,ad}
elseif ad-o[3]<.5 then
o[1]=_e(o[1],v)
else
ag=_e(ag,v/o[1])
end
end
end
s.grown=ag
if ag>1.08 then
for _,o in U(ac)do
if o~=s and(o.grown or 0)>1.04 then
return
end
end
local id=FV(s,"arm")
bW(s,id,1,.3,id=="DeepBag"and"Its arm goes far too deep into the bag"or"Its arm got longer",ad,2)
end
end
local function zR(s,ac,b,ad,cw)
if s.began then
Lr(s,ac,ad)
end
local f,p,i4=s.f,s.p,{}
for _,k in U({"arm","leg"})do
local v,z,bs=f[k],f[k.."S"],f.size
if b[k]and v.Left and v.Right then
local hi,lo=_e(v.Left,v.Right)/bs,_l(v.Left,v.Right)/bs
local zh,zl=_e(z.Left,z.Right)/bs,_l(z.Left,z.Right)/bs
if(hi>b[k]*1.07 and hi>lo*1.06)or(zh>b[k.."S"]*1.08 and zh>zl*1.07)then
i4[k]=_e(hi/b[k],zh/b[k.."S"])
end
end
end
if i4.arm and i4.leg then
bW(s,"LongLimbs",1,.5,"One arm and one leg are longer",ad)
elseif i4.arm then
local id=(_b(s.idle,"HeadInHands",1,true)and"HandsStretch")or((_b(s.idle,"Rummage",1,true)or _b(s.idle,"Bag",1,true))and"DeepBag")or(s.idle=="Pole"and"PoleWrap")or"LongArm"
bW(s,id,i4.arm>1.2 and 1 or(i4.arm>1.12 and .85 or .6),.5,id=="DeepBag"and"Its arm goes far too deep into the bag"or"One arm is longer than the other",ad)
elseif i4.leg then
bW(s,"LongLimbs",i4.leg>1.12 and .85 or .6,.5,"One leg is longer than the other",ad)
end
if not cw then
s.wr,s.legs=nil,nil
return
end
s.wr=s.wr or{}
for _,ba in U({"Left","Right"})do
local ut,ua,la,h,ul,ll=p.UpperTorso,p[ba.."UpperArm"],p[ba.."LowerArm"],p[ba.."Hand"],p[ba.."UpperLeg"],p[ba.."LowerLeg"]
if ua and la then
local e,q=ua.CFrame:VectorToObjectSpace(-la.CFrame.UpVector),ut.CFrame:VectorToObjectSpace(-ua.CFrame.UpVector)
local oH=_k(e.X)<.6 and e.Z or 0
local e0,q0=ba=="Right"and s.held.elbow or-9,ba=="Right"and s.held.shoulder or-9
is(s,"elbow",oH)
is(s,"shoulder",q.Z)
s.held.elbow,s.held.shoulder=_e(oH,e0),_e(q.Z,q0)
if oH>ee(s,ac,"elbow",.5,.15)then
bW(s,"ArmBend",.9,.5,"Its ".._m(ba).." elbow bends backwards",ad)
elseif q.Z>ee(s,ac,"shoulder",.72,.15)then
bW(s,"ArmBend",.85,.6,"Its ".._m(ba).." shoulder bends backwards",ad)
end
end
if ul and ll then
local v=-ul.CFrame:VectorToObjectSpace(-ll.CFrame.UpVector).Z
local k0=ba=="Right"and s.held.knee or-9
is(s,"knee",v)
s.held.knee=_e(v,k0)
if v>ee(s,ac,"knee",.42,.15)then
bW(s,"BackKnees",1,.5,"Its ".._m(ba).." knee bends the wrong way",ad)
end
end
if h and la then
local v=la.CFrame:VectorToObjectSpace(h.CFrame.LookVector)
local w=s.wr[ba]or{t=ad,sum=0}
s.wr[ba]=w
if _k(v.Y)<.8 then
local a=_C(_M(v.X,v.Z))
local uJ=w.a and((a-w.a+180)%360)-180 or 0
if _k(uJ)<3 or uJ*w.sum<0 then
w.sum=w.sum*.8
end
w.sum,w.a=w.sum+uJ,a
if _k(w.sum)>330 then
bW(s,"WristSpin",1,.1,"Its hand spins all the way round",ad)
end
end
if s.idle=="ArmsCrossed"then
local q=ut.CFrame:PointToObjectSpace(h.Position)
local xz=1-_e(_k(q.X)/(ut.Size.X/2),_k(q.Y)/(ut.Size.Y/2),_k(q.Z)/(ut.Size.Z/2))
is(s,"deep",xz)
if xz>ee(s,ac,"deep",.3,.12)then
bW(s,"ArmsThrough",.85,.8,"Its folded hands are inside its body",ad)
end
end
end
end
if f.fl then
local y=_l(f.fl.Y,f.fr.Y)
is(s,"feet",y)
if y>ee(s,ac,"feet",.2,.2)then
local Jn=(s.cur.shin or 0)>40 and(s.cur.hip or 0)<20
bW(s,Jn and"BackKnees"or"Folded",1,.5,Jn and"Its knees bend the wrong way"or"Its legs aren't on the floor",ad)
end
local gX=f.fl.X-f.fr.X
if s.idle=="LegsCrossed"and _k(gX)>.25 then
local lR=gX>0
local g=s.legs or{way=lR,t=ad}
s.legs=g
if lR==g.way then
g.last=ad
elseif(g.last or ad)-g.t>3 then
bW(s,"LegSwap",.9,.5,"Its crossed legs switched",ad)
else
s.legs=nil
end
end
end
end
local function CV(d,q)
local r,h=d.CFrame:PointToObjectSpace(q),d.Size/2
return _x(_e(_k(r.X)-h.X,0),_e(_k(r.Y)-h.Y,0),_e(_k(r.Z)-h.Z,0)).Magnitude
end
local function kI(pr,ah)
for _,d in U(pr.list)do
if d.Name==ah then
return d
end
end
end
local Ks={phone=function(s)return s.idle=="PhoneCall"and"UpsideCall"or"BackwardPhone"end,cup=function()return"UpsideCoffee"end,paper=function()return"UpsidePaper"end,pen=function()return"ReversedPen"end}
local mN={UpsideCall="Its phone is upside down",BackwardPhone="Its phone screen faces away",UpsideCoffee="Its cup is upside down",UpsidePaper="Its newspaper is upside down",ReversedPen="Its pen is the wrong way round"}
local function zD(s,ac,ad,cw)
local p,ut=s.p,s.p.UpperTorso
local hd=p.Head
for ak,pr in _f(s.props)do
local d=pr.main
if d and d.Parent and Ks[ak]and cw and(ak~="pen"or aa.Pen.Rest(s.m))then
local id=Ks[ak](s)
local u,l=ut.CFrame:VectorToObjectSpace(d.CFrame.UpVector),ut.CFrame:VectorToObjectSpace(d.CFrame.LookVector)
s.ori=s.ori or{}
s.ori[ak]={u.X,u.Y,u.Z,l.X,l.Y,l.Z}
local e3,dT=0,0
local function vS(o)
local pq=_e(gO(u,_x(o[1],o[2],o[3])),gO(l,_x(o[4],o[5],o[6])))
if pq>120 then
e3=e3+1
elseif pq<75 then
dT=dT+1
end
end
for _,o in U(ac)do
if o~=s and o.pose==s.pose and o.ori and o.ori[ak]then
vS(o.ori[ak])
end
end
for _,o in U(D.o[s.pose.."|"..ak]or{})do
vS(o)
end
if e3>=(ak=="pen"and 4 or 2)and dT*(ak=="pen"and 99 or 5)<=e3 then
bW(s,id,.9,ak=="pen"and 1.5 or .8,mN[id],ad)
end
end
if ak=="phone"then
local aM,MB,KV,bj=kI(pr,"Phone_Speaker"),kI(pr,"Phone_Port"),kI(pr,"Screen"),kI(pr,"Phone_CamModule")
if cw and aM and MB and s.idle=="PhoneCall"then
local v=(aM.Position-MB.Position)
is(s,"callflip",v.Magnitude>.1 and-v.Unit.Y or 0)
if v.Magnitude>.1 and-v.Unit.Y>ee(s,ac,"callflip",.55,.2)then
bW(s,"UpsideCall",1,.8,mN.UpsideCall,ad)
end
elseif cw and KV and bj and s.idle=="Phone"then
local v,to=KV.Position-bj.Position,hd.Position-KV.Position
local v1=(v.Magnitude>.005 and to.Magnitude>.1)and-v.Unit:Dot(to.Unit)or 0
is(s,"away",v1)
if v1>ee(s,ac,"away",.45,.2)then
bW(s,"BackwardPhone",1,.8,mN.BackwardPhone,ad)
end
end
local u1={}
for _,x in U(pr.shows)do
if x:IsA("ViewportFrame")then
u1[#u1+1]="view"
elseif(x:IsA("ImageLabel")and x.ImageTransparency<.9 and x.Image~="")then
u1[#u1+1]=_d(x.Image)
elseif x:IsA("Decal")and x.Transparency<.9 then
u1[#u1+1]=_d(x.Texture)
end
end
_t(u1)
s.pics=_h(u1,",")
local dF,b3=0,0
for _,o in U(ac)do
if o~=s and o.pics then
b3,dF=b3+1,dF+(o.pics==s.pics and 1 or 0)
end
end
if s.pics~=""and dF==0 and aa.Ready.Old(s.m,s.t0,3)then
if _b(s.pics,"view",1,true)then
bW(s,"LiveFeed",1,.6,"Its phone films you",ad)
elseif _b(s.pics,_d(af.UserId),1,true)then
bW(s,"PhoneFace",1.4,.6,"Your face is on its phone screen",ad)
elseif b3>=1 then
bW(s,"PhoneFace",1,.6,"Something is on its phone screen",ad)
end
end
elseif ak=="cup"then
local AB=kI(pr,"Coffee_Cup")or kI(pr,"Mug")
local aM=kI(pr,"Coffee_Lid")or kI(pr,"Surface")
if AB and aM then
local v=aM.Position-AB.Position
if v.Magnitude>.05 and v.Unit.Y<-.5 then
bW(s,"UpsideCoffee",1,.7,mN.UpsideCoffee,ad)
end
end
if AB and hd then
local Mh=(AB.Position-hd.Position).Magnitude<1.35
s.sip=Mh and(s.sip or ad)or nil
local i4=Mh and ad-s.sip or 0
is(s,"sip",i4)
if i4>ee(s,ac,"sip",8,3)then
bW(s,"EndlessSip",.9,.2,"It has been sipping far too long",ad)
end
end
local HT,bM=0,0
for _,x in U(pr.m:GetChildren())do
if x:IsA(_T)and _b(x.Name,"Bubble",1,true)then
HT=HT+(aC(x)and 1 or 0)
bM=bM+x.Size.Magnitude
elseif x:IsA(_T)and x.Name=="Surface"then
bM=bM+x.Size.Magnitude
end
end
if HT>0 then
bW(s,"BoilingCup",1,.2,"Its drink is boiling",ad)
end
if s.bsig and _k(bM-s.bsig)>.015 then
s.boil=(s.boil or 0)+1
else
s.boil=_e(0,(s.boil or 0)-.2)
end
s.bsig=bM
if s.boil>=3 then
bW(s,"BoilingCup",.9,0,"The surface of its drink keeps moving",ad)
end
local nW,ay=false,0
for _,x in U(pr.puffs)do
nW=nW or x.Enabled
end
s.steam=nW
local HJ=0
for _,o in U(ac)do
if o~=s and o.props.cup then
HJ,ay=HJ+1,ay+(o.steam and 1 or 0)
end
end
if nW and ay==0 and HJ>=2 then
bW(s,"BoilingCup",.85,1,"Only its drink is steaming",ad)
end
elseif(ak=="book"or ak=="paper")and d and p.LeftHand and p.RightHand then
local gX=_A
for _,x in U(pr.list)do
if aC(x)then
gX=_l(gX,CV(x,p.LeftHand.Position),CV(x,p.RightHand.Position))
end
end
if gX<50 and cw then
is(s,"gap",gX)
if gX>ee(s,ac,"gap",.7,.3)then
bW(s,"FloatBook",.9,.7,"Nothing is holding its "..(ak=="book"and"book"or"newspaper"),ad)
end
end
for _,x in U(pr.list)do
local r=d~=x and aC(x)and _b(x.Name,"Page",1,true)and d.CFrame:ToObjectSpace(x.CFrame)
if r then
s.pg=s.pg or{}
local o=s.pg[x]
if o and(gO(o.LookVector,r.LookVector)>14 or gO(o.UpVector,r.UpVector)>14)then
s.turns=(s.turns or 0)+1
end
s.pg[x]=r
end
end
is(s,"turns",s.turns or 0)
if(s.turns or 0)>ee(s,ac,"turns",1,2)then
bW(s,"PageTurn",1,0,"Its pages turn by themselves",ad)
end
elseif ak=="bag"then
local z,jP=0,false
for _,x in U(pr.list)do
z=z+x.Size.Magnitude
local n=fm(x.Name)
jP=jP or(aC(x)and(_b(n,"hand",1,true)~=nil and not _b(n,"handle",1,true)or _b(n,"finger",1,true)~=nil or _b(n,"arm",1,true)~=nil))
end
if jP then
bW(s,"BagHand",1,.2,"Something reaches out of its bag",ad)
end
s.bag=s.bag or{lo=z,hi=z,last=z,way=0,n=0}
local g=s.bag
local lR=z>g.last+.002 and 1 or(z<g.last-.002 and-1 or 0)
if lR~=0 and lR~=g.way then
g.way,g.n=lR,g.n+1
end
g.lo,g.hi,g.last=_l(g.lo,z),_e(g.hi,z),z
if g.n>=2 and g.hi>g.lo*1.03 then
bW(s,"BreathingBag",1,0,"Its bag is breathing",ad)
end
elseif ak=="snowman"then
local KH=kI(pr,"EyeGlow")
if KH and KH.Transparency<.9 then
bW(s,"PocketSnowman",1,0,"Its snowman's eyes light up",ad)
end
local bx=kI(pr,_0)or d
if bx then
local r=ut.CFrame:VectorToObjectSpace(bx.CFrame.LookVector)
s.sn0=s.sn0 or r
if ad-s.t0>3 and gO(s.sn0,r)>60 then
bW(s,"PocketSnowman",.85,.3,"Its snowman turned round",ad)
end
end
elseif ak=="sandwich"or ak=="cookie"then
local z=0
for _,x in U(pr.list)do
z=z+(aC(x)and x.Size.Magnitude or 0)+(x.Transparency<.5 and#x.Name*0+.01 or 0)
end
z=z+.1*(_s(pr.m:GetAttribute("Stage"))or 0)
if s.food and _k(z-s.food)>.01 then
s.bites,s.ate=0,true
end
s.food=z
local CJ=0
for _,o in U(ac)do
CJ=CJ+((o~=s and o.ate and o.props[ak])and 1 or 0)
end
is(s,"bites",s.bites or 0)
if(s.bites or 0)>ee(s,ac,"bites",4,2)and(CJ>=1 or dm(s,"bites")>=6)then
bW(s,ak=="cookie"and"Gingerbread"or"NoShrink",.9,0,ak=="cookie"and"Its cookie never gets smaller"or"Its sandwich never gets smaller",ad)
end
end
end
if _b(s.pose,"Idle_Watch",1,true)or s.idle=="Watch"then
if not s.props.watch and aa.Ready.Old(s.m,s.t0,3)then
bW(s,"NoWatch",1,1,"Checks the time without a watch",ad)
end
end
local ay={}
for _,o in U(ac)do
if o~=s then
ay[#ay+1]=o.arms
end
end
if#ay>=2 and s.arms>d3(ay)then
bW(s,"ThirdArm",1,.4,"Has an extra arm or hand",ad)
end
if s.props.book then
local w,dU,CI="",0,0
for _,d in U(s.text)do
w=w.._d(d.Text)
end
s.words=#s.text>0 and#(_o(w,"%s",""))or nil
for _,o in U(ac)do
if o~=s and o.words then
dU,CI=dU+(o.words>0 and 1 or 0),CI+(o.words==0 and 1 or 0)
end
end
if s.words==0 and dU>=2 and CI==0 then
bW(s,"Odd",1,2,"Its notebook is empty",ad)
end
end
for _,d in U(s.text)do
local t=fm(d.Text)
if#af.Name>=3 and(_b(t,fm(af.Name),1,true)or(#_d(af.DisplayName)>=3 and _b(t,fm(af.DisplayName),1,true)))then
bW(s,"NameNotebook",1,.2,"Your name is written on it",ad)
end
end
end
local wm={PageTurn={"PageTurn","Its pages turn by themselves"},HeadphoneHorror={"HeadphoneScream","Its headphones play something horrible"}}
local function wJ(s,ac,ad)
s.on={}
for _,d in U(s.snds)do
if d.Parent and d.IsPlaying and(d.Volume or 1)>0 then
s.on[d.Name]=d
end
end
for ah,d in _f(s.on)do
local shared=(D.snd[ah]or 0)>=2
for _,o in U(ac)do
shared=shared or(o~=s and o.on~=nil and o.on[ah]~=nil)
end
if not shared and wm[ah]then
bW(s,wm[ah][1],1,0,wm[ah][2],ad,1)
elseif not shared then
local pr,u=nil,d.Parent
while u and u~=s.m do
pr=(u.Parent==s.m and u:IsA(_Y))and uZ(u.Name)or pr
u=u.Parent
end
local n=fm(ah)
local yS=_b(n,"whisper",1,true)or _b(n,"murmur",1,true)or _b(n,"scream",1,true)or _b(n,"horror",1,true)or _b(n,"sigh",1,true)
local id=(pr=="headphones"and"HeadphoneScream")or((not pr or pr=="phone")and"Whisper")or nil
if id then
bW(s,id,yS and 1.8 or 1,(yS and pr=="headphones")and 0 or((yS or id~="Whisper")and .2 or 2.5),"Makes a sound nobody else makes",ad,(yS and pr=="headphones")and 2 or nil)
end
end
end
end
local function AQ(a,b)
return _e(_k(a.R-b.R),_k(a.G-b.G),_k(a.B-b.B))
end
local function zt(s,ac,ad)
local fH,dT,e3,cd=0,0,0,0
for _,d in U(s.skin)do
fH=fH+((d.Transparency>.1 and d.Transparency<.97)and 1 or 0)
end
s.clear=fH
for _,o in U(ac)do
if o~=s then
if o.f and o.f.skin then
if AQ(o.f.skin,s.f.skin)>.06 then
e3=e3+1
else
dT=dT+1
end
end
cd=cd+((o.clear or 0)>=3 and 1 or 0)
end
end
if fH>=3 and cd==0 and#ac>=3 then
bW(s,"Translucent",1,.6,"You can see through its body",ad)
end
if dT==0 and e3>=3 then
local hx,a=0,nil
for _,o in U(ac)do
if o~=s and o.f and o.f.skin then
a=a or o.f.skin
hx=hx+(AQ(a,o.f.skin)<.06 and 1 or 0)
end
end
if hx>=.7*e3 then
bW(s,"Pale",1,1.5,"Its skin has a different colour",ad)
end
end
end
local Kh=_q({},{__mode="k"})
local function I5(r,ad)
local q=Kh[r]
if not q then
q={at=-99,seen=-99,decs={},n=0}
Kh[r]=q
end
if ad-q.at>1.5 then
q.at,q.decs=ad,{}
for _,d in U(r:GetDescendants())do
if wK(d)=="decal"then
q.decs[#q.decs+1]=d
end
end
end
if ad~=q.seen then
q.seen,q.n=ad,0
for _,d in U(q.decs)do
q.n=q.n+((d.Parent and d.Transparency<.9)and 1 or 0)
end
end
return q
end
local function xl(s,ac,ad,bj)
local a6=bj and bj:FindFirstChild("Reflections")
if not a6 then
return
end
local aN,d9,pd=a6:FindFirstChild(s.m.Name),0,{}
for _,o in U(ac)do
local r=o~=s and a6:FindFirstChild(o.m.Name)
if r then
d9=d9+1
pd[#pd+1]=I5(r,ad).n
end
end
if not aN then
if d9>=3 and d9>=.7*(#ac-1)and ad-s.t0>3 then
bW(s,"NoReflection",1,1.5,"Has no reflection in the window",ad)
end
return
end
local n,e3=0,0
local hd,hr=aN:FindFirstChild(_0),aN:FindFirstChild(_U)
for _,d in U(I5(aN,ad).decs)do
if d.Parent and d.Transparency<.9 then
n=n+1
if hd and wK(d.Parent)=="part"then
e3=_e(e3,gO(d.Parent.CFrame:VectorToWorldSpace(Vector3.FromNormalId(d.Face)),hd.CFrame.LookVector))
end
end
end
if#pd>=2 and n>d3(pd)and(aa.Labels.Glass(s.m)or not(aa.Labels.Hears(s.m,"Whisper")or aa.Body.FaceNew(s.m)))then
bW(s,"ReflectionFace",.9,.6,"Another face shows in its reflection",ad)
elseif e3>150 and s.f.far<150 then
bW(s,"BackFace",1,.5,"Its reflection has a face on the back",ad)
end
if hd and hr and s.p.HumanoidRootPart then
local a,b=hr.CFrame:VectorToObjectSpace(hd.CFrame.LookVector),s.p.HumanoidRootPart.CFrame:VectorToObjectSpace(s.p.Head.CFrame.LookVector)
local ha=_C(math.asin(_B(a.Y,-1,1))-math.asin(_B(b.Y,-1,1)))
local ya,yb=_C(_M(a.X,-a.Z)),_C(_M(b.X,-b.Z))
is(s,"glass",_k(ha))
if _b(s.pose,"Sleep",1,true)and ha>ee(s,ac,"glass",25,12)then
bW(s,"UprightReflection",1,.7,"It sleeps, but its reflection is awake",ad)
end
local to=bj.CFrame.Position-hd.Position
if to.Magnitude>1 and hd.CFrame.LookVector:Dot(to.Unit)>.95 and _k(_k(ya)-_k(yb))>25 then
bW(s,"ReflectionLook",.9,1,"Its reflection looks at you",ad)
end
end
end
local function zf(ac,ad)
local b3,ek={},{}
for _,s in U(ac)do
for _,pr in _f(s.props)do
local y=_s(pr.m:GetAttribute("Year"))
if y then
local Em,cC={},nil
for k,v in _f(pr.m:GetAttributes())do
local yy=_s(_i(k,"^Year(%d%d%d%d)$"))
if yy then
Em[_i(_d(v),"%d+$")or v]=yy
end
end
for _,d in U(pr.list)do
_j(function()
cC=Em[_i(_d(d.TextureID),"%d+$")or""]or cC
end)
end
s.year=cC or y
if cC and cC~=y then
bW(s,"WrongYear",1,.5,_c("Its hat says %d",cC),ad)
end
b3[#b3+1]=s
ek[s.year]=(ek[s.year]or 0)+1
end
end
end
if#b3==0 then
return
end
local d7,n=nil,0
for y,c in _f(ek)do
if c>n then
d7,n=y,c
end
end
local cy=n>=2
if n<2 or n*2<=#b3 then
local ag,bn=nil,0
for y,c in _f(D.year)do
if c>bn then
ag,bn=_s(y),c
end
end
local t=os.date("*t")
d7,cy=bn>=3 and ag or(t.month>=7 and t.year+1 or t.year),bn>=3
end
for _,s in U(b3)do
if s.year~=d7 then
bW(s,"WrongYear",cy and 1 or .85,1,_c("Its hat says %d, not %d",s.year,d7),ad)
end
end
end
local E1={mid=1360.36,half=5.44,y=9.55}
local function wT(s,ac,c,ad)
local h=s.p.HumanoidRootPart
if h and s.pos and not s.moving and(s.calmQ or 0)>=4 and not qP[s.idle]then
local q=h.Position
local ba,up=q.Z-E1.mid,q.Y-E1.y
if _k(_k(ba)-E1.half)<.12 and up>-.06 and up<3 then
if h.CFrame.LookVector.Z*ba>.7*E1.half then
bW(s,"Backwards",1,.4,"Sits the wrong way round",ad)
end
if up>.25 and not aa.darkEvent()then
bW(s,"Hover",1,.5,"Doesn't touch its seat",ad)
end
end
end
if not h or#ac<3 then
return
end
if s.pos and c.dx and not s.moving then
local d=h.Position-s.pos-_x(c.dx,0,c.dz)
local hq=_x(d.X,0,d.Z).Magnitude
if hq>(qP[s.idle]and 2.6 or 1.15)then
if c.moved>=3 then
s.pos=nil
else
bW(s,"Teleport",c.moved==1 and 1 or .6,.5,"It is sitting somewhere else now",ad)
end
end
end
if qP[s.idle]or not c.y then
return
end
local up,ay=h.Position.Y-c.y,#c.seated-1
local jO=c.same>=_e(2,.6*ay)
if jO then
is(s,"high",up)
end
local hv=aa.darkEvent()
if hv and up>.8 then
bW(s,"StandDark",1,.3,"Stood up in the dark",ad)
elseif jO and up<3 and up>(ay>=4 and .28 or ee(s,ac,"high",.28,.12))then
bW(s,"Hover",up>.4 and 1 or .8,.7,"Doesn't touch its seat",ad)
end
if s.facing and s.facing<-.7 and c.good>=_e(2,.7*ay)then
bW(s,"Backwards",ay>=4 and 1 or .9,ay>=4 and .7 or 1.2,"Sits the wrong way round",ad)
end
end
local function zI(ac,c)
c.seated,c.same,c.good,c.moved={},0,0,0
local dx,dz,ys={},{},{}
for _,s in U(ac)do
local h=s.p.HumanoidRootPart
if h then
local q=h.Position
s.moving=s.lastQ~=nil and((q-s.lastQ)*_x(1,0,1)).Magnitude>.5
s.lastQ=q
s.calmQ=s.moving and 0 or(s.calmQ or 0)+1
if not s.pos and s.calmQ>=4 then
s.pos=q
end
if s.pos then
dx[#dx+1],dz[#dz+1]=q.X-s.pos.X,q.Z-s.pos.Z
end
if not qP[s.idle]then
c.seated[#c.seated+1]=s
ys[#ys+1]=q.Y
end
end
end
c.dx,c.dz=#dx>=3 and d3(dx)or nil,#dz>=3 and d3(dz)or nil
if c.dx then
for _,s in U(ac)do
local h=s.p.HumanoidRootPart
if h and s.pos and _x(h.Position.X-s.pos.X-c.dx,0,h.Position.Z-s.pos.Z-c.dz).Magnitude>1.15 then
c.moved=c.moved+1
end
end
end
c.y=#ys>=3 and d3(ys)or nil
local hZ,xa=xJ,0
for _,s in U(c.seated)do
local h=s.p.HumanoidRootPart
hZ=hZ+h.Position/#c.seated
c.same=c.same+(c.y and _k(h.Position.Y-c.y)<.12 and 1 or 0)
xa=xa+(_k(h.CFrame.LookVector.X)>.7 and 1 or-1)
end
for _,s in U(c.seated)do
local h=s.p.HumanoidRootPart
local cv,l=hZ-h.Position,h.CFrame.LookVector
local a,v=xa>0 and cv.X or cv.Z,xa>0 and l.X or l.Z
s.facing=_k(a)>1.2 and v*(a>0 and 1 or-1)or nil
c.good=c.good+((s.facing or 0)>.7 and 1 or 0)
end
end
local function Db(s,ac,c,ad)
local ay=0
for _,o in U(ac)do
ay=ay+((o~=s and o.f and o.f.puff)and 1 or 0)
end
if aa.event~="ColdSnap"and s.f.puff and ay==0 and#ac>=3 then
bW(s,"ColdBreath",.9,.6,"You can see its breath in a warm wagon",ad)
end
local aN=0
for d in _f(c.frost)do
if d.Parent and aC(d)then
local ag,bd=nil,2.6
for _,o in U(ac)do
for _,n in U({"LeftHand","RightHand"})do
local q=o.p[n]and(o.p[n].Position-d.Position).Magnitude
if q and q<bd then
ag,bd=o,q
end
end
end
aN=aN+(ag==s and 1 or 0)
end
end
if aN>=2 and aa.event~="ColdSnap"then
bW(s,"FrostTouch",1,1,"Frost grows from its hand",ad)
end
local jU=s.extra>0
for _,g in U(c.ghosts)do
local t=g.Parent and g:FindFirstChild(_W)
jU=jU or(t and s.p.UpperTorso and(t.Position-s.p.UpperTorso.Position).Magnitude<3 and aC(t))or false
end
if jU then
bW(s,"SoulLeak",1,.3,"Something leans out of its body",ad)
end
end
local function CD(s,ac,ad,bj,cw)
local hd,bF=s.p.Head,s.p.HumanoidRootPart
if not(bj and hd and bF)then
return
end
local cD,aM=0,0
for _,o in U(ac)do
if o~=s then
cD,aM=cD+((o.snaps+o.elsew>=1)and 1 or 0),_e(aM,o.snaps)
end
end
if s.snaps>=2 and s.snaps>2*s.elsew and s.snaps>aM+(cD>=2 and 1 or 0)then
bW(s,"HeadFollow",.9,0,"Its head keeps snapping towards you",ad)
elseif s.ev.HeadFollow and cD>=2 and s.snaps<=aM+1 then
s.ev.HeadFollow=nil
end
if aa.Copy.on[s.m]then
bW(s,"Mirror",.95,.8,"Its head copies yours",ad)
end
local l=bj.CFrame.LookVector
local h=s.yaws
if not cw or _k(l.Y)>.8 then
s.yaws={}
else
h[#h+1]={_C(_M(l.X,l.Z)),s.f.yaw}
if#h>40 then
_u(h,1)
end
if#h>=28 and s.turn then
local xx,yy,ag=0,0,0
local dx,dy={},{}
for i=2,#h do
dx[i],dy[i]=((h[i][1]-h[i-1][1]+180)%360)-180,((h[i][2]-h[i-1][2]+180)%360)-180
xx,yy=xx+dx[i]^2,yy+dy[i]^2
end
for q8=0,3 do
local xy=0
for i=2+q8,#h do
xy=xy+dx[i-q8]*dy[i]
end
local r=_k(xy)/_Q(_e(xx*yy,1))
if r>.5 then
local FR,hZ=0,2+q8
for i=2+q8,#h do
local w=_k(dx[i-q8]*dy[i])
if w>FR then
FR,hZ=w,i
end
end
local a,b,c=0,0,0
for i=2+q8,#h do
if _k(i-hZ)>2 then
a,b,c=a+dx[i-q8]^2,b+dy[i]^2,c+dx[i-q8]*dy[i]
end
end
r=(a>60 and b>25 and c*xy>0)and _l(r,_k(c)/_Q(a*b)+.1)or _l(r,.5)
end
ag=_e(ag,r)
end
local ji,lR=0,0
for i=2,#h do
local w=dx[i]>1.5 and 1 or(dx[i]<-1.5 and-1 or lR)
ji,lR=ji+((w~=lR and lR~=0)and 1 or 0),w
end
s.copy=(ji>=1 and xx>100 and yy>30)and _e(ag,.98*(s.copy or 0))or .98*(s.copy or 0)
if ag>.88 and ji>=2 and xx>150 and yy>60 and(aa.Copy.turns<4 or aa.Copy.on[s.m])then
bW(s,"Mirror",.95,.8,"Its head copies yours",ad)
end
end
end
local v,on=bj:WorldToViewportPoint(hd.Position)
on=on and v.Z>0
local iH={bF.CFrame:VectorToObjectSpace(hd.CFrame.LookVector)*.7}
for _,n in U({_0,"LeftHand","RightHand"})do
iH[#iH+1]=s.p[n]and bF.CFrame:PointToObjectSpace(s.p[n].Position)or xJ
end
if not on then
s.away=s.away or ad
s.back=nil
if not cw then
s.busyAway=true
end
return
end
if s.away then
if ad-s.away>.8 and(s.watched or 0)>4 and not s.busyAway then
s.back=ad
end
s.away,s.busyAway,s.outN=nil,nil,0
end
s.box=s.box or{}
local aw=0
for i,q in U(iH)do
local b=s.box[i]
if b then
aw=_e(aw,b[1].X-q.X,q.X-b[2].X,b[1].Y-q.Y,q.Y-b[2].Y,b[1].Z-q.Z,q.Z-b[2].Z)
end
end
if s.back then
s.outN=(s.outN or 0)+(aw>.35 and 1 or 0)
if not cw then
s.back=nil
elseif ad-s.back>1.2 then
if s.outN>=6 then
s.sneak=(s.sneak or 0)+1
end
s.back=nil
else
return
end
end
if cw then
s.watched=(s.watched or 0)+.12
for i,q in U(iH)do
local b=s.box[i]
s.box[i]=b and{_x(_l(b[1].X,q.X),_l(b[1].Y,q.Y),_l(b[1].Z,q.Z)),_x(_e(b[2].X,q.X),_e(b[2].Y,q.Y),_e(b[2].Z,q.Z))}or{q,q}
end
end
if(s.sneak or 0)>=2 then
bW(s,"Watcher",1.7,0,"It only moves while you look away",ad)
end
end
local function De(s,ad)
local ag,bw=nil,0
for _,tr in U(s.an and s.an:GetPlayingAnimationTracks()or{})do
local n=tr.Animation and aa.ACT and aa.ACT[tr.Animation.AnimationId]
local w=tr.WeightCurrent or 1
local id=n and Az[n]
if id and w>.2 then
bW(s,id,1,0,"Plays the game's own move for this",ad,1)
elseif n=="Stand"and w>.2 and aa.darkEvent()then
bW(s,"StandDark",1,0,"Stands up in the dark",ad)
end
if w>bw and not n then
ag,bw=tr,w
end
end
if ag~=s.tr then
s.tr,s.tp=ag,nil
end
s.trId=ag and ag.Animation and ag.Animation.AnimationId or s.trId
if s.m:GetAttribute("ReflectLook")then
bW(s,"ReflectionLook",1,0,"Its reflection looks at you",ad,1)
end
if s.m:GetAttribute("SipForever")then
bW(s,"EndlessSip",1,0,"Its sip never ends",ad,1)
end
if s.m:GetAttribute("FollowerUp")and aa.Rules.Ambush()then
bW(s,"Ev_Follower",1,0,"It is about to lunge",ad)
end
if s.skips and s.skips>=2 then
bW(s,"Stutter",.95,0,"It skips like a glitch",ad)
end
end
local function Ae(s,ac,ad,hv)
local i8=0
for _,d in U(hv and s.lights or{})do
if E2[d]=="light"and d.Parent and d.Enabled and d.Brightness>0 then
i8=_e(i8,s.p.Head and d:IsDescendantOf(s.p.Head)and 2 or 1)
end
end
for _,d in U(hv and s.solid or{})do
if d.Material==Enum.Material.Neon and d.Parent and aC(d)and not d:FindFirstAncestorWhichIsA("Accessory")then
local n=fm(d.Name)
local hF=_b(n,"eye",1,true)or(s.p.Head and d:IsDescendantOf(s.p.Head))
local bq=d.Parent==s.m or(d.Parent and d.Parent.Parent==s.m and not d.Parent:GetAttribute("Prop"))
i8=_e(i8,(hF and bq)and 2 or(bq and 1 or 0))
end
end
s.glow=i8
if hv then
local n=0
for _,o in U(ac)do
n=n+((o~=s and(o.glow or 0)>0)and 1 or 0)
end
if i8>0 and n==0 and#ac>=3 then
bW(s,i8==2 and"GlowEyes"or"DarkVisible",1,.3,i8==2 and"Its eyes glow in the dark"or"It is lit up in the dark",ad)
end
s.dark=s.dark or{pose=s.lit,t=ad}
elseif s.dark then
if s.dark.pose and s.lit and s.trId~=s.dark.pose and ad-s.dark.t>1 then
bW(s,"DarkPose",.95,.3,"It changed its pose in the dark",ad)
end
if s.ev.DarkPose or ad-s.dark.t>40 then
s.dark=nil
end
else
s.lit=s.trId
end
end
local function na(ac,o1,zY,jH,rR)
if#ac<4 then
return nil
end
local v={}
for i,s in U(ac)do
v[i]={o1(s),s}
end
_t(v,function(a,b)
return a[1]>b[1]
end)
local hZ=v[_N(#v/2)][1]
if zY then
return(v[1][1]>=rR and v[1][1]>=hZ*jH and v[2][1]<=v[1][1]*.5)and v[1][2]or nil
end
return(hZ>=rR and v[#v][1]<=hZ*jH and v[#v-1][1]>=hZ*.5)and v[#v][2]or nil
end
local function ju(ac,o1)
local ek,fN={},{}
for _,s in U(ac)do
local k=o1(s)
if k==nil then
return nil
end
ek[k],fN[k]=(ek[k]or 0)+1,s
end
for k,n in _f(ek)do
if n==1 then
for _,m in _f(ek)do
if m==#ac-1 and#ac>=4 then
return fN[k],k
end
end
end
end
end
local function xu(ev,ac,ad,bJ)
local function b6(s,id,w,ax)
if s then
bW(s,id,w,.6,ax,ad)
end
end
local function iU(s)
return s.en/_e(s.enT,.5)
end
if ev=="ColdSnap"then
local s,zC=ju(ac,function(o)return o.f.puff end)
if zC==false then
b6(s,"Ev_ColdSnap",1,"No breath in the cold")
end
elseif ev=="Candlelight"then
b6(ju(ac,function(o)
for _,d in U(o.lights or{})do
if d.Parent and d.Enabled then
return d.Color.G<.42*d.Color.R
end
end
return false
end),"Ev_Candlelight",1,"Its flame burns red")
elseif ev=="SixSeven"then
if bJ>2.5 then
b6(ju(ac,function(o)
local h=o.hs
return(h and h.n>=8)and(h.v/h.n>.4 and 1 or(h.v/h.n<-.4 and-1 or 0))or nil
end),"Ev_SixSeven",1,"Its hands don't do the 67 like everyone else")
b6(na(ac,iU,false,.2,.3),"Ev_SixSeven",.85,"Barely does the 67")
end
elseif bJ<2 then
return
elseif ev=="Birthday"then
b6(na(ac,iU,false,.25,.3),"Ev_Birthday",.9,"Isn't clapping")
elseif ev=="Frozen"or ev=="Mannequins"then
b6(na(ac,iU,true,4,.05),ev=="Frozen"and"Ev_Frozen"or"Ev_Mannequins",.9,"It still moves")
elseif ev=="NightShift"then
b6(na(ac,function(o)return o.yr and o.yr[2]-o.yr[1]or 0 end,true,3,12),"Ev_NightShift",.95,"Its head moves while everyone sleeps")
b6(na(ac,iU,true,3,.15),"Ev_NightShift",.9,"Moves while everyone sleeps")
b6(ju(ac,function(o)return o.f.face end),"Ev_NightShift",.9,"Its face is awake")
elseif ev=="Clones"or ev=="Doppelganger"then
b6(ju(ac,function(o)
local t={}
for _,d in U(o.m:GetChildren())do
if d:IsA(_T)and eL[d.Name]then
t[#t+1]=_c("%s%d%d%d",d.Name,_p(d.Color.R*12),_p(d.Color.G*12),_p(d.Color.B*12))
elseif d:IsA("Accessory")or d:IsA("Shirt")or d:IsA("Pants")then
t[#t+1]=d.ClassName..(d:IsA("Accessory")and d.Name or"")
end
end
t[#t+1]=o.f.face
_t(t)
return _h(t,"|")
end),ev=="Clones"and"Ev_Clones"or"Ev_Doppelganger",.95,ev=="Clones"and"One detail differs from the others"or"Looks different from everyone")
if ev=="Clones"then
b6(na(ac,function(o)return o.yr and o.yr[2]-o.yr[1]or 0 end,true,3,20),"Ev_Clones",.9,"Looks around while the other clones don't")
b6(na(ac,iU,true,3,.3),"Ev_Clones",.85,"Moves while the other clones don't")
end
elseif ev=="Ticket"or ev=="TicketCheck"then
local s,fR=ju(ac,function(o)return o.props.ticket~=nil end)
if fR==false then
b6(s,"Ev_Ticket",1.7,"Has no ticket")
end
end
end
function I.Trust(id,cP)
if _r(id,1,2)=="L:"then
local q=D.r[_r(id,3)]or{0,0}
return q[1]>=2 and(q[1]+.4)/(q[1]+q[2]+1.6)or .35,q[1]>=5 and q[2]==0
end
if id=="Odd"then
return .38
end
local e,a=D.k[id.."|"..cP],D.k[id.."|*"]or{0,0}
if e and e[2]>=2 and e[2]>e[1]then
return 0
end
if D.new[id]then
return a[1]>=2 and(a[1]+.4)/(a[1]+a[2]+1.6)or(a[2]>a[1]+1 and 0 or .35),a[1]>=5 and a[2]==0
end
local r,w=Df[id]and .6 or 2,Df[id]and 1.4 or 1
return(a[1]+r)/(a[1]+a[2]+r+w),a[1]>=3 and a[2]==0
end
local M6={0,0}
local function ca(ac,ad)
local ek,f4={},{}
for _,s in U(ac)do
for id,e in _f(s.ev)do
ek[id]=(ek[id]or 0)+1
local q=f4[id]or{0,0}
f4[id]=e.w>q[1]and{e.w,q[1]}or{q[1],_e(q[2],e.w)}
end
end
local aQ={}
for _,s in U(ac)do
local fS={}
for id in _f(s.ev)do
for _,x in U(Do[id]or{})do
fS[x]=true
end
local l,n=_r(id,1,2)=="L:",D.new[id]~=nil
if id~="Odd"and I.Trust(id,s.pose)>=.3 then
fS.Odd=true
if not l and not n then
for x in _f(s.ev)do
fS[x]=fS[x]or(x~=id and(_r(x,1,2)=="L:"or D.new[x]~=nil))
end
end
end
end
local ag,bc,cy,fQ=nil,0,false,0
for id,e in _f(s.ev)do
if(ek[id]==1 or(id=="Teleport"and ek[id]==2)or(e.w==f4[id][1]and f4[id][1]>=1.5*f4[id][2]))and not fS[id]then
local t,mP=I.Trust(id,s.pose)
if e.hard and t>0 then
local a=D.k[id.."|*"]or M6
if a[2]==0 then
t,mP=_e(t,.8),mP or(e.hard==1 and a[1]>=1)
end
end
local c=t*e.w*((ad-e.t>45)and .8 or 1)
if c>bc or(c==bc and ag and id<ag)then
fQ=fQ+bc
ag,bc,cy=id,c,mP
else
fQ=fQ+c
end
end
end
s.view=nil
if ag then
aQ[#aQ+1]={s=s,id=ag,c=_l(bc+.1*_l(fQ,1),.99),sure=cy}
end
end
_t(aQ,function(a,b)
return a.c==b.c and a.s.m.Name<b.s.m.Name or a.c>b.c
end)
local k6,kS=0,0
for _,r in U(aQ)do
local t=(r.c>=.5 and k6==0)and((r.sure and r.c>=.75)and 3 or 2)or(r.c>=.2 and kS<2 and 1 or 0)
k6,kS=k6+(t>=2 and 1 or 0),kS+(t==1 and 1 or 0)
if t>0 then
r.s.view={tier=t,p=r.c,id=r.id,why=r.s.ev[r.id].text..(r.id=="Odd"and" (unknown)"or(D.new[r.id]and not D.new[r.id].keys and" (maybe "..eY[r.id]..")")or(" ("..(eY[r.id]or r.id)..")"))}
end
end
end
function I.View(m)
local s=bf[m]
return I.On and s and s.view or nil
end
local Mc={{1,2,12},{2,3,12},{4,2,20},{5,2,20},{6,4,24},{7,5,24}}
local L2={}
local wa={_0,_W,"LowerTorso","LeftUpperArm","RightUpperArm","LeftLowerArm","RightLowerArm"}
local function uX(s,ad,dt,bj,cv)
local p=s.p
if not p or not p.UpperTorso then
return
end
local gN=gW(s.m)
if gN then
s.gest=ad
end
local cw=not gN and ad-(s.gest or-99)>1 and ad-s.t0>2
local tr=s.tr
if tr then
local tp,hb,sp=tr.TimePosition or 0,tr.Length or 0,tr.Speed or 1
if s.tp and hb>.5 then
if tp<s.tp-hb*.5 then
s.bites=(s.bites or 0)+1
end
local Eh=_k(tp-s.tp-sp*dt)
Eh=_l(Eh,_k(Eh-hb))
if not cv and Eh>.3 and ad-(s.skipAt or-99)>.4 and ad-s.t0>3 then
s.skipAt=ad
s.sk[#s.sk+1]=ad
end
end
s.tp=tp
end
local cV,C,m9=0,L2,0
for i=1,#wa do
local d=p[wa[i]]
C[i]=d and d.CFrame
end
for i,j in U(Mc)do
local a,c=C[j[2]],C[j[1]]
if a and c then
local l,u=a:VectorToObjectSpace(c.LookVector),a:VectorToObjectSpace(c.UpVector)
local k=s.jk[i]
if k then
local d1,d2=l-k.l,u-k.u
local s8=_C(_Q(_e(d1:Dot(d1),d2:Dot(d2))))
cV=cV+s8
m9=m9+((s8/dt>32 and s8>.9)and 1 or 0)
if cw and not cv then
if k.hit and ad-k.hit.t<.6 then
if k.hit.d1:Dot(d1)+k.hit.d2:Dot(d2)<-.3*k.hit.sq and s8>=j[3]*.6 then
s.tw[#s.tw+1]=ad
k.hit=nil
end
elseif s8>=j[3]and s8/dt>170 then
k.hit={t=ad,d1=d1,d2=d2,sq=d1:Dot(d1)+d2:Dot(d2)}
else
k.hit=nil
end
else
k.hit=nil
end
k.l,k.u=l,u
else
s.jk[i]={l=l,u=u}
end
end
end
s.many=m9>=4 and(s.many or 0)+dt or 0
if s.many>.15 then
s.soft=ad
end
s.en,s.enT=s.en+cV,s.enT+dt
local ut,hd=p.UpperTorso,p.Head
if aa.event=="SixSeven"and p.LeftHand and p.RightHand then
local a,b=ut.CFrame:PointToObjectSpace(p.LeftHand.Position).Y,ut.CFrame:PointToObjectSpace(p.RightHand.Position).Y
local h=s.hs or{n=0,v=0,a=a,b=b}
s.hs=h
local x,y=a-h.a,b-h.b
if _k(x)>.02 and _k(y)>.02 then
h.n,h.v=h.n+1,h.v+(x*y>0 and 1 or-1)
end
h.a,h.b=a,b
end
if hd and not cv then
local l,u,hc=s.jk[1].l,s.jk[1].u,C[1]
if cw and u.Y>.5 and _k(_C(_M(-l.X,-l.Z)))>108 then
s.farAt=s.farAt or ad
s.quick=ad-s.farAt>=.2 and ad or s.quick
else
s.farAt=nil
end
local to=bj and s.eye-hc.Position
if to and cw and to.Magnitude>1 and to.Magnitude<60 then
local w=hc.LookVector
local on=w:Dot(to.Unit)>.93
local q=s.lw or{w=w,t=ad}
if ad-q.t>.3 then
local xd=gO(q.w,w)
if xd>28 and ad-(s.snapAt or-99)>1 then
s.snapAt=ad
if on and not s.on2 then
s.snaps=s.snaps+1
elseif not on and not s.on2 then
s.elsew=s.elsew+1
end
end
s.on2=on
q={w=w,t=ad}
end
s.lw=q
end
end
end
local function shared(ac,ad)
local n={}
for _,s in U(ac)do
for _,k in U({"tw","sk"})do
local c=0
for i=#s[k],1,-1 do
local t=s[k][i]
if ad-t>40 then
_u(s[k],i)
else
local Gd=false
for _,o in U(ac)do
for _,u in U(o~=s and o[k]or{})do
Gd=Gd or _k(u-t)<.25
end
end
local cY=i==1 or t-s[k][i-1]>.3
c=c+((not Gd and cY)and 1 or 0)
end
end
n[s]=n[s]or{}
n[s][k]=c
end
end
for _,s in U(ac)do
local tw,sk=n[s].tw,n[s].sk
is(s,"jerks",tw)
is(s,"skips",sk)
s.skips=sk>ee(s,ac,"skips",1,1)and sk or 0
if tw>ee(s,ac,"jerks",1,1)then
bW(s,"Twitch",.95,0,"It twitches",ad)
end
end
end
local function CS(a6)
local c=I.cars[a6]
if not c then
c={frost=_q({},{__mode="k"}),cons={},ghosts={}}
I.cars[a6]=c
local cA=a6.Parent
local function nX(d)
if d:IsA(_T)and _b(fm(d.Name),"frost",1,true)then
c.frost[d]=true
end
end
for _,d in U(cA and cA:GetDescendants()or{})do
nX(d)
end
if cA then
c.cons[1]=cA.DescendantAdded:Connect(function(d)
_j(nX,d)
end)
end
end
return c
end
local function Ez(s,ac,b,ad,cw)
local f=s.f
s.cur={}
if cw then
local ut,lt,k=s.p.UpperTorso,s.p.LowerTorso,b.size and f.size and f.size/b.size or 1
fG(s,"yaw",f.upY>.3 and _k(f.yaw)or 0)
fG(s,"up",f.pitch)
fG(s,"down",-f.pitch)
local ba=ut.CFrame:VectorToObjectSpace(s.p.Head.CFrame.RightVector)
fG(s,"roll",_k(_C(math.asin(_B(ba.Y,-1,1)))))
if b.c0 and f.c0 then
local cv=(ut.CFrame:PointToObjectSpace((s.p.Head.CFrame*CFrame.new(b.c1*k)).Position)-b.c0*k)/k
fG(s,"lift",cv.Y)
fG(s,"jut",_x(cv.X,0,cv.Z).Magnitude)
end
if b.hh then
fG(s,"tall",f.hh/b.hh/k)
fG(s,"wide",f.hw/b.hw/k)
end
for _,q in U({"arm","leg"})do
if f[q].Left and f[q].Right then
fG(s,q,_k(f[q].Left-f[q].Right)/f.size)
end
end
for _,q in U({"elbow","shoulder","knee","feet"})do
if s.held[q]then
fG(s,q,s.held[q])
end
end
for _,q in U({{"arm","reach"},{"leg","stride"}})do
local v=f[q[1]]
if b[q[1]]and v.Left and v.Right then
fG(s,q[2],_e(v.Left,v.Right)/f.size/b[q[1]]-1)
end
end
s.jv=s.jv or{}
for n,q in _f(H2)do
local c,a=s.p[n],s.p[q[1]]
if c and a then
local l,u,v=a.CFrame:VectorToObjectSpace(c.CFrame.LookVector),a.CFrame:VectorToObjectSpace(c.CFrame.UpVector),s.jv[n]
if not v then
v={xJ,xJ}
s.jv[n]=v
end
v[1],v[2]=v[1]+l,v[2]+u
local r=D.j[s.idle.."|"..s.pose.."|"..n]
if r and r[1]>=3 then
local w=_e(gO(l,_x(r[2],r[3],r[4])),gO(u,_x(r[5],r[6],r[7])))
fG(s,q[2],_e(w,s.cur[q[2]]or 0))
end
end
end
local bF=s.p.HumanoidRootPart
if bF and lt then
local l=bF.CFrame:VectorToObjectSpace(ut.CFrame.UpVector)
fG(s,"lean",_C(math.acos(_B(l.Y,-1,1))))
local c=I.cars[s.car]
if c and c.y and not qP[s.idle]then
fG(s,"seat",bF.Position.Y-c.y)
end
end
for ak,pr in _f(s.props)do
local d=pr.main
local fy=d and s.p.RightHand and s.p.LeftHand and((s.p.RightHand.Position-d.Position).Magnitude<(s.p.LeftHand.Position-d.Position).Magnitude and s.p.RightHand or s.p.LeftHand)
if fy and ak~="hat"and ak~="headphones"and ak~="sandwich"and ak~="cookie"then
local gU,z=fy.CFrame:ToObjectSpace(d.CFrame),d.Size.Magnitude
local o=s.first and s.first[d]
if not o then
s.first=s.first or{}
s.first[d]={fy,gU,z}
elseif o[1]==fy then
fG(s,"item",(gU.Position-o[2].Position).Magnitude)
fG(s,"itemturn",_e(gO(gU.LookVector,o[2].LookVector),gO(gU.UpVector,o[2].UpVector)))
fG(s,"itemsize",_k(z/_e(o[3],.01)-1))
end
end
end
end
local f4=0
for _,h in _f(s.beats)do
local c=0
for _,t in U(h)do
c=c+((ad-t<3)and 1 or 0)
end
f4=_e(f4,c)
end
fG(s,"often",f4)
if s.props.sandwich or s.props.cookie then
fG(s,"uneaten",s.bites or 0)
end
if not aa.Ready.Old(s.m,s.t0,2)then
return
end
local st,vY=wI(s,ac,true),nil
local ha=s.f.pitch or 0
if not s.rest or _k(ha-s.rest[1])>4 then
s.rest={ha,ad}
end
if(st.up and st.up>=1)or(st.down and st.down>=1)then
s.far0=s.far0 or ad
if ad-s.rest[2]<.9 and ad-s.far0<2.2 and ha<70 and ha>-80 then
st.up,st.down=nil,nil
end
else
s.far0=nil
end
s.st=st
if st.yaw then
s.yawAt=s.yawAt or ad
if ad-s.yawAt<1.8 and(s.snaps or 0)==0 and _k(s.f.yaw or 0)<75 and(s.copy or 0)<=.55 and aa.Copy.Fit(s.m)<.6 and not aa.Head.Fast(s.m,s.yawAt)then
st.yaw=nil
end
else
s.yawAt=nil
end
if st.yaw then
local q=s.oy or{n=0,on=0,hid=s.away~=nil,lo=_A,hi=-_A}
s.oy=q
q.lo,q.hi=_l(q.lo,s.f.yaw or 0),_e(q.hi,s.f.yaw or 0)
local hd=s.p.Head
q.n,q.on=q.n+1,q.on+((s.eye and hd.CFrame.LookVector:Dot((s.eye-hd.Position).Unit)>.9)and 1 or 0)
elseif cw and(s.cur.yaw or 0)<20 and s.away==nil and s.oy and s.oy.hid==false then
s.oy=nil
end
for k,v in _f(st)do
local n=DK[k]and tz(s.pose,Av[k])[1]or 0
local id=(n>=6 or(k=="often"and D.seen>=40)or(n>=2 and v>=2.5 and k~="uneaten"and k~="often"))and FV(s,k)
if id and v>=1 then
local w=M1[k]
w=_z(w)==_V and w[id]or w or("Its "..um[k].." the others")
local q=D.r[k]
local aR=DK[k][1]=="arm"or DK[k][1]=="leg"
local iM=v>=1.6 or(not aR and q and q[1]>=2 and q[1]>4*q[2])
bW(s,id,_e(iM and .85 or .55,(iM and .56 or .35)/_e(I.Trust(id,s.pose),.3)),(k=="uneaten"or k=="yaw")and 0 or(id=="PenSpin"and 4)or(aR and(DK[k][1]=="arm"and LV[s.idle]and 3.2 or 1.2)or .5),w,ad)
end
end
for k,v in _f(st)do
local q=D.r[k]
local Gc=DK[k]and DK[k][1]or"any"
local hQ=um[k]and("Its "..um[k].." the others")or("Only it has: ".._o(k,"^tok:",""))
if q and q[1]>=1 and q[1]>4*q[2]then
local nm,bn=nil,0
for w,c in _f(D.rn[k]or{})do
if c>bn then
nm,bn=w,c
end
end
if _b(k,"BoneCrack",1,true)or _b(k,"NearEq",1,true)then
nm=nil
end
eY["L:"..k]=nm or"seen on anomalies in your games"
bW(s,"L:"..k,1,.4,hQ,ad)
end
for id,e in _f(D.new)do
local b6=not DK[k]and _b(fm(k),fm(e.key or"?"),1,true)
if(e.keys and e.keys[k])or(not e.keys and b6)or(not e.keys and e.zones and(e.zones[Gc]or(e.zones.sound and _b(k,"tok:sound",1,true))or(e.zones.prop and _b(k,"tok:object",1,true))))then
bW(s,id,(b6 or e.keys)and 1.2 or 1,.8,hQ,ad)
end
end
if DK[k]and v>=2 and(not vY or v>vY[1])then
vY={v,k=="g:seat"and"Sits at a different height"or hQ,k}
end
end
if vY then
bW(s,vY[3]=="g:seat"and"Hover"or"Odd",1,2,vY[2],ad)
end
end
local Md={["object AfterglowShell"]={"DarkVisible","See-through copies of its body"},["picture BackFace"]={"BackFace","A face on the back of its head"},["picture BackFace#"]={"BackFace","A face on the back of its head"},["attribute CupFlip"]={"UpsideCoffee","Its cup is upside down"}}
local function mq(s,ac,ad)
for _,q in U(aa.Labels.Of(s.m))do
bW(s,q.id,1,0,q.text,ad)
end
local hd,lh,rh=s.p.Head,s.p.LeftHand,s.p.RightHand
if hd and lh and rh then
s.col=s.col or{hd.Color,lh.Color,rh.Color}
s.tinted=_l(AQ(s.col[1],hd.Color),_e(AQ(s.col[2],lh.Color),AQ(s.col[3],rh.Color)))
local ay=0
for _,o in U(ac)do
ay=_e(ay,o~=s and o.tinted or 0)
end
if s.tinted>.06 and ay<.03 then
bW(s,"Pale",1,.5,"Its skin changed colour",ad)
end
end
for oL,q in _f(Md)do
if s.tok[oL]then
bW(s,q[1],1,0,q[2],ad,1)
end
end
for _,d in U(s.snds)do
if d.Name=="BoneCrack"and d.Parent and d.IsPlaying then
bW(s,"Bones",1,0,"Its bones crack",ad)
elseif d.Parent and d.Parent.Name==_0 and d.IsPlaying and(D.snd[d.Name]or 0)==0 and not _b(fm(d.Name),"cough",1,true)and not _b(fm(d.Name),"sneeze",1,true)and not _b(fm(d.Name),"yawn",1,true)then
if(I.names[d.Name]or 1)==1 then
bW(s,"HeadSound",1,0,"A sound comes from its head",ad)
end
end
end
for _,n in U({_0,_W})do
for _,d in U(s.p[n]and s.p[n]:GetChildren()or{})do
if d:IsA(_2)and d.Enabled and not s.f.puff and aa.event=="Off"then
local eX=true
for _,o in U(ac)do
eX=eX and(o==s or not(o.p[n]and o.p[n]:FindFirstChild(d.Name)))
end
if eX then
bW(s,"Puff",1,1,"Something comes off its body",ad)
end
end
end
end
local id=s.tr and s.tr.Animation and _i(_d(s.tr.Animation.AnimationId),"%d%d%d%d+")
local nm=id and aa.Signals.AnimName and aa.Signals.AnimName(id)
local bq=_d(s.m:GetAttribute("IdleAnim"))
if nm and _r(nm,1,5)=="Idle_"and nm~="Idle_Still"and _r(bq,1,5)=="Idle_"and nm~=bq and ad-s.t0>3 then
bW(s,"OtherPose",1,1,"Moves like someone in another pose (".._r(nm,6)..")",ad)
end
end
local MG={"sandwich","ginger","cookie","bubble","steam","crumb","bite","food","hat"}
local uf={"scribble","ink","line","text","writing","word","margin"}
local function fR(n,ac)
n=fm(n)
for _,w in U(ac)do
if _b(n,w,1,true)then
return true
end
end
return false
end
local function kr(n)
return(_o(_d(n),"%d+","#"))
end
local function uN(d)
if d:IsA(_T)or d:IsA("Decal")then
return d.Transparency<.95
elseif d:IsA("TextLabel")then
return d.Visible and d.Text~=""
elseif d:IsA("ImageLabel")then
return d.Visible and d.ImageTransparency<.95
end
return false
end
local function zJ(s,ad)
local q=s.pc
if not q then
q={t0=ad,at=-99,props={},obj={},live={}}
s.pc=q
end
if ad-q.at<.8 then
return q
end
q.at=ad
local dH,hC={},{}
for _,c in U(s.m:GetChildren())do
if c:IsA(_T)and not eL[c.Name]and not m6(c)and uN(c)then
dH[kr(c.Name)]=true
elseif(c:IsA(_Y)or c:IsA("Tool"))and not m6(c)and not fR(c.Name,MG)then
local au=kr(c.Name)
local fO=hC[au]or{}
hC[au]=fO
for _,d in U(c:GetDescendants())do
if uN(d)and not fR(d.Name,MG)and not m6(d)then
fO[kr(d.Name)]=true
if d:IsA(_T)then
dH[kr(d.Name)]=true
end
end
end
end
end
q.live=dH
for n in _f(dH)do
q.obj[n]=q.obj[n]or ad
end
for au in _f(q.props)do
if not hC[au]then
q.props[au]=nil
end
end
for au,fO in _f(hC)do
local r=q.props[au]
if not r then
r={t0=ad,first={},last={},gone={}}
q.props[au]=r
end
r.cur=fO
for k in _f(fO)do
r.first[k],r.last[k]=r.first[k]or ad-r.t0,ad
end
for k,t in _f(r.last)do
if not fO[k]and ad-t>3 then
r.gone[k]=true
end
end
end
return q
end
local function wU(s,ac,ad,cw)
local q=zJ(s,ad)
if not cw then
return
end
for au,r in _f(q.props)do
local n,ie=D.pc.n[au]or 0,ad-r.t0
if n>=8 and(ie>5 or(ie>.8 and aa.Ready.at[s.m]))then
local vr,k0=0,nil
for k,c in _f(D.pc.c[au]or{})do
local dU=au.."/"..k
if c==n and not r.cur[k]and(r.first[k]and(r.gone[k]and not D.pc.gone[dU])or(not r.first[k]and ie>(D.pc.late[dU]or 0)+((aa.Ready.at[s.m]and(D.pc.late[dU]or 0)<1.5)and .8 or 3)))then
local eX=true
for _,o in U(ac)do
local z=o~=s and o.pc and o.pc.props[au]
eX=eX and not(z and not z.cur[k])
end
if eX then
vr,k0=vr+1,(k0==nil or fR(k,uf)or(not fR(k0,uf)and k<k0))and k or k0
end
end
end
if s.ev.BlankNotebook and _b(fm(au),"note",1,true)and vr==0 then
s.ev.BlankNotebook,s.hold.BlankNotebook=nil,nil
end
if vr>0 then
if fR(k0,uf)and(_b(fm(au),"note",1,true)or _b(fm(au),"book",1,true)or _b(fm(au),"paper",1,true))then
bW(s,"BlankNotebook",1,.35,"Its "..fm(au).." has no writing, it always does",ad)
end
end
end
end
end
local function wV(s)
local q=s.pc
if not q or q.at-q.t0<5 then
return
end
D.pc.n["*"]=(D.pc.n["*"]or 0)+1
for n in _f(q.obj)do
D.pc.obj[n]=_l((D.pc.obj[n]or 0)+1,9)
end
for au,r in _f(q.props)do
if q.at-r.t0>8 then
D.pc.n[au]=(D.pc.n[au]or 0)+1
local c=D.pc.c[au]or{}
D.pc.c[au]=c
for k,t in _f(r.first)do
local dU=au.."/"..k
c[k]=(c[k]or 0)+1
D.pc.late[dU]=_e(D.pc.late[dU]or 0,_p(t*10+.5)/10)
if r.gone[k]then
D.pc.gone[dU]=1
end
end
end
end
end
local Ka={"fact","general","head","face","limb","prop","sound","skin","glass","place","air","eye","act","dark","piece"}
local M2={
piece=function(s,x)if x.plain and s.turn then wU(s,x.list,x.now,x.calm)end end,
fact=function(s,x)if x.plain and s.turn then mq(s,x.list,x.now)end end,
general=function(s,x)if s.turn and x.plain and s.lap%2==1 then Ez(s,x.list,x.b,x.now,x.calm)end end,
head=function(s,x)if s.turn and x.plain then zZ(s,x.list,x.b,x.now,x.calm)end end,
face=function(s,x)if s.turn and(x.plain or x.ev=="ColdSnap"or x.ev=="Candlelight")then z9(s,x.list,x.b,x.now)end end,
limb=function(s,x)if s.turn and x.plain then zR(s,x.list,x.b,x.now,x.calm)end end,
prop=function(s,x)if s.turn and x.plain then zD(s,x.list,x.now,x.calm)end end,
sound=function(s,x)if s.turn and x.plain then wJ(s,x.list,x.now)end end,
skin=function(s,x)if x.ev=="Off"and I.n%4==0 then zt(s,x.list,x.now)end end,
glass=function(s,x)if x.plain and(I.n+(s.turn and 0 or 1))%4==0 then xl(s,x.list,x.now,x.cam)end end,
place=function(s,x)if x.plain and not s.turn then wT(s,x.list,x.c,x.now)end end,
air=function(s,x)if I.n%4==1 then Db(s,x.list,x.c,x.now)end end,
eye=function(s,x)if x.plain then CD(s,x.list,x.now,x.cam,x.calm)end end,
act=function(s,x)if not s.turn or not s.tr then De(s,x.now)end end,
dark=function(s,x)if x.plain and I.n%3==0 then Ae(s,x.list,x.now,x.dark)end end,
}
local cj,Kt={},{fact=true,act=true,piece=true}
function I.Tick(ad)
local bj,cS=_v.CurrentCamera,{}
local ev,sC=aa.event or"Off",0
I.scans=0
if I.stale then
LR,I.stale={},nil
end
local bJ=ad-(aa.eventAt or-99)
if I.ev~=ev then
I.ev=ev
for _,s in _f(bf)do
s.en,s.enT,s.hs,s.yaws,s.box,s.watched,s.back,s.yr=0,0,nil,{},nil,nil,nil,nil
end
end
for _,m in U(ab.Core.passengers())do
local gw=aa.W and aa.W[m]
if m.Parent and m.Name~="Chaser"and m.Name~="Crawler"and not aa.dead(m)and not(gw and gw.hit)then
local s=dG(m,ad)
sC=sC+1
s.turn=(sC+I.n)%2==0
if xm(s,s.turn)then
cS[s.car]=cS[s.car]or{}
_a(cS[s.car],s)
end
end
end
I.n=I.n+1
if y9[ev]or ad-(I.lagAt or-99)<.5 then
return
end
local hv=aa.darkEvent()
local eU=ev=="Off"or hv
for a6,ac in _f(cS)do
local c=CS(a6)
if not c.b or c.b.n~=#ac or I.n%2==0 then
c.b=aW(ac)
end
local b=c.b
local aV={}
I.names=aV
for _,s in U(ac)do
for i,d in U(s.snds)do
local n,cY=d.Name,true
for j=1,i-1 do
cY=cY and s.snds[j].Name~=n
end
if cY then
aV[n]=(aV[n]or 0)+1
end
end
end
zI(ac,c)
if I.n%8==0 then
c.ghosts={}
for _,d in U(a6.Parent and a6.Parent:GetChildren()or{})do
if d:IsA(_Y)and d~=a6 and d:FindFirstChild(_W)then
c.ghosts[#c.ghosts+1]=d
end
end
end
for _,s in U(ac)do
if not eU and bJ>2 then
s.yr=s.yr or{s.f.yaw,s.f.yaw}
s.yr[1],s.yr[2]=_l(s.yr[1],s.f.yaw),_e(s.yr[2],s.f.yaw)
end
if ad-s.t0>.6 and bJ>(eU and .5 or 1.5)and s.fullAt then
s.began=s.began or(aa.Ready.Old(s.m,s.t0,1.2)and ad or nil)
local cw=not gW(s.m)and ad-_e(s.gest or-99,(s.soft or-99)+.6)>1 and ad-(s.loadAt or-99)>1 and not(hv and s.ev.StandDark)
cj.list,cj.b,cj.c,cj.now,cj.calm,cj.cam,cj.dark,cj.plain,cj.ev=ac,b,c,ad,cw,bj,hv,eU,ev
for _,k in U(Ka)do
local ok,ht=true,nil
if Kt[k]or s.began then
ok,ht=_j(M2[k],s,cj)
end
if not ok then
I.errs=I.errs or{}
if not I.errs[k]then
I.errs[k]=_d(ht)
bh:Add("error","Index engine, "..k..": ".._d(ht))
end
end
end
end
end
if eU then
_j(shared,ac,ad)
if I.n%4==0 then
_j(zf,ac,ad)
end
elseif bJ>1.5 then
_j(xu,ev,ac,ad,bJ)
end
ca(ac,ad)
end
if I.n%40==0 then
for m,s in _f(bf)do
if not m.Parent then
s.goneAt=s.goneAt or ad
if ad-s.goneAt>60 then
lD(s)
bf[m]=nil
end
end
end
for f,c in _f(I.cars)do
if not f.Parent then
lD(c)
I.cars[f]=nil
end
end
end
end
function I.Step(dt)
if not I.On or(cJ.lobbyNow and cJ.lobbyNow())then
return
end
I.fast,I.slow=I.fast+dt,I.slow+dt
if _g()-(I.readAt or-99)>(I.read and 120 or 10)then
I.readAt=_g()
_L(function()
_j(I.Update)
end)
end
if I.fast<.03 then
return
end
local ad,gX,bj=_g(),I.fast,_v.CurrentCamera
I.fast=0
if gX>.2 then
I.lagAt=ad
end
local KH=bj and bj.CFrame.Position or xJ
local cv=gX>.16 or ad-(I.lagAt or-99)<.5 or y9[aa.event]or ad-(aa.eventAt or-99)<1.5
for m,s in _f(bf)do
if m.Parent and not aa.dead(m)then
s.eye=KH
uX(s,ad,gX,bj,cv)
end
end
if I.slow>=.12 then
I.pace=I.pace*.9+_l(I.slow,.3)*.1
I.slow=0
I.Tick(ad)
end
end
local function uT(q,i)
q[i]=q[i]+1
if q[1]+q[2]>24 then
q[1],q[2]=q[1]/2,q[2]/2
end
end
function I.Teach(x,cz)
local sx=x and bf[x]
local nV={}
if sx and not sx.taught then
local ac={sx}
for _,m in U(cz or{})do
if bf[m]and bf[m].car==sx.car then
ac[#ac+1]=bf[m]
end
end
if#ac>=3 and(aa.event or"Off")=="Off"then
for _,s in U(ac)do
nV[s]=wI(s,ac)
end
end
end
local function aK(m,i)
local s=bf[m]
if not s or s.taught then
return nil
end
s.taught=true
local nF=ab.Ledger.Cut(m)
for id,e in _f(s.ev)do
if e.t0<nF and _r(id,1,2)~="L:"and not(i==1 and D.new[id])then
for _,k in U({id.."|"..s.pose,id.."|*"})do
D.k[k]=D.k[k]or{0,0}
uT(D.k[k],i)
end
end
end
for k in _f(nV[s]or{})do
if i==1 or D.r[k]then
D.r[k]=D.r[k]or{0,0}
uT(D.r[k],i)
end
end
return s
end
local s=x and aK(x,1)
if s then
D.wagons=D.wagons+1
local bU={}
for k in _f(nV[s]or{})do
bU[#bU+1]=k
end
_t(bU)
local r=ab.Ledger.of[x]
local p=r and r.ms[x]
local aL=p and p.why and p.why.f
I.last={m=x,r=r,keys=bU,t=_g(),pose=s.pose,event=r and r.event,tier=p and ab.Ledger.At(p,"i",ab.Ledger.Cut(x))or 0}
I.Named(aL and _i(aL,"%(([^()]+)%)%s*$"))
if r and r.case then
I.Named(r.case,true,r)
end
if I.last.tier<2 then
_a(D.missed,1,{name=I.last.name,pose=s.pose,event=I.last.event,keys=_h(bU,", ",1,_l(#bU,5)),said=s.view and s.view.why})
while#D.missed>14 do
_u(D.missed)
end
I.last.row=D.missed[1]
end
end
for _,m in U(cz or{})do
s=m~=x and aK(m,2)
if s then
D.seen=D.seen+1
wV(s)
for k,v in _f(s.peak)do
if v>-_A then
local l=D.n[s.pose.."|"..k]or{}
D.n[s.pose.."|"..k]=l
l[#l+1]=_p(v*100+.5)/100
if#l>20 then
_u(l,1)
end
end
end
for n,v in _f(s.jv or{})do
local l,u,au=v[1],v[2],s.idle.."|"..s.pose.."|"..n
if l.Magnitude>.1 and u.Magnitude>.1 then
l,u=l.Unit,u.Unit
local r=D.j[au]or{0,0,0,0,0,0,0}
D.j[au]=r
local c=_l(r[1],11)
for i,q in U({l.X,l.Y,l.Z,u.X,u.Y,u.Z})do
r[i+1]=_p((r[i+1]*c+q)/(c+1)*1000+.5)/1000
end
r[1]=r[1]+1
end
end
for oL in _f(s.tok)do
D.tk[oL]=_l((D.tk[oL]or 0)+1,9)
end
for ak,o in _f(s.ori or{})do
local l=D.o[s.pose.."|"..ak]or{}
D.o[s.pose.."|"..ak]=l
for i=1,6 do
o[i]=_p(o[i]*100+.5)/100
end
l[#l+1]=o
if#l>(ak=="pen"and 24 or 8)then
_u(l,1)
end
end
for im in _f(s.on or{})do
D.snd[im]=(D.snd[im]or 0)+1
end
if s.year then
D.year[_d(s.year)]=(D.year[_d(s.year)]or 0)+1
end
end
end
I.Save()
end
function I.Named(ah,cy,r)
local l=I.last
if cy and r and(not l or l.r~=r)and I.lostRow~=r then
I.lostRow=r
local sQ,ac={},{}
for m in _f(r.ms)do
ac[#ac+1]=bf[m]
end
for _,s in U(ac)do
local q,Ha={},fm(ah)
local d7=(_b(Ha,"neck",1,true)and{"g:jut","g:lift","g:yaw"})or(_b(Ha,"fold",1,true)and{"g:feet","g:knee","g:lean"})or{}
for _,k in U(d7)do
local v=s.peak[k]
q[#q+1]=(v and v>-_A)and _c("%s %.2f",_r(k,3),v)or nil
end
for k in _f(wI(s,ac))do
q[#q+1]="odd "..k
end
if s.year then
q[#q+1]="year ".._d(s.year)
end
if _b(Ha,"copy",1,true)then
_a(q,1,aa.Copy.Note(s.m))
end
sQ[#sQ+1]=_o(s.pose,"^Idle_","").."(".._h(q," ",1,_l(#q,5))..")"
end
_a(D.missed,1,{name=ah,pose=#sQ.." passengers",event=r.event,keys=_r(_h(sQ," "),1,420)})
while#D.missed>14 do
_u(D.missed)
end
end
if not l or not ah or(cy and l.r~=r)or _g()-l.t>90 or(l.name and not cy)then
return
end
for id,e in _f(D.new)do
if e.name==ah then
if not cy then
return
end
if not l.credited then
l.credited=true
for _,k in U({id.."|"..l.pose,id.."|*"})do
D.k[k]=D.k[k]or{0,0}
uT(D.k[k],1)
end
local e2,nL,mF=e.keys,{},false
for _,k in U(l.keys)do
if not e2 or e2[k]then
nL[k],mF=true,true
end
end
if mF then
e.keys=nL
end
end
end
end
for _,k in U(l.keys)do
local q=D.rn[k]or{}
D.rn[k]=q
if l.name and l.name~=ah then
q[l.name]=(q[l.name]or 1)>1 and q[l.name]-1 or nil
end
q[ah]=(q[ah]or 0)+(l.name==ah and 0 or 1)
end
l.name=ah
if l.row then
l.row.name=ah
end
if cy and l.m and not l.taught then
l.taught=true
_j(aa.Names.Learn,l.m,ah)
end
end
local xK=60
do
local a,c=0,0
for _,v in U(D.duel)do
a,c=a+v%2,c+_p(v/4)%2
end
D.voter=#D.duel>=20 and a>=5 and 20*c<=#D.duel+(D.voter and 20 or 0)
end
function I.Duel(ci,cx,wi,wx,d4,aM)
D.duel[#D.duel+1]=(ci and 1 or 0)+(cx and 2 or 0)+(wi and 4 or 0)+(wx and 8 or 0)
while#D.duel>xK do
_u(D.duel,1)
end
if ci then
uT(D.tp[_B(d4,1,3)],1)
elseif aM>=1 then
uT(D.tp[_B(aM,1,3)],2)
end
local kL=D.voter==true
local n,a,b,c,d=I.Tally()
D.voter=n>=20 and a>=5 and 20*c<=n+(kL and 20 or 0)
if D.voter~=kL then
local ax=D.voter and _c("Index joined the vote: %d caught against %d for Experimental over the last %d wagons, wrong picks %d against %d.",a,b,n,c,d)or _c("Index lost its vote: %d caught against %d, wrong picks %d against %d. It keeps learning quietly.",a,b,c,d)
I.News(ax)
end
I.Save()
end
function I.Gap(aL,av)
local k=_r(_o(_o(_d(aL or"?"),"%d+","#"),"Idle_",""),1,70).." in ".._o(_d(av),"^Idle_","")
D.gap=D.gap or{}
_a(D.gap,1,k)
while#D.gap>16 do
_u(D.gap)
end
I.Save()
end
function I.Tally()
local n,q=#D.duel,{0,0,0,0}
for _,v in U(D.duel)do
for i=1,4 do
q[i]=q[i]+_p(v/2^(i-1))%2
end
end
return n,q[1],q[2],q[3],q[4]
end
function I.Votes()
return I.On and D.voter==true
end
function I.L(d4)
local BB=({{1,3},{3,1.6},{6,.8}})[d4]
local c=D.tp[d4]
local p=(c[1]+BB[1])/(c[1]+c[2]+BB[1]+BB[2])
return _e(.2,math.log(p/(1-p))+2.1972)
end
function I.ResetDuel()
D.duel,D.voter={},false
I.Save()
end
function I.Rank()
local n,a,b,c,d=I.Tally()
return _c("Status: %s. Last %d wagons: Index caught %d, Experimental %d; wrong picks %d and %d.%s",I.Votes()and"votes with the others"or"silent rival",n,a,b,c,d,n<xK and _c(" It can earn its vote after %d more.",xK-n)or"")
end
function I.News(ax)
_a(D.news,1,ax)
while#D.news>8 do
_u(D.news)
end
bh:Add("game","Index: "..ax)
_j(function()
am:Notify({Title="Index engine",Content=ax,Duration=8})
end)
end
function I.Update()
local RS=aa.RS or game:GetService("ReplicatedStorage")
local ad,aZ={},nil
_j(function()
aZ=aa.Info()
end)
for _,e in _f(_z(aZ)==_V and aZ or{})do
if _z(e)==_V and e.Id and e.Name and not e.IndexHidden then
ad[_d(e.Id)]={name=_d(e.Name),text=_d(e.Clue or"").." ".._d(e.Tip or"")}
end
end
local a6=RS:FindFirstChild("Anomalies")
for _,d in U(a6 and a6:GetChildren()or{})do
ad[d.Name]=ad[d.Name]or{name=d.Name,text=""}
end
if not next(ad)then
return
end
I.read=true
for id,e in _f(ad)do
local ev=_r(id,1,3)=="Ev_"
if eY[id]and e.text~=""then
eY[id]=e.name
elseif not eY[id]and not ev then
local ec,E9,n=" ".._o(fm(e.name.." "..e.text),"[^%a]+"," ").." ",{},0
for Gc,ac in _f(J4)do
for _,w in U(ac)do
if _b(ec," "..w.." ",1,true)or _b(ec," "..w.."s ",1,true)then
E9[Gc],n=true,n+1
break
end
end
end
if not D.new[id]then
I.News("new anomaly in the game: "..e.name..". It is followed from now on, yellow only until your games prove it.")
end
D.new[id]={name=e.name,text=e.text,zones=n>0 and E9 or nil,key=#id>=4 and id or nil,keys=D.new[id]and D.new[id].keys or nil}
elseif not eY[id]and not D.had[id]then
I.News("new event in the game: "..e.name..".")
end
D.had[id]=1
end
for id,e in _f(D.new)do
eY[id],Df[id]=e.name,true
end
local Io=0
_j(function()
Io=_s(game.PlaceVersion)or 0
end)
if Io>0 and Io~=D.ver then
if D.ver>0 then
for _,hC in U({D.k,D.r})do
for _,q in _f(hC)do
q[1],q[2]=q[1]/2,q[2]/2
end
end
for k,l in _f(D.n)do
if#l>8 then
D.n[k]={table.unpack(l,#l-7)}
end
end
I.News(_c("the game was updated (version %d to %d). Old scores count half until they are proven again.",D.ver,Io))
end
D.ver=Io
end
I.Save()
end
function I.Notes()
local aw={"INDEX UPDATE LIST (game version ".._d(D.ver)..")"}
for id,e in _f(D.new)do
aw[#aw+1]=_c("NEW %s | %s | %s",id,_d(e.name),_r(_d(e.text),1,140))
end
for i,e in U(D.missed)do
if i<=10 then
aw[#aw+1]=_c("MISSED %s | %s%s | stood out by: %s%s",_d(e.name or"?"),_d(e.pose),e.event and(" in ".._d(e.event))or"",(e.keys and e.keys~="")and e.keys or"nothing it measures",e.said and(" | it said: "..e.said)or"")
end
end
for k,q in _f(D.k)do
if q[2]>=2 and q[2]>q[1]and not _b(k,"|*",1,true)then
aw[#aw+1]=_c("SILENCED %s %d/%d",k,_p(q[1]+.5),_p(q[2]+.5))
end
end
if D.gap and#D.gap>0 then
aw[#aw+1]="EXPERIMENTAL SAW, INDEX DID NOT: ".._h(D.gap," / ")
end
for i,l in U(D.news)do
if i<=4 then
aw[#aw+1]="NEWS "..l
end
end
return _r(_h(aw,"\n"),1,4600)
end
I.D=function()
return D
end
function I.Report()
local cq,gj={},{}
for k,q in _f(D.k)do
local id=_i(k,"^(.-)|%*$")
if id and q[1]>=q[2]then
cq[#cq+1]=_c("%s %d/%d",eY[id]or id,_p(q[1]+.5),_p(q[2]+.5))
elseif id then
gj[#gj+1]=_c("%s %d/%d",eY[id]or id,_p(q[1]+.5),_p(q[2]+.5))
end
end
_t(cq)
_t(gj)
local az,qY={},{}
for k,q in _f(D.r)do
if q[1]>=1 and q[1]>4*q[2]then
az[#az+1]=_c("%s %d/%d",k,_p(q[1]+.5),_p(q[2]+.5))
end
end
for id,e in _f(D.new)do
qY[#qY+1]=_d(e.name or id).." ["..id.."]"
end
_t(az)
_t(qY)
local ht={}
for k,e in _f(I.errs or{})do
ht[#ht+1]=k..": ".._r(e,1,90)
end
return I.Rank().._c("\nNew anomalies it follows: %s.\nTells it found by itself: %s.\n",#qY>0 and _h(qY,", ")or"none",#az>0 and _h(az,", ",1,_l(#az,12))or"none yet").._c("Learned from %d wagons (right/wrong).\nGood checks: %s.\nChecks that were wrong: %s.%s",D.wagons,#cq>0 and _h(cq,", ")or"none yet",#gj>0 and _h(gj,", ")or"none",#ht>0 and(" ERRORS ".._h(ht," / "))or"")
end
return I
end)()
ab.Rivals={}
aa.Playing=function(m)
local h=m:FindFirstChildOfClass("Humanoid")or m:FindFirstChildOfClass("AnimationController")
local an=h and h:FindFirstChildOfClass("Animator")
local av,fQ=nil,false
for _,tr in U(an and an:GetPlayingAnimationTracks()or{})do
if tr.Looped and tr.Animation and(not av or(tr.WeightCurrent or 1)>(av.WeightCurrent or 1))then
fQ=fQ or av~=nil
av=tr
elseif(tr.WeightCurrent or 1)>.02 then
fQ=true
end
end
return av,fQ or(_s(m:GetAttribute("GestureUntil"))or 0)>(_v.DistributedGameTime or 0)
end
aa.Head=(function()
local H={t=0,of=_q({},{__mode="k"})}
local v7={Ceiling={44,51,-5,11},Coffee={-9,3,-4,5},Headphones={-9,7,-10,14},LegsCrossed={-8,3,-8,16},Newspaper={-21,-16,-4,13},Notebook={-41,-26,-8,18},Pen={-16,-11,-8,7},Phone={-36,-27,-26,6},Pole={-2,5,0,21},
Read={-39,-21,-17,9},Rummage={-2,5,-16,4},Sandwich={-7,4,-5,5},SleepL={-46,-15,-34,0},SleepR={-46,-15,0,34},Still={-11,7,-11,14},TalkL={-6,1,-57,0},TalkR={-7,1,0,54}}
local Nc={-46,51,-57,54}
local function kF(a)
return(a+180)%360-180
end
local function dG(m,ad,b3)
local hd,ut=m:FindFirstChild(_0),m:FindFirstChild(_W)
if not(hd and ut)then
return
end
local s=H.of[m]
local cP=_o(_d(m:GetAttribute("IdleAnim")or m:GetAttribute(_4)),"^Idle_","")
if not s then
s={t0=ad,n=0,set=ad,pose=cP,top=0,turn=0,up=0,down=0,snaps=0}
H.of[m]=s
elseif s.pose~=cP then
s.pose,s.set,s.on,s.last,s.far,s.owl=cP,ad,nil,nil,nil,nil
s.top,s.turn,s.up,s.down,s.deg=0,0,0,0,nil
end
local gN=(_s(m:GetAttribute("GestureUntil"))or 0)>(_v.DistributedGameTime or 0)
if gN or aa.event=="Brake"or ad-(aa.eventAt or-99)<2 then
s.set,s.on,s.last,s.far=_e(s.set,ad-.8),nil,nil,nil
return
end
if ad-s.set<1.2 then
return
end
local a,c=ut.CFrame,hd.CFrame
local lk,up,rt=a:VectorToObjectSpace(c.LookVector),a:VectorToObjectSpace(c.UpVector),a:VectorToObjectSpace(c.RightVector)
local ha,fX=_C(_M(lk.Y,up.Y)),_C(_M(-rt.Z,rt.X))
s.n=s.n+1
local r=v7[cP]or Nc
local ey=_e(r[3]-fX,fX-r[4],0)
local eu,ed=_e(ha-r[2],0),_e(r[1]-ha,0)
s.now,s.yaw=_e(ey,eu,ed),fX
b3[#b3+1]=s
s.q={ey,eu,ed,fX}
local bj=_v.CurrentCamera
local to=bj and bj.CFrame.Position-hd.Position
s.face=to and to.Magnitude>2 and _C(math.acos(_B(c.LookVector:Dot(to.Unit),-1,1)))or nil
if cP=="Ceiling"and ey>=31 then
s.far=s.far or ad
if ad-s.far>=.8 then
s.owl=_e(s.owl or 0,_k(fX))
end
else
s.far=nil
end
local l=s.last
s.jump=l and ad-l[3]<=.35 and _e(_k(kF(fX-l[1])),_k(kF(ha-l[2])))or 0
if l and s.jump>=18 and s.jump/_e(ad-l[3],.03)>170 then
s.fastAt=ad
end
local pk=s.pk
if pk then
local d=_k(kF(fX-pk.y))
pk.top=_e(pk.top,d)
if ad-pk.t>1.8 then
s.pk=nil
elseif d<=12 and pk.top>=28 and l and ad-l[3]<=.35 and _k(kF(fX-l[1]))>=14 then
s.back,s.pk=ad,nil
end
elseif l and ad-l[3]<=.35 and _k(kF(fX-l[1]))>=14 then
s.pk={t=ad,y=s.rest or l[1],top=_k(kF(fX-(s.rest or l[1])))}
else
s.rest=s.rest and s.rest+kF(fX-s.rest)*.2 or fX
end
s.last={fX,ha,ad}
end
local k1=-99
local function cw(ad)
for _,q in U({aa.lastShot or false,aa.teamShot or false})do
if _z(q)==_V and q.t then
k1=_e(k1,q.t)
end
end
return aa.event=="Off"and aa.watching()and ad-k1>6
end
function H.Fast(m,t)
local s=H.of[m]
return s~=nil and s.fastAt~=nil and s.fastAt>=t-.6
end
H.Calm=cw
function H.Peek(m)
local s=H.of[m]
return s and s.peeks and(s.peeks>=2 and 2 or 1)or 0
end
function H.Stare(m)
local s=H.of[m]
return s and s.stare and"Its head snapped straight at you (Sudden Stare)"or nil
end
function H.Step(dt)
H.t=H.t+(dt or 0)
if H.t<.09 or not ab.Enabled then
return
end
H.t=0
local ad,b3=_g(),{}
for _,m in U(ab.Core.passengers())do
if m.Parent and not aa.dead(m)then
dG(m,ad,b3)
end
end
local e3,Cc,C3={},0,0
for _,s in U(b3)do
if s.now>=12 then
e3[s.pose]=(e3[s.pose]or 0)+1
end
Cc=Cc+(s.jump>=38 and 1 or 0)
C3=C3+(s.back==ad and 1 or 0)
end
for _,s in U(b3)do
local q=s.q
if s.now>=12 and e3[s.pose]<3 then
s.on=s.on or ad
s.held=_e(s.held or 0,ad-s.on)
if ad-s.on>=.15 then
s.top=_e(s.top,s.now)
if q[1]>=s.turn then
s.turn,s.deg=q[1],q[4]
end
s.up,s.down=_e(s.up,q[2]),_e(s.down,q[3])
end
else
s.on=nil
end
if s.jump>=38 and Cc==1 and s.now>=12 then
s.snaps=s.snaps+1
s.snapAt=cw(ad)and ad or nil
end
if s.back==ad then
if cw(ad)and C3==1 then
s.peeks=(s.peeks or 0)+1
end
end
if s.snapAt and not s.stare then
if ad-s.snapAt>.5 then
s.snapAt=nil
elseif s.now>=12 and s.face and s.face<=14 then
s.stare=_p(s.jump)
end
end
end
end
local function fR(w,ac)
for _,x in U(ac)do
if _b(w,x,1,true)then
return true
end
end
return false
end
local function wF(m)
local h=m:FindFirstChildOfClass("Humanoid")
local an=h and h:FindFirstChildOfClass("Animator")
for _,tr in U(an and an:GetPlayingAnimationTracks()or{})do
local n=tr.Animation and aa.ACT and aa.ACT[tr.Animation.AnimationId]
if n and _b(n,"HeadTurn",1,true)then
return true
end
end
return false
end
function H.Kind(aL)
local w=_m(aL or"")
if fR(w,{"tell:","plays the game"})then
return nil
elseif fR(w,{"head snap"})then
return"snap"
elseif fR(w,{"head turned","head is turned","snapped right round","head turned right round"})then
return"turn"
elseif fR(w,{"head bent back","head is bent","tipped back"})then
return"up"
elseif fR(w,{"head fell","head dropped","head hangs"})then
return"down"
end
end
function H.Check(m,aL)
local ak=H.Kind(aL)
local s=ak and H.of[m]
if not ak then
return nil
elseif not s then
return 0
end
local ok,EY=_j(wF,m)
if ok and EY then
return 2,"Its head turns with the game's own move (Owl Neck)"
elseif aa.event=="Brake"then
return 0
elseif s.n<8 then
return 0
end
local r=v7[s.pose]
if ak=="turn"then
local d=_k(s.deg or 0)
if d>=80 then
return 2,_c("Its head is turned %d° (Owl Neck)",_p(d))
elseif s.turn>=12 and d>=58 then
return 1,_c("Its head is turned %d°, normal in this pose is %d°",_p(d),r and _p(_e(_k(r[3]),_k(r[4])))or 57)
end
return((s.turn>=20 and d>=47)or s.top>=40)and 1 or 0,_c("Its head is turned %d°, further than anyone in this pose",_p(d))
elseif ak=="snap"then
if s.snaps<2 then
return(s.top>=40 and(s.snaps>=1 or(s.held or 0)>=1.8 or s.fastAt))and 1 or 0,"Its head points somewhere nobody else looks"
end
return s.top>=40 and 2 or 1,"Its head keeps snapping to one side (Sudden Stare)"
end
local e=ak=="up"and s.up-(s.pose=="Ceiling"and 10 or 0)or s.down
return e>=30 and 2 or(e>=15 and 1 or 0),nil
end
function H.Owl(m)
local s=H.of[m]
return s and s.owl and _c("Its head is turned %d° while looking up, and stays there (Owl Neck)",_p(s.owl))or nil
end
function H.Gate(m,aL)
if _J(m)~=_X or not aL then
return nil
end
local s=H.of[m]
if s and s.pose=="Ceiling"and _b(aL,"points the wrong way (Look Up",1,true)then
aL="Its head is bent right back (Look Up)"
end
local ok,lv,ax=_j(H.Check,m,aL)
if ok and lv then
local BD=_i(aL,"^(Suspect %+ Learned · )")or _i(aL,"^(Learned · )")or""
return lv,ax and(BD..ax)or aL
end
end
return H
end)()
aa.Blink=(function()
local W={t=0,of=_q({},{__mode="k"})}
local H2={{"LowerTorso",_W,"Its body jerked and went straight back (The Twitcher)"},{"RightLowerArm","RightHand","Its hand spun for a moment (Loose Wrist)"},{"LeftLowerArm","LeftHand","Its hand spun for a moment (Loose Wrist)"},{"LowerTorso","RightUpperLeg","Its leg jerked and went straight back (The Twitcher)"},{"LowerTorso","LeftUpperLeg","Its leg jerked and went straight back (The Twitcher)"}}
local LU={"LeftLowerArm","RightLowerArm","LeftLowerLeg","RightLowerLeg","LeftUpperArm","RightUpperArm"}
local function sC(a,b)
local q=a:Inverse()*b
local _,v=q:ToAxisAngle()
return _C(_k(v))
end
local function pu(s,au,cv,e3,dT,ad,i4)
local q=s.q[au]
if not q then
q={}
s.q[au]=q
end
if cv>=e3 then
if not q.on and q.calm and ad-q.calm<=.4 then
q.on=ad
end
elseif cv<=dT then
local b6=q.on and ad-q.on<=i4
q.on,q.calm=nil,ad
return b6
end
if q.on and ad-q.on>i4 then
q.on,q.calm=nil,nil
return false,true
end
return false,not q.on and(not q.calm or ad-q.calm>1)
end
local function dG(m,ad,eI)
local bF=m:FindFirstChild(_U)
if not bF then
return
end
local s=W.of[m]
local cP=_d(m:GetAttribute(_4)).._d(m:GetAttribute("IdleAnim"))
local gN=(_s(m:GetAttribute("GestureUntil"))or 0)>(_v.DistributedGameTime or 0)
if not s then
s={t0=ad,q={},rest={},pose=cP,last=ad,n=0}
W.of[m]=s
end
if s.pose~=cP or gN or ad-s.last>.4 then
s.pose,s.q,s.rest,s.set=cP,{},{},ad
end
s.last=ad
if ad-s.t0<1.5 or ad-(s.set or 0)<1 then
return
end
for i,j in U(H2)do
local a,b=m:FindFirstChild(j[1]),m:FindFirstChild(j[2])
if a and b then
local c=a.CFrame:ToObjectSpace(b.CFrame)
c=c-c.Position
local r=s.rest[i]or c
local cv=sC(r,c)
local I4=(i==2 or i==3)and(_b(cP,"Newspaper",1,true)or _b(cP,"Read",1,true)or _b(cP,"Notebook",1,true))
local b6,vr=pu(s,i,cv,I4 and 35 or 20,10,ad,.8)
if b6 then
eI[#eI+1]={m,1,j[3]}
end
if vr or cv<=6 then
s.rest[i]=c
else
s.rest[i]=r
end
end
end
local p,r=bF.Position,s.rest.root
local cv=r and(p-r).Magnitude or 0
local b6,vr=pu(s,"root",cv,.8,.2,ad,2)
if b6 then
eI[#eI+1]={m,2,"It jumped out of its place and straight back (Seat Thief)"}
end
if not r or vr or cv<=.1 then
s.rest.root=p
end
for _,n in U(LU)do
local d=m:FindFirstChild(n)
d=d and d:FindFirstChildWhichIsA("MeshPart")or d
if d and d:IsA(_T)then
local y,w=d.Size.Y,s.rest[n]
local k=w and w>0 and _k(y/w-1)or 0
local aC,fS=pu(s,n,k,.15,.03,ad,2)
if aC then
eI[#eI+1]={m,2,"Its "..(_b(n,"Arm",1,true)and"arm"or"leg").." changed length for a moment (Uneven)"}
end
if not w or fS or k<=.01 then
s.rest[n]=y
end
end
end
end
function W.Of(m)
local s=W.of[m]
return s and s.lv or 0,s and s.why
end
function W.Step(dt)
W.t=W.t+(dt or 0)
if W.t<.05 or not ab.Enabled then
return
end
W.t=0
local ad,eI,fN,n=_g(),{},{},0
for _,m in U(ab.Core.passengers())do
if m.Parent and not aa.dead(m)then
_j(dG,m,ad,eI)
end
end
for _,h in U(eI)do
n=n+(fN[h[1]]and 0 or 1)
fN[h[1]]=true
end
if n==1 and ad-(W.many or-9)>1 and aa.Head.Calm(ad)then
for _,h in U(eI)do
local s=W.of[h[1]]
s.n=s.n+1
local lv=(h[2]==2 or s.n>=3)and 2 or 1
if lv>(s.lv or 0)then
s.lv,s.why=lv,h[3]
end
end
elseif n>1 then
W.many=ad
end
end
return W
end)()
aa.Frost=(function()
local K={t=0,of=_q({},{__mode="k"})}
local st=_q({},{__mode="k"})
local L6={Ice=true,Glacier=true,Snow=true}
local function qc(m)
return _b(_d(m:GetAttribute(_4)).._d(m:GetAttribute("IdleAnim")),"Pole",1,true)~=nil
end
local function AR(d)
local z=d.Size
local a=_e(z.X,z.Y,z.Z)
return a>=2.5 and(z.X+z.Y+z.Z-a)/2<=.9
end
local function gX(d,at)
local q=d.CFrame:PointToObjectSpace(at)
local z=d.Size/2
return _x(_e(_k(q.X)-z.X,0),_e(_k(q.Y)-z.Y,0),_e(_k(q.Z)-z.Z,0)).Magnitude
end
local function rD(m,d)
local ag=99
for _,n in U({"LeftHand","RightHand"})do
local h=m:FindFirstChild(n)
ag=h and _l(ag,gX(d,h.Position))or ag
end
return ag
end
local function aN(m,d,r)
local bq=rD(m,d)
if bq>r then
return false
end
for _,o in U(m.Parent and m.Parent:GetChildren()or{})do
if o~=m and o:IsA(_Y)and not aa.dead(o)and rD(o,d)<bq then
return false
end
end
return true
end
local function uN(d)
return d:IsA(_T)and d.Transparency<.9
end
local function dG(d)
local n=0
for _,c in U(d:GetChildren())do
if(c:IsA("Decal")and c.Transparency<.9)or(c:IsA(_2)and c.Enabled)or c:IsA("SurfaceAppearance")then
n=n+1
end
end
return{c=d.Color,m=d.Material,n=n,v=d:IsA("MeshPart")and d.TextureID or""}
end
local function IL(a,b)
return _e(_k(a.R-b.R),_k(a.G-b.G),_k(a.B-b.B))
end
local function LK(d)
local c,n=d.Color,_m(d.Name)
return L6[d.Material.Name]or _b(n,"frost",1,true)or _b(n,"ice",1,true)==1 or(c.B>.7 and c.B>=c.R+.04)
end
local function rx(m,cA,a6,ad)
local s={t=ad,had=_q({},{__mode="k"}),poles={},rods={}}
st[m]=s
for _,d in U(m:GetDescendants())do
if d:IsA(_T)and d.Name=="Pole"then
s.poles[d]=dG(d)
end
end
for _,d in U(cA:GetDescendants())do
if d:IsA(_T)and not d:IsDescendantOf(a6)then
s.had[d]=d.Transparency
if AR(d)then
s.rods[d]=dG(d)
end
end
end
return s
end
function K.Check(m,ad)
local a6=m.Parent
local cA=a6 and a6.Parent
if not cA then
return
end
local s=st[m]or rx(m,cA,a6,ad)
if K.of[m]or ad-s.t<.6 then
return
end
for _,d in U(m:GetDescendants())do
local v=d.Name=="Pole"and d:GetAttribute("Frost")
if v and v~=0 and v~=""then
K.of[m]="The game marks the pole it holds as frozen"
return
end
end
if not next(s.poles)then
for d,a in _f(s.rods)do
if d.Parent and aN(m,d,.8)then
s.poles[d]=a
end
end
end
for d,a in _f(s.poles)do
if d.Parent then
local b=dG(d)
if L6[b.m.Name]and not L6[a.m.Name]then
K.of[m]="The pole it holds turned to ice"
elseif IL(a.c,b.c)>.12 and b.c.B>=a.c.B-.02 and b.c.B>=b.c.R then
K.of[m]="The pole it holds is freezing over"
elseif b.n>a.n or b.v~=a.v then
K.of[m]="Something grows on the pole it holds"
end
end
end
local n=0
for _,d in U(cA:GetDescendants())do
if uN(d)and(s.had[d]==nil or s.had[d]>=.9)and not d:IsDescendantOf(a6)and LK(d)and d.Size.Magnitude<12 then
n=n+(aN(m,d,1.4)and 1 or 0)
end
end
for _,d in U(m:GetDescendants())do
if uN(d)and _b(_m(d.Name),"frost",1,true)then
n=n+1
end
end
s.n=n>0 and(s.n or 0)+1 or 0
if s.n>=2 then
K.of[m]="Frost grows on the pole it holds"
end
end
function K.Step(dt)
K.t=K.t+(dt or 0)
if K.t<.5 or not ab.Enabled then
return
end
K.t=0
if aa.event=="ColdSnap"or aa.event=="Frozen"or aa.darkEvent()or _g()-(aa.eventAt or-99)<2 then
return
end
local ac={}
for _,m in U(ab.Core.passengers())do
if m.Parent and not aa.dead(m)and qc(m)then
ac[#ac+1]=m
_j(K.Check,m,_g())
end
end
local b3=0
for _,m in U(ac)do
b3=b3+(K.of[m]and 1 or 0)
end
if b3>=2 then
for _,m in U(ac)do
K.of[m]=nil
st[m]=nil
end
end
end
return K
end)()
aa.Labels=(function()
local K={}
local ID={SipForever="EndlessSip",CupFlip="UpsideCoffee",NoReflection="NoReflection",ReflectAnim="UprightReflection",ReflectLook="ReflectionLook",ReflectFace="ReflectionFace",NoFaceMirror="BackFace"}
local Dj={BackKnees="Wrong Knees",LongNeck="The Stretcher",NeckJut="Neck Out",CeilingBend="Look Up",SleepDrop="Dead Asleep",ArmBend="Backhand",Folded="Folded Man",HeadTurn="Owl Neck",WristSpin="Loose Wrist"}
function K.Sleeps(m)
return _b(_d(m:GetAttribute(_4)).._d(m:GetAttribute("IdleAnim")),"Sleep",1,true)~=nil
end
local function shared(m,k)
for _,o in U(m.Parent and m.Parent:GetChildren()or{})do
if o~=m and o:GetAttribute(k)then
return true
end
end
return false
end
function K.Of(m)
local aw={}
for k,id in _f(ID)do
local v=m:GetAttribute(k)
if v and k=="NoFaceMirror"and(aa.event=="Parasite"or shared(m,k))then
v=nil
end
if v and v~=0 and v~=""and not(k=="ReflectAnim"and m:GetAttribute("ReflectLook"))then
local ax,ah=aa.SURE_ATTR[k][1],aa.SURE_ATTR[k][2]
if k=="ReflectAnim"and not K.Sleeps(m)then
id,ax,ah="ReflectionLook","Its reflection moves differently","Watching Glass"
elseif k=="ReflectAnim"then
ax="It sleeps, but its reflection is awake"
end
aw[#aw+1]={k=k,id=id,text=ax,name=ah}
end
end
if aa.Frost.of[m]then
aw[#aw+1]={k="Frost",id="FrostTouch",text=aa.Frost.of[m],name="Frost Touch"}
end
_t(aw,function(a,b)
return a.k<b.k
end)
return aw
end
function K.Shape(m)
local v=aa.Index.View(m)
return v and Dj[v.id]
end
local function qd(m,d7)
for _,d in U(m:GetDescendants())do
if d:IsA("Sound")and _b(d.Name,d7,1,true)then
return true
end
end
return false
end
local function xG(aL)
return(_o(aL,"%s*%([^()]+%)%s*$",""))
end
function K.Glass(m)
return m:GetAttribute("ReflectFace")and true or m:FindFirstChild("ReflectFaceDecal",true)~=nil
end
K.Hears=qd
function K.Fix(m,aL)
if _J(m)~=_X then
return aL
end
if(_b(aL,"(Glass Face)",1,true)or _b(aL,"nother face shows in its reflection",1,true))and not K.Glass(m)then
if qd(m,"Whisper")or qd(m,"Murmur")then
aL="Whispers when nobody is talking (The Murmur)"
elseif aa.Body.FaceNew(m)then
aL="Its face changed"
end
end
if _b(aL,"eflection moves differently",1,true)and not _b(aL,"(Watching Glass)",1,true)then
aL=K.Sleeps(m)and"It sleeps, but its reflection is awake (Straight Reflection)"or"Its reflection moves differently (Watching Glass)"
elseif _b(aL,"(The Murmur)",1,true)and not qd(m,"Whisper")and not qd(m,"Murmur")then
if qd(m,"BoneCrack")then
aL="Bones crack"
elseif qd(m,"PageTurn")then
aL="Its pages turn by themselves (Self-Reading Paper)"
end
elseif _b(aL,"(Idle Swap)",1,true)then
aL=xG(aL)
elseif _b(aL,"at:Pole.Frost",1,true)then
aL="The game marks the pole it holds as frozen (Frost Touch)"
elseif _b(aL,"at:[%w_/]*%.?[%w_]+$")then
aL="The game put a label on it that nobody else has (".._i(aL,"([%w_]+)$")..")"
end
if _b(aL,"ones crack$")then
local ah=K.Shape(m)
aL=ah and aL.." ("..ah..")"or aL
end
return aL
end
return K
end)()
aa.Names=(function()
local N,v7,H5={},{},{["The Runner"]=true,["Light Sleeper"]=true}
for id,ah in _F(aa.Result.TIPS,"([^|]+)|([^|]+)|[^|]+|")do
v7[ah],H5[ah]=id,true
end
local uk={HeadInHands="HandsStretch",Rummage="DeepBag",ArmsCrossed="ArmsThrough"}
local wm={Headphones="HeadphoneScream",Pen="PenSpin",Newspaper="PageTurn",Read="PageTurn"}
local H3={HandsStretch="Its hands stretch away from its head",DeepBag="Its arm goes far too deep into the bag",ArmsThrough="Its folded arms go through its body"}
local KL={HeadTurn="It turns its head all the way round",ArmBend="Its arm bends the wrong way"}
function N.Code(aL)
if _b(aL,"Pole.Frost",1,true)then
return"Frost Touch","The pole it holds is freezing"
elseif _b(aL,"HeadphoneHorror",1,true)then
return"Bad Playlist","Listen: its headphones play something horrible"
end
local id=_i(aL,"[Tt]ell:? (%u%a+)$")or _i(aL,"animation Act_(%a+)")
id=id and _o(id,"^HeadTurn[LR]$","HeadTurn")
local ah=id and aa.Index and aa.Index.NAME[id]
if ah and v7[ah]==id then
return ah,KL[id]or"It makes a move no normal passenger makes"
end
end
function N.Of(aL)
local w=aL and _i(aL,"%(([^()]+)%)%s*$")
if w and H5[w]then
return w
end
return aL and(N.Code(aL))or nil
end
function N.Clean(aL)
local w=_i(aL,"%(([^()]+)%)%s*$")
if w and not H5[w]and not _b(w,"maybe",1,true)and not _b(w,"/",1,true)then
aL=_o(aL,"%s*%([^()]+%)%s*$","")
end
return aL
end
local function KG(m,id,ax)
local to=id=="LongArm"and uk[_d(m:GetAttribute(_4))]
if to then
return to,H3[to]
end
return id,ax
end
local function Jt(m,aL)
local id=aL and not _b(aL,"Whispers",1,true)and(_b(aL,"(The Murmur)",1,true)or _b(aL,"same sound over and over",1,true))and wm[_d(m:GetAttribute(_4))]
return id and(N.Clean(_o(aL,"%s*%([^()]+%)%s*$","")).." ("..aa.Index.NAME[id]..")")or aL
end
function N.Seen(m)
local ad,fd=_g(),{}
local function b4(id,v,ax)
id,ax=KG(m,id,ax)
if aa.Index.NAME[id]and(not fd[id]or v>fd[id][1])then
fd[id]={v,ax}
end
end
local b,i=aa.Body.sus[m],aa.Index.sus[m]
for _,h in _f(b and b.raw or{})do
if h.name and ad-h.t<6 and h.L>=1.5 then
b4(h.name,h.L/3,h.text)
end
end
for id,e in _f(i and i.ev or{})do
if id=="OtherPose"and ad-e.t<25 and i.dark then
b4("DarkPose",.45,e.text)
end
if v7[aa.Index.NAME[id]or""]==id and ad-e.t<25 then
local t=aa.Index.Trust(id,i.pose)
if t>=.3 then
b4(id,_l(e.w,1)*(.55+.6*t),e.text)
end
end
end
local fS={}
for id,q in _f(fd)do
for _,x in U(aa.Index.OVER[id]or{})do
if fd[x]and fd[x][1]<=q[1]*1.3 and not(fS[id]and x==fS[id])then
fS[x]=id
end
end
end
for x in _f(fS)do
fd[x]=nil
end
return fd
end
function N.Settle(m,ah)
local i=aa.Index.sus[m]
local c=i and i.cur
if not c then
return nil
end
if ah=="Balloon Head"or ah=="Tall Order"then
local hS,jt=i.peak["g:tall"]or c.tall or 1,i.peak["g:wide"]or c.wide or 1
if hS>1.1 and hS-1>2*_k(jt-1)then
return{"Tall Order","Its head is too tall"}
elseif jt>1.06 and _k(hS-jt)<.06 then
return{"Balloon Head","Its head changes size"}
end
elseif ah=="The Stretcher"or ah=="Neck Out"then
local Hd,Lj=c.lift or 0,c.jut or 0
if Hd>.15 and Hd>1.5*Lj then
return{"The Stretcher","Its neck is stretched"}
elseif Lj>.15 and Lj>1.5*_k(Hd)then
return{"Neck Out","Its head is off its neck"}
end
end
return nil
end
local bU,kn,e7={},0,_q({},{__mode="k"})
function N.Key(aL)
local k=bU[aL]
if not k then
if kn>400 then
bU,kn={},0
end
k=_o(_o(aL,"^%d+ engines.- · ",""),"^%u%a+ · ","")
k=_o(_o(k,"^Suspect %+ Learned · ",""),"%s*%([^()]+%)%s*$","")
k=_r(_o(_m(k),"[%d%.]+","#"),1,60)
bU[aL],kn=k,kn+1
end
return k
end
local function hE()
return ab.Fuse and ab.Fuse.D and ab.Fuse.D.names or{}
end
function N.Known(aL)
local c=hE()[N.Key(aL)]
local ag,b3=nil,0
for n,v in _f(c or{})do
b3=b3+v
if not ag or v>c[ag]then
ag=n
end
end
if ag and v7[ag]and c[ag]>=2 and c[ag]>=.7*b3 then
return ag,c[ag]
end
end
function N.Learn(m,ah)
if not v7[ah]or not e7[m]then
return
end
local D,bo=hE(),0
for _ in _f(D)do
bo=bo+1
end
for k in _f(e7[m])do
local c=D[k]
if not c and bo<400 then
c,bo={},bo+1
D[k]=c
end
if c then
c[ah]=(c[ah]or 0)+1
local b3=0
for _,v in _f(c)do
b3=b3+v
end
if b3>16 then
for n,v in _f(c)do
c[n]=v>1 and v/2 or nil
end
end
end
end
_j(ab.Fuse.Save)
end
local E8={["Wrong Knees"]=true,["Backhand"]=true}
function N.Pick(m,hU)
if _J(m)~=_X then
return nil
end
local cV,ax,ag={},{},nil
local h=e7[m]or{}
e7[m]=h
local function b4(n,v,aL)
h[N.Key(aL)]=true
local dm,c=N.Known(aL)
if dm and dm~=n then
cV[dm]=(cV[dm]or 0)+v*_l(1.2,.4*c)
ax[dm]=ax[dm]or(_o(aL,"%s*%([^()]+%)%s*$","").." ("..dm..")")
v=c>=3 and .3*v or v
end
if n then
cV[n]=(cV[n]or 0)+v
ax[n]=ax[n]or aL
end
end
for id,q in _f(N.Seen(m))do
local n=aa.Index.NAME[id]
b4(n,1.3*q[1],q[2].." ("..n..")")
end
for _,s in U(hU)do
local aL=s[2]>.3 and Jt(m,s[3])
if aL then
b4(N.Of(aL),.7*_l(1,s[2]/2.4),aL)
end
end
for n,v in _f(cV)do
if not ag or v>cV[ag]or(v==cV[ag]and n<ag)then
ag=n
end
end
local to=ag and N.Settle(m,ag)
if to and to[1]~=ag then
ag=to[1]
return to[2].." ("..ag..")",ag,1
end
local i=aa.Index.sus[m]
if ag and E8[ag]and i and i.dark and _b(ax[ag],"differently from the others",1,true)or ag and E8[ag]and i and i.dark and _b(ax[ag],"unlike the others",1,true)then
return"It changed its pose in the dark (Dark Pose)","Dark Pose",1
end
return ag and ax[ag],ag,ag and cV[ag]
end
return N
end)()
aa.Closer=(function()
local K={sec=_s(X.saved.lastSec)or 5,pick=nil,since=0}
local nQ,k1=_q({},{__mode="k"}),-99
local LS={"shivers","slightly out of its pose","missing or extra object","neck bends further","hand inside the body","not in the hands","keeps changing","reflection looks at you","a different way round from everyone","changes pose","faces the other way from every seat","at the face too long","keeps looking at you","pen held the wrong","pen is held the wrong","holds its pen a different"}
local eL={"head","neck","elbow","shoulder","knee","hip","arm","hand","wrist","body","pose","lean"}
local function fR(aL,ac)
aL=_m(aL or"")
for _,w in U(ac)do
if _b(aL,w,1,true)then
return true
end
end
return false
end
function K.Soft(aL)
local lO=aL and _s(_i(aL,"(%d+)° out of its"))
if lO then
return lO<40
end
if aL and _b(aL,"^%A*[%a%s]*Holds its phone a different way round")then
return false
end
return aL~=nil and fR(aL,LS)
end
local Kl={"twitch","shivers","changes pose","change pose","move at all","faster than normal","than normal","moves differently","points the wrong way","bent right back"," unlike the others","further than the others","spun for a moment","jerked","out of its pose"}
function K.Loose(aL)
return aL==nil or fR(aL,Kl)or K.Soft(aL)
end
local Ke={{"hand inside the body",{HandsStretch=true,ArmsThrough=true,LongArm=true,ThirdArm=true,HandsInside=true}},{"wrong way round (upside cup)",{UpsideCoffee=true}},{"reaches too far",{LongArm=true,HandsStretch=true,DeepBag=true,ArmsThrough=true,PoleWrap=true,LongLimbs=true,ThirdArm=true}},{"moved while you looked away",{Watcher=true,Teleport=true,Mirror=true,HeadFollow=true,PocketSnowman=true}},{"different skin",{Pale=true,Translucent=true}},{"wrong face",{BackFace=true,ReflectionFace=true,Smile=true,WideMouth=true,FaceSlide=true}},{"has a different face",{BackFace=true,ReflectionFace=true,Smile=true,WideMouth=true,FaceSlide=true}},{"in the wrong place",{LongArm=true,HandsStretch=true,DeepBag=true,ArmsThrough=true,ArmBend=true,BackKnees=true,Folded=true,LongLimbs=true,ThirdArm=true,LegSwap=true,PoleWrap=true,Twitch=true}},{"face flashes",{Smile=true,WideMouth=true,FaceSlide=true}},{"penclick",{PenSpin=true}},{"snap",{HeadFollow=true,Watcher=true,Mirror=true,HeadTurn=true,Twitch=true,Stutter=true}}}
function K.Unproven(m,aL)
if aL and _J(m)==_X and _b(_d(m:GetAttribute("IdleAnim")),"Rummage",1,true)and _b(aL,"Head fell forward",1,true)and not _b(aL,"Dead Asleep",1,true)then
return true
end
local w=aL and _J(m)==_X and _m(aL)or""
for _,q in U(Ke)do
if _b(w,q[1],1,true)then
for id in _f(aa.Names.Seen(m))do
if q[2][id]then
return false
end
end
return true
end
end
return false
end
local function wW(aL)
return aL~=nil and _b(_m(aL),"%f[%a]pen%f[%A] held the wrong")~=nil or fR(aL,{"pen is held the wrong","holds its pen a different","its pen is the wrong way"})
end
local function BI(aL)
return aL~=nil and _b(_m(aL),"sent 'ping",1,true)~=nil
end
function K.Settling(m,ad)
if _J(m)~=_X then
return false
end
local v=_d(m:GetAttribute("IdleAnim"))
local a=nQ[m]
if not a then
nQ[m]={v=v,t=-99}
elseif a.v~=v then
a.v,a.t=v,ad
end
for _,q in U({aa.lastShot,aa.teamShot})do
if _z(q)==_V and q.t then
k1=_e(k1,q.t)
end
end
return ad-nQ[m].t<3 or ad-k1<2.5
end
function K.Careful(ar,kL)
local m,ad=ar.e.key,_g()
if BI(ar.ownWhy)then
ar.t=0
end
if BI(ar.xwhy)then
ar.x=0
end
if _J(m)==_X and m:GetAttribute(_4)~="Pen"then
ar.t=wW(ar.ownWhy)and 0 or ar.t
ar.x=wW(ar.xwhy)and 0 or ar.x
if wW(ar.bwhy)then
ar.b,ar.bt=0,0
end
end
if K.Settling(m,ad)and(kL or 0)==0 then
if ar.t<3 and fR(ar.ownWhy,eL)then
ar.t=0
end
if ar.x<3 and fR(ar.xwhy,eL)then
ar.x=0
end
end
local hl,hw=aa.Head.Gate(m,ar.t>0 and ar.ownWhy or nil)
if hl then
ar.t,ar.ownWhy=hl==0 and 0 or(hl==1 and 1 or ar.t),hw
end
hl,hw=aa.Head.Gate(m,ar.x>0 and ar.xwhy or nil)
if hl then
ar.x,ar.xwhy=hl==0 and 0 or(hl==1 and 1 or ar.x),hw
end
hl,hw=aa.Head.Gate(m,ar.b>0 and ar.bwhy or nil)
if hl then
ar.b,ar.bwhy=hl==0 and 0 or(hl==1 and _l(ar.b,.9)or ar.b),hw
ar.bt=_l(ar.bt,hl==2 and 3 or hl)
end
hl,hw=aa.Head.Gate(m,ar.s>0 and ar.photo and ar.swhy or nil)
if hl then
ar.s,ar.swhy=hl==0 and 0 or(hl==1 and _l(ar.s,.9)or ar.s),hw
end
local GM=_J(m)==_X and aa.Head.Peek(m)or 0
local oa,Jz=0,nil
if _J(m)==_X then
oa,Jz=aa.Blink.Of(m)
end
if _e(GM,oa)>ar.x then
ar.x,ar.xwhy=_e(GM,oa),GM>=oa and"Its head snapped aside and straight back (Sudden Stare)"or Jz
ar.peek=true
end
local Mm=_J(m)==_X and ar.x<2 and(aa.Head.Owl(m)or aa.Head.Stare(m))
if Mm then
ar.x,ar.xwhy=2,Mm
end
local iv=aa.Index.View(m)
local i=iv and iv.tier or 0
local st,sx,sb=K.Soft(ar.ownWhy)or(ar.t>0 and K.Unproven(m,ar.ownWhy)),K.Soft(ar.xwhy)or(ar.x>0 and K.Unproven(m,ar.xwhy)),K.Soft(ar.bwhy)
local function FJ(aL)
return aL~=nil and fR(aL,{"not in the hands"})and _b(aL,"(Weightless Read)",1,true)~=nil
end
local ft,fx=ar.t>0 and FJ(ar.ownWhy),ar.x>0 and FJ(ar.xwhy)
if ft or fx then
if aa.Float.Loose(m)and not aa.Float.Alike(m)then
st,sx=st and not ft,sx and not fx
ar.flies=true
elseif not(ft and fx and m:GetAttribute(_4)=="Read"and not(aa.Float.at[m]and aa.Float.at[m].known))then
ar.t,ar.ownWhy=ft and 0 or ar.t,not ft and ar.ownWhy or nil
ar.x,ar.xwhy=fx and 0 or ar.x,not fx and ar.xwhy or nil
end
end
if ar.t>0 and st then
ar.t=1
end
if ar.x>0 and sx then
ar.x=1
end
if ar.b>0 and sb and ar.t+ar.x+ar.s+i==0 then
ar.b,ar.bt=_l(ar.b,.9),_l(ar.bt,1)
end
local mj=(ar.t>0 and not st)or(ar.x>0 and not sx)or(ar.b>.3 and not sb)or ar.s>.3 or ar.ev>.3 or i>0
ar.vague=not mj
ar.fam=((ar.t>0 or ar.x>0)and 1 or 0)+(ar.b>.3 and not sb and 1 or 0)+(ar.s>.3 and 1 or 0)+(ar.ev>.3 and 1 or 0)+(i>0 and 1 or 0)
end
local function GZ()
if aa.event=="NoShoot"or aa.event=="Krampus"or aa.ctxEv.empty then
return true
end
local au=ab.ctx and ab.ctx.key
return(bT.NO_GUESS[au]or bT:TrustEvent())and true or false
end
function K.Left()
if K.sec<=0 or not aa.watching()then
return nil
end
local t=aa.timeLeft()
if t then
return t
end
return c7.timer and _g()-(c7.timerAt or 0)<2 and c7.timer or nil
end
local function bK(ar)
local iv=aa.Index.View(ar.e.key)
local v=(ar.L or 0)+(ar.vague and-1.5 or 0)+.4*_e(0,(ar.fam or 1)-1)
if iv and iv.tier>0 and not aa.Index.Votes()then
v=v+.5*aa.Index.L(iv.tier)
end
return v+(ar.s0.tier or 0)*.3
end
K.Score=bK
function K.Step(aQ)
K.rows=aQ
local d5=K.Left()
if not d5 or d5>K.sec or d5<0 or GZ()then
K.pick,K.text=nil,nil
return
end
local ac,qx={},false
for _,ar in U(aQ)do
local t=ar.v.final or 0
if t==3 then
K.pick,K.text=nil,nil
return
end
qx=qx or t>0
end
for _,ar in U(aQ)do
local iv=aa.Index.View(ar.e.key)
if not ar.clean and((ar.v.final or 0)>0 or(not qx and iv and iv.tier>=2))then
ac[#ac+1]={row=ar,v=bK(ar),iv=iv}
end
end
_t(ac,function(a,b)
return a.v>b.v
end)
local aM=ac[1]
for _,q in U(ac)do
if K.pick==q.row.e.key and aM.v-q.v<.6 then
aM=q
end
end
if not aM then
K.pick,K.text=nil,nil
return
end
local v,m=aM.row.v,aM.row.e.key
local r=ab.Ledger.of[m]
if r and(r.x or(r.lastPick and r.lastPick~=m and not r.lastJudged and aa.dead(r.lastPick)))then
return
end
if K.pick~=m then
K.pick=m
bh:Add("tell",_c("Last seconds: %s is the best pick (%d suspect%s)",bh:Name(m),#ac,#ac==1 and""or"s"))
if r then
r.lastPick=m
end
end
v.final=3
v.why=(#ac==1 and"Last seconds, only suspect: "or"Last seconds, best suspect: ").._d(v.why or(aM.iv and aM.iv.why)or"odd")
end
function K.Judge(r,m,bC)
if r and r.lastPick and not r.lastJudged and(bC or m==r.lastPick)then
r.lastJudged=true
local S=ab.Score.solo
S.last_pick=S.last_pick or{0,0}
local i=(bC and m==r.lastPick)and 1 or 2
S.last_pick[i]=S.last_pick[i]+1
end
end
return K
end)()
ab.Ledger=(function()
local L={cars=_q({},{__mode="k"}),of=_q({},{__mode="k"}),list={},WINDOW=8}
local oz={"f","t","x","b","s","i"}
L.ENG=oz
local function qy(r)
if r.closed then
return
end
r.closed=true
for _,c in U(r.cons)do
_j(function()
c:Disconnect()
end)
end
r.cons={}
if not r.x then
local ms={}
for m in _f(r.ms)do
ms[#ms+1]=m
end
if aa.Signals then
_j(aa.Signals.Close,ms)
end
end
if ab.Box then
_j(ab.Box.Write,r)
end
if ab.Film then
_j(ab.Film.Close,r)
end
end
local function Cx(r)
qy(r)
for m in _f(r.ms)do
if L.of[m]==r then
L.of[m]=nil
end
end
if L.cars[r.car]==r then
L.cars[r.car]=nil
end
end
local function G1(cA)
local r={car=cA,t0=_g(),at=os.time and os.time()or 0,ms={},n=0,cons={},hard=aa.hard(),wrong={},no=aa.wagon}
L.cars[cA]=r
_a(L.list,1,r)
while#L.list>6 do
Cx(_u(L.list))
end
return r
end
function L.Watch(m)
local r=L.of[m]
if r then
return r,r.ms[m]
end
local cA=m.Parent
if not cA then
return nil
end
r=L.cars[cA]
if r and r.n>=3 then
local fS=0
for o in _f(r.ms)do
if not o.Parent then
fS=fS+1
end
end
if(r.doneAt and _g()-r.doneAt>1.5)or fS/r.n>=.6 then
r=nil
end
end
r=r or G1(cA)
local p={m=m,name=m.Name,t0=_g(),h={},idle=m:GetAttribute(_4),anim=m:GetAttribute("IdleAnim"),last={}}
r.ms[m],r.n,L.of[m]=p,r.n+1,r
if p.idle=="Dead"then
p.deadAt,p.idle=p.t0,nil
end
_j(function()
r.cons[#r.cons+1]=m:GetAttributeChangedSignal(_4):Connect(function()
local v=m:GetAttribute(_4)
if v=="Dead"then
p.deadAt=p.deadAt or _g()
if p.truth=="N"and not r.x then
p.truth,p.how,r.wrong[m]=nil,nil,nil
end
aa.Result.Died(m)
else
p.idle=p.idle or v
end
end)
end)
return r,p
end
function L.Fresh(ad)
L.begun=L.begun or _q({},{__mode="k"})
for cA,r in _f(L.cars)do
if not L.begun[cA]and not r.x and not next(r.wrong)then
L.begun[cA]=true
for m,p in _f(r.ms)do
if m.Parent and not p.deadAt and ad-p.t0>5 then
for _,ea in U({ab.Core,aa.Exp,aa.Blueprint,aa.Signals,aa.Index})do
local s=ea and ea.sus and ea.sus[m]
if s and not s.monster then
for _,c in U(s.cons or{})do
_j(function()
c:Disconnect()
end)
end
ea.sus[m]=nil
end
end
aa.Body.Restart(m)
ab.Dismissed[m]=nil
p.h,p.last,p.why,p.wt,p.mute={},{},nil,nil,nil
ab.Fuse.st[m]=nil
end
end
end
end
end
function L.Track(cp)
if not aa.inRun()then
return
end
local ph=aa.attr("Phase")
if ph~=L.phase then
if L.phase~=nil and ph=="Watching"then
_j(L.Fresh,_g())
end
L.phase=ph
end
local ad,aS=_g(),{}
for _,e in U(cp)do
local z=e.kind=="npc"and e.fz
if z and _J(e.key)==_X then
local r,p=L.Watch(e.key)
if r and not r.x then
aS[r]=(aS[r]or 0)+1
if not p.deadAt and not p.truth then
local ch=false
for _,k in U(oz)do
if(p.last[k]or 0)~=(z[k]or 0)then
ch=true
end
p.last[k]=z[k]or 0
end
if ch and#p.h<60 then
p.h[#p.h+1]={ad,z.f or 0,z.t or 0,z.x or 0,z.b or 0,z.s or 0,z.i or 0}
end
p.feat=z.feat
p.photo,p.hush=p.photo or z.photo,p.hush or z.hush
for _,k in U(oz)do
if z.why and z.why[k]and(z[k]or 0)>=((p.wt or{})[k]or 1)then
p.why,p.wt=p.why or{},p.wt or{}
p.why[k],p.wt[k]=z.why[k],z[k]
end
end
end
end
end
end
local ag,bn=nil,0
for r,n in _f(aS)do
if n>bn then
ag,bn=r,n
end
end
if ag then
L.cur=ag
ag.seenAt=ad
if aa.event~="Off"then
ag.event=aa.event
end
ag.no=aa.wagon or ag.no
end
end
local L5={f=2,t=3,x=4,b=5,s=6,i=7}
function L.At(p,ea,t)
local i,ag=L5[ea],0
for j,h in U(p and p.h or{})do
local Gp=p.h[j+1]and p.h[j+1][1]or _A
if h[1]<=t+.05 and Gp>=t-L.WINDOW and h[i]>ag then
ag=h[i]
end
end
return ag
end
function L.Cut(m)
local r=L.of[m]
local p=r and r.ms[m]
if not p then
return _A
end
local t=_l(p.deadAt or _A,p.tShot or _A,r.x and r.tShot or _A)
return t-.25
end
function L.Top(h)
return h[L5.f]or 0
end
function L.First(p,ea,d4)
for _,h in U(p and p.h or{})do
if h[L5[ea]]>=d4 then
return h[1]
end
end
end
function L.Lead(r,ea,t,HF)
local ag,bt=nil,0
for m,p in _f(r.ms)do
if m~=HF and not r.wrong[m]and not(p.deadAt and p.deadAt<t-1)then
local v=L.At(p,ea,t)
if v>bt then
ag,bt=m,v
end
end
end
return ag,bt
end
local function uO(m,p)
local ad,ls,ts=_g(),aa.lastShot,aa.teamShot
if ls and ls.m==m and ad-ls.t<8 then
return ls.t
elseif ts and ts.m==m and ad-ts.t<8 then
return ts.t
end
if aa.lostAt and aa.lostAt<=ad and ad-aa.lostAt<60 and aa.lostAt>(p.t0 or 0)then
return aa.lostAt
end
return p.deadAt and ad-p.deadAt<45 and p.deadAt or ad
end
function L.Dead(at)
local ag,bt
for _,r in U(L.list)do
for m,p in _f(r.ms)do
if p.deadAt and p.deadAt>p.t0 and _k(p.deadAt-at)<=5 and not p.truth and(not bt or p.deadAt>bt)then
ag,bt=m,p.deadAt
end
end
end
return ag
end
function L.Elim(x,i7,nq,cy)
local r=x and L.of[x]
if not r or r.x then
return nil
end
local p=r.ms[x]
if p.truth=="N"then
return nil
end
local t=uO(x,p)
local cz={}
for m,q in _f(r.ms)do
if m~=x then
cz[#cz+1]=m
q.truth=q.truth or"N"
end
end
if ab.Box then
_j(ab.Box.Parts,r)
end
p.truth,r.x,r.how,r.tShot,r.doneAt,r.late="A",x,i7,t,_g(),nq
_j(aa.Closer.Judge,r,x,true)
_j(aa.EvEngine.Met,r.event,L.At(p,"f",t)>=1)
if ab.Score then
_j(ab.Score.Judge,ab.Score,r,x,t)
end
if not nq and cy~=false then
_j(ab.Fuse.Judge,r,x,t)
_j(ab.Judge.Learn,r,x,t)
for _,ea in U({ab.Core,aa.Blueprint,aa.Exp,aa.Signals,aa.Photo,aa.Novel,aa.Rules,aa.Body,aa.Index})do
local ok,ht=_j(ea.Teach,x,cz,r.wrong)
if not ok then
bh:Add("error","teach: ".._d(ht))
end
end
end
_H(1.5,function()
qy(r)
end)
return r,p,t
end
function L.Wrong(y,i7)
local r=y and L.of[y]
local p=r and r.ms[y]
if not p or p.truth=="A"or r.wrong[y]or(p.deadAt and not r.x)then
return nil
end
local t=uO(y,p)
p.truth,p.how,p.tShot="N",i7,t
r.wrong[y]=true
_j(aa.Closer.Judge,r,y,false)
_j(ab.Fuse.WrongOne,r,y,t)
_j(ab.Judge.Wrong,p,t)
for _,ea in U({ab.Core,aa.Blueprint,aa.Exp,aa.Signals,aa.Photo,aa.Novel,aa.Rules,aa.Body,aa.Index})do
local ok,ht=_j(ea.Teach,nil,{y},r.wrong)
if not ok then
bh:Add("error","teach: ".._d(ht))
end
end
return r,p,t
end
function L.CarOfKeys(bU)
local n={}
for k in _f(bU or{})do
local r=L.of[k]
if r then
n[r]=(n[r]or 0)+1
end
end
local ag,bn=nil,0
for r,c in _f(n)do
if c>bn then
ag,bn=r,c
end
end
return ag
end
function L.EndRun()
for i=#L.list,1,-1 do
Cx(L.list[i])
L.list[i]=nil
end
L.cur=nil
end
local cI=0
_a(aj,aF.Heartbeat:Connect(function(dt)
cI=cI+(dt or 0)
if cI<1 then
return
end
cI=0
for _,r in U(L.list)do
if not r.closed and r~=L.cur and r.seenAt and _g()-r.seenAt>20 then
qy(r)
end
end
if aa.inRun()then
L.outAt=nil
local lz=false
for m in _f(L.cur and not L.cur.x and L.cur.ms or{})do
if m.Parent then
lz=true
break
end
end
if not lz then
local bj=_v.CurrentCamera
local ag,bd=nil,nil
for _,r in U(L.list)do
if not r.x then
for m in _f(r.ms)do
local dq=m.Parent and m:FindFirstChild(_U)
local d=dq and bj and(dq.Position-bj.CFrame.Position).Magnitude
if d and(not bd or d<bd)then
ag,bd=r,d
end
end
end
end
L.cur=ag or L.cur
end
for _,m in U(cJ:List())do
if not L.of[m]then
_j(L.Watch,m)
end
end
elseif L.list[1]then
L.outAt=L.outAt or _g()
if _g()-L.outAt>8 then
L.EndRun()
end
end
end))
return L
end)()
ab.Judge=(function()
local hB=game:GetService("HttpService")
local J={On=X.saved.jgOn~=false,file="FindTheAnomalyHub/judge.json"}
local oz={"t","x","b","s","i"}
local eY={t="tuned",x="Experimental",b="Blueprint",s="Signals",i="Index"}
local function cF()
return{v=1,e={},vs={},mix={},n=0}
end
J.D=cF()
_j(function()
if X.isfile and X.isfile(J.file)then
local t=hB:JSONDecode(X.readfile(J.file))
if _z(t)==_V and t.v==1 and _z(t.e)==_V and _z(t.vs)==_V then
J.D=t
t.mix=_z(t.mix)==_V and t.mix or{}
t.n=_s(t.n)or 0
local function q2(c)
return _z(c)==_V and _z(c[1])=="number"and _z(c[2])=="number"
end
for k,c in _f(t.e)do
if not(_z(k)==_Z and eY[_i(k,"^(%a)|")or""]and q2(c))then
t.e[k]=nil
end
end
for k,c in _f(t.vs)do
if not(_z(k)==_Z and eY[_r(k,1,1)]and eY[_r(k,2,2)]and q2(c))then
t.vs[k]=nil
end
end
end
end
end)
function J.Save()
if X.writefile then
_j(function()
X.writefile(J.file,hB:JSONEncode(J.D))
end)
end
end
function J.Reset()
J.D=cF()
J.Save()
end
local function iw(p)
return math.log(p/(1-p))
end
local function b4(t,k,i)
local c=t[k]or{0,0}
t[k]=c
c[i]=c[i]+1
if c[1]+c[2]>40 then
c[1],c[2]=c[1]/2,c[2]/2
end
end
function J.Adj(ea,m,d4)
if not J.On or _J(m)~=_X then
return 0
end
local b3,lz=J.D.e[ea.."|*"],J.D.e[ea.."|".._d(m:GetAttribute("IdleAnim"))]
if not b3 or not lz or lz[1]+lz[2]<4 then
return 0
end
local aW=(b3[1]+3)/(b3[1]+b3[2]+5)
local p=(lz[1]+5*aW)/(lz[1]+lz[2]+5)
local d=iw(p)-iw(aW)
if d<0 then
return lz[2]>=2 and _e(d,-.8)or 0
end
return(d4>=2 and b3[2]>=4)and _l(d,.3)or 0
end
local function c8(aQ,k)
local aM,n=nil,0
for _,ar in U(aQ)do
local v=ar.clean and 0 or(k=="b"and ar.bt or(k=="g"or k=="w")and ar["rv_"..k]or ar[k])or 0
v=k=="s"and(v>=1.8 and 2 or 0)or v
if v>=2 then
aM,n=ar,n+1
end
end
return n==1 and aM or nil
end
local function il(o1)
local k=""
for _,e in U(oz)do
k=k..(o1(e)>=2 and e or"")
end
return#k>=2 and k or nil
end
function J.Side(aQ)
if not J.On then
return
end
for _,ar in U(aQ)do
local k=not ar.clean and ar.L>0 and il(function(e)
local v=(e=="b"and ar.bt or(e=="g"or e=="w")and ar["rv_"..e]or ar[e])or 0
return e=="s"and(v>=1.8 and 2 or 0)or v
end)
local c=k and J.D.mix[k]
if c and c[2]>=2 and c[1]<1.5*c[2]then
ar.L=_e(0,ar.L-.6)
elseif c and c[1]>=5 and c[2]==0 then
ar.L=ar.L+.5
end
end
local cS={}
for _,ar in U(aQ)do
local cA=ar.e.key.Parent or"?"
cS[cA]=cS[cA]or{}
_a(cS[cA],ar)
end
for _,ac in _f(cS)do
local at={}
for _,k in U(oz)do
at[k]=c8(ac,k)
end
for i=1,#oz do
for j=i+1,#oz do
local a,b=at[oz[i]],at[oz[j]]
local c=a and b and a~=b and J.D.vs[oz[i]..oz[j]]
if c and c[1]+c[2]>=5 and _e(a.L,b.L)>.3 then
local by=_B(.5*iw((c[1]+1.5)/(c[1]+c[2]+3)),-.5,.5)
a.L,b.L=a.L>0 and _e(0,a.L+_l(0,by))or a.L,b.L>0 and _e(0,b.L-_e(0,by))or b.L
end
end
end
end
end
function J.Learn(r,x,t)
if r.jdone then
return
end
r.jdone=true
local L,at=ab.Ledger,{}
for _,k in U(oz)do
local n,fN=0,nil
for m,p in _f(r.ms)do
if L.At(p,k,t)>=2 and not p.jw then
n,fN=n+1,m
local i=m==x and 1 or 2
b4(J.D.e,k.."|*",i)
b4(J.D.e,k.."|".._d(p.anim),i)
end
end
at[k]=n==1 and fN or nil
end
for m,p in _f(r.ms)do
local k=not p.jw and il(function(e)
return L.At(p,e,t)
end)
if k then
b4(J.D.mix,k,m==x and 1 or 2)
end
end
for i=1,#oz do
for j=i+1,#oz do
local a,b=at[oz[i]],at[oz[j]]
if a and b and a~=b and(a==x or b==x)then
b4(J.D.vs,oz[i]..oz[j],a==x and 1 or 2)
end
end
end
J.D.n=J.D.n+1
J.Save()
end
function J.Wrong(p,t)
if p.jw then
return
end
p.jw=true
for _,k in U(oz)do
if ab.Ledger.At(p,k,t)>=2 then
b4(J.D.e,k.."|*",2)
b4(J.D.e,k.."|".._d(p.anim),2)
end
end
J.Save()
end
function J.Report()
local cq,gj={},{}
for au,c in _f(J.D.e)do
local k,cP=_i(au,"^(%a)|(.+)$")
local b3=k and cP~="*"and J.D.e[k.."|*"]
if b3 and c[1]+c[2]>=4 then
local d=c[1]/(c[1]+c[2])-b3[1]/_e(1,b3[1]+b3[2])
if _k(d)>=.12 then
_a(d>0 and cq or gj,_c("%s in %s %d/%d",eY[k]or k,_o(cP,"Idle_",""),_p(c[1]+.5),_p(c[2]+.5)))
end
end
end
_t(cq)
_t(gj)
local vs={}
for au,c in _f(J.D.vs)do
vs[#vs+1]=_c("%s %d : %d %s",eY[_r(au,1,1)],_p(c[1]+.5),_p(c[2]+.5),eY[_r(au,2,2)])
end
_t(vs)
return _c("Learned from %d wagons. Trusts more: %s. Trusts less: %s. When two disagreed: %s.",J.D.n,#cq>0 and _h(cq,", ",1,_l(#cq,12))or"nobody yet",#gj>0 and _h(gj,", ",1,_l(#gj,12))or"nobody yet",#vs>0 and _h(vs,", ",1,_l(#vs,14))or"not yet")
end
return J
end)()
ab.Fuse=(function()
local hB=game:GetService("HttpService")
local F={file="FindTheAnomalyHub/together.json",st=_q({},{__mode="k"})}
local DA=-2.1972
local Kg={t={{1,4},{3,2},{8,1}},x={{.8,4},{3,2},{7,1}}}
local eY={t="My engine",x="Experimental",b="Blueprint",s="Signal",e="Event",i="Index"}
F.DEF={b=.85,s=1,o=.42,y=.13}
function F.Clean()
local M5={"flips","jitter","faceup","faceturn","grip","prophand","pose","spin","still","dwell","reflextra","reflface","nparts","chest"}
for _,ea in U({ab.Core,aa.Exp})do
for _,t in _f(ea and ea.learn and{ea.learn.tok,ea.learn.ki}or{})do
for k in _f(t)do
for _,w in U(M5)do
if _b(k,"bl:"..w,1,true)or _b(k,"k:"..w,1,true)or _b(k,"|"..w,1,true)then
t[k]=nil
break
end
end
end
end
end
end
local function cF()
return{v=1,judged=0,eng={t={{0,0},{0,0},{0,0}},x={{0,0},{0,0},{0,0}}},reader={},names={},quiet={},trust={},renew=0,cfg=_K(F.DEF),hist={},case={},ori={},food={}}
end
local D=cF()
_j(function()
if X.isfile and X.isfile(F.file)then
local t=hB:JSONDecode(X.readfile(F.file))
if _z(t)==_V and t.v==1 and _z(t.eng)==_V and _z(t.cfg)==_V then
for k,v in _f(t)do
if _z(D[k])==_z(v)then
D[k]=v
end
end
for i=#D.hist,1,-1 do
local w=D.hist[i]
if _z(w)~=_V or _z(w.q)~=_V or _z(w.n)~="number"then
_u(D.hist,i)
end
end
for k,v in _f(F.DEF)do
D.cfg[k]=_s(D.cfg[k])or v
end
end
end
end)
if not aa.Rules.D.moved then
D.case,D.reader={},{}
aa.Rules.D.moved=true
aa.Rules.Save()
_j(F.Clean)
end
if D.renew<6 then
D.renew,D.case,D.reader=6,{},{}
D.eng={t={{0,0},{0,0},{0,0}},x={{0,0},{0,0},{0,0}}}
for k,e in _f(aa.Novel and aa.Novel.mem or{})do
if _z(e)==_V and(e.hit or 0)<4 then
aa.Novel.mem[k]=nil
end
end
end
F.LOW={t={.2,1.1,2.4},x={.45,1.9,2.9}}
F.D=D
function F.Save()
if not X.writefile then
return
end
_j(function()
if X.makefolder and X.isfolder and not X.isfolder(_1)then
X.makefolder(_1)
end
X.writefile(F.file,hB:JSONEncode(D))
end)
end
local function iw(p)
p=_B(p,.002,.998)
return math.log(p/(1-p))
end
local function II(v)
return 1/(1+math.exp(-v))
end
F.sigm=II
function F.Prec(ea,d4)
local c,p=D.eng[ea][d4],Kg[ea][d4]
return(c[1]+p[1])/(c[1]+c[2]+p[1]+p[2])
end
local function JL(ea,d4)
return(d4 or 0)>0 and _e(F.LOW[ea][d4],iw(F.Prec(ea,d4))-DA)or 0
end
function F.Combine(z,fA)
local lt,lx=JL("t",z.t),JL("x",z.x)
local b,g=fA.b*(z.b or 0),fA.s*(z.s or 0)
if z.j then
lt,lx,b,g=_e(0,lt+z.j.t),_e(0,lx+z.j.x),_e(0,b+z.j.b),_e(0,g+z.j.s)
end
local s8=_e(lt,lx)+((z.j and z.j.apart)and .55 or .3)*_l(lt,lx)
local mq=_e(b,g)+.35*_l(b,g)
return _e(s8,mq)+.75*_l(s8,mq)+(z.e or 0),lt,lx,b,g
end
F.PRIOR1,F.QUIET,F.CROWD=.1,.4,7
F.NEED={
["Second Helping"]={"ginger","cookie"},["Endless Lunch"]={"sandwich"},["Pocket Snowman"]={"snowman"},["Click Click Click"]={"pen"},
["Self-Reading Paper"]={"news","paper","book","read","note"},["Weightless Read"]={"news","paper","book","read","note"},
["Wrong Way Up"]={"phone"},["Wrong Screen"]={"phone"},["Upside Cup"]={"coffee","cup","cocoa","mug"},["Bottomless Cup"]={"coffee","cup","cocoa","mug"},
["Breathing Luggage"]={"bag","rummage"},["Bottomless Bag"]={"bag","rummage"},["Carry-On"]={"bag","rummage"},["Phantom Watch"]={"watch"},
["Long Grief"]={"headinhands"},["Straight Reflection"]={"sleep"},
}
local JF=_q({},{__mode="k"})
F.PART={{"It has a different number of MeshPart on its","Has more or fewer parts than usual on its"},{"MeshPart","part"},{_3,"shape"},{_2,"particles"},{"PointLight","light"},{"SurfaceAppearance","surface"},
{"PhoneBody","phone"},{"Phone_Body","phone"},{"PhoneScreen","phone screen"},{"FaceLines","face"},{"HandMesh","hand"},{"SuitUp","jacket"},{"SuitLo","jacket"},
{"RArmUp","right arm"},{"LArmUp","left arm"},{"RArmLo","right forearm"},{"LArmLo","left forearm"},{"RLegUp","right leg"},{"LLegUp","left leg"},{"RLegLo","right shin"},{"LLegLo","left shin"},
{"RightUpperArm","right arm"},{"LeftUpperArm","left arm"},{"RightLowerArm","right forearm"},{"LeftLowerArm","left forearm"},{"RightHand","right hand"},{"LeftHand","left hand"},
{"RightUpperLeg","right leg"},{"LeftUpperLeg","left leg"},{"RightLowerLeg","right shin"},{"LeftLowerLeg","left shin"},{"RightFoot","right foot"},{"LeftFoot","left foot"},{_W,"chest"},{"LowerTorso","hips"}}
local function nA(m)
local hd,ut=m:FindFirstChild(_0),m:FindFirstChild(_W)
if not(hd and ut)then
return nil
end
local r=ut.CFrame:PointToObjectSpace(hd.Position)
local sm=hd:FindFirstChildWhichIsA(_3)
return{up=r.Y,out=_x(r.X,0,r.Z).Magnitude,tall=hd.Size.Y/_e(hd.Size.X,.05)*(sm and sm.Scale.Y/_e(sm.Scale.X,.05)or 1)}
end
local function qf(m)
local me,b3=nA(m),{}
for _,o in U(me and m.Parent and m.Parent:GetChildren()or{})do
local h=o~=m and o:IsA(_Y)and not aa.dead(o)and o:GetAttribute("IdleAnim")==m:GetAttribute("IdleAnim")and nA(o)
b3[#b3+1]=h or nil
end
if#b3<1 then
for _,o in U(me and m.Parent and m.Parent:GetChildren()or{})do
local h=o~=m and o:IsA(_Y)and not aa.dead(o)and nA(o)
b3[#b3+1]=h or nil
end
end
if#b3<1 then
return nil
end
local function cv(k)
local v={}
for i,h in U(b3)do
v[i]=h[k]
end
_t(v)
return me[k]-v[_N(#v/2)]
end
local hS,up,aw=cv("tall")/.12,cv("up")/.15,cv("out")/.15
if hS>=1 and hS>=aw then
return"Tall Order"
elseif _e(up,aw)>=1 then
return up>aw and"The Stretcher"or"Neck Out"
end
end
local function Eb(m,aL,aV)
local av=_m(_d(m:GetAttribute(_4)).." ".._d(m:GetAttribute("IdleAnim")))
local fm,fR=_m((_o(aL,"%([^()]*%)",""))),{}
for _,n in U(aV)do
fR[n]=true
end
if fR["Tall Order"]or(fR["Neck Out"]and fR["Stretcher"])then
return qf(m)
elseif fR["Neck Out"]and fR["Long Reach"]then
return _b(fm,"neck",1,true)and(qf(m)or"The Stretcher")or((_b(fm,"shoulder",1,true)or _b(fm,"elbow",1,true)or _b(fm,"wrist",1,true))and"Long Reach")or nil
elseif fR["Dead Asleep"]then
if _b(av,"sleep",1,true)then
return"Dead Asleep"
end
local hd,ut=m:FindFirstChild(_0),m:FindFirstChild(_W)
local l=hd and ut and ut.CFrame:VectorToObjectSpace(hd.CFrame.LookVector)
return l and((l.Y>.6 and"Look Up")or(l.Z>.35 and"Owl Neck"))or nil
elseif fR["Leg Swap"]then
return _b(av,"legscrossed",1,true)and(_b(fm,"hip",1,true)or _b(fm,"knee",1,true))and"Leg Swap"or nil
elseif fR["Light Sleeper"]then
return aa.event=="NightShift"and"Light Sleeper"or"Sudden Stare"
elseif fR["Straight Reflection"]then
return _b(av,"sleep",1,true)and"Straight Reflection"or nil
elseif fR["Bottomless Cup"]then
return"Bottomless Cup"
elseif fR["Phantom Watch"]then
return _b(av,"watch",1,true)and"Phantom Watch"or((_b(av,"bag",1,true)or _b(av,"rummage",1,true))and"Carry-On")or nil
end
end
function F.Turned(m,aL)
local w=_m(aL)
if _b(w,"%f[%a]pen%f[%A]")then
return aL
end
local ah=nil
if _b(w,"phone",1,true)and not _b(w,"headphone",1,true)then
ah=m:GetAttribute(_4)=="PhoneCall"and"Wrong Way Up"or"Wrong Screen"
elseif _b(w,"coffee",1,true)or _b(w,"cocoa",1,true)or _b(w,"cup",1,true)or _b(w,"mug",1,true)then
ah="Upside Cup"
elseif _b(w,"newspaper",1,true)or _b(w,"%f[%a]paper held")then
ah="Topsy-Turvy"
end
return(_o(aL,"%s*%(Wrong End%)",ah and" ("..ah..")"or""))
end
function F.Gate(m,aL)
if not aL then
return nil
end
local nV=aa.Stand and aa.Stand.Text(m)
if nV or _b(aL,"^Tell: Stand")or _b(aL,"^Stands up when")then
local w=_m(aL)
for _,x in U(F.MOVED)do
if _b(w,x,1,true)then
aL=nV or(aa.darkEvent()and"Stood up in the dark (Night Stand)"or"Stood up from its seat")
break
end
end
end
aL=aa.Labels.Fix(m,aa.Body.Name(m,aa.Rules.HeadName(m,aa.Labels.Fix(m,aL))))
if _b(aL,"Its reflection has a different face",1,true)and aa.Body.FaceNew(m)then
aL="Its face changed"
end
if _b(aL,"Head mesh is the wrong size",1,true)then
aL=qf(m)=="Tall Order"and"Its head is too tall (Tall Order)"or"Its head is a different size"
end
for _,r in U(F.PART)do
aL=_o(aL,"%f[%w_]"..r[1].."%f[^%w_]",r[2])
end
if _b(aL,"(Wrong End)",1,true)then
aL=F.Turned(m,aL)
end
local m9=_i(aL,"%(([^()]+ / [^()]+)%)%s*$")
if m9 then
local aV=_D(m9," / ")
local hX=Eb(m,aL,aV)
aL=_o(aL,"%s*%([^()]+%)%s*$","")..(hX and(" ("..hX..")")or"")
end
return F.Fits(m,aL)
end
function F.Fits(m,aL)
local ah=aL and _i(aL,"%(([^()]+)%)%s*$")
local jK=ah and F.NEED[ah]
if not jK then
return aL
end
local ax=JF[m]
if not ax or _g()-ax[2]>3 then
local t={_d(m:GetAttribute(_4)),_d(m:GetAttribute("IdleAnim"))}
for _,c in U(m:GetChildren())do
if c:IsA(_Y)or c:IsA("Accessory")or c:IsA("Tool")then
t[#t+1]=c.Name
end
end
ax={_m(_h(t," ")),_g()}
JF[m]=ax
end
for _,w in U(jK)do
if _b(ax[1],w,1,true)then
return aL
end
end
return(_o(aL,"%s*%([^()]+%)%s*$",""))
end
function F.CaseKey(aL)
if not aL then
return nil
end
aL=_o(_o(aL,"^%d+ engines.- · ",""),"^%a+ · ","")
local ah=_i(aL,"%(([^()]+)%)%s*$")
return ah or _r(_o(_m(aL),"[%d%.]+","#"),1,60)
end
function F.CaseL(aL,ea)
local au=aL and F.CaseKey(aL)
local c=au and D.case[au]
local bq=au and ea and D.trust[ea.."|"..au]
if bq and bq[1]+bq[2]>=2 then
c=bq
end
if not c then
return 0
end
if c[2]>c[1]then
local d=c[2]-c[1]
return-.275*_l(d*(d+1),5)
elseif c[1]-c[2]>=2 then
return .3*_l(c[1]-c[2],3)
end
return 0
end
local function uV(m,aL)
local k=F.CaseKey(aL)
return k and(_d(_J(m)==_X and m:GetAttribute("IdleAnim")or"?").."|"..k)or nil
end
function F.Quiet(m,aL)
local c=aL and D.quiet and D.quiet[uV(m,aL)]
return c~=nil and c[2]>=2 and(c[1]+.5)/(c[2]+.5)<.5
end
local function wQ(p,m,t,i)
if p.qjudged then
return
end
p.qjudged=true
D.quiet=D.quiet or{}
local aC={}
for _,k in U({"b","s"})do
local au=ab.Ledger.At(p,k,t)>0 and p.why and p.why[k]and uV(m,F.Gate(m,p.why[k]))
if au and not aC[au]then
aC[au]=true
local c=D.quiet[au]or{0,0}
D.quiet[au]=c
c[i]=c[i]+1
if c[1]+c[2]>20 then
c[1],c[2]=c[1]/2,c[2]/2
end
end
end
end
local function r8(p,m,t,i,io)
wQ(p,m,t,i)
if p.cjudged then
return
end
p.cjudged=true
local L,aC=ab.Ledger,{}
for _,k in U({"t","x","b","s"})do
local au=L.At(p,k,t)>0 and p.why and F.CaseKey(F.Gate(m,p.why[k]))
if au then
local o=D.trust[k.."|"..au]or{0,0}
D.trust[k.."|"..au]=o
o[i]=o[i]+1
if o[1]+o[2]>16 then
o[1],o[2]=o[1]/2,o[2]/2
end
end
if au and not aC[au]then
aC[au]=true
local c=D.case[au]or{0,0}
D.case[au]=c
c[i]=c[i]+((i==1 or io or L.At(p,k,t)>=2 or L.At(p,"f",t)>=2)and 1 or .5)
if c[1]+c[2]>16 then
c[1],c[2]=c[1]/2,c[2]/2
end
end
end
end
function F.Share(aQ,aA,n)
local Ld=_e(.12,1-F.PRIOR1*n)
local cV=Ld+aA*F.PRIOR1*_l(1,F.CROWD/_e(n,1))
for _,r in U(aQ)do
r.w=F.PRIOR1*math.exp(_l(r.L,7))
cV=cV+r.w
end
for _,r in U(aQ)do
r.p=r.w/cV
end
end
F.MOVED={"stand","stood","weightless","hands","isn't held","held the wrong","floats","levitator","height","higher than","stretched out","reaches too far","out of its","pose","changes pose","moved","different seat","different spot","shifts","hip","knee","tilted","faces another way","hand inside","closer than"}
F.EXACT={attr=true,gamecode=true,year=true,propstate=true}
function F.ReaderLevel(ak,yO)
local r=D.reader[ak]
local N=aa.Novel
local a,b=r and r[1]or 0,r and r[2]or 0
if b>=2 and b>=a then
return F.EXACT[ak]and 1.3 or(b>=a+3 and 0 or .6)
elseif a>=2 and b==0 then
return N.RED
elseif a>b then
return N.LIKELY
elseif b>=1 then
return 2.1
end
return(yO or F.EXACT[ak])and N.LIKELY or 2.3
end
local function CF(mk)
if not mk or mk.src~="event"or _g()-mk.t>(mk.hold or 6)then
return 0
end
local s=mk.str or 0
return s>=3.5 and 5.2 or(s>=3.15 and 2.9)or(s>=2.9 and 1.9)or 1.1
end
local function Fw(w)
return aa.Names.Of(w)~=nil
end
function F.Void(m,aL)
if _z(aL)~=_Z then
return false
end
local ok,LM=_j(aa.Ready.Came,m,aL)
if ok and LM then
return true
end
if _b(aL,"ot clapping",1,true)then
return aa.EvWatch.Claps(m)
end
return _b(aL,"unusual animation",1,true)~=nil and aa.Signals.OwnAnim(m)
end
function F.Glance(m,st,ad)
if st.owl then
return false
end
local h,b=m:FindFirstChild(_0),m:FindFirstChild(_W)
if not(h and b)then
return false
end
local l=b.CFrame:VectorToObjectSpace(h.CFrame.LookVector)
local fX=_k(_C(_M(l.X,-l.Z)))
if fX<70 then
st.owlAt=nil
return true
end
st.owlAt=st.owlAt or ad
st.owl=fX>=103 or ad-st.owlAt>=1.5
return not st.owl
end
local Ap={s="Signal",b="Blueprint",i="Index",x="Experimental",t="Tuned",e="Event"}
function F.Who(hU,I2)
local aw={}
for _,q in U(hU)do
local nm=q[2]>.3 and((q[1]=="s"and I2)and"Photo"or Ap[q[1]])
if nm then
_a(aw,q[1]=="s"and 1 or#aw+1,nm)
end
end
local fQ=#aw-2
return _h(aw,", ",1,_l(2,#aw))..(fQ>0 and(" +"..fQ)or"")
end
function F.Merge(cp,f8)
local C,fA=ab.Core,D.cfg
local aQ,xw={},{}
if aa.Exp then
_j(aa.Exp.Tick)
end
for _,e in U(cp)do
if e.kind=="npc"then
local v=e.coreView
if not v then
v={tier=0,p=0,r=0,want=0,final=0}
e.coreView=v
end
local mk=aa.marks[e.key]
local bq=v.final or 0
if bq==1 and(v.want or 0)==0 and mk and mk.src=="event"then
bq=0
end
local ar={e=e,v=v,own=bq,ownWhy=v.why,ownP=v.p,t=(v.want or 0)>0 and bq>0 and v.tier or 0}
local xv=aa.Exp and aa.Exp.View(e.key)
ar.x,ar.xwhy,ar.xclean=xv and xv.tier or 0,xv and xv.why,xv and xv.clean
if ar.x>0 and ar.xwhy then
xw[ar.xwhy]=(xw[ar.xwhy]or 0)+1
end
local bv=aa.Blueprint and aa.Blueprint.On and aa.Blueprint.View(e.key)or nil
ar.b,ar.bwhy,ar.bt=bv and bv.L or 0,bv and bv.why,bv and bv.tier or 0
ar.bv=ar.bt
local sv=aa.Signals and aa.Signals.On and aa.Signals.View(e.key)or nil
ar.s,ar.swhy=sv and sv.L or 0,sv and sv.why
ar.sig=ar.s>.3
ar.good=sv~=nil and(sv.official or sv.seen>=1 or aa.Signals.Known(sv.key))
local pv=aa.Photo.View(e.key)
local by=aa.Photo.On and aa.Body.View(e.key)or nil
if by and(not pv or by.L>=pv.L)then
by.L=by.L+.2*(pv and pv.L or 0)
pv,ar.body=by,true
end
ar.ph=pv and pv.L or 0
if pv then
if pv.L>ar.s then
ar.s,ar.swhy,ar.photo=pv.L+.35*ar.s,pv.why,true
else
ar.s=ar.s+.35*pv.L
end
end
local JD=aa.Copy.on[e.key]
if ar.photo and _b(ar.swhy or"","(Click Click Click)",1,true)and aa.Pen.Of(e.key)==2 then
ar.s=_e(ar.s,4.1)
end
if JD and JD.sure and ar.photo and _b(ar.swhy or"","(Copycat)",1,true)then
ar.s=_e(ar.s,4.1)
end
local dH=aa.EvEngine and aa.EvEngine.live and aa.EvEngine.live[e.key]
local le,lm=CF(dH),CF(mk)
ar.ev=_e(le,lm)
ar.ewhy=ar.ev>0 and(le>=lm and dH or mk).label or nil
local st=C and C.sus[e.key]
ar.sure=(st and st.confirmed)or(aa.Monsters and aa.Monsters.set[e.key])or(st and st.monster)or false
local lr=ab.Ledger.of[e.key]
local lp=lr and lr.ms[e.key]
if lp then
lp.mute=(v.clean and"core")or(ar.xclean and"exp")or(f8 and f8[e.key]and"dismissed")or lp.mute
end
ar.clean=v.clean or ar.xclean or(f8 and f8[e.key])or aa.dead(e.key)or(lr and lr.wrong[e.key])or false
aQ[#aQ+1]=ar
end
end
local I0=C and C.pure
local GY=aa.event=="NoShoot"or aa.event=="Krampus"
local m5=aa.event=="Parasite"and aa.EvWatch.Active()and aa.parasite or nil
if m5 and m5.to and m5.to.Parent and not aa.dead(m5.to)then
for _,ar in U(aQ)do
if(ar.e.key~=m5.to or _g()<m5.land)and not ar.sure then
ar.clean=true
end
end
end
for _,ar in U(aQ)do
if ar.xwhy and(xw[ar.xwhy]or 0)>=3 then
ar.x,ar.xwhy=0,nil
end
local au=ar.e.key
if not ar.sure then
if F.Void(au,ar.xwhy)then
ar.x,ar.xwhy=0,nil
end
if F.Void(au,ar.ownWhy)then
ar.own,ar.t,ar.ownWhy=0,0,nil
end
if F.Void(au,ar.ewhy)then
ar.ev,ar.ewhy=0,nil
end
if F.Void(au,ar.bwhy)then
ar.b,ar.bt,ar.bv,ar.bwhy=0,0,0,nil
end
if F.Void(au,ar.swhy)then
ar.s,ar.swhy=0,nil
end
end
ar.ownWhy,ar.xwhy,ar.bwhy,ar.swhy=F.Gate(au,ar.ownWhy),F.Gate(au,ar.xwhy),F.Gate(au,ar.bwhy),F.Gate(au,ar.swhy)
for k,w in _f({t="ownWhy",x="xwhy",b="bwhy",s="swhy"})do
local y=ar[w]and _m(ar[w])
if y and(ar[k]or 0)>0 and(_b(y,"face changed",1,true)or _b(y,"face flashes",1,true)or _b(y,"different face",1,true))and aa.Body.Loaded(au)then
ar[k]=0
end
end
if ar.b>0 and F.Quiet(au,ar.bwhy)then
ar.b,ar.bt,ar.bv,ar.hush=0,0,0,true
end
if ar.s>0 and F.Quiet(au,ar.swhy)then
ar.s,ar.hush=0,true
end
aa.Closer.Careful(ar,F.st[au]and F.st[au].tier)
local z={t=ar.t,x=ar.x,b=ar.b,s=ar.s,e=ar.ev}
local function qM(l,aL,ea)
if l<=0 then
return 0
end
local c,q=F.CaseL(aL,ea),ab.Judge.Adj(ea,au,ea=="b"and ar.bt or(ea=="s"and(l>=1.8 and 2 or 1))or l)
return c+(c>0 and _e(0,q)or q)
end
z.j={apart=_l(ar.t,ar.x)>0 and _e(ar.t,ar.x)>=2 and F.CaseKey(ar.ownWhy)~=F.CaseKey(ar.xwhy),t=qM(ar.t,ar.ownWhy,"t"),x=qM(ar.x,ar.xwhy,"x"),b=qM(ar.b,ar.bwhy,"b"),s=(ar.body and ar.photo)and _e(0,qM(ar.s,ar.swhy,"s"))or qM(ar.s,ar.swhy,"s")}
local fN=X.saved.who
local AH=z
if fN then
AH={t=0,x=fN=="x"and z.x or 0,b=fN=="b"and z.b or 0,s=0,e=z.e,j=z.j}
ar.t,ar.photo=0,nil
end
local q4,lt,lx,lb,lg=F.Combine(AH,fA)
z.j=nil
if fN then
ar.bt,ar.solo=fN=="b"and ar.bt or 0,fN=="x"and z.x==3
else
local mP=D.eng.x[3]
ar.solo=z.x==3 and mP[1]>=3 and mP[1]>=6*mP[2]
local aN=D.eng.t[3]
ar.solo=ar.solo or(z.t==3 and aN[1]>=8 and aN[1]>=20*aN[2]and not aa.Closer.Loose(ar.ownWhy))
end
local iv=aa.Index.View(ar.e.key)
ar.i,ar.iwhy=iv and iv.tier or 0,iv and iv.why
local li=(ar.i>0 and((not fN and aa.Index.Votes())or fN=="i"))and aa.Index.L(ar.i)or 0
ar.L0=q4
if li>0 then
q4=_e(q4,li)+.45*_l(q4,li)
else
ar.i=0
end
ar.rv,ar.back={},0
local AN=nil
for _,rv in U(ab.Rivals)do
local w=rv.View(au)
ar["rv_"..rv.key],ar["why_"..rv.key]=w and w.tier or 0,w and w.why
local Ir=w and w.key and w.key==AN
AN=w and w.key or AN
if w and not fN and not Ir then
if rv.Rank()==3 then
local l=rv.L(w.tier)
ar.rv[#ar.rv+1]={rv.key,l,w.why}
q4=_e(q4,l)+.3*_l(q4,l)
end
ar.back=ar.back+((rv.Rank()>=2 and w.tier>=2)and 1 or 0)
end
end
if ar.flies and not fN then
q4=_e(q4,2.5)
end
ar.L,ar.z=q4,z
if GY and not(ar.sure and aa.event=="Krampus")then
ar.clean=true
end
local hU={{"t",lt,ar.ownWhy},{"x",lx,ar.xwhy},{"b",lb,ar.bwhy},{"s",lg,ar.swhy},{"e",ar.ev,ar.ewhy}}
if li>0 then
hU[#hU+1]={"i",li,ar.iwhy}
end
for _,q in U(ar.rv)do
hU[#hU+1]=q
end
_t(hU,function(a,b)
return a[2]==b[2]and a[1]>b[1]or a[2]>b[2]
end)
local dj,n=hU[1],0
for _,s in U(hU)do
if s[2]>.3 then
n=n+1
if Fw(s[3])and not Fw(dj[3])and s[2]>=.55*hU[1][2]then
dj=s
end
end
end
ar.n=n
ar.soft=n>=1 and not ar.good
for _,s in U(hU)do
if s[2]>.3 and not(s[3]and(_b(s[3],"[Tt]he game sent '")or _b(s[3],"[Tt]he game changed its '")))then
ar.soft=false
end
end
local cV,bn,bv={},nil,0
for _,s in U(hU)do
local nm=s[2]>.3 and aa.Names.Of(s[3])
if nm then
local c=D.case[nm]
cV[nm]=(cV[nm]or 0)+s[2]*((s[1]=="b"or s[1]=="e")and 1.25 or 1)+((c and c[1]>c[2])and .4 or 0)
if cV[nm]>bv then
bn,bv=nm,cV[nm]
end
end
end
if bn and dj[1]~="e"then
for _,s in U(hU)do
if s[2]>=.35*hU[1][2]and s[3]and _b(s[3],"("..bn..")",1,true)then
dj=s
break
end
end
end
local w=dj[3]
ar.bad=dj[1]~="e"and F.CaseL(w)<0
if w and dj[1]~="e"and ar.L>.3 then
local ok,ax=_j(aa.Names.Pick,ar.e.key,hU)
w=aa.Names.Clean(ok and ax or w)
end
if w then
w=_o(w,"^Suspect %+ Learned · ","")
local DW=dj[1]~="e"and aa.Signals and aa.Signals.Swapped(ar.e.key)
w=DW or w
if n>=2 then
w=n.." engines ("..F.Who(hU,ar.photo and not ar.sig)..") · "..w
elseif dj[1]~="t"and dj[1]~="e"then
w=(dj[1]=="s"and ar.photo and"Photo"or eY[dj[1]]).." · "..w
end
end
ar.why=aa.Look.Human(w)
local s=F.st[ar.e.key]or{tier=0,born=_g()}
F.st[ar.e.key]=s
ar.s0=s
local ad=_g()
if ar.L>.3 then
if not s.since then
s.since=ad
s.late=ad-(s.born or ad)>20
end
if s.late then
ar.L=ar.L+.4
end
elseif s.since and ad-s.since>3 then
s.since,s.late=nil,nil
end
end
for _,ar in U(aQ)do
if ar.L>.3 and not ar.clean and _J(ar.e.key)==_X then
aa.focus[ar.e.key]=_g()
end
end
_j(ab.Judge.Side,aQ)
local cS,ad={},_g()
for _,ar in U(aQ)do
if ar.clean then
ar.p=.01
else
local cA=ar.e.key.Parent or"?"
local c=cS[cA]or{rows={},clean=0,n=0}
cS[cA]=c
c.n=c.n+1
if ar.L>.05 then
c.rows[#c.rows+1]=ar
else
local r=ab.Ledger.of[ar.e.key]
local p=r and r.ms[ar.e.key]
c.clean=c.clean+1-F.QUIET*_B((ad-(p and p.t0 or ad))/25,0,1)
end
end
end
for _,c in _f(cS)do
F.Share(c.rows,c.clean,c.n)
local aM
for _,r in U(c.rows)do
if not aM or r.p>aM.p then
aM=r
end
end
if aM and aM.p>=.6 then
for _,r in U(c.rows)do
if r~=aM then
r.p=_e(r.p,_l(r.p/_e(1-aM.p,.001),1/(1+math.exp(2.2-(r.L or 0)))))
end
end
end
end
for _,ar in U(aQ)do
if ar.sure and not ar.clean then
ar.p=.99
end
ar.p=ar.p or 0
ar.key=ar.p+(ar.s0.tier==2 and .05 or 0)+(ar.s0.tier==3 and .08 or 0)
end
_t(aQ,function(a,b)
return a.key>b.key
end)
local mP,k6,kS=0,0,0
local Fi={}
for _,ar in U(aQ)do
if not ar.vague and not ar.clean and ar.L>.6 then
Fi[ar.e.key.Parent or"?"]=true
end
end
for _,ar in U(aQ)do
local p,kL=ar.p,ar.s0.tier
local x9=.04
local t,q=0,p
if((ar.i or 0)>0 or#ar.rv>0)and X.saved.who~="i"and p<1 then
local Jd=p/(1-p)*math.exp(_l(ar.L0,7)-_l(ar.L,7))
q=Jd/(1+Jd)
end
if ar.sure and not ar.clean then
t=3
elseif(ar.t==3 and q>=.8)or(q>=(kL==3 and .84 or .88)and(ar.n-((ar.i or 0)>0 and 1 or 0)-#ar.rv>=2 or ar.ev>=5 or(ar.bt==3)or(ar.s>=4 and not X.saved.who)or ar.solo or(ar.i==3 and X.saved.who=="i")))then
t=3
elseif p>=fA.o-(kL==2 and x9 or 0)or(ar==aQ[1]and ar.L>=2.4 and p>=.28)then
t=2
elseif p>=fA.y-(kL==1 and x9 or 0)then
t=1
end
local mq=(ar.bt>=2 and 1 or 0)+(ar.s>=1.8 and 1 or 0)
local vd=(ar.t>=2 and 1 or 0)+(ar.x>=2 and 1 or 0)+(ar.i>=2 and 1 or 0)
if t==2 and mq>=1 and mq+vd>=3 and not X.saved.who then
t=3
end
if t==3 and(mP>=1 or ar.bad)and not ar.sure then
t=2
end
if _b(ar.why or"","(Owl Neck)",1,true)and not ar.sure and _J(ar.e.key)==_X then
local ok,Hx=_j(F.Glance,ar.e.key,ar.s0,_g())
if ok and Hx and t==3 then
t=2
end
end
if t==3 and not ar.sure and not X.saved.who and ar.fam<2 and ar.t<3 and ar.x<3 and ar.bt<3 and ar.ev<5 and ar.s<4 then
t=2
end
if t==3 and not ar.sure and not X.saved.who and ar.bt<2 and ar.ev<.3 and(ar.photo or ar.s<1.8)and _b(ar.why or"","(Copycat)",1,true)then
local f=aa.Copy.on[ar.e.key]
if not(f and f.again)then
t=2
end
end
if t>0 and ar.vague and not ar.sure and Fi[ar.e.key.Parent or"?"]then
t=0
end
if(ar.soft or ar.vague)and t>=2 and ar.back==0 and not ar.sure and not X.saved.who then
t=1
end
if t==1 and(ar.soft or ar.vague)and not ar.sure and not X.saved.who and ar.n-#ar.rv<=1 and ar.ev<.3 and ar.s<.3 then
t=0
end
if t>=2 and not ar.sure and not X.saved.who and ar.t==0 and ar.x==0 and ar.i==0 and ar.back==0 and ar.s<.3 and ar.ev<.3 and not(_b(ar.bwhy or"","Plays the game's",1,true)or(ar.bt>=2 and(_b(ar.bwhy or"","(Folded Man)",1,true)or _b(ar.bwhy or"","(Lag)",1,true)or _b(ar.bwhy or"","hand flickers",1,true)or _b(ar.bwhy or"","arm flickers",1,true)or _b(ar.bwhy or"","leg flickers",1,true)or _b(ar.bwhy or"","vanished for a moment",1,true)or _b(ar.bwhy or"","turned invisible",1,true))))then
t=1
end
local Cb=ar.s0.late and ar.s0.since and ad-ar.s0.since<20
if t==0 and ar.peek then
t=1
end
if t==2 and(ar.i or 0)>0 and not ar.sure and not X.saved.who and ar.t==0 and ar.x==0 and ar.b==0 and ar.s<.3 and ar.ev<.3 and(_b(ar.iwhy or""," unlike the others",1,true)or _b(ar.iwhy or"","further than the others",1,true)or _b(ar.iwhy or"","drifted to the side",1,true))then
t=1
end
if t==2 and not ar.sure and not X.saved.who and ar.ev<.3 and mq+vd<=1 and ar.bt<2 and _e(ar.t,ar.x,ar.i)<3 and ar.back==0 and(ar.s<1.8 or(ar.photo and ar.s<4))and(mq+vd==0 or aa.Closer.Loose(ar.t>=2 and ar.ownWhy or(ar.x>=2 and ar.xwhy)or(ar.i>=2 and ar.iwhy)or ar.swhy))then
t=1
end
if t==1 and not ar.clean and ar.x>=1 and ar.xwhy and(_b(ar.xwhy,"Its head snapped straight at you",1,true)or _b(ar.xwhy,"Its body jerked and went straight back",1,true))then
t=2
end
if t==1 and not ar.clean and ar.b>0 and aa.event=="Off"and _b(ar.bwhy or"","Shifts in its seat",1,true)then
t=2
end
if t==2 and not ar.sure and aa.Pen.Brief(ar.e.key)then
local ju=true
for _,w in U({ar.t>0 and ar.ownWhy or"",ar.x>0 and ar.xwhy or"",ar.b>0 and ar.bwhy or"",ar.s>.3 and ar.swhy or"",(ar.i or 0)>0 and ar.iwhy or""})do
ju=ju and(w==""or _b(w,"pen spins much faster",1,true)~=nil)
end
t=ju and ar.ev<.3 and 1 or t
end
if t==2 and not ar.sure and not X.saved.who and ar.ev<.3 and(ar.i or 0)==0 and ar.back==0 then
local n,gj=0,0
for _,w in U({{"t",ar.t,ar.ownWhy},{"x",ar.x,ar.xwhy},{"b",ar.b,ar.bwhy},{ar.photo and"photo"or"s",ar.s>.3 and ar.s or 0,ar.swhy}})do
if w[2]>0 then
n=n+1
gj=gj+(w[3]and ab.Score:Bad(w[1],w[3])and 1 or 0)
end
end
t=n>0 and gj==n and 1 or t
end
if t==2 and k6>=(Cb and 2 or 1)then
t=1
end
if t==1 and kS>=2 then
t=0
end
mP,k6,kS=mP+(t==3 and 1 or 0),k6+(t==2 and 1 or 0),kS+(t==1 and 1 or 0)
local v,e=ar.v,ar.e
v.coreOwn,v.coreWhy,v.coreP=ar.own,ar.ownWhy,ar.ownP
if not I0 then
v.final,v.p=t,p
if t>0 then
v.why=ar.why or F.Gate(e.key,v.why)or"odd"
end
else
t=v.final or 0
end
ar.s0.tier=t
if aa.Signals and aa.Signals.React then
_j(aa.Signals.React,e.key,t)
end
local sp=II(DA+ar.s)
local iv=aa.Index.View(e.key)
e.fz={i=iv and iv.tier or 0,f=t,t=ar.own,x=ar.x,b=ar.bv or 0,s=ar.s>0 and(ar.s>=4 and 3 or sp>=.42 and 2 or(sp>=.13 and 1))or 0,feat=ar.z,photo=ar.photo,hush=ar.hush,why={f=t>0 and v.why or nil,t=ar.ownWhy,x=ar.xwhy,b=ar.bwhy,s=ar.swhy,i=iv and iv.why or nil}}
end
if not I0 then
_j(aa.Closer.Step,aQ)
end
end
local function Bi(v)
return _p((v or 0)*100+.5)/100
end
local function tR(fA)
local iH=0
for _,w in U(D.hist)do
local ag,bp,b6,tp,ac=false,0,false,0,{}
for i,q in U(w.q)do
ac[i]={L=F.Combine({t=q[1],x=q[2],b=q[3],s=q[4],e=q[5]},fA),a=q[6]==1}
end
F.Share(ac,_e(0,w.n-#ac)*(1-F.QUIET*.6),w.n)
for _,r in U(ac)do
if r.p>bp then
bp,ag=r.p,r.a
end
if r.a then
b6,tp=true,r.p
end
end
if bp>=fA.o then
iH=iH+(ag and 1 or-1.2)
end
if b6 and tp>=fA.y then
iH=iH+.2
end
end
return iH
end
function F.Tune()
if#D.hist<20 then
return
end
local aW,fO=tR(F.DEF),tR(D.cfg)
local ag,bs=nil,_e(aW+3,fO+1)
for _,b in U({.4,.85,1.2})do
for _,s in U({.5,1,1.3})do
for _,o in U({.34,.42,.52})do
local c={b=b,s=s,o=o,y=F.DEF.y}
local v=tR(c)
if v>=bs+(ag and .01 or 0)then
ag,bs=c,v
end
end
end
end
if not ag and fO<aW-1 then
ag=_K(F.DEF)
end
if ag then
D.cfg=ag
bh:Add("learn",_c("Engine mix retuned from %d real wagons: Blueprint weight %.2f, signals %.2f, orange from %d%%",#D.hist,ag.b,ag.s,_p(ag.o*100)))
end
end
local function aS(ea,d4,i)
if d4<1 then
return
end
local c=D.eng[ea][d4]
c[i]=c[i]+1
if c[1]+c[2]>80 then
c[1],c[2]=c[1]*.5,c[2]*.5
end
end
local function nZ(m,i)
local R=aa.Reader
for ak in _f(R and R.kinds and R.kinds[m]or{})do
local r=D.reader[ak]or{0,0}
D.reader[ak]=r
r[i]=r[i]+1
end
end
function F.WrongOne(r,y,t)
local L=ab.Ledger
local p=r.ms[y]
p.fjudged=true
aS("t",L.At(p,"t",t),2)
aS("x",L.At(p,"x",t),2)
nZ(y,2)
r8(p,y,t,2,true)
F.Save()
end
function F.Judge(r,x,t)
local L=ab.Ledger
local w={}
for m,p in _f(r.ms)do
local DH=m==x
if not p.fjudged then
p.fjudged=true
local i=DH and 1 or 2
aS("t",L.At(p,"t",t),i)
aS("x",L.At(p,"x",t),i)
nZ(m,i)
end
r8(p,m,t,DH and 1 or 2)
local z=p.feat
if z and(DH or z.t>0 or z.x>0 or z.b>0 or z.s>0 or z.e>0)then
w[#w+1]={z.t,z.x,Bi(z.b),Bi(z.s),Bi(z.e),DH and 1 or 0}
end
end
D.judged=D.judged+1
if#w>0 then
_a(D.hist,{n=r.n,q=w})
while#D.hist>200 do
_u(D.hist,1)
end
end
_j(F.Tune)
F.Save()
end
function F.Report()
local function hX(ea)
local aw={}
for i,nm in U({"yellow","orange","red"})do
local c=D.eng[ea][i]
aw[i]=_c("%s %d right / %d wrong",nm,_p(c[1]+.5),_p(c[2]+.5))
end
return _h(aw,", ")
end
local rd={}
for k,r in _f(D.reader)do
rd[#rd+1]=_c("%s %d/%d",k,r[1],r[1]+r[2])
end
_t(rd)
return _c("Judged on %d real wagons.\nMy engine (tuned): %s.\nExperimental Engine: %s.\nGame-code clues right: %s.\nMix now: Blueprint weight %.2f, signals %.2f, orange from %d%% sure%s.",D.judged,hX("t"),hX("x"),#rd>0 and _h(rd,", ")or"none judged yet",D.cfg.b,D.cfg.s,_p(D.cfg.o*100+.5),#D.hist<20 and _c(" (it starts tuning itself after 20 judged wagons, %d so far)",#D.hist)or"")
end
function F.Reset()
D=cF()
F.D=D
F.Save()
end
return F
end)()
ab.Score=(function()
local S={log={},file="FindTheAnomalyHub/scorecard2.json"}
local oz={"f","t","x","b","s","i"}
local eY={f="All together",t="My engine (tuned)",x="Experimental (my original)",b="Blueprint",s="Signals, body check and screenshot",i="Index"}
local function kQ()
return{wagons=0,red=0,orange=0,yellow=0,missed=0,wrong=0,wrongRed=0,clean=0,falseAlarm=0,tOrange=0,nOrange=0,best=0}
end
S.st,S.solo,S.clue,S.more={},{},{},{}
_j(function()
if X.isfile and X.isfile(S.file)then
local t=game:GetService("HttpService"):JSONDecode(X.readfile(S.file))
for k,b in _f(_z(t)==_V and _z(t.st)==_V and t.st or{})do
local nb=kQ()
for kk in _f(nb)do
nb[kk]=_s(b[kk])or 0
end
S.st[k]=nb
end
S.log=_z(t)==_V and _z(t.log)==_V and t.log or{}
S.solo=_z(t)==_V and _z(t.solo)==_V and t.solo or{}
S.clue=_z(t)==_V and _z(t.clue)==_V and t.clue or{}
S.more=_z(t)==_V and _z(t.more)==_V and t.more or{}
end
end)
function S:Save()
_j(function()
if X.writefile then
if X.makefolder and X.isfolder and not X.isfolder(_1)then
X.makefolder(_1)
end
X.writefile(self.file,game:GetService("HttpService"):JSONEncode({st=self.st,log=self.log,solo=self.solo,clue=self.clue,more=self.more}))
end
end)
end
local function nJ(ea,mj)
local k=ea..(mj and"_hard"or"_normal")
S.st[k]=S.st[k]or kQ()
return S.st[k]
end
S.bucket=nJ
local function b4(cQ)
_a(S.log,1,cQ)
while#S.log>60 do
_u(S.log)
end
end
local function aK(hC,au,i)
if au then
local c=hC[au]or{0,0}
hC[au]=c
c[i]=c[i]+1
end
end
local function Gw(ah)
S.more[ah]=_z(S.more[ah])==_V and S.more[ah]or{}
return S.more[ah]
end
local function A0(ah,au,i)
local hC=Gw(ah)
local c=hC[au]or{0,0,0,0}
hC[au]=c
c[i]=c[i]+1
end
local function cP(p)
return(_o(_d(p and p.anim or"?"),"Idle_",""))
end
function S:Outcome(r,x,aN,to,dJ)
local i=(aN>=2 and aN>=to and 1)or(to>=2 and 3)or(aN==1 and 4)or 2
A0("ver",d0[1][1],i)
A0("pose",cP(r.ms[x]),i)
if i==3 and dJ then
A0("lure",cP(r.ms[dJ]),3)
end
end
function S:Flagged(r,x,t)
local L,ac=ab.Ledger,Gw("flags")
for m,p in _f(r.ms)do
local aM=0
for _,h in U(p.h)do
if h[1]<=t then
aM=_e(aM,L.Top(h))
end
end
if m~=x and aM>=2 then
local at,ad,e=L.First(p,"f",2),L.At(p,"f",t),{}
for _,k in U(oz)do
local v,w=L.At(p,k,t),p.why and p.why[k]
if k~="f"and v>=1 then
e[#e+1]=_c("%s%d=%s",k,v,_r(_d(w or"?"),1,60))
end
end
local o=aa.Body.Out(m)
_a(ac,1,_c("#%s %s %s highest %s @%.1f, at the shot %s | said=%s | %s%s | the real one: %s %s [%s]",_d(r.no or"?"),_d(r.event or"Off"),cP(p),({"yellow","orange","red"})[aM],(at or t)-r.t0,({[0]="nothing","yellow","orange","red"})[ad],_r(_d(p.why and p.why.f or"?"),1,80),#e>0 and _h(e," ; ")or"no engine still said it",o and(" | moved: "..o)or"",cP(r.ms[x]),_d(r.case or"?"),d0[1][1]))
end
end
while#ac>24 do
_u(ac)
end
end
function S:Full()
local aw={}
for _,q in U({{"ver","BY VERSION"},{"pose","BY POSE OF THE ANOMALY"}})do
local l={}
for k,c in _f(Gw(q[1]))do
l[#l+1]={k,c,c[1]+c[2]+c[3]+c[4]}
end
_t(l,function(a,b)
return a[3]>b[3]or(a[3]==b[3]and a[1]<b[1])
end)
for i,e in U(l)do
l[i]=_c("%s %d/%d/%d/%d",e[1],e[2][1],e[2][2],e[2][3],e[2][4])
end
aw[#aw+1]=q[2].." (caught/missed/wrong/only yellow): "..(#l>0 and _h(l,", ")or"none yet")
end
local l={}
for k,c in _f(Gw("lure"))do
l[#l+1]=_c("%s %d",k,c[3])
end
_t(l)
aw[#aw+1]="POSES OF THE WRONG PICKS: "..(#l>0 and _h(l,", ")or"none yet")
aw[#aw+1]="NORMAL PASSENGERS MARKED ORANGE OR RED (newest first)"
local bo,FK=0,Gw("flags")
for _,w in U(FK)do
bo=bo+#w
if bo>6000 then
break
end
aw[#aw+1]=w
end
if#FK==0 then
aw[#aw+1]="none yet"
end
return _h(aw,"\n")
end
function S:Detail(r,x,t)
_j(self.Flagged,self,r,x,t)
local L=ab.Ledger
for m,p in _f(r.ms)do
local i,on=m==x and 1 or 2,{}
for _,k in U({"t","x","b","s"})do
if L.At(p,k,t)>=2 then
on[#on+1]=k=="s"and p.photo and"photo"or k
end
end
if#on==1 then
aK(self.solo,on[1],i)
end
for _,k in U({"t","x","b","s"})do
local aL=L.At(p,k,t)>=1 and p.why and p.why[k]
if aL then
aK(self.clue,(k=="s"and p.photo and"photo"or k).." ".._r(_o(_d(aL),"[%d%.]+","#"),1,60),i)
end
end
if i==2 then
local f=L.At(p,"f",t)
if f>=1 then
local n=({"yellow","orange","red"})[f]
self.solo["flag_"..n]=self.solo["flag_"..n]or{0,0}
self.solo["flag_"..n][2]=self.solo["flag_"..n][2]+1
end
end
end
end
function S:Bad(k,aL)
local ax=_o(_o(aL,"^Suspect %+ ",""),"^Learned · ","")
local r,w=0,0
for _,BD in U({"","Learned · ","Suspect + Learned · "})do
local c=self.clue[k.." ".._r(_o(BD..ax,"[%d%.]+","#"),1,60)]
r,w=r+(c and _s(c[1])or 0),w+(c and _s(c[2])or 0)
end
return w>=5 and w>=4*r
end
function S:Extra()
local aw,a={},self.solo
local function n(k,i)
return a[k]and _s(a[k][i])or 0
end
aw[1]=_c("Normal passengers flagged: yellow %d, orange %d, red %d",n("flag_yellow",2),n("flag_orange",2),n("flag_red",2))
local s={}
for _,k in U({{"t","tuned"},{"x","experimental"},{"b","blueprint"},{"s","signals"},{"photo","photo"}})do
s[#s+1]=_c("%s %d/%d",k[2],n(k[1],1),n(k[1],2))
end
aw[2]="Only one engine saw it (right/wrong): ".._h(s,", ")
local rt=aa.Signals and aa.Signals.D and aa.Signals.D.rt
if rt and rt[1]>0 then
aw[#aw+1]=_c("From the game's own signal to a colour: %.2fs on average (%d tells)",rt[2]/rt[1],rt[1])
end
if a.last_pick then
aw[#aw+1]=_c("Last-second reds (right/wrong): %d/%d",n("last_pick",1),n("last_pick",2))
end
if n("duel_both",1)+n("duel_index",1)+n("duel_exp",1)+n("duel_none",1)>0 then
aw[#aw+1]=_c("Index against Experimental, same wagons: both caught %d, only Index %d, only Experimental %d, neither %d",n("duel_both",1),n("duel_index",1),n("duel_exp",1),n("duel_none",1))
end
local cq,gj={},{}
for k,c in _f(self.clue)do
local g,w=_s(c[1])or 0,_s(c[2])or 0
if w>0 then
gj[#gj+1]={k,g,w}
elseif g>=2 then
cq[#cq+1]={k,g,w}
end
end
_t(gj,function(p,q)
return p[3]-p[2]>q[3]-q[2]or(p[3]-p[2]==q[3]-q[2]and p[1]<q[1])
end)
_t(cq,function(p,q)
return p[2]>q[2]or(p[2]==q[2]and p[1]<q[1])
end)
for _,hC in U({{"Clues that were wrong (right/wrong): ",gj,24},{"Best clues: ",cq,8}})do
local l={}
for i=1,_l(hC[3],#hC[2])do
local e=hC[2][i]
l[i]=_c("%s %d/%d",e[1],e[2],e[3])
end
aw[#aw+1]=hC[1]..(#l>0 and _h(l,"; ")or"none")
end
return _h(aw,"\n")
end
function S:Judge(r,x,t)
if r.scored then
return
end
r.scored=true
_j(self.Detail,self,r,x,t)
local L=ab.Ledger
local p=r.ms[x]
local t0=_e(r.t0,(aa.watchAt and aa.watchAt>=r.t0 and aa.watchAt<=t)and aa.watchAt or r.t0)
local hD
local fd={}
for _,ea in U({"i","x"})do
local aN=L.At(p,ea,t)
local _,to=L.Lead(r,ea,t,x)
fd[ea]=aN>=2 and aN>=to
end
for _,rv in U(ab.Rivals)do
if rv.On then
local a,k=L.At(p,rv.key,t),rv.key
local _,o=L.Lead(r,k,t,x)
local _,ox=L.Lead(r,"x",t,x)
local ok=a>=2 and a>=o
_j(rv.Duel,ok,fd.x,o>=2 and not ok,ox>=2 and not fd.x,a,o)
end
end
if aa.Index.On then
local ti=L.At(p,"i",t)
local _,oi=L.Lead(r,"i",t,x)
local _,ox=L.Lead(r,"x",t,x)
_j(aa.Index.Duel,fd.i,fd.x,oi>=2 and not fd.i,ox>=2 and not fd.x,ti,oi)
if fd.x and not fd.i then
_j(aa.Index.Gap,p and p.why and p.why.x,x:GetAttribute(_4))
end
aK(self.solo,"duel_"..((fd.i and fd.x)and"both"or(fd.i and"index")or(fd.x and"exp")or"none"),1)
end
for _,ea in U(oz)do
local B=nJ(ea,r.hard)
local aN=L.At(p,ea,t)
local dJ,to=L.Lead(r,ea,t,x)
B.wagons=B.wagons+1
B.best=_e(B.best,_s(r.no)or 0)
local ij
if aN>=2 and aN>=to then
B[aN>=3 and"red"or"orange"]=B[aN>=3 and"red"or"orange"]+1
local at=L.First(p,ea,2)
if at then
B.tOrange,B.nOrange=B.tOrange+_e(0,at-t0),B.nOrange+1
end
ij=_c("%s on the anomaly after %.1fs",aN>=3 and"RED"or"orange",_e(0,(at or t)-t0))
elseif to>=2 then
B.wrong,B.wrongRed=B.wrong+1,B.wrongRed+(to>=3 and 1 or 0)
ij=(to>=3 and"RED"or"orange").." on the WRONG passenger"..(aN>=1 and" (yellow on the anomaly)"or"")
elseif aN==1 then
B.yellow=B.yellow+1
ij="only yellow on the anomaly"
else
B.missed=B.missed+1
ij="missed the anomaly"
end
if ea=="f"then
local aL=r.ms[aN>=1 and aN>=to and x or dJ or x].why
hD=ij..(aL and aL.f and(" ("..aL.f..")")or"")
_j(self.Outcome,self,r,x,aN,to,dJ)
end
end
r.verdict=hD
b4(_c("%s wagon %s: %s",r.hard and"Nightmare"or"Normal",_d(r.no or"?"),hD))
self:Save()
end
function S:Lost(r,bX,at)
if r.lostDone or r.x or(r.scored and not r.quiet)then
return
end
r.lostDone,r.scored=true,true
for _,ea in U(oz)do
local B,aM=nJ(ea,r.hard),0
for _,p in _f(r.ms)do
aM=_e(aM,ab.Ledger.At(p,ea,at))
end
if r.quiet and r.quiet[ea]then
B.wagons,B[r.quiet[ea]]=B.wagons-1,B[r.quiet[ea]]-1
end
if aM==0 then
B.wagons,B.missed=B.wagons+1,B.missed+1
end
end
b4(_c("%s wagon %s: it was %s and nobody shot it",r.hard and"Nightmare"or"Normal",_d(r.no or"?"),bX))
self:Save()
end
function S:Clean(r)
if not r or r.scored or r.x or next(r.wrong)then
return
end
r.scored=true
local L,ad=ab.Ledger,_g()
for _,ea in U(oz)do
local B=nJ(ea,r.hard)
local aM=0
for _,p in _f(r.ms)do
aM=_e(aM,L.At(p,ea,ad))
end
B.wagons=B.wagons+1
B[aM>=2 and"falseAlarm"or"clean"]=B[aM>=2 and"falseAlarm"or"clean"]+1
r.quiet=r.quiet or{}
r.quiet[ea]=aM>=2 and"falseAlarm"or"clean"
end
b4(_c("%s wagon %s: passed without a shot",r.hard and"Nightmare"or"Normal",_d(r.no or"?")))
self:Save()
end
function S:Report()
local aw={}
for _,h in U({"_normal","_hard"})do
local aQ={}
for _,ea in U(oz)do
local B=self.st[ea..h]
if B and B.wagons>0 then
local an=B.red+B.orange+B.yellow+B.missed+B.wrong
aQ[#aQ+1]=_c("%s: caught %d/%d (red %d, orange %d) · only yellow %d · missed %d · wrong passenger %d (red %d)%s%s",eY[ea],B.red+B.orange,an,B.red,B.orange,B.yellow,B.missed,B.wrong,B.wrongRed,
B.nOrange>0 and _c(" · %.1fs to spot it",B.tOrange/B.nOrange)or"",(B.clean+B.falseAlarm)>0 and _c(" · quiet in %d of %d wagons passed without a shot",B.clean,B.clean+B.falseAlarm)or"")
end
end
if#aQ>0 then
aw[#aw+1]=(h=="_hard"and"Nightmare / Endless"or"Normal")..", every engine on the same wagons:\n".._h(aQ,"\n")
end
end
return#aw>0 and _h(aw,"\n")..(self.log[1]and("\nLast: "..self.log[1])or"")or"No judged wagons yet. Play: every wagon the game settles is scored here, for each engine."
end
function S:Reset()
self.st,self.log,self.solo,self.clue,self.more={},{},{},{},{}
_j(aa.Index.ResetDuel)
for _,rv in U(ab.Rivals)do
rv.ResetDuel()
end
_j(ab.Box.ClearBrief)
self:Save()
end
return S
end)()
aa.Shooter=(function()
local S={On=X.saved.autoShot==true,sec=_s(X.saved.autoShotSec)or 2,at=-99}
aa.ShotEv={On=X.saved.autoShotEv==true}
aa.ShotEarly={On=X.saved.autoShotEarly==true}
local Dk={Run=true,Red=true,Chase=true,Brake=true}
local rp=RaycastParams.new()
rp.FilterType=Enum.RaycastFilterType.Exclude
function S.Left()
if not aa.watching()then
return nil
end
local t=aa.timeLeft()
if t then
return t
end
return c7.timer and _g()-(c7.timerAt or 0)<2 and c7.timer or nil
end
function S.Clear(m)
local bj=_v.CurrentCamera
if not bj then
return nil
end
rp.FilterDescendantsInstances={af.Character}
local o=bj.CFrame.Position
local function Ky(p)
if not(p and p:IsA(_T))then
return nil
end
local d=p.Position-o
if d.Magnitude<.1 then
return nil
end
local b6=_v:Raycast(o,d.Unit*(d.Magnitude+2),rp)
return b6 and b6.Instance:IsDescendantOf(m)and d.Unit or nil
end
for _,n in U({_W,_0,_U,"LowerTorso","LeftUpperArm","RightUpperArm","LeftUpperLeg","RightUpperLeg","LeftHand","RightHand"})do
local d=Ky(m:FindFirstChild(n))
if d then
return o,d
end
end
return nil
end
local function fy()
local au=ab.ctx and ab.ctx.key
if aa.event=="NoShoot"or aa.event=="Krampus"or au=="trust"or au=="krampus"or bT:TrustEvent()then
return"never"
end
if aa.event~="Off"and not aa.ShotEv.On or aa.event=="Off"and not S.On then
return"never"
end
return(aa.event=="Empty"or au=="empty"or aa.ctxEv.empty)and"sure"or nil
end
function S.List()
local ac,g8={},nil
for _,ar in U(aa.Closer.rows or{})do
local m=ar.e.key
local r=_J(m)==_X and ab.Ledger.of[m]
if _J(m)==_X and m.Parent and not ar.clean and not aa.dead(m)and not(r and r.wrong and r.wrong[m])then
local t=ar.v.final or 0
local mP=t==3 and aa.Closer.pick~=m
local i=aa.Index.View(m)
ac[#ac+1]={m=m,t=t,red=mP,why=ar.v.why,v=t*10+(mP and 20 or 0)+(aa.Closer.pick==m and 3 or 0)+_B(aa.Closer.Score(ar),-6,6)+(i and i.tier*.5 or 0)}
g8=g8 or mP
end
end
_t(ac,function(a,b)
return a.v>b.v
end)
return ac,g8
end
function S.Pick()
local i7=fy()
if i7=="never"then
return nil
end
local ac=S.List()
if i7=="sure"and not(ac[1]and ac[1].red)then
return nil
end
return ac[1],ac
end
function S.Steady(aM,ad)
local m=aM and aM.red and aM.m or nil
if S.redM~=m then
S.redM,S.redAt=m,ad
end
return m~=nil and ad-S.redAt>=(Dk[aa.event]and .3 or 1.2)
end
local cI=0
function S.Step(dt)
cI=cI+(dt or 0)
if cI<.05 then
return
end
cI=0
if not(S.On or aa.ShotEv.On)or aa.paused then
return
end
local iS=Dk[aa.event]and aa.inRun()and not aa.attr("Down")
local d5,ad=S.Left(),_g()
if not iS and(not d5 or d5<=0 or ad-(aa.watchAt or-99)<2)then
S.redM=nil
return
end
local nq=d5~=nil and d5>0 and d5<=S.sec+1
if not nq and not aa.ShotEarly.On then
return
end
if aa.attr("Reloading")or aa.attr("ScannerOut")or aa.attr("BrakeDown")or aa.attr("BrakeCam")or aa.attr("FightCam")or aa.attr("Down")or ad-S.at<1.5 then
return
end
local aN,AZ=aa.lastShot,aa.teamShot
if(aN and ad-aN.t<1)or(AZ and ad-AZ.t<1)then
return
end
local aM,ac=S.Pick()
local cy=S.Steady(aM,ad)and aa.ShotEarly.On
if not aM or not(nq or cy)then
return
end
local o,d=S.Clear(aM.m)
if not o and nq and d5<=S.sec and not aM.red then
for _,q in U(ac)do
o,d=S.Clear(q.m)
if o then
aM=q
break
end
end
end
if not o then
local h,r=aM.m:FindFirstChild(_0),aa.root()
if nq and h and r and aM.t>0 then
aa.walk(_x(h.Position.X,r.Position.Y,_s(aa.attr("LaneZ"))or r.Position.Z))
end
return
end
if not cy and d5>S.sec then
return
end
if S.triedM~=aM.m then
S.triedM,S.tries=aM.m,0
end
if S.tries>=3 and not(d5 and d5<=S.sec)then
return
end
S.tries=S.tries+1
S.at=ad
if aa.fire("Fire",o,d)then
S.last={m=aM.m,t=ad,tier=aM.t}
local i7=aM.red and"certain"or(aM.t>0 and"best suspect"or"nobody was flagged, most suspicious one")
bh:Add("game",_c("Auto shot%s: %s (%s%s)",d5 and _c(" with %.0f s left",d5)or"",bh:Name(aM.m),i7,aM.why and aM.t>0 and", ".._d(aM.why)or""))
if ab.Film and ab.Film.Note then
ab.Film.Note(_c("auto shot at %s, tier %d, %s left",aM.m.Name,aM.t,d5 and _c("%.0f",d5)or"?"))
end
else
S.none=true
end
end
_a(aj,aF.Heartbeat:Connect(function(dt)
local ok,e=_j(S.Step,dt)
if not ok and not S.err then
S.err=_d(e)
bh:Add("error","Auto shot: "..S.err)
end
end))
return S
end)()
aa.Pinger=(function()
local P={On=X.saved.autoPing==true,done=_q({},{__mode="k"}),since=_q({},{__mode="k"}),at=-9,fails=0,form=_s(X.saved.pingForm),n=0}
local function a0(m)
return m:FindFirstChild(_0)or m:FindFirstChild(_W)
end
local zc={
{"the passenger",function(m)
return m
end},
{"a line from the camera",function(m)
local o=_v.CurrentCamera.CFrame.Position
return o,(a0(m).Position-o).Unit
end},
{"its head",a0},
{"a spot",function(m)
return a0(m).Position
end},
{"the passenger and a spot",function(m)
return m,a0(m).Position
end},
{"its head and a spot",function(m)
return a0(m),a0(m).Position
end},
}
local function jJ(ax)
if ab.Film and ab.Film.Note then
ab.Film.Note(ax)
end
end
function P.Seen(m)
if _J(m)~=_X then
return
end
P.done[m]=true
local w=P.wait
if w and w.m==m then
P.wait,P.fails,P.n=nil,0,P.n+1
if P.form~=w.form then
P.form,X.saved.pingForm=w.form,w.form
_j(aa.SaveSettings)
bh:Add("game","Auto ping works ("..zc[w.form][1]..")")
end
jJ("ping worked with form "..w.form)
end
end
local function dT(at)
local ag,bd=nil,3
for m in _f(ab.Core.sus)do
local h=m.Parent and a0(m)
local d=h and(h.Position-at).Magnitude or 99
if d<bd then
ag,bd=m,d
end
end
return ag
end
function P.Heard(...)
local fd={}
local function jA(t,cg)
for _,v in _f(t)do
local k=_J(v)
if v==af or v==af.UserId or v==af.Name then
fd.me=true
elseif k==_X and v:IsA("Player")then
fd.other=true
elseif k==_X then
fd.m,fd.part=aa.passengerOf(v)or fd.m,v:IsA(_T)
elseif k=="Vector3"or k=="CFrame"then
fd.at=fd.at or(k=="CFrame"and v.Position or v)
elseif k==_V and cg<2 then
jA(v,cg+1)
end
end
end
jA({...},0)
local w=P.wait
local m=fd.m or(fd.at and dT(fd.at))or(w and fd.me and w.m)or nil
if not w and fd.me and not P.form then
P.next,P.off,P.fails=fd.part and 3 or(fd.m and 1)or(fd.at and 4)or 1,nil,0
jJ("my own ping came back as "..(fd.part and"a part"or(fd.m and"a passenger")or(fd.at and"a spot")or"something else"))
end
if m then
P.Seen(m)
end
end
function P.Try(m,ad)
local JC=P.form or P.next or 1
local ok,a,b=_j(zc[JC][2],m)
if not ok or a==nil then
return
end
local GC
if b~=nil then
GC=aa.fire("Ping",a,b)
else
GC=aa.fire("Ping",a)
end
if GC then
P.at,P.wait=ad,{m=m,t=ad,form=JC}
else
P.off=true
jJ("no Ping remote")
end
end
local cI=0
function P.Step(dt)
cI=cI+(dt or 0)
if cI<.2 then
return
end
cI=0
local ad=_g()
local w=P.wait
if w and ad-w.t>1.5 then
P.wait=nil
P.fails=P.fails+1
jJ("ping form "..w.form.." got no answer")
if P.form then
if P.fails>=3 then
P.form,P.next,P.fails=nil,1,0
end
else
P.next=w.form%#zc+1
if P.fails>=2*#zc then
P.off=true
bh:Add("game","Auto ping: the game answered none of the ways to ping. The film notes why, send me the films.")
end
end
end
if not P.On or P.off or P.wait or aa.paused or not aa.watching()or ad-P.at<2 or#cm:GetPlayers()<2 or aa.event=="NoShoot"or aa.event=="Krampus"then
return
end
local ag
for _,ar in U(aa.Closer.rows or{})do
local m=ar.e.key
if _J(m)==_X and m.Parent and not ar.clean and not aa.dead(m)and not P.done[m]and ar.v.final==3 and aa.Closer.pick~=m then
P.since[m]=P.since[m]or ad
if ad-P.since[m]>=1.2 and not ag then
ag={m}
end
elseif _J(m)==_X then
P.since[m]=nil
end
end
if ag then
P.Try(ag[1],ad)
end
end
_j(function()
local r=aa.remote("Ping")
if r and r:IsA("RemoteEvent")then
_a(aj,r.OnClientEvent:Connect(function(...)
_j(P.Heard,...)
end))
end
end)
_a(aj,aF.Heartbeat:Connect(function(dt)
local ok,e=_j(P.Step,dt)
if not ok and not P.err then
P.err=_d(e)
bh:Add("error","Auto ping: "..P.err)
end
end))
return P
end)()
aa.Taps=(function()
local J9=game:GetService("UserInputService")
local A={On=X.saved.autoTap~=false,brakes=0,keys=0}
local E3={"FollowerFight"}
local function jJ(ax)
if ab.Film and ab.Film.Note then
ab.Film.Note(ax)
end
end
local function x5()
return J9.TouchEnabled and not J9.MouseEnabled
end
function A.Tap(x,y)
local v=aa.vim()
if not v then
return false
end
local ok=false
if x5()then
ok=_j(function()
v:SendTouchEvent(7,0,x,y)
_S(.03)
v:SendTouchEvent(7,2,x,y)
end)
end
if not ok then
ok=_j(function()
v:SendMouseButtonEvent(x,y,0,true,game,0)
_S(.03)
v:SendMouseButtonEvent(x,y,0,false,game,0)
end)
end
return ok
end
function A.Brake()
if A.busy or not A.On or aa.attr("BrakeDown")~=true then
return
end
A.busy=true
_L(function()
local t0,n,wy=_g(),0,false
_j(function()
_S(2.2)
if ab.Film and ab.Film.Look then
_j(ab.Film.Look,"brake")
end
while A.On and aa.attr("BrakeDown")==true and _g()-t0<6 do
if not aa.paused then
local c=_v.CurrentCamera.ViewportSize/2
wy=A.Tap(c.X,c.Y)or wy
n=n+1
end
if not wy and n>=3 then
break
end
_S(.05)
end
local self=aa.attr("BrakeDown")~=true
if not self and A.On and not aa.paused then
aa.fire("Brake","Up")
end
A.brakes=A.brakes+1
jJ(_c("brake: %d taps, %s, %s",n,x5()and"touch"or"mouse",self and"got up by tapping"or"asked the game to get up"))
end)
A.busy=false
end)
end
local function cC(d)
while d and d:IsA("GuiObject")do
if not d.Visible then
return false
end
d=d.Parent
end
return true
end
function A.Prompt()
local pg=af:FindFirstChildOfClass("PlayerGui")
for _,n in U(pg and E3 or{})do
local g=pg:FindFirstChild(n)
if g and g.Enabled then
local lP
for _,d in U(g:GetDescendants())do
if d:IsA("TextLabel")and d.Name=="Letter"and d.Parent and d.Parent.Name=="Key"and#d.Text==1 and cC(d)then
return d.Text,d.Parent,g
elseif d:IsA("GuiButton")and cC(d)then
lP=lP or d
end
end
return lP and"tap"or nil,lP,g
end
end
end
function A.Fight(ad)
local au,at,o0=A.Prompt()
if o0 and not A.looked and ab.Film and ab.Film.Look then
A.looked=true
_j(ab.Film.Look,"ambush")
end
if au~=A.key then
A.key,A.keyAt=au,ad
end
if not au or ad-A.keyAt<.2 or ad-(A.pressAt or-9)<.25 then
return
end
local Ji=false
_j(function()
Ji=game:GetService("GuiService").MenuIsOpen
end)
if Ji then
return
end
A.pressAt=ad
_L(function()
local v=aa.vim()
local db
_j(function()
db=Enum.KeyCode[_P(au)]
end)
if(x5()or not db)and at and at:IsA("GuiObject")then
local p,z,rV=at.AbsolutePosition,at.AbsoluteSize,_I(0,0)
_j(function()
if not o0.IgnoreGuiInset then
rV=game:GetService("GuiService"):GetGuiInset()
end
end)
A.Tap(p.X+z.X/2+rV.X,p.Y+z.Y/2+rV.Y)
end
if v and db then
_j(function()
v:SendKeyEvent(true,db,false,game)
_S(.04)
v:SendKeyEvent(false,db,false,game)
end)
end
A.keys=A.keys+1
jJ("ambush: pressed "..au..(x5()and" by touch"or""))
end)
end
local cI=0
_a(aj,aF.Heartbeat:Connect(function(dt)
cI=cI+(dt or 0)
if cI<.04 then
return
end
cI=0
if A.On and not aa.paused and aa.inRun()then
local ok,e=_j(A.Fight,_g())
if not ok and not A.err then
A.err=_d(e)
bh:Add("error","Auto tap: "..A.err)
end
end
end))
_j(function()
_a(aj,af:GetAttributeChangedSignal("BrakeDown"):Connect(function()
_j(A.Brake)
end))
end)
_j(A.Brake)
return A
end)()
ab.System=(function()
local Y={}
local LX={
{"DETECTORS, always vote",{{"My engine (tuned)","t"},{"Experimental","x","Exp"},{"Blueprint","b","Blueprint"}}},
{"EVIDENCE, votes with facts",{{"Signals","s","Signals"},{"Photo and body check","s","Photo"}}},
{"RIVAL, earns its vote",{{"Index","i","Index"}}},
}
function Y.Of(k)
local a,n,w=0,0,0
for _,h in U({"_normal","_hard"})do
local b=ab.Score.st[k..h]
if b then
a,n,w=a+b.red+b.orange,n+b.red+b.orange+b.yellow+b.missed+b.wrong,w+b.wrong
end
end
return a,n,w
end
local function jl(q)
local g=q[3]and aa[q[3]]
if g and g.On==false then
return"switched off"
elseif q[2]=="i"then
return aa.Index.Votes()and"votes"or"silent"
elseif g and g.Rank then
return({"silent","witness","votes"})[g.Rank()]
end
return"votes"
end
function Y.Report()
local aw={}
for _,r in U(LX)do
local l={}
for _,q in U(r[2])do
local a,n,w=Y.Of(q[2])
l[#l+1]=_c("%s: %s%s",q[1],jl(q),n>0 and _c(", caught %d of %d, wrong %d",a,n,w)or"")
end
aw[#aw+1]=r[1].."\n".._h(l,"\n")
end
aw[#aw+1]="SPECIALISTS, only for one thing\nEvent engine (events), Twitcher, Copycat, Weightless Read, Frost Touch, new objects"
aw[#aw+1]="JUDGES\nJudge: "..(ab.Judge.On and"on"or"switched off")..". "..ab.Judge.Report().."\nLast seconds: picks the best suspect when time runs out."
return _h(aw,"\n\n")
end
function Y.Short()
return"JUDGE: "..ab.Judge.Report()
end
return Y
end)()
ab.Box=(function()
local B={dir="FindTheAnomalyHub/wagons",stamp=os.date("%Y%m%d_%H%M%S"),part=1,size=0,PART=450000,n=0,digest={}}
B.digestFile="FindTheAnomalyHub/digest.txt"
local function aA(v,n)
local s=_o(_d(v),"[%c|]"," ")
return#s>(n or 160)and(_r(s,1,(n or 160)-3).."...")or s
end
local function dg(de)
for _,pl in U(cm:GetPlayers())do
for _,x in U({pl.Name,pl.DisplayName,_d(pl.UserId)})do
if x and#x>=3 then
de=_o(de,(_o(x,"%p","%%%0")),pl==af and"<you>"or"<player>")
end
end
end
return de
end
function B.File()
return _c("%s/%s_%02d.txt",B.dir,B.stamp,B.part)
end
local function tJ()
if X.makefolder and X.isfolder then
for _,f in U({_1,B.dir})do
if not X.isfolder(f)then
X.makefolder(f)
end
end
end
end
local function ud(jy,ax,kK)
if not X.writefile then
return false
end
local ok,tP=_j(function()
return X.isfile~=nil and X.isfile(jy)
end)
if ok and tP then
if X.appendfile and not B.noAppend then
if _j(X.appendfile,jy,ax)then
return true
end
B.noAppend=true
end
if not kK then
local Fu,e2=_j(X.readfile,jy)
if not Fu or _z(e2)~=_Z then
return false
end
kK=e2..ax
end
end
return _j(X.writefile,jy,kK or ax)
end
function B.Put(ax)
if not X.writefile then
return
end
ax=dg(ax).."\n"
if B.size>0 and B.size+#ax>B.PART then
B.part,B.size=B.part+1,0
end
_j(tJ)
if B.size==0 then
ud(B.dir.."/index.txt",_c("%s_%02d.txt\n",B.stamp,B.part))
end
B.size=B.size+#ax
ud(B.File(),ax)
end
function B.Event(ax)
local r=ab.Ledger and ab.Ledger.cur
if not r or r.closed then
return
end
r.log=r.log or{}
local l=r.log[#r.log]
ax=aA(ax,150)
if l and l.s==ax then
l.n=l.n+1
elseif#r.log<160 then
r.log[#r.log+1]={t=_g(),s=ax,n=1}
end
end
local function yp(v)
return _c("%.3g",v)
end
local function tD(t,DG,KK)
local aw,bo={},0
for _,v in U(t)do
bo=bo+#v+1
if bo>(KK or 1800)then
aw[#aw+1]="+"..(#t-#aw).." more"
break
end
aw[#aw+1]=v
end
return _h(aw,DG or" ; ")
end
local function Hb(m)
local bQ,j7={},{}
_j(function()
for _,c in U(m:GetChildren())do
if c:IsA(_Y)or c:IsA("Accessory")then
bQ[#bQ+1]=c.Name
end
end
for k,v in _f(m:GetAttributes())do
if k~=_4 and k~="IdleAnim"then
j7[#j7+1]=k.."="..aA(v,24)
end
end
end)
_t(bQ)
_t(j7)
return _h(bQ,","),_h(j7,",")
end
function B.Look(m,p)
if not p.props and m.Parent then
p.props,p.attrs=Hb(m)
end
end
local function yW(c)
return _c("%02x%02x%02x",_p(c.R*255+.5),_p(c.G*255+.5),_p(c.B*255+.5))
end
local function yl(m)
local aw,o2={},{}
for _,d in U(m:GetDescendants())do
local ok,v=_j(function()
if _b(d.Name,"FTAHub",1,true)or d:IsA("Highlight")then
return nil
elseif d:IsA(_T)then
local z=d.Size
local r=_c("%s %.2f,%.2f,%.2f %s %s t%.2g",d.ClassName,z.X,z.Y,z.Z,yW(d.Color),d.Material.Name,d.Transparency)
return d:IsA("MeshPart")and(r.." "..(_i(_d(d.TextureID),"%d+")or""))or r
elseif d:IsA("Decal")then
return _c("%s %s %s t%.2g",d.ClassName,_i(_d(d.Texture),"%d+")or"",d.Face.Name,d.Transparency)
elseif d:IsA(_3)then
return _c("Mesh %.2f,%.2f,%.2f",d.Scale.X,d.Scale.Y,d.Scale.Z)
elseif d:IsA("TextLabel")then
return"Text "..aA(d.Text,40)
elseif d:IsA(_2)or d:IsA("Light")or d:IsA("Beam")or d:IsA("Trail")or d:IsA("Fire")then
return d.ClassName..(d.Enabled and" on"or" off")
elseif d:IsA("Sound")then
return"Sound "..(_i(_d(d.SoundId),"%d+")or"")
elseif d:IsA("Motor6D")then
local a,b=d.C0.Position,d.C1.Position
return _c("Joint %.2f,%.2f,%.2f/%.2f,%.2f,%.2f",a.X,a.Y,a.Z,b.X,b.Y,b.Z)
elseif d:IsA(_Y)or d:IsA("Accessory")or d:IsA("Folder")then
return d.ClassName
end
end)
if ok and v then
local at={}
_j(function()
for k,x in _f(d:GetAttributes())do
at[#at+1]=k.."="..(_z(x)=="number"and yp(x)or aA(x,20))
end
end)
if#at>0 then
_t(at)
v=v.." {".._h(at,",").."}"
end
local bD,u=d.Name,d.Parent
while u and u~=m do
bD,u=u.Name.."/"..bD,u.Parent
end
o2[bD]=(o2[bD]or 0)+1
aw[o2[bD]>1 and(bD.."#"..o2[bD])or bD]=v
end
end
return aw
end
B.PartsOf,B.Scrub,B.Append=yl,dg,ud
function B.Parts(r)
if r.n<1 or not(ab.WagonRec and ab.WagonRec.on)then
return
end
local FC,kM,d9,n={},{},{},0
for m,p in _f(r.ms)do
if m.Parent and not p.deadAt then
local ok,l=_j(yl,m)
if ok then
FC[p],n=l,n+1
for k,v in _f(l)do
kM[k]=kM[k]or{}
kM[k][v],d9[k]=(kM[k][v]or 0)+1,(d9[k]or 0)+1
end
end
end
end
if n<3 then
return
end
for p,l in _f(FC)do
local dK=p.odd or{}
p.odd=dK
for k,v in _f(l)do
if kM[k][v]<=_e(1,_p(d9[k]/3))and(d9[k]>=3 or kM[k][v]==1)then
dK[k.."="..v]=true
end
end
for k,c in _f(d9)do
if c>=n-1 and c>=3 and not l[k]then
dK["no "..k]=true
end
end
end
end
local function zK(r,m,p,t0,f9)
local L=ab.Ledger
local t=r.tShot or _g()
local Bk=p.truth or"?"
local lX={}
for _,k in U(L.ENG)do
local v=L.At(p,k,t)
local cY=v>0 and L.First(p,k,v)
lX[#lX+1]=_P(k)..v..(cY and _c("@%.1f",cY-t0)or"")
end
B.Look(m,p)
local aw={_c("P|%s|%s|idle=%s|anim=%s|props=%s|attrs=%s|%s",p.name,Bk,aA(p.idle),aA(p.anim),p.props or"",p.attrs or"",_h(lX," "))}
for _,k in U(L.ENG)do
local w=p.why and p.why[k]
if w then
aw[#aw+1]=" "..k..": "..aA(w,200)
end
end
local BP,G,C,E=aa.Blueprint,aa.Signals,ab.Core,aa.Exp
local bU={}
if BP and BP.Clues then
local cl,s=BP.Clues(m)
if#cl>0 then
aw[#aw+1]=" bp: "..tD(cl)
for _,c in U(cl)do
bU[#bU+1]="bp "..(_i(c,"^(.-):[^:]*$")or c)
end
end
if s then
local dv,ch,at={},{},{}
for k,d in _f(s.devs or{})do
dv[#dv+1]=k.."="..aA(d.sig,40)
end
for k,c in _f(s.chg or{})do
ch[#ch+1]=_c("%s x%d back%d last=%s @%.1f",k,c.n,c.back,aA(c.to,24),(c.t or t0)-t0)
end
for nm,aZ in _f(s.propInfo or{})do
local q=aZ.rel and BP.quat(aZ.rel)
at[#at+1]=nm..">".._d(aZ.att)..(q and _c("[%.2f,%.2f,%.2f,%.2f|%.2f,%.2f,%.2f]",q[1],q[2],q[3],q[4],aZ.rel.Position.X,aZ.rel.Position.Y,aZ.rel.Position.Z)or"")
end
for i,hC in U({dv,ch,at})do
if#hC>0 then
_t(hC)
aw[#aw+1]=({" dv: "," ch: "," grip: "})[i]..tD(hC)
end
end
aw[#aw+1]=_c(" play: %s x%s",_d(s.inm),s.spd and yp(s.spd)or"?")
end
end
local s=G and(G.sus[m]or G.gone[m])
if p.odd and next(p.odd)then
local od={}
for k in _f(p.odd)do
od[#od+1]=k
if Bk=="A"and#od<=6 then
bU[#bU+1]="part ".._o(k,"=.*$","")
end
end
_t(od)
aw[#aw+1]=" odd: "..tD(od," ; ",2200)
end
if s then
local uP,sg=G.keysOf(s),{}
for k,e in _f(s.keys)do
sg[#sg+1]=_c("%s @%.1f%s%s",k,e.t0-t0,e.n>1 and(" x"..e.n)or"",(uP[k]or 1)>1 and(" shared"..uP[k])or" ONLY")
if(uP[k]or 1)==1 then
bU[#bU+1]="sg "..k
end
end
if#sg>0 then
_t(sg)
aw[#aw+1]=" sg: "..tD(sg," ; ",2600)
end
end
for AE,st in _f({core=C and(C.sus[m]or C.gone[m]),exp=E and(E.sus[m]or E.gone[m])})do
local rk,fk={},{}
for k,w in _f(st.whys or{})do
rk[#rk+1]=k.."="..aA(w,60)
if Bk=="A"and AE=="core"then
bU[#bU+1]="yours "..k
end
end
if#rk>0 then
_t(rk)
aw[#aw+1]=" "..AE..": "..tD(rk)
end
if AE=="core"then
for f,v in _f(st.f or{})do
local kv=f.."="..yp(v[2])..(v[1]~=v[2]and(".."..yp(v[1]))or"")
if not f9[kv]then
fk[#fk+1]=kv
end
end
if#fk>0 then
_t(fk)
aw[#aw+1]=" m: "..tD(fk," ",2600)
end
end
end
return _h(aw,"\n"),bU,_h(lX," ")
end
function B.Write(r)
if r.boxed or not(ab.WagonRec and ab.WagonRec.on)or r.n<1 then
return
end
r.boxed=true
B.n=B.n+1
local t0=_e(r.t0,(aa.watchAt and aa.watchAt>=r.t0 and aa.watchAt<=(r.tShot or _g()))and aa.watchAt or r.t0)
local bX=as.caseSeen and r.doneAt and _k((as.caseSeenAt or-99)-r.doneAt)<6 and as.caseSeen.name or""
local aG={_c("== W|%d|wagon=%s|time=%s|mode=%s|event=%s|n=%d|anomaly=%s|case=%s|by=%s|after=%s|result=%s",B.n,_d(r.no or"?"),_d(r.at),_d(c7.mode or aa.attr("Difficulty")),_d(r.event or"Off"),r.n,
r.x and r.ms[r.x].name or"unknown",bX,_d(r.how or"?"),r.tShot and _c("%.1f",r.tShot-t0)or"?",_d(r.result or"none"))}
local lQ={}
for m,p in _f(r.ms)do
if r.wrong[m]then
lQ[#lQ+1]=p.name.." by ".._d(p.how)
end
end
if#lQ>0 then
aG[#aG+1]="wrong shots: ".._h(lQ,", ")
end
local cW={}
for m,p in _f(r.ms)do
cW[#cW+1]={m=m,p=p}
end
_t(cW,function(a,b)
local x,y=a.m==r.x,b.m==r.x
if x~=y then
return x
end
return a.p.name<b.p.name
end)
local f9,cn,C={},{},ab.Core
for _,o in U(cW)do
local st=C and(C.sus[o.m]or C.gone[o.m])
for f,v in _f(st and st.f or{})do
local t=f.."="..yp(v[2])..(v[1]~=v[2]and(".."..yp(v[1]))or"")
cn[t]=(cn[t]or 0)+1
end
end
local cl={}
for t,c in _f(cn)do
if c>=3 and c>=.6*r.n then
f9[t]=c
cl[#cl+1]=t
end
end
if#cl>0 then
_t(cl)
aG[#aG+1]="C|"..tD(cl," ",6000)
end
for i,o in U(cW)do
local ok,jh,bU,lX=_j(zK,r,o.m,o.p,t0,f9)
aG[#aG+1]=ok and jh or("P|"..o.p.name.."|error ".._d(jh))
if ok and(o.m==r.x or r.wrong[o.m])then
if o.p.mute then
bU[#bU+1]="MUTED by "..o.p.mute
end
for _,c in U(aa.Photo.Clues(o.m))do
bU[#bU+1]="ph "..c
end
local Hg=r.wrong[o.m]and"WRONG"or(_b(_d(r.result),"^found")and"OK"or _P(_d(r.result or"none")))
if o.p.hush then
bU[#bU+1]="silenced clue"
end
local fQ,t={},r.tShot or _g()
for _,k in U({"f","t","x","b","s","i"})do
local w=o.p.why and o.p.why[k]
if w then
fQ[#fQ+1]=(k=="f"and"said"or(k=="s"and o.p.photo and"photo"or k)).."="..aA(w,k=="f"and 80 or 56)
end
end
local tw=aa.Body.Note(o.m)
if tw then
fQ[#fQ+1]=tw
end
local mo=aa.Body.Out(o.m)
if mo then
fQ[#fQ+1]="moved: "..mo
end
if o.m==r.x then
for _,q in U(cW)do
local f=q.m~=o.m and ab.Ledger.At(q.p,"f",t)or 0
if f>=1 and#fQ<12 then
local at=ab.Ledger.First(q.p,"f",f)
fQ[#fQ+1]=_c("ALSO %s F%d%s %s",aA(q.p.anim,18),f,at and _c("@%.1f",at-t0)or"",aA(q.p.why and q.p.why.f or"?",60))
end
end
end
_j(B.Brief,Hg,r,o.p,_c("%s shot@%s by %s n%d",_d(lX),r.tShot and _c("%.1f",r.tShot-t0)or"?",_d(o.p.how or r.how or"?")=="you"and"you"or aA(_d(o.p.how or r.how or"?"),10),r.n),bU,o.m==r.x and bX or"",_h(fQ," ; "))
end
if ok and i==1 and r.x then
local d=_c("%d|%s|%s|%s|%s/%s|%s|%s|%s",B.n,_d(c7.mode or"?"),_d(r.event or"Off"),_d(r.result or"none"),aA(o.p.idle,20),aA(o.p.anim,24),bX,lX,tD(bU,", ",420))
_a(B.digest,d)
_j(tJ)
ud(B.digestFile,dg(d).."\n")
end
end
if r.log and#r.log>0 then
local ev={}
for i,l in U(r.log)do
ev[i]=_c("%.1f %s%s",l.t-t0,l.s,l.n>1 and(" x"..l.n)or"")
end
aG[#aG+1]="R|".._h(ev,"\nR|")
end
B.Put(_h(aG,"\n"))
end
function B.ClearBrief()
B.brief={}
if X.writefile then
X.writefile("FindTheAnomalyHub/brief.txt","")
end
end
function B.Brief(mk,r,p,lX,bU,bX,fQ)
local e=_c("%s #%s %s/%s %s/%s %s%s | %s",mk,_d(r.no or"?"),_d(c7.mode or"?"),_d(r.event or"Off"),aA(p.idle,14),aA(_o(_d(p.anim),"Idle_",""),14),bX~=""and(bX.." ")or"",lX,tD(bU,", ",mk=="OK"and 90 or 260))
if fQ and fQ~=""then
e=e.." | ".._r(fQ,1,mk=="OK"and 260 or 620)
end
e=e.." ["..d0[1][1].."]"
B.brief=B.brief or{}
_j(function()
if#B.brief==0 and X.isfile and X.isfile("FindTheAnomalyHub/brief.txt")then
for l in _F(X.readfile("FindTheAnomalyHub/brief.txt"),"[^\n]+")do
B.brief[#B.brief+1]=l
end
end
end)
B.brief[#B.brief+1]=dg(e)
while#B.brief>60 do
_u(B.brief,1)
end
_j(function()
tJ()
X.writefile("FindTheAnomalyHub/brief.txt",_h(B.brief,"\n"))
end)
end
function B.Short()
B.brief=B.brief or{}
_j(function()
if#B.brief==0 then
for l in _F(X.readfile("FindTheAnomalyHub/brief.txt"),"[^\n]+")do
B.brief[#B.brief+1]=l
end
end
end)
local BP=aa.Blueprint
local aw={d0[1][1].." short report","FILMS: "..ab.Film.Status(),_r(ab.Score:Report(),1,3400),ab.Score:Extra(),ab.Score:Full(),"INDEX: ".._r(_o(aa.Index.Report(),"\n"," "),1,1800),aa.Index.Notes(),ab.System.Short(),aa.EvEngine.Tested(),_c("template: %s, own props %d, blueprint errors %d %s",_d(BP.tplFrom or"none"),BP.ownProps or 0,BP.fail or 0,aA(BP.lastFail or"",90)),"exp error: "..aA(aa.Exp.err or"none",90),"photo: ".._r(_o(aa.Photo.Report(),"\n"," "),1,260)}
local bo=#_h(aw,"\n")
for K1=1,2 do
for i=#B.brief,1,-1 do
local l=B.brief[i]
if(_r(l,1,2)=="OK")==(K1==2)and bo+#l+1<=22000 then
aw[#aw+1],bo=l,bo+#l+1
end
end
end
for i,l in U(aa.Body.Moves())do
if bo+#l+8<=26000 then
aw[#aw+1],bo=(i==1 and"HOW NORMAL PASSENGERS MOVE\n"or"")..l,bo+#l+30
end
end
return dg(_h(aw,"\n"))
end
function B.Digest()
local ac={}
_j(function()
if X.isfile and X.isfile(B.digestFile)then
for l in _F(X.readfile(B.digestFile),"[^\n]+")do
ac[#ac+1]=l
end
end
end)
if#ac==0 then
ac=B.digest
end
local aw={}
for i=_e(1,#ac-249),#ac do
aw[#aw+1]=ac[i]
end
return aw
end
function B.Summary()
local bi={"Find the Anomaly Hub "..d0[1][1].." · learning summary","#SCORE\n"..ab.Score:Report(),"#TOGETHER\n"..ab.Fuse.Report(),"#BLUEPRINT\n"..aa.Blueprint.Report(),
"#SIGNALS\n"..aa.Signals.Report().."\n".._h(aa.Signals.Top(40),"\n"),"#EXPERIMENTAL\n"..aa.Exp.Report(),"#SYSTEM\n"..ab.System.Report().."\n"..ab.System.Short(),"#INDEX\n"..aa.Index.Report().."\n"..aa.Index.Notes(),"#YOURENGINE\n"..ab.Core.Report().."\n"..ab.Core.RuleReport(60),
"#ANOMALIES number|mode|event|result|idle/animation|name|tiers|clues\n".._h(B.Digest(),"\n")}
return dg(_h(bi,"\n\n"))
end
function B.Files()
local aV,d9={},{}
local function b4(nm)
if nm and not d9[nm]then
d9[nm]=true
aV[#aV+1]=B.dir.."/"..nm
end
end
_j(function()
for nm in _F(X.readfile(B.dir.."/index.txt"),"[^\n]+")do
b4(nm)
end
end)
_j(function()
for _,f in U(X.listfiles(B.dir))do
b4(_i(f,"(%d+_%d+_%d+%.txt)$"))
end
end)
_t(aV)
return aV
end
return B
end)()
ab.Zip=(function()
local Z={SET={}}
do
local n=0
for b=33,126 do
local c=string.char(b)
if not _b("\\`*_~<>&|",c,1,true)then
Z.SET[n],n=c,n+1
end
end
end
local SQ,ST={},{}
do
local t={[0]=1,2,3,6,10,16,27,45,73,120,194,310,488,747,1101,1546,2047,2549,2994,3348,3607,3785,3901,3975,4024,4050,4068,4079,4085,4089,4092,4093,4094}
for d=-2047,2047 do
local u=d+2048
local i,w=_p(u/128),u%128
SQ[d]=_p((t[i]*(128-w)+(t[i+1]or 4094)*w+64)/128)
end
local at=0
for x=-2047,2047 do
for i=at,SQ[x]do
ST[i]=x
end
at=_e(at,SQ[x]+1)
end
for i=at,4095 do
ST[i]=2047
end
end
local fg,N=_p,8
local Kd={}
for i=0,30 do
Kd[i]=_e(i+1.5,2)
end
local Ga={}
for c=0,255 do
local g,ma,k={},1,128
for _=1,8 do
local b=fg(c/k)%2
g[ma],ma,k=b,ma*2+b,k/2
end
Ga[c]=g
end
function Z.Model()
local M7=1048573
local M={t={},w={}}
local t,W=M.t,M.w
local c1,c2,c3,c4,c5,c6,yW,wd=0,0,0,0,0,0,0,0
local h,s,ix={},{},{}
for i=1,N do
h[i],s[i],ix[i]=0,0,0
end
local ma,w,pr,ak=1,nil,2048,0
local q1,bo,aC,eb,hb,fF,cy={},0,{},0,0,nil,{}
for i=0,40 do
cy[i]=49152
end
local function Cr()
local a=c1+256*c2
h[1]=(c1+1)*512*3
h[2]=(a*512+77003)*5%1000003*7
h[3]=(a*263+c3*70001+11)%1000003*512
h[4]=((a*263+c3*70001)%1000003*271+c4*3+13)%1000003*512
h[5]=((((a*263+c3*70001)%1000003*271+c4)%1000003*277+c5)%1000003*281+c6+17)%1000003*512
h[6]=(wd*7+19+ak*1009)%1000003*512
h[7]=((ak*64+_l(yW,63))*401+23)%1000003*512
end
Cr()
function M.p()
w=W[ak*256+ma]
if not w then
w={14000,14000,16000,16000,20000,16000,8000,16000}
W[ak*256+ma]=w
end
local qq=0
for i=1,N-1 do
local k=(h[i]+ma*37*i)%M7
ix[i]=k
local v=t[k]
local q=v and ST[fg((v%65536)/16)]or 0
s[i]=q
qq=qq+q*w[i]
end
s[N]=0
if fF then
local q=ST[fg(cy[hb]/16)]
s[N]=fF[ma]==1 and q or fF[ma]==0 and-q or 0
qq=qq+s[N]*w[N]
end
qq=fg(qq/65536)
pr=SQ[qq>2047 and 2047 or qq<-2047 and-2047 or qq]
return pr<1 and 1 or pr>4094 and 4094 or pr
end
function M.up(DJ)
local e=(DJ*4095-pr)*10
for i=1,N do
w[i]=w[i]+fg((s[i]*e+8192)/16384)
end
if fF and fF[ma]then
local b6=fF[ma]==DJ
cy[hb]=cy[hb]+fg(((b6 and 65535 or 0)-cy[hb])/64)
if not b6 then
fF,hb=nil,0
end
end
for i=1,N-1 do
local k=ix[i]
local v=t[k]or 32768
local n=fg(v/65536)
local p=v%65536
p=p+fg((DJ*65535-p)/Kd[n])
t[k]=(n<30 and n+1 or 30)*65536+p
end
ma=ma*2+DJ
end
function M.byte(c)
if c==10 then
yW,ak,wd=0,0,0
else
yW=yW+1
if yW==1 then
ak=c%32
end
if(c>=48 and c<=57)or(c>=65 and c<=90)or(c>=97 and c<=122)then
wd=(wd*271+c)%1000003
elseif c~=46 then
wd=c
end
end
c6,c5,c4,c3,c2,c1=c5,c4,c3,c2,c1,c
ma=1
bo=bo+1
q1[bo]=c
if eb>0 and q1[eb]==c then
eb,hb=eb+1,hb<40 and hb+1 or 40
else
eb,hb=0,0
end
local au=((((c1*263+c2)*263+c3)*263+c4)%1000003*263+c5)%1000003
if eb==0 and aC[au]then
eb,hb=aC[au],0
while hb<40 and q1[eb-1-hb]==q1[bo-hb]and eb-1-hb>0 do
hb=hb+1
end
if hb<5 then
eb,hb=0,0
end
end
aC[au]=bo+1
fF=eb>0 and Ga[q1[eb]]or nil
Cr()
end
return M
end
function Z.Encoder()
local E={out={},n=0}
local M=Z.Model()
local a,b,aw=0,4294967295,E.out
local function DJ(y)
local p=M.p()
local r=b-a
local hZ=a+fg(r/4096)*p+fg((r%4096)*p/4096)
if y==1 then
b=hZ
else
a=hZ+1
end
M.up(y)
while fg(a/16777216)==fg(b/16777216)do
E.n=E.n+1
aw[E.n]=fg(b/16777216)
a,b=(a%16777216)*256,(b%16777216)*256+255
end
end
function E.byte(c)
local k=128
for _=1,8 do
DJ(fg(c/k)%2)
k=k/2
end
M.byte(c)
end
function E.close()
for _=1,4 do
E.n=E.n+1
aw[E.n]=fg(a/16777216)
a=(a%16777216)*256
end
end
return E
end
function Z.Text(FW,jt)
local aw,cQ={},{}
for i=1,#FW,4 do
local v=0
for k=0,3 do
v=v*256+(FW[i+k]or 0)
end
local d={}
for k=5,1,-1 do
d[k],v=Z.SET[v%85],fg(v/85)
end
cQ[#cQ+1]=_h(d)
if#cQ*5>=jt then
aw[#aw+1],cQ=_h(cQ),{}
end
end
if#cQ>0 then
aw[#aw+1]=_h(cQ)
end
return aw
end
return Z
end)()
ab.Film=(function()
local hB=game:GetService("HttpService")
local K={On=X.saved.filmOn~=false,st=_q({},{__mode="k"}),dir="FindTheAnomalyHub/film",tail={},rate=1/30,cost=0,saved=0,bad=0,PART=300000,KEEP={bad=12,ok=8}}
local xT={{_U},{"LowerTorso",_U},{_W,"LowerTorso"},{_0,_W},{"LeftUpperArm",_W},{"LeftLowerArm","LeftUpperArm"},{"LeftHand","LeftLowerArm"},{"RightUpperArm",_W},{"RightLowerArm","RightUpperArm"},{"RightHand","RightLowerArm"},{"LeftUpperLeg","LowerTorso"},{"LeftLowerLeg","LeftUpperLeg"},{"LeftFoot","LeftLowerLeg"},{"RightUpperLeg","LowerTorso"},{"RightLowerLeg","RightUpperLeg"},{"RightFoot","RightLowerLeg"}}
local eL={}
for _,j in U(xT)do
eL[j[1]]=true
end
local L7={"LeftHand","RightHand",_W,_0}
local Im,AT={},0
for b=35,126 do
if b~=92 and b~=124 then
Im[AT],AT=string.char(b),AT+1
end
end
K.ABC,K.BASE=Im,AT
local Ma=AT*AT
local function wC(v)
v=_B(_p(v+.5),0,Ma-1)
return Im[_p(v/AT)]..Im[v%AT]
end
local function aA(v,n)
return _r((_o(_d(v),"[%c|~]"," ")),1,n or 60)
end
local function bW(s,ax)
if#s.ev<220 then
s.ev[#s.ev+1]={_g(),ax}
end
end
local function IZ(s,c,v)
if s.n<6000 then
s.n=s.n+1
s.keys[s.n]={c.id,v}
else
s.full=true
end
end
local function dT(c,a,b)
local w=b[1]-a[1]
for _,q in U(c.buf)do
local u=w>0 and(q[1]-a[1])/w or 0
for i=2,7 do
if _k(a[i]+(b[i]-a[i])*u-q[i])>(i<5 and 1.5 or .03)then
return false
end
end
end
return true
end
local function HC(s,c,ad,cf)
local x,y,z=cf:ToEulerAnglesXYZ()
local p=cf.Position
local v={ad,_C(x),_C(y),_C(z),p.X,p.Y,p.Z}
local e2=c.last
c.last=v
if not c.from then
c.from,c.buf=v,{}
IZ(s,c,v)
return
end
local xd=false
for i=2,4 do
xd=xd or _k(v[i]-e2[i])>90
end
if xd then
if e2~=c.from then
IZ(s,c,e2)
end
IZ(s,c,v)
c.from,c.buf=v,{}
elseif not dT(c,c.from,v)then
IZ(s,c,e2)
c.from,c.buf=e2,{}
elseif#c.buf>=12 then
_u(c.buf,ad%2<1 and 2 or 5)
end
c.buf[#c.buf+1]=v
end
local function JE(s)
for _,c in U(s.ch)do
if c.last and c.last~=c.from then
IZ(s,c,c.last)
c.from,c.buf=c.last,{}
end
end
end
local function bQ(s,m)
for _,d in U(m:GetDescendants())do
if#s.ch>=28 then
break
end
if d:IsA(_T)and not s.has[d]and not(d.Parent==m and eL[d.Name])and _r(d.Name,1,3)~="FTA"then
local up=d.Parent
while up and up~=m and not(up:IsA(_Y)or up:IsA("Accessory"))do
up=up.Parent
end
if up and up~=m then
local ag,bd
for _,n in U(L7)do
local h=m:FindFirstChild(n)
local g=h and(h.Position-d.Position).Magnitude
if g and(not bd or g<bd)then
ag,bd=h,g
end
end
if ag then
s.has[d]=true
s.ch[#s.ch+1]={id=#s.ch+1,d=d,up=ag}
local z,k=d.Size,d.Color
s.props[#s.props+1]=_c("%d~%s~%s~%s~%s~%.3f,%.3f,%.3f~%02x%02x%02x~%.2f~%s",#s.ch,aA(up.Name,30),aA(d.Name,30),d.ClassName,ag.Name,z.X,z.Y,z.Z,_p(k.R*255),_p(k.G*255),_p(k.B*255),d.Transparency,d:IsA("MeshPart")and aA(d.MeshId,60)or"")
end
end
end
end
end
local function JZ(m,ad)
local s={t0=ad,ch={},has=_q({},{__mode="k"}),keys={},n=0,ev={},cons={},props={},sizes={},look=0,snap={}}
for i in U(xT)do
s.ch[i]={id=i}
end
s.idle,s.anim=m:GetAttribute(_4),m:GetAttribute("IdleAnim")
local function on(bM,fn)
s.cons[#s.cons+1]=bM:Connect(function(...)
if not s.done then
_j(fn,...)
end
end)
end
_j(on,m.DescendantAdded,function(d)
if not d:IsA("Highlight")and _r(d.Name,1,3)~="FTA"then
s.dirty=true
bW(s,"+"..d.ClassName.."~"..aA(d.Name).."~"..aA(d.Parent and d.Parent.Name or"")..(d:IsA("Decal")and"~"..aA(d.Texture)or d:IsA("Sound")and"~"..aA(d.SoundId)or""))
if d:IsA("Sound")then
on(d.Played,function()
bW(s,"S~"..aA(d.Name).."~"..aA(d.SoundId))
end)
end
end
end)
_j(on,m.DescendantRemoving,function(d)
if not d:IsA("Highlight")and _r(d.Name,1,3)~="FTA"and m.Parent then
bW(s,"-"..d.ClassName.."~"..aA(d.Name).."~"..aA(d.Parent and d.Parent.Name or""))
end
end)
_j(function()
local ac={m}
for _,d in U(m:GetDescendants())do
if d:IsA(_Y)then
ac[#ac+1]=d
elseif d:IsA("Sound")then
if d.IsPlaying then
bW(s,"S~"..aA(d.Name).."~"..aA(d.SoundId))
end
_j(on,d.Played,function()
bW(s,"S~"..aA(d.Name).."~"..aA(d.SoundId))
end)
end
end
for _,d in U(ac)do
for k,v in _f(d:GetAttributes())do
bW(s,"@"..(d==m and""or aA(d.Name)).."~"..aA(k).."~".._z(v).."~"..aA(v))
end
_j(on,d.AttributeChanged,function(k)
local v=d:GetAttribute(k)
bW(s,"@"..(d==m and""or aA(d.Name)).."~"..aA(k).."~".._z(v).."~"..aA(v))
end)
end
local h9=m:FindFirstChildOfClass("Humanoid")
local an=h9 and h9:FindFirstChildOfClass("Animator")
if an then
_j(on,an.AnimationPlayed,function(tr)
bW(s,_c("A~%s~%.2f",aA(tr.Animation and tr.Animation.AnimationId or"?"),tr.Speed))
end)
end
end)
return s
end
function K.Drop(m,s)
s.done=true
for _,c in U(s.cons or{})do
_j(function()
c:Disconnect()
end)
end
K.st[m]=m.Parent and{done=true}or nil
end
local function EP(s,m)
local function nX(au,v)
if s.snap[au]~=v then
if s.snap[au]~=nil or au=="refl"then
bW(s,"="..au.."~"..(s.snap[au]or"")..">"..v)
end
s.snap[au]=v
end
end
local n,kG=0,{}
for _,d in U(m:GetDescendants())do
if n<90 then
local bq=d.Parent and aA(d.Parent.Name,20).."/"..aA(d.Name,24)
if bq then
kG[bq]=(kG[bq]or 0)+1
bq=kG[bq]>1 and bq.."#"..kG[bq]or bq
end
if d:IsA(_T)then
n=n+1
local z,k=d.Size,d.Color
nX(bq,_c("%.2f,%.2f,%.2f,%02x%02x%02x,%.2f",z.X,z.Y,z.Z,_p(k.R*255),_p(k.G*255),_p(k.B*255),d.Transparency))
elseif d:IsA("Decal")then
nX(bq,aA(d.Texture)..","..d.Face.Name..",".._c("%.2f",d.Transparency))
elseif d:IsA(_3)then
nX(bq,_c("%.2f,%.2f,%.2f",d.Scale.X,d.Scale.Y,d.Scale.Z))
elseif d:IsA("TextLabel")then
nX(bq,aA(d.Text,80))
end
end
end
local rf=_v.CurrentCamera and _v.CurrentCamera:FindFirstChild("Reflections")
local c=rf and rf:FindFirstChild(m.Name)
local h,b,r=c and c:FindFirstChild(_0),m:FindFirstChild(_0),c and c:FindFirstChild(_U)
local bq=m:FindFirstChild(_U)
if h and b and r and bq then
local x,y=r.CFrame:ToObjectSpace(h.CFrame):ToEulerAnglesXYZ()
local u,w=bq.CFrame:ToObjectSpace(b.CFrame):ToEulerAnglesXYZ()
nX("refl",_c("%d,%d",_p(_C(x-u)/8+.5)*8,_p(_C(y-w)/8+.5)*8))
else
nX("refl",c and"part"or"none")
end
end
local function lj(t)
_t(t)
return t[_N(#t/2)]or 0
end
function K.Step(dt)
local ad=_g()
K.dt=_e(K.dt or 0,dt or 0)
if ad-(K.swept or 0)>15 then
K.swept=ad
for m,s in _f(K.st)do
if m.Parent then
s.gone=nil
else
s.gone=s.gone or ad
if ad-s.gone>90 then
K.Drop(m,s)
end
end
end
end
if(dt or 0)>.12 then
K.tail[#K.tail+1]={ad,"lag~".._c("%.2f",dt)}
end
if not K.On or not ab.Enabled or not X.writefile or not aa.inRun()or ad-(K.at or-9)<K.rate then
return
end
K.frames,K.sum=(K.frames or 0)+1,(K.sum or 0)+_l(ad-(K.at or ad),1)
K.at=ad
local ac,dx,dy,dz={},{},{},{}
for _,m in U(ab.Core.passengers())do
local bF=m.Parent and m:FindFirstChild(_U)
if bF and#ac<16 then
local s=K.st[m]
if not s then
s=JZ(m,ad)
s.home=bF.CFrame
K.st[m]=s
end
if not s.done then
ac[#ac+1]={s,m,bF}
local by=bF.Position-s.home.Position
dx[#dx+1],dy[#dy+1],dz[#dz+1]=by.X,by.Y,by.Z
end
end
end
if#ac==0 then
return
end
local be=_x(lj(dx),lj(dy),lj(dz))
K.turn=(K.turn or 0)+1
for i,q in U(ac)do
local s,m,bF=q[1],q[2],q[3]
local w=aa.watchAt or 0
if w>s.t0+15 and s.cut~=w then
s.cut,s.keys,s.n,s.full=w,{},0,nil
for _,c in U(s.ch)do
c.from,c.last,c.buf=nil,nil,nil
end
s.t1=ad
end
if ad-(s.t1 or s.t0)<170 then
if ad-s.look>.5 and(K.turn+i)%4==0 then
s.look=ad
_j(EP,s,m)
if not s.first or s.dirty then
s.first,s.dirty=true,nil
_j(bQ,s,m)
end
end
for n,c in U(s.ch)do
local j=xT[n]
if n==1 then
HC(s,c,ad,bF.CFrame-be)
elseif j then
local a,b=m:FindFirstChild(j[2]),m:FindFirstChild(j[1])
if a and b then
HC(s,c,ad,a.CFrame:ToObjectSpace(b.CFrame))
end
elseif c.d.Parent and c.up.Parent then
HC(s,c,ad,c.up.CFrame:ToObjectSpace(c.d.CFrame))
end
end
end
end
local bj=_v.CurrentCamera
if bj and ad-(K.camAt or 0)>.1 then
K.camAt=ad
local p,l=bj.CFrame.Position-be,bj.CFrame.LookVector
local o=K.cam
if not o or(o[1]-p).Magnitude>.3 or o[2]:Dot(l)<.9995 then
K.cam={p,l}
K.tail[#K.tail+1]={ad,_c("c~%.1f,%.1f,%.1f,%.2f,%.2f,%.2f",p.X,p.Y,p.Z,l.X,l.Y,l.Z)}
end
end
if ad-(K.timeAt or 0)>=1 then
K.timeAt=ad
local d5=aa.timeLeft()
K.tail[#K.tail+1]={ad,_c("t~%s~%s~%s",d5 and _c("%.1f",d5)or"?",aA(aa.event or"Off"),aA(aa.attr("Phase")or"?"))}
while#K.tail>0 and(ad-K.tail[1][1]>200 or#K.tail>2600)do
_u(K.tail,1)
end
end
K.cost=K.cost*.95+.05*(_g()-ad)
K.rate=K.cost>.0025 and 1/8 or K.cost>.001 and 1/15 or 1/30
end
local function kF(aw,a0,t,DG)
local cQ,bo={},0
for _,v in U(t)do
if bo+#v>900 and bo>0 then
aw[#aw+1]=a0.._h(cQ,DG)
cQ,bo={},0
end
cQ[#cQ+1],bo=v,bo+#v+#DG
end
if#cQ>0 then
aw[#aw+1]=a0.._h(cQ,DG)
end
end
function K.World(id,v)
if not K.On then
return
end
v=_d(v)
for _,p in U(game:GetService("Players"):GetPlayers())do
for _,w in U({p.Name,p.DisplayName})do
if _z(w)==_Z and#w>2 then
local a,b=_b(v,w,1,true)
v=a and _r(v,1,a-1).."<player>".._r(v,b+1)or v
end
end
end
K.tail[#K.tail+1]={_g(),"w~"..aA(id,50).."~"..aA(v,50)}
end
function K.Pack(r,dQ)
local L,B=ab.Ledger,ab.Box
local cW,T0,gj={},_A,false
for m,p in _f(r.ms)do
local s=K.st[m]
if s and s.n>0 then
JE(s)
cW[#cW+1]={m,p,s}
T0=_l(T0,s.t1 or s.t0)
end
end
if#cW<2 then
return nil
end
_t(cW,function(a,b)
return a[2].name<b[2].name
end)
local Gt=r.tShot or r.doneAt or _g()
for m,p in _f(r.ms)do
local f=L.At(p,"f",Gt)
gj=gj or(m==r.x and f<1)or(m~=r.x and f>=1)or r.wrong[m]~=nil
end
gj=gj or(r.x==nil and r.result~=nil and r.result~="none")
local aw={_c("#W|3|%s|%s|%s|%s|%s|n=%d|fps=%.0f|shot=%s|end=%s|%s|by=%s",_d(r.no or"?"),aA(r.event or"Off"),aA(c7.mode or aa.attr("Difficulty")or"?"),aA(r.result or"none"),d0[1][1],#cW,(K.sum or 0)>0 and K.frames/K.sum or 0,r.tShot and _c("%.2f",r.tShot-T0)or"?",_c("%.2f",Gt-T0),gj and"bad"or"ok",aA(r.how or"?"))}
local pX,kM={},{}
for _,o in U(cW)do
local ok,l=_j(B.PartsOf,o[1])
pX[o]=o[1].Parent and ok and l or{}
for k,v in _f(pX[o])do
local x=k.."="..v
kM[x]=(kM[x]or 0)+1
end
end
local f9,d9={},{}
for x,c in _f(kM)do
if c>#cW/2 then
f9[#f9+1],d9[x]=aA(x,200),true
end
end
_t(f9)
kF(aw,"C|",f9,"~")
if dQ then
dQ()
end
for i,o in U(cW)do
local m,p,s=o[1],o[2],o[3]
local tr=p.truth=="A"and"A"or r.wrong[m]and"W"or p.truth or"?"
aw[#aw+1]=_c("P|%d|%s|%s|%s|%.2f|%.2f|%s",i,tr,aA(s.idle),aA(s.anim),s.t0-T0,p.deadAt and p.deadAt-T0 or-1,s.full and"cut"or"")
local bq,Es,aN={},{},{}
for k,v in _f(pX[o])do
local x=k.."="..v
aN[x]=true
if not d9[x]then
bq[#bq+1]=aA(x,200)
end
end
for x in _f(d9)do
if next(aN)and not aN[x]then
Es[#Es+1]=aA(_i(x,"^(.-)=")or x,80)
end
end
_t(bq)
_t(Es)
kF(aw,"L|",bq,"~")
kF(aw,"N|",Es,"~")
for _,x in U(s.props)do
aw[#aw+1]="O|"..x
end
local ev={}
for _,e in U(s.ev)do
ev[#ev+1]=_c("%.2f %s",e[1]-T0,e[2])
end
kF(aw,"E|",ev,"|")
local hs={}
for _,h in U(p.h)do
hs[#hs+1]=_c("%.2f:%d%d%d%d%d%d",h[1]-T0,h[2],h[3],h[4],h[5],h[6],h[7])
end
kF(aw,"H|",hs," ")
for _,k in U(L.ENG)do
if p.why and p.why[k]then
aw[#aw+1]="Y|"..k.."|"..aA(p.why[k],140)
end
end
local ks={}
for q=1,s.n do
local id,v=s.keys[q][1],s.keys[q][2]
ks[q]=Im[id]..wC((v[1]-T0)*40)..wC(v[2]*20+3700)..wC(v[3]*20+3700)..wC(v[4]*20+3700)..(id==1 and _c("(%.2f,%.2f,%.2f)",v[5],v[6],v[7])or wC(v[5]*400+4050)..wC(v[6]*400+4050)..wC(v[7]*400+4050))
end
kF(aw,"K|",ks,"")
if dQ then
dQ()
end
end
local tl={}
for _,e in U(K.tail)do
if e[1]>=T0-1 and e[1]<=Gt+3 then
tl[#tl+1]=_c("%.2f %s",e[1]-T0,e[2])
end
end
kF(aw,"G|",tl,"|")
local rl={}
for _,e in U(r.log or{})do
rl[#rl+1]=_c("%.2f %s",e.t-T0,e.s)
end
kF(aw,"R|",rl,"|")
aw[#aw+1]="#E"
for i,l in U(aw)do
if _r(l,1,2)~="K|"then
aw[i]=B.Scrub(l)
end
end
return _h(aw,"\n").."\n",gj
end
local b7
local function Cj()
if not b7 then
b7={bad=1,ok=1,sb=0,so=0,n=0,nb=0}
_j(function()
local t=hB:JSONDecode(X.readfile(K.dir.."/index.txt"))
for k in _f(b7)do
b7[k]=_s(t[k])or b7[k]
end
end)
end
return b7
end
function K.File(ak,i)
return _c("%s/%s_%02d.txt",K.dir,ak,i)
end
function K.Close(r)
if r.filmed or not K.On or not X.writefile then
return
end
r.filmed=true
_L(function()
local ok,ax,gj=_j(K.Pack,r,function()
_S()
end)
for m in _f(r.ms)do
local s=K.st[m]
if s then
K.Drop(m,s)
end
end
if not ok then
bh:Add("error","film: ".._d(ax))
return
end
if not ax then
return
end
local w,ak=Cj(),gj and"bad"or"ok"
local bo=gj and"sb"or"so"
local qY=w[bo]==0
if w[bo]>0 and w[bo]+#ax>K.PART then
w[ak],w[bo],qY=w[ak]%K.KEEP[ak]+1,0,true
end
w[bo],w.n,w.nb=w[bo]+#ax,w.n+1,w.nb+(gj and 1 or 0)
K.saved,K.bad=w.n,w.nb
_j(function()
if X.makefolder and X.isfolder and not X.isfolder(K.dir)then
if not X.isfolder(_1)then
X.makefolder(_1)
end
X.makefolder(K.dir)
end
if qY then
X.writefile(K.File(ak,w[ak]),ax)
else
ab.Box.Append(K.File(ak,w[ak]),ax)
end
X.writefile(K.dir.."/index.txt",hB:JSONEncode(w))
end)
end)
end
K.notes={}
function K.Note(ax)
K.notes[#K.notes+1]=_c("w%s %s",_d(aa.wagon or"?"),aA(ax,160))
K.tail[#K.tail+1]={_g(),"n~"..aA(ax,80)}
if#K.notes>40 then
_u(K.notes,1)
end
end
function K.Look(hQ)
K.looks=K.looks or{}
if K.looks[hQ]then
return
end
local aw,pg={},af:FindFirstChildOfClass("PlayerGui")
for _,g in U(pg and pg:GetChildren()or{})do
if g:IsA("ScreenGui")and g.Enabled and _r(g.Name,1,3)~="FTA"then
local n=0
for _,d in U(g:GetDescendants())do
if d:IsA("GuiObject")and d.Visible and n<24 and#aw<120 then
n=n+1
local p,z=d.AbsolutePosition,d.AbsoluteSize
local ok,t=_j(function()
return d.Text
end)
aw[#aw+1]=_c("%s/%s:%s@%d,%d,%d,%d%s",aA(g.Name,20),aA(d.Name,20),d.ClassName,p.X,p.Y,z.X,z.Y,ok and t and t~=""and"="..aA(t,24)or"")
end
end
end
end
K.looks[hQ]=_h(aw,"~")
end
_j(function()
_a(aj,af.AttributeChanged:Connect(function(k)
if k~="TimeLeft"and aa.inRun()and#K.tail<2600 then
K.tail[#K.tail+1]={_g(),"a~"..aA(k,24).."~"..aA(af:GetAttribute(k),24)}
end
end))
end)
local J9=game:GetService("UserInputService")
function K.Info()
local aw,aV,j7={},{},{}
_j(function()
for _,r in U(aa.remotes:GetChildren())do
aV[#aV+1]=aA(r.Name,30)..":"..(r:IsA("RemoteEvent")and"E"or r:IsA("RemoteFunction")and"F"or r.ClassName)
end
end)
_j(function()
for k,v in _f(af:GetAttributes())do
j7[#j7+1]=aA(k,30).."="..aA(v,24)
end
end)
_t(aV)
_t(j7)
aw[1]="#I|"..d0[1][1].."|"..(J9.TouchEnabled and"touch"or"")..(J9.MouseEnabled and"mouse"or"").."|ping form ".._d(aa.Pinger.form or"?")..", "..aa.Pinger.n.." worked|"..aa.Taps.brakes.." brakes, "..aa.Taps.keys.." keys"
aw[2]="I|r|".._h(aV,"~")
aw[3]="I|a|".._h(j7,"~")
for k,v in _f(K.looks or{})do
aw[#aw+1]="I|u|"..k.."|"..v
end
for _,v in U(K.notes)do
aw[#aw+1]="I|n|"..v
end
for i,l in U(aw)do
aw[i]=ab.Box.Scrub(l)
end
return _h(aw,"\n").."\n"
end
local IX={}
for i=0,AT-1 do
IX[string.byte(Im[i])]=i
end
local function oL(v)
local z=v>=0 and v*2 or-v*2-1
if z<76 then
return z==57 and"!"or string.char(35+z)
end
z=z-76
if z<912 then
return string.char(111+_p(z/76))..(z%76==57 and"!"or string.char(35+z%76))
end
return"~"..z..";"
end
local function bU(k)
local at,i,n,HQ={},1,#k,string.byte
local function q2()
local v=IX[HQ(k,i)]*AT+IX[HQ(k,i+1)]
i=i+2
return v
end
while i<=n do
local id=IX[HQ(k,i)]
i=i+1
local v={q2()}
for q=2,4 do
v[q]=_p((q2()-3700)/5+.5)
end
if id==1 then
local a,b,x,y,z=_b(k,"^%(([^,]+),([^,]+),([^)]+)%)",i)
v[5],v[6],v[7],i=_p(x*100+.5),_p(y*100+.5),_p(z*100+.5),(b or a)+1
else
for q=5,7 do
v[q]=_p((q2()-4050)/4+.5)
end
end
at[id]=at[id]or{{0,0,0,0,0,0,0}}
_a(at[id],v)
end
local aw={}
for id=1,AT-1 do
local l=at[id]
if l then
local t={}
for q=2,#l do
for w=1,7 do
t[#t+1]=oL(l[q][w]-l[q-1][w])
end
end
aw[#aw+1]="J|"..id.."|".._h(t)
end
end
return aw
end
function K.Slim(ax)
local aw,fy,ak={},{},nil
local function IJ()
if ak=="K"then
for _,l in U(bU(_h(fy)))do
aw[#aw+1]=l
end
elseif ak then
local he,aC,bj={},{},-9
for _,l in U(fy)do
for e in _F(l,"[^|]+")do
local t,x=_i(e,"^(%-?[%d.]+) (.*)$")
local bq=x and(_i(x,"^(=.-)~")or _i(x,"^([%+%-]%a+~[^~]*)"))
local go=true
if ak=="G"and x and _r(x,1,2)=="c~"then
go=_s(t)-bj>=.25
bj=go and _s(t)or bj
elseif bq and bq~="=refl"then
aC[bq]=(aC[bq]or 0)+1
go=aC[bq]<=6
end
if go then
he[#he+1]=e
end
end
end
aw[#aw+1]=ak.."|".._h(he,"|")
end
fy,ak={},nil
end
for l in _F(ax,"[^\n]+")do
local k=_i(l,"^([KEG])|")
if k~=ak then
IJ()
end
if k then
ak=k
fy[#fy+1]=_r(l,3)
else
aw[#aw+1]=l
end
end
IJ()
return _h(aw,"\n").."\n"
end
local Kv={["#W"]=true,["P|"]=true,["H|"]=true,["Y|"]=true,["R|"]=true,["#E"]=true}
function K.Brief(ax)
local aw={}
for l in _F(ax,"[^\n]+")do
if Kv[_r(l,1,2)]then
aw[#aw+1]=l
end
end
return _h(aw,"\n").."\n"
end
K.LINES,K.WIDE=1400,100
function K.Short(dQ)
local ax,n=K.Collect(4000000)
if n==0 then
return nil,0
end
local E,hb,cV,aS,kK=ab.Zip.Encoder(),0,0,0,0
local l6=(K.LINES-4)*K.WIDE/5*4-8
local tick,cq=_g(),nil
local function b4(t)
for i=1,#t do
local c=string.byte(t,i)
E.byte(c)
cV=(cV*31+c)%16777213
if i%128==0 and _g()-tick>.008 then
if dQ then
dQ(aS,E.n/l6)
end
tick=_g()
end
if E.n>l6 then
return false
end
end
hb=hb+#t
cq={E.n+8,hb,cV}
return true
end
b4(K.Info())
local cY,Fo={},{}
for hX in _F(ax,"(#W|.-\n#E)\n")do
local i7=_i(hX,"^#W|[^|]*|[^|]*|[^|]*|[^|]*|([^|]*)")or""
local Gl=_b(i7,"missed",1,true)or _b(i7,"wrong",1,true)
_a(Gl and cY or Fo,hX)
end
for _,hX in U(Fo)do
cY[#cY+1]=hX
end
for _,hX in U(cY)do
local dU=kK<12 and E.n<.7*l6
local ok,t=_j(dU and K.Slim or K.Brief,hX)
if ok then
if not b4(t)then
break
end
aS,kK=aS+1,kK+(dU and 1 or 0)
end
end
E.close()
for i=cq[1]+1,#E.out do
E.out[i]=nil
end
local aG=ab.Zip.Text(E.out,K.WIDE)
_a(aG,1,_c("FTAFILM2 %d %d %d %d",aS,cq[2],cq[3],#aG))
aG[#aG+1]="FTAEND"
return _h(aG,"\n"),aS,#aG,n
end
function K.Collect(KK)
local w,aw,bo,n=Cj(),{},0,0
for _,ak in U({"bad","ok"})do
for oH=0,K.KEEP[ak]-1 do
local i=(w[ak]-1-oH)%K.KEEP[ak]+1
local ok,ax=_j(X.readfile,K.File(ak,i))
if ok and _z(ax)==_Z and bo<KK then
local ac={}
for hX in _F(ax,"(#W|.-\n#E)\n")do
ac[#ac+1]=hX
end
for q=#ac,1,-1 do
if bo+#ac[q]+1<=KK then
aw[#aw+1],bo,n=ac[q],bo+#ac[q]+1,n+1
end
end
end
end
end
return _h(aw,"\n").."\n",n
end
function K.Status()
local w=Cj()
return _c("%d real wagons recorded, %d of them with a mistake",w.n,w.nb)..(K.err and" · problem: "..K.err or"")
end
_a(aj,aF.Heartbeat:Connect(function(dt)
if not cJ.lobbyNow()then
local ok,e=_j(K.Step,dt)
if not ok and not K.err then
K.err=_d(e)
bh:Add("error","film: "..K.err)
end
end
end))
return K
end)()
aa.Turn=(function()
local V={On=X.saved.turnUse==true,at=-99,touch=-99,n=0,faced=_q({},{__mode="k"})}
local eY="FTAHubTurn"
local Jp,dG,et,cA=nil,nil,0,nil
local function mP()
local r=ab.Ledger.cur
for m,e in _f(ab.Entries)do
if _J(m)==_X and m.Parent and e.coreView and e.coreView.final==3 and not aa.dead(m)and ab.Ledger.of[m]==r then
return m
end
end
end
local function z5()
if not(V.On and aa.watching()and not aa.paused)or aa.event~="Off"then
return false
end
for _,a in U({"Reloading","ScannerOut","CardPickOpen","BrakeDown","BrakeCam","FightCam","Down"})do
if aa.attr(a)then
return false
end
end
local bj=_v.CurrentCamera
return bj~=nil and bj.CameraType~=Enum.CameraType.Scriptable and not a7:GetFocusedTextBox()
end
local function x2()
local c=af.Character
local h=c and c:FindFirstChildOfClass("Humanoid")
return h~=nil and h.MoveDirection.Magnitude>.1
end
function V.Stop()
if Jp then
Jp=nil
_j(aF.UnbindFromRenderStep,aF,eY)
end
end
local function rx(bD,hb,cE)
V.Stop()
local bj,aN=_v.CurrentCamera,{}
local eb,t0=bj.CFrame-bj.CFrame.Position,_g()
Jp=aN
aF:BindToRenderStep(eY,(Enum.RenderPriority.Camera.Value or 200)+1,function()
if Jp~=aN then
return
end
local t=_g()-t0
local kH=t>=hb
bj.CFrame=CFrame.new(bj.CFrame.Position)*(kH and cE or bD(eb,t))
dG=bj.CFrame.LookVector
if kH then
V.Stop()
end
end)
end
local function DZ(eb,a)
return CFrame.Angles(0,math.rad(a),0)*eb
end
function V.Away()
local bj=_v.CurrentCamera
rx(function(eb,t)
if t<.25 then
return DZ(eb,720*t)
elseif t<1.6 then
return DZ(eb,180)
elseif t<1.85 then
return DZ(eb,180+720*(t-1.6))
end
return DZ(eb,35*math.sin((t-1.85)/1.2*2*math.pi))
end,3.05,bj.CFrame-bj.CFrame.Position)
end
function V.Face(m)
local bj,h=_v.CurrentCamera,m:FindFirstChild(_0)or m:FindFirstChild(_U)
local p=bj.CFrame.Position
if not h or(h.Position-p).Magnitude<1 then
return
end
local to=CFrame.lookAt(p,h.Position)
if bj.CFrame.LookVector:Dot(to.LookVector)>.8 then
return
end
to=to-to.Position
rx(function(eb,t)
return eb:Lerp(to,_B(t/.35,0,1))
end,.35,to)
end
_a(aj,a7.InputBegan:Connect(function()
V.touch=_g()
V.Stop()
end))
local cI=0
_a(aj,aF.Heartbeat:Connect(function(dt)
cI=cI+(dt or 0)
if cI<.1 then
return
end
cI=0
local ok,e=_j(function()
local ad,bj=_g(),_v.CurrentCamera
if Jp then
if not z5()or x2()then
V.Stop()
end
return
end
if not bj then
return
end
local l=bj.CFrame.LookVector
if not dG or l:Dot(dG)<.9995 or x2()then
et=ad
end
dG=l
if cA~=ab.Ledger.cur then
cA,V.n=ab.Ledger.cur,0
end
if not z5()or ad-V.touch<.8 then
return
end
local m=mP()
if m then
if not V.faced[m]and ad-et>=.5 then
V.faced[m]=true
V.Face(m)
end
return
end
local d5=aa.timeLeft()
if not d5 or d5<8 or ad-et<1.5 or ad-V.at<9 or V.n>=4 or ad-(aa.watchAt or ad)<4 then
return
end
V.at,V.n=ad,V.n+1
V.Away()
end)
if not ok and not V.err then
V.err=_d(e)
V.Stop()
bh:Add("error","Auto turn: "..V.err)
end
end))
return V
end)()
ao:CreateSection("The engines and their roles")
for _,q in U({{ab.Score,"Report","Extra","Full"},{ab.Judge,"Report"},{ab.System,"Report","Short"},{ab.Fuse,"Report"},{ab.Core,"Report"},{aa.Exp,"Report"},{aa.Blueprint,"Report"},{aa.Signals,"Report"},{aa.Rules,"Report"},{aa.Body,"Report"},{aa.Index,"Report"}})do
for i=2,#q do
local bq=q[1][q[i]]
if _z(bq)=="function"then
q[1][q[i]]=function(...)
local ok,ax=_j(bq,...)
return ok and ax or("This part could not be read: ".._d(ax))
end
end
end
end
local DV=ao:CreateParagraph({Title="Who does what",Content=ab.System.Report()})
ao:CreateParagraph({Title="How the colours are decided",Content="Every passenger is judged by my tuned engine, the Experimental Engine (my original hub engine; only its known snowman false alarm is fixed) and Blueprint (compares each passenger with the game's own passenger model, props and animations). A fourth reader, Signals, watches what the game does to one passenger and nobody else: remote events, attributes, sounds, animations, things appearing. Photo takes a picture of every held item each second (as numbers: place, angle, size, colour, pieces) and compares it with the others in the same pose; when it and the prop checker agree on an item, that counts much more. During events the event engine adds its own clues. Their votes are added up, and each engine only counts as much as it has been right in your real games. Red = about 9 in 10 sure, orange = the best suspect, yellow = something is odd. One engine alone rarely gets past orange. The Index engine tests every passenger against every anomaly in the game's index. It starts as a silent rival: scored next to Experimental on the same wagons without changing any colour. After 60 judged wagons it joins the vote if it caught at least as many with no more wrong picks, and it loses that vote again if it gets worse. It reads the game's index by itself, so new anomalies are followed from the first day. Ghost and Twin start the same way. After 20 judged wagons a rival that is right at least 4 out of 5 times becomes a witness: it can lift a suspect the others already have, never point at someone alone. After 60 it can vote. A rival alone never makes anyone red. Judge keeps score per engine and pose."})
do
local function mU(ah,au,ea)
ao:CreateToggle({Name=ah,CurrentValue=ea.On==true,Callback=function(on)
X.saved[au]=on
ea.On=on
_j(aa.SaveSettings)
end})
end
ao:CreateSlider({Name="Last seconds: turn the best suspect red (0 = off)",Range={0,10},Increment=1,Suffix="s",CurrentValue=aa.Closer.sec,Callback=function(v)
aa.Closer.sec,X.saved.lastSec=v,v
_j(aa.SaveSettings)
end})
mU("Blueprint engine","bpOn",aa.Blueprint)
mU("Experimental Engine (my original hub engine)","expOn",aa.Exp)
mU("Signals (what the game does to one passenger only)","sigOn",aa.Signals)
mU("Photo (compares pictures of held items)","phOn",aa.Photo)
mU("Index (checks the game's whole index, earns its vote)","ixOn",aa.Index)
mU("Judge (learns which engine to trust when)","jgOn",ab.Judge)
local Ap={"All together (recommended)","My tuned engine","Experimental (my hub engine)","Blueprint","Index"}
local L4={[Ap[3]]="x",[Ap[4]]="b",[Ap[5]]="i"}
ao:CreateDropdown({Name="Who decides the colours",Options=Ap,CurrentOption=X.saved.corePure==true and Ap[2]or(X.saved.who=="x"and Ap[3])or(X.saved.who=="b"and Ap[4])or(X.saved.who=="i"and Ap[5])or Ap[1],Callback=function(v)
v=_z(v)==_V and v[1]or v
X.saved.who,X.saved.corePure=L4[v],v==Ap[2]
ab.Core.SetPure(v==Ap[2])
_j(aa.SaveSettings)
end})
ao:CreateLabel("The others keep watching and learning in the background, so the benchmark below stays fair whichever one you pick.")
local function ax()
return ab.Fuse.Report().."\n\nBLUEPRINT\n"..aa.Blueprint.Report().."\n\nSIGNALS\n"..aa.Signals.Report().."\n\nRULES\n"..aa.Rules.Report().."\n\nPHOTO\n"..aa.Body.Report().."\n"..aa.Photo.Report().."\n\nINDEX\n"..aa.Index.Report().."\n\nEXPERIMENTAL ENGINE\n"..aa.Exp.Report()
end
local m5=ao:CreateParagraph({Title="What they have learned",Content=ax()})
ao:CreateButton({Name="Refresh what they have learned",Callback=function()
DV:Set({Title="Who does what",Content=ab.System.Report()})
m5:Set({Title="What they have learned",Content=ax()})
end})
ao:CreateButton({Name="Reset the learning of Blueprint, Signals, Index and the mix",Callback=function()
aa.Blueprint.Reset()
aa.Signals.Reset()
aa.Photo.Reset()
aa.Index.Reset()
ab.Judge.Reset()
aa.Rules.Reset()
ab.Fuse.Reset()
m5:Set({Title="What they have learned",Content=ax()})
end})
end
ao:CreateSection("My tuned engine")
ao:CreateToggle({
Name="Event engine (turns itself on during events)",CurrentValue=X.saved.eeOn~=false,
Callback=function(on)
X.saved.eeOn=on
if aa.EvEngine then
aa.EvEngine.On=on
end
end,
})
local mX=ao:CreateParagraph({Title="Benchmark from your real games",Content=ab.Score:Report()})
ao:CreateButton({
Name="Refresh benchmark",
Callback=function()
mX:Set({Title="Benchmark from your real games",Content=ab.Score:Report()})
end,
})
ao:CreateButton({
Name="Show the last 15 judged wagons",
Callback=function()
local l={}
for i=1,_l(15,#ab.Score.log)do
l[i]=ab.Score.log[i]
end
mX:Set({Title="Last judged wagons",Content=#l>0 and _h(l,"\n")or"None yet."})
end,
})
ao:CreateButton({
Name="Reset benchmark",
Callback=function()
ab.Score:Reset()
mX:Set({Title="Benchmark from your real games",Content=ab.Score:Report()})
end,
})
local vP=ao:CreateParagraph({Title="What my engine has learned",Content=ab.Core.Report()})
local Bh=ao:CreateParagraph({Title="How each check did in your real games",Content=ab.Core.RuleReport(15)})
ao:CreateButton({
Name="Refresh what it has learned",
Callback=function()
vP:Set({Title="What my engine has learned",Content=ab.Core.Report()})
Bh:Set({Title="How each check did in your real games",Content=ab.Core.RuleReport(15)})
end,
})
ao:CreateButton({
Name="Reset its learned clues",
Callback=function()
ab.Core.Reset()
vP:Set({Title="What my engine has learned",Content=ab.Core.Report()})
end,
})
local bH={vision=10,engine=0,ui=0,rainbow=0,model=0,hud=0,game=0,esp=0,flush=0,deep=0}
local ov=.25
local B2=aF.Heartbeat:Connect(function(dt)
for k,v in _f(bH)do
bH[k]=v+dt
end
local K7,LC=_j(ab.Core.Step,dt)
if not K7 and not ab.Core.warned then
ab.Core.warned=true
warn("[Find the Anomaly Hub] detector error: ".._d(LC))
end
_j(aa.Stand.Step,dt)
_j(aa.Head.Step,dt)
_j(aa.Blink.Step,dt)
_j(aa.Frost.Step,dt)
for ah,ea in _f({Blueprint=aa.Blueprint,Experimental=aa.Exp,Signals=aa.Signals,Photo=aa.Photo,Body=aa.Body,Index=aa.Index})do
if ea.On then
local MS,LD=_j(ea.Step,dt)
if not MS and not ea.warned then
ea.warned=true
warn("[Find the Anomaly Hub] "..ah.." error: ".._d(LD))
end
end
end
if ab.Enabled and bH.engine>=.06 and#aa.wakes>0 and aa.Woken()then
bH.engine,bH.vision,bH.woken=_e(bH.engine,ov),1,bH.engine
end
if ab.Enabled and bH.engine>=ov then
local uJ=bH.woken or bH.engine
bH.woken=nil
bH.engine=0
local ok,gz=_j(ab.Tick,ab,uJ)
if ok then
if gz or bH.ui>=.5 then
bH.ui=0
jC(gz)
end
if gz then
cN:Update()
end
else
warn("[Find the Anomaly Hub] Engine error: ".._d(gz))
end
local MP,Lz=_j(bT.Step,bT,uJ)
if not MP then
warn("[Find the Anomaly Hub] Hunt error: ".._d(Lz))
end
elseif not ab.Enabled and bH.ui>=.5 then
bH.ui=0
jC(nil)
end
if bH.vision>=.25 then
bH.vision=0
cN:Update()
end
if bH.game>=.5 then
bH.game=0
_j(aa.Poll,aa)
_j(aa.AutoStep,aa)
if bT.refresh then
_j(bT.refresh)
end
if aa.Queue.refresh then
_j(aa.Queue.refresh)
end
end
bH.evfast=(bH.evfast or 0)+dt
if bH.evfast>=.15 then
bH.evfast=0
if aa.event~="Off"then
_j(aa.EventFast,aa)
end
end
if bH.deep>=1 then
bH.deep=0
local K6,LB=_j(aa.Deep,aa)
if not K6 then
warn("[Find the Anomaly Hub] watch error: ".._d(LB))
end
end
if bH.esp>=.25 then
bH.esp=0
_j(aa.ESP.Update,aa.ESP)
end
if bH.flush>=10 then
bH.flush=0
_j(bh.Flush,bh)
end
if bH.hud>=.5 then
bH.hud=0
local ok,ht=_j(c7.Update,c7)
if not ok then
warn("[Find the Anomaly Hub] HUD error: ".._d(ht))
end
end
if bH.model>=1 then
bH.model=0
b8()
e1()
iT()
pI()
if bh.refresh then
_j(bh.refresh)
end
if ai.AutoSave and ai.dirty and _g()-ai.savedAt>20 then
ai:Save(false)
end
end
if oR.on and bH.rainbow>=1/15 then
bH.rainbow=0
T.Accent=Color3.fromHSV((_g()*oR.speed)%1,.7,.95)
aT:ApplyTheme()
end
end)
_a(am.OnDestroy,function()
B2:Disconnect()
if aa.LowGfx and aa.LowGfx.on then
_j(aa.LowGfx.set,false)
end
_j(aa.Light.Restore,aa.Light)
_j(aF.UnbindFromRenderStep,aF,"FTAHubPingFlick")
if aa.walkGoal then
aa.walkGoal=nil
_j(function()
aa.root().Parent:FindFirstChildOfClass("Humanoid"):Move(_x(),false)
end)
end
if ai.AutoSave then
ai:Save(false)
end
cN:Clear()
df:Destroy()
AA:Destroy()
hK:Destroy()
end)
am:Notify({
Title="Find the Anomaly Hub loaded",
Content="Tap the small circle (or press RightShift) to show or hide the window. Turn on the engine in the Anomaly Engine tab.",
Duration=5,
})
aa.Sweep=function()
local function fH(t)
for k,v in _f(t or{})do
if _J(k)==_X and not k.Parent then
if _z(v)==_V and v.list then
v.list,v.dirty={},true
end
t[k]=nil
end
end
end
fH(aa.descCache)
fH(aa.Novel and aa.Novel.descCache)
local dH=aa.Blueprint and aa.Blueprint.LIVE
fH(dH)
for _,cA in _f(dH or{})do
for _,c in _f(_z(cA)==_V and cA or{})do
if _z(c)==_V then
fH(_z(c.mem)==_V and c.mem or nil)
fH(_z(c.own)==_V and c.own or nil)
end
end
end
for i=#aj,1,-1 do
local ok,on=_j(function()
return aj[i].Connected
end)
if ok and on==false then
_u(aj,i)
end
end
end
do
local cI=0
_a(aj,aF.Heartbeat:Connect(function(dt)
cI=cI+dt
if cI>=10 then
cI=0
_j(aa.Sweep)
end
end))
end
end,function(e)
return _d(e).."\n".._d(debug.traceback())
end)
if not Kq then
warn("[Find the Anomaly Hub] Failed to load: ".._d(qU))
_j(function()
local hC=setclipboard or(getgenv and getgenv().toclipboard)
if hC then
hC(_d(qU))
end
end)
hP.say("Find the Anomaly Hub failed to load (the error is copied to your clipboard if your executor allows it):\n".._r(_d(qU),1,400),true)
elseif _z(qU)==_Z then
hP.say(qU,true)
else
_j(function()
hP.gui:Destroy()
end)
end
end)()
