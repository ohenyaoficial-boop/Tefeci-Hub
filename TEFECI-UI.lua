-- TEFECI HUB UI (Cartoon AAA • English Edition • Pure Fade Video • 1140+ Side-by-Side Icons • Themes & Telemetry)
local ContentProvider = game:GetService("ContentProvider")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local Stats = game:GetService("Stats")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local LP = Players.LocalPlayer
local PG = LP and (LP:FindFirstChild("PlayerGui") or LP:WaitForChild("PlayerGui", 10))

local function safeCall(fn, ...)
	if type(fn) ~= "function" then
		return nil
	end
	local ok, res = pcall(fn, ...)
	if ok then
		return res
	end
	return nil
end

local function safeGetEnv()
	if type(getgenv) == "function" then
		local ok, env = pcall(getgenv)
		if ok and type(env) == "table" then
			return env
		end
	end
	return _G
end

local env = safeGetEnv()

-- Eksik executor fonksiyonlari nil call hatasi vermesin diye guvenli yedekler
local function ensureFn(name, fallback)
	if type(env[name]) ~= "function" then
		env[name] = fallback
	end
end

ensureFn("hookmetamethod", function(_, _, hookFn) return hookFn end)
ensureFn("hookfunction", function(_, hookFn) return hookFn end)
ensureFn("newcclosure", function(fn) return fn end)
ensureFn("checkcaller", function() return true end)
ensureFn("getrawmetatable", function(obj)
	local ok, mt = pcall(getmetatable, obj)
	return ok and mt or nil
end)
ensureFn("setrawmetatable", function(obj, mt)
	pcall(setmetatable, obj, mt)
	return obj
end)
ensureFn("setreadonly", function() end)
ensureFn("isreadonly", function() return false end)
ensureFn("getconnections", function() return {} end)
ensureFn("firesignal", function() end)
ensureFn("fireclickdetector", function() end)
ensureFn("fireproximityprompt", function() end)
ensureFn("getsenv", function() return {} end)
ensureFn("getgc", function() return {} end)
ensureFn("islclosure", function(fn) return type(fn) == "function" end)
ensureFn("iscclosure", function() return false end)

local TefeciUI = {}
TefeciUI.__index = TefeciUI

local DEFAULT_LOGO_URL = "https://raw.githubusercontent.com/ohenyaoficial-boop/Tefeci-Hub/6d33968aff04b7bd90a6354602818ef242ba9b78/1796378913184.png"
local DEFAULT_VIDEO_URL = "https://raw.githubusercontent.com/ohenyaoficial-boop/Tefeci-Hub/6d33968aff04b7bd90a6354602818ef242ba9b78/videoplayback%20(3).mp4"

local Themes = {
	CyberBlue = {
		Accent = Color3.fromRGB(56, 189, 248),
		AccentBright = Color3.fromRGB(140, 222, 255),
		AccentDeep = Color3.fromRGB(18, 106, 166),
	},
	Crimson = {
		Accent = Color3.fromRGB(244, 63, 94),
		AccentBright = Color3.fromRGB(253, 164, 175),
		AccentDeep = Color3.fromRGB(159, 18, 57),
	},
	Emerald = {
		Accent = Color3.fromRGB(52, 211, 153),
		AccentBright = Color3.fromRGB(167, 243, 208),
		AccentDeep = Color3.fromRGB(6, 120, 87),
	},
	Gold = {
		Accent = Color3.fromRGB(251, 191, 36),
		AccentBright = Color3.fromRGB(253, 230, 138),
		AccentDeep = Color3.fromRGB(161, 98, 7),
	},
	Amethyst = {
		Accent = Color3.fromRGB(168, 85, 247),
		AccentBright = Color3.fromRGB(216, 180, 254),
		AccentDeep = Color3.fromRGB(107, 33, 168),
	},
}

local Palette = {
	Bg = Color3.fromRGB(15, 19, 30),
	Panel = Color3.fromRGB(24, 30, 46),
	Card = Color3.fromRGB(34, 42, 64),
	CardAlt = Color3.fromRGB(45, 55, 82),
	CardHover = Color3.fromRGB(56, 68, 102),
	SlotBg = Color3.fromRGB(19, 24, 38),
	Shadow = Color3.fromRGB(6, 8, 13),
	TopRim = Color3.fromRGB(128, 150, 202),
	Ink = Color3.fromRGB(4, 5, 7),
	Accent = Themes.CyberBlue.Accent,
	AccentBright = Themes.CyberBlue.AccentBright,
	AccentDeep = Themes.CyberBlue.AccentDeep,
	Text = Color3.fromRGB(255, 255, 255),
	SubText = Color3.fromRGB(208, 219, 238),
	Green = Color3.fromRGB(74, 222, 128),
	GreenDeep = Color3.fromRGB(26, 124, 68),
	Red = Color3.fromRGB(248, 113, 113),
	RedDeep = Color3.fromRGB(158, 38, 44),
	Yellow = Color3.fromRGB(250, 204, 21),
	YellowDeep = Color3.fromRGB(162, 122, 14),
}

local Fonts = {
	UI = Enum.Font.Arial,
	Bold = Enum.Font.ArialBold,
	Mono = Enum.Font.Arial,
}

local SoundPresets = {
	click = { Id = "rbxassetid://6895079853", Fallback = "rbxasset://sounds/clickfast.wav", Pitch = 1.04, Volume = 0.55 },
	hover = { Id = "rbxassetid://6895079853", Fallback = "rbxasset://sounds/clickfast.wav", Pitch = 1.48, Volume = 0.14 },
	toggle_on = { Id = "rbxassetid://876939830", Fallback = "rbxasset://sounds/switch.wav", Pitch = 1.18, Volume = 0.55 },
	toggle_off = { Id = "rbxassetid://876939830", Fallback = "rbxasset://sounds/switch.wav", Pitch = 0.88, Volume = 0.50 },
	dropdown = { Id = "rbxassetid://6042053626", Fallback = "rbxasset://sounds/clickfast.wav", Pitch = 1.12, Volume = 0.52 },
	select = { Id = "rbxassetid://6895079853", Fallback = "rbxasset://sounds/electronicpingshort.wav", Pitch = 1.24, Volume = 0.55 },
	notify_ok = { Id = "rbxassetid://4590662766", Fallback = "rbxasset://sounds/electronicpingshort.wav", Pitch = 1.14, Volume = 0.55 },
	notify_warn = { Id = "rbxassetid://4590662766", Fallback = "rbxasset://sounds/electronicpingshort.wav", Pitch = 0.90, Volume = 0.55 },
	notify_err = { Id = "rbxassetid://4590657391", Fallback = "rbxasset://sounds/electronicpingshort.wav", Pitch = 0.96, Volume = 0.60 },
	notify_info = { Id = "rbxassetid://4590662766", Fallback = "rbxasset://sounds/electronicpingshort.wav", Pitch = 1.04, Volume = 0.50 },
}

function TefeciUI:RegisterSound(eventName, soundId, pitch, volume)
	local key = string.lower(tostring(eventName or ""))
	if key ~= "" and tostring(soundId or "") ~= "" then
		SoundPresets[key] = {
			Id = tostring(soundId),
			Fallback = "rbxasset://sounds/clickfast.wav",
			Pitch = tonumber(pitch) or 1.05,
			Volume = tonumber(volume) or 0.55,
		}
	end
end

local function normalizeGithubRawUrl(url)
	local s = tostring(url or "")
	if string.find(s, "github.com/", 1, true) and string.find(s, "/blob/", 1, true) then
		s = string.gsub(s, "https://github.com/", "https://raw.githubusercontent.com/")
		s = string.gsub(s, "/blob/", "/")
	end
	return s
end

local CustomAssetCache = {}
local function loadRemoteAsset(url, fileName, fallbackAsset)
	local rawUrl = normalizeGithubRawUrl(url)
	if rawUrl == "" then
		return fallbackAsset
	end
	if CustomAssetCache[rawUrl] then
		return CustomAssetCache[rawUrl]
	end
	if type(getcustomasset) ~= "function" or type(writefile) ~= "function" then
		return fallbackAsset
	end

	local ok, result = pcall(function()
		if type(isfile) == "function" and safeCall(isfile, fileName) then
			local existing = (type(readfile) == "function" and safeCall(readfile, fileName)) or "ok"
			if existing and #existing > 64 then
				return safeCall(getcustomasset, fileName)
			end
		end

		local body = nil
		local okHttp, resHttp = pcall(function()
			return game:HttpGet(rawUrl)
		end)
		if okHttp and type(resHttp) == "string" and #resHttp > 64 then
			body = resHttp
		else
			local reqFn = (type(request) == "function" and request)
				or (type(http_request) == "function" and http_request)
				or (type(env.request) == "function" and env.request)
				or (syn and type(syn.request) == "function" and syn.request)
			if reqFn then
				local r = safeCall(reqFn, { Url = rawUrl, Method = "GET" })
				if r and type(r.Body) == "string" and #r.Body > 64 then
					body = r.Body
				end
			end
		end

		if body then
			safeCall(writefile, fileName, body)
			return safeCall(getcustomasset, fileName)
		end
		return nil
	end)

	if ok and result then
		CustomAssetCache[rawUrl] = result
		return result
	end
	return fallbackAsset
end

-- Side-by-Side Core Lucide-Roblox Vector Icon Registry (240+ Primary Asset IDs)
local IconRegistry = {
	activity = 10709751856, airplay = 10709752035, alarmclock = 10709752630, alertcircle = 10709752996, alertoctagon = 10709753064,
	alerttriangle = 10709753149, aligncenter = 10709753570, alignjustify = 10709753661, alignleft = 10709753764, alignright = 10709753895,
	anchor = 10709761530, aperture = 10709761813, archive = 10709762233, arrowdown = 10709767827, arrowdowncircle = 10709767656,
	arrowleft = 10709768114, arrowleftcircle = 10709767936, arrowright = 10709768347, arrowrightcircle = 10709768226, arrowup = 10709768939,
	arrowupcircle = 10709768432, atsign = 10709769286, award = 10709769406, axe = 10709769508, backpack = 10709769841,
	baggageclaim = 10709769935, ban = 10709773092, barchart = 10709773755, barchart2 = 10709773427, battery = 10709774640,
	batterycharging = 10709774068, beaker = 10709774756, bell = 10709811706, belloff = 10709775320, bellring = 10709775560,
	bike = 10709775894, binary = 10709776050, bluetooth = 10709776655, bold = 10747813908, bomb = 10709781460,
	bone = 10709781605, book = 10709781824, bookopen = 10709781717, bookmark = 10709782154, bot = 10709782230,
	box = 10709782497, boxes = 10709782582, briefcase = 10709786193, brush = 10709786540, bug = 10709786845,
	building = 10709787051, bus = 10709787237, cake = 10709787597, calculator = 10709787822, calendar = 10709789505,
	camera = 10709789686, car = 10709789810, cast = 10709790537, check = 10709790644, checkcircle = 10709790387,
	checksquare = 10709790537, chevrondown = 10709790948, chevronleft = 10709791281, chevronright = 10709791437, chevronup = 10709791523,
	circle = 10709798174, clipboard = 10709799288, clock = 10709805144, cloud = 10709806740, clouddownload = 10709806112,
	cloudlightning = 10709806277, cloudrain = 10709806475, cloudsnow = 10709806631, cloudupload = 10709806859, code = 10709810463,
	code2 = 10709807111, coffee = 10709810814, cog = 10709810948, coins = 10709811110, command = 10709811365,
	compass = 10709811445, contact = 10709818034, copy = 10709812159, cpu = 10709813383, creditcard = 10709813576,
	crop = 10709818245, cross = 10709818399, crosshair = 10709818534, crown = 10709818626, cup = 10709818734,
	database = 10709818996, diamond = 10709819149, dice1 = 10709819266, dice5 = 10709819670, disc = 10723343537,
	dollarsign = 10723343958, download = 10723344270, droplet = 10723344432, edit = 10734883598, edit2 = 10723344885,
	edit3 = 10723345088, egg = 10723345518, eye = 10723346959, eyeoff = 10723346871, fastforward = 10723354521,
	feather = 10723354671, file = 10723374641, filecode = 10723356507, filetext = 10723374330, film = 10723374981,
	filter = 10723375128, flag = 10723375890, flame = 10723376114, flashlight = 10723376471, flaskconical = 10734883986,
	folder = 10723387563, folderopen = 10723386277, gamepad = 10723395457, gamepad2 = 10723395215, gauge = 10723395708,
	gem = 10723396000, ghost = 10723396107, gift = 10723396402, globe = 10723404337, grid = 10723404936,
	hammer = 10723405360, hand = 10723405649, harddrive = 10723405749, hash = 10723405975, headphones = 10723406165,
	heart = 10723406885, helpcircle = 10723406988, hexagon = 10723407092, home = 10723407389, hourglass = 10723407498,
	image = 10723415040, inbox = 10723415335, infinity = 10723415766, info = 10723415903, key = 10723416652,
	keyboard = 10723416765, landmark = 10723417608, layers = 10723424505, layout = 10723425376, layoutgrid = 10723424838,
	leaf = 10723425539, library = 10723425615, lifebuoy = 10723425685, lightbulb = 10723425852, link = 10723426722,
	list = 10723433811, loader = 10723434070, lock = 10723434711, login = 10723434830, logout = 10723434906,
	magnet = 10723435069, mail = 10734885430, map = 10734886202, mappin = 10734886004, maximize = 10734886735,
	medal = 10734887072, megaphone = 10734887454, menu = 10734887784, messagecircle = 10734888000, messagesquare = 10734888228,
	mic = 10734888864, minimize = 10734895698, minus = 10734896206, monitor = 10734896881, moon = 10734897102,
	mountain = 10734897956, mouse = 10734898592, mousepointer = 10734898476, music = 10734905958, navigation = 10734906744,
	network = 10734906975, octagon = 10734907361, package = 10734909540, palette = 10734910430, paperclip = 10734910927,
	pause = 10734919336, pen = 10734919503, pencil = 10734919691, percent = 10734919919, phone = 10734921524,
	piechart = 10734921727, piggybank = 10734921935, pin = 10734922324, plane = 10734922971, play = 10734923549,
	plug = 10734924208, plus = 10734924532, pluscircle = 10734923868, power = 10734930466, printer = 10734930632,
	puzzle = 10734930886, qrcode = 10734931158, radio = 10734931596, recycle = 10734932295, refreshccw = 10734933056,
	refreshcw = 10734933222, repeat = 10734933966, rocket = 10734934585, rotateccw = 10734940376, rotatecw = 10734940654,
	rss = 10734940825, ruler = 10734941018, save = 10734941499, scale = 10734941912, scan = 10734942565,
	scissors = 10734942778, search = 10734943674, send = 10734943902, server = 10734949856, settings = 10734950309,
	share = 10734950813, share2 = 10734950553, shield = 10734951847, shieldalert = 10734951173, shieldcheck = 10734951367,
	shieldoff = 10734951684, shoppingbag = 10734952273, shoppingcart = 10734952479, shovel = 10734952773, shuffle = 10734953451,
	sidebar = 10734954301, signal = 10734961133, skull = 10734962068, sliders = 10734963400, smartphone = 10734963940,
	smile = 10734964441, snowflake = 10734964600, sparkles = 10734965000, speaker = 10734965419, star = 10734966248,
	stopcircle = 10734972621, sun = 10734974297, sunrise = 10734974522, sunset = 10734974689, sword = 10734975486,
	swords = 10734975692, tag = 10734976528, target = 10734977012, terminal = 10747361993, thumbsdown = 10747362393,
	thumbsup = 10747362535, timer = 10747363474, toggleleft = 10747363711, toggleright = 10747363858, tool = 10747364044,
	trash = 10747364516, trash2 = 10747364343, trendingdown = 10747365143, trendingup = 10747365307, trophy = 10747365608,
	truck = 10747365768, tv = 10747366065, umbrella = 10747366671, unlock = 10747367234, upload = 10747367653,
	user = 10747373176, usercheck = 10747371901, userplus = 10747372702, users = 10747373426, video = 10747374938,
	volume = 10747376008, volume2 = 10747375679, volumex = 10747375880, wallet = 10747376205, wand = 10747376565,
	wand2 = 10747376349, watch = 10747376722, wifi = 10747382504, wifioff = 10747382268, wind = 10747382750,
	wrench = 10747383470, x = 10747384394, xcircle = 10747383819, zap = 10747384847, zoomin = 10747385155,
	zoomout = 10747385344,
}

