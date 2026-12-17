-- JijiHub | Video-style animated welcome screen (no settings)
local Players=game:GetService("Players")
local TweenService=game:GetService("TweenService")
local UIS=game:GetService("UserInputService")
local pg=Players.LocalPlayer:WaitForChild("PlayerGui")
local old=pg:FindFirstChild("JijiHub"); if old then old:Destroy() end
local gui=Instance.new("ScreenGui"); gui.Name="JijiHub"; gui.ResetOnSpawn=false; gui.IgnoreGuiInset=true; gui.Parent=pg
local function make(c,p,parent) local o=Instance.new(c); for k,v in pairs(p) do o[k]=v end; o.Parent=parent; return o end
local function round(o,r) make("UICorner",{CornerRadius=UDim.new(0,r)},o) end
local function tw(o,t,p,s) TweenService:Create(o,TweenInfo.new(t,s or Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),p):Play() end
local blue=Color3.fromRGB(91,174,255)
local win=make("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(330,270),BackgroundColor3=Color3.fromRGB(20,23,33),BorderSizePixel=0},gui); round(win,15)
make("UIStroke",{Color=Color3.fromRGB(91,150,225),Thickness=1.5,Transparency=.18},win)
local bar=make("Frame",{Size=UDim2.new(1,0,0,27),BackgroundColor3=Color3.fromRGB(31,35,48),BorderSizePixel=0},win); round(bar,15)
for i,c in ipairs({Color3.fromRGB(255,96,105),Color3.fromRGB(255,193,82),Color3.fromRGB(83,211,135)}) do local d=make("Frame",{Position=UDim2.fromOffset(11+(i-1)*13,10),Size=UDim2.fromOffset(7,7),BackgroundColor3=c,BorderSizePixel=0},bar); round(d,8) end
make("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(90,0),Size=UDim2.fromOffset(150,27),Font=Enum.Font.GothamMedium,Text="JijiHub",TextColor3=Color3.fromRGB(190,199,218),TextSize=12},bar)
local stage=make("Frame",{Position=UDim2.fromOffset(10,36),Size=UDim2.new(1,-20,1,-46),BackgroundColor3=Color3.fromRGB(24,29,43),BorderSizePixel=0,ClipsDescendants=true},win); round(stage,11)
for i=1,24 do local x=((i*37)%97)/100; local y=((i*61)%83)/100; local star=make("Frame",{Position=UDim2.fromScale(x,y),Size=UDim2.fromOffset(2,2),BackgroundColor3=Color3.fromRGB(119,157,205),BackgroundTransparency=.45,BorderSizePixel=0},stage); round(star,5) end
local glow=make("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.49),Size=UDim2.fromOffset(205,91),BackgroundColor3=Color3.fromRGB(38,78,132),BackgroundTransparency=.18,BorderSizePixel=0},stage); round(glow,100)
local bot=make("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.34),Size=UDim2.fromOffset(67,59),BackgroundColor3=Color3.fromRGB(34,43,62),BorderSizePixel=0},stage); round(bot,16)
make("UIStroke",{Color=blue,Thickness=2},bot)
make("Frame",{AnchorPoint=Vector2.new(.5,1),Position=UDim2.new(.5,0,0,1),Size=UDim2.fromOffset(2,12),BackgroundColor3=blue,BorderSizePixel=0},bot)
local light=make("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(.5,0,0,-11),Size=UDim2.fromOffset(7,7),BackgroundColor3=Color3.fromRGB(104,221,255),BorderSizePixel=0},bot); round(light,8)
for i=1,2 do local eye=make("Frame",{Position=UDim2.fromOffset(i==1 and 16 or 42,19),Size=UDim2.fromOffset(9,12),BackgroundColor3=Color3.fromRGB(174,221,255),BorderSizePixel=0},bot); round(eye,4) end
make("Frame",{Position=UDim2.fromOffset(25,41),Size=UDim2.fromOffset(17,2),BackgroundColor3=blue,BorderSizePixel=0},bot)
local hi=make("TextLabel",{BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,0),Position=UDim2.fromScale(.5,.66),Size=UDim2.new(1,-20,0,25),Font=Enum.Font.GothamMedium,Text="Привет от",TextColor3=Color3.fromRGB(220,226,240),TextSize=17,TextTransparency=1},stage)
local logo=make("TextLabel",{BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,0),Position=UDim2.fromScale(.5,.77),Size=UDim2.new(1,-20,0,32),Font=Enum.Font.GothamBold,Text="JijiHub",TextColor3=blue,TextSize=25,TextTransparency=1},stage)
bot.Size=UDim2.fromOffset(8,8); bot.BackgroundTransparency=1; glow.Size=UDim2.fromOffset(20,20)
task.wait(.25); tw(glow,.9,{Size=UDim2.fromOffset(205,91)}); tw(bot,.75,{Size=UDim2.fromOffset(67,59),BackgroundTransparency=0},Enum.EasingStyle.Back)
task.delay(.55,function() tw(hi,.55,{TextTransparency=0}); tw(logo,.7,{TextTransparency=0}) end)
task.spawn(function() while gui.Parent do tw(bot,1.15,{Position=UDim2.fromScale(.5,.31)}); tw(glow,1.15,{Size=UDim2.fromOffset(220,98),BackgroundTransparency=.28}); task.wait(1.15); tw(bot,1.15,{Position=UDim2.fromScale(.5,.35)}); tw(glow,1.15,{Size=UDim2.fromOffset(195,86),BackgroundTransparency=.12}); task.wait(1.15) end end)
task.spawn(function() while gui.Parent do task.wait(3.2); for _,eye in ipairs(bot:GetChildren()) do if eye:IsA("Frame") and eye.Size.X.Offset==9 then tw(eye,.1,{Size=UDim2.fromOffset(9,2)}) end end; task.wait(.12); for _,eye in ipairs(bot:GetChildren()) do if eye:IsA("Frame") and eye.Size.X.Offset==9 then tw(eye,.12,{Size=UDim2.fromOffset(9,12)}) end end end end)
local dragging=false; local startPos,dragStart
bar.InputBegan:Connect(function(input) if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then dragging=true; dragStart=input.Position; startPos=win.Position; input.Changed:Connect(function() if input.UserInputState==Enum.UserInputState.End then dragging=false end end) end end)
UIS.InputChanged:Connect(function(input) if dragging and (input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch) then local d=input.Position-dragStart; win.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y) end end)
print("JijiHub welcome animation loaded.")
