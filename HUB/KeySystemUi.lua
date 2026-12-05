--[[
    TEFECI HUB | LootLabs 12-Hour Access
    WindUI + 18 languages + live country flags from REST Countries API.
    Configure ApiUrl and MainScriptURL before distributing.
]]

local Config = {
    HubName = "TEFECI HUB",
    ApiUrl = "https://tefeci-hub-site.adanalironaldo131.workers.dev",
    MainScriptURL = "https://YOUR-RAW-MAIN-SCRIPT-URL",
    SessionFile = "tefeci_lootlabs_session.json",
    DeviceFile = "tefeci_device_id.txt",
    LanguageFile = "tefeci_language.txt"
}

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")
local LocalPlayer = Players.LocalPlayer

local requestFunction = request or http_request or (syn and syn.request) or (http and http.request)
if not requestFunction then
    warn("[TEFECI] Executor HTTP request support is required.")
    return
end

local function httpCall(method, url, body, sessionToken)
    local headers = { ["Content-Type"] = "application/json" }
    if sessionToken and sessionToken ~= "" then
        headers["x-session-token"] = sessionToken
    end

    local options = { Url = url, Method = method, Headers = headers }
    if body then options.Body = HttpService:JSONEncode(body) end

    local ok, response = pcall(function()
        return requestFunction(options)
    end)
    if not ok or type(response) ~= "table" then
        return nil, "Network request failed."
    end

    local statusCode = response.StatusCode or response.Status or 0
    local decoded
    local parseOk = pcall(function()
        decoded = HttpService:JSONDecode(response.Body or "{}")
    end)
    if not parseOk then
        return nil, "Invalid backend response (" .. tostring(statusCode) .. ")."
    end
    if statusCode < 200 or statusCode >= 300 then
        return nil, decoded.error or ("HTTP " .. tostring(statusCode))
    end
    return decoded
end

local function getDeviceId()
    if isfile and readfile and isfile(Config.DeviceFile) then
        local saved = readfile(Config.DeviceFile)
        if type(saved) == "string" and #saved >= 12 then return saved end
    end
    local newId = HttpService:GenerateGUID(false):gsub("%-", "")
    if writefile then pcall(writefile, Config.DeviceFile, newId) end
    return newId
end

local function loadSession()
    if not (isfile and readfile and isfile(Config.SessionFile)) then return nil end
    local ok, data = pcall(function()
        return HttpService:JSONDecode(readfile(Config.SessionFile))
    end)
    if ok and type(data) == "table" then return data.token end
    return nil
end

local function saveSession(token)
    if writefile then
        pcall(writefile, Config.SessionFile, HttpService:JSONEncode({ token = token }))
    end
end

local function loadSavedLanguage()
    if isfile and readfile and isfile(Config.LanguageFile) then
        local ok, value = pcall(readfile, Config.LanguageFile)
        if ok and type(value) == "string" then return value end
    end
    return nil
end

local function saveLanguage(code)
    if writefile then pcall(writefile, Config.LanguageFile, code) end
end

local Languages = {
    { code = "tr", name = "Türkçe", flag = "🇹🇷", country = "tr" },
    { code = "en", name = "English", flag = "🇺🇸", country = "us" },
    { code = "de", name = "Deutsch", flag = "🇩🇪", country = "de" },
    { code = "fr", name = "Français", flag = "🇫🇷", country = "fr" },
    { code = "es", name = "Español", flag = "🇪🇸", country = "es" },
    { code = "pt", name = "Português", flag = "🇧🇷", country = "br" },
    { code = "ru", name = "Русский", flag = "🇷🇺", country = "ru" },
    { code = "ar", name = "العربية", flag = "🇸🇦", country = "sa" },
    { code = "zh", name = "中文", flag = "🇨🇳", country = "cn" },
    { code = "ja", name = "日本語", flag = "🇯🇵", country = "jp" },
    { code = "ko", name = "한국어", flag = "🇰🇷", country = "kr" },
    { code = "it", name = "Italiano", flag = "🇮🇹", country = "it" },
    { code = "pl", name = "Polski", flag = "🇵🇱", country = "pl" },
    { code = "nl", name = "Nederlands", flag = "🇳🇱", country = "nl" },
    { code = "id", name = "Bahasa Indonesia", flag = "🇮🇩", country = "id" },
    { code = "hi", name = "हिन्दी", flag = "🇮🇳", country = "in" },
    { code = "vi", name = "Tiếng Việt", flag = "🇻🇳", country = "vn" },
    { code = "th", name = "ไทย", flag = "🇹🇭", country = "th" }
}