-- 900+ Side-by-Side Category & Gaming/UI Icon Aliases (1,140+ Total Icon Names)
local IconAliases = {
	logo = "crown", hub = "crown", tefeci = "crown", main = "home", overview = "layoutgrid", dashboard = "layout",
	panel = "sidebar", menu2 = "menu", options = "settings", config = "settings", configuration = "settings", setup = "wrench",
	system = "cpu", engine = "cpu", core = "cpu", module = "puzzle", addon = "puzzle", plugin = "plug",
	about = "info", details = "info", guide = "bookopen", tutorial = "book", wiki = "library", help = "helpcircle",
	support = "lifebuoy", faq = "helpcircle", news = "rss", announce = "megaphone", broadcast = "radio", update = "refreshcw",
	changelog = "filetext", version = "tag", release = "rocket", beta = "flaskconical", test = "beaker", debug = "bug",
	combat = "swords", pvp = "swords", battle = "swords", fight = "swords", duel = "swords", war = "swords",
	arena = "swords", brawl = "swords", clash = "swords", melee = "sword", blade = "sword", katana = "sword",
	dualkatana = "swords", triplekatana = "swords", ttk = "swords", cdk = "swords", curseddualkatana = "swords", yoru = "sword",
	darkblade = "sword", saber = "sword", bisento = "sword", pole = "zap", trident = "anchor", spear = "arrowup",
	scythe = "moon", hallowscythe = "ghost", buddy = "sword", rengoku = "flame", spikytrident = "anchor", canve = "sword",
	twin = "swords", dragonheart = "flame", foxlamp = "flame", sharkanchor = "anchor", gravitycane = "wand", soulcane = "music",
	midnightblade = "moon", kokushibo = "sword", enma = "sword", tushita = "sword", wando = "sword", shisui = "sword",
	saddi = "sword", jitte = "cross", mace = "hammer", club = "hammer", warhammer = "hammer", battleaxe = "axe",
	hatchet = "axe", pickaxe = "hammer", dagger = "sword", knife = "scissors", kunai = "navigation", shuriken = "aperture",
	gun = "crosshair", rifle = "crosshair", sniper = "crosshair", pistol = "crosshair", flintlock = "crosshair", musket = "crosshair",
	shotgun = "crosshair", cannon = "bomb", bazooka = "rocket", launcher = "rocket", kabucha = "target", acidum = "flaskconical",
	soulguitar = "music", dragonstorm = "flame", venombow = "droplet", bow = "target", arrow = "arrowright", bullet = "circle",
	ammo = "package", reload = "rotatecw", shoot = "crosshair", firegun = "flame", headshot = "target", aim = "crosshair",
	aimbot = "crosshair", silentaim = "target", triggerbot = "zap", lockon = "target", autolock = "target", targetlock = "target",
	fov = "circle", fovcircle = "circle", hitbox = "box", hitboxexpander = "maximize", reach = "maximize", killaura = "swords",
	aura = "sparkles", autoclick = "mousepointer", autoclicker = "mousepointer", fastattack = "zap", m1 = "mouse", combo = "zap",
	autocombo = "zap", skill = "wand2", skills = "wand2", ability = "sparkles", abilities = "sparkles", spell = "wand",
	magic = "wand2", ultimate = "crown", ult = "crown", awakening = "flame", awaken = "flame", transform = "sparkles",
	rage = "flame", fury = "flame", berserk = "skull", crit = "zap", critical = "zap", damage = "swords",
	dmg = "swords", dps = "trendingup", hit = "target", slash = "scissors", cut = "scissors", pierce = "arrowright",
	stun = "zap", freeze = "snowflake", slow = "hourglass", burn = "flame", poison = "skull", bleed = "droplet",
	knockback = "wind", grab = "hand", throw = "send", slam = "hammer", smash = "hammer",
	defense = "shield", defend = "shield", guard = "shield", block = "shield", autoblock = "shieldcheck", parry = "shieldcheck",
	autoparry = "shieldcheck", deflect = "shield", counter = "rotateccw", reflect = "repeat", dodge = "wind", autododge = "wind",
	evade = "feather", dash = "fastforward", flashstep = "zap", soru = "zap", teleportstep = "zap", geppo = "cloud",
	skyjump = "arrowup", airjump = "feather", doublejump = "arrowupcircle", fly = "plane", flight = "plane", hover = "cloud",
	glide = "feather", noclip = "ghost", phase = "ghost", walkspeed = "gauge", speed = "gauge", sprint = "fastforward",
	run = "fastforward", jumppower = "arrowup", highjump = "arrowup", infjump = "infinity", infinitejump = "infinity", stamina = "battery",
	energy = "batterycharging", mana = "droplet", chakra = "aperture", haki = "shieldcheck", buso = "shield", busohaki = "shield",
	enhancement = "shieldcheck", ken = "eye", kenhaki = "eye", observation = "eye", instinct = "eye", instinctv2 = "eye",
	conqueror = "crown", haoshoku = "crown", v3 = "sparkles", v4 = "crown", racev4 = "crown", gear = "cog",
	trial = "trophy", temple = "landmark", fullmoon = "moon", mirage = "sparkles", mirageisland = "compass",
	fruit = "apple", devilfruit = "sparkles", bloxfruit = "sparkles", fruits = "boxes", stock = "shoppingbag", fruitstock = "shoppingbag",
	notifier = "bellring", fruitnotifier = "bellring", sniperfruit = "crosshair", randomfruit = "dice5", gacha = "dice5", spin = "refreshcw",
	roll = "dice1", eat = "cake", storefruit = "archive", dropfruit = "download", kitsune = "flame", dragon = "flame",
	leopard = "zap", dough = "circle", venom = "droplet", shadow = "moon", spirit = "ghost", control = "aperture",
	mammoth = "mountain", trex = "bone", gravity = "globe", blizzard = "cloudsnow", pain = "heart", rumble = "cloudlightning",
	portal = "aperture", phoenix = "flame", sound = "music", spider = "share2", love = "heart", buddha = "sun",
	quake = "activity", magma = "flame", ghostfruit = "ghost", barrier = "shield", rubber = "circle", light = "sun",
	diamondfruit = "diamond", dark = "moon", sand = "hourglass", ice = "snowflake", falcon = "feather", flamefruit = "flame",
	spike = "triangle", smoke = "cloud", bombfruit = "bomb", spring = "repeat", chop = "scissors", bladefruit = "sword",
	rocketfruit = "rocket", fire = "flame", water = "droplet", earth = "mountain", lightning = "zap", thunder = "cloudlightning",
	storm = "cloudrain", tornado = "wind", blizzard2 = "snowflake", frost = "snowflake", solar = "sun", lunar = "moon",
	void = "circle", cosmic = "sparkles", starlight = "star", sea = "anchor", ocean = "anchor", boat = "anchor",
	ship = "anchor", yacht = "anchor", submarine = "compass", seabeast = "skull", sb = "skull", terrorshark = "skull",
	shark = "skull", leviathan = "skull", piranha = "skull", seaknight = "shield", ghostship = "ghost", kraken = "anchor",
	island = "map", archipelago = "map", castle = "landmark", mansion = "home", cafe = "coffee", hydra = "skull",
	tiki = "flame", haunted = "ghost", prison = "lock", colosseum = "trophy", skylands = "cloud", underwater = "droplet",
	raid = "flame", dungeon = "skull", chip = "cpu", microchip = "cpu", factory = "building", pirate = "flag",
	marine = "anchor", bounty = "dollarsign", honor = "medal", valor = "award",
	farm = "shovel", autofarm = "shovel", grind = "repeat", autogrind = "repeat", level = "trendingup", autolevel = "trendingup",
	exp = "star", xp = "star", mastery = "award", automastery = "award", quest = "clipboard", autoquest = "clipboard",
	mission = "flag", task = "checksquare", npc = "user", boss = "skull", autoboss = "skull", elite = "crown",
	elitehunter = "crosshair", miniboss = "skull", mob = "users", enemy = "skull", monster = "skull", spawn = "mappin",
	respawn = "refreshccw", chest = "package", autochest = "package", treasure = "gem", berry = "heart", beli = "coins",
	money = "coins", cash = "dollarsign", currency = "coins", coin = "coins", gold = "coins", silver = "coins",
	gem2 = "gem", gems = "gem", jewel = "diamond", crystal = "diamond", shard = "diamond", fragment = "puzzle",
	fragments = "puzzle", frag = "puzzle", ectoplasm = "ghost", bones = "bone", cocoa = "coffee", candy = "gift",
	confetti = "sparkles", scrap = "wrench", leather = "shield", wings = "feather", scale2 = "layers", mirror = "aperture",
	chalice = "cup", godchalice = "crown", fist = "hand", torch = "flame", key2 = "key", saberkey = "key",
	honey = "droplet", pollen = "sparkles", bee = "bug", hive = "hexagon", field = "leaf", convert = "recycle",
	bag = "backpack", inventory = "backpack", items = "boxes", item = "box", drop = "download", loot = "gift",
	pickup = "magnet", collect = "magnet", autocollect = "magnet", vacuum = "magnet", sell = "dollarsign", autosell = "dollarsign",
	buy = "shoppingcart", autobuy = "shoppingcart", shop = "shoppingbag", store = "shoppingbag", merchant = "briefcase",
	dealer = "briefcase", trade = "share", trading = "share", value = "scale", calculator2 = "calculator", bank = "piggybank",
	esp = "eye", playeresp = "users", chestesp = "package", fruitesp = "sparkles", bossesp = "skull", npcesp = "user",
	islandesp = "mappin", floweresp = "leaf", chams = "eye", box2d = "box", box3d = "boxes", tracer = "navigation",
	tracers = "navigation", skeleton = "bone", nametag = "tag", healthbar = "heart", hp = "heart", distance = "ruler",
	radar = "scan", scanner = "scan", detector = "radio", sonar = "radio", tracker = "compass", finder = "search",
	waypoint = "mappin", beacon = "radio", location = "mappin", pos = "mappin", coords = "compass", minimap = "map",
	world = "globe", region = "globe", server = "server", servers = "server", serverhop = "shuffle", hop = "shuffle",
	rejoin = "rotatecw", lowserver = "signal", ping = "wifi", latency = "activity", fps = "gauge", fpsboost = "zap",
	boost = "rocket", optimize = "sliders", potato = "cpu", lowgfx = "minimize", texture = "image", render = "monitor",
	camera2 = "camera", freecam = "video", spectate = "eye", spectator = "eye", xray = "scan", fullbright = "sun",
	bright = "sun", light2 = "lightbulb", night = "moon", day = "sun", weather = "cloud", fog = "cloud",
	nofog = "eye", tp = "navigation", teleport = "navigation", teleports = "map", warp = "send", blink = "zap",
	tween = "navigation", walkto = "mappin", pathfind = "compass",
	antiban = "shieldcheck", bypass = "unlock", safe = "shieldcheck", safemode = "shield", protect = "shieldcheck",
	security = "lock", anti = "ban", antiafk = "clock", afk = "coffee", idlekick = "clock", godmode = "heart",
	heal = "heart", autoheal = "heart", regen = "pluscircle", invisible = "eyeoff", invis = "eyeoff", hide = "eyeoff",
	show = "eye", stealth = "ghost", webhook = "link", discord = "messagecircle", notify = "bell", notification = "bell",
	alert = "alerttriangle", warning = "alerttriangle", error = "xcircle", danger = "alertoctagon", success = "checkcircle",
	ok = "check", cancel = "x", close = "x", remove = "trash2", delete = "trash", clear = "trash2",
	reset = "rotateccw", refresh = "refreshcw", sync = "refreshcw", save2 = "save", load = "folderopen", folder2 = "folder",
	file2 = "file", script = "filecode", lua = "code", executor = "terminal", console = "terminal", cmd = "command",
	inject = "plug", execute = "play", runscript = "play", stop = "stopcircle", toggle = "toggleright", switch = "toggleleft",
	slider = "sliders", keybind = "keyboard", hotkey = "keyboard", bind = "keyboard", macro = "repeat", auto = "bot",
	ai = "bot", smart = "lightbulb", vip = "crown", premium = "gem", pro = "award", admin = "shieldalert",
	owner = "crown", dev = "code2", player = "user", profile = "contact", friend = "userplus", friends = "users",
	verified = "usercheck", team = "users", crew = "flag", party = "users", chat = "messagesquare", msg = "mail",
	voice = "mic", audio = "volume2", sfx = "speaker", sound2 = "volume", mute = "volumex", record = "video",
	movie = "film", photo = "image", art = "palette", color = "palette", theme = "brush", ui = "layout",
	window = "monitor", mobile = "smartphone", pc = "monitor", controller = "gamepad2", game = "gamepad",
}

local function normalizeIconKey(name)
	local s = string.lower(tostring(name or ""))
	s = string.gsub(s, "[%s_%-%.%/]+", "")
	s = string.gsub(s, "&", "")
	return s
end

local function formatAssetVal(val)
	if type(val) == "number" then
		return "rbxassetid://" .. tostring(val)
	end
	local s = tostring(val or "")
	if string.match(s, "^%d+$") then
		return "rbxassetid://" .. s
	end
	return s
end

local function resolveIcon(iconNameOrAsset)
	if type(iconNameOrAsset) == "number" then
		return formatAssetVal(iconNameOrAsset)
	end
	if typeof(iconNameOrAsset) == "string" then
		if string.match(iconNameOrAsset, "^rbxassetid://")
			or string.match(iconNameOrAsset, "^rbxasset://")
			or string.match(iconNameOrAsset, "^rbxthumb://")
			or string.match(iconNameOrAsset, "^http") then
			return iconNameOrAsset
		end
		if string.match(iconNameOrAsset, "^%d+$") then
			return "rbxassetid://" .. iconNameOrAsset
		end
		local key = normalizeIconKey(iconNameOrAsset)
		if IconRegistry[key] then
			return formatAssetVal(IconRegistry[key])
		end
		local mapped = IconAliases[key]
		if mapped and IconRegistry[mapped] then
			return formatAssetVal(IconRegistry[mapped])
		end
	end
	return formatAssetVal(IconRegistry.compass)
end

function TefeciUI:RegisterIcon(name, assetId)
	local key = normalizeIconKey(name)
	if key ~= "" and assetId ~= nil and tostring(assetId) ~= "" then
		IconRegistry[key] = formatAssetVal(assetId)
	end
end

function TefeciUI:RegisterIcons(iconMap)
	if type(iconMap) == "table" then
		for k, v in pairs(iconMap) do
			self:RegisterIcon(k, v)
		end
	end
end

function TefeciUI:GetIconNames()
	local seen = {}
	local names = {}
	for k in pairs(IconRegistry) do
		if not seen[k] then
			seen[k] = true
			table.insert(names, k)
		end
	end
	for k in pairs(IconAliases) do
		if not seen[k] then
			seen[k] = true
			table.insert(names, k)
		end
	end
	table.sort(names)
	return names
end

function TefeciUI:GetIconCount()
	return #self:GetIconNames()
end

function TefeciUI:SearchIcons(query, maxResults)
	local q = normalizeIconKey(query)
	local limit = tonumber(maxResults) or 60
	local results = {}
	for _, name in ipairs(self:GetIconNames()) do
		if q == "" or string.find(name, q, 1, true) then
			table.insert(results, name)
			if #results >= limit then
				break
			end
		end
	end
	return results
end

function TefeciUI:LoadLucidePack(customJsonUrl)
	local url = tostring(customJsonUrl or "https://raw.githubusercontent.com/Footagesus/Icons/main/lucide/dist/Icons.json")
	local ok, added = pcall(function()
		local raw = game:HttpGet(url)
		local decoded = HttpService:JSONDecode(raw)
		local count = 0
		if type(decoded) == "table" then
			for k, v in pairs(decoded) do
				local key = normalizeIconKey(k)
				if key ~= "" and v ~= nil then
					IconRegistry[key] = formatAssetVal(v)
					count = count + 1
				end
			end
		end
		return count
	end)
	return ok and added or 0
end

TefeciUI.Icons = IconRegistry

local function safeParent()
	if type(gethui) == "function" then
		local h = safeCall(gethui)
		if h then
			return h
		end
	end
	local okC = pcall(function()
		local f = Instance.new("Folder")
		f.Name = "_TEFECI_UI_Check"
		f.Parent = CoreGui
		f:Destroy()
	end)
	return okC and CoreGui or PG
end

local function addInkStroke(target, thickness)
	local st = Instance.new("UIStroke")
	st.Color = Palette.Ink
	st.Thickness = thickness or 2
	st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	st.LineJoinMode = Enum.LineJoinMode.Round
	st.Parent = target
	return st
end

local function addTopHighlight(card, zIdx, insetX)
	local rim = Instance.new("Frame")
	rim.Name = "CartoonRim"
	rim.Size = UDim2.new(1, -(insetX or 16), 0, 1)
	rim.Position = UDim2.new(0, math.floor((insetX or 16) * 0.5), 0, 1)
	rim.BackgroundColor3 = Palette.TopRim
	rim.BackgroundTransparency = 0.44
	rim.BorderSizePixel = 0
	rim.ZIndex = zIdx or 60
	rim.Parent = card
	return rim
end

local function addCardShadow(card, cornerRadius, zIdx)
	local sh = Instance.new("Frame")
	sh.Name = "CardShadow"
	sh.Size = UDim2.new(1, 0, 1, 3)
	sh.Position = UDim2.new(0, 0, 0, 2)
	sh.BackgroundColor3 = Palette.Shadow
	sh.BackgroundTransparency = 0.40
	sh.BorderSizePixel = 0
	sh.ZIndex = math.max((zIdx or 60) - 1, 1)
	sh.Parent = card
	Instance.new("UICorner", sh).CornerRadius = UDim.new(0, cornerRadius or 9)
	return sh
end

local function addSubtleGradient(target, rotation, topBoost, bottomShade)
	local grad = Instance.new("UIGradient")
	grad.Rotation = rotation or 90
	grad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0.0, Color3.fromRGB(topBoost or 255, topBoost or 255, topBoost or 255)),
		ColorSequenceKeypoint.new(1.0, Color3.fromRGB(bottomShade or 218, bottomShade or 224, bottomShade or 236)),
	})
	grad.Parent = target
	return grad
end

local function createIconSlot(parentGuiObj, iconName, slotPx, posUDim2, color3, bgColor, zIdx, keepFullColor)
	local px = slotPx or 24
	local half = math.floor(px * 0.5)
	local baseZ = zIdx or (parentGuiObj.ZIndex or 60)

	local slot = Instance.new("Frame")
	slot.Name = "IconSlot"
	slot.Size = UDim2.new(0, px, 0, px)
	slot.AnchorPoint = Vector2.new(0.5, 0.5)
	slot.Position = UDim2.new(
		posUDim2.X.Scale,
		posUDim2.X.Offset + half,
		posUDim2.Y.Scale,
		posUDim2.Y.Offset + half
	)
	slot.BackgroundColor3 = bgColor or Palette.SlotBg
	slot.BorderSizePixel = 0
	slot.ClipsDescendants = true
	slot.ZIndex = baseZ
	slot.Parent = parentGuiObj
	Instance.new("UICorner", slot).CornerRadius = UDim.new(0, 6)
	addInkStroke(slot, 1.5)

	local slotScale = Instance.new("UIScale")
	slotScale.Scale = 1
	slotScale.Parent = slot

	local padPx = keepFullColor and 3 or 5
	local iconPx = math.max(px - (padPx * 2), 11)
	local img = Instance.new("ImageLabel")
	img.Name = "CartoonIcon"
	img.Size = UDim2.new(0, iconPx, 0, iconPx)
	img.AnchorPoint = Vector2.new(0.5, 0.5)
	img.Position = UDim2.new(0.5, 0, 0.5, 0)
	img.BackgroundTransparency = 1
	img.BorderSizePixel = 0
	img.Image = resolveIcon(iconName)
	img.ImageColor3 = keepFullColor and Color3.new(1, 1, 1) or (color3 or Palette.Text)
	img.ScaleType = Enum.ScaleType.Fit
	img.ZIndex = baseZ
	img.Parent = slot
	if keepFullColor then
		Instance.new("UICorner", img).CornerRadius = UDim.new(0, 4)
	end

	return slot, img, slotScale
end

local function makeDraggable(handle, target, conns, onClickCallback, onReleaseCallback, onDragMoveCallback)
	local dragging = false
	local dragStart = nil
	local startPos = nil
	local movedDistance = 0
	local activeTween = nil

	table.insert(conns, handle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = target.Position
			movedDistance = 0
		end
	end))

	table.insert(conns, UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = input.Position - dragStart
			movedDistance = math.max(movedDistance, delta.Magnitude)
			local goal = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
			if activeTween then
				activeTween:Cancel()
			end
			if target and target.Parent then
				activeTween = TweenService:Create(target, TweenInfo.new(0.05, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = goal })
				activeTween:Play()
			end
			if type(onDragMoveCallback) == "function" then
				pcall(onDragMoveCallback)
			end
		end
	end))

	table.insert(conns, UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			if dragging then
				dragging = false
				if movedDistance < 6 and type(onClickCallback) == "function" then
					pcall(onClickCallback)
				elseif type(onReleaseCallback) == "function" then
					pcall(onReleaseCallback)
				end
			end
		end
	end))
end

local function toneColor(tone)
	if tone == "ok" or tone == "green" then
		return Palette.Green
	elseif tone == "err" or tone == "red" then
		return Palette.Red
	elseif tone == "warn" or tone == "yellow" then
		return Palette.Yellow
	end
	return Palette.Accent
end

local function toneFill(tone)
	if tone == "ok" or tone == "green" then
		return Palette.GreenDeep
	elseif tone == "err" or tone == "red" then
		return Palette.RedDeep
	elseif tone == "warn" or tone == "yellow" then
		return Palette.YellowDeep
	end
	return Palette.AccentDeep
end

