--- Official Owner: haAaiderz
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")

local LocalPlayer = Players.LocalPlayer

-- الحساب الوحيد المعتمد كمالك رسمي للسكربت.
local OFFICIAL_OWNER_USERNAME = "haAaiderz"
local OFFICIAL_OWNER_USER_ID = nil
local ownerLookupOk, ownerLookupResult = pcall(function()
    return Players:GetUserIdFromNameAsync(OFFICIAL_OWNER_USERNAME)
end)
if ownerLookupOk then
    OFFICIAL_OWNER_USER_ID = tonumber(ownerLookupResult)
else
    warn("[George Chat] تعذر التحقق من حساب المالك الرسمي: " .. tostring(ownerLookupResult))
end

local function isOfficialOwner(userId)
    return OFFICIAL_OWNER_USER_ID ~= nil and tostring(userId) == tostring(OFFICIAL_OWNER_USER_ID)
end

do
    local playerGui = LocalPlayer:WaitForChild("PlayerGui")

    local loadingScreenGui = Instance.new("ScreenGui")
    loadingScreenGui.Name = "GeorgeChatLoading"
    loadingScreenGui.ResetOnSpawn = false
    loadingScreenGui.IgnoreGuiInset = true
    loadingScreenGui.DisplayOrder = 999999
    loadingScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    loadingScreenGui.Parent = playerGui

    local backgroundFrame = Instance.new("Frame")
    backgroundFrame.Size = UDim2.fromScale(1, 1)
    backgroundFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    backgroundFrame.BackgroundTransparency = 1
    backgroundFrame.BorderSizePixel = 0
    backgroundFrame.Parent = loadingScreenGui

    local titleLabel = Instance.new("TextLabel")
    titleLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    titleLabel.Position = UDim2.new(0.5, 0, 0.46, 0)
    titleLabel.Size = UDim2.fromOffset(500, 70)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = "George Chat"
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.TextTransparency = 1
    titleLabel.TextSize = 42
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.Parent = backgroundFrame

    local subtitleLabel = Instance.new("TextLabel")
    subtitleLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    subtitleLabel.Position = UDim2.new(0.5, 0, 0.54, 0)
    subtitleLabel.Size = UDim2.fromOffset(400, 40)
    subtitleLabel.BackgroundTransparency = 1
    subtitleLabel.Text = "جاري التحميل"
    subtitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    subtitleLabel.TextTransparency = 1
    subtitleLabel.TextSize = 18
    subtitleLabel.Font = Enum.Font.Gotham
    subtitleLabel.Parent = backgroundFrame

    TweenService:Create(
        backgroundFrame, TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        {BackgroundTransparency = 0}
    ):Play()
    task.wait(1.5)
    TweenService:Create(
        titleLabel, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        {TextTransparency = 0}
    ):Play()
    task.wait(0.25)
    TweenService:Create(
        subtitleLabel, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        {TextTransparency = 0}
    ):Play()
    task.wait(3)

    local fadeOutTweenInfo = TweenInfo.new(1.3, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
    TweenService:Create(backgroundFrame, fadeOutTweenInfo, {BackgroundTransparency = 1}):Play()
    TweenService:Create(titleLabel, fadeOutTweenInfo, {TextTransparency = 1}):Play()
    TweenService:Create(subtitleLabel, fadeOutTweenInfo, {TextTransparency = 1}):Play()

    task.wait(1.4)
    loadingScreenGui:Destroy()
end

local FIREBASE_URL = "https://chatgeorge-48b1f-default-rtdb.firebaseio.com/"
local SCRIPT_VERSION = "3"
local USE_SERVER_SCOPED_CHAT = true
local SERVER_JOB_ID = game.JobId ~= "" and game.JobId or "Studio_Debug"
local PLACE_ID = game.PlaceId
local SERVERS_PATH = "GlobalChat/Servers"
local MESSAGES_PATH = USE_SERVER_SCOPED_CHAT and (SERVERS_PATH .. "/" .. SERVER_JOB_ID) or "GlobalChat/Messages"
local ONLINE_PLAYERS_PATH = "GlobalChat/OnlinePlayers"
local ANNOUNCEMENT_PATH = "GlobalChat/Announcement"
local SYSTEM_PATH = "System"

local MAX_VISIBLE_MESSAGES = 50
local ONLINE_TIMEOUT_SECONDS = 90
local MESSAGE_COOLDOWN_SECONDS = 2
local MAX_MESSAGE_LENGTH = 120
local COLOR_ALL_TEXT = false
local MESSAGE_HISTORY_TTL = 300
local CLEANUP_INTERVAL = 60

local FIREBASE_AUTH_TOKEN = ""

local function sendHttpRequest(requestOptions)
    local requestFunc = (syn and syn.request) or (http and http.request) or http_request or request
    if type(requestFunc) ~= "function" then
        return {Success = false, Body = "", Error = "request() is unavailable"}
    end
    local isSuccess, response = pcall(requestFunc, requestOptions)
    if not isSuccess or type(response) ~= "table" then
        return {Success = false, Body = "", Error = tostring(response)}
    end
    local statusCode = tonumber(response.StatusCode or response.StatusCodeValue)
    local isOk = response.Success == true or (statusCode and statusCode >= 200 and statusCode < 300) or false
    return {
        Success = isOk, Body = response.Body or response.body or "", StatusCode = statusCode,
        Error = response.StatusMessage or response.Error,
    }
end

local function firebaseRequest(method, path, bodyData)
    local fullUrl = FIREBASE_URL .. path .. ".json"
    if method ~= "GET" and FIREBASE_AUTH_TOKEN ~= "" then
        fullUrl = fullUrl .. "?auth=" .. (FIREBASE_AUTH_TOKEN:gsub("%s+", ""))
    end
    local requestOptions = {
        Url = fullUrl, Method = method, Headers = {["Content-Type"] = "application/json"},
    }
    if bodyData ~= nil then
        requestOptions.Body = bodyData
    end
    return sendHttpRequest(requestOptions)
end

local function safeJsonDecode(jsonString)
    if type(jsonString) ~= "string" or jsonString == "" or jsonString == "null" then
        return nil
    end
    local isSuccess, decoded = pcall(HttpService.JSONDecode, HttpService, jsonString)
    if isSuccess and type(decoded) == "table" then
        return decoded
    end
    return nil
end

local function escapeRichText(rawText)
    return (tostring(rawText or ""):gsub("[<>&]", {["<"] = "&lt;", [">"] = "&gt;", ["&"] = "&amp;"}))
end

local function trimWhitespace(rawText)
    return (tostring(rawText or ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function getUtf8Length(rawText)
    local str = tostring(rawText or "")
    return utf8.len(str) or #str
end

local function showSystemNotification(title, text)
    pcall(
        function()
            StarterGui:SetCore(
                "SendNotification",
                {Title = title or "George chat", Text = tostring(text or ""), Duration = 5}
            )
        end
    )
end

local PERMANENT_TIMESTAMP = 99999999999
local ROLE_LEVELS = {Member = 1, Admin = 2, Owner = 3, Developer = 4}
local ROLE_COLORS = {Owner = "#FFC83D", Developer = "#4DD0FF", Admin = "#FF6161"}
local DEFAULT_ROLE_LABELS = {Owner = "المطور", Developer = "الاداره", Admin = "admin"}
local ROLE_ALIASES = {owner = "Owner", developer = "Developer", admin = "Admin", member = "Member"}

local ANIMATED_COLOR_PALETTES = {
    bw = {"#000000", "#FFFFFF"}, redblack = {"#FF0000", "#000000"},
    goldwhite = {"#FFD700", "#FFFFFF"}, fire = {"#FF0000", "#FF9A3D", "#FFE24D"},
    ocean = {"#4DD0FF", "#4D8DFF", "#FFFFFF"}, neon = {"#39FF14", "#FF00FF", "#00FFFF"},
    sunset = {"#FF7AC8", "#FF9A3D", "#B35DFF"}, ice = {"#FFFFFF", "#4DD0FF"},
    toxic = {"#4DDB6E", "#000000"}, royal = {"#B35DFF", "#FFC83D"},
}
local ANIMATED_COLOR_LIST = {
    "bw", "redblack", "goldwhite", "fire", "ocean", "neon", "sunset", "ice", "toxic", "royal"
}

local function isAnimatedColor(colorVal)
    return colorVal == "rainbow" or (type(colorVal) == "string" and ANIMATED_COLOR_PALETTES[colorVal] ~= nil)
end

local SystemManager = {
    roles = {}, mutes = {}, bans = {}, nicks = {}, colors = {}, roleNames = {}, banInfo = {},
}

local function normalizeRoleName(rawRole)
    if type(rawRole) == "table" then
        rawRole = rawRole.role or rawRole.Role or rawRole.name or rawRole.Name
    end
    if type(rawRole) ~= "string" then
        return nil
    end
    return ROLE_ALIASES[string.lower(trimWhitespace(rawRole))]
end

local function parseTimestampMap(rawTable)
    local result = {}
    if type(rawTable) == "table" then
        for userId, expiry in pairs(rawTable) do
            local numExpiry = tonumber(expiry)
            if numExpiry then
                result[tostring(userId)] = numExpiry
            end
        end
    end
    return result
end

function SystemManager.refresh()
    local response = firebaseRequest("GET", SYSTEM_PATH)
    if not response.Success then
        warn(
            "[George chat] Could not read System from Firebase: " .. tostring(
                response.Error or response.StatusCode or "request failed"
            )
        )
        return false
    end
    local sysData = safeJsonDecode(response.Body)
    if type(sysData) ~= "table" then
        SystemManager.roles, SystemManager.mutes, SystemManager.bans, SystemManager.nicks, SystemManager.colors, SystemManager.roleNames, SystemManager.banInfo =
            {}, {}, {}, {}, {}, {}, {}
        return true
    end
    local parsedRoles = {}
    if type(sysData.Roles) == "table" then
        for uid, roleVal in pairs(sysData.Roles) do
            local normRole = normalizeRoleName(roleVal)
            if normRole then
                parsedRoles[tostring(uid)] = normRole
            end
        end
    end
    local parsedNicks = {}
    if type(sysData.Nicknames) == "table" then
        for uid, nickVal in pairs(sysData.Nicknames) do
            local nickStr = type(nickVal) == "table" and (nickVal.name or nickVal.Name) or nickVal
            if type(nickStr) == "string" and nickStr ~= "" then
                parsedNicks[tostring(uid)] = nickStr
            end
        end
    end
    local parsedColors = {}
    if type(sysData.NameColors) == "table" then
        for uid, colVal in pairs(sysData.NameColors) do
            if type(colVal) == "string" and colVal:match("^#%x%x%x%x%x%x$") then
                parsedColors[tostring(uid)] = string.upper(colVal)
            elseif isAnimatedColor(colVal) then
                parsedColors[tostring(uid)] = colVal
            end
        end
    end
    local parsedRoleNames = {}
    if type(sysData.RoleNames) == "table" then
        for rKey, rVal in pairs(sysData.RoleNames) do
            local normKey = ROLE_ALIASES[string.lower(tostring(rKey))]
            local labelStr = type(rVal) == "table" and (rVal.name or rVal.Name) or rVal
            if normKey and type(labelStr) == "string" and labelStr ~= "" then
                parsedRoleNames[normKey] = labelStr
            end
        end
    end

    local parsedBanInfo = {}
    if type(sysData.BanInfo) == "table" then
        for uid, infoTable in pairs(sysData.BanInfo) do
            if type(infoTable) == "table" then
                parsedBanInfo[tostring(uid)] = infoTable
            end
        end
    end
    SystemManager.roles = parsedRoles
    SystemManager.mutes = parseTimestampMap(sysData.Muted)
    SystemManager.bans = parseTimestampMap(sysData.Banned)
    SystemManager.nicks = parsedNicks
    SystemManager.colors = parsedColors
    SystemManager.roleNames = parsedRoleNames
    SystemManager.banInfo = parsedBanInfo
    return true
end
function SystemManager.roleOf(userId)
    if isOfficialOwner(userId) then
        return "Owner"
    end
    local storedRole = SystemManager.roles[tostring(userId)] or "Member"
    -- يمنع منح رتبة Owner لحساب آخر من بيانات Firebase.
    if storedRole == "Owner" then
        return "Admin"
    end
    return storedRole
end
function SystemManager.roleLabel(roleName)
    return SystemManager.roleNames[roleName] or DEFAULT_ROLE_LABELS[roleName] or roleName
end
local function checkActiveExpiry(mapTable, userId)
    local expiry = mapTable[tostring(userId)]
    if expiry and expiry > os.time() then
        return expiry
    end
    return nil
end
function SystemManager.isMuted(userId)
    if isOfficialOwner(userId) then return nil end
    return checkActiveExpiry(SystemManager.mutes, userId)
end
function SystemManager.isBanned(userId)
    if isOfficialOwner(userId) then return nil end
    return checkActiveExpiry(SystemManager.bans, userId)
end
function SystemManager.style(userId)
    local uidStr = tostring(userId)
    local role = SystemManager.roleOf(uidStr)
    local roleTag = ""
    if role ~= "Member" then
        roleTag = string.format(
            '<font color="%s">[%s]</font> ', ROLE_COLORS[role] or "#FFFFFF",
            escapeRichText(SystemManager.roleLabel(role))
        )
    end
    return {
        name = SystemManager.nicks[uidStr],
        color = SystemManager.colors[uidStr] or ROLE_COLORS[role], tag = roleTag, role = role
    }
end
function SystemManager.formatDuration(seconds)
    if seconds >= 315360000 then
        return "دائم"
    end
    seconds = math.max(1, math.floor(seconds))
    local days = math.floor(seconds / 86400)
    local hours = math.floor((seconds % 86400) / 3600)
    local minutes = math.floor((seconds % 3600) / 60)
    local parts = {}
    if days > 0 then
        table.insert(parts, days .. " يوم")
    end
    if hours > 0 then
        table.insert(parts, hours .. " ساعة")
    end
    if minutes > 0 then
        table.insert(parts, minutes .. " دقيقة")
    end
    if #parts == 0 then
        table.insert(parts, seconds .. " ثانية")
    end
    return table.concat(parts, " ")
end
local function parseDurationString(durationStr)
    durationStr = string.lower(trimWhitespace(durationStr))
    if durationStr == "perm" or durationStr == "permanent" or durationStr == "دائم" then
        return PERMANENT_TIMESTAMP - os.time(), true
    end
    local numVal, unit = durationStr:match("^(%d+)(%a?)$")
    numVal = tonumber(numVal)
    if not numVal or numVal <= 0 then
        return nil
    end
    local multiplier = ({[""] = 60, s = 1, m = 60, h = 3600, d = 86400, w = 604800})[unit]
    if not multiplier then
        return nil
    end
    return numVal * multiplier, false
end
local COLOR_NAME_MAP = {
    red = "#FF4D4D", blue = "#4D8DFF", green = "#4DDB6E", yellow = "#FFE24D", orange = "#FF9A3D",
    purple = "#B35DFF", pink = "#FF7AC8", cyan = "#4DD0FF", white = "#FFFFFF", gold = "#FFC83D",
    black = "#000000", ["احمر"] = "#FF4D4D", ["أحمر"] = "#FF4D4D", ["ازرق"] = "#4D8DFF",
    ["أزرق"] = "#4D8DFF", ["اخضر"] = "#4DDB6E", ["أخضر"] = "#4DDB6E",
    ["اصفر"] = "#FFE24D", ["أصفر"] = "#FFE24D", ["برتقالي"] = "#FF9A3D",
    ["بنفسجي"] = "#B35DFF", ["وردي"] = "#FF7AC8", ["سماوي"] = "#4DD0FF",
    ["ابيض"] = "#FFFFFF", ["أبيض"] = "#FFFFFF", ["ذهبي"] = "#FFC83D",
    ["اسود"] = "#000000", ["أسود"] = "#000000", rainbow = "rainbow",
    ["رينبو"] = "rainbow", ["قوس"] = "rainbow", bw = "bw", ["اسودابيض"] = "bw",
    ["أسودأبيض"] = "bw", redblack = "redblack", ["احمراسود"] = "redblack",
    ["أحمرأسود"] = "redblack", goldwhite = "goldwhite", ["ذهبيابيض"] = "goldwhite",
    fire = "fire", ["نار"] = "fire", ocean = "ocean", ["محيط"] = "ocean", neon = "neon",
    ["نيون"] = "neon", sunset = "sunset", ["غروب"] = "sunset", ice = "ice",
    ["جليد"] = "ice", toxic = "toxic", ["سم"] = "toxic", royal = "royal",
    ["ملكي"] = "royal",
}
local function resolveColorValue(inputStr)
    inputStr = string.lower(trimWhitespace(inputStr))
    if COLOR_NAME_MAP[inputStr] then
        return COLOR_NAME_MAP[inputStr]
    end
    local hexMatch = inputStr:match("^#?(%x%x%x%x%x%x)$")
    if hexMatch then
        return "#" .. string.upper(hexMatch)
    end
    return nil
end
local lastFirebaseError = ""
local function firebaseWrite(method, path, bodyData)
    local response = firebaseRequest(method, path, bodyData)
    if not response.Success then
        local statusStr = tostring(response.StatusCode or "?")
        local bodyStr = tostring(response.Body or "")
        if bodyStr == "" then
            bodyStr = tostring(response.Error or "")
        end
        if #bodyStr > 120 then
            bodyStr = bodyStr:sub(1, 120)
        end
        lastFirebaseError = "HTTP " .. statusStr .. " " .. bodyStr
        warn("[George chat] Firebase rejected write to " .. path .. ": " .. lastFirebaseError)
        return false
    end
    lastFirebaseError = ""
    return true
end
local function getWriteErrorMessage()
    return "رفضت Firebase الكتابة (" .. lastFirebaseError .. ")"
end
local function logAdminAudit(actionName, targetId, detailsText)
    firebaseWrite(
        "POST", "audit",
        HttpService:JSONEncode(
            {
                actorId = LocalPlayer.UserId, actorName = LocalPlayer.Name, action = actionName,
                targetId = targetId, details = detailsText, timestamp = os.time(),
            }
        )
    )
end
local function truncateUtf8(str, maxChars)
    str = tostring(str or "")
    local len = utf8.len(str)
    if not len then
        return ""
    end
    if len <= maxChars then
        return str
    end
    local byteOffset = utf8.offset(str, maxChars + 1)
    return byteOffset and str:sub(1, byteOffset - 1) or str
end
local playerLookupCache = {}
local function findTargetPlayer(queryStr)
    queryStr = trimWhitespace(queryStr)
    if queryStr == "" then
        return nil
    end
    local cached = playerLookupCache[string.lower(queryStr)]
    if cached and cached.expiresAt > os.clock() then
        return cached.userId, cached.userName, cached.displayName
    end
    if string.lower(queryStr) == "me" or queryStr == "انا" or queryStr == "أنا" then
        return LocalPlayer.UserId, LocalPlayer.Name, LocalPlayer.DisplayName
    end
    local numericId = tonumber(queryStr)
    if numericId then
        local onlinePlr = Players:GetPlayerByUserId(numericId)
        if onlinePlr then
            return onlinePlr.UserId, onlinePlr.Name, onlinePlr.DisplayName
        end
        local ok, fetchedName = pcall(
            function()
                return Players:GetNameFromUserIdAsync(numericId)
            end
        )
        if ok then
            return numericId, fetchedName, fetchedName
        end
        return nil
    end
    local lowerQuery = string.lower(queryStr)
    for _, plr in ipairs(Players:GetPlayers()) do
        if string.sub(string.lower(plr.Name), 1, #lowerQuery) == lowerQuery or string.sub(
            string.lower(plr.DisplayName), 1, #lowerQuery
        ) == lowerQuery then
            return plr.UserId, plr.Name, plr.DisplayName
        end
    end
    for uidStr, info in pairs(SystemManager.banInfo) do
        local uName = string.lower(tostring(info.userName or ""))
        local dName = string.lower(tostring(info.displayName or ""))
        if string.sub(uName, 1, #lowerQuery) == lowerQuery or string.sub(dName, 1, #lowerQuery) == lowerQuery then
            return
                tonumber(uidStr), info.userName or uidStr,
                info.displayName or info.userName or uidStr
        end
    end
    return nil
end
local STICKER_ITEMS = {
    {key = "laugh", type = "emoji", value = "😂"},
    {key = "heart", type = "emoji", value = "❤️"},
    {key = "like", type = "emoji", value = "👍"}, {key = "cry", type = "emoji", value = "😭"},
    {key = "fire", type = "emoji", value = "🔥"}, {key = "cool", type = "emoji", value = "😎"},
    {key = "party", type = "emoji", value = "🥳"},
    {key = "angry", type = "emoji", value = "😡"},
    {key = "skull", type = "emoji", value = "💀"}, {key = "pray", type = "emoji", value = "🙏"},
    {key = "love", type = "emoji", value = "😍"}, {key = "tada", type = "emoji", value = "🎉"},
}
do
    local assetIds = {
        "86336709074077", "139741926623794", "94021177383197", "122169582163546", "91689480739185",
        "128206941638669", "94433422552414", "134375974192668", "130368444127818", "98526009112930",
        "131098290520080", "115919279365669", "76958994444775", "84785658530383", "101146541690616",
        "75971558346950", "86948616928582", "92946959090730", "79937896838127", "136715337972321",
        "103921007681560", "80326528456194", "71638879650420", "74399481230542", "104679573737469",
        "116620362272399", "119531000446249", "93163855973550", "116431175390835",
        "104854470548201", "80157054066075", "125052989500568", "139863023298306", "89015750606544",
        "91938714688502", "139128236887832", "137386267869413", "73411421171511", "119109260332104",
        "96916903736461", "97024398389133", "129012384792831", "136836756972413", "89709462769666",
        "110452579373621", "119620594588181", "94969628121564", "134919232918783",
        "136879380150763", "101510223937716", "104699897840940", "139128678756932",
        "74372689003599", "116158098410279", "117363694930129", "73388041689497", "80632691471517",
        "88685674294834", "113252350702977", "82760559484667", "85269218361147", "91446227201061",
        "131825642772993", "83488750494628", "107382495564278", "89347217517225", "70514243253567",
        "100956567958166", "136672362562649", "71645772901627", "103132892959691", "90364933157263",
        "132425529210764", "72694981827877", "76926491557689", "111021865740008", "96376722978692",
        "127056679363364", "134522073255278", "106435865600563", "91792036280357",
        "132716700994483", "71358692358836", "107094065601074", "98080953984116", "100985738475871",
        "79285321382888", "82716683136770", "84062115733603", "82443773212358", "139103226283110",
        "102667822545867", "75166516948426", "108443241948299", "100913429736788",
        "126155452969559", "76528918733148", "139746534721570", "107882158860216", "99467189295335",
        "10180536602", "7784574127", "96463708021010", "124145396344946", "77449075537615",
        "86278563388796", "75030286063678", "91965007204396", "135700976643537", "81437059666138",
        "112947637609310", "9535816766", "17597703320", "13166065031", "94625331166483",
        "103845863474380", "7530801913", "71992024065641", "16022747924", "84406977929953",
        "11818627075", "2094272667", "2790989672", "14334644220", "14107602842", "130121292590990",
        "129040222524985", "87239554144904", "107949395268622", "100722574482118", "10843005100",
        "130819442854007", "85407192167743", "116671713835756", "113433225859507",
        "135626579756980", "82732486060449", "139957369535197", "76041428119690", "121519423315170",
        "93373631313287", "97394539876577", "101940253916665", "78230203607312", "80353264115457",
        "101341480444341", "137764081130069", "129411122687899", "108586661676568",
        "139170316377078", "131387856318248", "85031627481050", "90949982441987", "123566128421906",
        "100644268219896", "114738142020573", "129436581353076", "107530665828884",
        "76701301100474", "106993995656210", "130995533340059", "131265228995244",
        "101193349519482", "125579400587832", "131777963439240", "96071386522392",
        "100128373450992", "93950633262670", "77922945260423", "95459780800070", "13138639101",
        "114817456427928", "83110602515524", "13423732226", "114378743555120", "124389524534393",
        "131740449428596", "107876597203474", "83960085771129", "8373881910", "126135942985924",
        "124247673107096", "88542112978385", "102082261254801", "1037608395", "112797727419132",
        "70394982858921", "134489420818071", "122335366805072", "1107231023", "102457261441513",
        "133134971626967", "138553332358143", "74304972370571", "7371693428", "80348936684466",
        "73734598205579", "139102852885974", "74341686656768", "6675554347", "130292610260037",
        "78136759935135", "80268961445679", "906541849", "1159595282",
    }
    for _, assetId in ipairs(assetIds) do
        table.insert(
            STICKER_ITEMS,
            {key = assetId, type = "image", value = "rbxthumb://type=Asset&id=" .. assetId .. "&w=420&h=420"}
        )
    end
end
local STICKERS_BY_KEY = {}
for _, item in ipairs(STICKER_ITEMS) do
    STICKERS_BY_KEY[item.key] = item
end

local guiParent = (gethui and gethui()) or CoreGui or LocalPlayer:WaitForChild("PlayerGui")
local oldGui = guiParent:FindFirstChild("GeorgeChatGui")
if oldGui then
    oldGui:Destroy()
end

local chatScreenGui = Instance.new("ScreenGui")
chatScreenGui.Name = "GeorgeChatGui"
chatScreenGui.IgnoreGuiInset = true
chatScreenGui.ResetOnSpawn = false
chatScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
chatScreenGui.Parent = guiParent

local mainChatFrame = Instance.new("Frame")
mainChatFrame.Name = "MainChat"
mainChatFrame.BackgroundColor3 = Color3.fromRGB(9, 16, 28)
mainChatFrame.BackgroundTransparency = 0.04
mainChatFrame.BorderSizePixel = 0
mainChatFrame.Position = UDim2.new(0.5, -195, 0.5, -155)
mainChatFrame.Size = UDim2.new(0, 390, 0, 310)
mainChatFrame.ClipsDescendants = false
mainChatFrame.Parent = chatScreenGui
Instance.new("UICorner", mainChatFrame).CornerRadius = UDim.new(0, 22)
local mainOutline = Instance.new("UIStroke")
mainOutline.Name = "NeonAquaOutline"
mainOutline.Color = Color3.fromRGB(34, 211, 238)
mainOutline.Thickness = 1.7
mainOutline.Transparency = 0.18
mainOutline.Parent = mainChatFrame
local mainGradient = Instance.new("UIGradient")
mainGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(13, 31, 48)),
    ColorSequenceKeypoint.new(0.55, Color3.fromRGB(7, 14, 26)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 39, 48)),
})
mainGradient.Rotation = 35
mainGradient.Parent = mainChatFrame