-- All key-screen strings are translated. WindUI's own localization engine
-- handles the loc: labels; T() is used for runtime notifications/status text.
local Texts = {
    tr = { TITLE="TEFECİ HUB | Anahtar Sistemi", RENEW_TITLE="12 saat daha erişim?", RENEW_CONTENT="Yeni 3 kolay görevi tamamlayarak 12 saat daha erişim almak ister misin?", RENEW_YES="Evet, yeni key al", RENEW_NO="Şimdi değil", AUTHOR="3 kolay görev • 12 saat erişim", LANGUAGE="Dil seçimi", GET_KEY="KEY AL", GET_DESC="3 kolay görevi tamamla ve 12 saat erişim kazan.", VERIFY="ANAHTARI DOĞRULA", VERIFY_DESC="Görevi tamamladıktan sonra erişimini kontrol et.", STATUS="Durum", READY="Hazır. Devam etmek için KEY AL'a bas.", CREATING="LootLabs bağlantısı hazırlanıyor...", COPIED="Bağlantı panoya kopyalandı. Tarayıcıda açıp görevleri tamamla.", CLIP_FAIL="Pano kullanılamıyor. Bağlantı konsola yazdırıldı.", VERIFYING="Erişim kontrol ediliyor...", ACTIVE="12 saatlik erişim aktif.", NOT_DONE="Görevler henüz onaylanmadı. 3 kolay görevi bitirip tekrar dene.", EXPIRED="Erişim süresi dolmuş. Yeni anahtar al.", ERROR="Bir hata oluştu: ", LINK_ERROR="LootLabs bağlantısı oluşturulamadı.", LOADED="Erişim onaylandı. Hub yükleniyor...", LANGUAGE_SET="Dil değiştirildi." },
    en = { TITLE="TEFECI HUB | Key System", RENEW_TITLE="Get 12 more hours?", RENEW_CONTENT="Would you like to complete 3 easy tasks and unlock another 12 hours?", RENEW_YES="Yes, get a new key", RENEW_NO="Not now", AUTHOR="3 easy tasks • 12-hour access", LANGUAGE="Select language", GET_KEY="GET KEY", GET_DESC="Complete 3 easy tasks to unlock 12-hour access.", VERIFY="VERIFY ACCESS", VERIFY_DESC="Complete the task, then verify your access.", STATUS="Status", READY="Ready. Press GET KEY to continue.", CREATING="Creating LootLabs link...", COPIED="Link copied. Open it in your browser and complete the tasks.", CLIP_FAIL="Clipboard unavailable. Link printed to console.", VERIFYING="Checking access...", ACTIVE="12-hour access is active.", NOT_DONE="Tasks are not confirmed yet. Finish all 3 easy tasks and retry.", EXPIRED="Access expired. Get a new key.", ERROR="An error occurred: ", LINK_ERROR="Could not create LootLabs link.", LOADED="Access approved. Loading hub...", LANGUAGE_SET="Language changed." },
    de = { TITLE="TEFECI HUB | Schlüsselsystem", AUTHOR="LootLabs • 12 Stunden Zugriff", LANGUAGE="Sprache wählen", GET_KEY="KEY HOLEN", GET_DESC="LootLabs-Aufgabenlink erstellen und kopieren.", VERIFY="ZUGRIFF PRÜFEN", VERIFY_DESC="Aufgabe abschließen und Zugriff prüfen.", STATUS="Status", READY="Bereit. Drücke KEY HOLEN.", CREATING="LootLabs-Link wird erstellt...", COPIED="Link kopiert. Im Browser öffnen und Aufgaben erledigen.", CLIP_FAIL="Zwischenablage nicht verfügbar. Link in Konsole.", VERIFYING="Zugriff wird geprüft...", ACTIVE="12-Stunden-Zugriff aktiv.", NOT_DONE="Aufgabe noch nicht bestätigt. Bitte erneut versuchen.", EXPIRED="Zugriff abgelaufen. Neuen Schlüssel holen.", ERROR="Fehler: ", LINK_ERROR="LootLabs-Link konnte nicht erstellt werden.", LOADED="Zugriff bestätigt. Hub wird geladen...", LANGUAGE_SET="Sprache geändert." },
    fr = { TITLE="TEFECI HUB | Système de clé", AUTHOR="LootLabs • Accès 12 heures", LANGUAGE="Choisir la langue", GET_KEY="OBTENIR LA CLÉ", GET_DESC="Créer et copier le lien des tâches LootLabs.", VERIFY="VÉRIFIER L’ACCÈS", VERIFY_DESC="Terminez les tâches puis vérifiez votre accès.", STATUS="Statut", READY="Prêt. Appuyez sur OBTENIR LA CLÉ.", CREATING="Création du lien LootLabs...", COPIED="Lien copié. Ouvrez-le dans le navigateur et terminez les tâches.", CLIP_FAIL="Presse-papiers indisponible. Lien dans la console.", VERIFYING="Vérification de l’accès...", ACTIVE="Accès de 12 heures actif.", NOT_DONE="Tâche non confirmée. Terminez les tâches et réessayez.", EXPIRED="Accès expiré. Obtenez une nouvelle clé.", ERROR="Erreur : ", LINK_ERROR="Impossible de créer le lien LootLabs.", LOADED="Accès confirmé. Chargement du hub...", LANGUAGE_SET="Langue modifiée." },
    es = { TITLE="TEFECI HUB | Sistema de claves", AUTHOR="LootLabs • Acceso de 12 horas", LANGUAGE="Elegir idioma", GET_KEY="OBTENER CLAVE", GET_DESC="Crear y copiar el enlace de tareas de LootLabs.", VERIFY="VERIFICAR ACCESO", VERIFY_DESC="Completa las tareas y verifica tu acceso.", STATUS="Estado", READY="Listo. Pulsa OBTENER CLAVE.", CREATING="Creando enlace de LootLabs...", COPIED="Enlace copiado. Ábrelo en el navegador y completa las tareas.", CLIP_FAIL="Portapapeles no disponible. Enlace en la consola.", VERIFYING="Verificando acceso...", ACTIVE="Acceso de 12 horas activo.", NOT_DONE="Tarea aún no confirmada. Completa LootLabs e inténtalo de nuevo.", EXPIRED="Acceso caducado. Obtén una nueva clave.", ERROR="Error: ", LINK_ERROR="No se pudo crear el enlace de LootLabs.", LOADED="Acceso aprobado. Cargando hub...", LANGUAGE_SET="Idioma cambiado." },
    pt = { TITLE="TEFECI HUB | Sistema de chave", AUTHOR="LootLabs • Acesso de 12 horas", LANGUAGE="Selecionar idioma", GET_KEY="OBTER CHAVE", GET_DESC="Criar e copiar o link de tarefas do LootLabs.", VERIFY="VERIFICAR ACESSO", VERIFY_DESC="Conclua as tarefas e verifique seu acesso.", STATUS="Status", READY="Pronto. Pressione OBTER CHAVE.", CREATING="Criando link do LootLabs...", COPIED="Link copiado. Abra no navegador e conclua as tarefas.", CLIP_FAIL="Área de transferência indisponível. Link no console.", VERIFYING="Verificando acesso...", ACTIVE="Acesso de 12 horas ativo.", NOT_DONE="Tarefa ainda não confirmada. Conclua e tente novamente.", EXPIRED="Acesso expirado. Obtenha uma nova chave.", ERROR="Erro: ", LINK_ERROR="Não foi possível criar o link do LootLabs.", LOADED="Acesso aprovado. Carregando hub...", LANGUAGE_SET="Idioma alterado." },
    ru = { TITLE="TEFECI HUB | Система ключей", AUTHOR="LootLabs • Доступ на 12 часа", LANGUAGE="Выберите язык", GET_KEY="ПОЛУЧИТЬ КЛЮЧ", GET_DESC="Создать и скопировать ссылку на задания LootLabs.", VERIFY="ПРОВЕРИТЬ ДОСТУП", VERIFY_DESC="Выполните задания и проверьте доступ.", STATUS="Статус", READY="Готово. Нажмите ПОЛУЧИТЬ КЛЮЧ.", CREATING="Создание ссылки LootLabs...", COPIED="Ссылка скопирована. Откройте её в браузере и выполните задания.", CLIP_FAIL="Буфер обмена недоступен. Ссылка в консоли.", VERIFYING="Проверка доступа...", ACTIVE="Доступ на 12 часа активен.", NOT_DONE="Задание ещё не подтверждено. Завершите задания и повторите.", EXPIRED="Срок доступа истёк. Получите новый ключ.", ERROR="Ошибка: ", LINK_ERROR="Не удалось создать ссылку LootLabs.", LOADED="Доступ подтверждён. Загрузка хаба...", LANGUAGE_SET="Язык изменён." },
    ar = { TITLE="TEFECI HUB | نظام المفتاح", AUTHOR="LootLabs • وصول لمدة 12 ساعة", LANGUAGE="اختر اللغة", GET_KEY="احصل على المفتاح", GET_DESC="إنشاء ونسخ رابط مهام LootLabs.", VERIFY="تحقق من الوصول", VERIFY_DESC="أكمل المهام ثم تحقق من الوصول.", STATUS="الحالة", READY="جاهز. اضغط على احصل على المفتاح.", CREATING="جارٍ إنشاء رابط LootLabs...", COPIED="تم نسخ الرابط. افتحه في المتصفح وأكمل المهام.", CLIP_FAIL="الحافظة غير متاحة. الرابط في وحدة التحكم.", VERIFYING="جارٍ التحقق من الوصول...", ACTIVE="الوصول لمدة 12 ساعة نشط.", NOT_DONE="لم يتم تأكيد المهمة بعد. أكمل المهام وحاول مجدداً.", EXPIRED="انتهت صلاحية الوصول. احصل على مفتاح جديد.", ERROR="حدث خطأ: ", LINK_ERROR="تعذر إنشاء رابط LootLabs.", LOADED="تم تأكيد الوصول. جارٍ تحميل المركز...", LANGUAGE_SET="تم تغيير اللغة." },
    zh = { TITLE="TEFECI HUB | 密钥系统", AUTHOR="LootLabs • 12小时访问", LANGUAGE="选择语言", GET_KEY="获取密钥", GET_DESC="创建并复制 LootLabs 任务链接。", VERIFY="验证访问权限", VERIFY_DESC="完成任务后验证访问权限。", STATUS="状态", READY="准备就绪。点击获取密钥。", CREATING="正在创建 LootLabs 链接...", COPIED="链接已复制。请在浏览器中打开并完成任务。", CLIP_FAIL="剪贴板不可用。链接已输出到控制台。", VERIFYING="正在检查访问权限...", ACTIVE="12小时访问权限已启用。", NOT_DONE="任务尚未确认。完成 LootLabs 任务后重试。", EXPIRED="访问权限已过期。请获取新密钥。", ERROR="发生错误：", LINK_ERROR="无法创建 LootLabs 链接。", LOADED="访问已通过。正在加载 Hub...", LANGUAGE_SET="语言已更改。" },
    ja = { TITLE="TEFECI HUB | キーシステム", AUTHOR="LootLabs • 12時間アクセス", LANGUAGE="言語を選択", GET_KEY="キーを取得", GET_DESC="LootLabsタスクのリンクを作成してコピーします。", VERIFY="アクセスを確認", VERIFY_DESC="タスク完了後にアクセスを確認します。", STATUS="状態", READY="準備完了。「キーを取得」を押してください。", CREATING="LootLabsリンクを作成中...", COPIED="リンクをコピーしました。ブラウザで開いてタスクを完了してください。", CLIP_FAIL="クリップボードを使用できません。リンクはコンソールに出力されました。", VERIFYING="アクセスを確認中...", ACTIVE="12時間アクセスが有効です。", NOT_DONE="タスクが未確認です。完了後に再試行してください。", EXPIRED="アクセス期限切れです。新しいキーを取得してください。", ERROR="エラー：", LINK_ERROR="LootLabsリンクを作成できませんでした。", LOADED="アクセス確認済み。Hubを読み込み中...", LANGUAGE_SET="言語を変更しました。" },
    ko = { TITLE="TEFECI HUB | 키 시스템", AUTHOR="LootLabs • 12시간 이용", LANGUAGE="언어 선택", GET_KEY="키 받기", GET_DESC="LootLabs 작업 링크를 생성하고 복사합니다.", VERIFY="접근 확인", VERIFY_DESC="작업을 완료한 후 접근을 확인하세요.", STATUS="상태", READY="준비 완료. 키 받기를 누르세요.", CREATING="LootLabs 링크 생성 중...", COPIED="링크가 복사되었습니다. 브라우저에서 열고 작업을 완료하세요.", CLIP_FAIL="클립보드를 사용할 수 없습니다. 링크가 콘솔에 표시됩니다.", VERIFYING="접근 확인 중...", ACTIVE="12시간 접근이 활성화되었습니다.", NOT_DONE="작업이 아직 확인되지 않았습니다. 완료 후 다시 시도하세요.", EXPIRED="접근이 만료되었습니다. 새 키를 받으세요.", ERROR="오류: ", LINK_ERROR="LootLabs 링크를 만들 수 없습니다.", LOADED="접근 승인됨. 허브를 불러오는 중...", LANGUAGE_SET="언어가 변경되었습니다." },
    it = { TITLE="TEFECI HUB | Sistema chiavi", AUTHOR="LootLabs • Accesso 12 ore", LANGUAGE="Seleziona lingua", GET_KEY="OTTIENI CHIAVE", GET_DESC="Crea e copia il link delle attività LootLabs.", VERIFY="VERIFICA ACCESSO", VERIFY_DESC="Completa le attività e verifica l'accesso.", STATUS="Stato", READY="Pronto. Premi OTTIENI CHIAVE.", CREATING="Creazione link LootLabs...", COPIED="Link copiato. Aprilo nel browser e completa le attività.", CLIP_FAIL="Appunti non disponibili. Link nella console.", VERIFYING="Verifica accesso...", ACTIVE="Accesso di 12 ore attivo.", NOT_DONE="Attività non ancora confermata. Completa e riprova.", EXPIRED="Accesso scaduto. Ottieni una nuova chiave.", ERROR="Errore: ", LINK_ERROR="Impossibile creare il link LootLabs.", LOADED="Accesso approvato. Caricamento hub...", LANGUAGE_SET="Lingua cambiata." },
    pl = { TITLE="TEFECI HUB | System kluczy", AUTHOR="LootLabs • Dostęp na 12 godziny", LANGUAGE="Wybierz język", GET_KEY="POBIERZ KLUCZ", GET_DESC="Utwórz i skopiuj link do zadań LootLabs.", VERIFY="SPRAWDŹ DOSTĘP", VERIFY_DESC="Ukończ zadania, a następnie sprawdź dostęp.", STATUS="Status", READY="Gotowe. Naciśnij POBIERZ KLUCZ.", CREATING="Tworzenie linku LootLabs...", COPIED="Link skopiowany. Otwórz go w przeglądarce i wykonaj zadania.", CLIP_FAIL="Schowek niedostępny. Link w konsoli.", VERIFYING="Sprawdzanie dostępu...", ACTIVE="Dostęp na 12 godziny jest aktywny.", NOT_DONE="Zadanie niepotwierdzone. Ukończ je i spróbuj ponownie.", EXPIRED="Dostęp wygasł. Pobierz nowy klucz.", ERROR="Błąd: ", LINK_ERROR="Nie można utworzyć linku LootLabs.", LOADED="Dostęp zatwierdzony. Ładowanie huba...", LANGUAGE_SET="Zmieniono język." },
    nl = { TITLE="TEFECI HUB | Sleutelsysteem", AUTHOR="LootLabs • 12 uur toegang", LANGUAGE="Selecteer taal", GET_KEY="SLEUTEL OPHALEN", GET_DESC="Maak en kopieer je LootLabs-taaklink.", VERIFY="TOEGANG CONTROLEREN", VERIFY_DESC="Voltooi de taken en controleer daarna je toegang.", STATUS="Status", READY="Klaar. Druk op SLEUTEL OPHALEN.", CREATING="LootLabs-link maken...", COPIED="Link gekopieerd. Open hem in je browser en voltooi de taken.", CLIP_FAIL="Klembord niet beschikbaar. Link staat in de console.", VERIFYING="Toegang controleren...", ACTIVE="12-uurs toegang is actief.", NOT_DONE="Taak nog niet bevestigd. Voltooi LootLabs en probeer opnieuw.", EXPIRED="Toegang verlopen. Haal een nieuwe sleutel op.", ERROR="Fout: ", LINK_ERROR="LootLabs-link kon niet worden gemaakt.", LOADED="Toegang goedgekeurd. Hub wordt geladen...", LANGUAGE_SET="Taal gewijzigd." },
    id = { TITLE="TEFECI HUB | Sistem Kunci", AUTHOR="LootLabs • Akses 12 Jam", LANGUAGE="Pilih bahasa", GET_KEY="AMBIL KUNCI", GET_DESC="Buat dan salin tautan tugas LootLabs.", VERIFY="VERIFIKASI AKSES", VERIFY_DESC="Selesaikan tugas lalu verifikasi akses.", STATUS="Status", READY="Siap. Tekan AMBIL KUNCI.", CREATING="Membuat tautan LootLabs...", COPIED="Tautan disalin. Buka di browser dan selesaikan tugas.", CLIP_FAIL="Clipboard tidak tersedia. Tautan ada di konsol.", VERIFYING="Memeriksa akses...", ACTIVE="Akses 12 jam aktif.", NOT_DONE="Tugas belum dikonfirmasi. Selesaikan tugas lalu coba lagi.", EXPIRED="Akses kedaluwarsa. Ambil kunci baru.", ERROR="Terjadi kesalahan: ", LINK_ERROR="Tautan LootLabs gagal dibuat.", LOADED="Akses disetujui. Memuat hub...", LANGUAGE_SET="Bahasa diubah." },
    hi = { TITLE="TEFECI HUB | की सिस्टम", AUTHOR="LootLabs • 12 घंटे की पहुँच", LANGUAGE="भाषा चुनें", GET_KEY="की प्राप्त करें", GET_DESC="LootLabs टास्क लिंक बनाएँ और कॉपी करें।", VERIFY="पहुँच सत्यापित करें", VERIFY_DESC="टास्क पूरा करें और फिर पहुँच सत्यापित करें।", STATUS="स्थिति", READY="तैयार। की प्राप्त करें दबाएँ।", CREATING="LootLabs लिंक बनाया जा रहा है...", COPIED="लिंक कॉपी हो गया। ब्राउज़र में खोलकर टास्क पूरे करें।", CLIP_FAIL="क्लिपबोर्ड उपलब्ध नहीं। लिंक कंसोल में है।", VERIFYING="पहुँच जाँची जा रही है...", ACTIVE="12 घंटे की पहुँच सक्रिय है।", NOT_DONE="टास्क की पुष्टि नहीं हुई। टास्क पूरा करके फिर कोशिश करें।", EXPIRED="पहुँच समाप्त हो गई। नई की प्राप्त करें।", ERROR="त्रुटि: ", LINK_ERROR="LootLabs लिंक नहीं बन सका।", LOADED="पहुँच स्वीकृत। हब लोड हो रहा है...", LANGUAGE_SET="भाषा बदल दी गई।" },
    vi = { TITLE="TEFECI HUB | Hệ thống khóa", AUTHOR="LootLabs • Truy cập 12 giờ", LANGUAGE="Chọn ngôn ngữ", GET_KEY="LẤY KHÓA", GET_DESC="Tạo và sao chép liên kết nhiệm vụ LootLabs.", VERIFY="XÁC MINH TRUY CẬP", VERIFY_DESC="Hoàn thành nhiệm vụ rồi xác minh quyền truy cập.", STATUS="Trạng thái", READY="Sẵn sàng. Nhấn LẤY KHÓA.", CREATING="Đang tạo liên kết LootLabs...", COPIED="Đã sao chép liên kết. Mở trong trình duyệt và hoàn thành nhiệm vụ.", CLIP_FAIL="Không có clipboard. Liên kết đã in trong console.", VERIFYING="Đang kiểm tra quyền truy cập...", ACTIVE="Quyền truy cập 12 giờ đang hoạt động.", NOT_DONE="Nhiệm vụ chưa được xác nhận. Hoàn thành rồi thử lại.", EXPIRED="Quyền truy cập đã hết hạn. Hãy lấy khóa mới.", ERROR="Lỗi: ", LINK_ERROR="Không thể tạo liên kết LootLabs.", LOADED="Đã duyệt truy cập. Đang tải hub...", LANGUAGE_SET="Đã đổi ngôn ngữ." },
    th = { TITLE="TEFECI HUB | ระบบคีย์", AUTHOR="LootLabs • ใช้งาน 12 ชั่วโมง", LANGUAGE="เลือกภาษา", GET_KEY="รับคีย์", GET_DESC="สร้างและคัดลอกลิงก์ภารกิจ LootLabs", VERIFY="ตรวจสอบสิทธิ์", VERIFY_DESC="ทำภารกิจให้เสร็จแล้วตรวจสอบสิทธิ์", STATUS="สถานะ", READY="พร้อมแล้ว กดรับคีย์", CREATING="กำลังสร้างลิงก์ LootLabs...", COPIED="คัดลอกลิงก์แล้ว เปิดในเบราว์เซอร์และทำภารกิจให้เสร็จ", CLIP_FAIL="ไม่สามารถใช้คลิปบอร์ดได้ ลิงก์อยู่ในคอนโซล", VERIFYING="กำลังตรวจสอบสิทธิ์...", ACTIVE="เปิดใช้งานสิทธิ์ 12 ชั่วโมงแล้ว", NOT_DONE="ยังไม่ยืนยันภารกิจ ทำภารกิจให้เสร็จแล้วลองอีกครั้ง", EXPIRED="สิทธิ์หมดอายุแล้ว รับคีย์ใหม่", ERROR="เกิดข้อผิดพลาด: ", LINK_ERROR="สร้างลิงก์ LootLabs ไม่สำเร็จ", LOADED="อนุมัติสิทธิ์แล้ว กำลังโหลดฮับ...", LANGUAGE_SET="เปลี่ยนภาษาแล้ว" }
}

