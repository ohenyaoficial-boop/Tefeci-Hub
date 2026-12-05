--[[
    TEFECI HUB | ADOPT ME (PlaceId: 920587237)
    Version: v5.2 (Pure WindUI + Notifications + Rate Metrics | No "A-Z" Labels | Events Removed)
]]

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser = game:GetService("VirtualUser")
local TeleportService = game:GetService("TeleportService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer

local HUB_VERSION = "v5.2"

-- // 1. STATE & CONFIG DEFINITIONS (NO EVENTS) //
local State = {
    AutoPetFarm = false,
    AutoBabyFarm = false,
    AutoPaycheck = false,
    AutoIdleAge = false,
    AutoNeon = false,
    AutoHatch = false,
    SelectedEgg = "cracked_egg",
    AutoClaimRewards = false,
    AutoDailies = false,
    DisableRender = false,
    AntiAFK = true,
    AutoTradeAccept = false,
    AutoSaveConfig = true,
    AutoExecute = false,
    WalkSpeed = 16,
    JumpPower = 50,
    Language = "TR"
}

local ConfigFolder = "TefeciHub_AdoptMe"
local ConfigFile = ConfigFolder .. "/config_v5.json"
local AutoExecFlagFile = ConfigFolder .. "/autoexec_enabled.txt"
local ScriptSourceCache = nil

pcall(function()
    if type(script) == "table" and script.Source then
        ScriptSourceCache = script.Source
    end
end)

local function EnsureConfigFolder()
    pcall(function()
        if type(makefolder) == "function" then
            if type(isfolder) == "function" then
                if not isfolder(ConfigFolder) then
                    makefolder(ConfigFolder)
                end
            else
                makefolder(ConfigFolder)
            end
        end
    end)
end

local function SaveConfigToDisk()
    EnsureConfigFolder()
    if type(writefile) ~= "function" then return false end
    local ok, encoded = pcall(function()
        return HttpService:JSONEncode(State)
    end)
    if not ok or not encoded then return false end
    local wrote = pcall(function()
        writefile(ConfigFile, encoded)
    end)
    return wrote
end

local function LoadConfigFromDisk()
    if type(readfile) ~= "function" then return false end
    local exists = false
    if type(isfile) == "function" then
        local okEx, resEx = pcall(isfile, ConfigFile)
        exists = okEx and resEx
    else
        exists = true
    end
    if not exists then return false end
    local okRead, raw = pcall(readfile, ConfigFile)
    if not okRead or type(raw) ~= "string" or #raw == 0 then return false end
    local okDec, decoded = pcall(function()
        return HttpService:JSONDecode(raw)
    end)
    if not okDec or type(decoded) ~= "table" then return false end
    for k, v in pairs(decoded) do
        if State[k] ~= nil and type(v) == type(State[k]) then
            State[k] = v
        end
    end
    return true
end

local function NotifyAutoSave()
    if State.AutoSaveConfig then
        SaveConfigToDisk()
    end
end

-- // 2. AUTO EXECUTE & DISABLE AUTO EXEC ENGINE //
local QueueScheduled = false

local function QueueScriptForNextSession()
    if not State.AutoExecute or QueueScheduled then return end
    local queueFn = (type(queue_on_teleport) == "function" and queue_on_teleport)
        or (type(queueonteleport) == "function" and queueonteleport)
        or (syn and type(syn.queue_on_teleport) == "function" and syn.queue_on_teleport)
    if not queueFn then return end

    local payload = ScriptSourceCache
    if (not payload or #payload == 0) and type(readfile) == "function" and type(isfile) == "function" then
        local okF, hasFile = pcall(isfile, ConfigFolder .. "/loader_script.lua")
        if okF and hasFile then
            local okR, content = pcall(readfile, ConfigFolder .. "/loader_script.lua")
            if okR and type(content) == "string" and #content > 0 then
                payload = content
            end
        end
    end

    if payload and #payload > 0 then
        QueueScheduled = true
        pcall(function()
            queueFn(payload)
        end)
    end
end

local function SetAutoExecuteEnabled(enabled)
    State.AutoExecute = enabled and true or false
    EnsureConfigFolder()
    if type(writefile) == "function" then
        pcall(function()
            writefile(AutoExecFlagFile, State.AutoExecute and "1" or "0")
        end)
    end
    if State.AutoExecute then
        QueueScheduled = false
        QueueScriptForNextSession()
    else
        QueueScheduled = false
        pcall(function()
            if type(clear_teleport_queue) == "function" then
                clear_teleport_queue()
            elseif type(clearteleportqueue) == "function" then
                clearteleportqueue()
            end
        end)
    end
    NotifyAutoSave()
end

local function DisableAutoExecNow()
    State.AutoExecute = false
    QueueScheduled = false
    EnsureConfigFolder()
    if type(writefile) == "function" then
        pcall(function()
            writefile(AutoExecFlagFile, "0")
        end)
    end
    pcall(function()
        if type(clear_teleport_queue) == "function" then
            clear_teleport_queue()
        elseif type(clearteleportqueue) == "function" then
            clearteleportqueue()
        end
    end)
    pcall(function()
        if type(delfile) == "function" and type(isfile) == "function" then
            local autoFile = ConfigFolder .. "/autoexec.lua"
            if isfile(autoFile) then
                delfile(autoFile)
            end
        end
    end)
    NotifyAutoSave()
end

LocalPlayer.OnTeleport:Connect(function()
    if State.AutoExecute then
        QueueScriptForNextSession()
    end
end)

-- // 3. DISABLE RENDER ENGINE //
local function ApplyRenderState(disabled)
    State.DisableRender = disabled and true or false
    pcall(function()
        RunService:Set3dRenderingEnabled(not State.DisableRender)
    end)
    pcall(function()
        if type(setfpscap) == "function" then
            setfpscap(State.DisableRender and 15 or 120)
        end
    end)
    NotifyAutoSave()
end

LoadConfigFromDisk()
if State.DisableRender then
    pcall(function() RunService:Set3dRenderingEnabled(false) end)
end

-- // 4. ADOPT ME INTERNAL ROUTER & CLIENTDATA HOOKS //
local RouterClient, ClientData, InteriorsM
pcall(function()
    local Fsys = require(ReplicatedStorage:WaitForChild("Fsys"))
    RouterClient = Fsys.load("RouterClient")
    ClientData = Fsys.load("ClientData")
    InteriorsM = Fsys.load("InteriorsM")
end)

local RemoteCache = {}
local function GetRemote(path)
    if RemoteCache[path] then return RemoteCache[path] end
    if RouterClient then
        local ok, rem = pcall(function() return RouterClient.get(path) end)
        if ok and rem then RemoteCache[path] = rem; return rem end
    end
    local api = ReplicatedStorage:FindFirstChild("API")
    if api and api:FindFirstChild(path) then
        RemoteCache[path] = api[path]
        return api[path]
    end
    return nil
end

local function SafeFire(path, ...)
    local rem = GetRemote(path)
    if rem and rem:IsA("RemoteEvent") then
        local args = {...}
        pcall(function() rem:FireServer(table.unpack(args)) end)
    end
end

local function SafeInvoke(path, ...)
    local rem = GetRemote(path)
    if rem and rem:IsA("RemoteFunction") then
        local args = {...}
        local ok, res = pcall(function() return rem:InvokeServer(table.unpack(args)) end)
        if ok then return res end
    end
    return nil
end

local function GetClientValue(key)
    if not ClientData then return nil end
    local ok, val = pcall(function() return ClientData.get(key) end)
    return ok and val or nil
end

-- // 5. SESSION TELEMETRY & LIVE METRICS //
local function GetCurrentMoney()
    local m = GetClientValue("money")
    if type(m) == "number" then return m end
    local ls = LocalPlayer:FindFirstChild("leaderstats")
    if ls then
        for _, v in ipairs(ls:GetChildren()) do
            local n = string.lower(v.Name)
            if (string.find(n, "buck") or string.find(n, "money") or string.find(n, "cash")) and type(v.Value) == "number" then
                return v.Value
            end
        end
    end
    return 0
end

local SessionStartTime = os.clock()
local StartMoney = GetCurrentMoney()
local TasksCompletedCount = 0

local function FormatDuration(sec)
    sec = math.max(0, math.floor(sec))
    return string.format("%02d:%02d:%02d", math.floor(sec / 3600), math.floor((sec % 3600) / 60), sec % 60)
end

local function FormatNumber(n)
    local s = tostring(math.floor(tonumber(n) or 0))
    while true do
        local k
        s, k = string.gsub(s, "^(-?%d+)(%d%d%d)", "%1,%2")
        if k == 0 then break end
    end
    return s
end

-- // 6. 20 LANGUAGES LOCALIZATION SYSTEM (NO "A-Z") //
local CurrentLang = State.Language or "TR"
local UI_Binders = {}

local Languages = {
    {Code = "TR", Label = "TR - Turkce"},
    {Code = "EN", Label = "EN - English"},
    {Code = "ES", Label = "ES - Espanol"},
    {Code = "PT", Label = "PT - Portugues"},
    {Code = "RU", Label = "RU - Russkiy"},
    {Code = "DE", Label = "DE - Deutsch"},
    {Code = "FR", Label = "FR - Francais"},
    {Code = "IT", Label = "IT - Italiano"},
    {Code = "AR", Label = "AR - العربية"},
    {Code = "ZH", Label = "ZH - 中文"},
    {Code = "JA", Label = "JA - 日本語"},
    {Code = "KO", Label = "KO - 한국어"},
    {Code = "HI", Label = "HI - Hindi"},
    {Code = "ID", Label = "ID - Indonesia"},
    {Code = "VI", Label = "VI - Tieng Viet"},
    {Code = "TH", Label = "TH - ไทย"},
    {Code = "PL", Label = "PL - Polski"},
    {Code = "NL", Label = "NL - Nederlands"},
    {Code = "UK", Label = "UK - Українська"},
    {Code = "FIL", Label = "FIL - Filipino"}
}

local Translations = {
    EN = {
        HubTitle = "TEFECI HUB | ADOPT ME " .. HUB_VERSION,
        TabSession = "Session",
        TabFarm = "Smart Farm",
        TabPets = "Pets & Eggs",
        TabTeleports = "Teleports",
        TabPlayer = "Player",
        TabSystem = "System & Exec",
        TabHistory = "Version & Logs",
        TabSettings = "Language",
        SecSession = "Live Session Earnings & Rates",
        StatBucksEarned = "Bucks Earned (Session)",
        StatTotalBucks = "Total Bucks (Current)",
        StatSessionTime = "Session Time",
        StatTasksDone = "Tasks Completed",
        StatBucksRate = "Earnings Rate",
        BtnResetSession = "Reset Session Counters",
        SecAilments = "Smart Full Ailments & Aging Farm",
        SecMoney = "Bucks, Paycheck & Dailies",
        AutoPetFarm = "Smart Pet Ailments Farm (Full)",
        AutoBabyFarm = "Smart Baby Mode + Dual Farm",
        AutoPaycheck = "Auto Collect Paycheck & Cash",
        AutoClaimRewards = "Auto Star Rewards & Login",
        AutoDailies = "Auto Dailies & Achievements",
        AutoIdleAge = "Smart Pet Pen / Idle Progression",
        AutoNeon = "Auto Neon Fusion (4x Full Grown)",
        EggSelect = "Egg Kind",
        AutoHatch = "Auto Buy & Hatch Eggs",
        BtnEquipPet = "Equip Available Pet",
        SecLocations = "Fast Interior & Map Teleports",
        LocSelect = "Destination",
        BtnTeleport = "Teleport Now",
        BtnHome = "Teleport To My House",
        SecMisc = "Anti-AFK, Speed & Server Tools",
        AntiAFK = "Anti-AFK (24/7 Protection)",
        WalkSpeed = "WalkSpeed",
        JumpPower = "JumpPower",
        AutoTradeAccept = "Auto Accept Trade",
        BtnTradeServer = "Best Trading Server",
        BtnRejoin = "Rejoin Server",
        SecRender = "Performance & 3D Render",
        DisableRender = "Disable 3D Render (Low GPU/RAM)",
        SecConfig = "Config & Auto Execute Manager",
        BtnSaveConfig = "Save Config Now",
        BtnLoadConfig = "Load Config Now",
        AutoSaveConfig = "Auto Save Config",
        AutoExecute = "Auto Execute (On Teleport)",
        BtnDisableAutoExec = "Disable Auto Exec (Clear Queue)",
        SecVersionHistory = "Version History (v1.0 - v5.2)",
        SecUpdateLogs = "Update Logs (" .. HUB_VERSION .. ")",
        SecLang = "Language Selection (20 Languages)"
    },
    TR = {
        HubTitle = "TEFECI HUB | ADOPT ME " .. HUB_VERSION,
        TabSession = "Session",
        TabFarm = "Smart Farm",
        TabPets = "Pet & Yumurta",
        TabTeleports = "Isinlanma",
        TabPlayer = "Oyuncu",
        TabSystem = "Sistem & Exec",
        TabHistory = "Surum & Logs",
        TabSettings = "Dil",
        SecSession = "Canli Session Kazancti & Hizlar",
        StatBucksEarned = "Kazanilan Bucks (Session)",
        StatTotalBucks = "Toplam Bucks (Guncel)",
        StatSessionTime = "Session Suresi",
        StatTasksDone = "Tamamlanan Gorev",
        StatBucksRate = "Kazanc Hizi",
        BtnResetSession = "Session Sayaclarini Sifirla",
        SecAilments = "Akilli Tam Gorev & Yaslandirma Farmi",
        SecMoney = "Bucks, Maas & Gunluk Gorevler",
        AutoPetFarm = "Smart Pet Gorev Farmi (Tam)",
        AutoBabyFarm = "Smart Bebek Modu + Ciftli Farm",
        AutoPaycheck = "Oto Maas & Para Toplama",
        AutoClaimRewards = "Oto Yildiz Odulleri & Giris",
        AutoDailies = "Oto Gunluk Gorevler & Basarimlar",
        AutoIdleAge = "Smart Pet Pen / AFK Yaslandirma",
        AutoNeon = "Oto Neon Birlestirme (4x Full Grown)",
        EggSelect = "Yumurta Turu",
        AutoHatch = "Oto Yumurta Al & Catlat",
        BtnEquipPet = "Uygun Peti Kusandir",
        SecLocations = "Hizli Mekan & Harita Isinlanma",
        LocSelect = "Hedef Mekan",
        BtnTeleport = "Simdi Isinlan",
        BtnHome = "Evime Isinlan",
        SecMisc = "Anti-AFK, Hiz & Sunucu Araclari",
        AntiAFK = "Anti-AFK (7/24 Kesintisiz)",
        WalkSpeed = "Yurume Hizi",
        JumpPower = "Ziplama Gucu",
        AutoTradeAccept = "Oto Takas Onayla",
        BtnTradeServer = "En Iyi Takas Sunucusu",
        BtnRejoin = "Sunucuya Tekrar Gir",
        SecRender = "Performans & 3D Render",
        DisableRender = "3D Render Kapat (Dusuk GPU/RAM)",
        SecConfig = "Config & Auto Execute Yonetimi",
        BtnSaveConfig = "Config Kaydet",
        BtnLoadConfig = "Config Yukle",
        AutoSaveConfig = "Oto Config Kaydet",
        AutoExecute = "Auto Execute (Isinlanmada Calistir)",
        BtnDisableAutoExec = "Auto Exec Kapat (Kuyrugu Sil)",
        SecVersionHistory = "Surum Gecmisi (v1.0 - v5.2)",
        SecUpdateLogs = "Guncelleme Kayitlari (" .. HUB_VERSION .. ")",
        SecLang = "Dil Secimi (20 Dil Destegi)"
    }
}

local ExtraLangs = {
    ES = {TabSession="Sesion", TabFarm="Smart Farm", TabPets="Mascotas", TabTeleports="Teletransporte", TabPlayer="Jugador", TabSystem="Sistema & Exec", TabHistory="Versiones & Logs", TabSettings="Idioma", StatBucksEarned="Bucks Ganados", StatTotalBucks="Bucks Totales", StatSessionTime="Tiempo", StatTasksDone="Tareas", BtnResetSession="Reiniciar Sesion", AutoPetFarm="Smart Farm Mascotas", AutoBabyFarm="Smart Bebe + Doble Farm", AutoPaycheck="Cobrar Salario Auto", BtnTeleport="Teletransportar", AntiAFK="Anti-AFK 24/7", DisableRender="Desactivar Render 3D", BtnSaveConfig="Guardar Config", BtnLoadConfig="Cargar Config", AutoSaveConfig="Auto Guardar Config", AutoExecute="Auto Execute", BtnDisableAutoExec="Desactivar Auto Exec"},
    PT = {TabSession="Sessao", TabFarm="Smart Farm", TabPets="Pets e Ovos", TabTeleports="Teleporte", TabPlayer="Jogador", TabSystem="Sistema & Exec", TabHistory="Versoes & Logs", TabSettings="Idioma", StatBucksEarned="Bucks Ganhos", StatTotalBucks="Total de Bucks", StatSessionTime="Tempo", StatTasksDone="Tarefas", BtnResetSession="Resetar Sessao", AutoPetFarm="Smart Farm Pets", AutoBabyFarm="Smart Bebe + Farm Duplo", AutoPaycheck="Coletar Salario Auto", BtnTeleport="Teleportar", AntiAFK="Anti-AFK 24/7", DisableRender="Desativar Render 3D", BtnSaveConfig="Salvar Config", BtnLoadConfig="Carregar Config", AutoSaveConfig="Auto Salvar Config", AutoExecute="Auto Execute", BtnDisableAutoExec="Desativar Auto Exec"},
    RU = {TabSession="Сессия", TabFarm="Smart Фарм", TabPets="Питомцы", TabTeleports="Телепорт", TabPlayer="Игрок", TabSystem="Система & Exec", TabHistory="Версии & Логи", TabSettings="Язык", StatBucksEarned="Заработано Баксов", StatTotalBucks="Всего Баксов", StatSessionTime="Время", StatTasksDone="Задания", BtnResetSession="Сбросить Сессию", AutoPetFarm="Smart Фарм Питомцев", AutoBabyFarm="Smart Малыш + 2x Фарм", AutoPaycheck="Авто Сбор Зарплаты", BtnTeleport="Телепорт", AntiAFK="Анти-АФК 24/7", DisableRender="Отключить 3D Рендер", BtnSaveConfig="Сохранить Конфиг", BtnLoadConfig="Загрузить Конфиг", AutoSaveConfig="Авто Сохранение", AutoExecute="Auto Execute", BtnDisableAutoExec="Отключить Auto Exec"},
    DE = {TabSession="Session", TabFarm="Smart Farm", TabPets="Haustiere", TabTeleports="Teleports", TabPlayer="Spieler", TabSystem="System & Exec", TabHistory="Versionen & Logs", TabSettings="Sprache", StatBucksEarned="Verdiente Bucks", StatTotalBucks="Gesamt Bucks", StatSessionTime="Zeit", StatTasksDone="Aufgaben", BtnResetSession="Zurucksetzen", AutoPetFarm="Smart Pet Aufgaben", AutoBabyFarm="Smart Baby + Doppel Farm", AutoPaycheck="Auto Gehalt", BtnTeleport="Teleportieren", AntiAFK="Anti-AFK", DisableRender="3D Render Deaktivieren", BtnSaveConfig="Config Speichern", BtnLoadConfig="Config Laden", AutoSaveConfig="Auto Speichern", AutoExecute="Auto Execute", BtnDisableAutoExec="Auto Exec Deaktivieren"},
    FR = {TabSession="Session", TabFarm="Smart Farm", TabPets="Animaux", TabTeleports="Teleportation", TabPlayer="Joueur", TabSystem="Systeme & Exec", TabHistory="Versions & Logs", TabSettings="Langue", StatBucksEarned="Bucks Gagnes", StatTotalBucks="Total Bucks", StatSessionTime="Duree", StatTasksDone="Taches", BtnResetSession="Reinitialiser", AutoPetFarm="Smart Farm Animaux", AutoBabyFarm="Smart Bebe + Double Farm", AutoPaycheck="Salaire Auto", BtnTeleport="Teleporter", AntiAFK="Anti-AFK", DisableRender="Desactiver Rendu 3D", BtnSaveConfig="Sauver Config", BtnLoadConfig="Charger Config", AutoSaveConfig="Auto Sauvegarde", AutoExecute="Auto Execute", BtnDisableAutoExec="Desactiver Auto Exec"},
    IT = {TabSession="Sessione", TabFarm="Smart Farm", TabPets="Animali", TabTeleports="Teletrasporto", TabPlayer="Giocatore", TabSystem="Sistema & Exec", TabHistory="Versioni & Log", TabSettings="Lingua", StatBucksEarned="Bucks Guadagnati", StatTotalBucks="Bucks Totali", StatSessionTime="Tempo", StatTasksDone="Attivita", BtnResetSession="Azzera", AutoPetFarm="Smart Farm Animali", AutoBabyFarm="Smart Bebe + Doppio Farm", AutoPaycheck="Stipendio Auto", BtnTeleport="Teletrasporta", AntiAFK="Anti-AFK", DisableRender="Disattiva Render 3D", BtnSaveConfig="Salva Config", BtnLoadConfig="Carica Config", AutoSaveConfig="Auto Salvataggio", AutoExecute="Auto Execute", BtnDisableAutoExec="Disattiva Auto Exec"},
    AR = {TabSession="الجلسة", TabFarm="تجميع ذكي", TabPets="الحيوانات", TabTeleports="انتقال", TabPlayer="اللاعب", TabSystem="النظام & Exec", TabHistory="الإصدارات & السجل", TabSettings="اللغة", StatBucksEarned="باكس مكتسبة", StatTotalBucks="إجمالي الباكس", StatSessionTime="المدة", StatTasksDone="المهام", BtnResetSession="إعادة ضبط", AutoPetFarm="مهام الحيوانات الذكية", AutoBabyFarm="وضع الطفل + تجميع مضاعف", AutoPaycheck="استلام الراتب", BtnTeleport="انتقال الآن", AntiAFK="حماية AFK", DisableRender="تعطيل الرندر 3D", BtnSaveConfig="حفظ الإعدادات", BtnLoadConfig="تحميل الإعدادات", AutoSaveConfig="حفظ تلقائي", AutoExecute="Auto Execute", BtnDisableAutoExec="تعطيل Auto Exec"},
    ZH = {TabSession="会话统计", TabFarm="智能农场", TabPets="宠物与蛋", TabTeleports="传送", TabPlayer="玩家设置", TabSystem="系统与执行", TabHistory="版本与日志", TabSettings="语言设置", StatBucksEarned="本次获得 Bucks", StatTotalBucks="当前总 Bucks", StatSessionTime="时长", StatTasksDone="已完成任务", BtnResetSession="重置统计", AutoPetFarm="智能宠物任务", AutoBabyFarm="智能婴儿 + 双倍农场", AutoPaycheck="自动领工资", BtnTeleport="立即传送", AntiAFK="防挂机", DisableRender="关闭 3D 渲染", BtnSaveConfig="保存配置", BtnLoadConfig="加载配置", AutoSaveConfig="自动保存配置", AutoExecute="自动执行", BtnDisableAutoExec="禁用自动执行"},
    JA = {TabSession="セッション", TabFarm="スマートファーム", TabPets="ペット・卵", TabTeleports="テレポート", TabPlayer="プレイヤー", TabSystem="システム & Exec", TabHistory="履歴 & ログ", TabSettings="言語設定", StatBucksEarned="獲得バックス", StatTotalBucks="合計バックス", StatSessionTime="時間", StatTasksDone="完了タスク", BtnResetSession="リセット", AutoPetFarm="スマートペットタスク", AutoBabyFarm="スマートベビー + ダブル", AutoPaycheck="給料自動回収", BtnTeleport="テレポート", AntiAFK="放置対策", DisableRender="3Dレンダー無効", BtnSaveConfig="設定保存", BtnLoadConfig="設定読込", AutoSaveConfig="自動保存", AutoExecute="Auto Execute", BtnDisableAutoExec="Auto Exec無効"},
    KO = {TabSession="세션 기록", TabFarm="스마트 팜", TabPets="펫 & 알", TabTeleports="텔레포트", TabPlayer="플레이어", TabSystem="시스템 & Exec", TabHistory="버전 & 로그", TabSettings="언어 설정", StatBucksEarned="획득 벅스", StatTotalBucks="총 벅스", StatSessionTime="시간", StatTasksDone="완료 작업", BtnResetSession="초기화", AutoPetFarm="스마트 펫 퀘스트", AutoBabyFarm="스마트 아기 + 더블 팜", AutoPaycheck="월급 자동 수령", BtnTeleport="이동", AntiAFK="잠수 방지", DisableRender="3D 렌더 끄기", BtnSaveConfig="설정 저장", BtnLoadConfig="설정 불러오기", AutoSaveConfig="자동 저장", AutoExecute="Auto Execute", BtnDisableAutoExec="Auto Exec 끄기"},
    HI = {TabSession="Session", TabFarm="Smart Farm", TabPets="Pets & Eggs", TabTeleports="Teleports", TabPlayer="Player", TabSystem="System & Exec", TabHistory="Version & Logs", TabSettings="Language", StatBucksEarned="Bucks Earned", StatTotalBucks="Total Bucks", StatSessionTime="Time", StatTasksDone="Tasks", BtnResetSession="Reset Session", AutoPetFarm="Smart Pet Farm", AutoBabyFarm="Smart Baby + Dual", AutoPaycheck="Auto Paycheck", BtnTeleport="Teleport Now", AntiAFK="Anti-AFK 24/7", DisableRender="Disable 3D Render", BtnSaveConfig="Save Config", BtnLoadConfig="Load Config", AutoSaveConfig="Auto Save Config", AutoExecute="Auto Execute", BtnDisableAutoExec="Disable Auto Exec"},
    ID = {TabSession="Sesi", TabFarm="Smart Farm", TabPets="Pet & Telur", TabTeleports="Teleportasi", TabPlayer="Pemain", TabSystem="Sistem & Exec", TabHistory="Versi & Log", TabSettings="Bahasa", StatBucksEarned="Bucks Didapat", StatTotalBucks="Total Bucks", StatSessionTime="Durasi", StatTasksDone="Tugas", BtnResetSession="Reset Sesi", AutoPetFarm="Smart Tugas Pet", AutoBabyFarm="Smart Bayi + Farm Ganda", AutoPaycheck="Ambil Gaji Auto", BtnTeleport="Teleport", AntiAFK="Anti-AFK", DisableRender="Matikan Render 3D", BtnSaveConfig="Simpan Config", BtnLoadConfig="Muat Config", AutoSaveConfig="Auto Simpan", AutoExecute="Auto Execute", BtnDisableAutoExec="Matikan Auto Exec"},
    VI = {TabSession="Phien Choi", TabFarm="Smart Farm", TabPets="Thu Cung", TabTeleports="Dich Chuyen", TabPlayer="Nguoi Choi", TabSystem="He Thong & Exec", TabHistory="Phien Ban & Log", TabSettings="Ngon Ngu", StatBucksEarned="Bucks Kiem Duoc", StatTotalBucks="Tong Bucks", StatSessionTime="Thoi Gian", StatTasksDone="Nhiem Vu", BtnResetSession="Dat Lai", AutoPetFarm="Smart Nhiem Vu Pet", AutoBabyFarm="Smart Em Be + Kep", AutoPaycheck="Tu Nhan Luong", BtnTeleport="Dich Chuyen", AntiAFK="Chong AFK", DisableRender="Tat Render 3D", BtnSaveConfig="Luu Config", BtnLoadConfig="Tai Config", AutoSaveConfig="Tu Luu Config", AutoExecute="Auto Execute", BtnDisableAutoExec="Tat Auto Exec"},
    TH = {TabSession="สถิติเซสชัน", TabFarm="สมาร์ทฟาร์ม", TabPets="สัตว์เลี้ยง", TabTeleports="วาร์ป", TabPlayer="ผู้เล่น", TabSystem="ระบบ & Exec", TabHistory="เวอร์ชัน & ล็อก", TabSettings="ภาษา", StatBucksEarned="บัคส์ที่ได้", StatTotalBucks="บัคส์ทั้งหมด", StatSessionTime="เวลา", StatTasksDone="ภารกิจ", BtnResetSession="รีเซ็ต", AutoPetFarm="สมาร์ทเควสสัตว์เลี้ยง", AutoBabyFarm="สมาร์ทเด็ก + คูณสอง", AutoPaycheck="รับเงินเดือน", BtnTeleport="วาร์ป", AntiAFK="กันหลุด AFK", DisableRender="ปิดเรนเดอร์ 3D", BtnSaveConfig="บันทึก Config", BtnLoadConfig="โหลด Config", AutoSaveConfig="บันทึกอัตโนมัติ", AutoExecute="Auto Execute", BtnDisableAutoExec="ปิด Auto Exec"},
    PL = {TabSession="Sesja", TabFarm="Smart Farma", TabPets="Zwierzeta", TabTeleports="Teleportacja", TabPlayer="Gracz", TabSystem="System & Exec", TabHistory="Wersje & Logi", TabSettings="Jezyk", StatBucksEarned="Zarobione Bucks", StatTotalBucks="Suma Bucks", StatSessionTime="Czas", StatTasksDone="Zadania", BtnResetSession="Resetuj", AutoPetFarm="Smart Zadania Zwierzakow", AutoBabyFarm="Smart Dziecko + 2x", AutoPaycheck="Auto Wyplata", BtnTeleport="Teleportuj", AntiAFK="Anti-AFK", DisableRender="Wylacz Render 3D", BtnSaveConfig="Zapisz Config", BtnLoadConfig="Wczytaj Config", AutoSaveConfig="Auto Zapis", AutoExecute="Auto Execute", BtnDisableAutoExec="Wylacz Auto Exec"},
    NL = {TabSession="Sessie", TabFarm="Smart Farm", TabPets="Huisdieren", TabTeleports="Teleporteren", TabPlayer="Speler", TabSystem="Systeem & Exec", TabHistory="Versies & Logs", TabSettings="Taal", StatBucksEarned="Verdiende Bucks", StatTotalBucks="Totaal Bucks", StatSessionTime="Tijd", StatTasksDone="Taken", BtnResetSession="Resetten", AutoPetFarm="Smart Huisdier Taken", AutoBabyFarm="Smart Baby + Dubbel", AutoPaycheck="Auto Salaris", BtnTeleport="Teleporteren", AntiAFK="Anti-AFK", DisableRender="3D Render Uit", BtnSaveConfig="Config Opslaan", BtnLoadConfig="Config Laden", AutoSaveConfig="Auto Opslaan", AutoExecute="Auto Execute", BtnDisableAutoExec="Auto Exec Uit"},
    UK = {TabSession="Сесія", TabFarm="Smart Фарм", TabPets="Улюбленці", TabTeleports="Телепорт", TabPlayer="Гравець", TabSystem="Система & Exec", TabHistory="Версії & Логи", TabSettings="Мова", StatBucksEarned="Зароблено Баксів", StatTotalBucks="Всього Баксів", StatSessionTime="Час", StatTasksDone="Завдання", BtnResetSession="Скинути", AutoPetFarm="Smart Фарм Улюбленців", AutoBabyFarm="Smart Малюк + 2x", AutoPaycheck="Авто Зарплата", BtnTeleport="Телепорт", AntiAFK="Анти-АФК", DisableRender="Вимкнути 3D Рендер", BtnSaveConfig="Зберегти Конфіг", BtnLoadConfig="Завантажити Конфіг", AutoSaveConfig="Авто Збереження", AutoExecute="Auto Execute", BtnDisableAutoExec="Вимкнути Auto Exec"},
    FIL = {TabSession="Session", TabFarm="Smart Farm", TabPets="Mga Alaga", TabTeleports="Teleport", TabPlayer="Manlalaro", TabSystem="System & Exec", TabHistory="Versions & Logs", TabSettings="Wika", StatBucksEarned="Bucks na Kinita", StatTotalBucks="Kabuuang Bucks", StatSessionTime="Oras", StatTasksDone="Tasks", BtnResetSession="I-reset", AutoPetFarm="Smart Pet Tasks", AutoBabyFarm="Smart Baby + Double", AutoPaycheck="Auto Sweldo", BtnTeleport="Teleport", AntiAFK="Anti-AFK", DisableRender="I-off ang 3D Render", BtnSaveConfig="I-save Config", BtnLoadConfig="I-load Config", AutoSaveConfig="Auto Save Config", AutoExecute="Auto Execute", BtnDisableAutoExec="I-off Auto Exec"}
}

for code, tbl in pairs(ExtraLangs) do
    Translations[code] = setmetatable(tbl, {__index = Translations.EN})
end
setmetatable(Translations.TR, {__index = Translations.EN})

local function T(key)
    local dict = Translations[CurrentLang] or Translations.EN
    return dict[key] or Translations.EN[key] or key
end

local RefreshSessionStats
local function ApplyLanguage(langCode)
    CurrentLang = langCode
    State.Language = langCode
    for _, binder in ipairs(UI_Binders) do
        pcall(binder)
    end
    if RefreshSessionStats then
        RefreshSessionStats()
    end
    NotifyAutoSave()
end

-- // 7. SMART AUTO FARM ENGINE //
LocalPlayer.Idled:Connect(function()
    if State.AntiAFK then
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end)
    end
end)

local LastLocation, LastTeleportClock = nil, 0
local function GoToInterior(dest, subId)
    if not dest then return end
    if LastLocation == dest and (os.clock() - LastTeleportClock) < 6 then return end
    LastLocation = dest
    LastTeleportClock = os.clock()
    pcall(function()
        if InteriorsM and InteriorsM.enter_smooth then
            InteriorsM.enter_smooth(dest, subId or "MainDoor")
        else
            SafeFire("LocationAPI/SetLocation", dest, LocalPlayer, subId)
            SafeFire("LocationAPI/TeleToLocation", dest)
        end
    end)
end

local LastEquippedPetClock = 0
local function GetEquippedPetFast(forceEquip)
    local wrappers = GetClientValue("pet_char_wrappers")
    if type(wrappers) == "table" then
        for _, w in pairs(wrappers) do
            if w and w.char and w.pet_unique then return w end
        end
    end
    if forceEquip or (os.clock() - LastEquippedPetClock) >= 3 then
        LastEquippedPetClock = os.clock()
        local inv = GetClientValue("inventory")
        if inv and inv.pets then
            for unique, p in pairs(inv.pets) do
                if p and p.kind and not string.find(string.lower(tostring(p.kind)), "egg") then
                    SafeInvoke("ToolAPI/Equip", unique, {use_sound_delay = false})
                    break
                end
            end
        end
    end
    return nil
end

local function UseHouseFurnitureSmart(keyword)
    local interior = GetClientValue("house_interior")
    if not interior or not interior.furniture then
        GoToInterior("housing", "MainDoor")
        task.wait(1.1)
        interior = GetClientValue("house_interior")
    end
    if interior and interior.furniture then
        local pet = GetEquippedPetFast(false)
        local targetChar = (pet and pet.char) or LocalPlayer.Character
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        local pivot = hrp and hrp.CFrame or CFrame.new()
        for fKey, fData in pairs(interior.furniture) do
            if string.find(string.lower(tostring(fData.id or "")), keyword) then
                SafeInvoke("HousingAPI/ActivateFurniture", LocalPlayer, fKey, "UseBlock", {cframe = pivot}, targetChar)
                return true
            end
        end
    end
    return false
end

local LastBuyClock = 0
local function ConsumeItemSmart(isDrink)
    local inv = GetClientValue("inventory")
    if inv and inv.food then
        for unique, item in pairs(inv.food) do
            local kind = string.lower(tostring(item.kind or ""))
            local match = isDrink
                and (string.find(kind, "water") or string.find(kind, "tea") or string.find(kind, "lemonade") or string.find(kind, "milk") or string.find(kind, "juice"))
                or (not isDrink and (string.find(kind, "apple") or string.find(kind, "pizza") or string.find(kind, "donut") or string.find(kind, "sandwich") or string.find(kind, "cookie") or string.find(kind, "food")))
            if match then
                SafeInvoke("ToolAPI/Equip", unique, {use_sound_delay = false})
                task.wait(0.2)
                SafeInvoke("ToolAPI/ServerUseTool", unique, "END")
                SafeFire("PetAPI/ConsumeFoodObject", unique)
                return true
            end
        end
    end
    if (os.clock() - LastBuyClock) >= 4 then
        LastBuyClock = os.clock()
        SafeInvoke("ShopAPI/BuyItem", "food", isDrink and "water" or "apple", {})
    end
    return false
end

local function UseToySmart(isThrow)
    local inv = GetClientValue("inventory")
    if inv and inv.toys then
        for unique, item in pairs(inv.toys) do
            local kind = string.lower(tostring(item.kind or ""))
            if not isThrow or string.find(kind, "ball") or string.find(kind, "disc") or string.find(kind, "chew") or string.find(kind, "toy") then
                SafeInvoke("ToolAPI/Equip", unique, {})
                task.wait(0.15)
                SafeInvoke("ToolAPI/ServerUseTool", unique, "END")
                return true
            end
        end
    end
    return false
end

local AilmentRoutes = {
    sleepy       = {type = "furniture", key = "bed", fallback = "crib"},
    dirty        = {type = "furniture", key = "bath", fallback = "shower"},
    potty        = {type = "furniture", key = "toilet", fallback = "litter"},
    hungry       = {type = "food", drink = false},
    thirsty      = {type = "food", drink = true},
    bored        = {type = "interior", dest = "Playground"},
    school       = {type = "interior", dest = "School"},
    salon        = {type = "interior", dest = "Salon"},
    pizza_party  = {type = "interior", dest = "PizzaShop"},
    sick         = {type = "interior", dest = "Hospital"},
    cat_cafe     = {type = "interior", dest = "CatCafe"},
    camping      = {type = "interior", dest = "CampingShop"},
    beach_party  = {type = "interior", dest = "MainMap"},
    party        = {type = "interior", dest = "MainMap"},
    leaf_pile    = {type = "interior", dest = "MainMap"},
    rain_puddle  = {type = "interior", dest = "MainMap"},
    snowman      = {type = "interior", dest = "MainMap"},
    diving_board = {type = "interior", dest = "MainMap"},
    walk         = {type = "walk"},
    ride         = {type = "ride"},
    play         = {type = "toy", throw = false},
    catch        = {type = "toy", throw = true},
    pet_me       = {type = "pet_me"}
}

local ActiveAilmentLock = {}

local function ExecuteSmartAilment(ailmentKind, isBaby)
    local kind = string.lower(tostring(ailmentKind))
    local lockKey = (isBaby and "B_" or "P_") .. kind
    local now = os.clock()
    if ActiveAilmentLock[lockKey] and (now - ActiveAilmentLock[lockKey]) < 5.0 then return end
    ActiveAilmentLock[lockKey] = now

    local pet = GetEquippedPetFast(false)
    local route = AilmentRoutes[kind]

    if kind == "mystery" then
        SafeFire("AilmentsAPI/ChooseMysteryAilment", "hungry")
        TasksCompletedCount += 1
        return
    end
    if kind == "pet_me" and pet then
        SafeFire("AdoptAPI/FocusPet", pet.char)
        SafeFire("PetAPI/PetPetted", pet.pet_unique, LocalPlayer)
        SafeFire("AilmentsAPI/ProgressPetMeAilment", pet.pet_unique)
        task.wait(0.3)
        SafeFire("AdoptAPI/UnfocusPet", pet.char)
        TasksCompletedCount += 1
        return
    end
    if kind == "dirty" and pet then
        SafeFire("AilmentsAPI/ProgressDirtyAilment", pet.pet_unique)
    end

    if route then
        if route.type == "furniture" then
            if not UseHouseFurnitureSmart(route.key) and route.fallback then
                if not UseHouseFurnitureSmart(route.fallback) and kind == "potty" then
                    GoToInterior("Neighborhood", "MainDoor")
                end
            end
        elseif route.type == "food" then
            ConsumeItemSmart(route.drink)
        elseif route.type == "interior" then
            GoToInterior(route.dest, "MainDoor")
        elseif route.type == "walk" then
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum:Move(Vector3.new(0, 0, -2), true) end
        elseif route.type == "ride" and pet then
            SafeInvoke("AdoptAPI/UseStroller", pet.pet_unique)
        elseif route.type == "toy" then
            UseToySmart(route.throw)
        end
    end

    if isBaby then
        SafeFire("AilmentsAPI/BabyAilmentCompleted", kind)
    elseif pet then
        SafeFire("AilmentsAPI/PetAilmentCompleted", pet.pet_unique, kind)
    end
    TasksCompletedCount += 1
end

task.spawn(function()
    while task.wait(1.1) do
        if State.AutoPetFarm or State.AutoBabyFarm then
            pcall(function()
                if State.AutoBabyFarm and GetClientValue("team") ~= "Babies" then
                    SafeInvoke("TeamAPI/ChooseTeam", "Babies", {dont_respawn = true})
                    task.wait(0.35)
                end
                local ailmentsMgr = GetClientValue("ailments_manager")
                if type(ailmentsMgr) == "table" then
                    if State.AutoBabyFarm and type(ailmentsMgr.baby_ailments) == "table" then
                        for k, _ in pairs(ailmentsMgr.baby_ailments) do
                            ExecuteSmartAilment(k, true)
                            task.wait(0.4)
                        end
                    end
                    if State.AutoPetFarm and type(ailmentsMgr.ailments) == "table" then
                        for _, petAilments in pairs(ailmentsMgr.ailments) do
                            if type(petAilments) == "table" then
                                for k, _ in pairs(petAilments) do
                                    ExecuteSmartAilment(k, false)
                                    task.wait(0.4)
                                end
                            end
                        end
                    end
                end
            end)
        end
    end
end)

task.spawn(function()
    while task.wait(2.5) do
        pcall(function()
            if State.AutoPaycheck then
                SafeFire("PayAPI/DisablePopups")
                SafeFire("PayAPI/Collect")
                SafeInvoke("adoptme_new_net.CurrencyPiles/Claim")
            end
            if State.AutoClaimRewards then
                SafeFire("LootBoxAPI/ClaimLoginHandouts")
                SafeFire("adoptme_new_net.adoptme_new.modules.StarRewards.StarRewardsNet:8")
                SafeFire("adoptme_new_net.adoptme_new.modules.StarRewards.StarRewardsNet:13")
                SafeInvoke("EventAPI/ClaimLikeReward")
            end
            if State.AutoDailies then
                SafeFire("adoptme_new_net.adoptme_new.modules.Dailies.DailiesNetService:9")
                SafeFire("adoptme_new_net.adoptme_new.modules.Dailies.DailiesNetService:15")
                local ach = GetClientValue("achievements_manager")
                if ach and ach.ready then
                    for achName, isReady in pairs(ach.ready) do
                        if isReady then SafeFire("AchievementsAPI/ClaimReward", achName) end
                    end
                end
            end
            if State.AutoIdleAge then
                SafeFire("IdleProgressionAPI/CommitAllProgression")
                SafeFire("PetAPI/ClaimProgressionReward")
            end
            if State.AutoNeon then
                local inv = GetClientValue("inventory")
                if inv and inv.pets then
                    local ageGroups = {}
                    for unique, p in pairs(inv.pets) do
                        if p.properties and p.properties.age == 6 and not p.properties.neon and not p.properties.mega_neon then
                            ageGroups[p.kind] = ageGroups[p.kind] or {}
                            table.insert(ageGroups[p.kind], unique)
                            if #ageGroups[p.kind] >= 4 then
                                SafeInvoke("PetAPI/DoNeonFusion", {ageGroups[p.kind][1], ageGroups[p.kind][2], ageGroups[p.kind][3], ageGroups[p.kind][4]})
                                break
                            end
                        end
                    end
                end
            end
            if State.AutoHatch then
                local inv = GetClientValue("inventory")
                local hasEgg = false
                if inv and inv.pets then
                    for unique, p in pairs(inv.pets) do
                        if string.find(string.lower(tostring(p.kind)), "egg") then
                            hasEgg = true
                            SafeInvoke("ToolAPI/Equip", unique, {use_sound_delay = false})
                            break
                        end
                    end
                end
                if not hasEgg and (os.clock() - LastBuyClock) >= 4 then
                    LastBuyClock = os.clock()
                    SafeInvoke("ShopAPI/BuyItem", "pets", State.SelectedEgg, {})
                end
            end
            if State.AutoTradeAccept then
                SafeFire("TradeAPI/AcceptNegotiation")
                SafeFire("TradeAPI/ConfirmTrade")
            end
        end)
    end
end)

RunService.Heartbeat:Connect(function()
    pcall(function()
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            if State.WalkSpeed ~= 16 and hum.WalkSpeed ~= State.WalkSpeed then hum.WalkSpeed = State.WalkSpeed end
            if State.JumpPower ~= 50 and hum.JumpPower ~= State.JumpPower then hum.JumpPower = State.JumpPower end
        end
    end)
end)

-- // 8. WINDUI LOADER //
local function FetchSource(url)
    local okGet, body = pcall(function()
        if type(game.HttpGet) == "function" then
            return game:HttpGet(url)
        elseif type(httpget) == "function" then
            return httpget(url)
        elseif type(request) == "function" then
            local res = request({Url = url, Method = "GET"})
            return res and res.Body
        elseif syn and type(syn.request) == "function" then
            local res = syn.request({Url = url, Method = "GET"})
            return res and res.Body
        end
        return nil
    end)
    if okGet and type(body) == "string" and #body > 100 then
        return body
    end
    return nil
end

local WindUI = nil
local windUrls = {
    "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua",
    "https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"
}

for _, url in ipairs(windUrls) do
    local src = FetchSource(url)
    if src then
        local okLoad, modOrFn = pcall(function()
            return loadstring(src)()
        end)
        if okLoad and modOrFn then
            WindUI = modOrFn
            break
        end
    end
end

if not WindUI then
    warn("[TEFECI HUB] WindUI yuklenemedi. Executor HttpGet/loadstring izinlerini kontrol edin.")
    return
end

local function PushToast(title, content)
    pcall(function()
        if WindUI.Notify then
            WindUI:Notify({
                Title = title or "TEFECI HUB",
                Content = content or "",
                Duration = 3
            })
        end
    end)
end

local ToggleSetters = {}
local SelectedLocation = "Nursery"

local HistoryEntries = {
    {
        Title = "[v5.2 - Current]",
        Desc = "- UI ve dil metinlerindeki 'A-Z' ifadeleri kaldirildi.\n- WindUI bildirimleri, Bucks/hr kazanc hizi ve hizli Pet Equip eklendi."
    },
    {
        Title = "[v5.1 - Pure WindUI]",
        Desc = "- Saf WindUI moduna gecildi; Events sekmesi kaldirildi."
    },
    {
        Title = "[v4.1 - Syntax Fix]",
        Desc = "- Dil tablosundaki syntax hatasi giderildi; Version History ve Update Logs eklendi."
    },
    {
        Title = "[v1.0 - v3.0 - Core & System]",
        Desc = "- Smart Pet/Baby farm, Neon birlestirme, 3D Render kapatma, Config ve Auto Execute eklendi."
    }
}

local Window = WindUI:CreateWindow({
    Title = "TEFECI HUB | ADOPT ME",
    Icon = "sparkles",
    Author = "TEFECI (" .. HUB_VERSION .. ")",
    Folder = ConfigFolder,
    Size = UDim2.fromOffset(570, 390),
    Transparent = true,
    Theme = "Dark",
    SideBarWidth = 165
})

local TabSession = Window:Tab({Title = T("TabSession"), Icon = "bar-chart-2"})
local TabFarm = Window:Tab({Title = T("TabFarm"), Icon = "sprout"})
local TabPets = Window:Tab({Title = T("TabPets"), Icon = "paw-print"})
local TabTeleports = Window:Tab({Title = T("TabTeleports"), Icon = "map-pin"})
local TabPlayer = Window:Tab({Title = T("TabPlayer"), Icon = "user"})
local TabSystem = Window:Tab({Title = T("TabSystem"), Icon = "cpu"})
local TabHistory = Window:Tab({Title = T("TabHistory"), Icon = "scroll-text"})
local TabLang = Window:Tab({Title = T("TabSettings"), Icon = "globe"})

TabSession:Section({Title = T("SecSession")})
local pEarned = TabSession:Paragraph({Title = T("StatBucksEarned"), Desc = "+$0"})
local pTotal = TabSession:Paragraph({Title = T("StatTotalBucks"), Desc = "$" .. FormatNumber(StartMoney)})
local pRate = TabSession:Paragraph({Title = T("StatBucksRate"), Desc = "$0/hr  |  0/min"})
local pTime = TabSession:Paragraph({Title = T("StatSessionTime"), Desc = "00:00:00"})
local pTasks = TabSession:Paragraph({Title = T("StatTasksDone"), Desc = "0"})

TabSession:Button({
    Title = T("BtnResetSession"),
    Callback = function()
        SessionStartTime = os.clock()
        StartMoney = GetCurrentMoney()
        TasksCompletedCount = 0
        ActiveAilmentLock = {}
        RefreshSessionStats()
        PushToast("TEFECI HUB", "Session sayaclari sifirlandi.")
    end
})

RefreshSessionStats = function()
    local elapsed = math.max(1, os.clock() - SessionStartTime)
    local currentMoney = GetCurrentMoney()
    local earnedMoney = currentMoney - StartMoney
    local sign = earnedMoney >= 0 and "+" or ""
    local bucksPerHour = math.floor((earnedMoney / elapsed) * 3600)
    local tasksPerMin = string.format("%.1f", (TasksCompletedCount / elapsed) * 60)

    pEarned:SetTitle(T("StatBucksEarned"))
    pEarned:SetDesc(sign .. "$" .. FormatNumber(earnedMoney))
    pTotal:SetTitle(T("StatTotalBucks"))
    pTotal:SetDesc("$" .. FormatNumber(currentMoney))
    pRate:SetTitle(T("StatBucksRate"))
    pRate:SetDesc("$" .. FormatNumber(bucksPerHour) .. "/hr  |  " .. tasksPerMin .. " task/min")
    pTime:SetTitle(T("StatSessionTime"))
    pTime:SetDesc(FormatDuration(os.clock() - SessionStartTime))
    pTasks:SetTitle(T("StatTasksDone"))
    pTasks:SetDesc(FormatNumber(TasksCompletedCount))
end

TabFarm:Section({Title = T("SecAilments")})
local tgPet = TabFarm:Toggle({Title = T("AutoPetFarm"), Value = State.AutoPetFarm, Callback = function(v) State.AutoPetFarm = v; NotifyAutoSave() end})
local tgBaby = TabFarm:Toggle({Title = T("AutoBabyFarm"), Value = State.AutoBabyFarm, Callback = function(v) State.AutoBabyFarm = v; NotifyAutoSave() end})
TabFarm:Section({Title = T("SecMoney")})
local tgPay = TabFarm:Toggle({Title = T("AutoPaycheck"), Value = State.AutoPaycheck, Callback = function(v) State.AutoPaycheck = v; NotifyAutoSave() end})
local tgRew = TabFarm:Toggle({Title = T("AutoClaimRewards"), Value = State.AutoClaimRewards, Callback = function(v) State.AutoClaimRewards = v; NotifyAutoSave() end})
local tgDai = TabFarm:Toggle({Title = T("AutoDailies"), Value = State.AutoDailies, Callback = function(v) State.AutoDailies = v; NotifyAutoSave() end})

local tgIdle = TabPets:Toggle({Title = T("AutoIdleAge"), Value = State.AutoIdleAge, Callback = function(v) State.AutoIdleAge = v; NotifyAutoSave() end})
local tgNeon = TabPets:Toggle({Title = T("AutoNeon"), Value = State.AutoNeon, Callback = function(v) State.AutoNeon = v; NotifyAutoSave() end})
TabPets:Dropdown({
    Title = T("EggSelect"),
    Values = {"cracked_egg", "pet_egg", "royal_egg", "retired_egg", "urban_2023_egg", "garden_2024_egg"},
    Value = State.SelectedEgg,
    Callback = function(v) State.SelectedEgg = v; NotifyAutoSave() end
})
local tgHatch = TabPets:Toggle({Title = T("AutoHatch"), Value = State.AutoHatch, Callback = function(v) State.AutoHatch = v; NotifyAutoSave() end})
TabPets:Button({
    Title = T("BtnEquipPet"),
    Callback = function()
        GetEquippedPetFast(true)
        PushToast("TEFECI HUB", "Uygun pet kusandirma istegi gonderildi.")
    end
})

TabTeleports:Section({Title = T("SecLocations")})
TabTeleports:Dropdown({
    Title = T("LocSelect"),
    Values = {"Nursery", "School", "Hospital", "PizzaShop", "Salon", "CatCafe", "Playground", "CampingShop", "MainMap", "Neighborhood", "PetShop", "Supermarket", "ToyShop", "CoffeeShop"},
    Value = SelectedLocation,
    Callback = function(v) SelectedLocation = v end
})
TabTeleports:Button({Title = T("BtnTeleport"), Callback = function() GoToInterior(SelectedLocation, "MainDoor") end})
TabTeleports:Button({Title = T("BtnHome"), Callback = function() SafeFire("HousingAPI/SpawnHouse"); task.wait(0.35); GoToInterior("housing", "MainDoor") end})

TabPlayer:Section({Title = T("SecMisc")})
local tgAfk = TabPlayer:Toggle({Title = T("AntiAFK"), Value = State.AntiAFK, Callback = function(v) State.AntiAFK = v; NotifyAutoSave() end})
TabPlayer:Dropdown({Title = T("WalkSpeed"), Values = {"16", "24", "35", "50", "75"}, Value = tostring(State.WalkSpeed), Callback = function(v) State.WalkSpeed = tonumber(v) or 16; NotifyAutoSave() end})
TabPlayer:Dropdown({Title = T("JumpPower"), Values = {"50", "75", "100", "140"}, Value = tostring(State.JumpPower), Callback = function(v) State.JumpPower = tonumber(v) or 50; NotifyAutoSave() end})
local tgTrade = TabPlayer:Toggle({Title = T("AutoTradeAccept"), Value = State.AutoTradeAccept, Callback = function(v) State.AutoTradeAccept = v; NotifyAutoSave() end})
TabPlayer:Button({Title = T("BtnTradeServer"), Callback = function() SafeInvoke("TradingServerAPI/TeleportToBestServer") end})
TabPlayer:Button({Title = T("BtnRejoin"), Callback = function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer) end})