do
    local uiScale = Instance.new("UIScale")
    uiScale.Scale = 1
    uiScale.Parent = mainChatFrame

    local resizeGrip = Instance.new("TextButton")
    resizeGrip.Name = "ResizeGrip"
    resizeGrip.Size = UDim2.fromOffset(22, 22)
    resizeGrip.AnchorPoint = Vector2.new(1, 1)
    resizeGrip.Position = UDim2.new(1, 0, 1, 0)
    resizeGrip.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    resizeGrip.BackgroundTransparency = 0.12
    resizeGrip.BorderSizePixel = 0
    resizeGrip.AutoButtonColor = false
    resizeGrip.Text = "◢"
    resizeGrip.TextColor3 = Color3.fromRGB(235, 235, 235)
    resizeGrip.TextSize = 13
    resizeGrip.ZIndex = 60
    resizeGrip.Parent = mainChatFrame
    Instance.new("UICorner", resizeGrip).CornerRadius = UDim.new(0, 5)

    local isResizing, startY, startScale, activeTouch = false, 0, 1, nil
    local function isPointerInput(input)
        return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
    end
    resizeGrip.InputBegan:Connect(
        function(input)
            if isPointerInput(input) then
                isResizing = true
                activeTouch = input.UserInputType == Enum.UserInputType.Touch and input or nil
                startY = input.Position.Y
                startScale = uiScale.Scale
            end
        end
    )
    UserInputService.InputChanged:Connect(
        function(input)
            if not isResizing then
                return
            end
            if input.UserInputType == Enum.UserInputType.MouseMovement or (activeTouch and input == activeTouch) or input.UserInputType == Enum.UserInputType.Touch then
                uiScale.Scale = math.clamp(
                    startScale + ((input.Position.Y - startY) / 220), 0.65, 1.65
                )
            end
        end
    )
    UserInputService.InputEnded:Connect(
        function(input)
            if isPointerInput(input) then
                isResizing = false;
                activeTouch = nil
            end
        end
    )
end

local dragHandle = Instance.new("TextButton")
dragHandle.Name = "DragHandle"
dragHandle.AutoButtonColor = false
dragHandle.BackgroundColor3 = Color3.fromRGB(16, 34, 52)
dragHandle.BackgroundTransparency = 0.04
dragHandle.BorderSizePixel = 0
dragHandle.Position = UDim2.new(0, 0, 0, 0)
dragHandle.Size = UDim2.new(1, 0, 0, 27)
dragHandle.Font = Enum.Font.GothamBold
dragHandle.Text = "GEORGE  /  CHAT SPACE"
dragHandle.TextXAlignment = Enum.TextXAlignment.Center
dragHandle.TextColor3 = Color3.fromRGB(103, 232, 249)
dragHandle.TextSize = 13
dragHandle.Parent = mainChatFrame
Instance.new("UICorner", dragHandle).CornerRadius = UDim.new(0, 22)

local publicMessagesScroll = Instance.new("ScrollingFrame")
publicMessagesScroll.Name = "Messages"
publicMessagesScroll.BackgroundTransparency = 1
publicMessagesScroll.BorderSizePixel = 0
publicMessagesScroll.Position = UDim2.new(0, 8, 0, 31)
publicMessagesScroll.Size = UDim2.new(1, -16, 1, -87)
publicMessagesScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
publicMessagesScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
publicMessagesScroll.ScrollBarThickness = 2
publicMessagesScroll.ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
publicMessagesScroll.Parent = mainChatFrame
do
    local listLayout = Instance.new("UIListLayout")
    listLayout.Padding = UDim.new(0, 4)
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    listLayout.Parent = publicMessagesScroll
end

local privateHeaderLabel = Instance.new("TextLabel")
privateHeaderLabel.Name = "PrivateHeader"
privateHeaderLabel.BackgroundTransparency = 1
privateHeaderLabel.Position = UDim2.new(0, 8, 0, 30)
privateHeaderLabel.Size = UDim2.new(1, -58, 0, 20)
privateHeaderLabel.Font = Enum.Font.GothamBold
privateHeaderLabel.Text = ""
privateHeaderLabel.TextColor3 = Color3.fromRGB(210, 180, 255)
privateHeaderLabel.TextSize = 11
privateHeaderLabel.TextXAlignment = Enum.TextXAlignment.Left
privateHeaderLabel.TextTruncate = Enum.TextTruncate.AtEnd
privateHeaderLabel.Visible = false
privateHeaderLabel.Parent = mainChatFrame

local exitPrivateButton = Instance.new("TextButton")
exitPrivateButton.Name = "ExitPrivateChat"
exitPrivateButton.Position = UDim2.new(1, -48, 0, 30)
exitPrivateButton.Size = UDim2.new(0, 40, 0, 19)
exitPrivateButton.BackgroundColor3 = Color3.fromRGB(55, 45, 65)
exitPrivateButton.BorderSizePixel = 0
exitPrivateButton.Font = Enum.Font.GothamBold
exitPrivateButton.Text = "خروج"
exitPrivateButton.TextColor3 = Color3.fromRGB(255, 255, 255)
exitPrivateButton.TextSize = 10
exitPrivateButton.Visible = false
exitPrivateButton.Parent = mainChatFrame
Instance.new("UICorner", exitPrivateButton).CornerRadius = UDim.new(0, 5)

local privateMessagesScroll = Instance.new("ScrollingFrame")
privateMessagesScroll.Name = "PrivateMessages"
privateMessagesScroll.BackgroundTransparency = 1
privateMessagesScroll.BorderSizePixel = 0
privateMessagesScroll.Position = UDim2.new(0, 8, 0, 53)
privateMessagesScroll.Size = UDim2.new(1, -16, 1, -109)
privateMessagesScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
privateMessagesScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
privateMessagesScroll.ScrollBarThickness = 2
privateMessagesScroll.ScrollBarImageColor3 = Color3.fromRGB(190, 150, 230)
privateMessagesScroll.Visible = false
privateMessagesScroll.Parent = mainChatFrame

local privateMessagesLayout = Instance.new("UIListLayout")
privateMessagesLayout.Padding = UDim.new(0, 4)
privateMessagesLayout.SortOrder = Enum.SortOrder.LayoutOrder
privateMessagesLayout.Parent = privateMessagesScroll

local messageInputBox = Instance.new("TextBox")
messageInputBox.Name = "MessageInput"
messageInputBox.BackgroundColor3 = Color3.fromRGB(14, 31, 47)
messageInputBox.BackgroundTransparency = 0.02
messageInputBox.BorderSizePixel = 0
messageInputBox.Position = UDim2.new(0, 12, 1, -43)
messageInputBox.Size = UDim2.new(1, -112, 0, 34)
messageInputBox.Font = Enum.Font.Gotham
messageInputBox.PlaceholderText = "اكتب رسالتك واضغط Enter..."
messageInputBox.Text = ""
messageInputBox.TextColor3 = Color3.fromRGB(255, 255, 255)
messageInputBox.PlaceholderColor3 = Color3.fromRGB(165, 165, 165)
messageInputBox.TextSize = 14
messageInputBox.TextXAlignment = Enum.TextXAlignment.Left
messageInputBox.ClearTextOnFocus = false
messageInputBox.Parent = mainChatFrame
Instance.new("UICorner", messageInputBox).CornerRadius = UDim.new(0, 7)

local typingIndicatorLabel = Instance.new("TextLabel")
typingIndicatorLabel.Name = "TypingIndicator"
typingIndicatorLabel.BackgroundTransparency = 1
typingIndicatorLabel.Position = UDim2.new(0, 10, 1, -54)
typingIndicatorLabel.Size = UDim2.new(1, -20, 0, 16)
typingIndicatorLabel.Font = Enum.Font.GothamMedium
typingIndicatorLabel.Text = ""
typingIndicatorLabel.TextColor3 = Color3.fromRGB(190, 190, 190)
typingIndicatorLabel.TextSize = 11
typingIndicatorLabel.TextXAlignment = Enum.TextXAlignment.Left
typingIndicatorLabel.TextTruncate = Enum.TextTruncate.AtEnd
typingIndicatorLabel.Parent = mainChatFrame

local stickerToggleButton = Instance.new("TextButton")
stickerToggleButton.Name = "StickerButton"
stickerToggleButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
stickerToggleButton.BorderSizePixel = 0
stickerToggleButton.Position = UDim2.new(1, -88, 1, -36)
stickerToggleButton.Size = UDim2.new(0, 30, 0, 28)
stickerToggleButton.Font = Enum.Font.GothamBold
stickerToggleButton.Text = "⚜"
stickerToggleButton.TextSize = 17
stickerToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
stickerToggleButton.Parent = mainChatFrame
Instance.new("UICorner", stickerToggleButton).CornerRadius = UDim.new(0, 7)

local sendMessageButton = Instance.new("TextButton")
sendMessageButton.Name = "SendButton"
sendMessageButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
sendMessageButton.BackgroundTransparency = 0.12
sendMessageButton.BorderSizePixel = 0
sendMessageButton.Position = UDim2.new(1, -52, 1, -36)
sendMessageButton.Size = UDim2.new(0, 44, 0, 28)
sendMessageButton.Font = Enum.Font.GothamBold
sendMessageButton.Text = "إرسال"
sendMessageButton.TextSize = 11
sendMessageButton.TextColor3 = Color3.fromRGB(0, 0, 0)
sendMessageButton.Parent = mainChatFrame
Instance.new("UICorner", sendMessageButton).CornerRadius = UDim.new(0, 8)
local sendButtonStroke = Instance.new("UIStroke")
sendButtonStroke.Color = Color3.fromRGB(224, 184, 83)
sendButtonStroke.Thickness = 1
sendButtonStroke.Transparency = 0.2
sendButtonStroke.Parent = sendMessageButton

local function createTopBarButton(btnName, iconText, offsetX, bgColor)
    local btn = Instance.new("TextButton")
    btn.Name = btnName
    btn.AnchorPoint = Vector2.new(1, 0)
    btn.Position = UDim2.new(1, offsetX, 0, 5)
    btn.Size = UDim2.new(0, 32, 0, 30)
    btn.BackgroundColor3 = bgColor or Color3.fromRGB(20, 20, 20)
    btn.BackgroundTransparency = 0.2
    btn.BorderSizePixel = 0
    btn.Font = Enum.Font.GothamBold
    btn.Text = iconText
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 16
    btn.Parent = chatScreenGui
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)
    return btn
end

local chatToggleButton = createTopBarButton("ChatToggle", "💬", -12)
local onlineToggleButton = createTopBarButton(
    "OnlineToggle", "👥", -50, Color3.fromRGB(0, 125, 75)
)
local adminToggleButton = createTopBarButton("AdminToggle", "🛡", -88, Color3.fromRGB(110, 75, 0))

local unreadBadgeLabel = Instance.new("TextLabel")
unreadBadgeLabel.Name = "UnreadBadge"
unreadBadgeLabel.AnchorPoint = Vector2.new(1, 0)
unreadBadgeLabel.Position = UDim2.new(1, -8, 0, 31)

unreadBadgeLabel.Size = UDim2.new(0, 19, 0, 14)
unreadBadgeLabel.BackgroundColor3 = Color3.fromRGB(220, 45, 45)
unreadBadgeLabel.BorderSizePixel = 0
unreadBadgeLabel.Font = Enum.Font.GothamBold
unreadBadgeLabel.Text = ""
unreadBadgeLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
unreadBadgeLabel.TextSize = 9
unreadBadgeLabel.Visible = false
unreadBadgeLabel.Parent = chatScreenGui
Instance.new("UICorner", unreadBadgeLabel).CornerRadius = UDim.new(0, 4)
local function createModalPanel(panelName, titleText, panelSize)
    local panel = Instance.new("Frame")
    panel.Name = panelName
    panel.AnchorPoint = Vector2.new(0.5, 0.5)
    panel.Position = UDim2.new(0.5, 0, 0.5, 0)
    panel.Size = panelSize
    panel.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
    panel.BackgroundTransparency = 0.06
    panel.BorderSizePixel = 0
    panel.Visible = false
    panel.Parent = chatScreenGui
    Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 13)
    local panelStroke = Instance.new("UIStroke")
    panelStroke.Color = Color3.fromRGB(34, 211, 238)
    panelStroke.Thickness = 1.1
    panelStroke.Transparency = 0.2
    panelStroke.Parent = panel
    local panelGradient = Instance.new("UIGradient")
    panelGradient.Color = ColorSequence.new(Color3.fromRGB(15, 39, 57), Color3.fromRGB(7, 15, 27))
    panelGradient.Rotation = 90
    panelGradient.Parent = panel
    local titleLbl = Instance.new("TextLabel")
    titleLbl.BackgroundTransparency = 1
    titleLbl.Position = UDim2.new(0, 10, 0, 5)
    titleLbl.Size = UDim2.new(1, -48, 0, 25)
    titleLbl.Font = Enum.Font.GothamBold
    titleLbl.Text = titleText
    titleLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLbl.TextSize = 14
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.Parent = panel
    local closeBtn = Instance.new("TextButton")
    closeBtn.BackgroundTransparency = 1
    closeBtn.Position = UDim2.new(1, -34, 0, 5)
    closeBtn.Size = UDim2.new(0, 26, 0, 25)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.Text = "x"
    closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeBtn.TextSize = 15
    closeBtn.Parent = panel
    closeBtn.MouseButton1Click:Connect(
        function()
            panel.Visible = false
        end
    )
    return panel
end
local onlinePlayersPanel = createModalPanel(
    "OnlinePanel", "🟢 اللاعبون المتصلون", UDim2.new(0, 350, 0, 240)
)
local adminPanel, adminStatusLabel, onlinePlayersScroll, favoritePlayers, stickerPanel
local clearOnlinePlayersList, addOnlinePlayerRow, setStickerPanelOpen, openPrivateChatFunc
local onlineSearchBox = Instance.new("TextBox")
onlineSearchBox.Name = "PlayerSearchBox"
onlineSearchBox.Position = UDim2.new(0, 8, 0, 32)
onlineSearchBox.Size = UDim2.new(1, -16, 0, 25)
onlineSearchBox.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
onlineSearchBox.BorderSizePixel = 0
onlineSearchBox.Font = Enum.Font.Gotham
onlineSearchBox.PlaceholderText = "ابحث باسم اللاعب..."
onlineSearchBox.Text = ""
onlineSearchBox.TextColor3 = Color3.fromRGB(255, 255, 255)
onlineSearchBox.PlaceholderColor3 = Color3.fromRGB(155, 155, 155)
onlineSearchBox.TextSize = 11
onlineSearchBox.ClearTextOnFocus = false
onlineSearchBox.Parent = onlinePlayersPanel
Instance.new("UICorner", onlineSearchBox).CornerRadius = UDim.new(0, 6)
onlinePlayersScroll = Instance.new("ScrollingFrame")
onlinePlayersScroll.BackgroundTransparency = 1
onlinePlayersScroll.BorderSizePixel = 0
onlinePlayersScroll.Position = UDim2.new(0, 8, 0, 62)
onlinePlayersScroll.Size = UDim2.new(1, -16, 1, -70)
onlinePlayersScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
onlinePlayersScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
onlinePlayersScroll.ScrollBarThickness = 3
onlinePlayersScroll.Parent = onlinePlayersPanel
do
    local listLayout = Instance.new("UIListLayout")
    listLayout.Padding = UDim.new(0, 5)
    listLayout.Parent = onlinePlayersScroll
end
onlineSearchBox.FocusLost:Connect(function()
    local q = string.lower(trimWhitespace(onlineSearchBox.Text))
    for _, row in ipairs(onlinePlayersScroll:GetChildren()) do
        if row:IsA("Frame") then
            local lbl = row:FindFirstChildOfClass("TextLabel")
            row.Visible = q == "" or (lbl and string.find(string.lower(lbl.Text), q, 1, true) ~= nil)
        end
    end
end)
-- إضافات القائمة الرئيسية: الملف الشخصي، الإعدادات، البحث، والمفضّلون.
local toolsMenuButton = createTopBarButton("ToolsMenuToggle", "☰", -204, Color3.fromRGB(35, 35, 35))

-- نقل أزرار التحكم إلى شريط علوي داخل واجهة المحادثة، بتصميم دائري ذهبي.
local function placeHeaderControl(button, offsetX, accentColor)
    button.Parent = mainChatFrame
    button.AnchorPoint = Vector2.new(1, 0)
    button.Position = UDim2.new(1, offsetX, 0, 2)
    button.Size = UDim2.fromOffset(25, 23)
    button.BackgroundColor3 = Color3.fromRGB(15, 39, 57)
    button.BackgroundTransparency = 0.04
    button.BorderSizePixel = 0
    button.TextSize = 13
    button.ZIndex = 20
    local corner = button:FindFirstChildOfClass("UICorner")
    if corner then corner.CornerRadius = UDim.new(0, 9) end
    local stroke = Instance.new("UIStroke")
    stroke.Color = accentColor or Color3.fromRGB(34, 211, 238)
    stroke.Thickness = 1.15
    stroke.Transparency = 0.12
    stroke.Parent = button
    local baseColor = button.BackgroundColor3
    button.MouseEnter:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundColor3 = Color3.fromRGB(20, 90, 105), Size = UDim2.fromOffset(29, 27)
        }):Play()
        stroke.Transparency = 0
    end)
    button.MouseLeave:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundColor3 = baseColor, Size = UDim2.fromOffset(27, 25)
        }):Play()
        stroke.Transparency = 0.12
    end)
end

placeHeaderControl(toolsMenuButton, -5, Color3.fromRGB(34, 211, 238))
placeHeaderControl(adminToggleButton, -39, Color3.fromRGB(129, 140, 248))
placeHeaderControl(onlineToggleButton, -73, Color3.fromRGB(52, 211, 153))
placeHeaderControl(chatToggleButton, -107, Color3.fromRGB(34, 211, 238))
unreadBadgeLabel.Parent = chatToggleButton
unreadBadgeLabel.AnchorPoint = Vector2.new(1, 0)
unreadBadgeLabel.Position = UDim2.new(1, 3, 0, -5)
unreadBadgeLabel.Size = UDim2.fromOffset(16, 12)
unreadBadgeLabel.ZIndex = 25
-- زر خارجي صغير لإعادة فتح الواجهة بعد إخفائها.
local chatRestoreButton = createTopBarButton("ChatRestore", "💬", -12, Color3.fromRGB(18, 18, 18))
chatRestoreButton.Visible = false
chatRestoreButton.Size = UDim2.fromOffset(30, 28)
chatRestoreButton.AnchorPoint = Vector2.new(0.5, 1)
chatRestoreButton.Position = UDim2.new(0.5, 0, 1, -22)
Instance.new("UIStroke", chatRestoreButton).Color = Color3.fromRGB(34, 211, 238)
local toolsMenuPanel = createModalPanel("ToolsMenuPanel", "القائمة الرئيسية", UDim2.new(0, 270, 0, 370))
local toolsMenuScroll = Instance.new("ScrollingFrame")
toolsMenuScroll.Name = "ToolsMenuItems"
toolsMenuScroll.BackgroundTransparency = 1
toolsMenuScroll.BorderSizePixel = 0
toolsMenuScroll.Position = UDim2.new(0, 10, 0, 34)
toolsMenuScroll.Size = UDim2.new(1, -20, 1, -44)
toolsMenuScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
toolsMenuScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
toolsMenuScroll.ScrollBarThickness = 2
toolsMenuScroll.Parent = toolsMenuPanel
local toolsMenuLayout = Instance.new("UIListLayout")
toolsMenuLayout.Padding = UDim.new(0, 6)
toolsMenuLayout.Parent = toolsMenuScroll
local function createToolsMenuItem(label, icon, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -4, 0, 34)
    b.BackgroundColor3 = Color3.fromRGB(15, 39, 57)
    b.BorderSizePixel = 0
    b.Font = Enum.Font.GothamBold
    b.Text = icon .. "  " .. label
    b.TextColor3 = Color3.fromRGB(245, 245, 245)
    b.TextSize = 12
    b.Parent = toolsMenuScroll
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 9)
    local itemStroke = Instance.new("UIStroke")
    itemStroke.Color = Color3.fromRGB(34, 211, 238)
    itemStroke.Thickness = 0.8
    itemStroke.Transparency = 0.58
    itemStroke.Parent = b
    local itemGradient = Instance.new("UIGradient")
    itemGradient.Color = ColorSequence.new(Color3.fromRGB(18, 57, 76), Color3.fromRGB(9, 22, 36))
    itemGradient.Rotation = 0
    itemGradient.Parent = b
    b.MouseEnter:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.13), {BackgroundColor3 = Color3.fromRGB(20, 88, 105)}):Play()
        itemStroke.Transparency = 0.12
    end)
    b.MouseLeave:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.13), {BackgroundColor3 = Color3.fromRGB(15, 39, 57)}):Play()
        itemStroke.Transparency = 0.58
    end)
    b.MouseButton1Click:Connect(function()
        toolsMenuPanel.Visible = false
        callback()
    end)
    return b
end
local profilePanel = createModalPanel("MyProfilePanel", "ملفي الشخصي", UDim2.new(0, 280, 0, 190))
local profileInfo = Instance.new("TextLabel")
profileInfo.BackgroundTransparency = 1
profileInfo.Position = UDim2.new(0, 12, 0, 40)
profileInfo.Size = UDim2.new(1, -24, 1, -52)
profileInfo.Font = Enum.Font.Gotham
profileInfo.TextColor3 = Color3.fromRGB(240, 240, 240)
profileInfo.TextSize = 13
profileInfo.TextWrapped = true
profileInfo.TextYAlignment = Enum.TextYAlignment.Top
profileInfo.Parent = profilePanel
local announcementPanel = createModalPanel("AnnouncementPanel", "📢 إرسال إعلان", UDim2.new(0, 300, 0, 170))
local announcementInput = Instance.new("TextBox")
announcementInput.Position = UDim2.new(0, 10, 0, 42)
announcementInput.Size = UDim2.new(1, -20, 0, 62)
announcementInput.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
announcementInput.BorderSizePixel = 0
announcementInput.Font = Enum.Font.Gotham
announcementInput.PlaceholderText = "اكتب نص الإعلان..."
announcementInput.Text = ""
announcementInput.TextColor3 = Color3.fromRGB(255, 255, 255)
announcementInput.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
announcementInput.TextSize = 12
announcementInput.TextWrapped = true
announcementInput.ClearTextOnFocus = false
announcementInput.Parent = announcementPanel
Instance.new("UICorner", announcementInput).CornerRadius = UDim.new(0, 7)
local sendAnnouncementButton = Instance.new("TextButton")
sendAnnouncementButton.Position = UDim2.new(0, 10, 1, -48)
sendAnnouncementButton.Size = UDim2.new(1, -20, 0, 34)
sendAnnouncementButton.BackgroundColor3 = Color3.fromRGB(170, 125, 35)
sendAnnouncementButton.BorderSizePixel = 0
sendAnnouncementButton.Font = Enum.Font.GothamBold
sendAnnouncementButton.Text = "إرسال الإعلان"
sendAnnouncementButton.TextColor3 = Color3.fromRGB(255, 255, 255)
sendAnnouncementButton.TextSize = 12
sendAnnouncementButton.Parent = announcementPanel
Instance.new("UICorner", sendAnnouncementButton).CornerRadius = UDim.new(0, 7)
sendAnnouncementButton.MouseButton1Click:Connect(function()
    local message = trimWhitespace(announcementInput.Text)
    if message == "" then showSystemNotification("الإعلانات", "اكتب نص الإعلان أولاً."); return end
    if getUtf8Length(message) > MAX_MESSAGE_LENGTH then showSystemNotification("الإعلانات", "الإعلان أطول من الحد المسموح."); return end
    SystemManager.refresh()
    local role = SystemManager.roleOf(LocalPlayer.UserId)
    if (ROLE_LEVELS[role] or 0) < ROLE_LEVELS.Admin then showSystemNotification("الإعلانات", "ما عندك صلاحية إرسال إعلان."); return end
    local ok = firebaseWrite("POST", ANNOUNCEMENT_PATH, HttpService:JSONEncode({Message = truncateUtf8(message, 220), PostedBy = "[" .. SystemManager.roleLabel(role) .. "] " .. LocalPlayer.DisplayName, PostedAt = os.time()}))
    if ok then announcementInput.Text = ""; announcementPanel.Visible = false; showSystemNotification("الإعلانات", "تم إرسال الإعلان.") else showSystemNotification("الإعلانات", getWriteErrorMessage()) end
end)
local favoritesPanel = createModalPanel("FavoritesPanel", "⭐ المفضّلون", UDim2.new(0, 320, 0, 250))
local favoritesScroll = Instance.new("ScrollingFrame")
favoritesScroll.BackgroundTransparency = 1
favoritesScroll.BorderSizePixel = 0
favoritesScroll.Position = UDim2.new(0, 8, 0, 34)
favoritesScroll.Size = UDim2.new(1, -16, 1, -42)
favoritesScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
favoritesScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
favoritesScroll.ScrollBarThickness = 2
favoritesScroll.Parent = favoritesPanel
local favoritesLayout = Instance.new("UIListLayout")
favoritesLayout.Padding = UDim.new(0, 5)
favoritesLayout.Parent = favoritesScroll
local function refreshFavoritesPanel()
    for _, child in ipairs(favoritesScroll:GetChildren()) do
        if child ~= favoritesLayout then child:Destroy() end
    end
    local count = 0
    for uid, info in pairs(favoritePlayers) do
        count += 1
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(1, -4, 0, 32)
        b.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
        b.BorderSizePixel = 0
        b.Font = Enum.Font.Gotham
        b.TextColor3 = Color3.fromRGB(255, 220, 110)
        b.TextSize = 12
        b.Text = "★  " .. tostring(info.DisplayName or info.Username or uid) .. "  — رسالة خاصة"
        b.Parent = favoritesScroll
        Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
        b.MouseButton1Click:Connect(function()
            if openPrivateChatFunc then openPrivateChatFunc(info.UserId, info.DisplayName or info.Username) end
            favoritesPanel.Visible = false
        end)
    end
    if count == 0 then
        local empty = Instance.new("TextLabel")
        empty.BackgroundTransparency = 1
        empty.Size = UDim2.new(1, -4, 0, 40)
        empty.Font = Enum.Font.Gotham
        empty.Text = "ما ضفت أي لاعب للمفضّلين بعد.\nافتح المتصلين واضغط ☆ يم اسم اللاعب."
        empty.TextColor3 = Color3.fromRGB(190, 190, 190)
        empty.TextSize = 11
        empty.TextWrapped = true
        empty.Parent = favoritesScroll
    end