local languageCodes = {}
local translations = {}
for code, words in pairs(Texts) do
    translations[code] = {}
    for key, value in pairs(words) do
        translations[code][key] = value
    end
end

local flagByLanguage = {}
local countryCodes = {}
for _, lang in ipairs(Languages) do
    table.insert(countryCodes, lang.country)
end

-- Fetch real flag image URLs from the REST Countries API.
-- Fallback uses FlagCDN if the API is temporarily unavailable.
local function fetchFlags()
    local url = "https://restcountries.com/v3.1/alpha?codes=" .. table.concat(countryCodes, ",") .. "&fields=cca2,flags"
    local ok, response = pcall(function()
        return requestFunction({ Url = url, Method = "GET" })
    end)

    local flagStatus = type(response) == "table" and (response.StatusCode or response.Status or 0) or 0
    if ok and type(response) == "table" and flagStatus >= 200 and flagStatus < 300 then
        local parsedOk, countries = pcall(function()
            return HttpService:JSONDecode(response.Body or "[]")
        end)
        if parsedOk and type(countries) == "table" then
            for _, country in ipairs(countries) do
                local code = string.lower(tostring(country.cca2 or ""))
                local flagUrl = country.flags and (country.flags.png or country.flags.svg)
                if code ~= "" and type(flagUrl) == "string" then
                    flagByLanguage[code] = flagUrl
                end
            end
        end
    end

    for _, lang in ipairs(Languages) do
        if not flagByLanguage[lang.country] then
            flagByLanguage[lang.country] = "https://flagcdn.com/w80/" .. lang.country .. ".png"
        end
    end