TabSystem:Section({Title = T("SecRender")})
local tgRender = TabSystem:Toggle({Title = T("DisableRender"), Value = State.DisableRender, Callback = function(v) ApplyRenderState(v) end})
TabSystem:Section({Title = T("SecConfig")})
TabSystem:Button({
    Title = T("BtnSaveConfig"),
    Callback = function()
        SaveConfigToDisk()
        PushToast("TEFECI HUB", "Config kaydedildi.")
    end
})
TabSystem:Button({
    Title = T("BtnLoadConfig"),
    Callback = function()
        if LoadConfigFromDisk() then
            ApplyLanguage(State.Language or "TR")
            ApplyRenderState(State.DisableRender)
            for k, setter in pairs(ToggleSetters) do
                if State[k] ~= nil then setter(State[k]) end
            end
            PushToast("TEFECI HUB", "Config yuklendi.")
        end
    end
})
local tgAutoSave = TabSystem:Toggle({Title = T("AutoSaveConfig"), Value = State.AutoSaveConfig, Callback = function(v) State.AutoSaveConfig = v; if v then SaveConfigToDisk() end end})
local tgAutoExec = TabSystem:Toggle({Title = T("AutoExecute"), Value = State.AutoExecute, Callback = function(v) SetAutoExecuteEnabled(v) end})
TabSystem:Button({
    Title = T("BtnDisableAutoExec"),
    Callback = function()
        DisableAutoExecNow()
        if ToggleSetters.AutoExecute then ToggleSetters.AutoExecute(false) end
        PushToast("TEFECI HUB", "Auto Exec kapatildi ve kuyruk silindi.")
    end
})