function TefeciUI:CreateWindow(opts)
	opts = type(opts) == "table" and opts or {}
	local winTitle = tostring(opts.Title or "TEFECI HUB")
	local winSub = tostring(opts.Subtitle or "Cartoon AAA • 1140+ Icons")
	local baseW = tonumber(opts.Width) or 650
	local baseH = tonumber(opts.Height) or 420
	local preservePos = opts.PreservePosition ~= false
	local edgeSnap = opts.EdgeSnap ~= false
	local soundEnabled = opts.Sound ~= false
	local hoverSoundEnabled = opts.HoverSound ~= false
	local soundMasterVol = tonumber(opts.SoundVolume) or 1
	local notifyPosMode = tostring(opts.NotifyPosition or "BottomRight")
	local playIntroOnStart = opts.IntroVideo ~= false
	local introVideoUrl = tostring(opts.IntroVideoUrl or DEFAULT_VIDEO_URL)
	local introLogoUrl = tostring(opts.LogoUrl or DEFAULT_LOGO_URL)
	local introMaxDur = math.max(tonumber(opts.IntroMaxDuration) or 8, 1.5)
	local toggleKeyCode = (typeof(opts.ToggleKey) == "EnumItem" and opts.ToggleKey) or Enum.KeyCode[tostring(opts.ToggleKey or "RightShift")] or Enum.KeyCode.RightShift

	if opts.Theme and Themes[tostring(opts.Theme)] then
		local t = Themes[tostring(opts.Theme)]
		Palette.Accent = t.Accent
		Palette.AccentBright = t.AccentBright
		Palette.AccentDeep = t.AccentDeep
	end

	local resolvedLogoAsset = formatAssetVal(IconRegistry.crown)
	local hasCustomLogo = false
	task.spawn(function()
		local customLogo = loadRemoteAsset(introLogoUrl, "tefeci_logo_1796378913184.png", nil)
		if customLogo then
			resolvedLogoAsset = customLogo
			hasCustomLogo = true
			TefeciUI:RegisterIcon("logo", customLogo)
			TefeciUI:RegisterIcon("hub", customLogo)
			TefeciUI:RegisterIcon("tefeci", customLogo)
		end
	end)

	local parentGui = safeParent()
	local old = parentGui and parentGui:FindFirstChild("TEFECI_UI_Root")
	local prevMainPos = nil
	local prevLeftPos = nil
	if old then
		local oldMain = old:FindFirstChild("MainWindow")
		if oldMain and oldMain:IsA("Frame") then
			prevMainPos = oldMain.Position
		end
		local oldLeft = old:FindFirstChild("DraggableLeftHubButton")
		if oldLeft and oldLeft:IsA("GuiObject") then
			prevLeftPos = oldLeft.Position
		end
		pcall(function() old:Destroy() end)
	end

	local sg = Instance.new("ScreenGui")
	sg.Name = "TEFECI_UI_Root"
	sg.ResetOnSpawn = false
	sg.DisplayOrder = 1000
	sg.IgnoreGuiInset = true
	sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	sg.Parent = parentGui

	local conns = {}
	local tweens = {}
	local animatedBorders = {}
	local destroyed = false
	local isOpen = true
	local closeAllDropdowns = nil

	local soundFolder = Instance.new("Folder")
	soundFolder.Name = "CartoonSFX"
	soundFolder.Parent = sg

	local soundCache = {}
	local function getOrCreateSound(presetName)
		local preset = SoundPresets[presetName] or SoundPresets.click
		if not preset then
			return nil, nil
		end
		local snd = soundCache[presetName]
		if not snd or not snd.Parent then
			snd = Instance.new("Sound")
			snd.Name = "SFX_" .. tostring(presetName)
			snd.SoundId = preset.Id
			snd.Parent = soundFolder
			soundCache[presetName] = snd
		end
		return snd, preset
	end

	task.spawn(function()
		local toPreload = {}
		for key in pairs(SoundPresets) do
			local s = getOrCreateSound(key)
			if s then
				table.insert(toPreload, s)
			end
		end
		if #toPreload > 0 then
			pcall(function()
				ContentProvider:PreloadAsync(toPreload)
			end)
		end
	end)

	local lastHoverSfx = 0
	local function playSound(presetName)
		if destroyed or not soundEnabled then
			return
		end
		if presetName == "hover" then
			if not hoverSoundEnabled then
				return
			end
			local now = os.clock()
			if now - lastHoverSfx < 0.06 then
				return
			end
			lastHoverSfx = now
		end

		local snd, preset = getOrCreateSound(presetName)
		if not snd or not preset then
			return
		end

		if not snd.IsLoaded and preset.Fallback and snd.SoundId ~= preset.Fallback then
			task.delay(0.15, function()
				if snd and snd.Parent and not snd.IsLoaded then
					snd.SoundId = preset.Fallback
				end
			end)
		end

		snd.PlaybackSpeed = (preset.Pitch or 1.05) + (math.random(-2, 2) * 0.01)
		snd.Volume = math.clamp((preset.Volume or 0.52) * soundMasterVol, 0, 2)
		pcall(function()
			if type(SoundService.PlayLocalSound) == "function" then
				SoundService:PlayLocalSound(snd)
			else
				snd.TimePosition = 0
				snd:Play()
			end
		end)
	end

	local function addAnimatedBorder(target, cornerRadius, colorA, colorB, speed, zIdx)
		local rimFrame = Instance.new("Frame")
		rimFrame.Name = "AnimatedCartoonBorder"
		rimFrame.Size = UDim2.new(1, -2, 1, -2)
		rimFrame.Position = UDim2.new(0, 1, 0, 1)
		rimFrame.BackgroundTransparency = 1
		rimFrame.BorderSizePixel = 0
		rimFrame.ZIndex = zIdx or ((target.ZIndex or 50) + 1)
		rimFrame.Parent = target
		Instance.new("UICorner", rimFrame).CornerRadius = UDim.new(0, math.max((cornerRadius or 10) - 1, 2))

		local st = Instance.new("UIStroke")
		st.Color = Color3.new(1, 1, 1)
		st.Thickness = 1.6
		st.Transparency = 0.16
		st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		st.LineJoinMode = Enum.LineJoinMode.Round
		st.Parent = rimFrame

		local c1 = colorA or Palette.AccentBright
		local c2 = colorB or Palette.AccentDeep
		local grad = Instance.new("UIGradient")
		grad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.0, c1),
			ColorSequenceKeypoint.new(0.35, Palette.Text),
			ColorSequenceKeypoint.new(0.65, c2),
			ColorSequenceKeypoint.new(1.0, c1),
		})
		grad.Rotation = 0
		grad.Parent = st

		local entry = {
			Gradient = grad,
			Stroke = st,
			Frame = rimFrame,
			Speed = tonumber(speed) or 95,
			Active = true,
		}
		table.insert(animatedBorders, entry)
		return entry
	end

	local function setAnimatedBorderColors(entry, c1, c2)
		if entry and entry.Gradient and entry.Gradient.Parent then
			entry.Gradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0.0, c1),
				ColorSequenceKeypoint.new(0.35, Palette.Text),
				ColorSequenceKeypoint.new(0.65, c2),
				ColorSequenceKeypoint.new(1.0, c1),
			})
		end
	end

	local function anim(obj, info, props)
		if destroyed or not obj or not obj.Parent then
			return nil
		end
		local tw = TweenService:Create(obj, info, props)
		table.insert(tweens, tw)
		tw.Completed:Once(function()
			local idx = table.find(tweens, tw)
			if idx then
				table.remove(tweens, idx)
			end
		end)
		tw:Play()
		return tw
	end

	local function bindHover(obj, normalColor, hoverColor, slotScale, withHoverTick)
		table.insert(conns, obj.MouseEnter:Connect(function()
			if withHoverTick then
				playSound("hover")
			end
			anim(obj, TweenInfo.new(0.11, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundColor3 = hoverColor })
			if slotScale then
				anim(slotScale, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.08 })
			end
		end))
		table.insert(conns, obj.MouseLeave:Connect(function()
			anim(obj, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundColor3 = normalColor })
			if slotScale then
				anim(slotScale, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.0 })
			end
		end))
	end

	local notifBox = Instance.new("Frame")
	notifBox.Name = "NotifStack"
	notifBox.Size = UDim2.new(0, 315, 1, -28)
	notifBox.BackgroundTransparency = 1
	notifBox.ZIndex = 700
	notifBox.Parent = sg

	local notifLayout = Instance.new("UIListLayout")
	notifLayout.Padding = UDim.new(0, 8)
	notifLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
	notifLayout.SortOrder = Enum.SortOrder.LayoutOrder
	notifLayout.Parent = notifBox

	local function applyNotifAnchor(mode)
		local isTop = string.lower(tostring(mode or "")) == "topright"
		if isTop then
			notifBox.AnchorPoint = Vector2.new(1, 0)
			notifBox.Position = UDim2.new(1, -14, 0, 14)
			notifLayout.VerticalAlignment = Enum.VerticalAlignment.Top
		else
			notifBox.AnchorPoint = Vector2.new(1, 1)
			notifBox.Position = UDim2.new(1, -14, 1, -14)
			notifLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
		end
	end
	applyNotifAnchor(notifyPosMode)

	local function formatHubBtnText(openState)
		return "TEFECI HUB  " .. (openState and "• OPEN" or "• CLOSED")
	end

	local leftBtn = Instance.new("TextButton")
	leftBtn.Name = "DraggableLeftHubButton"
	leftBtn.Size = UDim2.new(0, 198, 0, 38)
	leftBtn.Position = (preservePos and prevLeftPos) or UDim2.new(0, 14, 0.5, -19)
	leftBtn.BackgroundColor3 = Palette.AccentDeep
	leftBtn.BorderSizePixel = 0
	leftBtn.Text = ""
	leftBtn.AutoButtonColor = false
	leftBtn.Visible = not playIntroOnStart
	leftBtn.ZIndex = 120
	leftBtn.Parent = sg
	Instance.new("UICorner", leftBtn).CornerRadius = UDim.new(0, 10)
	addInkStroke(leftBtn, 2.2)
	addTopHighlight(leftBtn, 121, 18)
	addSubtleGradient(leftBtn, 90, 255, 205)
	local leftBtnBorder = addAnimatedBorder(leftBtn, 10, Palette.AccentBright, Palette.Green, 110, 122)

	local _, leftLogoImg = createIconSlot(leftBtn, opts.Icon or "logo", 24, UDim2.new(0, 8, 0.5, -12), Palette.AccentBright, Palette.SlotBg, 121, hasCustomLogo)

	local leftBtnLbl = Instance.new("TextLabel")
	leftBtnLbl.Size = UDim2.new(1, -46, 1, 0)
	leftBtnLbl.Position = UDim2.new(0, 40, 0, 0)
	leftBtnLbl.BackgroundTransparency = 1
	leftBtnLbl.ClipsDescendants = true
	leftBtnLbl.Font = Fonts.Bold
	leftBtnLbl.TextSize = 11
	leftBtnLbl.TextXAlignment = Enum.TextXAlignment.Left
	leftBtnLbl.TextTruncate = Enum.TextTruncate.AtEnd
	leftBtnLbl.Text = formatHubBtnText(true)
	leftBtnLbl.TextColor3 = Palette.Text
	leftBtnLbl.ZIndex = 121
	leftBtnLbl.Parent = leftBtn

	local function snapLeftButton()
		if not edgeSnap or destroyed or not leftBtn or not leftBtn.Parent or not leftBtn.Visible then
			return
		end
		local cam = Workspace.CurrentCamera
		local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
		local btnW = math.max(leftBtn.AbsoluteSize.X, 198)
		local btnH = math.max(leftBtn.AbsoluteSize.Y, 38)
		local centerX = leftBtn.AbsolutePosition.X + (btnW * 0.5)
		local snapX = (centerX <= vp.X * 0.5) and 14 or math.max(14, vp.X - btnW - 14)
		local clampedY = math.clamp(leftBtn.AbsolutePosition.Y, 14, math.max(14, vp.Y - btnH - 14))
		anim(leftBtn, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
			Position = UDim2.new(0, snapX, 0, clampedY),
		})
	end

	local main = Instance.new("Frame")
	main.Name = "MainWindow"
	main.Size = UDim2.new(0, baseW, 0, baseH)
	main.AnchorPoint = Vector2.new(0.5, 0.5)
	local restPos = (preservePos and prevMainPos) or UDim2.new(0.5, 0, 0.5, 0)
	main.Position = restPos
	main.BackgroundColor3 = Palette.Bg
	main.BorderSizePixel = 0
	main.ClipsDescendants = true
	main.Visible = not playIntroOnStart
	main.ZIndex = 50
	main.Parent = sg
	Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)
	addInkStroke(main, 2.6)
	local mainBorder = addAnimatedBorder(main, 14, Palette.AccentBright, Palette.AccentDeep, 65, 52)

	local mainScale = Instance.new("UIScale")
	mainScale.Scale = 1
	mainScale.Parent = main

	local function recalcScale()
		if destroyed then
			return
		end
		local cam = Workspace.CurrentCamera
		local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
		local sW = (vp.X - 24) / baseW
		local sH = (vp.Y - 24) / baseH
		local fit = math.clamp(math.min(sW, sH, 1.05), 0.56, 1.05)
		mainScale:SetAttribute("Fit", fit)
		if isOpen and main.Visible then
			mainScale.Scale = fit
		end
		snapLeftButton()
		if type(closeAllDropdowns) == "function" then
			pcall(closeAllDropdowns)
		end
	end
	recalcScale()

	local camConn = nil
	local function bindCamera()
		if camConn then
			camConn:Disconnect()
			camConn = nil
		end
		local cam = Workspace.CurrentCamera
		if cam then
			camConn = cam:GetPropertyChangedSignal("ViewportSize"):Connect(recalcScale)
			table.insert(conns, camConn)
		end
	end
	bindCamera()
	table.insert(conns, Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
		bindCamera()
		recalcScale()
	end))

	local function revealHubEntrance()
		if destroyed then
			return
		end
		isOpen = true
		leftBtn.Visible = true
		main.Visible = true
		leftBtnLbl.Text = formatHubBtnText(true)
		snapLeftButton()

		local fit = mainScale:GetAttribute("Fit") or 1
		mainScale.Scale = math.max(fit * 0.85, 0.25)
		main.Position = UDim2.new(restPos.X.Scale, restPos.X.Offset, restPos.Y.Scale, restPos.Y.Offset + 16)
		anim(mainScale, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = fit })
		anim(main, TweenInfo.new(0.26, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Position = restPos })
	end

	local function setOpen(state)
		if destroyed then
			return
		end
		if type(closeAllDropdowns) == "function" then
			pcall(closeAllDropdowns)
		end
		isOpen = state
		leftBtnLbl.Text = formatHubBtnText(isOpen)
		local fit = mainScale:GetAttribute("Fit") or 1
		local curPos = main.Position
		if isOpen then
			main.Visible = true
			mainScale.Scale = math.max(fit * 0.86, 0.25)
			main.Position = UDim2.new(curPos.X.Scale, curPos.X.Offset, curPos.Y.Scale, curPos.Y.Offset + 12)
			anim(mainScale, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = fit })
			anim(main, TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Position = curPos })
			anim(leftBtn, TweenInfo.new(0.16), { BackgroundColor3 = Palette.AccentDeep })
			setAnimatedBorderColors(leftBtnBorder, Palette.AccentBright, Palette.Green)
		else
			anim(mainScale, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Scale = math.max(fit * 0.88, 0.2) })
			local twOut = anim(main, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
				Position = UDim2.new(curPos.X.Scale, curPos.X.Offset, curPos.Y.Scale, curPos.Y.Offset + 12),
			})
			anim(leftBtn, TweenInfo.new(0.16), { BackgroundColor3 = Palette.Card })
			setAnimatedBorderColors(leftBtnBorder, Palette.Yellow, Palette.Red)
			if twOut then
				twOut.Completed:Once(function()
					if not destroyed and not isOpen then
						main.Visible = false
						main.Position = curPos
					end
				end)
			else
				main.Visible = false
				main.Position = curPos
			end
		end
	end

	makeDraggable(leftBtn, leftBtn, conns, function()
		playSound("click")
		anim(leftBtn, TweenInfo.new(0.07), { BackgroundColor3 = Palette.CardAlt })
		task.delay(0.08, function()
			anim(leftBtn, TweenInfo.new(0.12), { BackgroundColor3 = isOpen and Palette.AccentDeep or Palette.Card })
		end)
		setOpen(not isOpen)
	end, snapLeftButton)

	table.insert(conns, UserInputService.InputBegan:Connect(function(inp, gp)
		if destroyed or gp or inp.UserInputType ~= Enum.UserInputType.Keyboard then
			return
		end
		if inp.KeyCode == toggleKeyCode and leftBtn.Visible then
			playSound("click")
			setOpen(not isOpen)
		end
	end))

	local topBar = Instance.new("Frame")
	topBar.Name = "TopBar"
	topBar.Size = UDim2.new(1, -16, 0, 46)
	topBar.Position = UDim2.new(0, 8, 0, 8)
	topBar.BackgroundColor3 = Palette.Panel
	topBar.BorderSizePixel = 0
	topBar.ZIndex = 55
	topBar.Parent = main
	Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 10)
	addInkStroke(topBar, 2.2)
	addTopHighlight(topBar, 56, 16)
	addSubtleGradient(topBar, 90, 255, 224)

	local _, topLogoImg = createIconSlot(topBar, opts.Icon or "logo", 30, UDim2.new(0, 9, 0.5, -15), Palette.AccentBright, Palette.Card, 56, hasCustomLogo)

	task.spawn(function()
		for _ = 1, 30 do
			if destroyed then
				return
			end
			if hasCustomLogo and resolvedLogoAsset then
				if topLogoImg and topLogoImg.Parent then
					topLogoImg.Image = resolvedLogoAsset
					topLogoImg.ImageColor3 = Color3.new(1, 1, 1)
				end
				if leftLogoImg and leftLogoImg.Parent then
					leftLogoImg.Image = resolvedLogoAsset
					leftLogoImg.ImageColor3 = Color3.new(1, 1, 1)
				end
				break
			end
			task.wait(0.15)
		end
	end)

	local titleLbl = Instance.new("TextLabel")
	titleLbl.Size = UDim2.new(1, -296, 0, 20)
	titleLbl.Position = UDim2.new(0, 48, 0, 6)
	titleLbl.BackgroundTransparency = 1
	titleLbl.ClipsDescendants = true
	titleLbl.Font = Fonts.Bold
	titleLbl.TextSize = 13
	titleLbl.TextXAlignment = Enum.TextXAlignment.Left
	titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
	titleLbl.Text = winTitle
	titleLbl.TextColor3 = Palette.Text
	titleLbl.ZIndex = 56
	titleLbl.Parent = topBar

	local subLbl = Instance.new("TextLabel")
	subLbl.Size = UDim2.new(1, -296, 0, 14)
	subLbl.Position = UDim2.new(0, 48, 0, 25)
	subLbl.BackgroundTransparency = 1
	subLbl.ClipsDescendants = true
	subLbl.Font = Fonts.UI
	subLbl.TextSize = 10
	subLbl.TextXAlignment = Enum.TextXAlignment.Left
	subLbl.TextTruncate = Enum.TextTruncate.AtEnd
	subLbl.Text = winSub
	subLbl.TextColor3 = Palette.SubText
	subLbl.ZIndex = 56
	subLbl.Parent = topBar

	local statusPill = Instance.new("TextLabel")
	statusPill.Name = "StatusPill"
	statusPill.Size = UDim2.new(0, 134, 0, 26)
	statusPill.Position = UDim2.new(1, -240, 0.5, -13)
	statusPill.BackgroundColor3 = toneFill("ok")
	statusPill.BorderSizePixel = 0
	statusPill.ClipsDescendants = true
	statusPill.Font = Fonts.Bold
	statusPill.TextSize = 10
	statusPill.Text = "READY • 60 FPS"
	statusPill.TextColor3 = Palette.Text
	statusPill.ZIndex = 56
	statusPill.Parent = topBar
	Instance.new("UICorner", statusPill).CornerRadius = UDim.new(0, 7)
	addInkStroke(statusPill, 2)
	local pillBorder = addAnimatedBorder(statusPill, 7, Palette.Green, Palette.AccentBright, 120, 57)

	local muteBtn = Instance.new("TextButton")
	muteBtn.Name = "MuteToggleBtn"
	muteBtn.Size = UDim2.new(0, 26, 0, 26)
	muteBtn.Position = UDim2.new(1, -100, 0.5, -13)
	muteBtn.BackgroundColor3 = Palette.CardAlt
	muteBtn.BorderSizePixel = 0
	muteBtn.Text = ""
	muteBtn.AutoButtonColor = false
	muteBtn.ZIndex = 56
	muteBtn.Parent = topBar
	Instance.new("UICorner", muteBtn).CornerRadius = UDim.new(0, 7)
	addInkStroke(muteBtn, 2)
	bindHover(muteBtn, Palette.CardAlt, Palette.CardHover, nil, true)

	local muteIcon = Instance.new("ImageLabel")
	muteIcon.Size = UDim2.new(0, 15, 0, 15)
	muteIcon.AnchorPoint = Vector2.new(0.5, 0.5)
	muteIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
	muteIcon.BackgroundTransparency = 1
	muteIcon.Image = resolveIcon(soundEnabled and "volume2" or "volumex")
	muteIcon.ImageColor3 = soundEnabled and Palette.AccentBright or Palette.SubText
	muteIcon.ScaleType = Enum.ScaleType.Fit
	muteIcon.ZIndex = 56
	muteIcon.Parent = muteBtn

	local minBtn = Instance.new("TextButton")
	minBtn.Name = "MinimizeBtn"
	minBtn.Size = UDim2.new(0, 26, 0, 26)
	minBtn.Position = UDim2.new(1, -68, 0.5, -13)
	minBtn.BackgroundColor3 = Palette.CardAlt
	minBtn.BorderSizePixel = 0
	minBtn.Text = ""
	minBtn.AutoButtonColor = false
	minBtn.ZIndex = 56
	minBtn.Parent = topBar
	Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 7)
	addInkStroke(minBtn, 2)
	bindHover(minBtn, Palette.CardAlt, Palette.CardHover, nil, true)

	local minIcon = Instance.new("ImageLabel")
	minIcon.Size = UDim2.new(0, 14, 0, 14)
	minIcon.AnchorPoint = Vector2.new(0.5, 0.5)
	minIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
	minIcon.BackgroundTransparency = 1
	minIcon.Image = resolveIcon("minus")
	minIcon.ImageColor3 = Palette.Text
	minIcon.ScaleType = Enum.ScaleType.Fit
	minIcon.ZIndex = 56
	minIcon.Parent = minBtn

	local closeBtn = Instance.new("TextButton")
	closeBtn.Name = "CloseBtn"
	closeBtn.Size = UDim2.new(0, 26, 0, 26)
	closeBtn.Position = UDim2.new(1, -36, 0.5, -13)
	closeBtn.BackgroundColor3 = Color3.fromRGB(185, 48, 52)
	closeBtn.BorderSizePixel = 0
	closeBtn.Text = ""
	closeBtn.AutoButtonColor = false
	closeBtn.ZIndex = 56
	closeBtn.Parent = topBar
	Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 7)
	addInkStroke(closeBtn, 2)
	bindHover(closeBtn, Color3.fromRGB(185, 48, 52), Color3.fromRGB(214, 62, 66), nil, true)

	local closeIcon = Instance.new("ImageLabel")
	closeIcon.Size = UDim2.new(0, 14, 0, 14)
	closeIcon.AnchorPoint = Vector2.new(0.5, 0.5)
	closeIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
	closeIcon.BackgroundTransparency = 1
	closeIcon.Image = resolveIcon("x")
	closeIcon.ImageColor3 = Palette.Text
	closeIcon.ScaleType = Enum.ScaleType.Fit
	closeIcon.ZIndex = 56
	closeIcon.Parent = closeBtn

	makeDraggable(topBar, main, conns, nil, nil, function()
		if type(closeAllDropdowns) == "function" then
			pcall(closeAllDropdowns)
		end
	end)
	table.insert(conns, muteBtn.MouseButton1Click:Connect(function()
		soundEnabled = not soundEnabled
		muteIcon.Image = resolveIcon(soundEnabled and "volume2" or "volumex")
		muteIcon.ImageColor3 = soundEnabled and Palette.AccentBright or Palette.Red
		if soundEnabled then
			playSound("toggle_on")
		end
	end))
	table.insert(conns, minBtn.MouseButton1Click:Connect(function()
		playSound("click")
		setOpen(false)
	end))
	table.insert(conns, closeBtn.MouseButton1Click:Connect(function()
		playSound("click")
		setOpen(false)
	end))

	local tabCol = Instance.new("ScrollingFrame")
	tabCol.Name = "TabSidebar"
	tabCol.Size = UDim2.new(0, 168, 1, -68)
	tabCol.Position = UDim2.new(0, 8, 0, 60)
	tabCol.BackgroundColor3 = Palette.Panel
	tabCol.BorderSizePixel = 0
	tabCol.ScrollBarThickness = 3
	tabCol.ScrollBarImageColor3 = Palette.Ink
	tabCol.CanvasSize = UDim2.new(0, 0, 0, 0)
	tabCol.AutomaticCanvasSize = Enum.AutomaticSize.Y
	tabCol.ZIndex = 55
	tabCol.Parent = main
	Instance.new("UICorner", tabCol).CornerRadius = UDim.new(0, 10)
	addInkStroke(tabCol, 2)

	local tabLayout = Instance.new("UIListLayout")
	tabLayout.Padding = UDim.new(0, 7)
	tabLayout.Parent = tabCol
	local tabPad = Instance.new("UIPadding")
	tabPad.PaddingTop = UDim.new(0, 7)
	tabPad.PaddingBottom = UDim.new(0, 7)
	tabPad.PaddingLeft = UDim.new(0, 7)
	tabPad.PaddingRight = UDim.new(0, 7)
	tabPad.Parent = tabCol

	local pageArea = Instance.new("Frame")
	pageArea.Name = "PageArea"
	pageArea.Size = UDim2.new(1, -190, 1, -68)
	pageArea.Position = UDim2.new(0, 182, 0, 60)
	pageArea.BackgroundColor3 = Palette.Panel
	pageArea.BorderSizePixel = 0
	pageArea.ClipsDescendants = true
	pageArea.ZIndex = 55
	pageArea.Parent = main
	Instance.new("UICorner", pageArea).CornerRadius = UDim.new(0, 10)
	addInkStroke(pageArea, 2)

	local activeDropdownClose = nil
	local activeDropdownTracker = nil
	closeAllDropdowns = function()
		if activeDropdownTracker then
			activeDropdownTracker:Disconnect()
			activeDropdownTracker = nil
		end
		if type(activeDropdownClose) == "function" then
			local fn = activeDropdownClose
			activeDropdownClose = nil
			pcall(fn)
		end
	end

	local dropOverlay = Instance.new("Frame")
	dropOverlay.Name = "TopDropdownOverlay"
	dropOverlay.Size = UDim2.new(1, 0, 1, 0)
	dropOverlay.BackgroundTransparency = 1
	dropOverlay.ZIndex = 500
	dropOverlay.Parent = sg

	local dropBackdrop = Instance.new("TextButton")
	dropBackdrop.Name = "DropdownBackdrop"
	dropBackdrop.Size = UDim2.new(1, 0, 1, 0)
	dropBackdrop.BackgroundTransparency = 1
	dropBackdrop.Text = ""
	dropBackdrop.AutoButtonColor = false
	dropBackdrop.Visible = false
	dropBackdrop.ZIndex = 501
	dropBackdrop.Parent = dropOverlay
	table.insert(conns, dropBackdrop.MouseButton1Click:Connect(function()
		playSound("click")
		closeAllDropdowns()
	end))

	local dropPopup = Instance.new("Frame")
	dropPopup.Name = "FloatingDropdownMenu"
	dropPopup.Size = UDim2.new(0, 220, 0, 0)
	dropPopup.BackgroundColor3 = Palette.Panel
	dropPopup.BorderSizePixel = 0
	dropPopup.ClipsDescendants = true
	dropPopup.Visible = false
	dropPopup.ZIndex = 510
	dropPopup.Parent = dropOverlay
	Instance.new("UICorner", dropPopup).CornerRadius = UDim.new(0, 9)
	addInkStroke(dropPopup, 2.2)
	addTopHighlight(dropPopup, 511, 14)
	addAnimatedBorder(dropPopup, 9, Palette.AccentBright, Palette.Green, 130, 512)

	local dropSearchBox = Instance.new("TextBox")
	dropSearchBox.Name = "DropdownSearch"
	dropSearchBox.Size = UDim2.new(1, -12, 0, 26)
	dropSearchBox.Position = UDim2.new(0, 6, 0, 6)
	dropSearchBox.BackgroundColor3 = Palette.Card
	dropSearchBox.BorderSizePixel = 0
	dropSearchBox.ClipsDescendants = true
	dropSearchBox.Font = Fonts.UI
	dropSearchBox.TextSize = 10
	dropSearchBox.Text = ""
	dropSearchBox.PlaceholderText = "Search / Filter..."
	dropSearchBox.PlaceholderColor3 = Palette.SubText
	dropSearchBox.TextColor3 = Palette.Text
	dropSearchBox.ClearTextOnFocus = false
	dropSearchBox.Visible = false
	dropSearchBox.ZIndex = 515
	dropSearchBox.Parent = dropPopup
	Instance.new("UICorner", dropSearchBox).CornerRadius = UDim.new(0, 6)
	addInkStroke(dropSearchBox, 1.5)
	local dropSearchPad = Instance.new("UIPadding")
	dropSearchPad.PaddingLeft = UDim.new(0, 8)
	dropSearchPad.PaddingRight = UDim.new(0, 8)
	dropSearchPad.Parent = dropSearchBox

	local dropScroll = Instance.new("ScrollingFrame")
	dropScroll.Name = "DropdownList"
	dropScroll.Size = UDim2.new(1, -8, 1, -10)
	dropScroll.Position = UDim2.new(0, 4, 0, 5)
	dropScroll.BackgroundTransparency = 1
	dropScroll.BorderSizePixel = 0
	dropScroll.ScrollBarThickness = 3
	dropScroll.ScrollBarImageColor3 = Palette.Ink
	dropScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
	dropScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	dropScroll.ZIndex = 514
	dropScroll.Parent = dropPopup

	local dropListLayout = Instance.new("UIListLayout")
	dropListLayout.Padding = UDim.new(0, 4)
	dropListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	dropListLayout.Parent = dropScroll

	local function getPingMs()
		local ok, ms = pcall(function()
			local net = Stats:FindFirstChild("Network")
			local ssi = net and net:FindFirstChild("ServerStatsItem")
			local dataPing = ssi and ssi:FindFirstChild("Data Ping")
			if dataPing then
				return math.floor(dataPing:GetValue() + 0.5)
			end
			return LP and math.floor(LP:GetNetworkPing() * 1000 + 0.5) or 0
		end)
		return (ok and type(ms) == "number" and ms > 0) and ms or 0
	end

	local frames, lastTick = 0, os.clock()
	table.insert(conns, RunService.RenderStepped:Connect(function(dt)
		if destroyed then
			return
		end
		local stepDt = math.min(dt or 0.016, 0.05)
		for i = #animatedBorders, 1, -1 do
			local b = animatedBorders[i]
			if not b.Gradient or not b.Gradient.Parent then
				table.remove(animatedBorders, i)
			elseif b.Active then
				b.Gradient.Rotation = (b.Gradient.Rotation + b.Speed * stepDt) % 360
			end
		end

		frames = frames + 1
		local now = os.clock()
		if now - lastTick >= 1 then
			local fps = math.floor(frames / (now - lastTick) + 0.5)
			local ping = getPingMs()
			frames = 0
			lastTick = now
			if ping > 0 then
				statusPill.Text = string.format("LIVE • %d FPS • %dms", fps, ping)
			else
				statusPill.Text = string.format("LIVE • %d FPS", fps)
			end
			local tone = fps >= 45 and "ok" or (fps >= 25 and "warn" or "err")
			statusPill.BackgroundColor3 = toneFill(tone)
			statusPill.TextColor3 = Palette.Text
			setAnimatedBorderColors(pillBorder, toneColor(tone), Palette.AccentBright)
		end
	end))

	local introPlaying = false
	local function playIntroVideoSequence(onComplete)
		if destroyed or introPlaying then
			if type(onComplete) == "function" then
				onComplete()
			end
			return
		end
		introPlaying = true

		local overlay = Instance.new("Frame")
		overlay.Name = "IntroVideoOverlay"
		overlay.Size = UDim2.new(1, 0, 1, 0)
		overlay.BackgroundColor3 = Palette.Shadow
		overlay.BackgroundTransparency = 1
		overlay.ZIndex = 900
		overlay.Parent = sg

		local card = Instance.new("Frame")
		card.Name = "IntroTheaterCard"
		card.Size = UDim2.new(0, 560, 0, 326)
		card.AnchorPoint = Vector2.new(0.5, 0.5)
		card.Position = UDim2.new(0.5, 0, 0.5, 0)
		card.BackgroundColor3 = Palette.Panel
		card.BackgroundTransparency = 1
		card.BorderSizePixel = 0
		card.ClipsDescendants = true
		card.ZIndex = 905
		card.Parent = overlay
		Instance.new("UICorner", card).CornerRadius = UDim.new(0, 16)
		local cardStroke = addInkStroke(card, 3)
		cardStroke.Transparency = 1
		local cardBorder = addAnimatedBorder(card, 16, Palette.AccentBright, Palette.Green, 110, 912)
		cardBorder.Stroke.Transparency = 1

		local cardScale = Instance.new("UIScale")
		cardScale.Scale = 0.90
		cardScale.Parent = card

		local vid = Instance.new("VideoFrame")
		vid.Name = "IntroVideoFrame"
		vid.Size = UDim2.new(1, -8, 1, -8)
		vid.Position = UDim2.new(0, 4, 0, 4)
		vid.BackgroundColor3 = Palette.Bg
		vid.BackgroundTransparency = 1
		vid.BorderSizePixel = 0
		vid.Looped = false
		vid.Volume = 0
		vid.ZIndex = 906
		vid.Parent = card
		Instance.new("UICorner", vid).CornerRadius = UDim.new(0, 12)

		local fallbackBox = Instance.new("Frame")
		fallbackBox.Name = "IntroFallbackBox"
		fallbackBox.Size = UDim2.new(1, 0, 1, 0)
		fallbackBox.BackgroundTransparency = 1
		fallbackBox.ZIndex = 907
		fallbackBox.Parent = card

		local logoHolder = Instance.new("Frame")
		logoHolder.Size = UDim2.new(0, 74, 0, 74)
		logoHolder.AnchorPoint = Vector2.new(0.5, 0.5)
		logoHolder.Position = UDim2.new(0.5, 0, 0.36, 0)
		logoHolder.BackgroundColor3 = Palette.SlotBg
		logoHolder.BackgroundTransparency = 1
		logoHolder.BorderSizePixel = 0
		logoHolder.ZIndex = 908
		logoHolder.Parent = fallbackBox
		Instance.new("UICorner", logoHolder).CornerRadius = UDim.new(0, 16)
		local logoStroke = addInkStroke(logoHolder, 2.2)
		logoStroke.Transparency = 1

		local fbLogo = Instance.new("ImageLabel")
		fbLogo.Size = UDim2.new(0, 56, 0, 56)
		fbLogo.AnchorPoint = Vector2.new(0.5, 0.5)
		fbLogo.Position = UDim2.new(0.5, 0, 0.5, 0)
		fbLogo.BackgroundTransparency = 1
		fbLogo.Image = hasCustomLogo and resolvedLogoAsset or formatAssetVal(IconRegistry.crown)
		fbLogo.ImageTransparency = 1
		fbLogo.ScaleType = Enum.ScaleType.Fit
		fbLogo.ZIndex = 909
		fbLogo.Parent = logoHolder
		Instance.new("UICorner", fbLogo).CornerRadius = UDim.new(0, 10)

		local loadLbl = Instance.new("TextLabel")
		loadLbl.Size = UDim2.new(1, -40, 0, 26)
		loadLbl.Position = UDim2.new(0, 20, 0.60, 0)
		loadLbl.BackgroundTransparency = 1
		loadLbl.Font = Fonts.Bold
		loadLbl.TextSize = 15
		loadLbl.Text = "Loading..."
		loadLbl.TextColor3 = Palette.Text
		loadLbl.TextTransparency = 1
		loadLbl.ZIndex = 909
		loadLbl.Parent = fallbackBox

		local progTrack = Instance.new("Frame")
		progTrack.Size = UDim2.new(0, 260, 0, 10)
		progTrack.AnchorPoint = Vector2.new(0.5, 0.5)
		progTrack.Position = UDim2.new(0.5, 0, 0.74, 0)
		progTrack.BackgroundColor3 = Palette.SlotBg
		progTrack.BackgroundTransparency = 1
		progTrack.BorderSizePixel = 0
		progTrack.ZIndex = 908
		progTrack.Parent = fallbackBox
		Instance.new("UICorner", progTrack).CornerRadius = UDim.new(1, 0)

		local progFill = Instance.new("Frame")
		progFill.Size = UDim2.new(0.08, 0, 1, 0)
		progFill.BackgroundColor3 = Palette.Accent
		progFill.BackgroundTransparency = 1
		progFill.BorderSizePixel = 0
		progFill.ZIndex = 909
		progFill.Parent = progTrack
		Instance.new("UICorner", progFill).CornerRadius = UDim.new(1, 0)

		local cam = Workspace.CurrentCamera
		local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
		local fitIntro = math.clamp(math.min((vp.X - 32) / 560, (vp.Y - 32) / 326, 1), 0.52, 1)
		cardScale.Scale = fitIntro * 0.88

		anim(overlay, TweenInfo.new(0.50, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundTransparency = 0.25 })
		anim(card, TweenInfo.new(0.50, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundTransparency = 0 })
		anim(cardScale, TweenInfo.new(0.52, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = fitIntro })
		anim(cardStroke, TweenInfo.new(0.50), { Transparency = 0 })
		anim(cardBorder.Stroke, TweenInfo.new(0.50), { Transparency = 0.14 })
		anim(logoHolder, TweenInfo.new(0.45), { BackgroundTransparency = 0 })
		anim(logoStroke, TweenInfo.new(0.45), { Transparency = 0 })
		anim(fbLogo, TweenInfo.new(0.45), { ImageTransparency = 0 })
		anim(loadLbl, TweenInfo.new(0.45), { TextTransparency = 0 })
		anim(progTrack, TweenInfo.new(0.45), { BackgroundTransparency = 0 })
		anim(progFill, TweenInfo.new(0.45), { BackgroundTransparency = 0 })

		local finished = false
		local function finishIntro()
			if finished or destroyed then
				return
			end
			finished = true
			introPlaying = false

			anim(vid, TweenInfo.new(0.46, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
				BackgroundTransparency = 1,
				Volume = 0,
			})
			anim(cardScale, TweenInfo.new(0.50, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Scale = fitIntro * 0.92 })
			anim(card, TweenInfo.new(0.50, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { BackgroundTransparency = 1 })
			anim(cardStroke, TweenInfo.new(0.45), { Transparency = 1 })
			anim(cardBorder.Stroke, TweenInfo.new(0.45), { Transparency = 1 })
			anim(logoHolder, TweenInfo.new(0.38), { BackgroundTransparency = 1 })
			anim(logoStroke, TweenInfo.new(0.38), { Transparency = 1 })
			anim(fbLogo, TweenInfo.new(0.38), { ImageTransparency = 1 })
			anim(loadLbl, TweenInfo.new(0.38), { TextTransparency = 1 })
			anim(progTrack, TweenInfo.new(0.38), { BackgroundTransparency = 1 })
			anim(progFill, TweenInfo.new(0.38), { BackgroundTransparency = 1 })
			local bgOut = anim(overlay, TweenInfo.new(0.52, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { BackgroundTransparency = 1 })

			task.delay(0.52, function()
				pcall(function() vid:Pause() end)
				if overlay and overlay.Parent then
					overlay:Destroy()
				end
				if type(onComplete) == "function" then
					onComplete()
				end
			end)
			if bgOut then
				bgOut.Completed:Once(function()
					if overlay and overlay.Parent then
						overlay:Destroy()
					end
				end)
			end
		end

		task.spawn(function()
			anim(progFill, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = UDim2.new(0.65, 0, 1, 0) })

			local videoAsset = loadRemoteAsset(introVideoUrl, "tefeci_intro_video.mp4", nil)
			if finished or destroyed then
				return
			end

			if videoAsset then
				vid.Video = videoAsset
				anim(progFill, TweenInfo.new(0.25), { Size = UDim2.new(1, 0, 1, 0) })
				task.wait(0.15)
				if finished or destroyed then
					return
				end

				fallbackBox.Visible = false
				anim(vid, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					BackgroundTransparency = 0,
					Volume = math.clamp(0.85 * soundMasterVol, 0, 1),
				})
				pcall(function()
					vid:Play()
				end)

				local endedConn = nil
				endedConn = vid.Ended:Connect(function()
					if endedConn then
						endedConn:Disconnect()
					end
					finishIntro()
				end)
				table.insert(conns, endedConn)

				local startWait = os.clock()
				while not finished and not destroyed do
					local len = tonumber(vid.TimeLength) or 0
					local pos = tonumber(vid.TimePosition) or 0
					if len > 0.2 and pos >= (len - 0.08) then
						finishIntro()
						break
					end
					if os.clock() - startWait >= introMaxDur then
						finishIntro()
						break
					end
					task.wait(0.08)
				end
			else
				if hasCustomLogo and resolvedLogoAsset then
					fbLogo.Image = resolvedLogoAsset
				end
				anim(progFill, TweenInfo.new(1.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = UDim2.new(1, 0, 1, 0) })
				task.wait(1.45)
				finishIntro()
			end
		end)
	end

	local window = {
		ScreenGui = sg,
		MainFrame = main,
		LeftButton = leftBtn,
		Tabs = {},
		ActiveTab = nil,
		Conns = conns,
	}

	function window:SetTheme(themeName)
		local t = Themes[tostring(themeName or "")]
		if t then
			Palette.Accent = t.Accent
			Palette.AccentBright = t.AccentBright
			Palette.AccentDeep = t.AccentDeep
			setAnimatedBorderColors(mainBorder, Palette.AccentBright, Palette.AccentDeep)
			if isOpen then
				anim(leftBtn, TweenInfo.new(0.16), { BackgroundColor3 = Palette.AccentDeep })
				setAnimatedBorderColors(leftBtnBorder, Palette.AccentBright, Palette.Green)
			end
			for _, tabItem in ipairs(window.Tabs) do
				if window.ActiveTab == tabItem then
					anim(tabItem.Button, TweenInfo.new(0.16), { BackgroundColor3 = Palette.AccentDeep })
					if tabItem.ActivePill then
						tabItem.ActivePill.BackgroundColor3 = Palette.AccentBright
					end
					if tabItem.Border then
						setAnimatedBorderColors(tabItem.Border, Palette.AccentBright, Palette.AccentDeep)
					end
				end
			end
		end
	end

	function window:ReplayIntro()
		main.Visible = false
		leftBtn.Visible = false
		playIntroVideoSequence(revealHubEntrance)
	end

	function window:SetSound(enabled)
		soundEnabled = enabled == true
		if muteIcon and muteIcon.Parent then
			muteIcon.Image = resolveIcon(soundEnabled and "volume2" or "volumex")
			muteIcon.ImageColor3 = soundEnabled and Palette.AccentBright or Palette.Red
		end
	end

	function window:SetHoverSound(enabled)
		hoverSoundEnabled = enabled == true
	end

	function window:SetSoundVolume(vol)
		soundMasterVol = math.clamp(tonumber(vol) or 1, 0, 2)
	end

	function window:SetNotifyPosition(mode)
		notifyPosMode = tostring(mode or "BottomRight")
		applyNotifAnchor(notifyPosMode)
	end

	function window:PlayClick()
		playSound("click")
	end

	function window:SetPill(text, tone)
		statusPill.Text = tostring(text or "")
		anim(statusPill, TweenInfo.new(0.15), {
			BackgroundColor3 = toneFill(tone),
			TextColor3 = Palette.Text,
		})
		setAnimatedBorderColors(pillBorder, toneColor(tone), Palette.AccentBright)
	end

	function window:ToggleOpen(state)
		if type(state) == "boolean" then
			setOpen(state)
		else
			setOpen(not isOpen)
		end
	end

	function window:SetToggleKey(key)
		local kc = typeof(key) == "EnumItem" and key or Enum.KeyCode[tostring(key or "RightShift")]
		if kc then
			toggleKeyCode = kc
		end
	end

	function window:SetPosition(udim2Pos)
		if typeof(udim2Pos) == "UDim2" and main then
			main.Position = udim2Pos
		end
	end

	function window:GetPosition()
		return main.Position
	end

	function window:CloseDropdowns()
		closeAllDropdowns()
	end

	local notifCounter = 0
	function window:Notify(title, message, tone, duration, iconName)
		if destroyed then
			return
		end
		notifCounter = notifCounter + 1
		local dur = math.max(tonumber(duration) or 3.4, 0.8)
		local normTone = string.lower(tostring(tone or "info"))
		local col = toneColor(normTone)
		local fill = toneFill(normTone)

		local defaultIcon = "info"
		local sfxKey = "notify_info"
		local isError = false
		if normTone == "ok" or normTone == "green" then
			defaultIcon = "crown"
			sfxKey = "notify_ok"
		elseif normTone == "err" or normTone == "red" then
			defaultIcon = "alerttriangle"
			sfxKey = "notify_err"
			isError = true
		elseif normTone == "warn" or normTone == "yellow" then
			defaultIcon = "bell"
			sfxKey = "notify_warn"
		end
		playSound(sfxKey)

		local slotHolder = Instance.new("Frame")
		slotHolder.Name = "NotifHolder_" .. tostring(notifCounter)
		slotHolder.LayoutOrder = notifCounter
		slotHolder.Size = UDim2.new(1, 0, 0, 58)
		slotHolder.BackgroundTransparency = 1
		slotHolder.ZIndex = 701
		slotHolder.Parent = notifBox

		local card = Instance.new("TextButton")
		card.Name = "NotifCard"
		card.Size = UDim2.new(1, 0, 1, 0)
		card.Position = UDim2.new(0, 340, 0, 0)
		card.BackgroundColor3 = Palette.Panel
		card.BorderSizePixel = 0
		card.Text = ""
		card.AutoButtonColor = false
		card.ClipsDescendants = true
		card.ZIndex = 702
		card.Parent = slotHolder
		Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)
		addInkStroke(card, 2.2)
		addTopHighlight(card, 703, 14)
		addAnimatedBorder(card, 10, col, fill, 155, 704)

		local tintBg = Instance.new("Frame")
		tintBg.Size = UDim2.new(1, 0, 1, 0)
		tintBg.BackgroundColor3 = fill
		tintBg.BackgroundTransparency = 0.7
		tintBg.BorderSizePixel = 0
		tintBg.ZIndex = 702
		tintBg.Parent = card

		local bar = Instance.new("Frame")
		bar.Size = UDim2.new(0, 5, 1, -14)
		bar.Position = UDim2.new(0, 6, 0, 6)
		bar.BackgroundColor3 = col
		bar.BorderSizePixel = 0
		bar.ZIndex = 705
		bar.Parent = card
		Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

		local _, _, iconScale = createIconSlot(card, iconName or defaultIcon, 24, UDim2.new(0, 16, 0.5, -13), col, Palette.SlotBg, 705)

		local tLbl = Instance.new("TextLabel")
		tLbl.Size = UDim2.new(1, -56, 0, 16)
		tLbl.Position = UDim2.new(0, 48, 0, 7)
		tLbl.BackgroundTransparency = 1
		tLbl.ClipsDescendants = true
		tLbl.Font = Fonts.Bold
		tLbl.TextSize = 11
		tLbl.TextXAlignment = Enum.TextXAlignment.Left
		tLbl.TextTruncate = Enum.TextTruncate.AtEnd
		tLbl.Text = tostring(title or "TEFECI HUB")
		tLbl.TextColor3 = col
		tLbl.ZIndex = 705
		tLbl.Parent = card

		local mLbl = Instance.new("TextLabel")
		mLbl.Size = UDim2.new(1, -56, 0, 20)
		mLbl.Position = UDim2.new(0, 48, 0, 25)
		mLbl.BackgroundTransparency = 1
		mLbl.ClipsDescendants = true
		mLbl.Font = Fonts.UI
		mLbl.TextSize = 10
		mLbl.TextXAlignment = Enum.TextXAlignment.Left
		mLbl.TextTruncate = Enum.TextTruncate.AtEnd
		mLbl.Text = tostring(message or "")
		mLbl.TextColor3 = Palette.Text
		mLbl.ZIndex = 705
		mLbl.Parent = card

		local timerTrack = Instance.new("Frame")
		timerTrack.Size = UDim2.new(1, -14, 0, 3)
		timerTrack.Position = UDim2.new(0, 7, 1, -5)
		timerTrack.BackgroundColor3 = Palette.SlotBg
		timerTrack.BorderSizePixel = 0
		timerTrack.ZIndex = 705
		timerTrack.Parent = card
		Instance.new("UICorner", timerTrack).CornerRadius = UDim.new(1, 0)

		local timerFill = Instance.new("Frame")
		timerFill.Size = UDim2.new(1, 0, 1, 0)
		timerFill.BackgroundColor3 = col
		timerFill.BorderSizePixel = 0
		timerFill.ZIndex = 706
		timerFill.Parent = timerTrack
		Instance.new("UICorner", timerFill).CornerRadius = UDim.new(1, 0)

		local dismissed = false
		local function dismissCard()
			if dismissed or destroyed or not slotHolder or not slotHolder.Parent then
				return
			end
			dismissed = true
			local out = anim(card, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Position = UDim2.new(0, 340, 0, 0) })
			if out then
				out.Completed:Once(function()
					if slotHolder and slotHolder.Parent then
						slotHolder:Destroy()
					end
				end)
			else
				slotHolder:Destroy()
			end
		end

		table.insert(conns, card.MouseButton1Click:Connect(function()
			playSound("click")
			dismissCard()
		end))

		local slideIn = anim(card, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0, 0, 0, 0) })
		if iconScale then
			iconScale.Scale = 0.65
			anim(iconScale, TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.0 })
		end
		if isError and slideIn then
			slideIn.Completed:Once(function()
				if dismissed or destroyed or not card or not card.Parent then
					return
				end
				anim(card, TweenInfo.new(0.05), { Position = UDim2.new(0, -7, 0, 0) })
				task.delay(0.05, function() anim(card, TweenInfo.new(0.05), { Position = UDim2.new(0, 6, 0, 0) }) end)
				task.delay(0.10, function() anim(card, TweenInfo.new(0.05), { Position = UDim2.new(0, -4, 0, 0) }) end)
				task.delay(0.15, function() anim(card, TweenInfo.new(0.06), { Position = UDim2.new(0, 0, 0, 0) }) end)
			end)
		end

		anim(timerFill, TweenInfo.new(dur, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), { Size = UDim2.new(0, 0, 1, 0) })
		task.delay(dur, dismissCard)
	end

	function window:AddTab(name, iconName, tabOpts)
		tabOpts = type(tabOpts) == "table" and tabOpts or {}
		local showSearch = tabOpts.Searchable == true
		local tabName = tostring(name or "Tab")
		local orderCounter = 0
		local function nextOrder()
			orderCounter = orderCounter + 1
			return orderCounter
		end

		local btn = Instance.new("TextButton")
		btn.Name = "TabBtn_" .. tabName
		btn.Size = UDim2.new(1, 0, 0, 36)
		btn.BackgroundColor3 = Palette.Card
		btn.BorderSizePixel = 0
		btn.Text = ""
		btn.AutoButtonColor = false
		btn.ZIndex = 58
		btn.Parent = tabCol
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
		addInkStroke(btn, 2)
		addTopHighlight(btn, 59, 14)
		addSubtleGradient(btn, 90, 255, 224)
		local tabBorder = addAnimatedBorder(btn, 8, Palette.AccentBright, Palette.AccentDeep, 105, 60)
		tabBorder.Active = false
		tabBorder.Stroke.Transparency = 1

		local activePill = Instance.new("Frame")
		activePill.Name = "ActivePill"
		activePill.Size = UDim2.new(0, 4, 0, 0)
		activePill.AnchorPoint = Vector2.new(0, 0.5)
		activePill.Position = UDim2.new(0, 3, 0.5, 0)
		activePill.BackgroundColor3 = Palette.AccentBright
		activePill.BorderSizePixel = 0
		activePill.ZIndex = 61
		activePill.Parent = btn
		Instance.new("UICorner", activePill).CornerRadius = UDim.new(1, 0)

		local _, _, tabSlotScale = createIconSlot(btn, iconName or tabName, 22, UDim2.new(0, 10, 0.5, -11), Palette.Text, Palette.SlotBg, 61)

		local tabLbl = Instance.new("TextLabel")
		tabLbl.Size = UDim2.new(1, -46, 1, 0)
		tabLbl.Position = UDim2.new(0, 40, 0, 0)
		tabLbl.BackgroundTransparency = 1
		tabLbl.ClipsDescendants = true
		tabLbl.Font = Fonts.Bold
		tabLbl.TextSize = 11
		tabLbl.TextXAlignment = Enum.TextXAlignment.Left
		tabLbl.TextTruncate = Enum.TextTruncate.AtEnd
		tabLbl.Text = tabName
		tabLbl.TextColor3 = Palette.Text
		tabLbl.ZIndex = 61
		tabLbl.Parent = btn

		local searchBar = nil
		local topOffset = 7
		if showSearch then
			searchBar = Instance.new("TextBox")
			searchBar.Name = "TabSearch_" .. tabName
			searchBar.Size = UDim2.new(1, -18, 0, 28)
			searchBar.Position = UDim2.new(0, 7, 0, 7)
			searchBar.BackgroundColor3 = Palette.Card
			searchBar.BorderSizePixel = 0
			searchBar.ClipsDescendants = true
			searchBar.Font = Fonts.UI
			searchBar.TextSize = 10
			searchBar.Text = ""
			searchBar.PlaceholderText = "Search in " .. tabName .. "..."
			searchBar.PlaceholderColor3 = Palette.SubText
			searchBar.TextColor3 = Palette.Text
			searchBar.ClearTextOnFocus = false
			searchBar.Visible = false
			searchBar.ZIndex = 60
			searchBar.Parent = pageArea
			Instance.new("UICorner", searchBar).CornerRadius = UDim.new(0, 7)
			addInkStroke(searchBar, 1.6)
			createIconSlot(searchBar, "search", 18, UDim2.new(0, 5, 0.5, -9), Palette.AccentBright, Palette.SlotBg, 60)
			local sPad = Instance.new("UIPadding")
			sPad.PaddingLeft = UDim.new(0, 30)
			sPad.PaddingRight = UDim.new(0, 8)
			sPad.Parent = searchBar
			topOffset = 40
		end

		local page = Instance.new("ScrollingFrame")
		page.Name = "Page_" .. tabName
		page.Size = UDim2.new(1, -14, 1, -(topOffset + 7))
		page.Position = UDim2.new(0, 7, 0, topOffset)
		page.BackgroundTransparency = 1
		page.BorderSizePixel = 0
		page.ScrollBarThickness = 3
		page.ScrollBarImageColor3 = Palette.Ink
		page.CanvasSize = UDim2.new(0, 0, 0, 0)
		page.AutomaticCanvasSize = Enum.AutomaticSize.Y
		page.Visible = false
		page.ZIndex = 58
		page.Parent = pageArea

		local lay = Instance.new("UIListLayout")
		lay.Padding = UDim.new(0, 8)
		lay.SortOrder = Enum.SortOrder.LayoutOrder
		lay.Parent = page
		local pad = Instance.new("UIPadding")
		pad.PaddingTop = UDim.new(0, 2)
		pad.PaddingBottom = UDim.new(0, 10)
		pad.Parent = page

		local searchableEntries = {}
		local function registerSearchable(guiObj, textKey, isPermanent)
			table.insert(searchableEntries, {
				Obj = guiObj,
				Key = string.lower(tostring(textKey or "")),
				Permanent = isPermanent == true,
			})
		end

		if searchBar then
			table.insert(conns, searchBar:GetPropertyChangedSignal("Text"):Connect(function()
				local q = string.lower(searchBar.Text or "")
				for _, entry in ipairs(searchableEntries) do
					if entry.Permanent or q == "" then
						entry.Obj.Visible = true
					else
						entry.Obj.Visible = string.find(entry.Key, q, 1, true) ~= nil
					end
				end
			end))
		end

		local tab = {
			Name = tabName,
			Button = btn,
			Page = page,
			Border = tabBorder,
			ActivePill = activePill,
			SlotScale = tabSlotScale,
		}
		table.insert(window.Tabs, tab)

		local function activate(silent)
			if not silent then
				playSound("click")
			end
			closeAllDropdowns()
			for _, t in ipairs(window.Tabs) do
				local sel = (t == tab)
				t.Page.Visible = sel
				if sel then
					t.Page.Position = UDim2.new(0, 7, 0, topOffset + 10)
					anim(t.Page, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Position = UDim2.new(0, 7, 0, topOffset) })
					if t.SlotScale then
						t.SlotScale.Scale = 0.84
						anim(t.SlotScale, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.05 })
					end
				elseif t.SlotScale then
					anim(t.SlotScale, TweenInfo.new(0.14), { Scale = 1.0 })
				end
				anim(t.Button, TweenInfo.new(0.16), {
					BackgroundColor3 = sel and Palette.AccentDeep or Palette.Card,
				})
				if t.ActivePill then
					t.ActivePill.BackgroundColor3 = Palette.AccentBright
					anim(t.ActivePill, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
						Size = sel and UDim2.new(0, 4, 0, 20) or UDim2.new(0, 4, 0, 0),
					})
				end
				if t.Border then
					t.Border.Active = sel
					t.Border.Stroke.Transparency = sel and 0.14 or 1
					setAnimatedBorderColors(t.Border, Palette.AccentBright, Palette.AccentDeep)
				end
				local slot = t.Button:FindFirstChild("IconSlot")
				if slot and slot:IsA("Frame") then
					anim(slot, TweenInfo.new(0.15), { BackgroundColor3 = sel and Palette.Bg or Palette.SlotBg })
				end
			end
			if searchBar then
				searchBar.Visible = true
			end
			for _, other in ipairs(window.Tabs) do
				if other ~= tab then
					local otherSearch = pageArea:FindFirstChild("TabSearch_" .. other.Name)
					if otherSearch and otherSearch:IsA("TextBox") then
						otherSearch.Visible = false
					end
				end
			end
			window.ActiveTab = tab
		end

		table.insert(conns, btn.MouseButton1Click:Connect(function()
			activate(false)
		end))
		if #window.Tabs == 1 then
			activate(true)
		end

		function tab:AddSection(title, iconOverride)
			local wrap = Instance.new("Frame")
			wrap.LayoutOrder = nextOrder()
			wrap.Size = UDim2.new(1, -6, 0, 24)
			wrap.BackgroundTransparency = 1
			wrap.ZIndex = 60
			wrap.Parent = page

			createIconSlot(wrap, iconOverride or title or "info", 20, UDim2.new(0, 0, 0.5, -10), Palette.AccentBright, Palette.Card, 60)

			local lbl = Instance.new("TextLabel")
			lbl.Size = UDim2.new(1, -30, 1, 0)
			lbl.Position = UDim2.new(0, 28, 0, 0)
			lbl.BackgroundTransparency = 1
			lbl.ClipsDescendants = true
			lbl.Font = Fonts.Bold
			lbl.TextSize = 11
			lbl.TextXAlignment = Enum.TextXAlignment.Left
			lbl.TextTruncate = Enum.TextTruncate.AtEnd
			lbl.Text = string.upper(tostring(title or "SECTION"))
			lbl.TextColor3 = Palette.Text
			lbl.ZIndex = 60
			lbl.Parent = wrap
			registerSearchable(wrap, title, false)
			return lbl
		end

		function tab:AddLabel(text, tone, iconOverride)
			local row = Instance.new("Frame")
			row.LayoutOrder = nextOrder()
			row.Size = UDim2.new(1, -6, 0, 26)
			row.BackgroundTransparency = 1
			row.ZIndex = 60
			row.Parent = page

			local hasIcon = iconOverride ~= nil
			if hasIcon then
				createIconSlot(row, iconOverride, 20, UDim2.new(0, 0, 0.5, -10), tone and toneColor(tone) or Palette.SubText, Palette.Card, 60)
			end

			local lbl = Instance.new("TextLabel")
			lbl.Size = UDim2.new(1, hasIcon and -30 or -4, 1, 0)
			lbl.Position = UDim2.new(0, hasIcon and 28 or 2, 0, 0)
			lbl.BackgroundTransparency = 1
			lbl.ClipsDescendants = true
			lbl.Font = Fonts.UI
			lbl.TextSize = 11
			lbl.TextWrapped = true
			lbl.TextXAlignment = Enum.TextXAlignment.Left
			lbl.Text = tostring(text or "")
			lbl.TextColor3 = tone and toneColor(tone) or Palette.SubText
			lbl.ZIndex = 60
			lbl.Parent = row
			registerSearchable(row, text, false)

			return {
				Set = function(_, newText, newTone)
					lbl.Text = tostring(newText or "")
					lbl.TextColor3 = newTone and toneColor(newTone) or Palette.SubText
				end,
				Instance = lbl,
			}
		end

		function tab:AddDivider()
			local line = Instance.new("Frame")
			line.LayoutOrder = nextOrder()
			line.Size = UDim2.new(1, -6, 0, 2)
			line.BackgroundColor3 = Palette.Ink
			line.BorderSizePixel = 0
			line.ZIndex = 60
			line.Parent = page
			registerSearchable(line, "", true)
			return line
		end

		function tab:AddStatusCard(title, initialText, height, iconOverride, accentTone)
			local card = Instance.new("Frame")
			card.LayoutOrder = nextOrder()
			card.Size = UDim2.new(1, -6, 0, height or 72)
			card.BackgroundColor3 = Palette.Card
			card.BorderSizePixel = 0
			card.ZIndex = 60
			card.Parent = page
			Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)
			addInkStroke(card, 2)
			addTopHighlight(card, 61, 16)
			addCardShadow(card, 10, 60)
			local cardBorder = addAnimatedBorder(card, 10, toneColor(accentTone or "accent"), toneFill(accentTone or "accent"), 75, 62)

			local stripe = Instance.new("Frame")
			stripe.Name = "AccentStripe"
			stripe.Size = UDim2.new(0, 4, 1, -14)
			stripe.Position = UDim2.new(0, 6, 0, 7)
			stripe.BackgroundColor3 = toneColor(accentTone or "accent")
			stripe.BorderSizePixel = 0
			stripe.ZIndex = 61
			stripe.Parent = card
			Instance.new("UICorner", stripe).CornerRadius = UDim.new(1, 0)

			createIconSlot(card, iconOverride or title or "info", 22, UDim2.new(0, 15, 0, 7), Palette.AccentBright, Palette.SlotBg, 61)

			local hdr = Instance.new("TextLabel")
			hdr.Size = UDim2.new(1, -54, 0, 20)
			hdr.Position = UDim2.new(0, 45, 0, 8)
			hdr.BackgroundTransparency = 1
			hdr.ClipsDescendants = true
			hdr.Font = Fonts.Bold
			hdr.TextSize = 10
			hdr.TextXAlignment = Enum.TextXAlignment.Left
			hdr.TextTruncate = Enum.TextTruncate.AtEnd
			hdr.Text = string.upper(tostring(title or "STATUS"))
			hdr.TextColor3 = Palette.Text
			hdr.ZIndex = 61
			hdr.Parent = card

			local body = Instance.new("TextLabel")
			body.Size = UDim2.new(1, -28, 1, -36)
			body.Position = UDim2.new(0, 15, 0, 32)
			body.BackgroundTransparency = 1
			body.ClipsDescendants = true
			body.Font = Fonts.UI
			body.TextSize = 10
			body.TextWrapped = true
			body.TextXAlignment = Enum.TextXAlignment.Left
			body.TextYAlignment = Enum.TextYAlignment.Top
			body.Text = tostring(initialText or "")
			body.TextColor3 = Palette.Text
			body.ZIndex = 61
			body.Parent = card
			registerSearchable(card, tostring(title or "") .. " " .. tostring(initialText or ""), false)

			return {
				Set = function(_, text, tone)
					body.Text = tostring(text or "")
					anim(card, TweenInfo.new(0.16), { BackgroundColor3 = tone and toneFill(tone) or Palette.Card })
					anim(body, TweenInfo.new(0.16), { TextColor3 = Palette.Text })
					if tone then
						anim(stripe, TweenInfo.new(0.16), { BackgroundColor3 = toneColor(tone) })
						setAnimatedBorderColors(cardBorder, toneColor(tone), toneFill(tone))
					end
				end,
			}
		end

		function tab:AddProgressBar(label, currentVal, maxVal, suffix, iconOverride, tone)
			local maxNum = math.max(tonumber(maxVal) or 100, 1)
			local curNum = math.clamp(tonumber(currentVal) or 0, 0, maxNum)
			local barCol = toneColor(tone or "ok")

			local card = Instance.new("Frame")
			card.LayoutOrder = nextOrder()
			card.Size = UDim2.new(1, -6, 0, 48)
			card.BackgroundColor3 = Palette.Card
			card.BorderSizePixel = 0
			card.ZIndex = 60
			card.Parent = page
			Instance.new("UICorner", card).CornerRadius = UDim.new(0, 9)
			addInkStroke(card, 2)
			addTopHighlight(card, 61, 16)
			addCardShadow(card, 9, 60)

			createIconSlot(card, iconOverride or "trendingup", 20, UDim2.new(0, 8, 0, 6), barCol, Palette.SlotBg, 61)

			local lbl = Instance.new("TextLabel")
			lbl.Size = UDim2.new(0.62, -40, 0, 18)
			lbl.Position = UDim2.new(0, 36, 0, 7)
			lbl.BackgroundTransparency = 1
			lbl.ClipsDescendants = true
			lbl.Font = Fonts.Bold
			lbl.TextSize = 11
			lbl.TextXAlignment = Enum.TextXAlignment.Left
			lbl.TextTruncate = Enum.TextTruncate.AtEnd
			lbl.Text = tostring(label or "Progress")
			lbl.TextColor3 = Palette.Text
			lbl.ZIndex = 61
			lbl.Parent = card

			local statLbl = Instance.new("TextLabel")
			statLbl.Size = UDim2.new(0.36, -10, 0, 18)
			statLbl.Position = UDim2.new(0.64, 0, 0, 7)
			statLbl.BackgroundTransparency = 1
			statLbl.ClipsDescendants = true
			statLbl.Font = Fonts.Bold
			statLbl.TextSize = 10
			statLbl.TextXAlignment = Enum.TextXAlignment.Right
			statLbl.TextTruncate = Enum.TextTruncate.AtEnd
			statLbl.TextColor3 = barCol
			statLbl.ZIndex = 61
			statLbl.Parent = card

			local track = Instance.new("Frame")
			track.Size = UDim2.new(1, -20, 0, 10)
			track.Position = UDim2.new(0, 10, 0, 30)
			track.BackgroundColor3 = Palette.Panel
			track.BorderSizePixel = 0
			track.ZIndex = 61
			track.Parent = card
			Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)
			addInkStroke(track, 1.5)

			local fill = Instance.new("Frame")
			fill.Size = UDim2.new(0, 0, 1, 0)
			fill.BackgroundColor3 = barCol
			fill.BorderSizePixel = 0
			fill.ZIndex = 62
			fill.Parent = track
			Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

			local function renderProg(v, m, newTone)
				if m ~= nil then
					maxNum = math.max(tonumber(m) or 100, 1)
				end
				curNum = math.clamp(tonumber(v) or 0, 0, maxNum)
				local ratio = curNum / maxNum
				local pct = math.floor(ratio * 100 + 0.5)
				if newTone then
					local c = toneColor(newTone)
					statLbl.TextColor3 = c
					anim(fill, TweenInfo.new(0.16), { BackgroundColor3 = c, Size = UDim2.new(ratio, 0, 1, 0) })
				else
					anim(fill, TweenInfo.new(0.16), { Size = UDim2.new(ratio, 0, 1, 0) })
				end
				if suffix and suffix ~= "" then
					statLbl.Text = string.format("%s/%s %s (%d%%)", tostring(curNum), tostring(maxNum), tostring(suffix), pct)
				else
					statLbl.Text = string.format("%d%%", pct)
				end
			end
			renderProg(curNum, maxNum)
			registerSearchable(card, label, false)

			return {
				Set = function(_, v, m, newTone)
					renderProg(v, m, newTone)
				end,
				Get = function()
					return curNum, maxNum
				end,
			}
		end

		function tab:AddToggle(label, defaultVal, callback, iconOverride)
			local state = defaultVal == true
			local row = Instance.new("TextButton")
			row.LayoutOrder = nextOrder()
			row.Size = UDim2.new(1, -6, 0, 38)
			row.BackgroundColor3 = Palette.Card
			row.BorderSizePixel = 0
			row.Text = ""
			row.AutoButtonColor = false
			row.ZIndex = 60
			row.Parent = page
			Instance.new("UICorner", row).CornerRadius = UDim.new(0, 9)
			addInkStroke(row, 2)
			addTopHighlight(row, 61, 16)
			addCardShadow(row, 9, 60)

			local _, _, slotScale = createIconSlot(row, iconOverride or label or "settings", 22, UDim2.new(0, 8, 0.5, -11), Palette.Text, Palette.SlotBg, 61)
			bindHover(row, Palette.Card, Palette.CardHover, slotScale, true)

			local lbl = Instance.new("TextLabel")
			lbl.Size = UDim2.new(1, -98, 1, 0)
			lbl.Position = UDim2.new(0, 38, 0, 0)
			lbl.BackgroundTransparency = 1
			lbl.ClipsDescendants = true
			lbl.Font = Fonts.UI
			lbl.TextSize = 11
			lbl.TextXAlignment = Enum.TextXAlignment.Left
			lbl.TextTruncate = Enum.TextTruncate.AtEnd
			lbl.Text = tostring(label or "Toggle")
			lbl.TextColor3 = Palette.Text
			lbl.ZIndex = 61
			lbl.Parent = row

			local track = Instance.new("Frame")
			track.Size = UDim2.new(0, 44, 0, 20)
			track.Position = UDim2.new(1, -52, 0.5, -10)
			track.BorderSizePixel = 0
			track.ZIndex = 61
			track.Parent = row
			Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)
			addInkStroke(track, 2)

			local knob = Instance.new("Frame")
			knob.Size = UDim2.new(0, 14, 0, 14)
			knob.BackgroundColor3 = Palette.Text
			knob.BorderSizePixel = 0
			knob.ZIndex = 62
			knob.Parent = track
			Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)
			addInkStroke(knob, 1.5)

			local function syncVisual(v, instant)
				local info = TweenInfo.new(instant and 0 or 0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
				if not instant then
					anim(knob, TweenInfo.new(0.07), { Size = UDim2.new(0, 20, 0, 12) })
					task.delay(0.07, function()
						anim(knob, TweenInfo.new(0.14, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Size = UDim2.new(0, 14, 0, 14) })
					end)
				end
				anim(knob, info, { Position = v and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7) })
				anim(track, TweenInfo.new(instant and 0 or 0.16), { BackgroundColor3 = v and toneFill("ok") or toneFill("err") })
				anim(lbl, TweenInfo.new(instant and 0 or 0.16), { TextColor3 = Palette.Text })
			end
			syncVisual(state, true)
			registerSearchable(row, label, false)

			table.insert(conns, row.MouseButton1Click:Connect(function()
				state = not state
				playSound(state and "toggle_on" or "toggle_off")
				syncVisual(state, false)
				if type(callback) == "function" then
					pcall(callback, state)
				end
			end))

			return {
				Set = function(_, v, fireCallback)
					state = v == true
					syncVisual(state, false)
					if fireCallback and type(callback) == "function" then
						pcall(callback, state)
					end
				end,
				Get = function()
					return state
				end,
			}
		end

		function tab:AddToggleButton(label, defaultVal, callback, tone, iconOverride)
			local state = defaultVal == true
			local activeFill = toneFill(tone or "ok")

			local btn = Instance.new("TextButton")
			btn.LayoutOrder = nextOrder()
			btn.Size = UDim2.new(1, -6, 0, 38)
			btn.BorderSizePixel = 0
			btn.Text = ""
			btn.AutoButtonColor = false
			btn.ZIndex = 60
			btn.Parent = page
			Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 9)
			addInkStroke(btn, 2)
			addTopHighlight(btn, 61, 16)
			addCardShadow(btn, 9, 60)

			local _, _, slotScale = createIconSlot(btn, iconOverride or label or "target", 22, UDim2.new(0, 8, 0.5, -11), Palette.Text, Palette.SlotBg, 61)

			local btnLbl = Instance.new("TextLabel")
			btnLbl.Size = UDim2.new(1, -46, 1, 0)
			btnLbl.Position = UDim2.new(0, 38, 0, 0)
			btnLbl.BackgroundTransparency = 1
			btnLbl.ClipsDescendants = true
			btnLbl.Font = Fonts.Bold
			btnLbl.TextSize = 11
			btnLbl.TextXAlignment = Enum.TextXAlignment.Left
			btnLbl.TextTruncate = Enum.TextTruncate.AtEnd
			btnLbl.TextColor3 = Palette.Text
			btnLbl.ZIndex = 61
			btnLbl.Parent = btn

			local function applyBtnVisual(v, instant)
				local info = TweenInfo.new(instant and 0 or 0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
				btnLbl.Text = tostring(label or "Toggle Button") .. (v and "  •  ACTIVE" or "  •  OFF")
				anim(btn, info, {
					BackgroundColor3 = v and activeFill or Palette.Card,
				})
			end
			applyBtnVisual(state, true)
			registerSearchable(btn, label, false)

			table.insert(conns, btn.MouseButton1Click:Connect(function()
				state = not state
				playSound(state and "toggle_on" or "toggle_off")
				applyBtnVisual(state, false)
				if slotScale then
					slotScale.Scale = 0.80
					anim(slotScale, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.06 })
				end
				if type(callback) == "function" then
					pcall(callback, state)
				end
			end))

			return {
				Set = function(_, v, fireCallback)
					state = v == true
					applyBtnVisual(state, false)
					if fireCallback and type(callback) == "function" then
						pcall(callback, state)
					end
				end,
				Get = function()
					return state
				end,
				Button = btn,
			}
		end

		function tab:AddToggleGroup(options, defaultIndex, callback)
			local optsList = type(options) == "table" and options or { "Option 1", "Option 2" }
			local selectedIdx = math.clamp(tonumber(defaultIndex) or 1, 1, math.max(#optsList, 1))
			local buttons = {}

			local row = Instance.new("Frame")
			row.LayoutOrder = nextOrder()
			row.Size = UDim2.new(1, -6, 0, 38)
			row.BackgroundColor3 = Palette.Card
			row.BorderSizePixel = 0
			row.ZIndex = 60
			row.Parent = page
			Instance.new("UICorner", row).CornerRadius = UDim.new(0, 9)
			addInkStroke(row, 2)
			addTopHighlight(row, 61, 16)
			addCardShadow(row, 9, 60)

			local listLay = Instance.new("UIListLayout")
			listLay.FillDirection = Enum.FillDirection.Horizontal
			listLay.Padding = UDim.new(0, 6)
			listLay.SortOrder = Enum.SortOrder.LayoutOrder
			listLay.Parent = row

			local rowPad = Instance.new("UIPadding")
			rowPad.PaddingTop = UDim.new(0, 5)
			rowPad.PaddingBottom = UDim.new(0, 5)
			rowPad.PaddingLeft = UDim.new(0, 5)
			rowPad.PaddingRight = UDim.new(0, 5)
			rowPad.Parent = row

			local count = math.max(#optsList, 1)
			local function refreshGroup(instant)
				local info = TweenInfo.new(instant and 0 or 0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
				for i, item in ipairs(buttons) do
					local isSel = (i == selectedIdx)
					anim(item.Btn, info, {
						BackgroundColor3 = isSel and toneFill("ok") or Palette.Panel,
						TextColor3 = Palette.Text,
					})
				end
			end

			for i, optText in ipairs(optsList) do
				local b = Instance.new("TextButton")
				b.Name = "GroupBtn_" .. tostring(i)
				b.LayoutOrder = i
				b.Size = UDim2.new(1 / count, -math.floor(((count - 1) * 6) / count), 1, 0)
				b.BorderSizePixel = 0
				b.ClipsDescendants = true
				b.Font = Fonts.Bold
				b.TextSize = 10
				b.TextTruncate = Enum.TextTruncate.AtEnd
				b.Text = tostring(optText)
				b.TextColor3 = Palette.Text
				b.AutoButtonColor = false
				b.ZIndex = 61
				b.Parent = row
				Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
				addInkStroke(b, 1.5)

				table.insert(buttons, { Btn = b, Value = tostring(optText) })

				table.insert(conns, b.MouseButton1Click:Connect(function()
					playSound("click")
					selectedIdx = i
					refreshGroup(false)
					if type(callback) == "function" then
						pcall(callback, tostring(optText), i)
					end
				end))
			end

			refreshGroup(true)
			registerSearchable(row, table.concat(optsList, " "), false)

			return {
				Get = function()
					return optsList[selectedIdx], selectedIdx
				end,
				SetIndex = function(_, idx, fireCallback)
					selectedIdx = math.clamp(tonumber(idx) or 1, 1, count)
					refreshGroup(false)
					if fireCallback and type(callback) == "function" then
						pcall(callback, optsList[selectedIdx], selectedIdx)
					end
				end,
			}
		end

		function tab:AddSlider(label, minV, maxV, defaultV, suffix, callback, iconOverride)
			minV = tonumber(minV) or 0
			maxV = tonumber(maxV) or 100
			if maxV < minV then
				minV, maxV = maxV, minV
			end
			local val = math.clamp(tonumber(defaultV) or minV, minV, maxV)

			local card = Instance.new("Frame")
			card.LayoutOrder = nextOrder()
			card.Size = UDim2.new(1, -6, 0, 52)
			card.BackgroundColor3 = Palette.Card
			card.BorderSizePixel = 0
			card.ZIndex = 60
			card.Parent = page
			Instance.new("UICorner", card).CornerRadius = UDim.new(0, 9)
			addInkStroke(card, 2)
			addTopHighlight(card, 61, 16)
			addCardShadow(card, 9, 60)

			local _, _, slotScale = createIconSlot(card, iconOverride or label or "settings", 20, UDim2.new(0, 8, 0, 6), Palette.Text, Palette.SlotBg, 61)

			local lbl = Instance.new("TextLabel")
			lbl.Size = UDim2.new(0.64, -42, 0, 18)
			lbl.Position = UDim2.new(0, 36, 0, 7)
			lbl.BackgroundTransparency = 1
			lbl.ClipsDescendants = true
			lbl.Font = Fonts.UI
			lbl.TextSize = 11
			lbl.TextXAlignment = Enum.TextXAlignment.Left
			lbl.TextTruncate = Enum.TextTruncate.AtEnd
			lbl.Text = tostring(label or "Slider")
			lbl.TextColor3 = Palette.Text
			lbl.ZIndex = 61
			lbl.Parent = card

			local valBox = Instance.new("TextBox")
			valBox.Size = UDim2.new(0.32, -10, 0, 18)
			valBox.Position = UDim2.new(0.68, 0, 0, 6)
			valBox.BackgroundColor3 = Palette.Panel
			valBox.BorderSizePixel = 0
			valBox.ClipsDescendants = true
			valBox.Font = Fonts.Bold
			valBox.TextSize = 10
			valBox.TextXAlignment = Enum.TextXAlignment.Center
			valBox.TextColor3 = Palette.Text
			valBox.ClearTextOnFocus = true
			valBox.ZIndex = 61
			valBox.Parent = card
			Instance.new("UICorner", valBox).CornerRadius = UDim.new(0, 5)
			addInkStroke(valBox, 1.3)

			local bar = Instance.new("Frame")
			bar.Size = UDim2.new(1, -24, 0, 10)
			bar.Position = UDim2.new(0, 12, 0, 32)
			bar.BackgroundColor3 = Palette.Panel
			bar.BorderSizePixel = 0
			bar.ZIndex = 61
			bar.Parent = card
			Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)
			addInkStroke(bar, 1.5)

			local fill = Instance.new("Frame")
			fill.Size = UDim2.new(0, 0, 1, 0)
			fill.BackgroundColor3 = Palette.Accent
			fill.BorderSizePixel = 0
			fill.ZIndex = 62
			fill.Parent = bar
			Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

			local thumb = Instance.new("Frame")
			thumb.Name = "SliderThumb"
			thumb.Size = UDim2.new(0, 14, 0, 14)
			thumb.AnchorPoint = Vector2.new(0.5, 0.5)
			thumb.Position = UDim2.new(0, 0, 0.5, 0)
			thumb.BackgroundColor3 = Palette.Text
			thumb.BorderSizePixel = 0
			thumb.ZIndex = 63
			thumb.Parent = bar
			Instance.new("UICorner", thumb).CornerRadius = UDim.new(1, 0)
			addInkStroke(thumb, 1.6)

			local function formatDisplay(v)
				return tostring(v) .. (suffix and (" " .. tostring(suffix)) or "")
			end

			local function renderVal(v)
				local num = tonumber(v) or minV
				val = math.clamp(math.floor(num * 10 + 0.5) / 10, minV, maxV)
				local ratio = (maxV > minV) and ((val - minV) / (maxV - minV)) or 0
				valBox.Text = formatDisplay(val)
				anim(fill, TweenInfo.new(0.08), { Size = UDim2.new(ratio, 0, 1, 0), BackgroundColor3 = Palette.Accent })
				anim(thumb, TweenInfo.new(0.08), { Position = UDim2.new(ratio, 0, 0.5, 0) })
			end
			renderVal(val)
			registerSearchable(card, label, false)

			table.insert(conns, valBox.Focused:Connect(function()
				playSound("click")
				valBox.Text = tostring(val)
				anim(valBox, TweenInfo.new(0.12), { BackgroundColor3 = Palette.CardAlt })
			end))

			table.insert(conns, valBox.FocusLost:Connect(function()
				anim(valBox, TweenInfo.new(0.12), { BackgroundColor3 = Palette.Panel })
				local cleaned = string.match(valBox.Text or "", "[%-+]?%d*%.?%d+")
				local parsed = tonumber(cleaned)
				if parsed then
					renderVal(parsed)
					if type(callback) == "function" then
						pcall(callback, val)
					end
				else
					valBox.Text = formatDisplay(val)
				end
			end))

			local dragging = false
			local function applyX(xPos)
				local rel = math.clamp((xPos - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
				renderVal(minV + (maxV - minV) * rel)
				if type(callback) == "function" then
					pcall(callback, val)
				end
			end

			table.insert(conns, bar.InputBegan:Connect(function(inp)
				if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
					dragging = true
					playSound("click")
					anim(thumb, TweenInfo.new(0.12, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Size = UDim2.new(0, 18, 0, 18) })
					if slotScale then
						anim(slotScale, TweenInfo.new(0.14, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.08 })
					end
					applyX(inp.Position.X)
				end
			end))
			table.insert(conns, UserInputService.InputChanged:Connect(function(inp)
				if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
					applyX(inp.Position.X)
				end
			end))
			table.insert(conns, UserInputService.InputEnded:Connect(function(inp)
				if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
					if dragging then
						dragging = false
						anim(thumb, TweenInfo.new(0.12), { Size = UDim2.new(0, 14, 0, 14) })
						if slotScale then
							anim(slotScale, TweenInfo.new(0.14), { Scale = 1.0 })
						end
					end
				end
			end))

			return {
				Set = function(_, v, fireCallback)
					renderVal(v)
					if fireCallback and type(callback) == "function" then
						pcall(callback, val)
					end
				end,
				Get = function() return val end,
			}
		end

		function tab:AddColorPicker(label, defaultColor, callback, iconOverride)
			local currentColor = typeof(defaultColor) == "Color3" and defaultColor or Palette.Accent
			local presets = {
				Color3.fromRGB(56, 189, 248),
				Color3.fromRGB(74, 222, 128),
				Color3.fromRGB(248, 113, 113),
				Color3.fromRGB(250, 204, 21),
				Color3.fromRGB(168, 85, 247),
				Color3.fromRGB(251, 146, 60),
				Color3.fromRGB(255, 255, 255),
			}

			local card = Instance.new("Frame")
			card.LayoutOrder = nextOrder()
			card.Size = UDim2.new(1, -6, 0, 62)
			card.BackgroundColor3 = Palette.Card
			card.BorderSizePixel = 0
			card.ZIndex = 60
			card.Parent = page
			Instance.new("UICorner", card).CornerRadius = UDim.new(0, 9)
			addInkStroke(card, 2)
			addTopHighlight(card, 61, 16)
			addCardShadow(card, 9, 60)

			createIconSlot(card, iconOverride or "palette", 20, UDim2.new(0, 8, 0, 7), currentColor, Palette.SlotBg, 61)

			local lbl = Instance.new("TextLabel")
			lbl.Size = UDim2.new(1, -92, 0, 20)
			lbl.Position = UDim2.new(0, 36, 0, 7)
			lbl.BackgroundTransparency = 1
			lbl.ClipsDescendants = true
			lbl.Font = Fonts.UI
			lbl.TextSize = 11
			lbl.TextXAlignment = Enum.TextXAlignment.Left
			lbl.TextTruncate = Enum.TextTruncate.AtEnd
			lbl.Text = tostring(label or "Color")
			lbl.TextColor3 = Palette.Text
			lbl.ZIndex = 61
			lbl.Parent = card

			local preview = Instance.new("Frame")
			preview.Size = UDim2.new(0, 44, 0, 18)
			preview.Position = UDim2.new(1, -52, 0, 8)
			preview.BackgroundColor3 = currentColor
			preview.BorderSizePixel = 0
			preview.ZIndex = 61
			preview.Parent = card
			Instance.new("UICorner", preview).CornerRadius = UDim.new(0, 5)
			addInkStroke(preview, 1.5)

			local swatchRow = Instance.new("Frame")
			swatchRow.Size = UDim2.new(1, -20, 0, 20)
			swatchRow.Position = UDim2.new(0, 10, 0, 34)
			swatchRow.BackgroundTransparency = 1
			swatchRow.ZIndex = 61
			swatchRow.Parent = card

			local sLay = Instance.new("UIListLayout")
			sLay.FillDirection = Enum.FillDirection.Horizontal
			sLay.Padding = UDim.new(0, 6)
			sLay.Parent = swatchRow

			for idx, col in ipairs(presets) do
				local sw = Instance.new("TextButton")
				sw.Name = "Swatch_" .. tostring(idx)
				sw.Size = UDim2.new(0, 26, 0, 18)
				sw.BackgroundColor3 = col
				sw.BorderSizePixel = 0
				sw.Text = ""
				sw.AutoButtonColor = false
				sw.ZIndex = 62
				sw.Parent = swatchRow
				Instance.new("UICorner", sw).CornerRadius = UDim.new(0, 5)
				addInkStroke(sw, 1.4)

				table.insert(conns, sw.MouseButton1Click:Connect(function()
					playSound("select")
					currentColor = col
					anim(preview, TweenInfo.new(0.14), { BackgroundColor3 = currentColor })
					if type(callback) == "function" then
						pcall(callback, currentColor)
					end
				end))
			end
			registerSearchable(card, label, false)

			return {
				Get = function() return currentColor end,
				Set = function(_, col, fireCallback)
					if typeof(col) == "Color3" then
						currentColor = col
						anim(preview, TweenInfo.new(0.14), { BackgroundColor3 = currentColor })
						if fireCallback and type(callback) == "function" then
							pcall(callback, currentColor)
						end
					end
				end,
			}
		end

		function tab:AddKeybind(label, defaultKey, callback, iconOverride)
			local currentKeyCode = Enum.KeyCode[tostring(defaultKey or "F")] or Enum.KeyCode.F
			local listening = false

			local row = Instance.new("Frame")
			row.LayoutOrder = nextOrder()
			row.Size = UDim2.new(1, -6, 0, 38)
			row.BackgroundColor3 = Palette.Card
			row.BorderSizePixel = 0
			row.ZIndex = 60
			row.Parent = page
			Instance.new("UICorner", row).CornerRadius = UDim.new(0, 9)
			addInkStroke(row, 2)
			addTopHighlight(row, 61, 16)
			addCardShadow(row, 9, 60)

			local _, _, slotScale = createIconSlot(row, iconOverride or "keybind", 22, UDim2.new(0, 8, 0.5, -11), Palette.Text, Palette.SlotBg, 61)

			local lbl = Instance.new("TextLabel")
			lbl.Size = UDim2.new(1, -134, 1, 0)
			lbl.Position = UDim2.new(0, 38, 0, 0)
			lbl.BackgroundTransparency = 1
			lbl.ClipsDescendants = true
			lbl.Font = Fonts.UI
			lbl.TextSize = 11
			lbl.TextXAlignment = Enum.TextXAlignment.Left
			lbl.TextTruncate = Enum.TextTruncate.AtEnd
			lbl.Text = tostring(label or "Keybind")
			lbl.TextColor3 = Palette.Text
			lbl.ZIndex = 61
			lbl.Parent = row

			local keyBtn = Instance.new("TextButton")
			keyBtn.Size = UDim2.new(0, 80, 0, 24)
			keyBtn.Position = UDim2.new(1, -88, 0.5, -12)
			keyBtn.BackgroundColor3 = Palette.CardAlt
			keyBtn.BorderSizePixel = 0
			keyBtn.ClipsDescendants = true
			keyBtn.Font = Fonts.Bold
			keyBtn.TextSize = 10
			keyBtn.Text = currentKeyCode.Name
			keyBtn.TextColor3 = Palette.Text
			keyBtn.ZIndex = 61
			keyBtn.Parent = row
			Instance.new("UICorner", keyBtn).CornerRadius = UDim.new(0, 6)
			addInkStroke(keyBtn, 1.5)
			registerSearchable(row, label, false)

			table.insert(conns, keyBtn.MouseButton1Click:Connect(function()
				playSound("click")
				listening = true
				keyBtn.Text = "..."
				anim(keyBtn, TweenInfo.new(0.14), { BackgroundColor3 = toneFill("warn") })
				if slotScale then
					anim(slotScale, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.08 })
				end
			end))

			table.insert(conns, UserInputService.InputBegan:Connect(function(inp, gp)
				if destroyed or inp.UserInputType ~= Enum.UserInputType.Keyboard then
					return
				end
				if listening then
					listening = false
					if slotScale then
						anim(slotScale, TweenInfo.new(0.14), { Scale = 1.0 })
					end
					if inp.KeyCode and inp.KeyCode ~= Enum.KeyCode.Unknown then
						currentKeyCode = inp.KeyCode
						keyBtn.Text = currentKeyCode.Name
						playSound("select")
						anim(keyBtn, TweenInfo.new(0.14), { BackgroundColor3 = toneFill("ok") })
						task.delay(0.35, function() anim(keyBtn, TweenInfo.new(0.2), { BackgroundColor3 = Palette.CardAlt }) end)
						if type(callback) == "function" then
							pcall(callback, currentKeyCode.Name, false)
						end
					else
						keyBtn.Text = currentKeyCode.Name
						anim(keyBtn, TweenInfo.new(0.14), { BackgroundColor3 = Palette.CardAlt })
					end
				elseif not gp and inp.KeyCode == currentKeyCode and type(callback) == "function" then
					pcall(callback, currentKeyCode.Name, true)
				end
			end))

			return {
				Get = function() return currentKeyCode.Name end,
				Set = function(_, k)
					local kc = typeof(k) == "EnumItem" and k or Enum.KeyCode[tostring(k or "F")]
					if kc then
						currentKeyCode = kc
						keyBtn.Text = currentKeyCode.Name
					end
				end,
			}
		end

		function tab:AddDropdown(label, items, callback, iconOverride, dropOpts)
			dropOpts = type(dropOpts) == "table" and dropOpts or {}
			local filterable = dropOpts.Filterable == true
			local multiSelect = dropOpts.MultiSelect == true
			local list = type(items) == "table" and items or {}

			local selectedSingle = list[1] or "None"
			local selectedMulti = {}
			if multiSelect and type(dropOpts.Default) == "table" then
				for _, d in ipairs(dropOpts.Default) do
					local s = tostring(d)
					if table.find(list, s) and not table.find(selectedMulti, s) then
						table.insert(selectedMulti, s)
					end
				end
			elseif multiSelect and list[1] ~= nil then
				table.insert(selectedMulti, tostring(list[1]))
			end

			local isThisOpen = false

			local head = Instance.new("TextButton")
			head.LayoutOrder = nextOrder()
			head.Name = "Dropdown_" .. tostring(label or "Select")
			head.Size = UDim2.new(1, -6, 0, 38)
			head.BackgroundColor3 = Palette.Card
			head.BorderSizePixel = 0
			head.Text = ""
			head.AutoButtonColor = false
			head.ZIndex = 60
			head.Parent = page
			Instance.new("UICorner", head).CornerRadius = UDim.new(0, 9)
			addInkStroke(head, 2)
			addTopHighlight(head, 61, 16)
			addCardShadow(head, 9, 60)

			local _, _, slotScale = createIconSlot(head, iconOverride or label or "compass", 22, UDim2.new(0, 8, 0.5, -11), Palette.AccentBright, Palette.SlotBg, 61)
			bindHover(head, Palette.Card, Palette.CardHover, slotScale, true)

			local headLbl = Instance.new("TextLabel")
			headLbl.Size = UDim2.new(1, -76, 1, 0)
			headLbl.Position = UDim2.new(0, 38, 0, 0)
			headLbl.BackgroundTransparency = 1
			headLbl.ClipsDescendants = true
			headLbl.Font = Fonts.Bold
			headLbl.TextSize = 11
			headLbl.TextXAlignment = Enum.TextXAlignment.Left
			headLbl.TextTruncate = Enum.TextTruncate.AtEnd
			headLbl.TextColor3 = Palette.Text
			headLbl.ZIndex = 61
			headLbl.Parent = head

			local arrowBadge = Instance.new("TextLabel")
			arrowBadge.Size = UDim2.new(0, 22, 0, 22)
			arrowBadge.Position = UDim2.new(1, -30, 0.5, -11)
			arrowBadge.BackgroundColor3 = Palette.Panel
			arrowBadge.BorderSizePixel = 0
			arrowBadge.Font = Fonts.Bold
			arrowBadge.TextSize = 10
			arrowBadge.Text = "▾"
			arrowBadge.TextColor3 = Palette.Text
			arrowBadge.ZIndex = 61
			arrowBadge.Parent = head
			Instance.new("UICorner", arrowBadge).CornerRadius = UDim.new(0, 6)
			addInkStroke(arrowBadge, 1.3)

			local function isSelected(itemStr)
				if multiSelect then
					return table.find(selectedMulti, itemStr) ~= nil
				end
				return tostring(selectedSingle) == itemStr
			end

			local function getSummaryText()
				if multiSelect then
					if #selectedMulti == 0 then
						return "None"
					elseif #selectedMulti == 1 then
						return selectedMulti[1]
					else
						return tostring(#selectedMulti) .. " selected"
					end
				end
				return tostring(selectedSingle)
			end

			local function refreshHeadText()
				headLbl.Text = string.format("%s: %s", tostring(label or "Select"), getSummaryText())
			end
			refreshHeadText()
			registerSearchable(head, tostring(label or "") .. " " .. table.concat(list, " "), false)

			local function closeSelf()
				if not isThisOpen then
					return
				end
				isThisOpen = false
				if activeDropdownTracker then
					activeDropdownTracker:Disconnect()
					activeDropdownTracker = nil
				end
				arrowBadge.Text = "▾"
				anim(arrowBadge, TweenInfo.new(0.14), { BackgroundColor3 = Palette.Panel })
				anim(head, TweenInfo.new(0.14), { BackgroundColor3 = Palette.Card })
				dropBackdrop.Visible = false
				dropSearchBox.Visible = false
				dropSearchBox.Text = ""
				local tw = anim(dropPopup, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
					Size = UDim2.new(0, dropPopup.AbsoluteSize.X > 0 and dropPopup.AbsoluteSize.X or 220, 0, 0),
				})
				if tw then
					tw.Completed:Once(function()
						if not isThisOpen and not destroyed then
							dropPopup.Visible = false
						end
					end)
				else
					dropPopup.Visible = false
				end
			end

			local searchConn = nil
			local function populatePopup(filterText)
				for _, ch in ipairs(dropScroll:GetChildren()) do
					if ch:IsA("TextButton") then
						ch:Destroy()
					end
				end
				local q = string.lower(tostring(filterText or ""))
				local shown = 0
				for idx, item in ipairs(list) do
					local itemStr = tostring(item)
					if q == "" or string.find(string.lower(itemStr), q, 1, true) then
						shown = shown + 1
						local sel = isSelected(itemStr)
						local normalBg = sel and toneFill("ok") or Palette.Card
						local opt = Instance.new("TextButton")
						opt.Name = "Opt_" .. tostring(idx)
						opt.LayoutOrder = idx
						opt.Size = UDim2.new(1, -2, 0, 28)
						opt.BackgroundColor3 = normalBg
						opt.BorderSizePixel = 0
						opt.ClipsDescendants = true
						opt.Font = sel and Fonts.Bold or Fonts.UI
						opt.TextSize = 10
						opt.TextXAlignment = Enum.TextXAlignment.Left
						opt.TextTruncate = Enum.TextTruncate.AtEnd
						opt.Text = (sel and "  ✓  " or "  •  ") .. itemStr
						opt.TextColor3 = Palette.Text
						opt.AutoButtonColor = false
						opt.ZIndex = 516
						opt.Parent = dropScroll
						Instance.new("UICorner", opt).CornerRadius = UDim.new(0, 6)
						addInkStroke(opt, 1.4)
						bindHover(opt, normalBg, sel and Palette.GreenDeep or Palette.CardHover, nil, false)

						table.insert(conns, opt.MouseButton1Click:Connect(function()
							if multiSelect then
								playSound("click")
								local pos = table.find(selectedMulti, itemStr)
								if pos then
									table.remove(selectedMulti, pos)
								else
									table.insert(selectedMulti, itemStr)
								end
								refreshHeadText()
								populatePopup(filterable and dropSearchBox.Text or "")
								if type(callback) == "function" then
									local copy = {}
									for _, v in ipairs(selectedMulti) do
										table.insert(copy, v)
									end
									pcall(callback, copy, itemStr)
								end
							else
								playSound("select")
								selectedSingle = itemStr
								refreshHeadText()
								closeAllDropdowns()
								if type(callback) == "function" then
									pcall(callback, selectedSingle)
								end
							end
						end))
					end
				end
				return shown
			end

			local function computePopupBounds(targetH)
				local cam = Workspace.CurrentCamera
				local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
				local wPx = math.max(head.AbsoluteSize.X, 195)
				local xPos = math.clamp(head.AbsolutePosition.X, 8, math.max(8, vp.X - wPx - 8))
				local belowY = head.AbsolutePosition.Y + head.AbsoluteSize.Y + 4
				local aboveY = head.AbsolutePosition.Y - targetH - 4
				local yPos = (belowY + targetH <= vp.Y - 8 or belowY <= aboveY) and belowY or math.max(8, aboveY)
				return xPos, yPos, wPx
			end

			local function openSelf()
				if activeDropdownClose == closeSelf then
					playSound("click")
					closeSelf()
					activeDropdownClose = nil
					return
				end
				closeAllDropdowns()
				playSound("dropdown")
				isThisOpen = true
				activeDropdownClose = closeSelf
				arrowBadge.Text = "▴"
				anim(arrowBadge, TweenInfo.new(0.14), { BackgroundColor3 = Palette.AccentDeep })
				anim(head, TweenInfo.new(0.14), { BackgroundColor3 = Palette.CardAlt })

				local shownCount = populatePopup("")
				local searchH = filterable and 34 or 0
				local listH = math.clamp(shownCount * 32 + 8, 36, 152)
				local totalH = searchH + listH + 10

				dropSearchBox.Visible = filterable
				dropSearchBox.Text = ""
				if filterable then
					dropScroll.Position = UDim2.new(0, 4, 0, 38)
					dropScroll.Size = UDim2.new(1, -8, 1, -42)
				else
					dropScroll.Position = UDim2.new(0, 4, 0, 5)
					dropScroll.Size = UDim2.new(1, -8, 1, -10)
				end

				local xPos, yPos, wPx = computePopupBounds(totalH)

				if searchConn then
					searchConn:Disconnect()
					searchConn = nil
				end
				if filterable then
					searchConn = dropSearchBox:GetPropertyChangedSignal("Text"):Connect(function()
						if not isThisOpen then
							return
						end
						local fCount = populatePopup(dropSearchBox.Text)
						local nextListH = math.clamp(fCount * 32 + 8, 36, 152)
						totalH = searchH + nextListH + 10
						dropPopup.Size = UDim2.new(0, wPx, 0, totalH)
					end)
					table.insert(conns, searchConn)
				end

				activeDropdownTracker = RunService.RenderStepped:Connect(function()
					if not isThisOpen or destroyed or not head or not head.Parent or not head.Visible then
						closeAllDropdowns()
						return
					end
					local nx, ny, nw = computePopupBounds(totalH)
					dropPopup.Position = UDim2.new(0, nx, 0, ny)
					if dropPopup.Size.X.Offset ~= nw then
						dropPopup.Size = UDim2.new(0, nw, 0, dropPopup.Size.Y.Offset)
					end
				end)

				dropBackdrop.Visible = true
				dropPopup.Position = UDim2.new(0, xPos, 0, yPos)
				dropPopup.Size = UDim2.new(0, wPx, 0, 0)
				dropPopup.Visible = true
				anim(dropPopup, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
					Size = UDim2.new(0, wPx, 0, totalH),
				})
			end

			table.insert(conns, head.MouseButton1Click:Connect(openSelf))

			return {
				Refresh = function(_, newItems, keepSelection)
					list = type(newItems) == "table" and newItems or {}
					if multiSelect then
						if not keepSelection then
							table.clear(selectedMulti)
						else
							for i = #selectedMulti, 1, -1 do
								if not table.find(list, selectedMulti[i]) then
									table.remove(selectedMulti, i)
								end
							end
						end
					else
						if not keepSelection or not table.find(list, selectedSingle) then
							selectedSingle = list[1] or "None"
						end
					end
					refreshHeadText()
					if isThisOpen then
						populatePopup(filterable and dropSearchBox.Text or "")
					end
				end,
				Set = function(_, value, fireCallback)
					if multiSelect and type(value) == "table" then
						table.clear(selectedMulti)
						for _, v in ipairs(value) do
							local s = tostring(v)
							if not table.find(selectedMulti, s) then
								table.insert(selectedMulti, s)
							end
						end
						refreshHeadText()
						if isThisOpen then
							populatePopup(filterable and dropSearchBox.Text or "")
						end
						if fireCallback and type(callback) == "function" then
							local copy = {}
							for _, v in ipairs(selectedMulti) do
								table.insert(copy, v)
							end
							pcall(callback, copy)
						end
					else
						local vStr = tostring(value or "")
						if vStr ~= "" then
							selectedSingle = vStr
							refreshHeadText()
							if isThisOpen then
								populatePopup(filterable and dropSearchBox.Text or "")
							end
							if fireCallback and type(callback) == "function" then
								pcall(callback, selectedSingle)
							end
						end
					end
				end,
				Get = function()
					if multiSelect then
						local copy = {}
						for _, v in ipairs(selectedMulti) do
							table.insert(copy, v)
						end
						return copy
					end
					return selectedSingle
				end,
			}
		end

		function tab:AddInput(placeholder, callback, iconOverride)
			local tb = Instance.new("TextBox")
			tb.LayoutOrder = nextOrder()
			tb.Size = UDim2.new(1, -6, 0, 36)
			tb.BackgroundColor3 = Palette.Card
			tb.BorderSizePixel = 0
			tb.ClipsDescendants = true
			tb.Font = Fonts.UI
			tb.TextSize = 10
			tb.Text = ""
			tb.PlaceholderText = tostring(placeholder or "Type here...")
			tb.PlaceholderColor3 = Palette.SubText
			tb.TextColor3 = Palette.Text
			tb.ClearTextOnFocus = false
			tb.ZIndex = 60
			tb.Parent = page
			Instance.new("UICorner", tb).CornerRadius = UDim.new(0, 9)
			addInkStroke(tb, 2)
			addTopHighlight(tb, 61, 16)
			addCardShadow(tb, 9, 60)
			local hasIcon = iconOverride ~= nil
			if hasIcon then
				createIconSlot(tb, iconOverride, 20, UDim2.new(0, 8, 0.5, -10), Palette.Text, Palette.SlotBg, 60)
			end
			local pad = Instance.new("UIPadding")
			pad.PaddingLeft = UDim.new(0, hasIcon and 36 or 12)
			pad.PaddingRight = UDim.new(0, 12)
			pad.Parent = tb
			registerSearchable(tb, placeholder, false)

			table.insert(conns, tb.Focused:Connect(function()
				playSound("click")
				anim(tb, TweenInfo.new(0.14), { BackgroundColor3 = Palette.CardAlt })
			end))
			table.insert(conns, tb.FocusLost:Connect(function()
				anim(tb, TweenInfo.new(0.14), { BackgroundColor3 = Palette.Card })
				if type(callback) == "function" then
					pcall(callback, tb.Text)
				end
			end))
			return tb
		end

		function tab:AddButton(label, callback, tone, iconOverride)
			local baseCol = tone and toneFill(tone) or Palette.CardAlt
			local hoverCol = tone and toneColor(tone) or Palette.CardHover
			local btn = Instance.new("TextButton")
			btn.LayoutOrder = nextOrder()
			btn.Size = UDim2.new(1, -6, 0, 38)
			btn.BackgroundColor3 = baseCol
			btn.BorderSizePixel = 0
			btn.Text = ""
			btn.AutoButtonColor = false
			btn.ZIndex = 60
			btn.Parent = page
			Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 9)
			addInkStroke(btn, 2)
			addTopHighlight(btn, 61, 16)
			addCardShadow(btn, 9, 60)
			addSubtleGradient(btn, 90, 255, 224)
			if tone then
				addAnimatedBorder(btn, 9, toneColor(tone), baseCol, 110, 62)
			end

			local hasIcon = iconOverride ~= nil
			local slotScale = nil
			if hasIcon then
				_, _, slotScale = createIconSlot(btn, iconOverride, 22, UDim2.new(0, 8, 0.5, -11), Palette.Text, Palette.SlotBg, 61)
			end
			bindHover(btn, baseCol, tone and baseCol or hoverCol, slotScale, true)

			local btnLbl = Instance.new("TextLabel")
			btnLbl.Size = UDim2.new(1, hasIcon and -46 or -16, 1, 0)
			btnLbl.Position = UDim2.new(0, hasIcon and 38 or 8, 0, 0)
			btnLbl.BackgroundTransparency = 1
			btnLbl.ClipsDescendants = true
			btnLbl.Font = Fonts.Bold
			btnLbl.TextSize = 11
			btnLbl.TextXAlignment = hasIcon and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center
			btnLbl.TextTruncate = Enum.TextTruncate.AtEnd
			btnLbl.Text = tostring(label or "Action")
			btnLbl.TextColor3 = Palette.Text
			btnLbl.ZIndex = 61
			btnLbl.Parent = btn
			registerSearchable(btn, label, false)

			table.insert(conns, btn.MouseButton1Click:Connect(function()
				playSound("click")
				if slotScale then
					slotScale.Scale = 0.80
					anim(slotScale, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.06 })
				end
				anim(btn, TweenInfo.new(0.07), { BackgroundColor3 = Palette.AccentDeep })
				task.delay(0.09, function()
					anim(btn, TweenInfo.new(0.14), { BackgroundColor3 = baseCol })
				end)
				if type(callback) == "function" then
					pcall(callback)
				end
			end))
			return btn
		end

		function tab:AddIconGrid(title, iconsOrQuery, callback, gridOpts)
			gridOpts = type(gridOpts) == "table" and gridOpts or {}
			local cellPx = math.clamp(tonumber(gridOpts.CellSize) or 36, 26, 56)
			local heightPx = math.clamp(tonumber(gridOpts.Height) or 150, 74, 340)
			local showFilter = gridOpts.Filterable ~= false

			local iconList = {}
			if type(iconsOrQuery) == "table" and #iconsOrQuery > 0 then
				for _, v in ipairs(iconsOrQuery) do
					table.insert(iconList, tostring(v))
				end
			else
				iconList = TefeciUI:SearchIcons(tostring(iconsOrQuery or ""), tonumber(gridOpts.Limit) or 120)
			end

			local card = Instance.new("Frame")
			card.LayoutOrder = nextOrder()
			card.Size = UDim2.new(1, -6, 0, heightPx)
			card.BackgroundColor3 = Palette.Card
			card.BorderSizePixel = 0
			card.ZIndex = 60
			card.Parent = page
			Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)
			addInkStroke(card, 2)
			addTopHighlight(card, 61, 16)
			addCardShadow(card, 10, 60)

			createIconSlot(card, "layoutgrid", 20, UDim2.new(0, 10, 0, 7), Palette.AccentBright, Palette.SlotBg, 61)

			local hdr = Instance.new("TextLabel")
			hdr.Size = UDim2.new(0.55, -38, 0, 18)
			hdr.Position = UDim2.new(0, 38, 0, 8)
			hdr.BackgroundTransparency = 1
			hdr.ClipsDescendants = true
			hdr.Font = Fonts.Bold
			hdr.TextSize = 10
			hdr.TextXAlignment = Enum.TextXAlignment.Left
			hdr.TextTruncate = Enum.TextTruncate.AtEnd
			hdr.Text = string.upper(tostring(title or ("ICONS (" .. tostring(#iconList) .. ")")))
			hdr.TextColor3 = Palette.Text
			hdr.ZIndex = 61
			hdr.Parent = card

			local filterBox = nil
			if showFilter then
				filterBox = Instance.new("TextBox")
				filterBox.Size = UDim2.new(0.42, -10, 0, 20)
				filterBox.Position = UDim2.new(0.58, 0, 0, 6)
				filterBox.BackgroundColor3 = Palette.Panel
				filterBox.BorderSizePixel = 0
				filterBox.ClipsDescendants = true
				filterBox.Font = Fonts.UI
				filterBox.TextSize = 10
				filterBox.Text = ""
				filterBox.PlaceholderText = "Search icons..."
				filterBox.PlaceholderColor3 = Palette.SubText
				filterBox.TextColor3 = Palette.Text
				filterBox.ClearTextOnFocus = false
				filterBox.ZIndex = 61
				filterBox.Parent = card
				Instance.new("UICorner", filterBox).CornerRadius = UDim.new(0, 5)
				addInkStroke(filterBox, 1.3)
				local fPad = Instance.new("UIPadding")
				fPad.PaddingLeft = UDim.new(0, 6)
				fPad.PaddingRight = UDim.new(0, 6)
				fPad.Parent = filterBox
			end

			local gridScroll = Instance.new("ScrollingFrame")
			gridScroll.Name = "SideBySideIconScroll"
			gridScroll.Size = UDim2.new(1, -16, 1, -36)
			gridScroll.Position = UDim2.new(0, 8, 0, 30)
			gridScroll.BackgroundColor3 = Palette.Panel
			gridScroll.BorderSizePixel = 0
			gridScroll.ScrollBarThickness = 3
			gridScroll.ScrollBarImageColor3 = Palette.Ink
			gridScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
			gridScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
			gridScroll.ZIndex = 61
			gridScroll.Parent = card
			Instance.new("UICorner", gridScroll).CornerRadius = UDim.new(0, 8)
			addInkStroke(gridScroll, 1.5)

			local gridLayout = Instance.new("UIGridLayout")
			gridLayout.CellSize = UDim2.new(0, cellPx, 0, cellPx)
			gridLayout.CellPadding = UDim2.new(0, 6, 0, 6)
			gridLayout.FillDirection = Enum.FillDirection.Horizontal
			gridLayout.SortOrder = Enum.SortOrder.LayoutOrder
			gridLayout.Parent = gridScroll

			local gPad = Instance.new("UIPadding")
			gPad.PaddingTop = UDim.new(0, 6)
			gPad.PaddingBottom = UDim.new(0, 6)
			gPad.PaddingLeft = UDim.new(0, 6)
			gPad.PaddingRight = UDim.new(0, 6)
			gPad.Parent = gridScroll

			local selectedIconName = nil
			local cellButtons = {}

			local function renderGrid(listToRender)
				for _, ch in ipairs(gridScroll:GetChildren()) do
					if ch:IsA("TextButton") then
						ch:Destroy()
					end
				end
				table.clear(cellButtons)

				for idx, iName in ipairs(listToRender) do
					local isSel = (selectedIconName == iName)
					local cell = Instance.new("TextButton")
					cell.Name = "IconCell_" .. iName
					cell.LayoutOrder = idx
					cell.BackgroundColor3 = isSel and toneFill("ok") or Palette.Card
					cell.BorderSizePixel = 0
					cell.Text = ""
					cell.AutoButtonColor = false
					cell.ZIndex = 62
					cell.Parent = gridScroll
					Instance.new("UICorner", cell).CornerRadius = UDim.new(0, 7)
					addInkStroke(cell, 1.5)

					local imgPx = math.max(cellPx - 14, 14)
					local img = Instance.new("ImageLabel")
					img.Size = UDim2.new(0, imgPx, 0, imgPx)
					img.AnchorPoint = Vector2.new(0.5, 0.5)
					img.Position = UDim2.new(0.5, 0, 0.5, 0)
					img.BackgroundTransparency = 1
					img.Image = resolveIcon(iName)
					img.ImageColor3 = isSel and Palette.AccentBright or Palette.Text
					img.ScaleType = Enum.ScaleType.Fit
					img.ZIndex = 62
					img.Parent = cell

					cellButtons[iName] = cell
					bindHover(cell, isSel and toneFill("ok") or Palette.Card, Palette.CardHover, nil, false)

					table.insert(conns, cell.MouseButton1Click:Connect(function()
						playSound("select")
						selectedIconName = iName
						hdr.Text = string.upper(tostring(title or "ICON")) .. " • " .. string.upper(iName)
						for k, cBtn in pairs(cellButtons) do
							anim(cBtn, TweenInfo.new(0.12), {
								BackgroundColor3 = (k == selectedIconName) and toneFill("ok") or Palette.Card,
							})
						end
						if type(callback) == "function" then
							pcall(callback, iName, resolveIcon(iName))
						end
					end))
				end
			end

			renderGrid(iconList)
			registerSearchable(card, tostring(title or "") .. " " .. table.concat(iconList, " "), false)

			if filterBox then
				table.insert(conns, filterBox:GetPropertyChangedSignal("Text"):Connect(function()
					local q = normalizeIconKey(filterBox.Text)
					if q == "" then
						renderGrid(iconList)
					else
						local filtered = TefeciUI:SearchIcons(q, tonumber(gridOpts.Limit) or 120)
						renderGrid(filtered)
					end
				end))
			end

			return {
				Get = function() return selectedIconName end,
				Refresh = function(_, newList)
					iconList = type(newList) == "table" and newList or TefeciUI:SearchIcons("", 120)
					renderGrid(iconList)
				end,
			}
		end

		function tab:AddLogBox(title, height, iconOverride)
			local logs = {}
			local card = Instance.new("Frame")
			card.LayoutOrder = nextOrder()
			card.Size = UDim2.new(1, -6, 0, height or 94)
			card.BackgroundColor3 = Palette.Card
			card.BorderSizePixel = 0
			card.ZIndex = 60
			card.Parent = page
			Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)
			addInkStroke(card, 2)
			addTopHighlight(card, 61, 16)
			addCardShadow(card, 10, 60)

			createIconSlot(card, iconOverride or "info", 20, UDim2.new(0, 10, 0, 7), Palette.AccentBright, Palette.SlotBg, 61)

			local hdr = Instance.new("TextLabel")
			hdr.Size = UDim2.new(1, -46, 0, 18)
			hdr.Position = UDim2.new(0, 38, 0, 8)
			hdr.BackgroundTransparency = 1
			hdr.ClipsDescendants = true
			hdr.Font = Fonts.Bold
			hdr.TextSize = 10
			hdr.TextXAlignment = Enum.TextXAlignment.Left
			hdr.TextTruncate = Enum.TextTruncate.AtEnd
			hdr.Text = string.upper(tostring(title or "ACTIVITY LOG"))
			hdr.TextColor3 = Palette.Text
			hdr.ZIndex = 61
			hdr.Parent = card

			local txt = Instance.new("TextLabel")
			txt.Size = UDim2.new(1, -24, 1, -35)
			txt.Position = UDim2.new(0, 12, 0, 31)
			txt.BackgroundTransparency = 1
			txt.ClipsDescendants = true
			txt.Font = Fonts.UI
			txt.TextSize = 10
			txt.TextWrapped = true
			txt.TextXAlignment = Enum.TextXAlignment.Left
			txt.TextYAlignment = Enum.TextYAlignment.Top
			txt.Text = "Waiting for events..."
			txt.TextColor3 = Palette.Text
			txt.ZIndex = 61
			txt.Parent = card
			registerSearchable(card, title, false)

			return {
				Push = function(_, line, tone)
					local stamp = os.date("%H:%M:%S")
					table.insert(logs, 1, string.format("[%s] %s", stamp, tostring(line or "")))
					if #logs > 6 then
						table.remove(logs, 7)
					end
					txt.Text = table.concat(logs, "\n")
					txt.TextColor3 = tone and toneColor(tone) or Palette.Text
				end,
				Clear = function()
					table.clear(logs)
					txt.Text = "Cleared."
					txt.TextColor3 = Palette.Text
				end,
			}
		end

		return tab
	end

	function window:Destroy()
		if destroyed then
			return
		end
		destroyed = true
		closeAllDropdowns()
		table.clear(animatedBorders)
		for _, tw in ipairs(tweens) do
			pcall(function() tw:Cancel() end)
		end
		table.clear(tweens)
		for _, c in ipairs(conns) do
			pcall(function() c:Disconnect() end)
		end
		table.clear(conns)
		if sg and sg.Parent then
			pcall(function() sg:Destroy() end)
		end
	end

	if playIntroOnStart then
		playIntroVideoSequence(revealHubEntrance)
	else
		revealHubEntrance()
	end

	return window
end

function TefeciUI:new(opts)
	local targetSelf = (type(self) == "table" and self.CreateWindow) and self or TefeciUI
	return targetSelf:CreateWindow(opts)
end

TefeciUI.new = TefeciUI.new

pcall(function()
	if type(env) == "table" then
		env.TefeciUI = TefeciUI
	end
end)

return TefeciUI