end

fetchFlags()

for _, lang in ipairs(Languages) do
    local flagUrl = flagByLanguage[lang.country]
    table.insert(languageCodes, lang.flag .. " " .. lang.name)
end

local function detectLanguage()
    -- English is the default language for every new user.
    -- A language explicitly selected in the key UI is remembered.
    local saved = loadSavedLanguage()
    if saved and Texts[saved] then return saved end
    return "en"
end

local currentLanguage = detectLanguage()
local function T(key)
    local active = Texts[currentLanguage] or Texts.en
    return active[key] or Texts.en[key] or key
end

local sessionToken = loadSession()
local userId = tostring(LocalPlayer.UserId)
local deviceId = getDeviceId()
local mainLoaded = false

local function createLootLink()
    local response, err = httpCall("POST", Config.ApiUrl .. "/api/key/start", {
        userId = userId,
        deviceId = deviceId
    }, sessionToken)

    if not response then return false, err or T("LINK_ERROR") end
    if response.sessionToken then
        sessionToken = response.sessionToken
        saveSession(sessionToken)
    end
    if response.active then return true, T("ACTIVE") end
    if response.ok == false and response.error then
        return false, tostring(response.error)
    end
    if type(response.lootUrl) ~= "string" or not response.lootUrl:match("^https://") then
        return false, T("LINK_ERROR") .. " (invalid server response)"
    end

    local clipboard = setclipboard or toclipboard
    if clipboard then
        local copied = pcall(clipboard, response.lootUrl)
        if copied then return true, T("COPIED") end
    end

    warn("[TEFECI] LootLabs URL: " .. response.lootUrl)
    return true, T("CLIP_FAIL")