ToggleSetters.AutoPetFarm = function(v) tgPet:Set(v) end
ToggleSetters.AutoBabyFarm = function(v) tgBaby:Set(v) end
ToggleSetters.AutoPaycheck = function(v) tgPay:Set(v) end
ToggleSetters.AutoClaimRewards = function(v) tgRew:Set(v) end
ToggleSetters.AutoDailies = function(v) tgDai:Set(v) end
ToggleSetters.AutoIdleAge = function(v) tgIdle:Set(v) end
ToggleSetters.AutoNeon = function(v) tgNeon:Set(v) end
ToggleSetters.AutoHatch = function(v) tgHatch:Set(v) end
ToggleSetters.AntiAFK = function(v) tgAfk:Set(v) end
ToggleSetters.AutoTradeAccept = function(v) tgTrade:Set(v) end
ToggleSetters.DisableRender = function(v) tgRender:Set(v) end
ToggleSetters.AutoSaveConfig = function(v) tgAutoSave:Set(v) end
ToggleSetters.AutoExecute = function(v) tgAutoExec:Set(v) end

for _, item in ipairs(HistoryEntries) do
    TabHistory:Paragraph({Title = item.Title, Desc = item.Desc})
end

local langLabels = {}
local labelToCode = {}
for _, l in ipairs(Languages) do
    table.insert(langLabels, l.Label)
    labelToCode[l.Label] = l.Code
end
TabLang:Dropdown({
    Title = T("SecLang"),
    Values = langLabels,
    Value = langLabels[1],
    Callback = function(chosen)
        local code = labelToCode[chosen] or "EN"
        ApplyLanguage(code)
    end
})

ApplyLanguage(State.Language or "TR")
if State.AutoExecute then
    QueueScriptForNextSession()
end

task.spawn(function()
    while task.wait(1) do
        RefreshSessionStats()
    end
end)
RefreshSessionStats()