end
local function openOnlinePanelForSearch()
    onlinePlayersPanel.Visible = true
    adminPanel.Visible = false
    toolsMenuPanel.Visible = false
    local searchBox = onlinePlayersPanel:FindFirstChild("PlayerSearchBox")
    if searchBox then searchBox:CaptureFocus() end
    local res = firebaseRequest("GET", ONLINE_PLAYERS_PATH)
    clearOnlinePlayersList()
    local data = res.Success and safeJsonDecode(res.Body) or nil
    if type(data) == "table" then
        local now = os.time()
        for _, info in pairs(data) do
            if type(info) == "table" and now - (tonumber(info.LastSeen) or 0) <= ONLINE_TIMEOUT_SECONDS then addOnlinePlayerRow(info) end
        end
    end
end
createToolsMenuItem("المتصلون", "👥", openOnlinePanelForSearch)
createToolsMenuItem("الرسائل الخاصة", "✉️", openOnlinePanelForSearch)
createToolsMenuItem("الملصقات", "🖼️", function() setStickerPanelOpen(not stickerPanel.Visible) end)
createToolsMenuItem("ملفي الشخصي", "👤", function()
    profileInfo.Text = "اسم العرض: " .. LocalPlayer.DisplayName .. "\nاسم المستخدم: @" .. LocalPlayer.Name .. "\nمعرّف الحساب: " .. tostring(LocalPlayer.UserId)
    profilePanel.Visible = true
end)
createToolsMenuItem("الإعدادات", "⚙️", function()
    mainChatFrame.BackgroundTransparency = mainChatFrame.BackgroundTransparency == 0.16 and 0 or 0.35
    showSystemNotification("الإعدادات", mainChatFrame.BackgroundTransparency == 0 and "تم تفعيل الخلفية السوداء." or "تم تخفيف شفافية الشات.")
end)
createToolsMenuItem("لوحة الإدارة", "🛡️", function()
    if (ROLE_LEVELS[SystemManager.roleOf(LocalPlayer.UserId)] or 0) >= ROLE_LEVELS.Admin then adminPanel.Visible = true else showSystemNotification("لوحة الإدارة", "هذا الزر مخصص للإدارة.") end
end)
createToolsMenuItem("الإعلانات", "📢", function()
    SystemManager.refresh()
    if (ROLE_LEVELS[SystemManager.roleOf(LocalPlayer.UserId)] or 0) >= ROLE_LEVELS.Admin then announcementPanel.Visible = true
    else showSystemNotification("الإعلانات", "إرسال الإعلانات متاح للإدارة فقط.") end
end)
createToolsMenuItem("البحث عن لاعب", "🔎", openOnlinePanelForSearch)
createToolsMenuItem("المفضّلون", "⭐", function() refreshFavoritesPanel(); favoritesPanel.Visible = true end)
toolsMenuButton.MouseButton1Click:Connect(function()
    toolsMenuPanel.Visible = not toolsMenuPanel.Visible
    onlinePlayersPanel.Visible = false
    adminPanel.Visible = false
end)
adminPanel = createModalPanel(
    "AdminPanel", "🛡 George chat — لوحة الإدارة", UDim2.new(0, 390, 0, 410)
)
adminStatusLabel = Instance.new("TextLabel")
adminStatusLabel.BackgroundTransparency = 1
adminStatusLabel.Position = UDim2.new(0, 10, 0, 32)
adminStatusLabel.Size = UDim2.new(1, -20, 0, 25)
adminStatusLabel.Font = Enum.Font.Gotham
adminStatusLabel.Text = "اختر أمراً، ثم اكتب اسم اللاعب لعرض صورته."
adminStatusLabel.TextColor3 = Color3.fromRGB(195, 195, 195)
adminStatusLabel.TextSize = 11
adminStatusLabel.TextWrapped = true
adminStatusLabel.Parent = adminPanel

local commandsHeaderLabel = Instance.new("TextLabel")
commandsHeaderLabel.BackgroundTransparency = 1
commandsHeaderLabel.Position = UDim2.new(0, 10, 0, 57)
commandsHeaderLabel.Size = UDim2.new(1, -20, 0, 18)
commandsHeaderLabel.Font = Enum.Font.GothamBold
commandsHeaderLabel.Text = "الأوامر"
commandsHeaderLabel.TextColor3 = Color3.fromRGB(235, 235, 235)
commandsHeaderLabel.TextSize = 11
commandsHeaderLabel.TextXAlignment = Enum.TextXAlignment.Left
commandsHeaderLabel.Parent = adminPanel

local adminGridFrame = Instance.new("Frame")
adminGridFrame.BackgroundTransparency = 1
adminGridFrame.Position = UDim2.new(0, 10, 0, 77)
adminGridFrame.Size = UDim2.new(1, -20, 0, 88)
adminGridFrame.Parent = adminPanel
do
    local gridLayout = Instance.new("UIGridLayout")
    gridLayout.CellSize = UDim2.new(0, 58, 0, 26)
    gridLayout.CellPadding = UDim2.new(0, 4, 0, 4)
    gridLayout.SortOrder = Enum.SortOrder.LayoutOrder
    gridLayout.Parent = adminGridFrame
end

local ADMIN_COMMANDS_CONFIG = {
    {id = "mute", label = "كتم", target = true, duration = true, value = false},
    {id = "unmute", label = "فك الكتم", target = true},
    {id = "ban", label = "حظر", target = true, duration = true, value = false},
    {id = "unban", label = "فك الحظر", target = true},
    {id = "name", label = "تغيير الاسم", target = true, value = true},
    {id = "color", label = "لون الاسم", target = true, value = true, colors = true},
    {id = "rainbow", label = "🌈 رينبو", target = true},
    {id = "say", label = "قول بلسانه", target = true, value = true},
    {id = "ann", label = "إعلان", value = true},
    {id = "rolename", label = "اسم الرتبة", value = true, role = true},
    {id = "kill", label = "☠ قتل", target = true},
    {id = "bring", label = "⇩ سحب", target = true},
    {id = "kick", label = "👢 طرد", target = true, value = true},
    {id = "banlist", label = "قائمة الحظر"}, {id = "help", label = "المساعدة"},
}

local selectedAdminCommand = ADMIN_COMMANDS_CONFIG[1]
local adminCommandButtons = {}

local targetPlayerBox = Instance.new("TextBox")
targetPlayerBox.Name = "TargetPlayerBox"
targetPlayerBox.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
targetPlayerBox.BorderSizePixel = 0
targetPlayerBox.Position = UDim2.new(0, 10, 0, 169)
targetPlayerBox.Size = UDim2.new(1, -82, 0, 31)
targetPlayerBox.Font = Enum.Font.Gotham
targetPlayerBox.PlaceholderText = "اكتب اسم اللاعب أو UserId"
targetPlayerBox.Text = ""
targetPlayerBox.TextColor3 = Color3.fromRGB(255, 255, 255)
targetPlayerBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
targetPlayerBox.TextSize = 12
targetPlayerBox.ClearTextOnFocus = false
targetPlayerBox.Parent = adminPanel
Instance.new("UICorner", targetPlayerBox).CornerRadius = UDim.new(0, 7)

local targetThumbnailImage = Instance.new("ImageLabel")
targetThumbnailImage.Name = "TargetPlayerThumbnail"
targetThumbnailImage.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
targetThumbnailImage.BorderSizePixel = 0
targetThumbnailImage.Position = UDim2.new(1, -62, 0, 166)
targetThumbnailImage.Size = UDim2.new(0, 52, 0, 52)
targetThumbnailImage.ScaleType = Enum.ScaleType.Crop
targetThumbnailImage.Image = ""
targetThumbnailImage.Visible = false
targetThumbnailImage.Parent = adminPanel
Instance.new("UICorner", targetThumbnailImage).CornerRadius = UDim.new(0, 8)

local targetPlayerInfoLabel = Instance.new("TextLabel")
targetPlayerInfoLabel.BackgroundTransparency = 1
targetPlayerInfoLabel.Position = UDim2.new(0, 10, 0, 202)
targetPlayerInfoLabel.Size = UDim2.new(1, -82, 0, 18)
targetPlayerInfoLabel.Font = Enum.Font.GothamMedium
targetPlayerInfoLabel.Text = ""
targetPlayerInfoLabel.TextColor3 = Color3.fromRGB(230, 230, 230)
targetPlayerInfoLabel.TextSize = 10
targetPlayerInfoLabel.TextTruncate = Enum.TextTruncate.AtEnd
targetPlayerInfoLabel.TextXAlignment = Enum.TextXAlignment.Left
targetPlayerInfoLabel.Parent = adminPanel

local adminValueBox = Instance.new("TextBox")
adminValueBox.Name = "AdminValueBox"
adminValueBox.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
adminValueBox.BorderSizePixel = 0
adminValueBox.Position = UDim2.new(0, 10, 0, 225)
adminValueBox.Size = UDim2.new(1, -20, 0, 30)
adminValueBox.Font = Enum.Font.Gotham
adminValueBox.PlaceholderText = "السبب أو القيمة المطلوبة"
adminValueBox.Text = ""
adminValueBox.TextColor3 = Color3.fromRGB(255, 255, 255)
adminValueBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
adminValueBox.TextSize = 12
adminValueBox.ClearTextOnFocus = false
adminValueBox.Parent = adminPanel
Instance.new("UICorner", adminValueBox).CornerRadius = UDim.new(0, 7)

local durationsContainer = Instance.new("Frame")
durationsContainer.BackgroundTransparency = 1
durationsContainer.Position = UDim2.new(0, 10, 0, 261)
durationsContainer.Size = UDim2.new(1, -20, 0, 27)
durationsContainer.Parent = adminPanel

local DURATION_OPTIONS = {
    {label = "1 دقيقة", value = "1m"}, {label = "10 دقائق", value = "10m"},
    {label = "ساعة", value = "1h"}, {label = "يوم", value = "1d"},
    {label = "دائم", value = "perm"},
}
local selectedDuration = "10m"
local durationButtons = {}
for idx, opt in ipairs(DURATION_OPTIONS) do
    local btn = Instance.new("TextButton")
    btn.Name = "Duration_" .. opt.value
    btn.Position = UDim2.new(0, (idx - 1) * 73, 0, 0)
    btn.Size = UDim2.new(0, 68, 0, 25)
    btn.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
    btn.BorderSizePixel = 0
    btn.Font = Enum.Font.GothamMedium
    btn.Text = opt.label
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 10
    btn.Parent = durationsContainer
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    durationButtons[opt.value] = btn
    btn.MouseButton1Click:Connect(
        function()
            selectedDuration = opt.value
            for val, b in pairs(durationButtons) do
                b.BackgroundColor3 = val == selectedDuration and Color3.fromRGB(225, 225, 225) or Color3.fromRGB(
                    48, 48, 48
                )
                b.TextColor3 = val == selectedDuration and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(
                    255, 255, 255
                )
            end
        end
    )
end

local rolesContainer = Instance.new("Frame")
rolesContainer.BackgroundTransparency = 1
rolesContainer.Position = UDim2.new(0, 10, 0, 261)
rolesContainer.Size = UDim2.new(1, -20, 0, 27)
rolesContainer.Visible = false
rolesContainer.Parent = adminPanel

local ROLE_OPTIONS = {"Owner", "Developer", "Admin"}
local selectedRole = "Admin"
local roleButtons = {}
for idx, rName in ipairs(ROLE_OPTIONS) do
    local btn = Instance.new("TextButton")
    btn.Name = "RoleName_" .. rName
    btn.Position = UDim2.new(0, (idx - 1) * 122, 0, 0)
    btn.Size = UDim2.new(0, 116, 0, 25)
    btn.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
    btn.BorderSizePixel = 0
    btn.Font = Enum.Font.GothamMedium
    btn.Text = rName
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 10
    btn.Parent = rolesContainer
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    roleButtons[rName] = btn
    btn.MouseButton1Click:Connect(
        function()
            selectedRole = rName
            for name, b in pairs(roleButtons) do
                b.BackgroundColor3 = name == selectedRole and Color3.fromRGB(225, 225, 225) or Color3.fromRGB(
                    48, 48, 48
                )
                b.TextColor3 = name == selectedRole and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(
                    255, 255, 255
                )
            end
        end
    )
end

local colorPickerContainer = Instance.new("Frame")
colorPickerContainer.BackgroundTransparency = 1
colorPickerContainer.Position = UDim2.new(0, 10, 0, 261)
colorPickerContainer.Size = UDim2.new(1, -20, 0, 57)
colorPickerContainer.Visible = false
colorPickerContainer.Parent = adminPanel

local SOLID_COLORS = {
    "#FF4D4D", "#FF9A3D", "#FFE24D", "#4DDB6E", "#4DD0FF", "#4D8DFF", "#B35DFF", "#FF7AC8",
    "#FFFFFF"
}
for idx, hexColor in ipairs(SOLID_COLORS) do
    local btn = Instance.new("TextButton")
    btn.Name = "ColorChoice_" .. idx
    btn.Position = UDim2.new(0, (idx - 1) * 37, 0, 0)
    btn.Size = UDim2.new(0, 33, 0, 25)
    btn.BackgroundColor3 = Color3.fromHex(hexColor:sub(2))
    btn.BorderSizePixel = 0
    btn.Text = ""
    btn.Parent = colorPickerContainer
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    btn.MouseButton1Click:Connect(
        function()
            adminValueBox.Text = hexColor
        end
    )
end