end

local renewalDialogShown = false
local Window
local statusParagraph

local function askForRenewal()
    if renewalDialogShown then return end
    renewalDialogShown = true
    local words = Texts[currentLanguage] or Texts.en
    local dialog = Window:Dialog({
        Title = words.RENEW_TITLE or Texts.en.RENEW_TITLE,
        Icon = "clock",
        Content = words.RENEW_CONTENT or Texts.en.RENEW_CONTENT,
        Buttons = {
            {
                Title = words.RENEW_YES or Texts.en.RENEW_YES,
                Variant = "Primary",
                Callback = function()
                    renewalDialogShown = false
                    statusParagraph:SetDesc(T("CREATING"))
                    task.spawn(function()
                        local ok, message = createLootLink()
                        statusParagraph:SetDesc(message or T("LINK_ERROR"))
                        if WindUI.Notify then
                            WindUI:Notify({Title=Config.HubName,Content=message or T("LINK_ERROR"),Duration=5})
                        end
                    end)
                end
            },
            {
                Title = words.RENEW_NO or Texts.en.RENEW_NO,
                Variant = "Secondary",
                Callback = function()
                    renewalDialogShown = false
                    statusParagraph:SetDesc(T("EXPIRED"))
                end
            }
        }
    })
    dialog:Show()
