const SITE = String.raw`<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="theme-color" content="#090b12">
<meta name="description" content="TEFECI HUB — multilingual LootLabs key system with 12-hour access.">
<title>TEFECI HUB — Key System</title>
<style>
:root{color-scheme:dark;--bg:#090b12;--panel:#111522;--line:#252c3c;--text:#f4f6ff;--muted:#aab3c8;--blue:#6ca7ff;--cyan:#62e0d1;--purple:#a98bff}
*{box-sizing:border-box}body{margin:0;background:radial-gradient(ellipse at 50% -20%,#17264a 0,transparent 55%),var(--bg);color:var(--text);font:15px/1.6 Inter,ui-sans-serif,system-ui,-apple-system,Segoe UI,sans-serif}
a{color:inherit;text-decoration:none}.wrap{max-width:1120px;margin:auto;padding:0 22px}.nav{height:76px;display:flex;align-items:center;justify-content:space-between;border-bottom:1px solid #ffffff12}.brand{display:flex;align-items:center;gap:12px;font-weight:900;letter-spacing:.08em}.mark{width:38px;height:38px;border-radius:12px;background:linear-gradient(135deg,#4c83ff,#9a75ff);display:grid;place-items:center;box-shadow:0 8px 30px #477eff55}.mark svg{width:23px}.navright{display:flex;align-items:center;gap:20px}.navlink{color:var(--muted);font-size:13px}.lang{background:#121827;border:1px solid var(--line);border-radius:11px;color:var(--text);padding:10px 12px;max-width:190px}
.hero{padding:90px 0 64px;text-align:center}.pill{display:inline-flex;align-items:center;gap:8px;padding:7px 12px;border:1px solid #6ca7ff44;background:#6ca7ff12;border-radius:99px;color:#a9caff;font-size:12px;font-weight:700}.dot{width:7px;height:7px;border-radius:50%;background:#61e0b0;box-shadow:0 0 12px #61e0b0}.hero h1{font-size:clamp(42px,8vw,78px);line-height:1.02;letter-spacing:-.06em;margin:24px 0 18px}.grad{background:linear-gradient(100deg,#76aaff,#a58cff 55%,#5de0d1);-webkit-background-clip:text;background-clip:text;color:transparent}.hero p{max-width:650px;margin:0 auto;color:var(--muted);font-size:17px}.actions{display:flex;justify-content:center;gap:12px;flex-wrap:wrap;margin-top:30px}.btn{display:inline-flex;align-items:center;justify-content:center;gap:9px;padding:13px 20px;border-radius:13px;font-weight:800;border:1px solid var(--line);transition:.2s}.primary{background:linear-gradient(120deg,#4c83ff,#896dff);border:0;box-shadow:0 12px 32px #587fff35}.secondary{background:#141a29}.btn:hover{transform:translateY(-2px);filter:brightness(1.12)}
.stats{display:grid;grid-template-columns:repeat(3,1fr);gap:14px;max-width:760px;margin:55px auto 0}.stat,.card{background:linear-gradient(145deg,#141a29,#0e121d);border:1px solid var(--line);border-radius:18px;padding:20px}.stat strong{display:block;font-size:24px}.stat span{color:var(--muted);font-size:12px}
section{padding:45px 0}.sectionhead{text-align:center;margin:0 auto 28px}.sectionhead h2{font-size:30px;letter-spacing:-.03em;margin:0 0 8px}.sectionhead p{color:var(--muted);margin:0}.cards{display:grid;grid-template-columns:repeat(3,1fr);gap:15px}.card .ico{width:42px;height:42px;border-radius:13px;display:grid;place-items:center;background:#6ca7ff18;color:#91baff;font-size:20px}.card h3{margin:15px 0 6px;font-size:17px}.card p{margin:0;color:var(--muted);font-size:13px}
.steps{display:grid;grid-template-columns:repeat(3,1fr);gap:14px}.step{border:1px solid var(--line);background:#101522;border-radius:16px;padding:20px}.num{font-size:12px;color:var(--cyan);font-weight:900;letter-spacing:.12em}.step h3{margin:8px 0}.step p{margin:0;color:var(--muted);font-size:13px}
.faq{max-width:780px;margin:auto}.faq details{background:#101522;border:1px solid var(--line);border-radius:13px;padding:16px 18px;margin:10px 0}.faq summary{font-weight:750;cursor:pointer}.faq p{color:var(--muted);margin:10px 0 0}
.footer{border-top:1px solid #ffffff12;margin-top:45px;padding:28px 0 40px;color:var(--muted);font-size:12px;display:flex;justify-content:space-between;gap:15px;flex-wrap:wrap}.notice{font-size:12px;color:#8994aa;margin-top:18px}
@media(max-width:720px){.navlink{display:none}.hero{padding:65px 0 35px}.stats,.cards,.steps{grid-template-columns:1fr}.stat{padding:16px}.sectionhead h2{font-size:25px}.wrap{padding:0 16px}.nav{height:66px}.brand{font-size:13px}.lang{max-width:145px}}

/* Script library */
.library{padding:54px 0 30px}.library-shell{border:1px solid #29334a;background:linear-gradient(145deg,#141b2c,#0c111d);border-radius:24px;padding:26px;box-shadow:0 24px 70px #0005}.library-top{display:flex;align-items:center;justify-content:space-between;gap:16px;flex-wrap:wrap;margin-bottom:22px}.library-tag{font-size:11px;font-weight:900;letter-spacing:.14em;color:#81b4ff}.library-search{background:#0b1120;border:1px solid #2b3650;border-radius:12px;padding:12px 14px;color:#fff;min-width:min(100%,260px);outline:none}.game-grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(230px,1fr));gap:16px}.game-card{background:#0d1422;border:1px solid #2a3550;border-radius:18px;overflow:hidden;transition:.2s}.game-card:hover{transform:translateY(-3px);border-color:#638ee8}.game-art{height:118px;background:radial-gradient(circle at 75% 15%,#856bff66,transparent 35%),linear-gradient(130deg,#172e4c,#1a1835);display:flex;align-items:center;justify-content:center;font-size:43px}.game-info{padding:17px}.game-info h3{margin:0 0 5px}.game-info p{margin:0 0 14px;color:var(--muted);font-size:13px}.game-actions{display:flex;gap:8px;flex-wrap:wrap}.small-btn{border:1px solid #34415d;background:#172238;color:#eaf1ff;border-radius:10px;padding:10px 13px;font-weight:800;cursor:pointer}.small-btn.primary{background:linear-gradient(120deg,#4c83ff,#896dff);border:0}.code-panel{margin-top:18px;border:1px solid #293650;border-radius:16px;overflow:hidden;background:#080d16;display:none}.code-head{padding:12px 15px;display:flex;align-items:center;justify-content:space-between;gap:12px;border-bottom:1px solid #263149;color:#b9c8e4;font-size:12px}.code-area{display:block;width:100%;min-height:320px;max-height:560px;resize:vertical;border:0;outline:0;background:#080d16;color:#c8dcff;padding:16px;font:12px/1.55 ui-monospace,SFMono-Regular,Consolas,monospace;white-space:pre;overflow:auto}.library-status{font-size:12px;color:#91a5c5;margin-top:12px;min-height:18px}.empty-search{display:none;color:var(--muted);padding:20px;text-align:center}
@media(max-width:720px){.library-shell{padding:17px;border-radius:18px}.library-top{align-items:stretch}.library-search{width:100%;min-width:0}.code-area{min-height:250px;font-size:11px}.game-grid{grid-template-columns:1fr}}

.library-filters{display:flex;gap:8px;flex-wrap:wrap;margin:-6px 0 18px}.filter-chip{border:1px solid #2b3650;background:#0d1422;color:#aebbd2;padding:8px 13px;border-radius:99px;font-size:12px;font-weight:800;cursor:pointer}.filter-chip.active{background:#263c67;border-color:#628ee8;color:#fff}.card-meta{display:flex;align-items:center;justify-content:space-between;gap:8px}.live-dot{font-size:9px;letter-spacing:.1em;color:#75e2c2;border:1px solid #75e2c244;border-radius:99px;padding:4px 7px}.game-art{position:relative;overflow:hidden;background:radial-gradient(circle at 75% 15%,#856bff66,transparent 35%),linear-gradient(130deg,#172e4c,#1a1835)}.game-art span{font-size:13px;font-weight:1000;letter-spacing:.2em;color:#e4edff;z-index:1}.game-art i{position:absolute;right:20px;bottom:-27px;font-size:94px;font-style:normal;font-weight:1000;color:#ffffff12}.hub-art{background:radial-gradient(circle at 70% 20%,#5de0d166,transparent 32%),linear-gradient(130deg,#132c43,#21163a)}.copy-loader{min-width:145px}.library-status{transition:color .2s}.game-card[hidden]{display:none}

/* TEFECI animated icon system */
:root{--glow:#648cff}
body{overflow-x:hidden;background:radial-gradient(ellipse at 12% 8%,#1a3470aa 0,transparent 34%),radial-gradient(ellipse at 90% 22%,#39215faa 0,transparent 32%),#080b13}
body:before{content:"";position:fixed;inset:0;pointer-events:none;z-index:-1;opacity:.22;background-image:linear-gradient(#8aaaff0c 1px,transparent 1px),linear-gradient(90deg,#8aaaff0c 1px,transparent 1px);background-size:42px 42px;mask-image:linear-gradient(to bottom,#000,transparent 80%)}
.mark{position:relative;overflow:hidden}.mark:after{content:"";position:absolute;inset:-60%;background:linear-gradient(110deg,transparent 38%,#ffffff66 50%,transparent 62%);transform:translateX(-70%) rotate(18deg);animation:markSweep 4s ease-in-out infinite}
@keyframes markSweep{0%,55%{transform:translateX(-75%) rotate(18deg)}85%,100%{transform:translateX(75%) rotate(18deg)}}
.hero{position:relative}.hero:before,.hero:after{content:"";position:absolute;border:1px solid #759aff20;border-radius:50%;pointer-events:none;animation:orbit 18s linear infinite}.hero:before{width:360px;height:360px;top:10px;left:calc(50% - 180px)}.hero:after{width:470px;height:470px;top:-45px;left:calc(50% - 235px);animation-direction:reverse;animation-duration:28s}
@keyframes orbit{to{transform:rotate(360deg)}}
.hero>*{position:relative;z-index:1}.pill{box-shadow:0 0 35px #6ca7ff18}.dot{animation:pulseDot 1.8s ease-in-out infinite}
@keyframes pulseDot{50%{box-shadow:0 0 0 7px #61e0b022,0 0 22px #61e0b0}}
.card,.step,.stat,.library-shell{backdrop-filter:blur(14px);box-shadow:0 16px 55px #0003}
.card,.step{transition:transform .28s,border-color .28s,box-shadow .28s}.card:hover,.step:hover{transform:translateY(-5px);border-color:#6ca7ff88;box-shadow:0 18px 48px #426dff20}
.ico{font-size:0!important;position:relative;overflow:hidden}.ico svg{width:23px;height:23px;stroke:currentColor;fill:none;stroke-width:1.8;stroke-linecap:round;stroke-linejoin:round;animation:iconFloat 3s ease-in-out infinite}
@keyframes iconFloat{50%{transform:translateY(-3px) rotate(-4deg)}}
.game-card{position:relative;isolation:isolate;box-shadow:0 14px 40px #0003}.game-card:before{content:"";position:absolute;inset:0;border-radius:inherit;padding:1px;background:linear-gradient(135deg,#83aaff66,transparent 45%,#a78bfa55);-webkit-mask:linear-gradient(#000 0 0) content-box,linear-gradient(#000 0 0);-webkit-mask-composite:xor;mask-composite:exclude;pointer-events:none;opacity:.55}
.game-card:hover{transform:translateY(-6px) scale(1.012);box-shadow:0 22px 55px #416bff2a}
.game-art{height:142px}.game-art svg{width:88px;height:88px;z-index:2;filter:drop-shadow(0 10px 24px #6c8fff55);animation:artFloat 4s ease-in-out infinite}.game-art .art-ring{position:absolute;width:118px;height:118px;border:1px solid #a9c5ff40;border-radius:50%;animation:orbit 12s linear infinite}.game-art .art-ring:before{content:"";position:absolute;width:7px;height:7px;background:#a9c5ff;border-radius:50%;top:12px;left:14px;box-shadow:0 0 14px #a9c5ff}
@keyframes artFloat{50%{transform:translateY(-7px) rotate(3deg)}}
.game-art i{font-size:105px;right:10px;bottom:-38px;color:#ffffff0b}
.copy-loader{position:relative;overflow:hidden}.copy-loader:after{content:"";position:absolute;inset:0;background:linear-gradient(110deg,transparent 25%,#ffffff30 50%,transparent 75%);transform:translateX(-120%);transition:transform .6s}.copy-loader:hover:after{transform:translateX(120%)}
.filter-chip{transition:.2s}.filter-chip:hover{border-color:#759aff;color:#fff;transform:translateY(-1px)}
.library-tag{display:inline-flex;align-items:center;gap:7px}
@media(prefers-reduced-motion:reduce){*,*:before,*:after{animation-duration:.01ms!important;animation-iteration-count:1!important;scroll-behavior:auto!important;transition-duration:.01ms!important}}
@media(max-width:720px){.hero:before{width:240px;height:240px;left:calc(50% - 120px)}.hero:after{width:320px;height:320px;left:calc(50% - 160px)}.game-art{height:126px}}

/* Premium glass library refresh */
.library-shell{position:relative;overflow:hidden;background:linear-gradient(145deg,#141b2dcb,#0b1020e8);border:1px solid #9db8ff25;box-shadow:0 28px 90px #0008,inset 0 1px #ffffff12;backdrop-filter:blur(24px);-webkit-backdrop-filter:blur(24px)}
.library-shell:before{content:"";position:absolute;inset:-1px;pointer-events:none;background:radial-gradient(500px 220px at 10% 0%,#6ca7ff18,transparent 70%),radial-gradient(500px 220px at 100% 100%,#a98bff16,transparent 70%)}
.library-top,.library-filters,.game-grid,.library-status,.game-adder{position:relative;z-index:1}
.game-card{background:linear-gradient(145deg,#1b2438e8,#101625e8);border:1px solid #a9c5ff20;box-shadow:0 12px 32px #0003;transition:transform .35s cubic-bezier(.2,.8,.2,1),border-color .35s,box-shadow .35s;overflow:hidden}
.game-card:hover{transform:translateY(-7px) scale(1.012);border-color:#8cb7ff88;box-shadow:0 22px 48px #0007,0 0 32px #6ca7ff16}
.game-art{height:178px;position:relative;overflow:hidden;background:radial-gradient(circle at 50% 40%,#4c83ff55,transparent 62%),linear-gradient(135deg,#18294a,#17142d)}
.game-art:after{content:"";position:absolute;inset:0;background:linear-gradient(180deg,transparent 40%,#101625 100%);pointer-events:none}
.game-art .roblox-cover{width:100%;height:100%;object-fit:cover;display:block;filter:saturate(1.08);transition:transform .7s cubic-bezier(.2,.8,.2,1)}
.game-card:hover .roblox-cover{transform:scale(1.07)}
.game-art .art-ring{animation:orbitGlow 8s linear infinite}
@keyframes orbitGlow{to{transform:rotate(360deg)}}
@keyframes floatCard{0%,100%{transform:translateY(0)}50%{transform:translateY(-5px)}}
.game-adder{display:grid;grid-template-columns:1fr auto;gap:10px;margin:22px 0 18px;padding:16px;border:1px solid #8daeff2b;border-radius:18px;background:linear-gradient(120deg,#6ca7ff0e,#a98bff0b);box-shadow:inset 0 1px #ffffff0b}
.game-adder input{min-width:0;width:100%;padding:14px 15px;border-radius:12px;border:1px solid #8daeff35;background:#080e1b;color:#f5f7ff;outline:none;font:inherit}
.game-adder input:focus{border-color:#82adff;box-shadow:0 0 0 4px #6ca7ff1c}
.game-adder button{border:0;border-radius:12px;padding:0 19px;background:linear-gradient(110deg,#568fff,#9275ff);color:white;font-weight:800;cursor:pointer;box-shadow:0 8px 22px #568fff38;transition:transform .2s,filter .2s}
.game-adder button:hover{transform:translateY(-2px);filter:brightness(1.12)}
.game-adder-note{grid-column:1/-1;color:var(--muted);font-size:12px}
.game-art .game-overlay{position:absolute;z-index:2;left:14px;bottom:13px;font-size:11px;letter-spacing:.1em;font-weight:900;color:#fff;text-shadow:0 2px 10px #000}
.game-card .game-info{position:relative}
.game-card .card-meta{display:flex;align-items:center;justify-content:space-between;gap:8px}
.game-card .game-info h3{letter-spacing:-.03em}
.game-card .game-info p{min-height:42px}
.game-card .small-btn{box-shadow:0 7px 22px #6ca7ff22}
.library-status{border-radius:12px;background:#ffffff06;border:1px solid #ffffff0d;padding:11px 14px}
.game-card.added-card .game-art{background:linear-gradient(135deg,#18294a,#17142d)}
@media(max-width:600px){.game-adder{grid-template-columns:1fr}.game-adder button{padding:13px}.game-art{height:150px}}
@media(prefers-reduced-motion:reduce){.game-card,.roblox-cover,.game-adder button{transition:none!important}.art-ring{animation:none!important}}

/* TEFECI HUB — polished discovery experience */
:root{--glass:rgba(17,25,43,.68);--edge:rgba(142,178,255,.2)}
html{scroll-behavior:smooth}body{background-image:radial-gradient(ellipse at 50% -18%,#19438b88,transparent 55%),radial-gradient(ellipse at 92% 38%,#522e9b38,transparent 38%),linear-gradient(180deg,#070b15,#090d18 60%,#070a12)}
.nav{position:sticky;top:0;z-index:20;background:#080d18bd;backdrop-filter:blur(20px);-webkit-backdrop-filter:blur(20px);border-bottom-color:#91b8ff20}
.mark{background:linear-gradient(135deg,#0b7cff,#16d5ff 55%,#5a70ff);box-shadow:0 0 0 1px #8ce8ff55,0 0 28px #168fff66}
.hero{padding-top:100px;padding-bottom:78px}.hero h1{text-shadow:0 12px 55px #3c72ff28}.hero .stats .stat{background:linear-gradient(145deg,#17233bcc,#0c1323c9);border-color:#9bbaff25;backdrop-filter:blur(18px)}
.library-shell{border-radius:28px}.game-adder{background:linear-gradient(120deg,#0c8fff14,#9d72ff12);border-color:#84b7ff35}.game-adder button{min-height:48px}.game-adder button:disabled{opacity:.55;cursor:wait;transform:none}.game-adder input::placeholder{color:#7f91b2}
.roblox-search-results:empty{display:none!important}.roblox-search-results{margin-top:5px}.roblox-search-results .game-card{animation:resultRise .45s both}.roblox-search-results .game-card:nth-child(2){animation-delay:.04s}.roblox-search-results .game-card:nth-child(3){animation-delay:.08s}.roblox-search-results .game-card:nth-child(4){animation-delay:.12s}
@keyframes resultRise{from{opacity:0;transform:translateY(14px) scale(.985)}to{opacity:1;transform:translateY(0) scale(1)}}
.roblox-creator{color:#a8c9ff!important;font-size:12px!important;margin-bottom:5px!important}.roblox-description{min-height:54px!important;display:-webkit-box;-webkit-line-clamp:3;-webkit-box-orient:vertical;overflow:hidden}.roblox-metrics{display:flex;gap:15px;flex-wrap:wrap;color:#94a8c8;font-size:11px;margin:0 0 14px}.roblox-metrics b{color:#7de0ff;font-size:13px}.copy-place{font-size:11px}.game-art .roblox-cover{background:#121d34}.game-card.added-card .game-art{height:170px}
.game-card .game-info{padding:18px}.game-card .game-actions .small-btn{min-height:40px}.library-search:focus{border-color:#75aaff;box-shadow:0 0 0 4px #5b91ff1c}
@media(max-width:720px){.hero{padding-top:70px}.hero h1{font-size:clamp(39px,12vw,60px)}.library-shell{padding:15px}.roblox-search-results{grid-template-columns:1fr!important}.game-card.added-card .game-art{height:190px}.game-adder{padding:12px}}
</style></head>
<body>
<header class="wrap nav"><a class="brand" href="#"><span class="mark"><svg viewBox="0 0 24 24" fill="none" stroke="white" stroke-width="2"><path d="M12 3 20 7v5c0 5-3.5 8-8 9-4.5-1-8-4-8-9V7l8-4Z"/><path d="m8.5 12 2.2 2.2 4.8-5"/></svg></span><span>TEFECI HUB</span></a><div class="navright"><a class="navlink" href="#features" data-i="features">Features</a><a class="navlink" href="#steps" data-i="how">How it works</a><a class="navlink" href="#faq" data-i="faq">FAQ</a><img id="countryFlag" width="24" height="17" alt="" style="border-radius:3px;object-fit:cover"><select class="lang" id="lang" aria-label="Language"></select></div></header>
<main>
<div class="wrap hero"><div class="pill"><span class="dot"></span><span data-i="badge">LOOTLABS VERIFIED FLOW</span></div><h1>Unlock the <span class="grad">TEFECI</span><br>experience.</h1><p data-i="subtitle">A clean, multilingual key system. Complete the LootLabs tasks and unlock 12 hours of access.</p><div class="actions"><a class="btn primary" href="https://github.com/ohenyaoficial-boop/Tefeci-Hub/blob/feature/lootlabs-windui-key-system/HUB/KeySystemUi.lua" target="_blank" rel="noopener" data-i="get">Get the script ↗</a><a class="btn secondary" href="#steps" data-i="learn">Learn how it works</a></div><div class="stats"><div class="stat"><strong>18</strong><span data-i="languages">Supported languages</span></div><div class="stat"><strong>12H</strong><span data-i="access">Access duration</span></div><div class="stat"><strong>Live</strong><span data-i="verify">Server-side verification</span></div></div><div class="notice" data-i="notice">Access is granted only after LootLabs confirms task completion through its postback.</div></div>

<section class="library" id="scripts"><div class="wrap"><div class="library-shell"><div class="library-top"><div><div class="library-tag">TEFECI SCRIPT LIBRARY</div><h2 style="margin:5px 0 0;font-size:27px">Game Scripts</h2><p style="margin:4px 0 0;color:var(--muted);font-size:13px">Choose a script and copy its Loadstring. Lua source is never shown here.</p></div><input class="library-search" id="scriptSearch" type="search" placeholder="Search games..." aria-label="Search games"></div><div class="game-adder"><input id="robloxPlaceId" autocomplete="off" placeholder="Search Roblox games — Adopt Me, Blox Fruits..." aria-label="Search Roblox games"><button id="addRobloxGame" type="button">⌕ Search Roblox</button><div class="game-adder-note" id="robloxLookupStatus">Search by game name. Roblox API returns real experience names, icons and Place IDs.</div><div id="robloxSearchResults" class="roblox-search-results" style="grid-column:1/-1;display:grid;grid-template-columns:repeat(auto-fit,minmax(210px,1fr));gap:12px"></div></div><div class="library-filters" role="group" aria-label="Game categories"><button class="filter-chip active" data-filter="all">All Games</button><button class="filter-chip" data-filter="simulation">Simulation</button><button class="filter-chip" data-filter="utility">Hub</button></div><div class="game-grid" id="gameGrid"><article class="game-card" data-search="adopt me adoptme roleplay" data-category="simulation"><div class="game-art"><div class="art-ring"></div><svg viewBox="0 0 96 96" fill="none" aria-hidden="true"><path d="M48 13c-15 0-27 12-27 27v25c0 8 6 14 14 14h26c8 0 14-6 14-14V40C75 25 63 13 48 13Z" stroke="#dce8ff" stroke-width="3"/><path d="M34 43c3-4 8-4 11 0m6 0c3-4 8-4 11 0M39 59c5 5 13 5 18 0" stroke="#8fd9ff" stroke-width="3" stroke-linecap="round"/><path d="M48 13V5m-6 8 6-8 6 8" stroke="#a88cff" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"/></svg><i>AM</i></div><div class="game-info"><div class="card-meta"><span class="library-tag">ROBLOX · SIMULATION</span><span class="live-dot">SCRIPT</span></div><h3>Adopt Me</h3><p>Get the loader with one tap. Only the Loadstring action is exposed.</p><div class="game-actions"><button class="small-btn primary copy-loader" data-loader="adoptme">Copy Loadstring</button></div></div></article><article class="game-card" data-search="tefeci hub key system universal loader" data-category="utility"><div class="game-art hub-art"><div class="art-ring"></div><svg viewBox="0 0 96 96" fill="none" aria-hidden="true"><path d="M48 9 78 22v22c0 20-12 34-30 43C30 78 18 64 18 44V22L48 9Z" stroke="#dce8ff" stroke-width="3"/><path d="m34 47 9 9 20-22" stroke="#70e0cf" stroke-width="4" stroke-linecap="round" stroke-linejoin="round"/><path d="M48 20v9" stroke="#a88cff" stroke-width="3" stroke-linecap="round"/></svg><i>TH</i></div><div class="game-info"><div class="card-meta"><span class="library-tag">UNIVERSAL · HUB</span><span class="live-dot">LOADER</span></div><h3>TEFECI HUB</h3><p>One-tap Hub loader. The key system appears before Hub access is granted.</p><div class="game-actions"><button class="small-btn primary copy-loader" data-loader="hub">Copy Loadstring</button></div></div></article></div><div class="library-status" id="libraryStatus" role="status" aria-live="polite">Choose a game and copy its loadstring.</div></div></div></section><section id="features"><div class="wrap"><div class="sectionhead"><h2 data-i="featuresTitle">Built for a smooth key flow</h2><p data-i="featuresSub">Simple for users, controlled by the backend.</p></div><div class="cards"><article class="card"><div class="ico"><svg viewBox="0 0 24 24"><path d="M12 3 20 7v5c0 5-3.5 8-8 9-4.5-1-8-4-8-9V7l8-4Z"/><path d="m8.5 12 2.2 2.2 4.8-5"/></svg></div><h3 data-i="f1t">18-language interface</h3><p data-i="f1d">Choose a language and the interface switches immediately. Your choice is saved.</p></article><article class="card"><div class="ico"><svg viewBox="0 0 24 24"><path d="M4 5h16v14H4z"/><path d="m8 10 3 2-3 2m5 0h3"/></svg></div><h3 data-i="f2t">LootLabs task link</h3><p data-i="f2d">Generate a unique task link without exposing the private API token in the client.</p></article><article class="card"><div class="ico"><svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/></svg></div><h3 data-i="f3t">12-hour access</h3><p data-i="f3d">The backend starts the access timer after a valid postback and checks expiry.</p></article></div></div></section>
<section id="steps"><div class="wrap"><div class="sectionhead"><h2 data-i="stepsTitle">How it works</h2><p data-i="stepsSub">Three steps to activate your session.</p></div><div class="steps"><article class="step"><div class="num">01 / KEY</div><h3 data-i="s1t">Open the key UI</h3><p data-i="s1d">Run the official TEFECI HUB loader and choose your language.</p></article><article class="step"><div class="num">02 / TASK</div><h3 data-i="s2t">Complete LootLabs</h3><p data-i="s2d">Press Get Key, open the copied link and complete the available tasks.</p></article><article class="step"><div class="num">03 / VERIFY</div><h3 data-i="s3t">Verify and launch</h3><p data-i="s3d">Return to the key UI and press Verify. The server confirms your 12-hour access.</p></article></div></div></section>
<section id="faq"><div class="wrap"><div class="sectionhead"><h2 data-i="faqTitle">Frequently asked questions</h2><p data-i="faqSub">A few things to know before starting.</p></div><div class="faq"><details><summary data-i="q1">How long does access last?</summary><p data-i="a1">Access lasts 12 hours from the time the backend accepts a valid LootLabs postback.</p></details><details><summary data-i="q2">Why is Verify still locked?</summary><p data-i="a2">Make sure all LootLabs tasks are complete. VPN or network changes can also cause IP validation to fail.</p></details><details><summary data-i="q3">Is my LootLabs API token inside the script?</summary><p data-i="a3">No. The private token belongs only in the backend environment variables.</p></details></div></div></section>
</main><footer class="wrap footer"><span>© <span id="year"></span> TEFECI HUB</span><span data-i="foot">Independent community project. Roblox is a trademark of Roblox Corporation.</span></footer>
<script>
(function(){
var langs=[
["tr","🇹🇷 Türkçe","tr"],["en","🇺🇸 English","us"],["de","🇩🇪 Deutsch","de"],["fr","🇫🇷 Français","fr"],["es","🇪🇸 Español","es"],["pt","🇧🇷 Português","br"],["ru","🇷🇺 Русский","ru"],["ar","🇸🇦 العربية","sa"],["zh","🇨🇳 中文","cn"],["ja","🇯🇵 日本語","jp"],["ko","🇰🇷 한국어","kr"],["it","🇮🇹 Italiano","it"],["pl","🇵🇱 Polski","pl"],["nl","🇳🇱 Nederlands","nl"],["id","🇮🇩 Bahasa Indonesia","id"],["hi","🇮🇳 हिन्दी","in"],["vi","🇻🇳 Tiếng Việt","vn"],["th","🇹🇭 ไทย","th"]];
var flagMap={};fetch("https://restcountries.com/v3.1/alpha?codes=tr,us,de,fr,es,br,ru,sa,cn,jp,kr,it,pl,nl,id,in,vn,th&fields=cca2,flags").then(function(r){return r.json()}).then(function(rows){rows.forEach(function(c){if(c.cca2&&c.flags)flagMap[c.cca2.toLowerCase()]=c.flags.png||c.flags.svg});apply(select.value||initial)}).catch(function(){});
var dict={
en:{features:"Features",how:"How it works",faq:"FAQ",badge:"LOOTLABS VERIFIED FLOW",subtitle:"A clean, multilingual key system. Complete the LootLabs tasks and unlock 12 hours of access.",get:"Get the script ↗",learn:"Learn how it works",languages:"Supported languages",access:"Access duration",verify:"Server-side verification",notice:"Access is granted only after LootLabs confirms task completion through its postback.",featuresTitle:"Built for a smooth key flow",featuresSub:"Simple for users, controlled by the backend.",f1t:"18-language interface",f1d:"Choose a language and the interface switches immediately. Your choice is saved.",f2t:"LootLabs task link",f2d:"Generate a unique task link without exposing the private API token in the client.",f3t:"12-hour access",f3d:"The backend starts the access timer after a valid postback and checks expiry.",stepsTitle:"How it works",stepsSub:"Three steps to activate your session.",s1t:"Open the key UI",s1d:"Run the official TEFECI HUB loader and choose your language.",s2t:"Complete LootLabs",s2d:"Press Get Key, open the copied link and complete the available tasks.",s3t:"Verify and launch",s3d:"Return to the key UI and press Verify. The server confirms your 12-hour access.",faqTitle:"Frequently asked questions",faqSub:"A few things to know before starting.",q1:"How long does access last?",a1:"Access lasts 12 hours from the time the backend accepts a valid LootLabs postback.",q2:"Why is Verify still locked?",a2:"Make sure all LootLabs tasks are complete. VPN or network changes can also cause IP validation to fail.",q3:"Is my LootLabs API token inside the script?",a3:"No. The private token belongs only in the backend environment variables.",foot:"Independent community project. Roblox is a trademark of Roblox Corporation."},
tr:{features:"Özellikler",how:"Nasıl çalışır",faq:"SSS",badge:"LOOTLABS DOĞRULAMALI SİSTEM",subtitle:"Sade ve çok dilli anahtar sistemi. LootLabs görevlerini tamamla, 12 saat erişim kazan.",get:"Scripti al ↗",learn:"Nasıl çalıştığını gör",languages:"Desteklenen dil",access:"Erişim süresi",verify:"Sunucu taraflı doğrulama",notice:"Erişim, LootLabs görev tamamlamasını postback ile onayladıktan sonra verilir.",featuresTitle:"Sorunsuz anahtar deneyimi",featuresSub:"Kullanımı kolay, kontrolü sunucuda.",f1t:"18 dil desteği",f1d:"Dil seçildiği anda arayüz değişir ve tercihin kaydedilir.",f2t:"LootLabs görev bağlantısı",f2d:"Gizli API anahtarını istemciye koymadan benzersiz görev bağlantısı oluştur.",f3t:"12 saat erişim",f3d:"Sunucu geçerli postback sonrasında süreyi başlatır ve bitişi kontrol eder.",stepsTitle:"Nasıl çalışır?",stepsSub:"Oturumunu etkinleştirmek için üç adım.",s1t:"Key UI'ı aç",s1d:"Resmi TEFECİ HUB yükleyicisini çalıştır ve dilini seç.",s2t:"LootLabs görevlerini bitir",s2d:"Key Al'a bas, kopyalanan bağlantıyı aç ve görevleri tamamla.",s3t:"Doğrula ve başlat",s3d:"Key ekranına dönüp Doğrula'ya bas. Sunucu 12 saat erişimini onaylar.",faqTitle:"Sık sorulan sorular",faqSub:"Başlamadan önce bilmen gerekenler.",q1:"Erişim ne kadar sürer?",a1:"Sunucu geçerli LootLabs postback'ini kabul ettikten sonra erişim 12 saat sürer.",q2:"Doğrula neden hâlâ açılmadı?",a2:"Tüm LootLabs görevlerinin tamamlandığından emin ol. VPN veya ağ değişimi IP kontrolünü bozabilir.",q3:"LootLabs API anahtarım scriptte mi?",a3:"Hayır. Gizli anahtar yalnızca backend ortam değişkenlerinde tutulur.",foot:"Bağımsız topluluk projesi. Roblox, Roblox Corporation'ın ticari markasıdır."},
de:{features:"Funktionen",how:"So funktioniert es",faq:"FAQ",badge:"LOOTLABS-VERIFIZIERTER ABLAUF",subtitle:"Ein mehrsprachiges Schlüsselsystem. Schließe LootLabs-Aufgaben ab und erhalte 24 Stunden Zugriff.",get:"Script holen ↗",learn:"Ablauf ansehen",languages:"Unterstützte Sprachen",access:"Zugriffsdauer",verify:"Serverseitige Prüfung",notice:"Zugriff wird erst nach bestätigtem LootLabs-Postback gewährt.",featuresTitle:"Ein reibungsloser Schlüsselablauf",featuresSub:"Einfach für Nutzer, vom Backend kontrolliert.",f1t:"18 Sprachen",f1d:"Die Oberfläche wechselt sofort und deine Auswahl wird gespeichert.",f2t:"LootLabs-Aufgabenlink",f2d:"Erstelle einen eindeutigen Link, ohne das private API-Token offenzulegen.",f3t:"24 Stunden Zugriff",f3d:"Das Backend startet den Timer nach einem gültigen Postback.",stepsTitle:"So funktioniert es",stepsSub:"Drei Schritte zur Aktivierung.",s1t:"Key-UI öffnen",s1d:"Starte den TEFECI-HUB-Loader und wähle deine Sprache.",s2t:"LootLabs abschließen",s2d:"Klicke auf Key holen und erledige die Aufgaben.",s3t:"Prüfen und starten",s3d:"Kehre zurück und klicke auf Prüfen.",faqTitle:"Häufige Fragen",faqSub:"Wichtige Hinweise.",q1:"Wie lange gilt der Zugriff?",a1:"24 Stunden ab akzeptiertem LootLabs-Postback.",q2:"Warum bleibt die Prüfung gesperrt?",a2:"Schließe alle Aufgaben ab. VPN- oder IP-Wechsel können die Prüfung verhindern.",q3:"Ist mein API-Token im Script?",a3:"Nein, es bleibt ausschließlich im Backend.",foot:"Unabhängiges Community-Projekt. Roblox ist eine Marke der Roblox Corporation."}
};

dict.fr={features:"Fonctionnalités",how:"Comment ça marche",faq:"FAQ",badge:"FLUX VÉRIFIÉ LOOTLABS",subtitle:"Un système de clé multilingue. Terminez les tâches LootLabs pour débloquer 24 heures d’accès.",get:"Obtenir le script ↗",learn:"Voir le fonctionnement",languages:"Langues prises en charge",access:"Durée d’accès",verify:"Vérification côté serveur",notice:"L’accès est accordé après confirmation des tâches par LootLabs.",featuresTitle:"Un parcours de clé fluide",featuresSub:"Simple pour les utilisateurs, contrôlé par le serveur.",f1t:"Interface en 18 langues",f1d:"Choisissez une langue : l’interface change immédiatement et votre choix est mémorisé.",f2t:"Lien de tâche LootLabs",f2d:"Créez un lien unique sans exposer le jeton API privé.",f3t:"Accès de 24 heures",f3d:"Le serveur démarre le compte à rebours après un postback valide.",stepsTitle:"Comment ça marche",stepsSub:"Trois étapes pour activer votre session.",s1t:"Ouvrir l’interface",s1d:"Lancez le chargeur TEFECI HUB et choisissez votre langue.",s2t:"Terminer LootLabs",s2d:"Appuyez sur Obtenir la clé et terminez les tâches.",s3t:"Vérifier et lancer",s3d:"Revenez et appuyez sur Vérifier.",faqTitle:"Questions fréquentes",faqSub:"À savoir avant de commencer.",q1:"Combien de temps dure l’accès ?",a1:"24 heures après validation du postback LootLabs.",q2:"Pourquoi la vérification échoue-t-elle ?",a2:"Terminez toutes les tâches. Un changement de VPN ou d’adresse IP peut bloquer la vérification.",q3:"Mon jeton API est-il dans le script ?",a3:"Non, il reste uniquement dans les variables du serveur.",foot:"Projet communautaire indépendant. Roblox est une marque de Roblox Corporation."};
dict.es={features:"Funciones",how:"Cómo funciona",faq:"Preguntas",badge:"FLUJO VERIFICADO POR LOOTLABS",subtitle:"Sistema de claves multilingüe. Completa las tareas de LootLabs y desbloquea 24 horas de acceso.",get:"Obtener script ↗",learn:"Ver cómo funciona",languages:"Idiomas disponibles",access:"Duración del acceso",verify:"Verificación del servidor",notice:"El acceso se concede después de que LootLabs confirme las tareas.",featuresTitle:"Un sistema de claves sencillo",featuresSub:"Fácil para usuarios y controlado por el servidor.",f1t:"Interfaz en 18 idiomas",f1d:"Elige un idioma y la interfaz cambia al instante. Tu elección se guarda.",f2t:"Enlace de tareas LootLabs",f2d:"Genera un enlace único sin exponer el token API privado.",f3t:"Acceso de 24 horas",f3d:"El servidor inicia el tiempo tras recibir un postback válido.",stepsTitle:"Cómo funciona",stepsSub:"Tres pasos para activar tu sesión.",s1t:"Abre la interfaz",s1d:"Ejecuta el cargador oficial y elige tu idioma.",s2t:"Completa LootLabs",s2d:"Pulsa Obtener clave y completa las tareas.",s3t:"Verifica y entra",s3d:"Vuelve y pulsa Verificar.",faqTitle:"Preguntas frecuentes",faqSub:"Información antes de empezar.",q1:"¿Cuánto dura el acceso?",a1:"24 horas desde que el servidor acepta el postback.",q2:"¿Por qué no se verifica?",a2:"Completa todas las tareas. Cambiar VPN o IP puede causar un fallo.",q3:"¿El token API está en el script?",a3:"No. Solo se guarda en el backend.",foot:"Proyecto comunitario independiente. Roblox es una marca de Roblox Corporation."};
dict.pt={features:"Recursos",how:"Como funciona",faq:"Dúvidas",badge:"FLUXO VERIFICADO PELO LOOTLABS",subtitle:"Sistema de chaves multilíngue. Conclua as tarefas LootLabs e desbloqueie 24 horas de acesso.",get:"Obter script ↗",learn:"Como funciona",languages:"Idiomas disponíveis",access:"Duração do acesso",verify:"Verificação no servidor",notice:"O acesso é liberado somente após a confirmação das tarefas pelo LootLabs.",featuresTitle:"Sistema de chave simples",featuresSub:"Fácil para usuários e controlado pelo servidor.",f1t:"Interface em 18 idiomas",f1d:"Escolha um idioma e a interface muda imediatamente. A escolha fica salva.",f2t:"Link de tarefa LootLabs",f2d:"Gere um link exclusivo sem expor o token privado da API.",f3t:"Acesso por 24 horas",f3d:"O servidor inicia o tempo após um postback válido.",stepsTitle:"Como funciona",stepsSub:"Três etapas para ativar sua sessão.",s1t:"Abra a interface",s1d:"Execute o loader TEFECI HUB e escolha seu idioma.",s2t:"Conclua LootLabs",s2d:"Clique em Obter chave e conclua as tarefas.",s3t:"Verifique e inicie",s3d:"Volte e clique em Verificar.",faqTitle:"Perguntas frequentes",faqSub:"Saiba antes de começar.",q1:"Quanto tempo dura o acesso?",a1:"24 horas após o servidor aceitar o postback.",q2:"Por que a verificação falha?",a2:"Conclua todas as tarefas. Mudanças de VPN ou IP podem impedir a validação.",q3:"O token da API está no script?",a3:"Não. Ele fica apenas no backend.",foot:"Projeto comunitário independente. Roblox é marca da Roblox Corporation."};
dict.ru={features:"Возможности",how:"Как это работает",faq:"Вопросы",badge:"ПРОВЕРКА LOOTLABS",subtitle:"Многоязычная система ключей. Выполните задания LootLabs и получите доступ на 24 часа.",get:"Получить скрипт ↗",learn:"Как это работает",languages:"Поддерживаемые языки",access:"Длительность доступа",verify:"Проверка на сервере",notice:"Доступ выдаётся только после подтверждения заданий LootLabs.",featuresTitle:"Удобная система ключей",featuresSub:"Просто для пользователей, контроль на сервере.",f1t:"18 языков интерфейса",f1d:"Выберите язык — интерфейс переключится сразу. Выбор сохраняется.",f2t:"Ссылка LootLabs",f2d:"Создавайте уникальные ссылки, не раскрывая секретный API-токен.",f3t:"Доступ на 24 часа",f3d:"Сервер запускает таймер после подтверждённого postback.",stepsTitle:"Как это работает",stepsSub:"Три шага для активации.",s1t:"Откройте интерфейс",s1d:"Запустите загрузчик TEFECI HUB и выберите язык.",s2t:"Выполните задания",s2d:"Нажмите «Получить ключ» и завершите задания.",s3t:"Проверьте доступ",s3d:"Вернитесь и нажмите «Проверить».",faqTitle:"Частые вопросы",faqSub:"Перед началом.",q1:"Как долго действует доступ?",a1:"24 часа после принятия сервером postback.",q2:"Почему проверка не проходит?",a2:"Завершите все задания. Смена VPN или IP может помешать проверке.",q3:"API-токен находится в скрипте?",a3:"Нет, он хранится только на сервере.",foot:"Независимый проект сообщества. Roblox — товарный знак Roblox Corporation."};
dict.ar={features:"المميزات",how:"طريقة العمل",faq:"الأسئلة",badge:"تحقق LOOTLABS",subtitle:"نظام مفاتيح متعدد اللغات. أكمل مهام LootLabs واحصل على وصول لمدة 24 ساعة.",get:"احصل على السكربت ↗",learn:"طريقة العمل",languages:"اللغات المدعومة",access:"مدة الوصول",verify:"تحقق من الخادم",notice:"يتم منح الوصول بعد تأكيد LootLabs إكمال المهام.",featuresTitle:"نظام مفاتيح سهل",featuresSub:"سهل للمستخدمين وتتحكم به الخوادم.",f1t:"واجهة بـ 18 لغة",f1d:"اختر اللغة وتتغير الواجهة فوراً ويتم حفظ اختيارك.",f2t:"رابط مهام LootLabs",f2d:"أنشئ رابطاً فريداً دون كشف رمز API الخاص.",f3t:"وصول 24 ساعة",f3d:"يبدأ الخادم المؤقت بعد استلام postback صالح.",stepsTitle:"طريقة العمل",stepsSub:"ثلاث خطوات لتفعيل الجلسة.",s1t:"افتح الواجهة",s1d:"شغّل TEFECI HUB واختر لغتك.",s2t:"أكمل المهام",s2d:"اضغط الحصول على المفتاح وأكمل المهام.",s3t:"تحقق وابدأ",s3d:"ارجع واضغط تحقق.",faqTitle:"الأسئلة الشائعة",faqSub:"معلومات قبل البدء.",q1:"كم يستمر الوصول؟",a1:"24 ساعة بعد قبول الخادم لإشعار LootLabs.",q2:"لماذا لا ينجح التحقق؟",a2:"أكمل جميع المهام. قد يؤدي تغيير VPN أو IP إلى فشل التحقق.",q3:"هل رمز API داخل السكربت؟",a3:"لا، يبقى في الخادم فقط.",foot:"مشروع مجتمعي مستقل. Roblox علامة تجارية لشركة Roblox Corporation."};
dict.zh={features:"功能",how:"使用方法",faq:"常见问题",badge:"LOOTLABS 已验证流程",subtitle:"多语言密钥系统。完成 LootLabs 任务即可解锁 24 小时访问权限。",get:"获取脚本 ↗",learn:"查看使用方法",languages:"支持语言",access:"访问时长",verify:"服务器验证",notice:"LootLabs 确认任务完成后才会授予访问权限。",featuresTitle:"流畅的密钥体验",featuresSub:"用户操作简单，权限由服务器控制。",f1t:"18 种界面语言",f1d:"选择语言后界面立即切换，并保存你的选择。",f2t:"LootLabs 任务链接",f2d:"生成唯一任务链接，不会泄露私有 API 密钥。",f3t:"24 小时访问",f3d:"服务器收到有效回调后开始计时。",stepsTitle:"使用方法",stepsSub:"三个步骤即可激活会话。",s1t:"打开密钥界面",s1d:"运行 TEFECI HUB 加载器并选择语言。",s2t:"完成 LootLabs",s2d:"点击获取密钥并完成任务。",s3t:"验证并启动",s3d:"返回界面并点击验证。",faqTitle:"常见问题",faqSub:"开始前请了解。",q1:"访问权限持续多久？",a1:"服务器接受有效回调后持续 24 小时。",q2:"为什么验证失败？",a2:"请完成所有任务。VPN 或 IP 变化可能导致验证失败。",q3:"API 密钥在脚本里吗？",a3:"不在，只保存在服务器端。",foot:"独立社区项目。Roblox 是 Roblox Corporation 的商标。"};
dict.ja={features:"機能",how:"使い方",faq:"FAQ",badge:"LOOTLABS 認証フロー",subtitle:"多言語キーシステム。LootLabs のタスクを完了して24時間アクセスを解除しましょう。",get:"スクリプトを入手 ↗",learn:"使い方を見る",languages:"対応言語",access:"アクセス期間",verify:"サーバー検証",notice:"LootLabs がタスク完了を確認した後にアクセスが付与されます。",featuresTitle:"スムーズなキーシステム",featuresSub:"簡単な操作とサーバー側の管理。",f1t:"18言語対応",f1d:"言語を選ぶとすぐに切り替わり、選択内容が保存されます。",f2t:"LootLabs タスクリンク",f2d:"秘密のAPIトークンを公開せずに固有リンクを作成します。",f3t:"24時間アクセス",f3d:"有効な postback を受信するとサーバーがタイマーを開始します。",stepsTitle:"使い方",stepsSub:"3つの手順でセッションを有効化。",s1t:"キー画面を開く",s1d:"TEFECI HUB ローダーを実行して言語を選択。",s2t:"タスクを完了",s2d:"キー取得を押してタスクを完了。",s3t:"確認して起動",s3d:"戻って確認を押します。",faqTitle:"よくある質問",faqSub:"開始前にご確認ください。",q1:"アクセス期間は？",a1:"サーバーが postback を受け付けてから24時間です。",q2:"なぜ確認できない？",a2:"すべてのタスクを完了してください。VPNやIP変更で失敗する場合があります。",q3:"APIトークンはスクリプト内にありますか？",a3:"いいえ。サーバー環境変数にのみ保存されます。",foot:"独立したコミュニティプロジェクト。Roblox は Roblox Corporation の商標です。"};
dict.ko={features:"기능",how:"이용 방법",faq:"자주 묻는 질문",badge:"LOOTLABS 인증 흐름",subtitle:"다국어 키 시스템입니다. LootLabs 작업을 완료하고 24시간 이용 권한을 받으세요.",get:"스크립트 받기 ↗",learn:"이용 방법 보기",languages:"지원 언어",access:"이용 시간",verify:"서버 검증",notice:"LootLabs가 작업 완료를 확인한 후 접근 권한이 부여됩니다.",featuresTitle:"간편한 키 시스템",featuresSub:"사용은 간단하게, 권한은 서버에서 관리합니다.",f1t:"18개 언어 지원",f1d:"언어를 선택하면 즉시 변경되고 선택이 저장됩니다.",f2t:"LootLabs 작업 링크",f2d:"비공개 API 토큰을 노출하지 않고 고유 링크를 생성합니다.",f3t:"24시간 이용",f3d:"유효한 postback을 받으면 서버가 시간을 시작합니다.",stepsTitle:"이용 방법",stepsSub:"세 단계로 세션을 활성화하세요.",s1t:"키 UI 열기",s1d:"TEFECI HUB 로더를 실행하고 언어를 선택하세요.",s2t:"LootLabs 완료",s2d:"키 받기를 누르고 작업을 완료하세요.",s3t:"검증 및 실행",s3d:"돌아와서 검증을 누르세요.",faqTitle:"자주 묻는 질문",faqSub:"시작하기 전에 확인하세요.",q1t:"이용 시간은 얼마인가요?",q1:"이용 시간은 얼마인가요?",a1:"서버가 유효한 postback을 승인한 후 24시간입니다.",q2:"검증이 실패하는 이유는?",a2:"모든 작업을 완료하세요. VPN 또는 IP 변경으로 검증이 실패할 수 있습니다.",q3:"API 토큰이 스크립트에 있나요?",a3:"아니요. 서버 환경 변수에만 보관됩니다.",foot:"독립 커뮤니티 프로젝트입니다. Roblox는 Roblox Corporation의 상표입니다."};
dict.it={features:"Funzioni",how:"Come funziona",faq:"FAQ",badge:"FLUSSO VERIFICATO LOOTLABS",subtitle:"Sistema di chiavi multilingue. Completa le attività LootLabs e sblocca 24 ore di accesso.",get:"Ottieni lo script ↗",learn:"Scopri come funziona",languages:"Lingue supportate",access:"Durata accesso",verify:"Verifica server",notice:"L'accesso viene concesso solo dopo la conferma delle attività da LootLabs.",featuresTitle:"Un sistema di chiavi semplice",featuresSub:"Facile da usare e controllato dal server.",f1t:"Interfaccia in 18 lingue",f1d:"Scegli una lingua: l'interfaccia cambia subito e la scelta viene salvata.",f2t:"Link attività LootLabs",f2d:"Crea un link univoco senza esporre il token API privato.",f3t:"Accesso 24 ore",f3d:"Il server avvia il timer dopo un postback valido.",stepsTitle:"Come funziona",stepsSub:"Tre passaggi per attivare la sessione.",s1t:"Apri la key UI",s1d:"Avvia il loader TEFECI HUB e scegli la lingua.",s2t:"Completa LootLabs",s2d:"Premi Ottieni chiave e completa le attività.",s3t:"Verifica e avvia",s3d:"Torna e premi Verifica.",faqTitle:"Domande frequenti",faqSub:"Informazioni prima di iniziare.",q1:"Quanto dura l'accesso?",a1:"24 ore da quando il server accetta il postback.",q2:"Perché la verifica non funziona?",a2:"Completa tutte le attività. Cambi VPN o IP possono causare errori.",q3:"Il token API è nello script?",a3:"No, è solo nel backend.",foot:"Progetto comunitario indipendente. Roblox è un marchio di Roblox Corporation."};
dict.pl={features:"Funkcje",how:"Jak to działa",faq:"FAQ",badge:"ZWERYFIKOWANY PRZEPŁYW LOOTLABS",subtitle:"Wielojęzyczny system kluczy. Ukończ zadania LootLabs i odblokuj dostęp na 24 godziny.",get:"Pobierz skrypt ↗",learn:"Zobacz jak działa",languages:"Obsługiwane języki",access:"Czas dostępu",verify:"Weryfikacja serwerowa",notice:"Dostęp jest przyznawany po potwierdzeniu zadań przez LootLabs.",featuresTitle:"Prosty system kluczy",featuresSub:"Łatwy dla użytkowników, kontrolowany przez serwer.",f1t:"Interfejs w 18 językach",f1d:"Wybierz język, a interfejs zmieni się natychmiast. Wybór zostanie zapisany.",f2t:"Link do zadań LootLabs",f2d:"Twórz unikalne linki bez ujawniania prywatnego tokenu API.",f3t:"Dostęp na 24 godziny",f3d:"Serwer uruchamia licznik po poprawnym postbacku.",stepsTitle:"Jak to działa",stepsSub:"Trzy kroki do aktywacji sesji.",s1t:"Otwórz interfejs",s1d:"Uruchom loader TEFECI HUB i wybierz język.",s2t:"Ukończ LootLabs",s2d:"Kliknij Pobierz klucz i wykonaj zadania.",s3t:"Zweryfikuj i uruchom",s3d:"Wróć i kliknij Weryfikuj.",faqTitle:"Często zadawane pytania",faqSub:"Ważne informacje przed startem.",q1:"Jak długo działa dostęp?",a1:"24 godziny od zaakceptowania postbacku przez serwer.",q2:"Dlaczego weryfikacja nie działa?",a2:"Ukończ wszystkie zadania. Zmiana VPN lub IP może przerwać weryfikację.",q3:"Czy token API jest w skrypcie?",a3:"Nie, znajduje się wyłącznie w backendzie.",foot:"Niezależny projekt społeczności. Roblox jest znakiem towarowym Roblox Corporation."};
dict.nl={features:"Functies",how:"Hoe het werkt",faq:"Veelgestelde vragen",badge:"LOOTLABS-GEVERIFIEERDE FLOW",subtitle:"Een meertalig sleutelsysteem. Voltooi LootLabs-taken en ontgrendel 24 uur toegang.",get:"Script ophalen ↗",learn:"Bekijk hoe het werkt",languages:"Ondersteunde talen",access:"Toegangsduur",verify:"Serververificatie",notice:"Toegang wordt pas verleend nadat LootLabs de taken heeft bevestigd.",featuresTitle:"Een soepel sleutelsysteem",featuresSub:"Eenvoudig voor gebruikers, beheerd door de server.",f1t:"Interface in 18 talen",f1d:"Kies een taal en de interface schakelt direct. Je keuze wordt opgeslagen.",f2t:"LootLabs-taaklink",f2d:"Maak een unieke link zonder de geheime API-token te tonen.",f3t:"24 uur toegang",f3d:"De server start de timer na een geldige postback.",stepsTitle:"Hoe het werkt",stepsSub:"Drie stappen om je sessie te activeren.",s1t:"Open de key-interface",s1d:"Start de TEFECI HUB-loader en kies je taal.",s2t:"Voltooi LootLabs",s2d:"Druk op Key ophalen en voltooi de taken.",s3t:"Verifieer en start",s3d:"Ga terug en druk op Verifiëren.",faqTitle:"Veelgestelde vragen",faqSub:"Wat je moet weten voordat je begint.",q1:"Hoe lang blijft toegang geldig?",a1:"24 uur nadat de server de postback accepteert.",q2:"Waarom werkt verificatie niet?",a2:"Voltooi alle taken. Een VPN- of IP-wijziging kan verificatie blokkeren.",q3:"Staat de API-token in het script?",a3:"Nee, deze staat alleen in de backend.",foot:"Onafhankelijk communityproject. Roblox is een handelsmerk van Roblox Corporation."};
dict.id={features:"Fitur",how:"Cara kerja",faq:"FAQ",badge:"ALUR TERVERIFIKASI LOOTLABS",subtitle:"Sistem kunci multibahasa. Selesaikan tugas LootLabs dan buka akses selama 24 jam.",get:"Ambil script ↗",learn:"Lihat cara kerja",languages:"Bahasa yang didukung",access:"Durasi akses",verify:"Verifikasi server",notice:"Akses diberikan setelah LootLabs mengonfirmasi penyelesaian tugas.",featuresTitle:"Sistem kunci yang mudah",featuresSub:"Mudah bagi pengguna dan dikontrol server.",f1t:"Antarmuka 18 bahasa",f1d:"Pilih bahasa dan antarmuka langsung berubah. Pilihanmu disimpan.",f2t:"Tautan tugas LootLabs",f2d:"Buat tautan unik tanpa membocorkan token API pribadi.",f3t:"Akses 24 jam",f3d:"Server memulai penghitung waktu setelah postback valid.",stepsTitle:"Cara kerja",stepsSub:"Tiga langkah untuk mengaktifkan sesi.",s1t:"Buka UI kunci",s1d:"Jalankan loader TEFECI HUB dan pilih bahasa.",s2t:"Selesaikan LootLabs",s2d:"Tekan Ambil Kunci dan selesaikan tugas.",s3t:"Verifikasi dan mulai",s3d:"Kembali dan tekan Verifikasi.",faqTitle:"Pertanyaan umum",faqSub:"Hal yang perlu diketahui sebelum mulai.",q1:"Berapa lama akses berlaku?",a1:"24 jam setelah server menerima postback valid.",q2:"Mengapa verifikasi gagal?",a2:"Selesaikan semua tugas. Perubahan VPN atau IP dapat menggagalkan verifikasi.",q3:"Apakah token API ada di script?",a3:"Tidak, token hanya disimpan di backend.",foot:"Proyek komunitas independen. Roblox adalah merek dagang Roblox Corporation."};
dict.hi={features:"विशेषताएँ",how:"यह कैसे काम करता है",faq:"सामान्य प्रश्न",badge:"LOOTLABS सत्यापित प्रक्रिया",subtitle:"बहुभाषी की सिस्टम। LootLabs कार्य पूरे करें और 24 घंटे की पहुँच पाएँ।",get:"स्क्रिप्ट प्राप्त करें ↗",learn:"कार्यप्रणाली देखें",languages:"समर्थित भाषाएँ",access:"पहुँच अवधि",verify:"सर्वर सत्यापन",notice:"LootLabs द्वारा कार्य पूरा होने की पुष्टि के बाद ही पहुँच दी जाती है।",featuresTitle:"आसान की सिस्टम",featuresSub:"उपयोगकर्ताओं के लिए सरल, सर्वर द्वारा नियंत्रित।",f1t:"18 भाषाओं का इंटरफ़ेस",f1d:"भाषा चुनते ही इंटरफ़ेस बदलता है और आपकी पसंद सहेजी जाती है।",f2t:"LootLabs कार्य लिंक",f2d:"निजी API टोकन दिखाए बिना एक अलग लिंक बनाएँ।",f3t:"24 घंटे की पहुँच",f3d:"सही postback मिलने पर सर्वर समय शुरू करता है।",stepsTitle:"यह कैसे काम करता है",stepsSub:"सत्र सक्रिय करने के तीन चरण।",s1t:"की UI खोलें",s1d:"TEFECI HUB लोडर चलाएँ और भाषा चुनें।",s2t:"LootLabs पूरा करें",s2d:"Get Key दबाएँ और कार्य पूरे करें।",s3t:"सत्यापित करें",s3d:"वापस आकर Verify दबाएँ।",faqTitle:"अक्सर पूछे जाने वाले प्रश्न",faqSub:"शुरू करने से पहले जानें।",q1:"पहुँच कितने समय तक रहती है?",a1:"सर्वर द्वारा postback स्वीकार करने के बाद 24 घंटे।",q2:"सत्यापन क्यों विफल है?",a2:"सभी कार्य पूरे करें। VPN या IP बदलने से जाँच विफल हो सकती है।",q3:"क्या API टोकन स्क्रिप्ट में है?",a3:"नहीं, यह केवल बैकएंड में रहता है।",foot:"स्वतंत्र समुदाय परियोजना। Roblox, Roblox Corporation का ट्रेडमार्क है।"};
dict.vi={features:"Tính năng",how:"Cách hoạt động",faq:"Câu hỏi",badge:"QUY TRÌNH LOOTLABS ĐÃ XÁC MINH",subtitle:"Hệ thống khóa đa ngôn ngữ. Hoàn thành nhiệm vụ LootLabs để mở quyền truy cập 24 giờ.",get:"Lấy script ↗",learn:"Xem cách hoạt động",languages:"Ngôn ngữ hỗ trợ",access:"Thời hạn truy cập",verify:"Xác minh máy chủ",notice:"Quyền truy cập chỉ được cấp sau khi LootLabs xác nhận hoàn thành nhiệm vụ.",featuresTitle:"Hệ thống khóa mượt mà",featuresSub:"Dễ dùng, được máy chủ kiểm soát.",f1t:"Giao diện 18 ngôn ngữ",f1d:"Chọn ngôn ngữ và giao diện đổi ngay. Lựa chọn được lưu lại.",f2t:"Liên kết nhiệm vụ LootLabs",f2d:"Tạo liên kết riêng mà không tiết lộ API token bí mật.",f3t:"Truy cập 24 giờ",f3d:"Máy chủ bắt đầu tính giờ sau postback hợp lệ.",stepsTitle:"Cách hoạt động",stepsSub:"Ba bước để kích hoạt phiên.",s1t:"Mở giao diện khóa",s1d:"Chạy loader TEFECI HUB và chọn ngôn ngữ.",s2t:"Hoàn thành LootLabs",s2d:"Nhấn Lấy khóa và hoàn thành nhiệm vụ.",s3t:"Xác minh và chạy",s3d:"Quay lại và nhấn Xác minh.",faqTitle:"Câu hỏi thường gặp",faqSub:"Thông tin cần biết trước khi bắt đầu.",q1:"Quyền truy cập kéo dài bao lâu?",a1:"24 giờ kể từ khi máy chủ chấp nhận postback.",q2:"Tại sao xác minh thất bại?",a2:"Hoàn thành tất cả nhiệm vụ. Đổi VPN hoặc IP có thể gây lỗi.",q3:"API token có nằm trong script không?",a3:"Không, chỉ được lưu trong backend.",foot:"Dự án cộng đồng độc lập. Roblox là nhãn hiệu của Roblox Corporation."};
dict.th={features:"คุณสมบัติ",how:"วิธีใช้งาน",faq:"คำถามที่พบบ่อย",badge:"ยืนยันผ่าน LOOTLABS",subtitle:"ระบบคีย์หลายภาษา ทำภารกิจ LootLabs ให้เสร็จเพื่อปลดล็อกการใช้งาน 24 ชั่วโมง",get:"รับสคริปต์ ↗",learn:"ดูวิธีใช้งาน",languages:"ภาษาที่รองรับ",access:"ระยะเวลาการใช้งาน",verify:"ตรวจสอบผ่านเซิร์ฟเวอร์",notice:"ระบบจะให้สิทธิ์หลัง LootLabs ยืนยันว่าทำภารกิจเสร็จแล้วเท่านั้น",featuresTitle:"ระบบคีย์ที่ใช้งานง่าย",featuresSub:"ใช้งานง่ายและควบคุมโดยเซิร์ฟเวอร์",f1t:"อินเทอร์เฟซ 18 ภาษา",f1d:"เลือกภาษาแล้วหน้าจอจะเปลี่ยนทันทีและบันทึกการเลือกไว้",f2t:"ลิงก์ภารกิจ LootLabs",f2d:"สร้างลิงก์เฉพาะโดยไม่เปิดเผย API token ส่วนตัว",f3t:"ใช้งาน 24 ชั่วโมง",f3d:"เซิร์ฟเวอร์เริ่มจับเวลาหลังได้รับ postback ที่ถูกต้อง",stepsTitle:"วิธีใช้งาน",stepsSub:"สามขั้นตอนเพื่อเปิดใช้งานเซสชัน",s1t:"เปิดหน้า Key UI",s1d:"เรียกใช้ตัวโหลด TEFECI HUB และเลือกภาษา",s2t:"ทำภารกิจ LootLabs",s2d:"กดรับคีย์และทำภารกิจให้เสร็จ",s3t:"ตรวจสอบและเริ่ม",s3d:"กลับไปกดตรวจสอบ",faqTitle:"คำถามที่พบบ่อย",faqSub:"ข้อมูลก่อนเริ่มใช้งาน",q1:"สิทธิ์ใช้งานนานเท่าไร?",a1:"24 ชั่วโมงหลังเซิร์ฟเวอร์ยอมรับ postback",q2:"ทำไมตรวจสอบไม่ผ่าน?",a2:"ทำภารกิจทั้งหมดให้เสร็จ การเปลี่ยน VPN หรือ IP อาจทำให้ตรวจสอบไม่ผ่าน",q3:"API token อยู่ในสคริปต์หรือไม่?",a3:"ไม่ อยู่ใน backend เท่านั้น",foot:"โครงการชุมชนอิสระ Roblox เป็นเครื่องหมายการค้าของ Roblox Corporation"};

var select=document.getElementById("lang");
langs.forEach(function(l){var o=document.createElement("option");o.value=l[0];o.textContent=l[1];select.appendChild(o)});
var saved=localStorage.getItem("tefeci-lang");var browser=(navigator.language||"en").slice(0,2).toLowerCase();var initial=langs.some(function(l){return l[0]===saved})?saved:(langs.some(function(l){return l[0]===browser})?browser:"en");
function apply(code){var data=dict[code]||dict.en;document.documentElement.lang=code;document.documentElement.dir=code==="ar"?"rtl":"ltr";document.querySelectorAll("[data-i]").forEach(function(el){var k=el.getAttribute("data-i");if(data[k])el.textContent=data[k]});select.value=code;var langInfo=langs.find(function(x){return x[0]===code})||langs[1];var flag=document.getElementById("countryFlag");flag.src=flagMap[langInfo[2]]||("https://flagcdn.com/w80/"+langInfo[2]+".png");flag.alt=langInfo[1];localStorage.setItem("tefeci-lang",code)}
select.addEventListener("change",function(){apply(this.value)});apply(initial);document.getElementById("year").textContent=new Date().getFullYear();
// Script library: copy loader strings only; never fetch or display source code here.
// Roblox experience discovery powered by Roblox public search + metadata APIs.
(function(){
 const input=document.getElementById('robloxPlaceId'),button=document.getElementById('addRobloxGame'),status=document.getElementById('robloxLookupStatus'),results=document.getElementById('robloxSearchResults');
 if(!input||!button||!results)return;
 const esc=value=>String(value).replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
 function render(item){
  const card=document.createElement('article');card.className='game-card added-card';card.dataset.search=(item.name+' roblox '+(item.creator||'')+' '+(item.genre||'')).toLowerCase();card.dataset.category='simulation';
  const fmt=n=>new Intl.NumberFormat(undefined,{notation:'compact',maximumFractionDigits:1}).format(Number(n)||0);
  card.innerHTML='<div class="game-art"><img class="roblox-cover" loading="lazy" referrerpolicy="no-referrer" src="'+esc(item.image)+'" alt="'+esc(item.name)+' official Roblox icon"><span class="game-overlay">ROBLOX EXPERIENCE</span></div><div class="game-info"><div class="card-meta"><span class="library-tag">ROBLOX · OFFICIAL DATA</span><span class="live-dot">LIVE</span></div><h3>'+esc(item.name)+'</h3><p class="roblox-creator">'+esc(item.creator||'Roblox creator')+'</p><p class="roblox-description">'+esc(item.description||'Discover this Roblox experience.')+'</p><div class="roblox-metrics"><span><b>'+fmt(item.playing)+'</b> playing</span><span><b>'+fmt(item.visits)+'</b> visits</span></div><div class="game-actions"><a class="small-btn primary" href="https://www.roblox.com/games/'+encodeURIComponent(item.placeId)+'" target="_blank" rel="noopener noreferrer">Open Roblox ↗</a><button class="small-btn copy-place" type="button" data-place="'+esc(item.placeId)+'">Copy Place ID</button></div></div>';
  results.appendChild(card);
 }
 async function search(){
  const q=input.value.trim();if(q.length<2){status.textContent='Type at least 2 characters, e.g. Adopt Me.';return;}
  button.disabled=true;button.textContent='Searching…';status.textContent='Searching Roblox experiences…';results.innerHTML='';
  try{
   const response=await fetch('/api/roblox/search?q='+encodeURIComponent(q),{headers:{accept:'application/json'}});
   const data=await response.json();if(!response.ok||!data.ok)throw new Error(data.error||'Roblox search failed.');
   if(!data.games.length){status.textContent='No public Roblox experiences found. Try another name.';return;}
   data.games.forEach(render);status.textContent='Found '+data.games.length+' Roblox experiences for "'+q+'". Names and icons are from Roblox APIs.';
  }catch(error){status.textContent=error.message||'Could not search Roblox right now.';}
  finally{button.disabled=false;button.textContent='⌕ Search Roblox';}
 }
 results.addEventListener('click',async e=>{const btn=e.target.closest('.copy-place');if(!btn)return;try{await navigator.clipboard.writeText(btn.dataset.place);btn.textContent='Copied ✓';setTimeout(()=>btn.textContent='Copy Place ID',1600);}catch(_){status.textContent='Copy is unavailable in this browser.';}});
 button.addEventListener('click',search);input.addEventListener('keydown',e=>{if(e.key==='Enter')search();});
})();

(function(){
 const loaders={
  hub:'loadstring(game:HttpGet("https://tefeci-hub-site.adanalironaldo131.workers.dev/repo/HUB/main.lua"))()',
  adoptme:'loadstring(game:HttpGet("https://tefeci-hub-site.adanalironaldo131.workers.dev/repo/Games/AdoptMe/main.lua"))()'
 };
 const status=document.getElementById('libraryStatus');
 document.querySelectorAll('.copy-loader').forEach(button=>button.addEventListener('click',async()=>{
  const value=loaders[button.dataset.loader]; if(!value)return;
  try{if(navigator.clipboard&&window.isSecureContext)await navigator.clipboard.writeText(value);else{const t=document.createElement('textarea');t.value=value;t.style.position='fixed';t.style.opacity='0';document.body.appendChild(t);t.select();const ok=document.execCommand('copy');t.remove();if(!ok)throw new Error('Clipboard access unavailable.');}
   status.textContent='Loadstring copied to clipboard.';button.textContent='Copied!';setTimeout(()=>button.textContent='Copy Loadstring',1600);
  }catch(e){status.textContent='Could not copy automatically. Please check clipboard permissions.';}
 }));
 const search=document.getElementById('scriptSearch');let category='all';
 function filter(){const q=search.value.toLowerCase().trim();document.querySelectorAll('.game-card').forEach(card=>{card.hidden=!(card.dataset.search.includes(q)&&(category==='all'||card.dataset.category===category));});}
 search.addEventListener('input',filter);
 document.querySelectorAll('.filter-chip').forEach(chip=>chip.addEventListener('click',()=>{category=chip.dataset.filter;document.querySelectorAll('.filter-chip').forEach(x=>x.classList.toggle('active',x===chip));filter();}));
})();


})();
</script></body></html>`;
export default {
 async fetch(request, env) {
  const url = new URL(request.url);
  const headers = {"content-type":"application/json; charset=utf-8","cache-control":"no-store","x-content-type-options":"nosniff"};
  const json = (data,status=200) => new Response(JSON.stringify(data),{status,headers});
  const text = (body,status=200) => new Response(body,{status,headers:{"content-type":"text/plain; charset=utf-8","cache-control":"no-store","x-content-type-options":"nosniff"}});
  const ip = request.headers.get("CF-Connecting-IP") || "";
  const now = Date.now();
  const accessMs = 12*60*60*1000;
  // Optional ASN deny-list. Configure comma-separated ASN numbers in Worker vars.
  // Avoid blanket VPN blocking by default because ASN ownership can change.
  const clientAsn = String((request.cf && request.cf.asn) || "");
  const blockedAsns = String(env.BLOCKED_ASNS || "").split(",").map(v => v.trim()).filter(Boolean);
  const isBlockedAsn = clientAsn !== "" && blockedAsns.includes(clientAsn);
  const pendingMs = 2*60*60*1000;
  const validUser = value => /^\d{1,20}$/.test(String(value||""));
  const randomHex = (length=48) => {
   const bytes = new Uint8Array(length/2); crypto.getRandomValues(bytes);
   return Array.from(bytes,b=>b.toString(16).padStart(2,"0")).join("");
  };
  const sha256 = async value => {
   const bytes = new TextEncoder().encode(String(value));
   const digest = await crypto.subtle.digest("SHA-256",bytes);
   return Array.from(new Uint8Array(digest),b=>b.toString(16).padStart(2,"0")).join("");
  };
  const cleanExpired = async () => {
   await env.DB.batch([
    env.DB.prepare("DELETE FROM pending WHERE created_at < ?").bind(now-pendingMs),
    env.DB.prepare("DELETE FROM used_postbacks WHERE used_at < ?").bind(now-7*24*60*60*1000),
    env.DB.prepare("DELETE FROM rate_limits WHERE window_start < ?").bind(now-24*60*60*1000)
   ]);
  };
  // Private GitHub source proxy. Only explicitly allowed repository paths are exposed.
  if (url.pathname.startsWith("/repo/") && request.method === "GET") {
   try {
    if (!env.GITHUB_TOKEN) return text("GitHub read token is not configured in Cloudflare Worker Secrets.",503);
    const requestedPath = decodeURIComponent(url.pathname.slice("/repo/".length));
    const allowedFiles = new Set([
     "HUB/main.lua",
     "HUB/KeySystemUi.lua",
     "HUB/SecretCode.lua",
     "Games/AdoptMe/main.lua",
     "Games/AdoptMe/payload.enc"
    ]);
    if (!allowedFiles.has(requestedPath)) return text("File not allowed.",404);
    const ref = "feature/lootlabs-windui-key-system";
    const apiUrl = "https://api.github.com/repos/ohenyaoficial-boop/Tefeci-Hub/contents/" +
     requestedPath.split("/").map(encodeURIComponent).join("/") + "?ref=" + encodeURIComponent(ref);
    const gh = await fetch(apiUrl,{
     headers:{
      "Authorization":"Bearer "+env.GITHUB_TOKEN,
      "Accept":"application/vnd.github+json",
      "X-GitHub-Api-Version":"2022-11-28",
      "User-Agent":"TEFECI-HUB-Cloudflare-Proxy"
     },
     signal:AbortSignal.timeout(10000)
    });
    const file = await gh.json().catch(()=>({}));
    if (!gh.ok || typeof file.content !== "string" || file.encoding !== "base64") {
     console.error("GitHub source fetch failed",gh.status,file.message||"");
     return text(gh.status===404?"Private source file not found or token lacks access.":"GitHub source fetch failed.",gh.status===404?404:502);
    }
    const binary = atob(file.content.replace(/\\s/g,""));
    const bytes = Uint8Array.from(binary,ch=>ch.charCodeAt(0));
    return new Response(new TextDecoder().decode(bytes),{
     headers:{
      "content-type":"text/plain; charset=utf-8",
      "cache-control":"no-store",
      "x-content-type-options":"nosniff",
      "access-control-allow-origin":"*"
     }
    });
   } catch(e) {
    console.error("private GitHub proxy error",e);
    return text("Private source proxy error.",502);
   }
  }
  if (url.pathname === "/health") {
   try {
    await env.DB.prepare("SELECT 1 AS ok").first();
    return json({ok:true,service:"tefeci-hub-cloudflare",database:"connected",lootLabsConfigured:!!env.LOOTLABS_API_TOKEN && env.LOOTLABS_API_TOKEN!=="REPLACE_WITH_YOUR_LOOTLABS_API_TOKEN",time:now});
   } catch(e) { return json({ok:false,service:"tefeci-hub-cloudflare",database:"error"},503); }
  }
  if (url.pathname === "/api/key/start" && request.method === "POST") {
   try {
    if (isBlockedAsn) return json({ok:false,error:"This network is not allowed. Disable VPN/proxy or use a regular connection."},403);
    if (!env.LOOTLABS_API_TOKEN || env.LOOTLABS_API_TOKEN==="REPLACE_WITH_YOUR_LOOTLABS_API_TOKEN") return json({ok:false,error:"LootLabs API token is not configured in Cloudflare Worker Secrets."},503);
    const body = await request.json().catch(()=>({}));
    const userId = String(body.userId||"");
    const deviceId = String(body.deviceId||"");
    if (!validUser(userId) || !/^[a-zA-Z0-9_-]{12,100}$/.test(deviceId)) return json({ok:false,error:"Invalid user or device ID."},400);
    if (!ip) return json({ok:false,error:"Could not identify client IP."},400);
    const rateSql = "INSERT INTO rate_limits(ip,window_start,count) VALUES(?,?,1) ON CONFLICT(ip) DO UPDATE SET count=CASE WHEN rate_limits.window_start <= ? THEN 1 ELSE rate_limits.count+1 END, window_start=CASE WHEN rate_limits.window_start <= ? THEN excluded.window_start ELSE rate_limits.window_start END RETURNING count";
    const rate = await env.DB.prepare(rateSql).bind(ip,now,now-60000,now-60000).first();
    if (!rate || rate.count>8) return json({ok:false,error:"Too many key requests. Please wait one minute."},429);
    // Per-account limit prevents simple IP rotation from bypassing the request throttle.
    const userRate = await env.DB.prepare(rateSql).bind("user:"+userId,now,now-60000,now-60000).first();
    if (!userRate || userRate.count>8) return json({ok:false,error:"Too many requests for this account. Please wait one minute."},429);
    await cleanExpired();
    const deviceHash = await sha256(deviceId);
    const suppliedToken = request.headers.get("x-session-token")||"";
    let session = await env.DB.prepare("SELECT token_hash,device_hash FROM sessions WHERE user_id=?").bind(userId).first();
    if (session && session.device_hash !== deviceHash) return json({ok:false,error:"This Roblox account is already paired with another local device."},403);
    let sessionToken = suppliedToken;
    if (!session || !suppliedToken || await sha256(suppliedToken)!==session.token_hash) {
     sessionToken = randomHex(64);
     const tokenHash = await sha256(sessionToken);
     await env.DB.prepare("INSERT INTO sessions(user_id,token_hash,device_hash,created_at) VALUES(?,?,?,?) ON CONFLICT(user_id) DO UPDATE SET token_hash=excluded.token_hash,device_hash=excluded.device_hash,created_at=excluded.created_at").bind(userId,tokenHash,deviceHash,now).run();
     session = {token_hash:tokenHash,device_hash:deviceHash};
    }
    const active = await env.DB.prepare("SELECT expires_at FROM entitlements WHERE user_id=?").bind(userId).first();
    if (active && active.expires_at>now) return json({ok:true,active:true,expiresAt:active.expires_at,sessionToken});
    const clickId = randomHex(48);
    const destination = url.origin+"/complete";
    // Validate optional Worker settings before sending the request. LootLabs accepts
    // tiers 1-4, 1-5 tasks and themes 1-5.
    const setting = (name, fallback, min, max) => {
     const value = Number(env[name] || fallback);
     return Number.isInteger(value) && value >= min && value <= max ? value : fallback;
    };
    const tierId = setting("LOOTLABS_TIER_ID",1,1,4);
    const taskCount = setting("LOOTLABS_TASK_COUNT",3,1,5);
    const theme = setting("LOOTLABS_THEME",1,1,5);
    const apiResponse = await fetch("https://creators.lootlabs.gg/api/public/content_locker",{
     method:"POST",
     headers:{
      "Authorization":"Bearer "+String(env.LOOTLABS_API_TOKEN).trim(),
      "Content-Type":"application/json",
      "Accept":"application/json"
     },
     body:JSON.stringify({title:"TEFECI HUB 12H",url:destination,tier_id:tierId,number_of_tasks:taskCount,theme}),
     signal:AbortSignal.timeout(20000)
    });
    const rawBody = await apiResponse.text();
    let data = {};
    try { data = JSON.parse(rawBody); } catch (_) {}
    const lootMessage = data && data.message;
    // LootLabs documents message.loot_url, but some successful responses expose
    // the short code or URL at a different nesting level. Treat type=created
    // as success only after resolving a usable HTTPS destination.
    const readLootResult = (root) => {
     const queue=[root], seen=new Set();
     while(queue.length){
      const value=queue.shift();
      if(!value || typeof value!=="object" || seen.has(value)) continue;
      seen.add(value);
      for(const key of ["loot_url","lootUrl","short_url","shortUrl","url"]){
       const candidate=value[key];
       if(typeof candidate==="string" && candidate.trim()){
        const raw=candidate.trim();
        if(/^https:\/\//i.test(raw)) return raw;
        if(key==="short_url" || key==="shortUrl") return "https://loot-link.com/s?"+raw.replace(/^\?/,"");
       }
      }
      if(typeof value.short==="string" && value.short.trim()){
       const short=value.short.trim();
       if(/^https:\/\//i.test(short)) return short;
       return "https://loot-link.com/s?"+short.replace(/^\?/,"");
      }
      for(const child of Object.values(value)) if(child && typeof child==="object") queue.push(child);
     }
     return null;
    };
    let lootUrl=readLootResult(lootMessage) || readLootResult(data);
    if (typeof lootUrl==="string") { try { const parsed=new URL(lootUrl); if(parsed.protocol!=="https:" || !/(^|\\.)loot-link\\.com$/i.test(parsed.hostname)) lootUrl=null; } catch (_) { lootUrl=null; } }
    if (!apiResponse.ok || data.type==="error" || typeof lootUrl!=="string" || !lootUrl.trim()) {
     let providerMessage = "";
     if (typeof lootMessage === "string") providerMessage = lootMessage;
     else if (lootMessage && typeof lootMessage === "object") {
      providerMessage = [lootMessage.error,lootMessage.message,lootMessage.details]
       .filter(value=>typeof value==="string" && value.trim()).join(" | ");
      if (!providerMessage && lootMessage.errors) {
       try { providerMessage = JSON.stringify(lootMessage.errors); } catch (_) {}
      }
     }
     if (!providerMessage && typeof data.error === "string") providerMessage = data.error;
     if (!providerMessage && data.type === "error") providerMessage = "LootLabs returned type=error without a readable message.";
     console.error("LootLabs create-link rejected",{
      httpStatus:apiResponse.status,type:data.type||"unknown",
      message:providerMessage.slice(0,500),
      responseKeys:Object.keys(data||{}),
      messageType:typeof lootMessage,
      messageKeys:lootMessage && typeof lootMessage==="object" ? Object.keys(lootMessage) : [],
      hasShortCode:!!(lootMessage && typeof lootMessage==="object" && typeof lootMessage.short==="string" && lootMessage.short.trim()),
      hasResolvedLootUrl:!!lootUrl,
      settings:{tierId,taskCount,theme}
     });
     let safeMessage;
     if (apiResponse.status===401 || apiResponse.status===403) {
      safeMessage = "LootLabs API token rejected. Check the API key in Cloudflare Secrets.";
     } else if (providerMessage) {
      safeMessage = "LootLabs: "+providerMessage.slice(0,220);
     } else {
      safeMessage = "LootLabs link creation failed (HTTP "+apiResponse.status+", type="+String(data.type||"unknown")+"). Check Creator Details in your LootLabs profile and API settings.";
     }
     return json({ok:false,error:safeMessage,providerType:String(data.type||"unknown"),providerHttpStatus:apiResponse.status},502);
    }
    let parsedLoot;
    try { parsedLoot=new URL(lootUrl); } catch(e) { return json({ok:false,error:"LootLabs returned an invalid URL."},502); }
    if (parsedLoot.protocol!=="https:") return json({ok:false,error:"LootLabs returned an insecure URL."},502);
    await env.DB.prepare("INSERT INTO pending(click_id,user_id,session_hash,expected_ip,created_at) VALUES(?,?,?,?,?)").bind(clickId,userId,session.token_hash,ip,now).run();
    parsedLoot.searchParams.set("puid",clickId);
    return json({ok:true,active:false,lootUrl:parsedLoot.toString(),sessionToken,expiresIn:pendingMs});
   } catch(e) {
    console.error("key start error",e);
    return json({ok:false,error:"Cloudflare key service error."},500);
   }
  }
  if (url.pathname === "/api/key/status" && request.method === "GET") {
   try {
    await cleanExpired();
    const userId = String(url.searchParams.get("userId")||"");
    if (!validUser(userId)) return json({ok:false,error:"Invalid user ID."},400);
    const token = request.headers.get("x-session-token")||"";
    const session = await env.DB.prepare("SELECT token_hash FROM sessions WHERE user_id=?").bind(userId).first();
    if (!session || !token || await sha256(token)!==session.token_hash) return json({ok:false,error:"Session is not valid. Press Get Key again."},401);
    const entitlement = await env.DB.prepare("SELECT expires_at FROM entitlements WHERE user_id=?").bind(userId).first();
    const expiresAt = entitlement ? Number(entitlement.expires_at) : 0;
    const active = expiresAt>now;
    return json({ok:true,active,expiresAt,remainingMs:Math.max(0,expiresAt-now)});
   } catch(e) { console.error("key status error",e); return json({ok:false,error:"Cloudflare key service error."},500); }
  }
  if (url.pathname === "/api/lootlabs/postback" && request.method === "GET") {
   try {
    await cleanExpired();
    const clickId = String(url.searchParams.get("click_id")||"");
    const reportedIp = String(url.searchParams.get("ip")||"").replace(/^::ffff:/,"");
    const uniqueId = String(url.searchParams.get("unique_id")||"");
    if (!/^[a-f0-9]{48}$/i.test(clickId) || !reportedIp || uniqueId.length<1 || uniqueId.length>255) return text("invalid parameters",400);
    const duplicate = await env.DB.prepare("SELECT unique_id FROM used_postbacks WHERE unique_id=?").bind(uniqueId).first();
    if (duplicate) return text("already processed");
    const pending = await env.DB.prepare("SELECT user_id,expected_ip,created_at FROM pending WHERE click_id=?").bind(clickId).first();
    if (!pending || pending.created_at+pendingMs<now) return text("unknown or expired click",404);
    if (pending.expected_ip && pending.expected_ip!==reportedIp) return text("IP mismatch",403);
    try {
     await env.DB.batch([
      env.DB.prepare("INSERT INTO used_postbacks(unique_id,user_id,used_at) VALUES(?,?,?)").bind(uniqueId,pending.user_id,now),
      env.DB.prepare("INSERT INTO entitlements(user_id,expires_at) VALUES(?,?) ON CONFLICT(user_id) DO UPDATE SET expires_at=excluded.expires_at").bind(pending.user_id,now+accessMs),
      env.DB.prepare("DELETE FROM pending WHERE click_id=?").bind(clickId)
     ]);
    } catch(e) {
     const seen = await env.DB.prepare("SELECT unique_id FROM used_postbacks WHERE unique_id=?").bind(uniqueId).first();
     if (seen) return text("already processed");
     throw e;
    }
    return text("ok");
   } catch(e) { console.error("LootLabs postback error",e); return text("postback processing error",500); }
  }
  if (url.pathname === "/api/roblox/search" && request.method === "GET") {
   const query=String(url.searchParams.get("q")||"").trim().slice(0,80);
   if(query.length<2) return json({ok:false,error:"Search needs at least 2 characters."},400);
   try {
    const searchUrl=new URL("https://apis.roblox.com/search-api/omni-search");
    searchUrl.searchParams.set("SearchQuery",query);
    searchUrl.searchParams.set("SessionId","tefeci-hub-web");
    const searchResponse=await fetch(searchUrl.toString(),{headers:{"accept":"application/json","user-agent":"Mozilla/5.0 TEFECI-HUB"},signal:AbortSignal.timeout(12000)});
    if(!searchResponse.ok) return json({ok:false,error:"Roblox search returned HTTP "+searchResponse.status+". Try again shortly."},502);
    const payload=await searchResponse.json();
    const found=new Map();
    const visit=(node,depth)=>{
     if(!node||typeof node!=="object"||depth>12)return;
     if(Array.isArray(node)){for(const value of node)visit(value,depth+1);return;}
     const id=node.rootPlaceId||node.rootPlaceID||node.placeId||node.placeID;
     const universe=node.universeId||node.universeID;
     const name=node.name||node.title||node.displayName;
     if(id&&/^\d+$/.test(String(id))&&name&&String(name).trim().length>1){
      const key=String(id);
      if(!found.has(key))found.set(key,{placeId:key,universeId:universe&&/^\d+$/.test(String(universe))?String(universe):null,name:String(name).trim().slice(0,100),creator:String(node.creatorName||node.creator&&node.creator.name||node.authorName||node.creatorDisplayName||"").slice(0,80)});
     }
     for(const value of Object.values(node))if(value&&typeof value==="object")visit(value,depth+1);
    };
    visit(payload,0);
    let games=[...found.values()].slice(0,20);
    if(!games.length)return new Response(JSON.stringify({ok:true,games:[],source:"Roblox Search API"}),{headers:{"content-type":"application/json; charset=utf-8","cache-control":"public, max-age=30","access-control-allow-origin":"*"}});
    await Promise.all(games.filter(g=>!g.universeId).map(async game=>{
     try{
      const detail=await fetch("https://apis.roblox.com/universes/v1/places/"+encodeURIComponent(game.placeId)+"/universe",{headers:{"accept":"application/json"},signal:AbortSignal.timeout(7000)});
      if(detail.ok){const d=await detail.json();if(d.universeId)game.universeId=String(d.universeId);}
     }catch(_){}
    }));
    const ids=[...new Set(games.filter(g=>g.universeId).map(g=>g.universeId))];
    let metadata={},icons={};
    if(ids.length){
     const [metaResponse,iconResponse]=await Promise.all([
      fetch("https://games.roblox.com/v1/games?universeIds="+encodeURIComponent(ids.join(",")),{headers:{"accept":"application/json"},signal:AbortSignal.timeout(10000)}),
      fetch("https://thumbnails.roblox.com/v1/games/icons?universeIds="+encodeURIComponent(ids.join(","))+"&size=512x512&format=Png&isCircular=false",{headers:{"accept":"application/json"},signal:AbortSignal.timeout(10000)})
     ]);
     if(metaResponse.ok){const md=await metaResponse.json();for(const item of md.data||[])metadata[String(item.id)]=item;}
     if(iconResponse.ok){const td=await iconResponse.json();for(const item of td.data||[])if(item.imageUrl)icons[String(item.targetId)]=item.imageUrl;}
    }
    games=games.map(game=>{
     const meta=game.universeId?metadata[game.universeId]||{}:{};
     return {...game,name:meta.name||game.name,creator:meta.creator&&meta.creator.name||game.creator,description:String(meta.description||"").slice(0,240),playing:Number(meta.playing||0),visits:Number(meta.visits||0),favorites:Number(meta.favoritedCount||0),genre:meta.genre||"",image:game.universeId?icons[game.universeId]||"":""};
    }).filter(game=>game.image);
    return new Response(JSON.stringify({ok:true,games,source:"Roblox Search, Games and Thumbnails APIs"}),{headers:{"content-type":"application/json; charset=utf-8","cache-control":"public, max-age=60","access-control-allow-origin":"*"}});
   }catch(error){console.error("Roblox search failed",error);return json({ok:false,error:"Roblox services could not be reached. Please try again."},502);}
  }
  if (url.pathname === "/api/roblox/game" && request.method === "GET") {
   const placeId=String(url.searchParams.get("placeId")||"");
   if (!/^\d{1,20}$/.test(placeId) || Number(placeId)<=0) return json({ok:false,error:"Enter a valid Roblox Place ID."},400);
   try {
    const detailsResponse=await fetch("https://games.roblox.com/v1/games/multiget-place-details?placeIds="+encodeURIComponent(placeId),{headers:{"accept":"application/json"},signal:AbortSignal.timeout(10000)});
    if(!detailsResponse.ok) return json({ok:false,error:"Roblox game lookup failed (HTTP "+detailsResponse.status+")."},502);
    const details=await detailsResponse.json();
    const game=Array.isArray(details)?details[0]:null;
    if(!game || !game.universeId || !game.name) return json({ok:false,error:"Roblox did not return a public game for this Place ID."},404);
    const thumbResponse=await fetch("https://thumbnails.roblox.com/v1/games/icons?universeIds="+encodeURIComponent(String(game.universeId))+"&size=512x512&format=Png&isCircular=false",{headers:{"accept":"application/json"},signal:AbortSignal.timeout(10000)});
    if(!thumbResponse.ok) return json({ok:false,error:"Roblox thumbnail lookup failed."},502);
    const thumbData=await thumbResponse.json();
    const image=thumbData && thumbData.data && thumbData.data[0] && thumbData.data[0].imageUrl;
    if(typeof image!=="string" || !image.startsWith("https://")) return json({ok:false,error:"Roblox has no public thumbnail for this game yet."},404);
    return json({ok:true,placeId:String(game.placeId||placeId),universeId:String(game.universeId),name:String(game.name).slice(0,100),image});
   } catch(error) { console.error("Roblox game lookup failed",error); return json({ok:false,error:"Could not reach Roblox game services. Try again shortly."},502); }
  }
  if (url.pathname === "/complete") {
   return new Response("<!doctype html><html lang='tr'><meta charset='utf-8'><meta name='viewport' content='width=device-width,initial-scale=1'><title>TEFECI HUB</title><style>body{margin:0;background:#090b12;color:#f5f7ff;font:16px Arial;display:grid;min-height:100vh;place-items:center}.card{max-width:440px;margin:20px;padding:28px;border:1px solid #252b3a;border-radius:18px;background:#111522;text-align:center}h2{color:#65a8ff}p{line-height:1.6;color:#b8c0d4}</style><main class='card'><h2>TEFECI HUB</h2><p>LootLabs görevlerini tamamladıysan Roblox'a dön ve WindUI ekranında Verify Access düğmesine bas.</p><p>12 saatlik erişim sunucu tarafından kontrol edilir.</p></main></html>",{headers:{"content-type":"text/html; charset=utf-8","cache-control":"no-store"}});
  }
  if (url.pathname === "/" || url.pathname === "/index.html") return new Response(SITE,{headers:{"content-type":"text/html; charset=utf-8","cache-control":"public, max-age=300","x-content-type-options":"nosniff","referrer-policy":"strict-origin-when-cross-origin","content-security-policy":"default-src 'self' https: data:; style-src 'self' 'unsafe-inline'; script-src 'unsafe-inline'; img-src 'self' https: data:; connect-src 'self' https:"}});
  return json({ok:false,error:"Not found"},404);
 }
};