local rainbowColorButton = Instance.new("TextButton")
rainbowColorButton.Name = "ColorChoice_Rainbow"
rainbowColorButton.Position = UDim2.new(0, #SOLID_COLORS * 37, 0, 0)
rainbowColorButton.Size = UDim2.new(0, 33, 0, 25)
rainbowColorButton.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
rainbowColorButton.BorderSizePixel = 0
rainbowColorButton.Text = "🌈"
rainbowColorButton.TextSize = 14
rainbowColorButton.Parent = colorPickerContainer
Instance.new("UICorner", rainbowColorButton).CornerRadius = UDim.new(0, 6)
rainbowColorButton.MouseButton1Click:Connect(
    function()
        adminValueBox.Text = "rainbow"
    end
)

for idx, animKey in ipairs(ANIMATED_COLOR_LIST) do
    local palette = ANIMATED_COLOR_PALETTES[animKey]
    local btn = Instance.new("TextButton")
    btn.Name = "AnimColor_" .. animKey
    btn.Position = UDim2.new(0, (idx - 1) * 37, 0, 30)
    btn.Size = UDim2.new(0, 33, 0, 25)
    btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    btn.BorderSizePixel = 0
    btn.Text = ""
    btn.Parent = colorPickerContainer
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    local keypoints = {}
    for kIdx, hex in ipairs(palette) do
        local timePos = (#palette == 1) and 0 or (kIdx - 1) / (#palette - 1)
        table.insert(keypoints, ColorSequenceKeypoint.new(timePos, Color3.fromHex(hex:sub(2))))
    end
    local grad = Instance.new("UIGradient")
    grad.Color = ColorSequence.new(keypoints)
    grad.Rotation = 45
    grad.Parent = btn
    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(120, 120, 120)
    stroke.Thickness = 1
    stroke.Parent = btn
    btn.MouseButton1Click:Connect(
        function()
            adminValueBox.Text = animKey
        end
    )
end

local executeAdminButton = Instance.new("TextButton")
executeAdminButton.Name = "ExecuteAdminAction"
executeAdminButton.BackgroundColor3 = Color3.fromRGB(235, 235, 235)
executeAdminButton.BorderSizePixel = 0
executeAdminButton.Position = UDim2.new(0, 10, 0, 296)
executeAdminButton.Size = UDim2.new(1, -20, 0, 32)
executeAdminButton.Font = Enum.Font.GothamBold
executeAdminButton.Text = "تنفيذ الأمر المحدد"
executeAdminButton.TextColor3 = Color3.fromRGB(0, 0, 0)
executeAdminButton.TextSize = 13
executeAdminButton.Parent = adminPanel
Instance.new("UICorner", executeAdminButton).CornerRadius = UDim.new(0, 7)

local adminHintLabel = Instance.new("TextLabel")
adminHintLabel.BackgroundTransparency = 1
adminHintLabel.Position = UDim2.new(0, 10, 0, 334)
adminHintLabel.Size = UDim2.new(1, -20, 0, 36)
adminHintLabel.Font = Enum.Font.Gotham
adminHintLabel.Text = "اختر الأمر بالأزرار. أدخل الاسم لمعاينة صورة اللاعب قبل التنفيذ."
adminHintLabel.TextColor3 = Color3.fromRGB(175, 175, 175)
adminHintLabel.TextSize = 10
adminHintLabel.TextWrapped = true
adminHintLabel.TextXAlignment = Enum.TextXAlignment.Left
adminHintLabel.Parent = adminPanel

local function updateAdminPanelLayout()
    for _, cmd in ipairs(ADMIN_COMMANDS_CONFIG) do
        local btn = adminCommandButtons[cmd.id]
        if btn then
            local isSelected = cmd.id == selectedAdminCommand.id
            btn.BackgroundColor3 = isSelected and Color3.fromRGB(235, 235, 235) or Color3.fromRGB(
                48, 48, 48
            )
            btn.TextColor3 = isSelected and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(245, 245, 245)
        end
    end
    targetPlayerBox.Visible = selectedAdminCommand.target == true
    targetThumbnailImage.Visible = selectedAdminCommand.target == true and targetThumbnailImage.Image ~= ""
    targetPlayerInfoLabel.Visible = selectedAdminCommand.target == true
    adminValueBox.Visible = selectedAdminCommand.value == true or selectedAdminCommand.duration == true
    durationsContainer.Visible = selectedAdminCommand.duration == true
    rolesContainer.Visible = selectedAdminCommand.role == true
    colorPickerContainer.Visible = selectedAdminCommand.colors == true
    if selectedAdminCommand.id == "name" then
        adminValueBox.PlaceholderText = "الاسم الجديد أو reset"
    elseif selectedAdminCommand.id == "color" then
        adminValueBox.PlaceholderText = "اختر لوناً من الأسفل، أو اكتب #FF0000 أو bw أو reset"
    elseif selectedAdminCommand.id == "say" then
        adminValueBox.PlaceholderText = "الرسالة التي ستُرسل باسم اللاعب"
    elseif selectedAdminCommand.id == "ann" then
        adminValueBox.PlaceholderText = "اكتب نص الإعلان الذي سيظهر للجميع"
    elseif selectedAdminCommand.id == "rolename" then
        adminValueBox.PlaceholderText = "الاسم الجديد للرتبة أو reset"
    elseif selectedAdminCommand.id == "kick" then
        adminValueBox.PlaceholderText = "سبب الطرد (اختياري)"
    elseif selectedAdminCommand.duration then
        adminValueBox.PlaceholderText = "السبب (اختياري)"
    else
        adminValueBox.PlaceholderText = ""
    end
    if selectedAdminCommand.colors then
        executeAdminButton.Position = UDim2.new(0, 10, 0, 326)
        adminHintLabel.Position = UDim2.new(0, 10, 0, 364)
    elseif selectedAdminCommand.duration or selectedAdminCommand.role then
        executeAdminButton.Position = UDim2.new(0, 10, 0, 296)
        adminHintLabel.Position = UDim2.new(0, 10, 0, 334)
    else
        executeAdminButton.Position = UDim2.new(0, 10, 0, 261)
        adminHintLabel.Position = UDim2.new(0, 10, 0, 334)
    end
end

for idx, cmd in ipairs(ADMIN_COMMANDS_CONFIG) do
    local btn = Instance.new("TextButton")
    btn.Name = "AdminAction_" .. cmd.id
    btn.LayoutOrder = idx
    btn.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
    btn.BorderSizePixel = 0
    btn.Font = Enum.Font.GothamBold
    btn.Text = cmd.label
    btn.TextColor3 = Color3.fromRGB(245, 245, 245)
    btn.TextSize = 10
    btn.TextScaled = true
    btn.Parent = adminGridFrame
    local constraint = Instance.new("UITextSizeConstraint")
    constraint.MaxTextSize = 10
    constraint.Parent = btn
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    adminCommandButtons[cmd.id] = btn
    btn.MouseButton1Click:Connect(
        function()
            selectedAdminCommand = cmd
            targetPlayerBox.Text = ""
            adminValueBox.Text = ""
            targetThumbnailImage.Image = ""
            targetPlayerInfoLabel.Text = ""
            updateAdminPanelLayout()
        end
    )
end

local searchRequestId = 0
local function updateTargetPlayerPreview()
    local queryText = trimWhitespace(targetPlayerBox.Text)
    searchRequestId += 1
    local currentReq = searchRequestId
    targetThumbnailImage.Image = ""
    targetThumbnailImage.Visible = false
    targetPlayerInfoLabel.Text = ""
    if queryText == "" then
        targetPlayerInfoLabel.Text = "اكتب اسم اللاعب لعرض صورته"
        return
    end
    targetPlayerInfoLabel.Text = "جارٍ البحث عن اللاعب..."
    task.spawn(
        function()
            local uid, uName, dName = findTargetPlayer(queryText)
            if not uid then
                local numId = tonumber(queryText)
                if numId then
                    uid = numId
                    local ok, name = pcall(
                        function()
                            return Players:GetNameFromUserIdAsync(numId)
                        end
                    )
                    uName = ok and name or queryText
                    dName = uName
                else
                    local ok, fetchedId = pcall(
                        function()
                            return Players:GetUserIdFromNameAsync(queryText)
                        end
                    )
                    if ok then
                        uid = fetchedId;
                        uName = queryText;
                        dName = queryText
                        local plr = Players:GetPlayerByUserId(uid)
                        if plr then
                            uName = plr.Name;
                            dName = plr.DisplayName
                        end
                    end
                end
            end
            if currentReq ~= searchRequestId then
                return
            end
            if not uid then
                targetPlayerInfoLabel.Text = "لم يتم العثور عليه. جرّب اسم المستخدم الصحيح."
                return
            end
            playerLookupCache[string.lower(queryText)] = {
                userId = uid, userName = uName or queryText,
                displayName = dName or uName or queryText, expiresAt = os.clock() + 600
            }
            if uName and uName ~= "" then
                playerLookupCache[string.lower(uName)] = playerLookupCache[string.lower(queryText)]
            end
            local thumbOk, thumbUrl = pcall(
                function()
                    return Players:GetUserThumbnailAsync(
                        uid, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100
                    )
                end
            )
            if currentReq ~= searchRequestId then
                return
            end
            if thumbOk then
                targetThumbnailImage.Image = thumbUrl
            end
            targetThumbnailImage.Visible = true
            targetPlayerInfoLabel.Text = string.format(
                "%s  (@%s)  •  %s", dName or queryText, uName or queryText,
                SystemManager.roleLabel(SystemManager.roleOf(uid))
            )
        end
    )
end

targetPlayerBox:GetPropertyChangedSignal("Text"):Connect(
    function()
        local currentText = targetPlayerBox.Text
        task.delay(
            0.35,
            function()
                if targetPlayerBox.Parent and targetPlayerBox.Text == currentText then
                    updateTargetPlayerPreview()
                end
            end
        )
    end
)

for val, b in pairs(durationButtons) do
    b.BackgroundColor3 = val == selectedDuration and Color3.fromRGB(225, 225, 225) or Color3.fromRGB(
        48, 48, 48
    )
    b.TextColor3 = val == selectedDuration and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(
        255, 255, 255
    )
end
for name, b in pairs(roleButtons) do
    b.BackgroundColor3 = name == selectedRole and Color3.fromRGB(225, 225, 225) or Color3.fromRGB(
        48, 48, 48
    )
    b.TextColor3 = name == selectedRole and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(255, 255, 255)
end
updateAdminPanelLayout()

stickerPanel = Instance.new("Frame")
stickerPanel.Name = "StickerPanel"
stickerPanel.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
stickerPanel.BackgroundTransparency = 0.05
stickerPanel.BorderSizePixel = 0
stickerPanel.AnchorPoint = Vector2.new(0, 0)
stickerPanel.Position = UDim2.new(0, 8, 1, 8)
stickerPanel.Size = UDim2.new(1, -16, 0, 145)
stickerPanel.Visible = false
stickerPanel.ZIndex = 10
stickerPanel.Parent = mainChatFrame
Instance.new("UICorner", stickerPanel).CornerRadius = UDim.new(0, 8)

local stickerScroll = Instance.new("ScrollingFrame")
stickerScroll.BackgroundTransparency = 1
stickerScroll.BorderSizePixel = 0
stickerScroll.Position = UDim2.new(0, 5, 0, 5)
stickerScroll.Size = UDim2.new(1, -10, 1, -10)
stickerScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
stickerScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
stickerScroll.ScrollBarThickness = 3
stickerScroll.ZIndex = 11
stickerScroll.Parent = stickerPanel
do
    local stickerGrid = Instance.new("UIGridLayout")
    stickerGrid.CellSize = UDim2.new(0, 43, 0, 43)
    stickerGrid.CellPadding = UDim2.new(0, 5, 0, 5)
    stickerGrid.Parent = stickerScroll
end
local unreadMessageCount = 0
local processedMessageIds = {}
local processedAnnouncementIds = {}
local animatedTextUpdaters = {}
local lastMessageSentTime = nil
local lastSpamWarningTime = -math.huge
local lastWhisperTarget = nil
local activePrivateChat = nil
local sendPrivateMessageFunc

local function startPrivateChatWithUser(targetUserId, fallbackName)
    task.spawn(
        function()
            local displayName = fallbackName
            local plr = Players:GetPlayerByUserId(targetUserId)
            if plr then
                displayName = plr.Name
            end
            if openPrivateChatFunc then
                openPrivateChatFunc(targetUserId, displayName)
                messageInputBox:CaptureFocus()
            end
        end
    )
end

local function incrementUnreadBadge()
    if mainChatFrame.Visible then
        return
    end
    unreadMessageCount += 1
    unreadBadgeLabel.Text = unreadMessageCount > 99 and "99+" or tostring(unreadMessageCount)
    unreadBadgeLabel.Visible = true
end

local function clearUnreadBadge()
    unreadMessageCount = 0
    unreadBadgeLabel.Text = ""
    unreadBadgeLabel.Visible = false
end

local function trimOldChatMessages()
    local messageItems = {}
    for _, child in ipairs(publicMessagesScroll:GetChildren()) do
        if child:IsA("TextLabel") or child.Name == "StickerMessage" then
            table.insert(messageItems, child)
        end
    end
    table.sort(
        messageItems,
        function(a, b)
            return a.LayoutOrder < b.LayoutOrder
        end
    )
    while #messageItems > MAX_VISIBLE_MESSAGES do
        messageItems[1]:Destroy()
        table.remove(messageItems, 1)
    end
end

local function color3ToHex(color)
    return string.format(
        "#%02X%02X%02X", math.floor(color.R * 255), math.floor(color.G * 255),
        math.floor(color.B * 255)
    )
end

local function getRainbowHex()
    return color3ToHex(Color3.fromHSV((os.clock() * 0.3) % 1, 0.85, 1))
end

local function getAnimatedColorHex(paletteKey)
    if paletteKey == "rainbow" then
        return getRainbowHex()
    end
    local palette = ANIMATED_COLOR_PALETTES[paletteKey]
    if not palette then
        return "#FFFFFF"
    end
    local count = #palette
    local progress = (os.clock() * 0.9) % count
    local index = math.floor(progress)
    local alpha = progress - index
    local color1 = Color3.fromHex(palette[index + 1]:sub(2))
    local color2 = Color3.fromHex(palette[(index + 1) % count + 1]:sub(2))
    return color3ToHex(color1:Lerp(color2, alpha))
end

local function connectTapEvent(uiElement, callback)
    uiElement.InputBegan:Connect(
        function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                local startPos = input.Position
                local startTime = os.clock()
                local conn
                conn = input.Changed:Connect(
                    function()
                        if input.UserInputState == Enum.UserInputState.End then
                            conn:Disconnect()
                            if (input.Position - startPos).Magnitude < 10 and os.clock() - startTime < 0.6 then
                                callback()
                            end
                        end
                    end
                )
            end
        end
    )
end

local openMessageMenuFunc
local ChatFontStyles = {mine = 0, list = {}}
do
    local nonConnectingArabic = {}
    for _, codepoint in ipairs(
        {0x621, 0x622, 0x623, 0x624, 0x625, 0x627, 0x629, 0x62F, 0x630, 0x631, 0x632, 0x648, 0x649}
    ) do
        nonConnectingArabic[codepoint] = true
    end
    local alefForms = {[0x622] = true, [0x623] = true, [0x625] = true, [0x627] = true}
    local function isArabicLetter(cp)
        return cp ~= nil and cp >= 0x621 and cp <= 0x64A
    end
    local function isArabicDiacritic(cp)
        return cp ~= nil and cp >= 0x64B and cp <= 0x652
    end
    local function stretchArabicText(text, tatweelCount)
        local codepoints = {}
        for _, cp in utf8.codes(text) do
            codepoints[#codepoints + 1] = cp
        end
        local result = {}
        local idx = 1
        while idx <= #codepoints do
            local currentCp = codepoints[idx]
            result[#result + 1] = utf8.char(currentCp)
            if isArabicLetter(currentCp) and not nonConnectingArabic[currentCp] then
                local nextIdx = idx + 1
                while isArabicDiacritic(codepoints[nextIdx]) do
                    result[#result + 1] = utf8.char(codepoints[nextIdx])
                    nextIdx += 1
                end
                local nextCp = codepoints[nextIdx]
                if isArabicLetter(nextCp) and nextCp ~= 0x621 and not (currentCp == 0x644 and alefForms[nextCp]) then
                    result[#result + 1] = string.rep(utf8.char(0x640), tatweelCount)
                end
                idx = nextIdx
            else
                idx += 1
            end
        end
        return table.concat(result)
    end
    ChatFontStyles.list = {
        {c = "#FFD700", b = true}, {c = "#FF4D4D", b = true}, {c = "#4DFF88", b = true},
        {c = "#4DC3FF", b = true}, {c = "#C77DFF", b = true}, {c = "#FF7AC6", b = true},
        {c = "#FFA94D", b = true, i = true}, {c = "#4DFFF3", i = true},
        {c = "#FFD700", b = true, t = 1, l = "✦ ", r = " ✦"},
        {c = "#FF4D4D", b = true, t = 1, l = "★ ", r = " ★"},
        {c = "#4DFF88", b = true, t = 1, l = "❀ ", r = " ❀"},
        {c = "#4DC3FF", b = true, t = 1, l = "❖ ", r = " ❖"},
        {c = "#C77DFF", b = true, t = 2, l = "♛ ", r = " ♛"},
        {c = "#FF7AC6", b = true, t = 2, l = "♥ ", r = " ♥"},
        {c = {"#FF3B30", "#FF9500", "#FFCC00"}, b = true, t = 1, l = "✺ ", r = " ✺"},
        {c = {"#00C6FF", "#4D7CFF", "#4DFFF3"}, b = true, t = 1, l = "❂ ", r = " ❂"},
        {c = {"#FFD700", "#C77DFF"}, b = true, t = 2, l = "♛ ", r = " ♛"},
        {c = {"#FF7AC6", "#FFA94D", "#FFD700"}, b = true, t = 2, l = "✿ ", r = " ✿"},
        {c = {"#39FF14", "#FF00FF", "#00FFFF"}, b = true, i = true, t = 1, l = "⚜ ", r = " ⚜"},
        {
            c = {"#FFD700", "#FF4D4D", "#4DFF88", "#4DC3FF", "#C77DFF"}, b = true, t = 2,
            l = "❁ ✦ ", r = " ✦ ❁"
        },
    }
    function ChatFontStyles.get(styleId)
        local num = tonumber(styleId)
        if num and ChatFontStyles.list[num] then
            return num
        end
        return nil
    end
    function ChatFontStyles.apply(styleId, rawText)
        local style = ChatFontStyles.list[styleId]
        local text = tostring(rawText or "")
        if not style then
            return escapeRichText(text)
        end
        if style.t then
            local ok, stretched = pcall(stretchArabicText, text, style.t)
            if ok then
                text = stretched
            end
        end
        text = escapeRichText(text)
        local borderColor = style.c
        if type(style.c) == "table" then
            borderColor = style.c[1]
            local words, count = {}, 0
            for word in text:gmatch("%S+") do
                count += 1
                words[count] = string.format(
                    '<font color="%s">%s</font>', style.c[(count - 1) % #style.c + 1], word
                )
            end
            text = table.concat(words, " ")
        else
            text = string.format('<font color="%s">%s</font>', style.c, text)
        end
        if style.b then
            text = "<b>" .. text .. "</b>"
        end
        if style.i then
            text = "<i>" .. text .. "</i>"
        end
        if style.l then
            text = string.format('<font color="%s">%s</font>', borderColor, style.l) .. text .. string.format(
                '<font color="%s">%s</font>', borderColor, style.r
            )
        end
        return text
    end
    function ChatFontStyles.save()
        if type(writefile) == "function" then
            pcall(writefile, "georgechat_style.txt", tostring(ChatFontStyles.mine))
        end
    end
    function ChatFontStyles.command(styleId, replyFunc)
        if styleId ~= 0 and not ChatFontStyles.list[styleId] then
            replyFunc(
                "الأوامر من lon1 لـ lon20، و lon0 بيرجعك للخط العادي."
            )
            return
        end
        ChatFontStyles.mine = styleId
        ChatFontStyles.save()
        if styleId == 0 then
            replyFunc("رجعنا للخط العادي.")
        else
            replyFunc("هيك رح تظهر رسائلك بستايل " .. styleId .. ":")
            replyFunc("هاي تجربة للخط الجديد", styleId)
        end
    end
    if type(isfile) == "function" and type(readfile) == "function" then
        local ok, savedVal = pcall(
            function()
                return isfile("georgechat_style.txt") and readfile("georgechat_style.txt") or ""
            end
        )
        local parsedStyle = ok and ChatFontStyles.get(tonumber(savedVal or "") or 0)
        if parsedStyle then
            ChatFontStyles.mine = parsedStyle
        end
    end
end

local function appendChatMessage(senderName, messageText, isSystemMsg, senderUserId, styleId)
    local msgLabel = Instance.new("TextLabel")
    msgLabel.BackgroundTransparency = 1
    msgLabel.Size = UDim2.new(1, 0, 0, 0)
    msgLabel.Font = Enum.Font.Gotham
    msgLabel.TextSize = 13
    msgLabel.RichText = true
    msgLabel.TextWrapped = true
    msgLabel.AutomaticSize = Enum.AutomaticSize.Y
    msgLabel.TextXAlignment = Enum.TextXAlignment.Left
    msgLabel.LayoutOrder = math.floor(os.clock() * 1000)
    if not isSystemMsg then
        msgLabel:SetAttribute("t", os.time())
    end
    msgLabel.Parent = publicMessagesScroll
    local nameColor = isSystemMsg and "#FF6464" or "#A7D4FF"
    local senderRole = nil
    if senderUserId then
        local userStyle = SystemManager.style(senderUserId)
        senderName = userStyle.name or senderName
        nameColor = userStyle.color or nameColor
        senderRole = userStyle.role
    end
    local hasAnimatedColor = isAnimatedColor(nameColor)
    local function renderFormattedText(pulseHex)
        local rolePrefix = ""
        if senderRole and senderRole ~= "Member" then
            rolePrefix = string.format(
                '<font color="%s">[%s]</font> ', pulseHex,
                escapeRichText(SystemManager.roleLabel(senderRole))
            )
        end
        local resolvedNameHex = hasAnimatedColor and getAnimatedColorHex(nameColor) or nameColor
        local bodyHex = (COLOR_ALL_TEXT and not isSystemMsg) and resolvedNameHex or "#FFFFFF"
        msgLabel.Text = string.format(
            '%s<font color="%s">%s:</font> <font color="%s">%s</font>', rolePrefix, resolvedNameHex,
            escapeRichText(senderName), bodyHex,
            styleId and ChatFontStyles.apply(styleId, messageText) or escapeRichText(messageText)
        )
    end
    renderFormattedText("#FFFFFF")
    if (senderRole and senderRole ~= "Member") or hasAnimatedColor then
        animatedTextUpdaters[msgLabel] = renderFormattedText
    end
    if senderUserId and not isSystemMsg then
        local capturedName, capturedText = senderName, tostring(messageText)
        connectTapEvent(
            msgLabel,
            function()
                if openMessageMenuFunc then
                    openMessageMenuFunc(
                        {userId = senderUserId, name = capturedName, message = capturedText}
                    )
                end
            end
        )
    end
    trimOldChatMessages()
    task.defer(
        function()
            if publicMessagesScroll.Parent then
                publicMessagesScroll.CanvasPosition = Vector2.new(
                    0, math.max(0, publicMessagesScroll.AbsoluteCanvasSize.Y)
                )
            end
        end
    )
    if not isSystemMsg then
        incrementUnreadBadge()
    end
    return msgLabel
end

local function checkAntiSpam()
    local now = os.clock()
    if lastMessageSentTime and (now - lastMessageSentTime) < MESSAGE_COOLDOWN_SECONDS then
        local remaining = math.max(0, MESSAGE_COOLDOWN_SECONDS - (now - lastMessageSentTime))
        if now - lastSpamWarningTime >= 0.8 then
            appendChatMessage(
                "GeorgeBot",
                string.format(
                    "مضاد السبام: انتظر %.1f ثانية قبل الإرسال مرة أخرى.",
                    remaining
                ), true
            )
            lastSpamWarningTime = now
        end
        return false
    end
    lastMessageSentTime = now
    return true
end

local function appendStickerMessage(senderName, stickerKey, senderUserId)
    local stickerData = STICKERS_BY_KEY[stickerKey]
    if not stickerData then
        return
    end
    local container = Instance.new("Frame")
    container.Name = "StickerMessage"
    container.BackgroundTransparency = 1
    container.Size = UDim2.new(1, 0, 0, 70)
    container.LayoutOrder = math.floor(os.clock() * 1000)
    container:SetAttribute("t", os.time())
    container.Parent = publicMessagesScroll
    local userStyle = senderUserId and SystemManager.style(senderUserId) or nil
    local senderRole = userStyle and userStyle.role
    local nameColor = userStyle and userStyle.color or "#A7D4FF"
    local displayName = userStyle and userStyle.name or senderName
    local headerLabel = Instance.new("TextLabel")
    headerLabel.BackgroundTransparency = 1
    headerLabel.Size = UDim2.new(1, 0, 0, 22)
    headerLabel.Font = Enum.Font.GothamBold
    headerLabel.TextSize = 13
    headerLabel.RichText = true
    headerLabel.TextXAlignment = Enum.TextXAlignment.Left
    headerLabel.Parent = container
    local hasAnimatedColor = isAnimatedColor(nameColor)
    local function renderHeader(pulseHex)
        local rolePrefix = ""
        if senderRole and senderRole ~= "Member" then
            rolePrefix = string.format(
                '<font color="%s">[%s]</font> ', pulseHex,
                escapeRichText(SystemManager.roleLabel(senderRole))
            )
        end
        local resolvedHex = hasAnimatedColor and getAnimatedColorHex(nameColor) or nameColor
        headerLabel.Text = rolePrefix .. string.format(
            '<font color="%s">%s:</font>', resolvedHex, escapeRichText(displayName)
        )
    end
    renderHeader("#FFFFFF")
    if (senderRole and senderRole ~= "Member") or hasAnimatedColor then
        animatedTextUpdaters[headerLabel] = renderHeader
    end
    if senderUserId then
        connectTapEvent(
            container,
            function()
                if openMessageMenuFunc then
                    openMessageMenuFunc({userId = senderUserId, name = displayName, message = ""})
                end
            end
        )
    end
    if stickerData.type == "image" then
        local img = Instance.new("ImageLabel")
        img.BackgroundTransparency = 1
        img.Position = UDim2.new(0, 2, 0, 23)
        img.Size = UDim2.new(0, 44, 0, 44)
        img.ScaleType = Enum.ScaleType.Fit
        img.Image = stickerData.value
        img.Parent = container
    else
        local emojiLbl = Instance.new("TextLabel")
        emojiLbl.BackgroundTransparency = 1
        emojiLbl.Position = UDim2.new(0, 2, 0, 22)
        emojiLbl.Size = UDim2.new(0, 46, 0, 46)
        emojiLbl.Font = Enum.Font.Gotham
        emojiLbl.Text = stickerData.value
        emojiLbl.TextSize = 32
        emojiLbl.Parent = container
    end
    trimOldChatMessages()
    task.defer(
        function()
            publicMessagesScroll.CanvasPosition = Vector2.new(
                0, math.max(0, publicMessagesScroll.AbsoluteCanvasSize.Y)
            )
        end
    )
    incrementUnreadBadge()
end

local function showOverheadChatBubble(playerName, messageText)
    local targetPlr = nil
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr.DisplayName == playerName or plr.Name == playerName then
            targetPlr = plr
            break
        end
    end
    if not targetPlr or not targetPlr.Character then
        return
    end
    local head = targetPlr.Character:FindFirstChild("Head")
    if not head then
        return
    end
    local oldBubble = head:FindFirstChild("GeorgeChatBubble")
    if oldBubble then
        oldBubble:Destroy()
    end
    local billboard = Instance.new("BillboardGui")
    billboard.Name = "GeorgeChatBubble"
    billboard.Size = UDim2.new(0, 200, 0, 52)
    billboard.StudsOffset = Vector3.new(0, 2.5, 0)
    billboard.AlwaysOnTop = false
    billboard.Adornee = head
    billboard.Parent = head
    local bubbleFrame = Instance.new("Frame")
    bubbleFrame.Size = UDim2.fromScale(1, 1)
    bubbleFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    bubbleFrame.BackgroundTransparency = 0.1
    bubbleFrame.BorderSizePixel = 0
    bubbleFrame.Parent = billboard
    Instance.new("UICorner", bubbleFrame).CornerRadius = UDim.new(0, 8)
    local bubbleText = Instance.new("TextLabel")
    bubbleText.BackgroundTransparency = 1
    bubbleText.Position = UDim2.new(0, 5, 0, 2)
    bubbleText.Size = UDim2.new(1, -10, 1, -4)
    bubbleText.Font = Enum.Font.GothamMedium
    bubbleText.TextSize = 13
    bubbleText.TextColor3 = Color3.fromRGB(0, 0, 0)
    bubbleText.TextWrapped = true
    bubbleText.Text = tostring(messageText or "")
    bubbleText.Parent = bubbleFrame
    task.delay(
        5,
        function()
            if billboard.Parent then
                billboard:Destroy()
            end
        end
    )
end

local function publishMessageToFirebase(senderName, messageText, msgId, stickerKey)
    local payload = {
        Sender = senderName, Message = messageText, Time = os.time(), MsgId = msgId,
        UserId = LocalPlayer.UserId,
    }
    if stickerKey then
        payload.Sticker = stickerKey
    end
    if not stickerKey and ChatFontStyles.mine > 0 then
        payload.Style = ChatFontStyles.mine
    end
    return firebaseRequest("POST", MESSAGES_PATH, HttpService:JSONEncode(payload)).Success
end

local function showAnnouncementBanner(authorName, text)
    local banner = Instance.new("Frame")
    banner.AnchorPoint = Vector2.new(0.5, 0)
    banner.Position = UDim2.new(0.5, 0, 0, 10)
    banner.Size = UDim2.new(0, 320, 0, 66)
    banner.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    banner.BackgroundTransparency = 0.06
    banner.BorderSizePixel = 0
    banner.Parent = chatScreenGui
    Instance.new("UICorner", banner).CornerRadius = UDim.new(0, 10)
    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Position = UDim2.new(0, 10, 0, 5)
    label.Size = UDim2.new(1, -20, 1, -10)
    label.Font = Enum.Font.GothamBold
    label.Text = "📢 " .. tostring(authorName) .. "\n" .. tostring(text)
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextSize = 13
    label.TextWrapped = true
    label.Parent = banner
    appendChatMessage("📢 " .. tostring(authorName), text, true)
    task.delay(
        6,
        function()
            if banner.Parent then
                banner:Destroy()
            end
        end
    )
end

local function preloadExistingAnnouncements()
    local res = firebaseRequest("GET", ANNOUNCEMENT_PATH)
    if not res.Success then
        return
    end
    local data = safeJsonDecode(res.Body)
    if type(data) == "table" then
        for key in pairs(data) do
            processedAnnouncementIds[key] = true
        end
    end
end

local function pollNewAnnouncements()
    local res = firebaseRequest("GET", ANNOUNCEMENT_PATH)
    if not res.Success then
        return
    end
    local data = safeJsonDecode(res.Body)
    if type(data) ~= "table" then
        return
    end
    local newItems = {}
    for key, val in pairs(data) do
        if not processedAnnouncementIds[key] and type(val) == "table" then
            table.insert(newItems, {key = key, data = val})
        end
    end
    table.sort(
        newItems,
        function(a, b)
            return (tonumber(a.data.PostedAt) or 0) < (tonumber(b.data.PostedAt) or 0)
        end
    )
    for _, item in ipairs(newItems) do
        processedAnnouncementIds[item.key] = true
        showAnnouncementBanner(item.data.PostedBy or "Owner", item.data.Message or "")
    end
end
local function updateOnlinePresence()
    firebaseRequest(
        "PUT", ONLINE_PLAYERS_PATH .. "/" .. LocalPlayer.UserId,
        HttpService:JSONEncode(
            {
                DisplayName = LocalPlayer.DisplayName, Username = LocalPlayer.Name,
                UserId = LocalPlayer.UserId, JobId = SERVER_JOB_ID, PlaceId = PLACE_ID,
                LastSeen = os.time(),
            }
        )
    )
end
local function removeOnlinePresence()
    firebaseRequest("DELETE", ONLINE_PLAYERS_PATH .. "/" .. LocalPlayer.UserId)
end
clearOnlinePlayersList = function()
    for _, child in ipairs(onlinePlayersScroll:GetChildren()) do
        if not child:IsA("UIListLayout") then
            child:Destroy()
        end
    end
end
favoritePlayers = {}
addOnlinePlayerRow = function(playerInfo)
    local row = Instance.new("Frame")
    row.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    row.BackgroundTransparency = 0.91
    row.BorderSizePixel = 0
    row.Size = UDim2.new(1, -4, 0, 34)
    row.Parent = onlinePlayersScroll
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)
    local isSameServer = playerInfo.JobId == SERVER_JOB_ID
    local nameLbl = Instance.new("TextLabel")
    nameLbl.BackgroundTransparency = 1
    nameLbl.Position = UDim2.new(0, 8, 0, 0)
    nameLbl.Size = UDim2.new(1, -146, 1, 0)
    nameLbl.Font = Enum.Font.Gotham
    nameLbl.TextColor3 = Color3.fromRGB(235, 235, 235)
    nameLbl.TextSize = 11
    nameLbl.TextXAlignment = Enum.TextXAlignment.Left
    nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
    nameLbl.Text = tostring(playerInfo.DisplayName or playerInfo.Username or "Player") .. " (@" .. tostring(
        playerInfo.Username or "?"
    ) .. ")"
    nameLbl.Parent = row
    local favoriteBtn = Instance.new("TextButton")
    favoriteBtn.Name = "FavoriteToggle"
    favoriteBtn.AnchorPoint = Vector2.new(1, 0.5)
    favoriteBtn.Position = UDim2.new(1, -90, 0.5, 0)
    favoriteBtn.Size = UDim2.new(0, 24, 0, 24)
    favoriteBtn.BackgroundColor3 = Color3.fromRGB(45, 38, 12)
    favoriteBtn.BorderSizePixel = 0
    favoriteBtn.Font = Enum.Font.GothamBold
    favoriteBtn.Text = favoritePlayers[tostring(playerInfo.UserId)] and "★" or "☆"
    favoriteBtn.TextColor3 = Color3.fromRGB(255, 210, 70)
    favoriteBtn.TextSize = 17
    favoriteBtn.Parent = row
    Instance.new("UICorner", favoriteBtn).CornerRadius = UDim.new(0, 5)
    local privateBtn = Instance.new("TextButton")
    privateBtn.Name = "PrivateMessageButton"
    privateBtn.AnchorPoint = Vector2.new(1, 0.5)
    privateBtn.Position = UDim2.new(1, -138, 0.5, 0)
    privateBtn.Size = UDim2.new(0, 42, 0, 24)
    privateBtn.BackgroundColor3 = Color3.fromRGB(55, 45, 75)
    privateBtn.BorderSizePixel = 0
    privateBtn.Font = Enum.Font.GothamBold
    privateBtn.Text = "خاص"
    privateBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    privateBtn.TextSize = 10
    privateBtn.Parent = row
    Instance.new("UICorner", privateBtn).CornerRadius = UDim.new(0, 5)
    privateBtn.MouseButton1Click:Connect(function()
        if openPrivateChatFunc and tonumber(playerInfo.UserId) ~= LocalPlayer.UserId then
            openPrivateChatFunc(playerInfo.UserId, playerInfo.DisplayName or playerInfo.Username)
            onlinePlayersPanel.Visible = false
        end
    end)
    favoriteBtn.MouseButton1Click:Connect(function()
        local uid = tostring(playerInfo.UserId or "")
        if uid == "" then return end
        if favoritePlayers[uid] then
            favoritePlayers[uid] = nil
            favoriteBtn.Text = "☆"
        else
            favoritePlayers[uid] = {UserId = tonumber(uid), Username = playerInfo.Username, DisplayName = playerInfo.DisplayName}
            favoriteBtn.Text = "★"
        end
    end)
    if not isSameServer and tonumber(playerInfo.PlaceId) and type(playerInfo.JobId) == "string" and playerInfo.JobId ~= "" then
        local joinBtn = Instance.new("TextButton")
        joinBtn.Position = UDim2.new(1, -68, 0.5, -12)
        joinBtn.Size = UDim2.new(0, 60, 0, 24)
        joinBtn.BackgroundColor3 = Color3.fromRGB(30, 130, 80)
        joinBtn.BorderSizePixel = 0
        joinBtn.Font = Enum.Font.GothamBold
        joinBtn.Text = "دخول"
        joinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        joinBtn.TextSize = 11
        joinBtn.Parent = row
        Instance.new("UICorner", joinBtn).CornerRadius = UDim.new(0, 5)
        joinBtn.MouseButton1Click:Connect(
            function()
                pcall(
                    function()
                        TeleportService:TeleportToPlaceInstance(
                            tonumber(playerInfo.PlaceId), playerInfo.JobId, LocalPlayer
                        )
                    end
                )
            end
        )
    end
end

local COMMAND_ALIASES = {
    name = "name", rename = "name", ["اسم"] = "name", color = "color", colour = "color",
    ["لون"] = "color", say = "say", ["قول"] = "say", mute = "mute", ["ميوت"] = "mute",
    unmute = "unmute", ["فك_ميوت"] = "unmute", ban = "ban", ["بان"] = "ban",
    unban = "unban", ["فك_بان"] = "unban", ann = "ann", announce = "ann",
    ["اعلان"] = "ann", rolename = "rolename", ["لقب"] = "rolename", banlist = "banlist",
    ["المحظورين"] = "banlist", rainbow = "rainbow", ["رينبو"] = "rainbow",
    kill = "kill", ["قتل"] = "kill", bring = "bring", ["سحب"] = "bring", kick = "kick",
    ["طرد"] = "kick", dance = "dance", ["رقص"] = "dance", cmds = "help",
    ["اوامر"] = "help",
}

local function canActOnTarget(actorRole, targetRole)
    if actorRole == "Developer" then
        return true
    end
    return (ROLE_LEVELS[actorRole] or 0) > (ROLE_LEVELS[targetRole] or ROLE_LEVELS.Member)
end

local function replyAdminFeedback(msg)
    appendChatMessage("GeorgeBot", msg, true)
    adminStatusLabel.Text = tostring(msg):match("^[^\n]*") or tostring(msg)
end

local function processAdminCommand(rawInput)
    local cmdToken = rawInput:match("^/(%S+)")
    local cmdName = cmdToken and COMMAND_ALIASES[string.lower(cmdToken)]
    if not cmdName then
        return false
    end
    if not SystemManager.refresh() then
        replyAdminFeedback("تعذر قراءة System/Roles من Firebase.")
        return true
    end
    local actorId = LocalPlayer.UserId
    local actorRole = SystemManager.roleOf(actorId)
    local actorLevel = ROLE_LEVELS[actorRole] or 0
    if actorLevel < ROLE_LEVELS.Admin then
        replyAdminFeedback(
            "لا توجد صلاحيات إدارية لحسابك في System/Roles."
        )
        return true
    end
    if (cmdName == "kill" or cmdName == "bring" or cmdName == "kick" or cmdName == "dance") and actorLevel < ROLE_LEVELS.Owner then
        replyAdminFeedback("هذا الأمر للمطورين فقط.")
        return true
    end
    if cmdName == "help" then
        replyAdminFeedback(
            table.concat(
                {
                    "/name <new name|reset>", "/color <red|#FF0000|reset>",
                    "ألوان متحركة: bw • redblack • goldwhite • fire • ocean • neon • sunset • ice • toxic • royal • rainbow",
                    "/say <player> <msg>", "/mute <player> <30s|10m|2h|1d|perm> [reason]",
                    "/unmute <player>", "/ban <player> <30s|10m|2h|1d|perm> [reason]",
                    "/rainbow <player> [off]", "/kill <player>", "/bring <player>",
                    "/kick <player> [reason]", "/dance <player> [off]", "/unban <player>",
                    "/ann <msg>", "/rolename <Owner|Developer|Admin> <label|reset>", "/banlist",
                }, "\n"
            )
        )
        return true
    end
    if cmdName == "banlist" then
        local lines = {"المحظورون حالياً:"}
        local count = 0
        for uid, expiry in pairs(SystemManager.bans) do
            if expiry > os.time() then
                count += 1
                local info = SystemManager.banInfo[uid]
                local name = info and (info.displayName or info.userName) or uid
                table.insert(
                    lines,
                    tostring(name) .. " — " .. SystemManager.formatDuration(expiry - os.time())
                )
            end
        end
        replyAdminFeedback(
            count == 0 and "لا يوجد حظر نشط." or table.concat(lines, "\n")
        )
        return true
    end
    if cmdName == "ann" then
        local annText = rawInput:match("^/%S+%s+(.+)$")
        if not annText then
            replyAdminFeedback("الاستخدام: /ann <message>");
            return true
        end
        if getUtf8Length(annText) > MAX_MESSAGE_LENGTH then
            replyAdminFeedback(
                "الإعلان يتجاوز الحد الأقصى: " .. MAX_MESSAGE_LENGTH .. " حرف."
            );
            return true
        end
        local ok = firebaseWrite(
            "POST", ANNOUNCEMENT_PATH,
            HttpService:JSONEncode(
                {
                    Message = truncateUtf8(annText, 220),
                    PostedBy = "[" .. SystemManager.roleLabel(actorRole) .. "] " .. LocalPlayer.DisplayName,
                    PostedAt = os.time(),
                }
            )
        )
        replyAdminFeedback(ok and "تم إرسال الإعلان." or getWriteErrorMessage())
        return true
    end
    if cmdName == "rolename" then
        if actorRole ~= "Owner" and actorRole ~= "Developer" then
            replyAdminFeedback(
                "تغيير أسماء الرتب للمالك والمطور فقط."
            )
            return true
        end
        local roleArg, labelArg = rawInput:match("^/%S+%s+(%S+)%s*(.*)$")
        local normRole = roleArg and ROLE_ALIASES[string.lower(roleArg)]
        if not normRole or normRole == "Member" or trimWhitespace(labelArg) == "" then
            replyAdminFeedback(
                "الاستخدام: /rolename <Owner|Developer|Admin> <label|reset>"
            )
            return true
        end
        if string.lower(labelArg) == "reset" then
            local ok = firebaseWrite("DELETE", SYSTEM_PATH .. "/RoleNames/" .. normRole)
            if ok then
                SystemManager.roleNames[normRole] = nil
            end
            replyAdminFeedback(
                ok and "تمت إعادة اسم الرتبة الافتراضي." or getWriteErrorMessage(
                )
            )
            return true
        end
        labelArg = truncateUtf8(labelArg, 15)
        local ok = firebaseWrite(
            "PUT", SYSTEM_PATH .. "/RoleNames/" .. normRole,
            HttpService:JSONEncode({name = labelArg})
        )
        if ok then
            SystemManager.roleNames[normRole] = labelArg
        end
        replyAdminFeedback(ok and "تم تحديث اسم الرتبة." or getWriteErrorMessage())
        return true
    end
    local restArgs = rawInput:match("^/%S+%s+(.+)$") or ""
    local targetArg, valueArg = restArgs:match("^(%S+)%s*(.*)$")
    if not targetArg then
        replyAdminFeedback("حدد اللاعب أولاً.");
        return true
    end
    if cmdName == "rainbow" then
        cmdName = "color"
        if trimWhitespace(valueArg) == "" then
            valueArg = "rainbow"
        elseif string.lower(trimWhitespace(valueArg)) == "off" or trimWhitespace(valueArg) == "الغاء" then
            valueArg = "reset"
        end
    end
    local targetId, targetUser, targetDisplay = findTargetPlayer(targetArg)
    if not targetId then
        replyAdminFeedback(
            "لم يتم العثور على اللاعب. استخدم الاسم أو UserId."
        )
        return true
    end
    local targetRole = SystemManager.roleOf(targetId)
    local isSelf = targetId == actorId
    if isSelf and cmdName ~= "name" and cmdName ~= "color" and cmdName ~= "say" then
        replyAdminFeedback("لا يمكنك تنفيذ هذا الأمر على نفسك.")
        return true
    end
    if not isSelf and not canActOnTarget(actorRole, targetRole) then
        replyAdminFeedback(
            "لا يمكنك تنفيذ الأمر على لاعب من نفس رتبتك أو رتبة أعلى."
        )
        return true
    end
    local targetIdStr = tostring(targetId)
    if cmdName == "name" then
        if trimWhitespace(valueArg) == "" then
            replyAdminFeedback("الاستخدام: /name <player> <new name|reset>");
            return true
        end
        if string.lower(trimWhitespace(valueArg)) == "reset" then
            local ok = firebaseWrite("DELETE", SYSTEM_PATH .. "/Nicknames/" .. targetIdStr)
            if ok then
                SystemManager.nicks[targetIdStr] = nil
            end
            replyAdminFeedback(
                ok and ("تمت إعادة اسم " .. targetUser .. ".") or getWriteErrorMessage()
            )
            return true
        end
        local newNick = truncateUtf8(trimWhitespace(valueArg), 20)
        if newNick == "" then
            replyAdminFeedback("اسم غير صالح.");
            return true
        end
        local ok = firebaseWrite(
            "PUT", SYSTEM_PATH .. "/Nicknames/" .. targetIdStr,
            HttpService:JSONEncode({name = newNick})
        )
        if ok then
            SystemManager.nicks[targetIdStr] = newNick
        end
        replyAdminFeedback(
            ok and "تم تغيير الاسم الظاهر." or getWriteErrorMessage()
        )
    elseif cmdName == "color" then
        if trimWhitespace(valueArg) == "" then
            replyAdminFeedback("الاستخدام: /color <player> <color|reset>");
            return true
        end
        if string.lower(trimWhitespace(valueArg)) == "reset" then
            local ok = firebaseWrite("DELETE", SYSTEM_PATH .. "/NameColors/" .. targetIdStr)
            if ok then
                SystemManager.colors[targetIdStr] = nil
            end
            replyAdminFeedback(
                ok and "تمت إعادة لون الاسم." or getWriteErrorMessage()
            )
            return true
        end
        local resolvedHex = resolveColorValue(valueArg)
        if not resolvedHex then
            replyAdminFeedback(
                "لون غير معروف. مثال: red أو #FF0000 أو bw أو fire"
            )
            return true
        end
        local ok = firebaseWrite(
            "PUT", SYSTEM_PATH .. "/NameColors/" .. targetIdStr, '"' .. resolvedHex .. '"'
        )
        if ok then
            SystemManager.colors[targetIdStr] = resolvedHex
        end
        replyAdminFeedback(ok and "تم تغيير لون الاسم." or getWriteErrorMessage())
    elseif cmdName == "say" then
        if trimWhitespace(valueArg) == "" then
            replyAdminFeedback("الاستخدام: /say <player> <message>");
            return true
        end
        if getUtf8Length(valueArg) > MAX_MESSAGE_LENGTH then
            replyAdminFeedback(
                "الرسالة تتجاوز الحد الأقصى: " .. MAX_MESSAGE_LENGTH .. " حرف."
            );
            return true
        end
        local ok = firebaseWrite(
            "POST", MESSAGES_PATH,
            HttpService:JSONEncode(
                {
                    Sender = targetDisplay, Message = truncateUtf8(valueArg, 200), Time = os.time(),
                    MsgId = HttpService:GenerateGUID(false), UserId = targetId,
                }
            )
        )
        if ok then
            logAdminAudit("say", targetId, truncateUtf8(valueArg, 200))
        end
        replyAdminFeedback(ok and "تم إرسال الرسالة." or getWriteErrorMessage())
    elseif cmdName == "dance" then
        local stopDance = string.lower(trimWhitespace(valueArg)) == "off" or trimWhitespace(
            valueArg
        ) == "ايقاف" or trimWhitespace(valueArg) == "إيقاف"
        local ok = firebaseWrite(
            "PUT", SYSTEM_PATH .. "/Commands/" .. targetIdStr,
            HttpService:JSONEncode(
                {
                    Action = "dance", Off = stopDance, Time = os.time(), By = actorId,
                    ByName = LocalPlayer.DisplayName, JobId = SERVER_JOB_ID,
                    Id = HttpService:GenerateGUID(false),
                }
            )
        )
        if ok then
            logAdminAudit("dance", targetId, stopDance and "off" or "on")
        end
        replyAdminFeedback(
            ok and ((stopDance and "تم إيقاف رقص " or "تم إرسال الرقص إلى ") .. targetUser) or getWriteErrorMessage(
            )
        )
    elseif cmdName == "kick" then
        local reasonText = truncateUtf8(trimWhitespace(valueArg), 100)

        local ok = firebaseWrite(
            "PUT", SYSTEM_PATH .. "/Commands/" .. targetIdStr,
            HttpService:JSONEncode(
                {
                    Action = "kick", Reason = reasonText, Time = os.time(), By = actorId,
                    ByName = LocalPlayer.DisplayName, JobId = SERVER_JOB_ID,
                    Id = HttpService:GenerateGUID(false),
                }
            )
        )
        if ok then
            logAdminAudit("kick", targetId, reasonText)
            local msgId = HttpService:GenerateGUID(false)
            processedMessageIds[msgId] = true
            local kickNotice = targetUser .. " تم طرده من السيرفر بواسطة " .. LocalPlayer.DisplayName .. (reasonText ~= "" and (" • السبب: " .. reasonText) or "")
            appendChatMessage("GeorgeBot", kickNotice, true)
            task.spawn(publishMessageToFirebase, "GeorgeBot", kickNotice, msgId)
        end
        replyAdminFeedback(
            ok and ("تم إرسال أمر الطرد إلى " .. targetUser) or getWriteErrorMessage(
            )
        )
    elseif cmdName == "kill" or cmdName == "bring" then
        local cmdPayload = {
            Action = cmdName, Time = os.time(), By = actorId, ByName = LocalPlayer.DisplayName,
            JobId = SERVER_JOB_ID, Id = HttpService:GenerateGUID(false),
        }
        if cmdName == "bring" then
            if not Players:GetPlayerByUserId(targetId) then
                replyAdminFeedback(
                    "اللاعب مش بسيرفرك، السحب بيشتغل بنفس السيرفر بس."
                )
                return true
            end
            local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild(
                "HumanoidRootPart"
            )
            if not hrp then
                replyAdminFeedback("شخصيتك مش موجودة.");
                return true
            end
            local destPos = (hrp.CFrame * CFrame.new(0, 0, -4)).Position
            cmdPayload.X, cmdPayload.Y, cmdPayload.Z = destPos.X, destPos.Y + 1, destPos.Z
        end
        local ok = firebaseWrite(
            "PUT", SYSTEM_PATH .. "/Commands/" .. targetIdStr, HttpService:JSONEncode(cmdPayload)
        )
        if ok then
            logAdminAudit(cmdName, targetId, "")
        end
        replyAdminFeedback(
            ok and ((cmdName == "kill" and "تم إرسال القتل إلى " or "تم سحب ") .. targetUser) or getWriteErrorMessage(
            )
        )
    elseif cmdName == "mute" or cmdName == "ban" then
        local durArg, reasonArg = valueArg:match("^(%S+)%s*(.*)$")
        local durSeconds, isPerm = parseDurationString(durArg or "")
        if not durSeconds then
            replyAdminFeedback(
                "مدة غير صحيحة. مثال: 30s أو 10m أو 2h أو 1d أو perm"
            )
            return true
        end
        local expiresAt = isPerm and PERMANENT_TIMESTAMP or (os.time() + durSeconds)
        local dbNode = cmdName == "mute" and "Muted" or "Banned"
        local ok = firebaseWrite(
            "PUT", SYSTEM_PATH .. "/" .. dbNode .. "/" .. targetIdStr,
            string.format("%d", expiresAt)
        )
        if not ok then
            replyAdminFeedback(getWriteErrorMessage() .. ". لم يتم تطبيق الأمر.");
            return true
        end
        if cmdName == "mute" then
            SystemManager.mutes[targetIdStr] = expiresAt
        else
            SystemManager.bans[targetIdStr] = expiresAt
            local banRecord = {
                userId = targetId, userName = targetUser, displayName = targetDisplay,
                bannedBy = LocalPlayer.Name, bannedById = actorId,
                reason = truncateUtf8(reasonArg, 100), expiresAt = expiresAt, ts = os.time(),
            }
            firebaseWrite(
                "PUT", SYSTEM_PATH .. "/BanInfo/" .. targetIdStr, HttpService:JSONEncode(banRecord)
            )
            SystemManager.banInfo[targetIdStr] = banRecord
        end
        logAdminAudit(
            cmdName, targetId,
            SystemManager.formatDuration(isPerm and PERMANENT_TIMESTAMP or durSeconds) .. " | " .. truncateUtf8(
                reasonArg, 100
            )
        )
        replyAdminFeedback(
            (cmdName == "mute" and "تم كتم " or "تم حظر ") .. targetUser .. " لمدة " .. SystemManager.formatDuration(
                isPerm and PERMANENT_TIMESTAMP or durSeconds
            )
        )
    elseif cmdName == "unmute" then
        local ok = firebaseWrite("DELETE", SYSTEM_PATH .. "/Muted/" .. targetIdStr)
        if ok then
            SystemManager.mutes[targetIdStr] = nil
        end
        replyAdminFeedback(ok and "تم فك الكتم." or getWriteErrorMessage())
    elseif cmdName == "unban" then
        local ok1 = firebaseWrite("DELETE", SYSTEM_PATH .. "/Banned/" .. targetIdStr)
        local ok2 = firebaseWrite("DELETE", SYSTEM_PATH .. "/BanInfo/" .. targetIdStr)
        if ok1 and ok2 then
            SystemManager.bans[targetIdStr] = nil;
            SystemManager.banInfo[targetIdStr] = nil
        end
        replyAdminFeedback((ok1 and ok2) and "تم فك الحظر." or getWriteErrorMessage())
    end
    return true
end

local function handleChatInputSubmit()
    local rawText = trimWhitespace(messageInputBox.Text)
    if rawText == "" then
        return
    end
    messageInputBox.Text = ""

    if processAdminCommand(rawText) then
        return
    end

    if rawText:sub(1, 1) == "/" then
        local lowerCmd = rawText:lower()
        if lowerCmd == "/clear" then
            for _, child in ipairs(publicMessagesScroll:GetChildren()) do
                if child:IsA("TextLabel") or child:IsA("Frame") then
                    child:Destroy()
                end
            end
            appendChatMessage("GeorgeBot", "تم مسح نافذة الشات لديك.", true)
        elseif lowerCmd == "/help" then
            appendChatMessage(
                "GeorgeBot",
                "/help • /clear • /cmds (للإدارة) • /leave • حد الرسالة: " .. MAX_MESSAGE_LENGTH .. " حرف",
                true
            )
        elseif lowerCmd:match("^/lon%d+$") then
            ChatFontStyles.command(
                tonumber(lowerCmd:match("^/lon(%d+)$")),
                function(msg, style)
                    appendChatMessage("GeorgeBot", msg, true, nil, style)
                end
            )
        elseif lowerCmd == "/leave" then
            LocalPlayer:Kick("Left George chat session")
        else
            appendChatMessage("GeorgeBot", "أمر غير معروف. اكتب /help", true)
        end
        return
    end

    if activePrivateChat then
        sendPrivateMessageFunc(
            {userId = activePrivateChat.userId, name = activePrivateChat.username}, rawText
        )
        return
    end

    local whisperTargetName, whisperBody = rawText:match("^@(%S+)%s+(.+)$")
    if whisperTargetName then
        local targetInfo
        if lastWhisperTarget and string.lower(lastWhisperTarget.username) == string.lower(
            whisperTargetName
        ) then
            targetInfo = {userId = lastWhisperTarget.userId, name = lastWhisperTarget.username}
        else
            local uid, uName = findTargetPlayer(whisperTargetName)
            if uid then
                targetInfo = {userId = uid, name = uName}
            end
        end
        if targetInfo then
            if targetInfo.userId == LocalPlayer.UserId then
                appendChatMessage("GeorgeBot", "لا يمكنك مراسلة نفسك.", true)
            else
                sendPrivateMessageFunc(targetInfo, whisperBody)
            end
            return
        end
    end

    local charCount = getUtf8Length(rawText)
    if charCount > MAX_MESSAGE_LENGTH then
        appendChatMessage(
            "GeorgeBot",
            string.format(
                "الحد الأقصى للرسالة %d حرف. رسالتك تحتوي %d حرف.",
                MAX_MESSAGE_LENGTH, charCount
            ), true
        )
        return
    end

    local muteExpiry = SystemManager.isMuted(LocalPlayer.UserId)
    if muteExpiry then
        appendChatMessage(
            "GeorgeBot",
            "أنت مكتوم. المتبقي: " .. SystemManager.formatDuration(
                muteExpiry - os.time()
            ), true
        )
        return
    end
    if SystemManager.isBanned(LocalPlayer.UserId) then
        appendChatMessage("GeorgeBot", "حسابك محظور من George chat.", true)
        return
    end
    if not checkAntiSpam() then
        return
    end

    local msgId = HttpService:GenerateGUID(false)
    processedMessageIds[msgId] = true
    appendChatMessage(
        LocalPlayer.DisplayName, rawText, false, LocalPlayer.UserId,
        ChatFontStyles.mine > 0 and ChatFontStyles.mine or nil
    )
    showOverheadChatBubble(LocalPlayer.DisplayName, rawText)
    task.spawn(
        function()
            if not publishMessageToFirebase(LocalPlayer.DisplayName, rawText, msgId) then
                appendChatMessage(
                    "GeorgeBot", "تعذر إرسال الرسالة إلى Firebase.", true
                )
            end
        end
    )
end

local function sendSticker(stickerKey)
    if SystemManager.isMuted(LocalPlayer.UserId) or SystemManager.isBanned(LocalPlayer.UserId) then
        appendChatMessage("GeorgeBot", "لا يمكنك إرسال ملصق حالياً.", true)
        return
    end
    if not STICKERS_BY_KEY[stickerKey] or not checkAntiSpam() then
        return
    end
    local msgId = HttpService:GenerateGUID(false)
    processedMessageIds[msgId] = true
    appendStickerMessage(LocalPlayer.DisplayName, stickerKey, LocalPlayer.UserId)
    task.spawn(
        function()
            if not publishMessageToFirebase(LocalPlayer.DisplayName, "", msgId, stickerKey) then
                appendChatMessage("GeorgeBot", "تعذر إرسال الملصق.", true)
            end
        end
    )
end

local processedPrivateIds = {}
local privateHistory = {}
local closePrivateChatFunc

local function copyToClipboardSafe(text)
    local clipFunc = setclipboard or toclipboard
    if type(clipFunc) ~= "function" then
        showSystemNotification(
            "George chat", "هذا المحرر لا يدعم النسخ (setclipboard)."
        )
        return false
    end
    if not pcall(clipFunc, tostring(text)) then
        showSystemNotification("George chat", "تعذر النسخ.")
        return false
    end
    return true
end

local function resolveUsernameFromId(userId)
    local plr = Players:GetPlayerByUserId(userId)
    if plr then
        return plr.Name
    end
    local ok, name = pcall(
        function()
            return Players:GetNameFromUserIdAsync(userId)
        end
    )
    return (ok and name) or nil
end

local function appendPrivateMessageRow(otherName, msgText, isOutgoing, otherUserId)
    if not activePrivateChat or tostring(activePrivateChat.userId) ~= tostring(otherUserId) then
        return
    end
    local lbl = Instance.new("TextLabel")
    lbl.BackgroundTransparency = 1
    lbl.Size = UDim2.new(1, 0, 0, 0)
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 13
    lbl.RichText = true
    lbl.TextWrapped = true
    lbl.AutomaticSize = Enum.AutomaticSize.Y
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.LayoutOrder = math.floor(os.clock() * 1000)
    lbl:SetAttribute("t", os.time())
    lbl.Text = string.format(
        '<font color="#C792FF"><b>✉ %s %s:</b></font> <font color="#FFFFFF">%s</font>',
        isOutgoing and "إلى" or "من", escapeRichText(otherName), escapeRichText(msgText)
    )
    lbl.Parent = privateMessagesScroll
    trimOldChatMessages()
    task.defer(
        function()
            if privateMessagesScroll.Parent then
                privateMessagesScroll.CanvasPosition = Vector2.new(
                    0, math.max(0, privateMessagesScroll.AbsoluteCanvasSize.Y)
                )
            end
        end
    )
end

local function clearPrivateMessagesView()
    for _, child in ipairs(privateMessagesScroll:GetChildren()) do
        if child ~= privateMessagesLayout then
            child:Destroy()
        end
    end
end

openPrivateChatFunc = function(targetId, targetName)
    targetId = tonumber(targetId)
    if not targetId or targetId == LocalPlayer.UserId then
        return
    end
    activePrivateChat = {
        userId = targetId,
        username = tostring(targetName or resolveUsernameFromId(targetId) or targetId)
    }
    mainChatFrame.Visible = true
    clearUnreadBadge()
    publicMessagesScroll.Visible = false
    privateMessagesScroll.Visible = true
    privateHeaderLabel.Visible = true
    exitPrivateButton.Visible = true
    privateHeaderLabel.Text = "✉ محادثة خاصة مع " .. activePrivateChat.username
    messageInputBox.PlaceholderText = "اكتب رسالة خاصة إلى " .. activePrivateChat.username .. "..."
    clearPrivateMessagesView()
    for _, record in ipairs(privateHistory) do
        if tostring(record.otherId) == tostring(targetId) then
            appendPrivateMessageRow(record.otherName, record.text, record.outgoing, record.otherId)
        end
    end
end

closePrivateChatFunc = function()
    activePrivateChat = nil
    privateMessagesScroll.Visible = false
    privateHeaderLabel.Visible = false
    exitPrivateButton.Visible = false
    publicMessagesScroll.Visible = true
    messageInputBox.PlaceholderText = "اكتب رسالتك واضغط Enter..."
    messageInputBox.Text = ""
end
exitPrivateButton.MouseButton1Click:Connect(closePrivateChatFunc)

local function showPrivateMessageInPublicChat(senderId, senderName, msgText)
    local banner = Instance.new("TextLabel")
    banner.Name = "IncomingPrivate"
    banner.BackgroundColor3 = Color3.fromRGB(70, 40, 110)
    banner.BackgroundTransparency = 0.35
    banner.BorderSizePixel = 0
    banner.Size = UDim2.new(1, 0, 0, 0)
    banner.AutomaticSize = Enum.AutomaticSize.Y
    banner.Font = Enum.Font.Gotham
    banner.TextSize = 13
    banner.RichText = true
    banner.TextWrapped = true
    banner.TextXAlignment = Enum.TextXAlignment.Left
    banner.LayoutOrder = math.floor(os.clock() * 1000)
    banner:SetAttribute("t", os.time())
    banner.Text = string.format(
        '<font color="#C792FF"><b>✉ رسالة خاصة من %s:</b></font> <font color="#FFFFFF">%s</font>  <font color="#7CFC9A"><b>[ رد ]</b></font>',
        escapeRichText(senderName), escapeRichText(truncateUtf8(msgText, 80))
    )
    banner.Parent = publicMessagesScroll
    Instance.new("UICorner", banner).CornerRadius = UDim.new(0, 6)
    connectTapEvent(
        banner,
        function()
            openPrivateChatFunc(senderId, senderName)
            messageInputBox:CaptureFocus()
        end
    )
    trimOldChatMessages()
    task.defer(
        function()
            if publicMessagesScroll.Parent then
                publicMessagesScroll.CanvasPosition = Vector2.new(
                    0, math.max(0, publicMessagesScroll.AbsoluteCanvasSize.Y)
                )
            end
        end
    )
    incrementUnreadBadge()
end

local function notifyIncomingPrivateMessage(senderId, senderName, msgText)
    pcall(
        function()
            local bindable = Instance.new("BindableFunction")
            bindable.OnInvoke = function(choice)
                if choice == "رد" then
                    openPrivateChatFunc(senderId, senderName)
                    messageInputBox:CaptureFocus()
                end
            end
            StarterGui:SetCore(
                "SendNotification",
                {
                    Title = "✉ رسالة خاصة من " .. tostring(senderName),
                    Text = truncateUtf8(msgText, 60), Duration = 10, Button1 = "رد",
                    Button2 = "إغلاق", Callback = bindable,
                }
            )
            task.delay(
                20,
                function()
                    bindable:Destroy()
                end
            )
        end
    )
end

sendPrivateMessageFunc = function(targetObj, msgText)
    msgText = trimWhitespace(msgText)
    if msgText == "" then
        return
    end
    if getUtf8Length(msgText) > MAX_MESSAGE_LENGTH then
        appendChatMessage(
            "GeorgeBot",
            "الرسالة الخاصة تتجاوز " .. MAX_MESSAGE_LENGTH .. " حرف.", true
        )
        return
    end
    local muteExpiry = SystemManager.isMuted(LocalPlayer.UserId)
    if muteExpiry then
        appendChatMessage(
            "GeorgeBot",
            "أنت مكتوم. المتبقي: " .. SystemManager.formatDuration(
                muteExpiry - os.time()
            ), true
        )
        return
    end
    if SystemManager.isBanned(LocalPlayer.UserId) then
        appendChatMessage("GeorgeBot", "حسابك محظور من George chat.", true)
        return
    end
    if not checkAntiSpam() then
        return
    end
    local msgId = HttpService:GenerateGUID(false)
    processedPrivateIds[msgId] = true
    local cleanText = truncateUtf8(msgText, 200)
    local targetId = tonumber(targetObj.userId)
    local targetName = tostring(targetObj.name or resolveUsernameFromId(targetId) or "Player")
    local record = {
        otherId = targetId, otherName = targetName, text = cleanText, outgoing = true,
        time = os.time(), id = msgId
    }
    table.insert(privateHistory, record)
    table.sort(
        privateHistory,
        function(a, b)
            return (a.time or 0) < (b.time or 0)
        end
    )
    appendPrivateMessageRow(targetName, cleanText, true, targetId)
    task.spawn(
        function()
            local payload = HttpService:JSONEncode(
                {
                    From = LocalPlayer.DisplayName, FromId = LocalPlayer.UserId, To = targetName,
                    ToId = targetId, Message = cleanText, Time = record.time, MsgId = msgId,
                }
            )
            if not firebaseRequest("POST", "Private/" .. tostring(targetId), payload).Success then
                appendChatMessage(
                    "GeorgeBot",
                    "تعذر إرسال الرسالة الخاصة. تحقق من صلاحيات الكتابة لمسار Private.",
                    true
                )
            end
        end
    )
end

do
    local menuFrame = Instance.new("Frame")
    menuFrame.Name = "MessageMenu"
    menuFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    menuFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
    menuFrame.Size = UDim2.new(0, 300, 0, 196)
    menuFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
    menuFrame.BackgroundTransparency = 0.04
    menuFrame.BorderSizePixel = 0
    menuFrame.Visible = false
    menuFrame.ZIndex = 30
    menuFrame.Parent = chatScreenGui
    Instance.new("UICorner", menuFrame).CornerRadius = UDim.new(0, 10)
    local userHeader = Instance.new("TextLabel")
    userHeader.BackgroundTransparency = 1
    userHeader.Position = UDim2.new(0, 10, 0, 8)
    userHeader.Size = UDim2.new(1, -48, 0, 22)
    userHeader.Font = Enum.Font.GothamBold
    userHeader.Text = ""
    userHeader.TextColor3 = Color3.fromRGB(255, 255, 255)
    userHeader.TextSize = 13
    userHeader.TextXAlignment = Enum.TextXAlignment.Left
    userHeader.TextTruncate = Enum.TextTruncate.AtEnd
    userHeader.Parent = menuFrame
    local previewLabel = Instance.new("TextLabel")
    previewLabel.BackgroundTransparency = 1
    previewLabel.Position = UDim2.new(0, 10, 0, 32)
    previewLabel.Size = UDim2.new(1, -20, 0, 32)
    previewLabel.Font = Enum.Font.Gotham
    previewLabel.Text = ""
    previewLabel.TextColor3 = Color3.fromRGB(190, 190, 190)
    previewLabel.TextSize = 11
    previewLabel.TextWrapped = true
    previewLabel.TextXAlignment = Enum.TextXAlignment.Left
    previewLabel.TextYAlignment = Enum.TextYAlignment.Top
    previewLabel.Parent = menuFrame
    local closeMenuBtn = Instance.new("TextButton")
    closeMenuBtn.BackgroundTransparency = 1
    closeMenuBtn.Position = UDim2.new(1, -34, 0, 6)
    closeMenuBtn.Size = UDim2.new(0, 26, 0, 25)
    closeMenuBtn.Font = Enum.Font.GothamBold
    closeMenuBtn.Text = "x"
    closeMenuBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeMenuBtn.TextSize = 15
    closeMenuBtn.Parent = menuFrame
    local function createOptionBtn(label)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, -20, 0, 30)
        btn.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
        btn.BorderSizePixel = 0
        btn.Font = Enum.Font.GothamBold
        btn.Text = label
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.TextSize = 12
        btn.Parent = menuFrame
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)
        return btn
    end
    local copyMsgBtn = createOptionBtn("📋 نسخ الرسالة")
    local copyUserBtn = createOptionBtn("👤 نسخ الحساب")
    local privateChatBtn = createOptionBtn("✉ رسالة خاصة")
    local selectedContext = nil
    local function closeMenu()
        menuFrame.Visible = false
        selectedContext = nil
    end
    openMessageMenuFunc = function(ctx)
        selectedContext = ctx
        local role = SystemManager.roleOf(ctx.userId)
        local roleSuffix = role ~= "Member" and (" • " .. SystemManager.roleLabel(role)) or ""
        userHeader.Text = tostring(ctx.name) .. roleSuffix
        previewLabel.Text = ctx.message ~= "" and truncateUtf8(ctx.message, 90) or "[ملصق]"
        copyMsgBtn.Visible = ctx.message ~= ""
        local yPos = 70
        for _, btn in ipairs({copyMsgBtn, copyUserBtn, privateChatBtn}) do
            if btn.Visible then
                btn.Position = UDim2.new(0, 10, 0, yPos)
                yPos += 36
            end
        end
        menuFrame.Visible = true
    end
    closeMenuBtn.MouseButton1Click:Connect(closeMenu)
    copyMsgBtn.MouseButton1Click:Connect(
        function()
            if selectedContext and copyToClipboardSafe(selectedContext.message) then
                showSystemNotification("George chat", "تم نسخ الرسالة.")
            end
            closeMenu()
        end
    )
    copyUserBtn.MouseButton1Click:Connect(
        function()
            if not selectedContext then
                return
            end
            local uid = selectedContext.userId
            closeMenu()
            task.spawn(
                function()
                    local uName = resolveUsernameFromId(uid) or tostring(uid)
                    if copyToClipboardSafe(uName) then
                        showSystemNotification(
                            "George chat",
                            "تم نسخ الحساب: " .. uName .. " (ID: " .. tostring(uid) .. ")"
                        )
                    end
                end
            )
        end
    )
    privateChatBtn.MouseButton1Click:Connect(
        function()
            if not selectedContext then
                return
            end
            if selectedContext.userId == LocalPlayer.UserId then
                showSystemNotification("George chat", "لا يمكنك مراسلة نفسك.")
                return
            end
            local uid, uName = selectedContext.userId, selectedContext.name
            closeMenu()
            startPrivateChatWithUser(uid, uName)
        end
    )
end

local stickersInitialized = false
local function populateStickersGrid()
    if stickersInitialized then
        return
    end
    stickersInitialized = true
    for idx, item in ipairs(STICKER_ITEMS) do
        local btn
        if item.type == "image" then
            btn = Instance.new("ImageButton")
            btn.Image = item.value
            btn.ScaleType = Enum.ScaleType.Fit
        else
            btn = Instance.new("TextButton")
            btn.Text = item.value
            btn.TextSize = 27
            btn.Font = Enum.Font.Gotham
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        end
        btn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
        btn.BackgroundTransparency = 0.2
        btn.BorderSizePixel = 0
        btn.LayoutOrder = idx
        btn.ZIndex = 12
        btn.Parent = stickerScroll
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)
        btn.MouseButton1Click:Connect(
            function()
                stickerPanel.Visible = false
                sendSticker(item.key)
            end
        )
    end
end

local handleGameInviteMessage
do
    local MiniGames = {
        path = "Games", me = LocalPlayer.UserId, target = 30,
        room = {
            id = nil, data = nil, me = 0, token = 0, buttons = {}, announced = false,
            joining = false
        }, order = {"xo", "c4", "rps", "sticks", "pig"},
        lines = {
            {1, 2, 3}, {4, 5, 6}, {7, 8, 9}, {1, 4, 7}, {2, 5, 8}, {3, 6, 9}, {1, 5, 9}, {3, 5, 7}
        }, rps = {"حجر", "ورقة", "مقص"}, red = Color3.fromRGB(255, 100, 100),
        blue = Color3.fromRGB(120, 180, 255), yellow = Color3.fromRGB(255, 220, 90),
        white = Color3.fromRGB(255, 255, 255), games = {},
    }
    function MiniGames.xoResult(b)
        for _, l in ipairs(MiniGames.lines) do
            local c = b:sub(l[1], l[1])
            if c ~= "0" and c == b:sub(l[2], l[2]) and c == b:sub(l[3], l[3]) then
                return tonumber(c)
            end
        end
        return not b:find("0", 1, true) and 3 or 0
    end
    function MiniGames.c4At(b, r, c)
        if r < 1 or r > 6 or c < 1 or c > 7 then
            return "0"
        end
        local idx = (r - 1) * 7 + c
        return b:sub(idx, idx)
    end
    function MiniGames.c4Result(b)
        local dirs = {{0, 1}, {1, 0}, {1, 1}, {1, -1}}
        for r = 1, 6 do
            for c = 1, 7 do
                local cell = MiniGames.c4At(b, r, c)
                if cell ~= "0" then
                    for _, d in ipairs(dirs) do
                        local count = 1
                        while count < 4 and MiniGames.c4At(b, r + d[1] * count, c + d[2] * count) == cell do
                            count += 1
                        end
                        if count == 4 then
                            return tonumber(cell)
                        end
                    end
                end
            end
        end
        return not b:find("0", 1, true) and 3 or 0
    end
    function MiniGames.rpsResult(p1, p2)
        if p1 == p2 then
            return 0
        end
        if (p1 == 1 and p2 == 3) or (p1 == 2 and p2 == 1) or (p1 == 3 and p2 == 2) then
            return 1
        end
        return 2
    end
    MiniGames.games.xo = {
        name = "XO", label = "XO", cols = 3, rows = 3, turns = true, textSize = 40,
        init = function()
            return {Board = "000000000"}
        end,
        info = function(_, me)
            return "إنت بتلعب بـ " .. (me == 1 and "X" or "O")
        end,
        cells = function(d)
            local out = {}
            for i = 1, 9 do
                local c = d.Board:sub(i, i)
                out[i] = {
                    text = c == "1" and "X" or (c == "2" and "O" or ""),
                    color = c == "1" and MiniGames.red or MiniGames.blue, enabled = c == "0"
                }
            end
            return out
        end,
        click = function(d, idx, me)
            if d.Board:sub(idx, idx) ~= "0" then
                return nil
            end
            local nb = d.Board:sub(1, idx - 1) .. tostring(me) .. d.Board:sub(idx + 1)
            local patch = {Board = nb}
            local w = MiniGames.xoResult(nb)
            if w > 0 then
                patch.Winner = w
            else
                patch.Turn = 3 - me
            end
            return patch
        end,
    }
    MiniGames.games.c4 = {
        name = "أربعة في خط", label = "أربعة في خط", cols = 7, rows = 6,
        turns = true, textSize = 22,
        init = function()
            return {Board = string.rep("0", 42)}
        end,
        info = function(_, me)
            return "لونك: " .. (me == 1 and "الأحمر" or "الأصفر") .. " • دوس على أي عمود"
        end,
        cells = function(d)
            local out = {}
            for i = 1, 42 do
                local c = d.Board:sub(i, i)
                out[i] = {
                    text = c == "0" and "" or "●",
                    color = c == "1" and MiniGames.red or MiniGames.yellow,
                    bg = Color3.fromRGB(25, 45, 105), enabled = true
                }
            end
            return out
        end,
        click = function(d, idx, me)
            local col = (idx - 1) % 7 + 1
            for r = 6, 1, -1 do
                if MiniGames.c4At(d.Board, r, col) == "0" then
                    local pos = (r - 1) * 7 + col
                    local nb = d.Board:sub(1, pos - 1) .. tostring(me) .. d.Board:sub(pos + 1)
                    local patch = {Board = nb}
                    local w = MiniGames.c4Result(nb)
                    if w > 0 then
                        patch.Winner = w
                    else
                        patch.Turn = 3 - me
                    end
                    return patch
                end
            end
            return nil
        end,
    }
    MiniGames.games.rps = {
        name = "حجر ورقة مقص", label = "حجر ورقة مقص", cols = 3, rows = 1,
        turns = false, textSize = 18,
        init = function()
            return {P1 = 0, P2 = 0, S1 = 0, S2 = 0, L1 = 0, L2 = 0, Round = 1}
        end,
        info = function(d, me)
            local txt = "الجولة " .. tostring(d.Round) .. " • أول واحد بيفوز بجولتين • النتيجة " .. tostring(
                d.S1
            ) .. " - " .. tostring(d.S2)
            if (tonumber(d.L1) or 0) > 0 then
                txt = txt .. "\nآخر جولة: " .. MiniGames.rps[d.L1] .. " ضد " .. MiniGames.rps[d.L2]
            end
            if (tonumber(me == 1 and d.P1 or d.P2) or 0) > 0 then
                txt = txt .. "\nاخترت، استنى المنافس يختار..."
            end
            return txt
        end,
        cells = function(d, me)
            local chosen = tonumber(me == 1 and d.P1 or d.P2) or 0
            local out = {}
            for i = 1, 3 do
                out[i] = {text = MiniGames.rps[i], color = MiniGames.white, enabled = chosen == 0}
            end
            return out
        end,
        click = function(d, idx, me)
            local key = me == 1 and "P1" or "P2"
            if (tonumber(d[key]) or 0) ~= 0 then
                return nil
            end
            return {[key] = idx}
        end,
        settle = function(d, me)
            local p1, p2 = tonumber(d.P1) or 0, tonumber(d.P2) or 0
            if me ~= 1 or p1 == 0 or p2 == 0 then
                return nil
            end
            local s1, s2 = tonumber(d.S1) or 0, tonumber(d.S2) or 0
            local res = MiniGames.rpsResult(p1, p2)
            if res == 1 then
                s1 += 1
            elseif res == 2 then
                s2 += 1
            end
            local patch = {
                P1 = 0, P2 = 0, S1 = s1, S2 = s2, L1 = p1, L2 = p2,
                Round = (tonumber(d.Round) or 1) + 1
            }
            if s1 >= 2 then
                patch.Winner = 1
            elseif s2 >= 2 then
                patch.Winner = 2
            end
            return patch
        end,
    }
    MiniGames.games.sticks = {
        name = "آخر عود بيخسر", label = "آخر عود بيخسر", cols = 3, rows = 1,
        turns = true, textSize = 16,
        init = function()
            return {Left = 15}
        end,
        info = function(d)
            local left = tonumber(d.Left) or 0
            return string.rep("| ", left) .. "\nباقي " .. left .. " • خود من 1 لـ 3 • اللي بياخد آخر عود بيخسر"
        end,
        cells = function(d)
            local out = {}
            for i = 1, 3 do
                out[i] = {
                    text = "خود " .. i, color = MiniGames.white,
                    enabled = i <= (tonumber(d.Left) or 0)
                }
            end
            return out
        end,
        click = function(d, idx, me)
            local left = tonumber(d.Left) or 0
            if idx > left then
                return nil
            end
            left -= idx
            local patch = {Left = left}
            if left == 0 then
                patch.Winner = 3 - me
            else
                patch.Turn = 3 - me
            end
            return patch
        end,
    }
    MiniGames.games.pig = {
        name = "النرد الجريء", label = "النرد الجريء", cols = 2, rows = 1,
        turns = true, textSize = 16,
        init = function()
            return {S1 = 0, S2 = 0, Pts = 0, Die = 0}
        end,
        info = function(d)
            return "أول واحد بيوصل " .. MiniGames.target .. " بيفوز • إذا طلعت 1 بتروح نقاط الدور\nالنقاط: " .. tostring(
                d.S1
            ) .. " - " .. tostring(d.S2) .. "\nنقاط الدور: " .. tostring(d.Pts) .. " • آخر رمية: " .. tostring(
                d.Die
            )
        end,
        cells = function(d)
            return {
                {text = "إرمي النرد", color = MiniGames.white, enabled = true},
                {text = "خود النقاط", color = MiniGames.white, enabled = (tonumber(d.Pts) or 0) > 0}
            }
        end,
        click = function(d, idx, me)
            local sKey = me == 1 and "S1" or "S2"
            local score, pts = tonumber(d[sKey]) or 0, tonumber(d.Pts) or 0
            if idx == 1 then
                local roll = math.random(1, 6)
                if roll == 1 then
                    return {Die = 1, Pts = 0, Turn = 3 - me}
                end
                pts += roll
                local patch = {Die = roll, Pts = pts}
                if score + pts >= MiniGames.target then
                    patch[sKey] = score + pts;
                    patch.Pts = 0;
                    patch.Winner = me
                end
                return patch
            end
            if pts == 0 then
                return nil
            end
            local total = score + pts
            local patch = {[sKey] = total, Pts = 0, Turn = 3 - me}
            if total >= MiniGames.target then
                patch.Winner = me;
                patch.Turn = me
            end
            return patch
        end,
    }

    function MiniGames.get(roomId)
        local res = sendHttpRequest(
            {Url = FIREBASE_URL .. MiniGames.path .. "/" .. roomId .. ".json", Method = "GET"}
        )
        if not res.Success then
            return nil, false
        end
        if res.Body == "null" or res.Body == "" then
            return nil, true
        end
        local ok, data = pcall(HttpService.JSONDecode, HttpService, res.Body)
        return (ok and type(data) == "table") and data or nil, ok and type(data) == "table"
    end
    function MiniGames.build()
        local panel = createModalPanel("GamePanel", "لعبة", UDim2.new(0, 330, 0, 390))
        MiniGames.heading = panel:FindFirstChildOfClass("TextLabel")
        local statusLbl = Instance.new("TextLabel")
        statusLbl.BackgroundTransparency = 1;
        statusLbl.Position = UDim2.new(0, 10, 0, 32);
        statusLbl.Size = UDim2.new(1, -20, 0, 24)
        statusLbl.Font = Enum.Font.GothamBold;
        statusLbl.Text = "";
        statusLbl.TextColor3 = Color3.fromRGB(255, 255, 255);
        statusLbl.TextSize = 15;
        statusLbl.Parent = panel
        local infoLbl = Instance.new("TextLabel")
        infoLbl.BackgroundTransparency = 1;
        infoLbl.Position = UDim2.new(0, 10, 0, 58);
        infoLbl.Size = UDim2.new(1, -20, 0, 54)
        infoLbl.Font = Enum.Font.Gotham;
        infoLbl.Text = "";
        infoLbl.TextColor3 = Color3.fromRGB(190, 190, 190);
        infoLbl.TextSize = 12;
        infoLbl.TextWrapped = true;
        infoLbl.TextYAlignment = Enum.TextYAlignment.Top;
        infoLbl.Parent = panel
        local grid = Instance.new("Frame")
        grid.BackgroundTransparency = 1;
        grid.AnchorPoint = Vector2.new(0.5, 0);
        grid.Position = UDim2.new(0.5, 0, 0, 118);
        grid.Parent = panel
        local layout = Instance.new("UIGridLayout")
        layout.CellPadding = UDim2.fromOffset(4, 4);
        layout.SortOrder = Enum.SortOrder.LayoutOrder;
        layout.HorizontalAlignment = Enum.HorizontalAlignment.Center;
        layout.Parent = grid
        MiniGames.panel, MiniGames.status, MiniGames.info, MiniGames.grid, MiniGames.layout =
            panel, statusLbl, infoLbl, grid, layout
        panel:GetPropertyChangedSignal("Visible"):Connect(
            function()
                if not panel.Visible then
                    MiniGames.leave()
                end
            end
        )
    end
    function MiniGames.openGrid(gameDef)
        for _, b in ipairs(MiniGames.room.buttons) do
            b:Destroy()
        end
        MiniGames.room.buttons = {}
        local cellSize = math.min(84, math.floor((300 - (gameDef.cols - 1) * 4) / gameDef.cols))
        MiniGames.layout.CellSize = UDim2.fromOffset(cellSize, cellSize)
        MiniGames.grid.Size = UDim2.fromOffset(
            gameDef.cols * cellSize + (gameDef.cols - 1) * 4,
            gameDef.rows * cellSize + (gameDef.rows - 1) * 4
        )
        for idx = 1, gameDef.cols * gameDef.rows do
            local btn = Instance.new("TextButton")
            btn.LayoutOrder = idx;
            btn.AutoButtonColor = false;
            btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30);
            btn.BorderSizePixel = 0
            btn.Font = Enum.Font.GothamBold;
            btn.Text = "";
            btn.TextSize = gameDef.textSize;
            btn.TextWrapped = true;
            btn.TextColor3 = MiniGames.white;
            btn.Parent = MiniGames.grid
            Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
            btn.MouseButton1Click:Connect(
                function()
                    MiniGames.cell(idx)
                end
            )
            MiniGames.room.buttons[idx] = btn
        end
    end
    function MiniGames.render()
        local r = MiniGames.room
        local d = r.data
        if not d then
            return
        end
        local g = MiniGames.games[d.Game]
        local me = r.me
        local hostName, guestName = tostring(d.HostName or ""), tostring(d.GuestName or "")
        local winner, left = tonumber(d.Winner) or 0, tonumber(d.Left) or 0
        local oppName = me == 1 and guestName or hostName
        local statusTxt
        if d.Status == "waiting" then
            statusTxt = "بنستنى حدا ينضم..."
        elseif winner > 0 then
            if winner == 3 then
                statusTxt = "تعادل!"
            elseif winner == me then
                statusTxt = (left ~= 0 and left ~= me) and "فزت! المنافس طلع" or "فزت! مبروك"
            else
                statusTxt = "خسرت، فاز " .. oppName
            end
        elseif g.turns then
            statusTxt = (tonumber(d.Turn) == me) and "دورك" or ("دور " .. oppName)
        else
            statusTxt = "اختار هلأ"
        end
        MiniGames.heading.Text = g.label
        MiniGames.status.Text = statusTxt
        MiniGames.info.Text = hostName .. " ضد " .. (guestName ~= "" and guestName or "...") .. "\n" .. g.info(
            d, me
        )
        local cells = g.cells(d, me)
        local canPlay = d.Status == "playing" and winner == 0 and ((not g.turns) or tonumber(d.Turn) == me)
        for idx, btn in ipairs(MiniGames.room.buttons) do
            local c = cells[idx]
            if c then
                btn.Text = c.text;
                btn.TextColor3 = c.color;
                btn.BackgroundColor3 = c.bg or Color3.fromRGB(30, 30, 30)
                btn.BackgroundTransparency = (canPlay and c.enabled) and 0.05 or 0.45
            end
        end
        if winner > 0 and not r.announced then
            r.announced = true
            local summary = winner == 3 and ("تعادل بين " .. hostName .. " و " .. guestName .. " في " .. g.name) or ((winner == 1 and hostName or guestName) .. " فاز على " .. (winner == 1 and guestName or hostName) .. " في " .. g.name)
            appendChatMessage("GeorgeBot", summary, true)
        end
    end
    function MiniGames.after()
        MiniGames.render()
        local d = MiniGames.room.data
        local g = d and MiniGames.games[d.Game]
        if g and g.settle and d.Status == "playing" and (tonumber(d.Winner) or 0) == 0 then
            local settled = g.settle(d, MiniGames.room.me)
            if settled then
                MiniGames.push(settled)
            end
        end
    end
    function MiniGames.push(patch)
        local r = MiniGames.room
        local d = r.data
        local id = r.id
        d.V = (tonumber(d.V) or 0) + 1
        patch.V = d.V
        if (tonumber(patch.Winner) or 0) > 0 then
            patch.Status = "done"
        end
        for k, v in pairs(patch) do
            d[k] = v
        end
        MiniGames.after()
        task.spawn(
            function()
                if not firebaseRequest(
                    "PATCH", MiniGames.path .. "/" .. id, HttpService:JSONEncode(patch)
                ).Success then
                    appendChatMessage(
                        "GeorgeBot", "ما زبطت الحركة، جرّب كمان مرة.", true
                    )
                end
            end
        )
    end
    function MiniGames.cell(idx)
        local r = MiniGames.room
        local d = r.data
        if not d or d.Status ~= "playing" or (tonumber(d.Winner) or 0) > 0 then
            return
        end
        local g = MiniGames.games[d.Game]
        if g.turns and tonumber(d.Turn) ~= r.me then
            return
        end
        local patch = g.click(d, idx, r.me)
        if patch then
            MiniGames.push(patch)
        end
    end
    function MiniGames.leave()
        local r = MiniGames.room
        local id, d, me = r.id, r.data, r.me
        r.id, r.data = nil, nil
        r.token += 1
        if not id or not d then
            return
        end
        task.spawn(
            function()
                if d.Status == "playing" and (tonumber(d.Winner) or 0) == 0 then
                    firebaseRequest(
                        "PATCH", MiniGames.path .. "/" .. id,
                        HttpService:JSONEncode(
                            {Status = "done", Winner = 3 - me, Left = me, V = (tonumber(d.V) or 0) + 1}
                        )
                    )
                else
                    firebaseRequest("DELETE", MiniGames.path .. "/" .. id)
                end
            end
        )
    end
    function MiniGames.kick(reason)
        local r = MiniGames.room
        r.id, r.data = nil, nil
        r.token += 1
        appendChatMessage("GeorgeBot", reason, true)
        MiniGames.panel.Visible = false
    end
    function MiniGames.loop()
        local r = MiniGames.room
        r.token += 1
        local tok = r.token
        task.spawn(
            function()
                while chatScreenGui.Parent and r.token == tok and r.id do
                    task.wait(1.2)
                    if r.token ~= tok or not r.id then
                        break
                    end
                    local data, ok = MiniGames.get(r.id)
                    if r.token ~= tok or not r.id then
                        break
                    end
                    if ok then
                        if not data then
                            if r.data and r.data.Status == "done" then
                                break
                            end
                            MiniGames.kick("سكّروا اللعبة.");
                            break
                        end
                        if r.me == 2 and tonumber(data.GuestId) ~= MiniGames.me then
                            MiniGames.kick("طلّعوك من اللعبة.");
                            break
                        end
                        if (tonumber(data.V) or 0) >= (tonumber(r.data.V) or 0) then
                            r.data = data;
                            MiniGames.after()
                        end
                    end
                end
            end
        )
    end
    function MiniGames.show(gameDef)
        if not MiniGames.panel then
            MiniGames.build()
        end
        MiniGames.openGrid(gameDef)
        MiniGames.room.announced = false
        MiniGames.panel.Visible = true
        MiniGames.render()
    end
    function MiniGames.invite(roomId, gameKey)
        local msgId = HttpService:GenerateGUID(false)
        processedMessageIds[msgId] = true
        local payload = {
            Sender = LocalPlayer.DisplayName,
            Message = "دعوة للعب " .. MiniGames.games[gameKey].name, Time = os.time(),
            MsgId = msgId, UserId = MiniGames.me, GameId = roomId, Game = gameKey
        }
        handleGameInviteMessage(payload)
        firebaseRequest("POST", MESSAGES_PATH, HttpService:JSONEncode(payload))
    end
    function MiniGames.createRoom(gameKey)
        local r = MiniGames.room
        if r.id then
            if MiniGames.panel then
                MiniGames.panel.Visible = true
            end;
            return
        end
        if SystemManager.isMuted(MiniGames.me) or SystemManager.isBanned(MiniGames.me) then
            appendChatMessage("GeorgeBot", "ما بتقدر تبعت دعوة هلأ.", true);
            return
        end
        if not checkAntiSpam() then
            return
        end
        local gameDef = MiniGames.games[gameKey]
        local roomId = HttpService:GenerateGUID(false):gsub("%-", "")
        local roomData = {
            Game = gameKey, HostId = MiniGames.me, HostName = LocalPlayer.DisplayName, GuestId = 0,
            GuestName = "", Status = "waiting", Turn = 1, Winner = 0, V = 0, Time = os.time()
        }
        for k, v in pairs(gameDef.init()) do
            roomData[k] = v
        end
        r.id, r.data, r.me = roomId, roomData, 1

        MiniGames.list.Visible = false
        MiniGames.show(gameDef)
        task.spawn(
            function()
                if not firebaseRequest(
                    "PUT", MiniGames.path .. "/" .. roomId, HttpService:JSONEncode(roomData)
                ).Success then
                    r.id, r.data = nil, nil
                    appendChatMessage(
                        "GeorgeBot",
                        "ما زبط إنشاء اللعبة. تأكد من قواعد Firebase (Games).",
                        true
                    )
                    MiniGames.panel.Visible = false
                    return
                end
                MiniGames.invite(roomId, gameKey)
                MiniGames.loop()
            end
        )
    end
    function MiniGames.tryJoin(roomId)
        local data, ok = MiniGames.get(roomId)
        if not ok then
            appendChatMessage("GeorgeBot", "ما زبط الاتصال بالدعوة.", true);
            return
        end
        if not data or data.Status ~= "waiting" or (tonumber(data.GuestId) or 0) ~= 0 or not MiniGames.games[data.Game] then
            appendChatMessage("GeorgeBot", "الدعوة خلصت أو اكتملت.", true);
            return
        end
        if not firebaseRequest(
            "PATCH", MiniGames.path .. "/" .. roomId,
            HttpService:JSONEncode(
                {
                    GuestId = MiniGames.me, GuestName = LocalPlayer.DisplayName, Status = "playing",
                    V = (tonumber(data.V) or 0) + 1
                }
            )
        ).Success then
            appendChatMessage(
                "GeorgeBot",
                "ما زبط الانضمام. تأكد من قواعد Firebase (Games).", true
            );
            return
        end
        task.wait(0.4)
        local fresh = MiniGames.get(roomId)
        if not fresh or tonumber(fresh.GuestId) ~= MiniGames.me then
            appendChatMessage("GeorgeBot", "واحد سبقك على هاي الدعوة.", true);
            return
        end
        local r = MiniGames.room
        r.id, r.data, r.me = roomId, fresh, 2
        MiniGames.show(MiniGames.games[fresh.Game])
        MiniGames.loop()
    end
    function MiniGames.join(roomId, hostId)
        task.spawn(
            function()
                local r = MiniGames.room
                if r.id then
                    if MiniGames.panel then
                        MiniGames.panel.Visible = true
                    end;
                    return
                end
                if tonumber(hostId) == MiniGames.me then
                    appendChatMessage("GeorgeBot", "دعوتك خلصت.", true);
                    return
                end
                if SystemManager.isMuted(MiniGames.me) or SystemManager.isBanned(MiniGames.me) then
                    appendChatMessage("GeorgeBot", "ما بتقدر تلعب هلأ.", true);
                    return
                end
                if r.joining then
                    return
                end
                r.joining = true
                pcall(MiniGames.tryJoin, roomId)
                r.joining = false
            end
        )
    end
    handleGameInviteMessage = function(msgData)
        local g = MiniGames.games[msgData.Game]
        if not g then
            return
        end
        local isOwn = tonumber(msgData.UserId) == MiniGames.me
        local style = SystemManager.style(msgData.UserId)
        local senderName = style.name or tostring(msgData.Sender or "Player")
        local lbl = Instance.new("TextLabel")
        lbl.BackgroundColor3 = Color3.fromRGB(35, 80, 55);
        lbl.BackgroundTransparency = 0.4;
        lbl.BorderSizePixel = 0
        lbl.Size = UDim2.new(1, 0, 0, 0);
        lbl.AutomaticSize = Enum.AutomaticSize.Y;
        lbl.Font = Enum.Font.Gotham;
        lbl.TextSize = 13
        lbl.RichText = true;
        lbl.TextWrapped = true;
        lbl.TextXAlignment = Enum.TextXAlignment.Left;
        lbl.LayoutOrder = math.floor(os.clock() * 1000)
        lbl:SetAttribute("t", os.time())
        lbl.Text = string.format(
            '<font color="#FFD166">%s بيعزمكم على %s</font> — <font color="#7CFC9A">%s</font>',
            escapeRichText(senderName), escapeRichText(g.name),
            isOwn and "دعوتك (دوس عشان تفتح اللعبة)" or "دوس عشان تنضم"
        )
        lbl.Parent = publicMessagesScroll
        Instance.new("UICorner", lbl).CornerRadius = UDim.new(0, 6)
        connectTapEvent(
            lbl,
            function()
                MiniGames.join(msgData.GameId, msgData.UserId)
            end
        )
        trimOldChatMessages()
        task.defer(
            function()
                if publicMessagesScroll.Parent then
                    publicMessagesScroll.CanvasPosition = Vector2.new(
                        0, math.max(0, publicMessagesScroll.AbsoluteCanvasSize.Y)
                    )
                end
            end
        )
        if not isOwn then
            incrementUnreadBadge()
        end
    end
    MiniGames.list = createModalPanel("GamesPanel", "الألعاب", UDim2.new(0, 290, 0, 280))
    for idx, key in ipairs(MiniGames.order) do
        local btn = Instance.new("TextButton")
        btn.Position = UDim2.new(0, 10, 0, 36 + (idx - 1) * 46);
        btn.Size = UDim2.new(1, -20, 0, 40)
        btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30);
        btn.BorderSizePixel = 0;
        btn.Font = Enum.Font.GothamBold
        btn.Text = MiniGames.games[key].label;
        btn.TextColor3 = Color3.fromRGB(255, 255, 255);
        btn.TextSize = 15;
        btn.Parent = MiniGames.list
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
        btn.MouseButton1Click:Connect(
            function()
                MiniGames.createRoom(key)
            end
        )
    end
    local gamesToggle = createTopBarButton("GamesToggle", "🎮", -126, Color3.fromRGB(90, 40, 130))
    gamesToggle.MouseButton1Click:Connect(
        function()
            MiniGames.list.Visible = not MiniGames.list.Visible
        end
    )
end
do
    local AboutPanel = {
        discord = "discord.gg", team = "『TNR』TEAM", serverName = "『TNR』TEAM",
        gold = Color3.fromRGB(255, 214, 102), lastFetch = -1000, animToken = 0, ui = {},
        devs = {
            {name = "مطور عبود 🇯🇴", letter = "ع", image = "discordapp.com"},
            {name = "مطور جورج 🇯🇴", letter = "ج", image = "discordapp.com"},
        },
        rights = {
            "حقوق هذا السكربت محفوظة للمطورين عبود وجورج.",
            "لا يُسمح بالسرقة أو أخذ أفكارنا بدون إذن مسبق.",
            "هذا شات تمت برمجته بعناية، لدرجة إنك ما رح تحتاج شات غيره.",
            "نحن غير مسؤولين عن تشغيلك للسكربت، وفيه أنظمة وقوانين للانضمام.",
        },
        rules = {
            "1. يمنع السبام. السبام يعرّضك لباند نهائي من السكربت بدون تراجع.",
            "2. سب الأشخاص الغرباء، يعني تسب شخص ما بتعرفه وما بيعرفك، يعرّضك لباند نهائي.",
            "3. اكتشاف ثغرة بالسكربت واستغلالها يعرّضك لباند نهائي بدون تراجع. وإذا اكتشفت ثغرة ونبّهتنا عليها، بتاخد رتبة شرف.",
            "4. القوانين العامة غير المذكورة تنطبق برضو.",
        },
        thanks = "نشكركم على اختياركم لهذا الشات المختلف عن أي شات. ولكم كل الاحترام والتقدير.",
        updates = {"ما في تحديثات حالياً."},
        words = {
            {text = "أفضل سكربت", color = Color3.fromRGB(255, 214, 102)},
            {text = "أقوى سكربت", color = Color3.fromRGB(255, 107, 107)},
            {text = "『TNR』TEAM", color = Color3.fromRGB(130, 170, 255)},
        },
    }
    function AboutPanel.loadImage(url, imgLabel, fallbackLbl)
        if type(getcustomasset) ~= "function" or type(writefile) ~= "function" then
            return
        end
        local id, hash = url:match("/(%d+)/([%w_]+)%.png")
        local fileName = "gc_img_" .. (id or "x") .. "_" .. (hash or tostring(#url)) .. ".png"
        task.spawn(
            function()
                local assetUrl
                if type(isfile) == "function" and isfile(fileName) then
                    local ok, res = pcall(getcustomasset, fileName)
                    if ok then
                        assetUrl = res
                    end
                end
                if not assetUrl then
                    local req = sendHttpRequest({Url = url, Method = "GET"})
                    if req and req.Success and req.Body and #req.Body > 200 and pcall(
                        writefile, fileName, req.Body
                    ) then
                        local ok, res = pcall(getcustomasset, fileName)
                        if ok then
                            assetUrl = res
                        end
                    end
                end
                if assetUrl and imgLabel.Parent then
                    imgLabel.Image = assetUrl;
                    fallbackLbl.Visible = false
                end
            end
        )
    end
    function AboutPanel.refresh()
        if os.clock() - AboutPanel.lastFetch < 45 then
            return
        end
        AboutPanel.lastFetch = os.clock()
        task.spawn(
            function()
                local inviteCode = AboutPanel.discord:match("discord%.gg/([%w%-]+)") or AboutPanel.discord:match(
                    "invite/([%w%-]+)"
                )
                local res = inviteCode and sendHttpRequest(
                    {
                        Url = "https://discord.com" .. inviteCode .. "?with_counts=true",
                        Method = "GET", Headers = {["Accept"] = "application/json"}
                    }
                )
                local data = res and res.Success and safeJsonDecode(res.Body)
                if type(data) ~= "table" or type(data.guild) ~= "table" then
                    AboutPanel.lastFetch = -1000;
                    AboutPanel.ui.status.Text = "تعذر جلب عدد الأعضاء حالياً";
                    return
                end
                AboutPanel.ui.serverName.Text = tostring(data.guild.name or AboutPanel.serverName)
                AboutPanel.ui.status.Text = string.format(
                    '<font color="#3BA55D">● %s متصل</font> <font color="#8A8E94">• %s عضو</font>',
                    tostring(data.approximate_presence_count or "؟"),
                    tostring(data.approximate_member_count or "؟")
                )
                if data.guild.icon and data.guild.id then
                    AboutPanel.loadImage(
                        "https://discordapp.com" .. data.guild.id .. "/" .. data.guild.icon .. ".png?size=128",
                        AboutPanel.ui.icon, AboutPanel.ui.iconLetter
                    )
                end
            end
        )
    end
    function AboutPanel.animate()
        AboutPanel.animToken += 1
        local tok = AboutPanel.animToken
        local lbl = AboutPanel.ui.word
        task.spawn(
            function()
                local idx = 0
                while chatScreenGui.Parent and AboutPanel.panel and AboutPanel.panel.Visible and AboutPanel.animToken == tok do
                    idx = idx % #AboutPanel.words + 1
                    local w = AboutPanel.words[idx]
                    lbl.Text = w.text;
                    lbl.TextColor3 = w.color;
                    lbl.Position = UDim2.new(0, 0, 0.8, 0);
                    lbl.TextTransparency = 1
                    TweenService:Create(
                        lbl, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                        {Position = UDim2.new(0, 0, 0, 0), TextTransparency = 0}
                    ):Play()
                    task.wait(2.3)
                    TweenService:Create(
                        lbl, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
                        {Position = UDim2.new(0, 0, -0.8, 0), TextTransparency = 1}
                    ):Play()
                    task.wait(0.35)
                end
            end
        )
    end
    function AboutPanel.build()
        local panel = createModalPanel("AboutPanel", "عنّا", UDim2.new(0, 340, 0, 480))
        local scroll = Instance.new("ScrollingFrame")
        scroll.BackgroundTransparency = 1;
        scroll.BorderSizePixel = 0;
        scroll.Position = UDim2.new(0, 8, 0, 34);
        scroll.Size = UDim2.new(1, -16, 1, -42)
        scroll.ScrollBarThickness = 4;
        scroll.CanvasSize = UDim2.new(0, 0, 0, 0);
        scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y;
        scroll.Parent = panel
        local layout = Instance.new("UIListLayout");
        layout.Padding = UDim.new(0, 10);
        layout.SortOrder = Enum.SortOrder.LayoutOrder;
        layout.Parent = scroll
        local order = 0
        local function nextOrder()
            order += 1;
            return order
        end
        local function addSectionHeader(title)
            local f = Instance.new("Frame");
            f.BackgroundTransparency = 1;
            f.Size = UDim2.new(1, -6, 0, 30);
            f.LayoutOrder = nextOrder();
            f.Parent = scroll
            local l = Instance.new("TextLabel");
            l.BackgroundTransparency = 1;
            l.Size = UDim2.new(1, 0, 0, 24);
            l.Font = Enum.Font.GothamBold;
            l.Text = title;
            l.TextColor3 = AboutPanel.gold;
            l.TextSize = 16;
            l.Parent = f
            local line = Instance.new("Frame");
            line.BackgroundColor3 = AboutPanel.gold;
            line.BorderSizePixel = 0;
            line.Position = UDim2.new(0, 0, 1, -3);
            line.Size = UDim2.new(1, 0, 0, 2);
            line.Parent = f
        end
        local function addCard(text, accent, bold)
            local card = Instance.new("Frame");
            card.BackgroundColor3 = Color3.fromRGB(26, 26, 32);
            card.BackgroundTransparency = 0.1;
            card.BorderSizePixel = 0
            card.Size = UDim2.new(1, -6, 0, 0);
            card.AutomaticSize = Enum.AutomaticSize.Y;
            card.LayoutOrder = nextOrder();
            card.Parent = scroll
            Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)
            local pad = Instance.new("UIPadding");
            pad.PaddingTop = UDim.new(0, 9);
            pad.PaddingBottom = UDim.new(0, 9);
            pad.PaddingLeft = UDim.new(0, 10);
            pad.PaddingRight = UDim.new(0, 18);
            pad.Parent = card
            local bar = Instance.new("Frame");
            bar.BackgroundColor3 = accent;
            bar.BorderSizePixel = 0;
            bar.AnchorPoint = Vector2.new(1, 0.5);
            bar.Position = UDim2.new(1, 12, 0.5, 0);
            bar.Size = UDim2.new(0, 3, 1, -14);
            bar.Parent = card
            local lbl = Instance.new("TextLabel");
            lbl.BackgroundTransparency = 1;
            lbl.Size = UDim2.new(1, 0, 0, 0);
            lbl.AutomaticSize = Enum.AutomaticSize.Y;
            lbl.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
            lbl.Text = text;
            lbl.TextColor3 = Color3.fromRGB(230, 230, 235);
            lbl.TextSize = 13;
            lbl.TextWrapped = true;
            lbl.TextXAlignment = Enum.TextXAlignment.Right;
            lbl.Parent = card
        end
        addSectionHeader("المطورين")
        for _, dev in ipairs(AboutPanel.devs) do
            local card = Instance.new("Frame");
            card.BackgroundColor3 = Color3.fromRGB(34, 34, 40);
            card.BorderSizePixel = 0;
            card.Size = UDim2.new(1, -6, 0, 78);
            card.LayoutOrder = nextOrder();
            card.Parent = scroll
            Instance.new("UICorner", card).CornerRadius = UDim.new(0, 12)
            local avatar = Instance.new("ImageLabel");
            avatar.BackgroundColor3 = Color3.fromRGB(70, 70, 70);
            avatar.BorderSizePixel = 0;
            avatar.AnchorPoint = Vector2.new(1, 0.5);
            avatar.Position = UDim2.new(1, -10, 0.5, 0);
            avatar.Size = UDim2.fromOffset(58, 58);
            avatar.Parent = card
            Instance.new("UICorner", avatar).CornerRadius = UDim.new(1, 0)
            local letter = Instance.new("TextLabel");
            letter.BackgroundTransparency = 1;
            letter.Size = UDim2.new(1, 0, 1, 0);
            letter.Font = Enum.Font.GothamBold;
            letter.Text = dev.letter;
            letter.TextColor3 = Color3.fromRGB(255, 255, 255);
            letter.TextSize = 24;
            letter.Parent = avatar
            local dName = Instance.new("TextLabel");
            dName.BackgroundTransparency = 1;
            dName.Position = UDim2.new(0, 10, 0, 16);
            dName.Size = UDim2.new(1, -86, 0, 26);
            dName.Font = Enum.Font.GothamBold;
            dName.Text = dev.name;
            dName.TextColor3 = Color3.fromRGB(255, 255, 255);
            dName.TextSize = 16;
            dName.TextXAlignment = Enum.TextXAlignment.Right;
            dName.Parent = card
            local tName = Instance.new("TextLabel");
            tName.BackgroundTransparency = 1;
            tName.Position = UDim2.new(0, 10, 0, 44);
            tName.Size = UDim2.new(1, -86, 0, 20);
            tName.Font = Enum.Font.Gotham;
            tName.Text = AboutPanel.team;
            tName.TextColor3 = Color3.fromRGB(150, 150, 160);
            tName.TextSize = 12;
            tName.TextXAlignment = Enum.TextXAlignment.Right;
            tName.Parent = card
            AboutPanel.loadImage(dev.image, avatar, letter)
        end
        addSectionHeader("سيرفر الديسكورد")
        local dCard = Instance.new("Frame");
        dCard.BackgroundColor3 = Color3.fromRGB(88, 101, 242);
        dCard.BorderSizePixel = 0;
        dCard.Size = UDim2.new(1, -6, 0, 148);
        dCard.LayoutOrder = nextOrder();
        dCard.Parent = scroll
        Instance.new("UICorner", dCard).CornerRadius = UDim.new(0, 12)

        local dIcon = Instance.new("ImageLabel");
        dIcon.BackgroundColor3 = Color3.fromRGB(40, 46, 120);
        dIcon.BorderSizePixel = 0;
        dIcon.AnchorPoint = Vector2.new(1, 0);
        dIcon.Position = UDim2.new(1, -10, 0, 10);
        dIcon.Size = UDim2.fromOffset(52, 52);
        dIcon.Parent = dCard
        Instance.new("UICorner", dIcon).CornerRadius = UDim.new(1, 0)
        local dLetter = Instance.new("TextLabel");
        dLetter.BackgroundTransparency = 1;
        dLetter.Size = UDim2.new(1, 0, 1, 0);
        dLetter.Font = Enum.Font.GothamBold;
        dLetter.Text = "D";
        dLetter.TextColor3 = Color3.fromRGB(255, 255, 255);
        dLetter.TextSize = 22;
        dLetter.Parent = dIcon
        local sName = Instance.new("TextLabel");
        sName.BackgroundTransparency = 1;
        sName.Position = UDim2.new(0, 10, 0, 10);
        sName.Size = UDim2.new(1, -80, 0, 26);
        sName.Font = Enum.Font.GothamBold;
        sName.Text = AboutPanel.serverName;
        sName.TextColor3 = Color3.fromRGB(255, 255, 255);
        sName.TextSize = 17;
        sName.TextXAlignment = Enum.TextXAlignment.Right;
        sName.Parent = dCard
        local sStatus = Instance.new("TextLabel");
        sStatus.BackgroundTransparency = 1;
        sStatus.Position = UDim2.new(0, 10, 0, 38);
        sStatus.Size = UDim2.new(1, -80, 0, 22);
        sStatus.Font = Enum.Font.Gotham;
        sStatus.RichText = true;
        sStatus.Text = "جاري تحميل معلومات السيرفر...";
        sStatus.TextColor3 = Color3.fromRGB(235, 237, 255);
        sStatus.TextSize = 13;
        sStatus.TextXAlignment = Enum.TextXAlignment.Right;
        sStatus.Parent = dCard
        local copyBtn = Instance.new("TextButton");
        copyBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
        copyBtn.BorderSizePixel = 0;
        copyBtn.Position = UDim2.new(0, 10, 0, 74);
        copyBtn.Size = UDim2.new(1, -20, 0, 30);
        copyBtn.Font = Enum.Font.GothamBold;
        copyBtn.Text = "نسخ رابط السيرفر";
        copyBtn.TextColor3 = Color3.fromRGB(60, 70, 190);
        copyBtn.TextSize = 14;
        copyBtn.Parent = dCard
        Instance.new("UICorner", copyBtn).CornerRadius = UDim.new(0, 8)
        local linkBox = Instance.new("TextBox");
        linkBox.BackgroundColor3 = Color3.fromRGB(30, 34, 90);
        linkBox.BorderSizePixel = 0;
        linkBox.Position = UDim2.new(0, 10, 0, 110);
        linkBox.Size = UDim2.new(1, -20, 0, 28);
        linkBox.Font = Enum.Font.Gotham;
        linkBox.Text = AboutPanel.discord;
        linkBox.ClearTextOnFocus = false;
        linkBox.TextColor3 = Color3.fromRGB(200, 215, 255);
        linkBox.TextSize = 13;
        linkBox.Parent = dCard
        Instance.new("UICorner", linkBox).CornerRadius = UDim.new(0, 8)
        linkBox.FocusLost:Connect(
            function()
                linkBox.Text = AboutPanel.discord
            end
        )
        copyBtn.MouseButton1Click:Connect(
            function()
                copyBtn.Text = (type(setclipboard) == "function" and pcall(
                    setclipboard, AboutPanel.discord
                )) and "تم النسخ" or "انسخ الرابط من تحت"
                task.delay(
                    2,
                    function()
                        copyBtn.Text = "نسخ رابط السيرفر"
                    end
                )
            end
        )
        AboutPanel.ui.icon, AboutPanel.ui.iconLetter, AboutPanel.ui.serverName, AboutPanel.ui.status =
            dIcon, dLetter, sName, sStatus
        addSectionHeader("الحقوق")
        addCard(table.concat(AboutPanel.rights, "\n\n"), AboutPanel.gold, false)
        addSectionHeader("القوانين")
        for _, rule in ipairs(AboutPanel.rules) do
            addCard(rule, Color3.fromRGB(255, 107, 107), false)
        end
        addCard(AboutPanel.thanks, Color3.fromRGB(120, 220, 140), true)
        addSectionHeader("آخر التحديثات")
        for _, upd in ipairs(AboutPanel.updates) do
            addCard(upd, Color3.fromRGB(130, 170, 255), false)
        end
        local banner = Instance.new("Frame");
        banner.BackgroundColor3 = Color3.fromRGB(30, 30, 40);
        banner.BorderSizePixel = 0;
        banner.ClipsDescendants = true;
        banner.Size = UDim2.new(1, -6, 0, 58);
        banner.LayoutOrder = nextOrder();
        banner.Parent = scroll
        Instance.new("UICorner", banner).CornerRadius = UDim.new(0, 12)
        local wordLbl = Instance.new("TextLabel");
        wordLbl.BackgroundTransparency = 1;
        wordLbl.Size = UDim2.new(1, 0, 1, 0);
        wordLbl.Font = Enum.Font.GothamBold;
        wordLbl.Text = "";
        wordLbl.TextSize = 24;
        wordLbl.TextTransparency = 1;
        wordLbl.Parent = banner
        AboutPanel.ui.word = wordLbl
        panel:GetPropertyChangedSignal("Visible"):Connect(
            function()
                if panel.Visible then
                    AboutPanel.refresh();
                    AboutPanel.animate()
                end
            end
        )
        AboutPanel.panel = panel
    end
    local aboutToggle = createTopBarButton(
        "AboutToggle", "ℹ️", -164, Color3.fromRGB(40, 90, 140)
    )
    aboutToggle.MouseButton1Click:Connect(
        function()
            if not AboutPanel.panel then
                AboutPanel.build()
            end
            AboutPanel.panel.Visible = not AboutPanel.panel.Visible
        end
    )
end
local function updateAdminButtonVisibility()
    local roleLevel = ROLE_LEVELS[SystemManager.roleOf(LocalPlayer.UserId)] or 0
    adminToggleButton.Visible = roleLevel >= ROLE_LEVELS.Admin
end
local displayNameCache = {}
local function getPlayerDisplayName(uid)
    uid = tonumber(uid)
    if not uid then
        return nil
    end
    local plr = Players:GetPlayerByUserId(uid)
    if plr then
        return plr.DisplayName
    end
    if displayNameCache[uid] then
        return displayNameCache[uid]
    end
    local ok, name = pcall(
        function()
            return Players:GetNameFromUserIdAsync(uid)
        end
    )
    if ok and type(name) == "string" and name ~= "" then
        displayNameCache[uid] = name
        return name
    end
    return nil
end
local function startPublicChatPolling()
    task.spawn(
        function()
            while chatScreenGui.Parent do
                task.wait(4)
                local res = sendHttpRequest(
                    {Url = FIREBASE_URL .. MESSAGES_PATH .. '.json?orderBy="Time"&limitToLast=15', Method = "GET"}
                )
                if res.Success then
                    local data = safeJsonDecode(res.Body)
                    if type(data) == "table" then
                        local batch = {}
                        for key, msg in pairs(data) do
                            if type(msg) == "table" then
                                local id = tostring(msg.MsgId or key)
                                if not processedMessageIds[id] then
                                    table.insert(batch, {id = id, data = msg})
                                end
                            end
                        end
                        table.sort(
                            batch,
                            function(a, b)
                                return (tonumber(a.data.Time) or 0) < (tonumber(b.data.Time) or 0)
                            end
                        )
                        for _, item in ipairs(batch) do
                            processedMessageIds[item.id] = true
                            local msg = item.data
                            local isExpired = MESSAGE_HISTORY_TTL > 0 and (os.time() - (tonumber(
                                msg.Time
                            ) or 0)) > MESSAGE_HISTORY_TTL
                            local senderId = tonumber(msg.UserId)
                            local senderName = senderId and getPlayerDisplayName(senderId)
                            if senderName and USE_SERVER_SCOPED_CHAT and not Players:GetPlayerByUserId(
                                senderId
                            ) then
                                senderName = nil
                            end
                            if senderName then
                                msg.Sender = senderName
                            end
                            if not isExpired and senderName and not (SystemManager.isMuted(senderId) or SystemManager.isBanned(
                                senderId
                            )) then
                                if type(msg.GameId) == "string" then
                                    handleGameInviteMessage(msg)
                                elseif type(msg.Sticker) == "string" then
                                    appendStickerMessage(
                                        msg.Sender or "Player", msg.Sticker, senderId
                                    )
                                else
                                    local body = tostring(msg.Message or "")
                                    if getUtf8Length(body) <= MAX_MESSAGE_LENGTH then
                                        appendChatMessage(
                                            msg.Sender or "Player", body, false, senderId,
                                            ChatFontStyles.get(msg.Style)
                                        )
                                        showOverheadChatBubble(msg.Sender or "Player", body)
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    )
    task.spawn(
        function()
            while chatScreenGui.Parent do
                task.wait(5)
                pollNewAnnouncements()
            end
        end
    )
end
messageInputBox.FocusLost:Connect(
    function(enterPressed)
        if enterPressed then
            handleChatInputSubmit()
        end
    end
)
sendMessageButton.MouseButton1Click:Connect(handleChatInputSubmit)
local stickerTween
setStickerPanelOpen = function(isOpen)
    if stickerTween then
        pcall(
            function()
                stickerTween:Cancel()
            end
        );
        stickerTween = nil
    end
    if isOpen then
        if not mainChatFrame.Visible then
            mainChatFrame.Visible = true
        end
        populateStickersGrid()
        local cam = workspace.CurrentCamera
        local viewHeight = cam and cam.ViewportSize.Y or 720
        local bottomY = mainChatFrame.AbsolutePosition.Y + mainChatFrame.AbsoluteSize.Y
        local openBelow = (viewHeight - bottomY) >= stickerPanel.Size.Y.Offset + 12
        local targetPos, startPos
        if openBelow then
            stickerPanel.AnchorPoint = Vector2.new(0, 0)
            targetPos, startPos = UDim2.new(0, 8, 1, 8), UDim2.new(0, 8, 1, 24)
        else
            stickerPanel.AnchorPoint = Vector2.new(0, 1)
            targetPos, startPos = UDim2.new(0, 8, 0, -8), UDim2.new(0, 8, 0, -24)
        end
        stickerPanel.Position = startPos
        stickerPanel.Visible = true
        stickerTween = TweenService:Create(
            stickerPanel, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            {Position = targetPos}
        )
        stickerTween:Play()
    else
        local endPos = stickerPanel.AnchorPoint.Y == 0 and UDim2.new(0, 8, 1, 24) or UDim2.new(
            0, 8, 0, -24
        )
        stickerTween = TweenService:Create(
            stickerPanel, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
            {Position = endPos}
        )
        stickerTween:Play()
        local activeTween = stickerTween
        activeTween.Completed:Connect(
            function()
                if stickerTween == activeTween then
                    stickerPanel.Visible = false;
                    stickerTween = nil
                end
            end
        )
    end
end
stickerToggleButton.MouseButton1Click:Connect(
    function()
        setStickerPanelOpen(not stickerPanel.Visible)
    end
)
chatRestoreButton.MouseButton1Click:Connect(function()
    mainChatFrame.Visible = true
    chatRestoreButton.Visible = false
    clearUnreadBadge()
end)
chatToggleButton.MouseButton1Click:Connect(
    function()
        mainChatFrame.Visible = not mainChatFrame.Visible
        chatRestoreButton.Visible = not mainChatFrame.Visible
        if not mainChatFrame.Visible and stickerPanel.Visible then
            setStickerPanelOpen(false)
        end
        if mainChatFrame.Visible then
            clearUnreadBadge()
        end
    end
)
onlineToggleButton.MouseButton1Click:Connect(
    function()
        onlinePlayersPanel.Visible = not onlinePlayersPanel.Visible
        adminPanel.Visible = false
        toolsMenuPanel.Visible = false
        if onlinePlayersPanel.Visible then
            local res = firebaseRequest("GET", ONLINE_PLAYERS_PATH)
            clearOnlinePlayersList()
            local data = res.Success and safeJsonDecode(res.Body) or nil
            if type(data) == "table" then
                local now = os.time()
                for _, info in pairs(data) do
                    if type(info) == "table" and now - (tonumber(info.LastSeen) or 0) <= ONLINE_TIMEOUT_SECONDS then
                        addOnlinePlayerRow(info)
                    end
                end
            end
        end
    end
)
adminToggleButton.MouseButton1Click:Connect(
    function()
        adminPanel.Visible = not adminPanel.Visible
        onlinePlayersPanel.Visible = false
        toolsMenuPanel.Visible = false
        if adminPanel.Visible then
            if SystemManager.refresh() then
                adminStatusLabel.Text = "رتبتك الحالية: " .. SystemManager.roleLabel(
                    SystemManager.roleOf(LocalPlayer.UserId)
                )
            else
                adminStatusLabel.Text = "تعذر قراءة الرتب من Firebase."
            end
        end
    end
)
executeAdminButton.MouseButton1Click:Connect(
    function()
        local cmd = selectedAdminCommand
        local targetStr = trimWhitespace(targetPlayerBox.Text)
        local valStr = trimWhitespace(adminValueBox.Text)
        if cmd.target and targetStr == "" then
            adminStatusLabel.Text = "اكتب اسم اللاعب أولاً.";
            return
        end
        if cmd.target and not findTargetPlayer(targetStr) then
            adminStatusLabel.Text = "جارٍ البحث عن اللاعب. انتظر ظهور صورته ثم نفّذ الأمر."
            updateTargetPlayerPreview()
            return
        end
        local commandLine
        if cmd.id == "mute" or cmd.id == "ban" then
            commandLine = string.format("/%s %s %s", cmd.id, targetStr, selectedDuration) .. (valStr ~= "" and (" " .. valStr) or "")
        elseif cmd.id == "unmute" or cmd.id == "unban" or cmd.id == "kill" or cmd.id == "bring" then
            commandLine = string.format("/%s %s", cmd.id, targetStr)
        elseif cmd.id == "kick" then
            commandLine = string.format("/kick %s", targetStr) .. (valStr ~= "" and (" " .. valStr) or "")
        elseif cmd.id == "rainbow" then
            commandLine = string.format("/rainbow %s", targetStr)
        elseif cmd.id == "name" or cmd.id == "color" or cmd.id == "say" then
            if valStr == "" then
                adminStatusLabel.Text = "اكتب القيمة المطلوبة أولاً.";
                return
            end
            commandLine = string.format("/%s %s %s", cmd.id, targetStr, valStr)
        elseif cmd.id == "ann" then
            if valStr == "" then
                adminStatusLabel.Text = "اكتب نص الإعلان أولاً.";
                return
            end
            commandLine = "/ann " .. valStr
        elseif cmd.id == "rolename" then
            if valStr == "" then
                adminStatusLabel.Text = "اكتب اسم الرتبة الجديد أو reset.";
                return
            end
            commandLine = string.format("/rolename %s %s", selectedRole, valStr)
        elseif cmd.id == "banlist" then
            commandLine = "/banlist"
        elseif cmd.id == "help" then
            commandLine = "/cmds"
        else
            adminStatusLabel.Text = "الأمر المحدد غير معروف.";
            return
        end
        adminStatusLabel.Text = "جارٍ تنفيذ الأمر..."
        if not processAdminCommand(commandLine) then
            adminStatusLabel.Text = "تعذر معالجة الأمر المحدد."
        end
    end
)
UserInputService.InputBegan:Connect(
    function(input, gameProcessed)
        if not gameProcessed and input.KeyCode == Enum.KeyCode.Slash then
            if not mainChatFrame.Visible then
                mainChatFrame.Visible = true
            end
            task.defer(
                function()
                    messageInputBox:CaptureFocus()
                end
            )
        end
    end
)
do
    local isDragging, dragStart, startPos = false, nil, nil
    dragHandle.InputBegan:Connect(
        function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                isDragging = true;
                dragStart = input.Position;
                startPos = mainChatFrame.Position
                input.Changed:Connect(
                    function()
                        if input.UserInputState == Enum.UserInputState.End then
                            isDragging = false
                        end
                    end
                )
            end
        end
    )
    UserInputService.InputChanged:Connect(
        function(input)
            if isDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                local delta = input.Position - dragStart
                mainChatFrame.Position = UDim2.new(
                    startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale,
                    startPos.Y.Offset + delta.Y
                )
            end
        end
    )
end
task.spawn(
    function()
        while chatScreenGui.Parent do
            local pulse = math.floor(((math.sin(os.clock() * 2.6) + 1) / 2) * 255)
            local pulseHex = string.format("#%02X%02X%02X", pulse, pulse, pulse)
            for lbl, updater in pairs(animatedTextUpdaters) do
                if lbl and lbl.Parent then
                    pcall(updater, pulseHex)
                else
                    animatedTextUpdaters[lbl] = nil
                end
            end
            task.wait(0.12)
        end
    end
)
local function fetchFirebaseJson(path, query)
    local url = FIREBASE_URL .. path .. ".json" .. (query and ("?" .. query) or "")
    local res = sendHttpRequest({Url = url, Method = "GET"})
    if not res.Success then
        return nil, false
    end
    if res.Body == "null" or res.Body == "" then
        return nil, true
    end
    local ok, data = pcall(HttpService.JSONDecode, HttpService, res.Body)
    return ok and data or nil, ok
end
if MESSAGE_HISTORY_TTL > 0 then
    task.spawn(
        function()
            task.wait(math.random(15, 45))
            local cycle = 0
            while chatScreenGui.Parent do
                local cutoff = os.time() - MESSAGE_HISTORY_TTL
                local oldMsgs, ok = fetchFirebaseJson(
                    MESSAGES_PATH, "orderBy=%22Time%22&endAt=" .. cutoff .. "&limitToFirst=100"
                )
                if ok and type(oldMsgs) == "table" then
                    local nulls = {}
                    for k in pairs(oldMsgs) do
                        table.insert(nulls, string.format('"%s":null', k))
                    end
                    if #nulls > 0 then
                        firebaseRequest(
                            "PATCH", MESSAGES_PATH, "{" .. table.concat(nulls, ",") .. "}"
                        )
                    end
                end
                cycle += 1
                if USE_SERVER_SCOPED_CHAT and cycle % 5 == 0 then
                    local onlineData, okOnline = fetchFirebaseJson(ONLINE_PLAYERS_PATH)
                    if okOnline then
                        local now, activeJobs = os.time(), {[SERVER_JOB_ID] = true}
                        if type(onlineData) == "table" then
                            for uid, info in pairs(onlineData) do
                                if type(info) == "table" then
                                    local age = now - (tonumber(info.LastSeen) or 0)
                                    if age <= ONLINE_TIMEOUT_SECONDS * 2 and info.JobId then
                                        activeJobs[info.JobId] = true
                                    elseif age > 3600 then
                                        firebaseRequest("DELETE", ONLINE_PLAYERS_PATH .. "/" .. uid)
                                    end
                                end
                            end
                        end
                        local servers, okSrv = fetchFirebaseJson(SERVERS_PATH, "shallow=true")
                        if okSrv and type(servers) == "table" then
                            local delCount = 0
                            for jobId in pairs(servers) do
                                if not activeJobs[jobId] and delCount < 20 then
                                    delCount += 1;
                                    firebaseRequest("DELETE", SERVERS_PATH .. "/" .. jobId)
                                end
                            end
                        end
                    end
                end
                task.wait(CLEANUP_INTERVAL + math.random(0, 20))
            end
        end
    )
    task.spawn(
        function()
            while chatScreenGui.Parent do
                task.wait(10)
                local now = os.time()
                for _, child in ipairs(publicMessagesScroll:GetChildren()) do
                    local t = child:GetAttribute("t")
                    if t and now - t > MESSAGE_HISTORY_TTL then
                        child:Destroy()
                    end
                end
            end
        end
    )
end
local function startPrivateMessagesPolling()
    local myPrivatePath = "Private/" .. tostring(LocalPlayer.UserId)
    local ttl = MESSAGE_HISTORY_TTL > 0 and MESSAGE_HISTORY_TTL or 600
    task.spawn(
        function()
            while chatScreenGui.Parent do
                task.wait(3)
                local res = sendHttpRequest(
                    {Url = FIREBASE_URL .. myPrivatePath .. '.json?orderBy="Time"&limitToLast=20', Method = "GET"}
                )
                local data = res.Success and safeJsonDecode(res.Body) or nil
                if type(data) == "table" then
                    local list = {}
                    for k, v in pairs(data) do
                        if type(v) == "table" then
                            local id = tostring(v.MsgId or k)
                            if not processedPrivateIds[id] then
                                table.insert(list, {id = id, data = v})
                            end
                        end
                    end
                    table.sort(
                        list,
                        function(a, b)
                            return (tonumber(a.data.Time) or 0) < (tonumber(b.data.Time) or 0)
                        end
                    )
                    for _, item in ipairs(list) do
                        processedPrivateIds[item.id] = true
                        local d = item.data
                        local fromId, toId, body =
                            tonumber(d.FromId), tonumber(d.ToId), tostring(d.Message or "")
                        local isFresh = (os.time() - (tonumber(d.Time) or 0)) <= ttl
                        local isOut = fromId == LocalPlayer.UserId
                        local otherId = isOut and toId or fromId
                        local otherName = isOut and tostring(d.To or "Player") or (fromId and getPlayerDisplayName(
                            fromId
                        ))
                        local blocked = (not isOut) and fromId and (SystemManager.isMuted(fromId) or SystemManager.isBanned(
                            fromId
                        ))
                        if isFresh and otherId and otherName and otherId ~= LocalPlayer.UserId and not blocked and getUtf8Length(
                            body
                        ) <= MAX_MESSAGE_LENGTH then
                            table.insert(
                                privateHistory,
                                {
                                    otherId = otherId, otherName = otherName, text = body,
                                    outgoing = isOut, time = tonumber(d.Time) or os.time(),
                                    id = item.id
                                }
                            )
                            table.sort(
                                privateHistory,
                                function(a, b)
                                    return (a.time or 0) < (b.time or 0)
                                end
                            )
                            if activePrivateChat and tostring(activePrivateChat.userId) == tostring(
                                otherId
                            ) then
                                appendPrivateMessageRow(otherName, body, isOut, otherId)
                            elseif not isOut then
                                showPrivateMessageInPublicChat(otherId, otherName, body)
                                notifyIncomingPrivateMessage(otherId, otherName, body)
                            end
                        end
                    end
                end
            end
        end
    )
end
local lastTypingPing = -math.huge
local function setTypingStatus(isTyping)
    firebaseRequest(
        "PATCH", ONLINE_PLAYERS_PATH .. "/" .. tostring(LocalPlayer.UserId),
        HttpService:JSONEncode({TypingAt = isTyping and os.time() or 0})
    )
end
messageInputBox:GetPropertyChangedSignal("Text"):Connect(
    function()
        local txt = messageInputBox.Text
        if txt == "" or txt:sub(1, 1) == "/" or SystemManager.isMuted(LocalPlayer.UserId) or SystemManager.isBanned(
            LocalPlayer.UserId
        ) or os.clock() - lastTypingPing < 2.5 then
            return
        end
        lastTypingPing = os.clock()
        task.spawn(setTypingStatus, true)
    end
)
messageInputBox.FocusLost:Connect(
    function()
        lastTypingPing = -math.huge;
        task.spawn(setTypingStatus, false)
    end
)
sendMessageButton.MouseButton1Click:Connect(
    function()
        lastTypingPing = -math.huge;
        task.spawn(setTypingStatus, false)
    end
)
local function startTypingIndicatorPolling()
    task.spawn(
        function()
            while chatScreenGui.Parent do
                task.wait(2)
                local data, ok = fetchFirebaseJson(ONLINE_PLAYERS_PATH)
                if ok then
                    local typers, now = {}, os.time()
                    if type(data) == "table" then
                        for uid, info in pairs(data) do
                            if tostring(uid) ~= tostring(LocalPlayer.UserId) and type(info) == "table" then
                                local isSameSrv = (not USE_SERVER_SCOPED_CHAT) or info.JobId == SERVER_JOB_ID
                                if isSameSrv and not (SystemManager.isMuted(uid) or SystemManager.isBanned(
                                    uid
                                )) and (now - (tonumber(info.TypingAt) or 0)) <= 4 then
                                    table.insert(
                                        typers,
                                        tostring(
                                            SystemManager.nicks[tostring(uid)] or info.DisplayName or info.Username or "Player"
                                        )
                                    )
                                end
                            end
                        end
                    end
                    if #typers == 0 then
                        typingIndicatorLabel.Text = ""
                    elseif #typers == 1 then
                        typingIndicatorLabel.Text = typers[1] .. " يكتب..."
                    elseif #typers == 2 then
                        typingIndicatorLabel.Text = typers[1] .. " و " .. typers[2] .. " يكتبان..."
                    else
                        typingIndicatorLabel.Text = "عدة لاعبين يكتبون..."
                    end
                end
            end
        end
    )
end
local function startIncomingCommandsListener()
    local executedCmdIds = {}
    local activeDanceTrack = nil
    local function handleIncomingCommand(cmd)
        local byId = tonumber(cmd.By)
        if not byId or byId == LocalPlayer.UserId then
            return
        end
        SystemManager.refresh()
        local byRole = SystemManager.roleOf(byId)
        if (ROLE_LEVELS[byRole] or 0) < ROLE_LEVELS.Owner or not canActOnTarget(
            byRole, SystemManager.roleOf(LocalPlayer.UserId)
        ) then
            return
        end
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local byName = tostring(cmd.ByName or "Admin")
        if cmd.Action == "kick" then
            local reason = tostring(cmd.Reason or "")
            task.defer(
                function()
                    LocalPlayer:Kick(
                        "تم طردك من السيرفر بواسطة " .. byName .. (reason ~= "" and ("\nالسبب: " .. reason) or "")
                    )
                end
            )
        elseif cmd.Action == "dance" then
            if activeDanceTrack then
                pcall(
                    function()
                        activeDanceTrack:Stop()
                    end
                );
                activeDanceTrack = nil
            end
            if cmd.Off == true then
                appendChatMessage(
                    "GeorgeBot", "تم إيقاف الرقص بواسطة " .. byName, true
                );
                return
            end
            if hum then
                local animator = hum:FindFirstChildOfClass("Animator") or Instance.new(
                    "Animator", hum
                )
                local anim = Instance.new("Animation");
                anim.AnimationId = "rbxassetid://128156281604243"
                local ok, track = pcall(
                    function()
                        return animator:LoadAnimation(anim)
                    end
                )
                if ok and track then
                    track.Looped = true;
                    track.Priority = Enum.AnimationPriority.Action;
                    track:Play();
                    activeDanceTrack = track;
                    appendChatMessage("GeorgeBot", byName .. " خلاك ترقص", true)
                end
            end
        elseif cmd.Action == "kill" then
            pcall(
                function()
                    if hum then
                        hum.Health = 0;
                        hum:ChangeState(Enum.HumanoidStateType.Dead)
                    end;
                    if char then
                        char:BreakJoints()
                    end
                end
            )
            appendChatMessage("GeorgeBot", "تم قتلك بواسطة " .. byName, true)
        elseif cmd.Action == "bring" and cmd.JobId == SERVER_JOB_ID then
            local x, y, z = tonumber(cmd.X), tonumber(cmd.Y), tonumber(cmd.Z)
            if x and y and z then
                local dest = CFrame.new(x, y, z)
                appendChatMessage("GeorgeBot", "تم سحبك بواسطة " .. byName, true)
                task.spawn(
                    function()
                        for _ = 1, 10 do
                            local c = LocalPlayer.Character;
                            local h = c and c:FindFirstChildOfClass("Humanoid");
                            local hrp = c and c:FindFirstChild("HumanoidRootPart")
                            if hrp then
                                pcall(
                                    function()
                                        if h then
                                            h.Sit = false
                                        end;
                                        hrp.AssemblyLinearVelocity = Vector3.zero;
                                        c:PivotTo(dest);
                                        hrp.CFrame = dest
                                    end
                                )
                            end
                            task.wait(0.05)
                        end
                    end
                )
            end
        end
    end
    task.spawn(
        function()
            local myCmdPath = SYSTEM_PATH .. "/Commands/" .. tostring(LocalPlayer.UserId)
            while chatScreenGui.Parent do
                task.wait(2)
                local cmd, ok = fetchFirebaseJson(myCmdPath)
                if ok and type(cmd) == "table" and cmd.Id and not executedCmdIds[cmd.Id] then
                    executedCmdIds[cmd.Id] = true
                    if os.time() - (tonumber(cmd.Time) or 0) <= 20 then
                        pcall(handleIncomingCommand, cmd)
                    end
                end
            end
        end
    )
end
SystemManager.refresh()
if SystemManager.isBanned(LocalPlayer.UserId) then
    showSystemNotification("George chat", "حسابك محظور من الشات.")
    chatScreenGui:Destroy()
    return
end
updateAdminButtonVisibility()
updateOnlinePresence()
task.spawn(
    function()
        while chatScreenGui.Parent do
            task.wait(30);
            updateOnlinePresence()
        end
    end
)
LocalPlayer.AncestryChanged:Connect(
    function()
        if not LocalPlayer:IsDescendantOf(game) then
            removeOnlinePresence()
        end
    end
)
task.spawn(
    function()
        while chatScreenGui.Parent do
            task.wait(20)
            SystemManager.refresh()
            updateAdminButtonVisibility()
            if SystemManager.isBanned(LocalPlayer.UserId) then
                showSystemNotification("George chat", "تم حظرك من الشات.")
                chatScreenGui:Destroy()
                break
            end
        end
    end
)
preloadExistingAnnouncements()
startPublicChatPolling()
startPrivateMessagesPolling()
startTypingIndicatorPolling()
startIncomingCommandsListener()
appendChatMessage("GeorgeBot", SCRIPT_VERSION .. " اكتب /help للأوامر.", true)
do
    local joinMsgId = HttpService:GenerateGUID(false)
    local myName = tostring(LocalPlayer.DisplayName or LocalPlayer.Name)
    processedMessageIds[joinMsgId] = true
    appendChatMessage("GeorgeBot", myName .. " دخل الشات.", true)
    task.spawn(
        function()
            if chatScreenGui and chatScreenGui.Parent then
                publishMessageToFirebase("GeorgeBot", "دخل الشات.", joinMsgId)
            end
        end
    )
end
showSystemNotification("GeorgeBot", "تم تشغيل الشات بنجاح.")