end

local function verifyAccess()
    if not sessionToken then return false, T("NOT_DONE") end

    local url = Config.ApiUrl .. "/api/key/status?userId=" .. HttpService:UrlEncode(userId)
    local response, err = httpCall("GET", url, nil, sessionToken)
    if not response then return false, tostring(err) end

    if response.active then
        renewalDialogShown = false
        local remaining = math.max(0, math.floor((response.remainingMs or 0) / 1000))
        local hours = math.floor(remaining / 3600)
        local minutes = math.floor((remaining % 3600) / 60)
        _G.TEFECI_ACCESS = true
        _G.TEFECI_ACCESS_EXPIRES = response.expiresAt

        if not mainLoaded and Config.MainScriptURL ~= "" and not Config.MainScriptURL:find("YOUR%-RAW%-MAIN%-SCRIPT%-URL") then
            mainLoaded = true
            task.spawn(function()
                local ok, result = pcall(function()
                    local source = game:HttpGet(Config.MainScriptURL)
                    assert(type(source) == "string" and #source > 0, "Main script is empty")
                    loadstring(source)()
                end)
                if not ok then
                    mainLoaded = false
                    warn("[TEFECI] Main script load failed:", result)
                end
            end)
        end
        return true, string.format("%s %02d h %02d min", T("ACTIVE"), hours, minutes)
    end

    _G.TEFECI_ACCESS = nil
    if tonumber(response.expiresAt or 0) > 0 then
        task.defer(askForRenewal)
        return false, T("EXPIRED")
    end
    return false, T("NOT_DONE")
end

local WindUI
local loaded, loadError = pcall(function()
    WindUI = loadstring(game:HttpGet(
        "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"
    ))()
end)

if not loaded or not WindUI then
    warn("[TEFECI] WindUI failed to load:", loadError)
    return
end

WindUI:Localization({
    Enabled = true,
    Prefix = "loc:",
    DefaultLanguage = currentLanguage,
    Translations = translations
})
WindUI:SetLanguage(currentLanguage)

Window = WindUI:CreateWindow({
    Title = "loc:TITLE",
    Author = "loc:AUTHOR",
    -- Built-in icon avoids WindUI Frame/ImageLabel mismatch on mobile.
    Icon = "shield-check",
    Theme = "Dark",
    Folder = "TEFECI-HUB",
    NewElements = true
})

local KeyTab = Window:Tab({
    Title = "loc:TITLE",
    Icon = "key-round"
})

statusParagraph = KeyTab:Paragraph({
    Title = "loc:STATUS",
    Desc = "loc:READY"
})

local languageDropdown = KeyTab:Dropdown({
    Title = "loc:LANGUAGE",
    Values = languageCodes,
    Value = (function()
        for _, lang in ipairs(Languages) do
            if lang.code == currentLanguage then
                return lang.flag .. " " .. lang.name
            end
        end
        return "🇬🇧 English"
    end)(),
    Multi = false,
    AllowNone = false,
    Callback = function(value)
        for _, lang in ipairs(Languages) do
            if value == lang.flag .. " " .. lang.name then
                currentLanguage = lang.code
                saveLanguage(currentLanguage)
                WindUI:SetLanguage(currentLanguage)
                -- Update the WindUI launcher icon with the API-fetched country flag.
                local selectedFlag
                for _, selectedLang in ipairs(Languages) do
                    if selectedLang.code == currentLanguage then
                        selectedFlag = flagByLanguage[selectedLang.country] or selectedLang.flag
                        break
                    end
                end
                -- Keep the launcher icon stable. Passing a remote image URL into
                -- WindUI's icon setter can trigger an ImageLabel/Frame mismatch
                -- in some WindUI builds; language flags remain visible in the menu.
                statusParagraph:SetDesc(T("LANGUAGE_SET"))
                if WindUI.Notify then
                    WindUI:Notify({ Title = Config.HubName, Content = T("LANGUAGE_SET"), Duration = 3 })
                end
                break
            end
        end
    end
})

KeyTab:Button({
    Title = "loc:GET_KEY",
    Desc = "loc:GET_DESC",
    Icon = "external-link",
    Callback = function()
        statusParagraph:SetDesc(T("CREATING"))
        task.spawn(function()
            local ok, message = createLootLink()
            statusParagraph:SetDesc(message or T("LINK_ERROR"))
            if WindUI.Notify then
                WindUI:Notify({ Title = Config.HubName, Content = message or T("LINK_ERROR"), Duration = 5 })
            end
        end)
    end
})

KeyTab:Button({
    Title = "loc:VERIFY",
    Desc = "loc:VERIFY_DESC",
    Icon = "shield-check",
    Callback = function()
        statusParagraph:SetDesc(T("VERIFYING"))
        task.spawn(function()
            local ok, message = verifyAccess()
            statusParagraph:SetDesc(message or T("ERROR"))
            if WindUI.Notify then
                WindUI:Notify({ Title = Config.HubName, Content = message or T("ERROR"), Duration = 5 })
            end
        end)
    end
})

WindUI:SetNotificationLower(true)

-- Startup gate:
-- The key window is always shown first. A previously saved session is checked
-- against the server before the protected Hub payload can be loaded.
-- Without a valid server-side entitlement, the user remains on this key screen.
task.spawn(function()
    if not sessionToken then
        _G.TEFECI_ACCESS = nil
        statusParagraph:SetDesc(T("READY"))
        return
    end

    statusParagraph:SetDesc(T("VERIFYING"))
    local ok, message = verifyAccess()
    statusParagraph:SetDesc(message or T("NOT_DONE"))

    if not ok then
        _G.TEFECI_ACCESS = nil
    end
end)
