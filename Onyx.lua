local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")
local StarterGui = game:GetService("StarterGui")
local Lighting = game:GetService("Lighting")
local SoundService = game:GetService("SoundService")
local LocalizationService = game:GetService("LocalizationService")

local LocalPlayer = Players.LocalPlayer

local MIN_SPEED = 10
local MAX_SPEED = 1000000000000

local LanguageOptions = {
	{ code = "auto", label = "Auto" },
	{ code = "en", label = "English" },
	{ code = "es", label = "Español" },
	{ code = "fr", label = "Français" },
	{ code = "id", label = "Indonesia" },
	{ code = "it", label = "Italiano" },
	{ code = "ja", label = "日本語" },
	{ code = "ko", label = "한국어" },
	{ code = "ru", label = "Русский" },
	{ code = "uk", label = "Українська" },
	{ code = "th", label = "ไทย" },
	{ code = "tr", label = "Türkçe" },
	{ code = "vi", label = "Tiếng Việt" },
	{ code = "pt", label = "Português" },
	{ code = "de", label = "Deutsch" },
	{ code = "zh_cn", label = "简体中文" },
	{ code = "zh_tw", label = "繁體中文" },
	{ code = "pl", label = "Polski" },
}

local LocalePack = {
	en = {
		cap_title = "SYSTEM VERIFICATION",
		winter_cap_title = "❄  WINTER VERIFICATION  ❄",
		captcha_prefix = "CAPTCHA: ",
		enter_captcha = "Enter Captcha...",
		paste_key = "Paste Key...",
		verify_prompt = "Verify to continue",
		key_copied = "Key copied! Paste it below.",
		success = "SUCCESS!",
		welcome = "Welcome, ",
		initializing = "System Initializing...",
		authorized = "Authorized!",
		panel_title = "ONYX PANEL",
		lang_menu_title = "LANGUAGE",
		fly = "FLY (Insert)",
		noclip = "NoClip (Home)",
		speed = "Speed (Delete)",
		inf_jump = "Inf Jump (End)",
		esp = "ESP (PageUp)",
		esp_info = "ESP Info (Nick/Dist)",
		anti_afk = "Anti-AFK",
		anti_sit = "Anti-Sit",
		mouse_tp = "Mouse TP",
		target_none = "Target: none",
		target_prefix = "Target: ",
		tp_selected = "TP Selected",
		tp_random = "TP Random",
		fly_speed = "Fly Speed",
		walk_speed = "Walk Speed",
		panic = "PANIC (PageDown)",
		tp_unavailable = "Player unavailable",
		tp_no_pos = "No player position",
		tp_to = "Teleported to ",
		tp_no_others = "No other players",
		winter_soon = "New Year is coming, everything is about to happen...",
		winter_light = "Winter World: light snow",
		winter_blizzard = "Winter World: blizzard",
		winter_off = "Winter World disabled",
		deactivated = "Script Deactivated",
		winter_on = "Winter theme enabled!",
		winter_done = "Winter theme finished.",
	},
	ru = {
		cap_title = "ПРОВЕРКА СИСТЕМЫ",
		winter_cap_title = "❄  ЗИМНЯЯ ПРОВЕРКА  ❄",
		captcha_prefix = "КАПЧА: ",
		enter_captcha = "Введите капчу...",
		paste_key = "Вставьте ключ...",
		verify_prompt = "Пройдите проверку",
		key_copied = "Ключ скопирован! Вставьте ниже.",
		success = "УСПЕШНО!",
		welcome = "Добро пожаловать, ",
		initializing = "Запуск системы...",
		authorized = "Доступ разрешён!",
		panel_title = "ONYX PANEL",
		lang_menu_title = "ЯЗЫК",
		fly = "Полёт (Insert)",
		noclip = "Сквозь стены (Home)",
		speed = "Скорость (Delete)",
		inf_jump = "Беск. прыжок (End)",
		esp = "ESP (PageUp)",
		esp_info = "Инфо ESP (Имя/Дист)",
		anti_afk = "Анти-AFK",
		anti_sit = "Анти-посадка",
		mouse_tp = "ТП по мыши",
		target_none = "Цель: нет",
		target_prefix = "Цель: ",
		tp_selected = "ТП к цели",
		tp_random = "ТП к случайному",
		fly_speed = "Скорость полёта",
		walk_speed = "Скорость ходьбы",
		panic = "ПАНИКА (PageDown)",
		tp_unavailable = "Игрок недоступен",
		tp_no_pos = "Нет позиции игрока",
		tp_to = "Телепорт к ",
		tp_no_others = "Нет других игроков",
		winter_soon = "Новый год к нам мчится, скоро всё случится...",
		winter_light = "Зимний мир: лёгкий снег",
		winter_blizzard = "Зимний мир: метель",
		winter_off = "Зимний мир выключен",
		deactivated = "Скрипт отключён",
		winter_on = "Зимнее оформление включено!",
		winter_done = "Зимнее оформление завершено.",
	},
	uk = {
		cap_title = "ПЕРЕВІРКА СИСТЕМИ",
		winter_cap_title = "❄  ЗИМОВА ПЕРЕВІРКА  ❄",
		captcha_prefix = "КАПЧА: ",
		enter_captcha = "Введіть капчу...",
		paste_key = "Вставте ключ...",
		verify_prompt = "Пройдіть перевірку",
		key_copied = "Ключ скопійовано! Вставте нижче.",
		success = "УСПІШНО!",
		welcome = "Вітаємо, ",
		initializing = "Запуск системи...",
		authorized = "Доступ надано!",
		panel_title = "ONYX PANEL",
		lang_menu_title = "МОВА",
		fly = "Політ (Insert)",
		noclip = "Крізь стіни (Home)",
		speed = "Швидкість (Delete)",
		inf_jump = "Безк. стрибок (End)",
		esp = "ESP (PageUp)",
		esp_info = "Інфо ESP (Ім'я/Дист)",
		anti_afk = "Анти-AFK",
		anti_sit = "Анти-посадка",
		mouse_tp = "ТП мишею",
		target_none = "Ціль: немає",
		target_prefix = "Ціль: ",
		tp_selected = "ТП до цілі",
		tp_random = "ТП до випадкового",
		fly_speed = "Швидкість польоту",
		walk_speed = "Швидкість ходьби",
		panic = "ПАНІКА (PageDown)",
		tp_unavailable = "Гравець недоступний",
		tp_no_pos = "Немає позиції гравця",
		tp_to = "Телепорт до ",
		tp_no_others = "Немає інших гравців",
		winter_soon = "Новий рік вже близько, скоро все почнеться...",
		winter_light = "Зимовий світ: легкий сніг",
		winter_blizzard = "Зимовий світ: хуртовина",
		winter_off = "Зимовий світ вимкнено",
		deactivated = "Скрипт вимкнено",
		winter_on = "Зимове оформлення увімкнено!",
		winter_done = "Зимове оформлення завершено.",
	},
	es = {
		cap_title = "VERIFICACIÓN DEL SISTEMA",
		winter_cap_title = "❄  VERIFICACIÓN INVERNAL  ❄",
		captcha_prefix = "CAPTCHA: ",
		enter_captcha = "Introduce el captcha...",
		paste_key = "Pega la clave...",
		verify_prompt = "Verifica para continuar",
		key_copied = "¡Clave copiada! Pégala abajo.",
		success = "¡ÉXITO!",
		welcome = "Bienvenido, ",
		initializing = "Iniciando sistema...",
		authorized = "¡Autorizado!",
		panel_title = "ONYX PANEL",
		lang_menu_title = "IDIOMA",
		fly = "Volar (Insert)",
		noclip = "Sin colisión (Home)",
		speed = "Velocidad (Delete)",
		inf_jump = "Salto inf. (End)",
		esp = "ESP (PageUp)",
		esp_info = "Info ESP (Nombre/Dist)",
		anti_afk = "Anti-AFK",
		anti_sit = "Anti-sentar",
		mouse_tp = "TP ratón",
		target_none = "Objetivo: ninguno",
		target_prefix = "Objetivo: ",
		tp_selected = "TP Objetivo",
		tp_random = "TP Aleatorio",
		fly_speed = "Vel. vuelo",
		walk_speed = "Vel. caminar",
		panic = "PÁNICO (PageDown)",
		tp_unavailable = "Jugador no disponible",
		tp_no_pos = "Sin posición del jugador",
		tp_to = "Teletransportado a ",
		tp_no_others = "No hay otros jugadores",
		winter_soon = "Se acerca el Año Nuevo, todo está por pasar...",
		winter_light = "Mundo invernal: nieve ligera",
		winter_blizzard = "Mundo invernal: ventisca",
		winter_off = "Mundo invernal desactivado",
		deactivated = "Script desactivado",
		winter_on = "¡Tema invernal activado!",
		winter_done = "Tema invernal finalizado.",
	},
	fr = {
		cap_title = "VÉRIFICATION SYSTÈME",
		winter_cap_title = "❄  VÉRIFICATION HIVER  ❄",
		captcha_prefix = "CAPTCHA : ",
		enter_captcha = "Entrez le captcha...",
		paste_key = "Collez la clé...",
		verify_prompt = "Vérifiez pour continuer",
		key_copied = "Clé copiée ! Collez-la ci-dessous.",
		success = "SUCCÈS !",
		welcome = "Bienvenue, ",
		initializing = "Initialisation...",
		authorized = "Autorisé !",
		panel_title = "ONYX PANEL",
		lang_menu_title = "LANGUE",
		fly = "Vol (Insert)",
		noclip = "NoClip (Home)",
		speed = "Vitesse (Delete)",
		inf_jump = "Saut inf. (End)",
		esp = "ESP (PageUp)",
		esp_info = "Infos ESP (Nom/Dist)",
		anti_afk = "Anti-AFK",
		anti_sit = "Anti-assis",
		mouse_tp = "TP souris",
		target_none = "Cible : aucune",
		target_prefix = "Cible : ",
		tp_selected = "TP Cible",
		tp_random = "TP Aléatoire",
		fly_speed = "Vit. vol",
		walk_speed = "Vit. marche",
		panic = "PANIQUE (PageDown)",
		tp_unavailable = "Joueur indisponible",
		tp_no_pos = "Position introuvable",
		tp_to = "Téléporté vers ",
		tp_no_others = "Aucun autre joueur",
		winter_soon = "Le Nouvel An approche, tout va commencer...",
		winter_light = "Monde hiver : neige légère",
		winter_blizzard = "Monde hiver : blizzard",
		winter_off = "Monde hiver désactivé",
		deactivated = "Script désactivé",
		winter_on = "Thème hiver activé !",
		winter_done = "Thème hiver terminé.",
	},
	id = {
		cap_title = "VERIFIKASI SISTEM",
		winter_cap_title = "❄  VERIFIKASI MUSIM DINGIN  ❄",
		captcha_prefix = "CAPTCHA: ",
		enter_captcha = "Masukkan captcha...",
		paste_key = "Tempel kunci...",
		verify_prompt = "Verifikasi untuk lanjut",
		key_copied = "Kunci disalin! Tempel di bawah.",
		success = "BERHASIL!",
		welcome = "Selamat datang, ",
		initializing = "Menginisialisasi...",
		authorized = "Diizinkan!",
		panel_title = "ONYX PANEL",
		lang_menu_title = "BAHASA",
		fly = "Terbang (Insert)",
		noclip = "NoClip (Home)",
		speed = "Kecepatan (Delete)",
		inf_jump = "Lompat tak terbatas (End)",
		esp = "ESP (PageUp)",
		esp_info = "Info ESP (Nama/Jarak)",
		anti_afk = "Anti-AFK",
		anti_sit = "Anti-Duduk",
		mouse_tp = "TP Mouse",
		target_none = "Target: tidak ada",
		target_prefix = "Target: ",
		tp_selected = "TP Terpilih",
		tp_random = "TP Acak",
		fly_speed = "Kec. Terbang",
		walk_speed = "Kec. Jalan",
		panic = "PANIK (PageDown)",
		tp_unavailable = "Pemain tidak tersedia",
		tp_no_pos = "Posisi tidak ada",
		tp_to = "Teleport ke ",
		tp_no_others = "Tidak ada pemain lain",
		winter_soon = "Tahun Baru segera tiba...",
		winter_light = "Dunia Salju: salju ringan",
		winter_blizzard = "Dunia Salju: badai salju",
		winter_off = "Dunia Salju mati",
		deactivated = "Skrip dinonaktifkan",
		winter_on = "Tema musim dingin aktif!",
		winter_done = "Tema musim dingin selesai.",
	},
	it = {
		cap_title = "VERIFICA DI SISTEMA",
		winter_cap_title = "❄  VERIFICA INVERNALE  ❄",
		captcha_prefix = "CAPTCHA: ",
		enter_captcha = "Inserisci captcha...",
		paste_key = "Incolla chiave...",
		verify_prompt = "Verifica per continuare",
		key_copied = "Chiave copiata! Incollala sotto.",
		success = "SUCCESSO!",
		welcome = "Benvenuto, ",
		initializing = "Inizializzazione...",
		authorized = "Autorizzato!",
		panel_title = "ONYX PANEL",
		lang_menu_title = "LINGUA",
		fly = "Volo (Insert)",
		noclip = "NoClip (Home)",
		speed = "Velocità (Delete)",
		inf_jump = "Salto inf. (End)",
		esp = "ESP (PageUp)",
		esp_info = "Info ESP (Nome/Dist)",
		anti_afk = "Anti-AFK",
		anti_sit = "Anti-Seduta",
		mouse_tp = "TP Mouse",
		target_none = "Bersaglio: nessuno",
		target_prefix = "Bersaglio: ",
		tp_selected = "TP Selezionato",
		tp_random = "TP Casuale",
		fly_speed = "Vel. volo",
		walk_speed = "Vel. camminata",
		panic = "PANICO (PageDown)",
		tp_unavailable = "Giocatore non disponibile",
		tp_no_pos = "Posizione assente",
		tp_to = "Teletrasportato a ",
		tp_no_others = "Nessun altro giocatore",
		winter_soon = "Sta arrivando il Capodanno...",
		winter_light = "Mondo invernale: neve lieve",
		winter_blizzard = "Mondo invernale: bufera",
		winter_off = "Mondo invernale disattivato",
		deactivated = "Script disattivato",
		winter_on = "Tema invernale attivo!",
		winter_done = "Tema invernale terminato.",
	},
	ja = {
		cap_title = "システム認証",
		winter_cap_title = "❄  ウィンター認証  ❄",
		captcha_prefix = "CAPTCHA: ",
		enter_captcha = "キャプチャを入力...",
		paste_key = "キーを貼り付け...",
		verify_prompt = "認証して続行",
		key_copied = "キーをコピーしました！下に貼り付け。",
		success = "成功！",
		welcome = "ようこそ、",
		initializing = "初期化中...",
		authorized = "認証完了！",
		panel_title = "ONYX PANEL",
		lang_menu_title = "言語",
		fly = "飛行 (Insert)",
		noclip = "すり抜け (Home)",
		speed = "速度 (Delete)",
		inf_jump = "無限ジャンプ (End)",
		esp = "ESP (PageUp)",
		esp_info = "ESP情報 (名前/距離)",
		anti_afk = "放置防止",
		anti_sit = "着席防止",
		mouse_tp = "マウスTP",
		target_none = "ターゲット: なし",
		target_prefix = "ターゲット: ",
		tp_selected = "選択へTP",
		tp_random = "ランダムTP",
		fly_speed = "飛行速度",
		walk_speed = "移動速度",
		panic = "パニック (PageDown)",
		tp_unavailable = "プレイヤー不在",
		tp_no_pos = "位置情報なし",
		tp_to = "テレポート先: ",
		tp_no_others = "他のプレイヤーなし",
		winter_soon = "もうすぐお正月です...",
		winter_light = "冬の世界: 小雪",
		winter_blizzard = "冬の世界: 吹雪",
		winter_off = "冬の世界オフ",
		deactivated = "スクリプト停止",
		winter_on = "ウィンターテーマ有効！",
		winter_done = "ウィンターテーマ終了。",
	},
	ko = {
		cap_title = "시스템 인증",
		winter_cap_title = "❄  겨울 인증  ❄",
		captcha_prefix = "CAPTCHA: ",
		enter_captcha = "캡차 입력...",
		paste_key = "키 붙여넣기...",
		verify_prompt = "계속하려면 인증하세요",
		key_copied = "키가 복사되었습니다! 아래에 붙여넣으세요.",
		success = "성공!",
		welcome = "환영합니다, ",
		initializing = "초기화 중...",
		authorized = "인증됨!",
		panel_title = "ONYX PANEL",
		lang_menu_title = "언어",
		fly = "비행 (Insert)",
		noclip = "노클립 (Home)",
		speed = "속도 (Delete)",
		inf_jump = "무한 점프 (End)",
		esp = "ESP (PageUp)",
		esp_info = "ESP 정보 (이름/거리)",
		anti_afk = "잠수 방지",
		anti_sit = "착석 방지",
		mouse_tp = "마우스 TP",
		target_none = "대상: 없음",
		target_prefix = "대상: ",
		tp_selected = "선택 TP",
		tp_random = "랜덤 TP",
		fly_speed = "비행 속도",
		walk_speed = "이동 속도",
		panic = "패닉 (PageDown)",
		tp_unavailable = "플레이어 불가",
		tp_no_pos = "위치 없음",
		tp_to = "순간이동: ",
		tp_no_others = "다른 플레이어 없음",
		winter_soon = "새해가 다가오고 있습니다...",
		winter_light = "겨울 월드: 약한 눈",
		winter_blizzard = "겨울 월드: 눈보라",
		winter_off = "겨울 월드 꺼짐",
		deactivated = "스크립트 비활성화",
		winter_on = "겨울 테마 활성화!",
		winter_done = "겨울 테마 종료.",
	},
	th = {
		cap_title = "ตรวจสอบระบบ",
		winter_cap_title = "❄  ตรวจสอบฤดูหนาว  ❄",
		captcha_prefix = "CAPTCHA: ",
		enter_captcha = "กรอกแคปช่า...",
		paste_key = "วางคีย์...",
		verify_prompt = "ยืนยันเพื่อดำเนินการต่อ",
		key_copied = "คัดลอกคีย์แล้ว! วางด้านล่าง",
		success = "สำเร็จ!",
		welcome = "ยินดีต้อนรับ ",
		initializing = "กำลังเริ่มต้น...",
		authorized = "ยืนยันแล้ว!",
		panel_title = "ONYX PANEL",
		lang_menu_title = "ภาษา",
		fly = "บิน (Insert)",
		noclip = "ทะลุกำแพง (Home)",
		speed = "ความเร็ว (Delete)",
		inf_jump = "กระโดดไม่จำกัด (End)",
		esp = "ESP (PageUp)",
		esp_info = "ข้อมูล ESP (ชื่อ/ระยะ)",
		anti_afk = "กันหลุด AFK",
		anti_sit = "กันนั่ง",
		mouse_tp = "TP เมาส์",
		target_none = "เป้าหมาย: ไม่มี",
		target_prefix = "เป้าหมาย: ",
		tp_selected = "TP เป้าหมาย",
		tp_random = "TP สุ่ม",
		fly_speed = "ความเร็วบิน",
		walk_speed = "ความเร็วเดิน",
		panic = "ฉุกเฉิน (PageDown)",
		tp_unavailable = "ไม่พบผู้เล่น",
		tp_no_pos = "ไม่พบตำแหน่ง",
		tp_to = "วาร์ปไปที่ ",
		tp_no_others = "ไม่มีผู้เล่นอื่น",
		winter_soon = "ปีใหม่กำลังจะมา...",
		winter_light = "โลกฤดูหนาว: หิมะเบา",
		winter_blizzard = "โลกฤดูหนาว: พายุหิมะ",
		winter_off = "ปิดโลกฤดูหนาว",
		deactivated = "ปิดใช้งานสคริปต์",
		winter_on = "เปิดธีมฤดูหนาวแล้ว!",
		winter_done = "สิ้นสุดธีมฤดูหนาว",
	},
	tr = {
		cap_title = "SİSTEM DOĞRULAMA",
		winter_cap_title = "❄  KIŞ DOĞRULAMA  ❄",
		captcha_prefix = "CAPTCHA: ",
		enter_captcha = "Captcha girin...",
		paste_key = "Anahtarı yapıştırın...",
		verify_prompt = "Devam etmek için doğrulayın",
		key_copied = "Anahtar kopyalandı! Aşağı yapıştırın.",
		success = "BAŞARILI!",
		welcome = "Hoş geldin, ",
		initializing = "Başlatılıyor...",
		authorized = "Yetkilendirildi!",
		panel_title = "ONYX PANEL",
		lang_menu_title = "DİL",
		fly = "Uçuş (Insert)",
		noclip = "Duvar Geçiş (Home)",
		speed = "Hız (Delete)",
		inf_jump = "Sonsuz Zıplama (End)",
		esp = "ESP (PageUp)",
		esp_info = "ESP Bilgi (Ad/Mes)",
		anti_afk = "Anti-AFK",
		anti_sit = "Oturma Engel",
		mouse_tp = "Fare TP",
		target_none = "Hedef: yok",
		target_prefix = "Hedef: ",
		tp_selected = "Seçili TP",
		tp_random = "Rastgele TP",
		fly_speed = "Uçuş Hızı",
		walk_speed = "Yürüme Hızı",
		panic = "PANİK (PageDown)",
		tp_unavailable = "Oyuncu yok",
		tp_no_pos = "Konum yok",
		tp_to = "Işınlandı: ",
		tp_no_others = "Başka oyuncu yok",
		winter_soon = "Yeni yıl yaklaşıyor...",
		winter_light = "Kış Dünyası: hafif kar",
		winter_blizzard = "Kış Dünyası: tipi",
		winter_off = "Kış Dünyası kapalı",
		deactivated = "Script devre dışı",
		winter_on = "Kış teması açıldı!",
		winter_done = "Kış teması bitti.",
	},
	vi = {
		cap_title = "XÁC MINH HỆ THỐNG",
		winter_cap_title = "❄  XÁC MINH MÙA ĐÔNG  ❄",
		captcha_prefix = "CAPTCHA: ",
		enter_captcha = "Nhập captcha...",
		paste_key = "Dán khóa...",
		verify_prompt = "Xác minh để tiếp tục",
		key_copied = "Đã sao chép khóa! Dán bên dưới.",
		success = "THÀNH CÔNG!",
		welcome = "Chào mừng, ",
		initializing = "Đang khởi tạo...",
		authorized = "Đã xác thực!",
		panel_title = "ONYX PANEL",
		lang_menu_title = "NGÔN NGỮ",
		fly = "Bay (Insert)",
		noclip = "Xuyên tường (Home)",
		speed = "Tốc độ (Delete)",
		inf_jump = "Nhảy vô hạn (End)",
		esp = "ESP (PageUp)",
		esp_info = "TT ESP (Tên/KC)",
		anti_afk = "Chống AFK",
		anti_sit = "Chống ngồi",
		mouse_tp = "TP chuột",
		target_none = "Mục tiêu: không",
		target_prefix = "Mục tiêu: ",
		tp_selected = "TP Đã chọn",
		tp_random = "TP Ngẫu nhiên",
		fly_speed = "Tốc độ bay",
		walk_speed = "Tốc độ chạy",
		panic = "KHẨN CẤP (PageDown)",
		tp_unavailable = "Không có người chơi",
		tp_no_pos = "Không có vị trí",
		tp_to = "Đã dịch chuyển tới ",
		tp_no_others = "Không có người khác",
		winter_soon = "Năm mới sắp đến...",
		winter_light = "Thế giới đông: tuyết nhẹ",
		winter_blizzard = "Thế giới đông: bão tuyết",
		winter_off = "Tắt thế giới đông",
		deactivated = "Đã tắt script",
		winter_on = "Đã bật giao diện đông!",
		winter_done = "Đã tắt giao diện đông.",
	},
	pt = {
		cap_title = "VERIFICAÇÃO DO SISTEMA",
		winter_cap_title = "❄  VERIFICAÇÃO DE INVERNO  ❄",
		captcha_prefix = "CAPTCHA: ",
		enter_captcha = "Digite o captcha...",
		paste_key = "Cole a chave...",
		verify_prompt = "Verifique para continuar",
		key_copied = "Chave copiada! Cole abaixo.",
		success = "SUCESSO!",
		welcome = "Bem-vindo, ",
		initializing = "Inicializando...",
		authorized = "Autorizado!",
		panel_title = "ONYX PANEL",
		lang_menu_title = "IDIOMA",
		fly = "Voar (Insert)",
		noclip = "Atravessar (Home)",
		speed = "Velocidade (Delete)",
		inf_jump = "Pulo inf. (End)",
		esp = "ESP (PageUp)",
		esp_info = "Info ESP (Nome/Dist)",
		anti_afk = "Anti-AFK",
		anti_sit = "Anti-Sentar",
		mouse_tp = "TP Mouse",
		target_none = "Alvo: nenhum",
		target_prefix = "Alvo: ",
		tp_selected = "TP Alvo",
		tp_random = "TP Aleatório",
		fly_speed = "Vel. voo",
		walk_speed = "Vel. andar",
		panic = "PÂNICO (PageDown)",
		tp_unavailable = "Jogador indisponível",
		tp_no_pos = "Sem posição",
		tp_to = "Teleportado para ",
		tp_no_others = "Sem outros jogadores",
		winter_soon = "Ano Novo chegando...",
		winter_light = "Mundo inverno: neve leve",
		winter_blizzard = "Mundo inverno: nevasca",
		winter_off = "Mundo inverno desligado",
		deactivated = "Script desativado",
		winter_on = "Tema de inverno ativado!",
		winter_done = "Tema de inverno encerrado.",
	},
	de = {
		cap_title = "SYSTEMÜBERPRÜFUNG",
		winter_cap_title = "❄  WINTER-ÜBERPRÜFUNG  ❄",
		captcha_prefix = "CAPTCHA: ",
		enter_captcha = "Captcha eingeben...",
		paste_key = "Schlüssel einfügen...",
		verify_prompt = "Zur Fortsetzung prüfen",
		key_copied = "Schlüssel kopiert! Unten einfügen.",
		success = "ERFOLG!",
		welcome = "Willkommen, ",
		initializing = "Initialisierung...",
		authorized = "Autorisiert!",
		panel_title = "ONYX PANEL",
		lang_menu_title = "SPRACHE",
		fly = "Fliegen (Insert)",
		noclip = "NoClip (Home)",
		speed = "Tempo (Delete)",
		inf_jump = "Unendl. Sprung (End)",
		esp = "ESP (PageUp)",
		esp_info = "ESP-Info (Name/Dist)",
		anti_afk = "Anti-AFK",
		anti_sit = "Anti-Sitzen",
		mouse_tp = "Maus-TP",
		target_none = "Ziel: keines",
		target_prefix = "Ziel: ",
		tp_selected = "Ziel-TP",
		tp_random = "Zufalls-TP",
		fly_speed = "Flugtempo",
		walk_speed = "Lauftempo",
		panic = "PANIK (PageDown)",
		tp_unavailable = "Spieler nicht verfügbar",
		tp_no_pos = "Keine Position",
		tp_to = "Teleportiert zu ",
		tp_no_others = "Keine anderen Spieler",
		winter_soon = "Neujahr naht...",
		winter_light = "Winterwelt: leichter Schnee",
		winter_blizzard = "Winterwelt: Schneesturm",
		winter_off = "Winterwelt aus",
		deactivated = "Skript deaktiviert",
		winter_on = "Winterdesign aktiviert!",
		winter_done = "Winterdesign beendet.",
	},
	zh_cn = {
		cap_title = "系统验证",
		winter_cap_title = "❄  冬季验证  ❄",
		captcha_prefix = "验证码: ",
		enter_captcha = "输入验证码...",
		paste_key = "粘贴密钥...",
		verify_prompt = "验证后继续",
		key_copied = "密钥已复制！在下方粘贴。",
		success = "成功！",
		welcome = "欢迎，",
		initializing = "正在初始化...",
		authorized = "已授权！",
		panel_title = "ONYX PANEL",
		lang_menu_title = "语言",
		fly = "飞行 (Insert)",
		noclip = "穿墙 (Home)",
		speed = "速度 (Delete)",
		inf_jump = "无限跳 (End)",
		esp = "透视 ESP (PageUp)",
		esp_info = "ESP信息 (名称/距离)",
		anti_afk = "防挂机",
		anti_sit = "防坐下",
		mouse_tp = "鼠标传送",
		target_none = "目标: 无",
		target_prefix = "目标: ",
		tp_selected = "传送目标",
		tp_random = "随机传送",
		fly_speed = "飞行速度",
		walk_speed = "移动速度",
		panic = "紧急关闭 (PageDown)",
		tp_unavailable = "玩家不可用",
		tp_no_pos = "无玩家位置",
		tp_to = "已传送至 ",
		tp_no_others = "没有其他玩家",
		winter_soon = "新年快到了...",
		winter_light = "冬季世界: 小雪",
		winter_blizzard = "冬季世界: 暴雪",
		winter_off = "冬季世界已关闭",
		deactivated = "脚本已停用",
		winter_on = "冬季主题已启用！",
		winter_done = "冬季主题已结束。",
	},
	zh_tw = {
		cap_title = "系統驗證",
		winter_cap_title = "❄  冬季驗證  ❄",
		captcha_prefix = "驗證碼: ",
		enter_captcha = "輸入驗證碼...",
		paste_key = "貼上金鑰...",
		verify_prompt = "驗證後繼續",
		key_copied = "金鑰已複製！貼在下方。",
		success = "成功！",
		welcome = "歡迎，",
		initializing = "正在初始化...",
		authorized = "已授權！",
		panel_title = "ONYX PANEL",
		lang_menu_title = "語言",
		fly = "飛行 (Insert)",
		noclip = "穿牆 (Home)",
		speed = "速度 (Delete)",
		inf_jump = "無限跳 (End)",
		esp = "透視 ESP (PageUp)",
		esp_info = "ESP資訊 (名稱/距離)",
		anti_afk = "防掛機",
		anti_sit = "防坐下",
		mouse_tp = "滑鼠傳送",
		target_none = "目標: 無",
		target_prefix = "目標: ",
		tp_selected = "傳送目標",
		tp_random = "隨機傳送",
		fly_speed = "飛行速度",
		walk_speed = "移動速度",
		panic = "緊急關閉 (PageDown)",
		tp_unavailable = "玩家無法使用",
		tp_no_pos = "無玩家位置",
		tp_to = "已傳送至 ",
		tp_no_others = "沒有其他玩家",
		winter_soon = "新年快到了...",
		winter_light = "冬季世界: 小雪",
		winter_blizzard = "冬季世界: 暴雪",
		winter_off = "冬季世界已關閉",
		deactivated = "腳本已停用",
		winter_on = "冬季主題已啟用！",
		winter_done = "冬季主題已結束。",
	},
	pl = {
		cap_title = "WERYFIKACJA SYSTEMU",
		winter_cap_title = "❄  ZIMOWA WERYFIKACJA  ❄",
		captcha_prefix = "CAPTCHA: ",
		enter_captcha = "Wpisz captchę...",
		paste_key = "Wklej klucz...",
		verify_prompt = "Zweryfikuj, aby kontynuować",
		key_copied = "Klucz skopiowany! Wklej niżej.",
		success = "SUKCES!",
		welcome = "Witaj, ",
		initializing = "Inicjalizacja...",
		authorized = "Autoryzowano!",
		panel_title = "ONYX PANEL",
		lang_menu_title = "JĘZYK",
		fly = "Lot (Insert)",
		noclip = "Przenikanie (Home)",
		speed = "Prędkość (Delete)",
		inf_jump = "Niesk. skok (End)",
		esp = "ESP (PageUp)",
		esp_info = "Info ESP (Nazwa/Dyst)",
		anti_afk = "Anty-AFK",
		anti_sit = "Anty-Siadanie",
		mouse_tp = "TP myszą",
		target_none = "Cel: brak",
		target_prefix = "Cel: ",
		tp_selected = "TP Cel",
		tp_random = "TP Losowy",
		fly_speed = "Prędkość lotu",
		walk_speed = "Prędkość chodu",
		panic = "PANIKA (PageDown)",
		tp_unavailable = "Gracz niedostępny",
		tp_no_pos = "Brak pozycji",
		tp_to = "Teleportowano do ",
		tp_no_others = "Brak innych graczy",
		winter_soon = "Nowy Rok tuż-tuż...",
		winter_light = "Świat zimy: lekki śnieg",
		winter_blizzard = "Świat zimy: zamieć",
		winter_off = "Świat zimy wyłączony",
		deactivated = "Skrypt wyłączony",
		winter_on = "Motyw zimowy włączony!",
		winter_done = "Motyw zimowy zakończony.",
	},
}

local function normalizeLocaleCode(raw)
	if type(raw) ~= "string" or raw == "" then return nil end
	local code = string.lower(string.gsub(raw, "_", "-"))
	if code == "zh-tw" or code == "zh-hk" or code == "zh-mo" or code == "zh-hant" then return "zh_tw" end
	if string.sub(code, 1, 2) == "zh" then return "zh_cn" end
	local base = string.match(code, "^([a-z]+)")
	if base and LocalePack[base] then return base end
	return nil
end

local function detectGameLanguage()
	local candidates = {}
	pcall(function() table.insert(candidates, LocalizationService.RobloxLocaleId) end)
	pcall(function() table.insert(candidates, LocalizationService.SystemLocaleId) end)
	pcall(function() table.insert(candidates, LocalPlayer.LocaleId) end)
	for _, c in ipairs(candidates) do
		local norm = normalizeLocaleCode(c)
		if norm then return norm end
	end
	return "en"
end

local LangMode = "auto"
local CurrentLang = detectGameLanguage()

local function L(key)
	local dict = LocalePack[CurrentLang] or LocalePack.en
	return dict[key] or LocalePack.en[key] or key
end

local function formatNumberSpaces(num)
	local s = tostring(math.floor(num))
	while true do
		local k
		s, k = string.gsub(s, "^(-?%d+)(%d%d%d)", "%1 %2")
		if k == 0 then break end
	end
	return s
end

local function clampSpeed(val)
	if type(val) ~= "number" or val ~= val or val == math.huge or val == -math.huge then return nil end
	val = math.floor(val)
	if val > MAX_SPEED then return MAX_SPEED end
	if val < MIN_SPEED then return MIN_SPEED end
	return val
end

local function parseSpeedInput(raw, fallback)
	if type(raw) ~= "string" then return fallback end
	local cleaned = string.gsub(raw, "[%s_,]", "")
	if cleaned == "" then return fallback end
	local num = tonumber(cleaned)
	if not num then return fallback end
	return clampSpeed(num) or fallback
end

local function getGuiParent()
	local ok, hui = pcall(function() return gethui and gethui() end)
	if ok and hui then return hui end
	local okCore, core = pcall(function() return game:GetService("CoreGui") end)
	if okCore and core then
		local testOk = pcall(function()
			local f = Instance.new("Folder")
			f.Parent = core
			f:Destroy()
		end)
		if testOk then return core end
	end
	return LocalPlayer:WaitForChild("PlayerGui")
end

local States = {
	Fly = false, NoClip = false, SpeedHack = false, InfJump = false,
	AntiAFK = false, AntiSit = false, ESP = false, ESPInfo = true,
	MouseTP = false, FlySpeed = 60, WalkSpeed = 100, UIVisible = true,
}

local Connections = {}
local PlayerConnections = {}
local CharacterConnections = {}
local ButtonRegistry = {}
local StepperStrokeRegistry = {}
local StepperRefs = {}
local savedCollisions = {}
local bodyGyro, bodyVelocity
local isKilled = false
local isVerifying = false
local panelUnlocked = false
local uiTweenToken = 0
local defaultWalkSpeed = 16
local selectedTargetPlayer = nil

local WINTER_ACTIVE_COLOR = Color3.fromRGB(165, 240, 255)
local WINTER_IDLE_COLOR = Color3.fromRGB(78, 153, 205)
local NORMAL_ACTIVE_COLOR = Color3.fromRGB(255, 255, 255)
local NORMAL_IDLE_COLOR = Color3.fromRGB(45, 45, 45)

local WinterUI = {
	Active = false,
	AnimatedStrokes = {},
	SnowLayers = {},
	LastDateCheck = os.clock(),
}

local function winterDateActive()
	local date = os.date("*t")
	return date.month == 12 or date.month == 1
end

local function trackConn(conn, list)
	list = list or Connections
	table.insert(list, conn)
	return conn
end

local function clearConnections(list)
	for _, c in ipairs(list) do
		if c and c.Connected then c:Disconnect() end
	end
	table.clear(list)
end

local function safeNotify(title, text, duration)
	pcall(function()
		StarterGui:SetCore("SendNotification", { Title = title, Text = text, Duration = duration or 3 })
	end)
end

local function playFeedbackSound(soundId, volume, pitch)
	pcall(function()
		local s = Instance.new("Sound")
		s.SoundId = soundId
		s.Volume = volume or 0.35
		s.PlaybackSpeed = pitch or 1
		s.Parent = SoundService
		s:Play()
		s.Ended:Connect(function() s:Destroy() end)
		task.delay(4, function()
			if s and s.Parent then s:Destroy() end
		end)
	end)
end

local function safeClipboard(text)
	pcall(function()
		if setclipboard then setclipboard(text) end
	end)
end

local CaptchaData = {}
local charset = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
local rng = Random.new(os.time())

for i = 1, 500 do
	local capChars = {}
	local keyChars = { "ONYX_" }
	for _ = 1, 6 do
		local cIdx = rng:NextInteger(1, #charset)
		local kIdx = rng:NextInteger(1, #charset)
		table.insert(capChars, string.sub(charset, cIdx, cIdx))
		table.insert(keyChars, string.sub(charset, kIdx, kIdx))
	end
	local cap = table.concat(capChars)
	CaptchaData[cap] = table.concat(keyChars) .. "_" .. i
end

local currentCap, currentKey = next(CaptchaData)
if not currentCap then
	currentCap = "B1C2A3"
	currentKey = "ONYX_TEST_1"
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ONYX_FINAL_ULTIMATE"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = getGuiParent()

local FrostVignette = Instance.new("Frame")
FrostVignette.Name = "ONYX_FrostVignette"
FrostVignette.Size = UDim2.fromScale(1, 1)
FrostVignette.BackgroundColor3 = Color3.fromRGB(175, 225, 255)
FrostVignette.BackgroundTransparency = 1
FrostVignette.BorderSizePixel = 0
FrostVignette.Active = false
FrostVignette.ZIndex = 1
FrostVignette.Parent = ScreenGui

local FrostGrad = Instance.new("UIGradient")
FrostGrad.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0.72),
	NumberSequenceKeypoint.new(0.28, 1),
	NumberSequenceKeypoint.new(0.72, 1),
	NumberSequenceKeypoint.new(1, 0.72),
})
FrostGrad.Parent = FrostVignette

local Backdrop = Instance.new("Frame")
Backdrop.Name = "ONYX_DarkBackdrop"
Backdrop.Size = UDim2.fromScale(1, 1)
Backdrop.Position = UDim2.fromScale(0, 0)
Backdrop.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Backdrop.BackgroundTransparency = 0.45
Backdrop.BorderSizePixel = 0
Backdrop.ZIndex = 2
Backdrop.Visible = true
Backdrop.Parent = ScreenGui

local MainCanvas = Instance.new("CanvasGroup")
MainCanvas.Size = UDim2.new(0, 260, 0, 604)
MainCanvas.Position = UDim2.new(0.5, -130, 0.5, -302)
MainCanvas.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainCanvas.GroupTransparency = 1
MainCanvas.Visible = false
MainCanvas.ZIndex = 10
MainCanvas.Parent = ScreenGui
Instance.new("UICorner", MainCanvas).CornerRadius = UDim.new(0, 12)

local CaptchaFrame = Instance.new("Frame")
CaptchaFrame.Size = UDim2.new(0, 320, 0, 220)
CaptchaFrame.Position = UDim2.new(0.5, -160, 0.5, -110)
CaptchaFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
CaptchaFrame.BorderSizePixel = 0
CaptchaFrame.ZIndex = 10
CaptchaFrame.Parent = ScreenGui
Instance.new("UICorner", CaptchaFrame).CornerRadius = UDim.new(0, 10)

local CapTitle = Instance.new("TextLabel")
CapTitle.Size = UDim2.new(1, 0, 0, 40)
CapTitle.Text = L("cap_title")
CapTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
CapTitle.Font = Enum.Font.GothamBold
CapTitle.TextSize = 14
CapTitle.BackgroundTransparency = 1
CapTitle.ZIndex = 11
CapTitle.Parent = CaptchaFrame

local DisplayCap = Instance.new("TextLabel")
DisplayCap.Size = UDim2.new(1, 0, 0, 40)
DisplayCap.Position = UDim2.new(0, 0, 0, 40)
DisplayCap.Text = L("captcha_prefix") .. currentCap
DisplayCap.TextColor3 = Color3.fromRGB(0, 255, 180)
DisplayCap.Font = Enum.Font.Code
DisplayCap.TextSize = 22
DisplayCap.BackgroundTransparency = 1
DisplayCap.ZIndex = 11
DisplayCap.Parent = CaptchaFrame

local function CreateInput(placeholder, pos)
	local box = Instance.new("TextBox")
	box.Size = UDim2.new(0, 260, 0, 35)
	box.Position = pos
	box.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
	box.PlaceholderText = placeholder
	box.Text = ""
	box.ClearTextOnFocus = false
	box.TextColor3 = Color3.fromRGB(255, 255, 255)
	box.Font = Enum.Font.Gotham
	box.TextSize = 14
	box.ZIndex = 11
	box.Parent = CaptchaFrame
	Instance.new("UICorner", box).CornerRadius = UDim.new(0, 6)
	return box
end

local Input1 = CreateInput(L("enter_captcha"), UDim2.new(0.5, -130, 0, 90))
local Input2 = CreateInput(L("paste_key"), UDim2.new(0.5, -130, 0, 135))

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, 0, 0, 20)
Status.Position = UDim2.new(0, 0, 0, 180)
Status.Text = L("verify_prompt")
Status.TextColor3 = Color3.fromRGB(150, 150, 150)
Status.BackgroundTransparency = 1
Status.Font = Enum.Font.Gotham
Status.TextSize = 11
Status.ZIndex = 11
Status.Parent = CaptchaFrame

local WelcomeFrame = Instance.new("CanvasGroup")
WelcomeFrame.Size = UDim2.new(0, 320, 0, 160)
WelcomeFrame.Position = UDim2.new(0.5, -160, 0.5, -80)
WelcomeFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
WelcomeFrame.GroupTransparency = 1
WelcomeFrame.Visible = false
WelcomeFrame.ZIndex = 10
WelcomeFrame.Parent = ScreenGui
Instance.new("UICorner", WelcomeFrame).CornerRadius = UDim.new(0, 15)

local AvatarImg = Instance.new("ImageLabel")
AvatarImg.Size = UDim2.new(0, 70, 0, 70)
AvatarImg.Position = UDim2.new(0, 15, 0, 20)
AvatarImg.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
AvatarImg.Image = "rbxthumb://type=AvatarHeadShot&id=" .. LocalPlayer.UserId .. "&w=150&h=150"
AvatarImg.ZIndex = 11
AvatarImg.Parent = WelcomeFrame
Instance.new("UICorner", AvatarImg).CornerRadius = UDim.new(1, 0)

local WelText = Instance.new("TextLabel")
WelText.Size = UDim2.new(0, 210, 0, 30)
WelText.Position = UDim2.new(0, 95, 0, 30)
WelText.Text = L("welcome") .. LocalPlayer.DisplayName
WelText.TextColor3 = Color3.fromRGB(255, 255, 255)
WelText.Font = Enum.Font.GothamBold
WelText.TextSize = 18
WelText.BackgroundTransparency = 1
WelText.TextXAlignment = Enum.TextXAlignment.Left
WelText.ZIndex = 11
WelText.Parent = WelcomeFrame

local StatusText = Instance.new("TextLabel")
StatusText.Size = UDim2.new(0, 210, 0, 20)
StatusText.Position = UDim2.new(0, 95, 0, 55)
StatusText.Text = L("initializing")
StatusText.TextColor3 = Color3.fromRGB(160, 160, 160)
StatusText.Font = Enum.Font.Gotham
StatusText.TextSize = 13
StatusText.BackgroundTransparency = 1
StatusText.TextXAlignment = Enum.TextXAlignment.Left
StatusText.ZIndex = 11
StatusText.Parent = WelcomeFrame

local LoadingBarBack = Instance.new("Frame")
LoadingBarBack.Size = UDim2.new(1, -40, 0, 4)
LoadingBarBack.Position = UDim2.new(0, 20, 1, -30)
LoadingBarBack.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
LoadingBarBack.BorderSizePixel = 0
LoadingBarBack.ZIndex = 11
LoadingBarBack.Parent = WelcomeFrame

local LoadingBarFill = Instance.new("Frame")
LoadingBarFill.Size = UDim2.new(0, 0, 1, 0)
LoadingBarFill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
LoadingBarFill.BorderSizePixel = 0
LoadingBarFill.ZIndex = 12
LoadingBarFill.Parent = LoadingBarBack

local function ToggleUIVisibility()
	if isKilled or not panelUnlocked then return end
	States.UIVisible = not States.UIVisible
	uiTweenToken += 1
	local token = uiTweenToken
	local show = States.UIVisible
	local targetTrans = show and 0 or 1

	if show then MainCanvas.Visible = true end
	local tween = TweenService:Create(MainCanvas, TweenInfo.new(0.35, Enum.EasingStyle.Quad), { GroupTransparency = targetTrans })
	tween:Play()
	if not show then
		task.delay(0.35, function()
			if token == uiTweenToken and not States.UIVisible and not isKilled then
				MainCanvas.Visible = false
			end
		end)
	end
end

local function StartLoadingSequence()
	if isVerifying or isKilled then return end
	isVerifying = true

	if CaptchaFrame and CaptchaFrame.Parent then
		CaptchaFrame:Destroy()
	end

	WelcomeFrame.Visible = true
	TweenService:Create(WelcomeFrame, TweenInfo.new(0.6), { GroupTransparency = 0 }):Play()
	task.wait(0.4)
	if isKilled then return end

	local loadTween = TweenService:Create(LoadingBarFill, TweenInfo.new(1.8, Enum.EasingStyle.Quart), { Size = UDim2.new(1, 0, 1, 0) })
	loadTween:Play()
	loadTween.Completed:Wait()
	if isKilled then return end

	StatusText.Text = L("authorized")
	StatusText.TextColor3 = Color3.fromRGB(255, 255, 255)
	task.wait(0.35)
	if isKilled then return end

	WelcomeFrame:Destroy()

	if Backdrop and Backdrop.Parent then
		TweenService:Create(Backdrop, TweenInfo.new(0.5), { BackgroundTransparency = 1 }):Play()
		task.delay(0.55, function()
			if Backdrop and Backdrop.Parent then
				Backdrop.Visible = false
			end
		end)
	end

	panelUnlocked = true
	MainCanvas.Visible = true
	TweenService:Create(MainCanvas, TweenInfo.new(0.6), { GroupTransparency = 0 }):Play()
end

local copiedForCurrentCap = false
trackConn(Input1:GetPropertyChangedSignal("Text"):Connect(function()
	if Input1.Text == currentCap and not copiedForCurrentCap then
		copiedForCurrentCap = true
		safeClipboard(currentKey)
		Status.Text = L("key_copied")
		Status.TextColor3 = Color3.fromRGB(255, 255, 0)
	end
end))

trackConn(Input2:GetPropertyChangedSignal("Text"):Connect(function()
	if Input2.Text == currentKey and not isVerifying then
		Status.Text = L("success")
		Status.TextColor3 = Color3.fromRGB(0, 255, 0)
		task.delay(0.25, StartLoadingSequence)
	end
end))

local function MakeDraggable(frame)
	local dragging, dragInput, dragStart, startPos
	trackConn(frame.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = frame.Position
			local endedConn
			endedConn = input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
					if endedConn then endedConn:Disconnect() end
				end
			end)
		end
	end))
	trackConn(frame.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end))
	trackConn(UIS.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end))
end
MakeDraggable(MainCanvas)

local function saveCharacterCollisions(char)
	if not char then return end
	table.clear(savedCollisions)
	for _, v in ipairs(char:GetDescendants()) do
		if v:IsA("BasePart") then savedCollisions[v] = v.CanCollide end
	end
end

local function restoreCharacterCollisions(char)
	if not char then table.clear(savedCollisions) return end
	for part, canCollide in pairs(savedCollisions) do
		if part and part.Parent and part:IsA("BasePart") then
			part.CanCollide = canCollide
		end
	end
	table.clear(savedCollisions)
end

local function unseatCharacter(char)
	if not char then return end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if hum then
		hum.Sit = false
		pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Seated, not States.AntiSit) end)
		if States.AntiSit and hum:GetState() == Enum.HumanoidStateType.Seated then
			hum:ChangeState(Enum.HumanoidStateType.GettingUp)
		end
	end
	for _, d in ipairs(char:GetDescendants()) do
		if (d:IsA("Weld") or d:IsA("WeldConstraint")) and d.Name == "SeatWeld" then
			d:Destroy()
		end
	end
end

local function bindAntiSitCharacter(char)
	clearConnections(CharacterConnections)
	if not char then return end
	unseatCharacter(char)
	local hum = char:FindFirstChildOfClass("Humanoid")
	if hum then
		table.insert(CharacterConnections, hum:GetPropertyChangedSignal("Sit"):Connect(function()
			if States.AntiSit and hum.Sit then unseatCharacter(char) end
		end))
		table.insert(CharacterConnections, hum.StateChanged:Connect(function(_, newState)
			if States.AntiSit and newState == Enum.HumanoidStateType.Seated then unseatCharacter(char) end
		end))
	end
	table.insert(CharacterConnections, char.DescendantAdded:Connect(function(desc)
		if States.AntiSit and desc.Name == "SeatWeld" then
			task.defer(function()
				if desc and desc.Parent then desc:Destroy() end
				unseatCharacter(char)
			end)
		end
	end))
end

local function ToggleAntiSit(state)
	States.AntiSit = state
	local char = LocalPlayer.Character
	if char then bindAntiSitCharacter(char) end
end

local function ApplyESP(character)
	if not States.ESP or isKilled or not character then return end
	local player = Players:GetPlayerFromCharacter(character)
	if not player or player == LocalPlayer then return end

	local root = character:FindFirstChild("HumanoidRootPart") or character:WaitForChild("HumanoidRootPart", 5)
	local head = character:FindFirstChild("Head") or root
	if not root or not States.ESP or isKilled then return end

	local highlight = character:FindFirstChild("ESP_HighLight_ONYX")
	if not highlight then
		highlight = Instance.new("Highlight")
		highlight.Name = "ESP_HighLight_ONYX"
		highlight.Parent = character
	end

	highlight.Adornee = character
	highlight.FillColor = Color3.fromRGB(25, 25, 25)
	highlight.FillTransparency = 0.6
	highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
	highlight.OutlineTransparency = 0
	highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	highlight.Enabled = true

	local tag = head and head:FindFirstChild("ESP_Tag_ONYX")
	if States.ESPInfo and head then
		if not tag then
			tag = Instance.new("BillboardGui")
			tag.Name = "ESP_Tag_ONYX"
			tag.Adornee = head
			tag.Size = UDim2.fromOffset(140, 26)
			tag.StudsOffset = Vector3.new(0, 2.2, 0)
			tag.AlwaysOnTop = true
			tag.Parent = head

			local lbl = Instance.new("TextLabel")
			lbl.Name = "Label"
			lbl.Size = UDim2.fromScale(1, 1)
			lbl.BackgroundTransparency = 1
			lbl.TextColor3 = Color3.fromRGB(220, 245, 255)
			lbl.TextStrokeTransparency = 0.35
			lbl.Font = Enum.Font.GothamBold
			lbl.TextSize = 12
			lbl.Parent = tag
		end
		local lbl = tag:FindFirstChild("Label")
		if lbl then
			local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			local dist = myRoot and math.floor((root.Position - myRoot.Position).Magnitude) or 0
			lbl.Text = string.format("%s [%dm]", player.DisplayName, dist)
		end
	elseif tag then
		tag:Destroy()
	end
end

local function RefreshESPInfo()
	if not States.ESP or isKilled then return end
	for _, player in ipairs(Players:GetPlayers()) do
		local char = player.Character
		if player ~= LocalPlayer and char then
			local root = char:FindFirstChild("HumanoidRootPart")
			local head = char:FindFirstChild("Head") or root
			if not States.ESPInfo then
				local tag = head and head:FindFirstChild("ESP_Tag_ONYX")
				if tag then tag:Destroy() end
			else
				ApplyESP(char)
			end
		end
	end
end

local function ClearESP()
	for _, player in ipairs(Players:GetPlayers()) do
		local char = player.Character
		if char then
			local hl = char:FindFirstChild("ESP_HighLight_ONYX")
			if hl then hl:Destroy() end
			for _, d in ipairs(char:GetDescendants()) do
				if d.Name == "ESP_Tag_ONYX" then d:Destroy() end
			end
		end
	end
end

local function ToggleESP(state)
	States.ESP = state
	if state then
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer and player.Character then
				task.spawn(ApplyESP, player.Character)
			end
		end
	else
		ClearESP()
	end
end

local TargetLabel = nil

local function getOtherPlayers()
	local list = {}
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LocalPlayer then table.insert(list, p) end
	end
	return list
end

local function refreshTargetLabel()
	if not TargetLabel then return end
	local list = getOtherPlayers()
	if #list == 0 then
		selectedTargetPlayer = nil
		TargetLabel.Text = L("target_none")
		return
	end

	if not selectedTargetPlayer or not table.find(list, selectedTargetPlayer) then
		selectedTargetPlayer = list[1]
	end

	local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
	local tRoot = selectedTargetPlayer.Character and selectedTargetPlayer.Character:FindFirstChild("HumanoidRootPart")
	local distText = ""
	if myRoot and tRoot then
		distText = string.format(" [%dm]", math.floor((tRoot.Position - myRoot.Position).Magnitude))
	end
	TargetLabel.Text = L("target_prefix") .. selectedTargetPlayer.DisplayName .. distText
end

local function cycleTargetPlayer(delta)
	local list = getOtherPlayers()
	if #list == 0 then
		selectedTargetPlayer = nil
		refreshTargetLabel()
		return
	end
	local idx = table.find(list, selectedTargetPlayer) or 1
	idx = ((idx - 1 + delta) % #list) + 1
	selectedTargetPlayer = list[idx]
	refreshTargetLabel()
end

local function teleportToPlayer(target)
	local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
	if not myRoot or not target or not target.Character then
		safeNotify("ONYX TP", L("tp_unavailable"), 2)
		return
	end
	local tRoot = target.Character:FindFirstChild("HumanoidRootPart")
	if not tRoot then
		safeNotify("ONYX TP", L("tp_no_pos"), 2)
		return
	end
	myRoot.CFrame = tRoot.CFrame * CFrame.new(0, 0, -3)
	safeNotify("ONYX TP", L("tp_to") .. target.DisplayName, 2)
end

local function teleportToSelectedPlayer()
	refreshTargetLabel()
	if selectedTargetPlayer then
		teleportToPlayer(selectedTargetPlayer)
	else
		safeNotify("ONYX TP", L("tp_no_others"), 2)
	end
end

local function teleportToRandomPlayer()
	local list = getOtherPlayers()
	if #list == 0 then
		safeNotify("ONYX TP", L("tp_no_others"), 2)
		return
	end
	local pick = list[math.random(1, #list)]
	selectedTargetPlayer = pick
	refreshTargetLabel()
	teleportToPlayer(pick)
end

local SecretWorld = {
	Stage = 0, Step = 0, StepToken = 0, Busy = false,
	SnowPart = nil, SnowEmitter = nil, ColorEffect = nil, Atmosphere = nil, OriginalLighting = {},
}

local function resetSecretSequence()
	SecretWorld.Step = 0
	SecretWorld.StepToken += 1
end

local function saveWorldLighting()
	SecretWorld.OriginalLighting = {
		Brightness = Lighting.Brightness,
		ClockTime = Lighting.ClockTime,
		Ambient = Lighting.Ambient,
		OutdoorAmbient = Lighting.OutdoorAmbient,
		FogColor = Lighting.FogColor,
		FogEnd = Lighting.FogEnd,
	}
end

local function removeWinterWorld()
	if SecretWorld.SnowPart then SecretWorld.SnowPart:Destroy() SecretWorld.SnowPart = nil SecretWorld.SnowEmitter = nil end
	if SecretWorld.ColorEffect then SecretWorld.ColorEffect:Destroy() SecretWorld.ColorEffect = nil end
	if SecretWorld.Atmosphere then SecretWorld.Atmosphere:Destroy() SecretWorld.Atmosphere = nil end
	TweenService:Create(FrostVignette, TweenInfo.new(0.45), { BackgroundTransparency = 1 }):Play()
	local old = SecretWorld.OriginalLighting
	if old.Brightness then Lighting.Brightness = old.Brightness end
	if old.ClockTime then Lighting.ClockTime = old.ClockTime end
	if old.Ambient then Lighting.Ambient = old.Ambient end
	if old.OutdoorAmbient then Lighting.OutdoorAmbient = old.OutdoorAmbient end
	if old.FogColor then Lighting.FogColor = old.FogColor end
	if old.FogEnd then Lighting.FogEnd = old.FogEnd end
end

local function applyWinterStage(stage)
	if stage <= 0 then
		removeWinterWorld()
		SecretWorld.Stage = 0
		return
	end
	if not SecretWorld.ColorEffect then
		saveWorldLighting()
		Lighting.Brightness = math.max(Lighting.Brightness, 2)
		Lighting.Ambient = Color3.fromRGB(165, 185, 215)
		Lighting.OutdoorAmbient = Color3.fromRGB(145, 165, 195)
		Lighting.FogColor = Color3.fromRGB(205, 220, 240)
		Lighting.FogEnd = 900

		local color = Instance.new("ColorCorrectionEffect")
		color.Name = "ONYX_WinterColor"
		color.TintColor = Color3.fromRGB(205, 220, 255)
		color.Saturation = -0.12
		color.Contrast = 0.06
		color.Parent = Lighting
		SecretWorld.ColorEffect = color

		local atmosphere = Instance.new("Atmosphere")
		atmosphere.Name = "ONYX_WinterAtmosphere"
		atmosphere.Color = Color3.fromRGB(195, 215, 245)
		atmosphere.Decay = Color3.fromRGB(115, 140, 180)
		atmosphere.Density = 0.22
		atmosphere.Glare = 0.08
		atmosphere.Haze = 1.5
		atmosphere.Parent = Lighting
		SecretWorld.Atmosphere = atmosphere

		local snowPart = Instance.new("Part")
		snowPart.Name = "ONYX_WinterSnow"
		snowPart.Size = Vector3.new(1, 1, 1)
		snowPart.Transparency = 1
		snowPart.Anchored = true
		snowPart.CanCollide = false
		snowPart.CanTouch = false
		snowPart.CanQuery = false
		snowPart.CastShadow = false
		snowPart.Parent = workspace
		SecretWorld.SnowPart = snowPart

		local emitter = Instance.new("ParticleEmitter")
		emitter.Name = "ONYX_Snowfall"
		emitter.Texture = "rbxasset://textures/particles/snow_main.dds"
		emitter.Lifetime = NumberRange.new(5, 8)
		emitter.Rotation = NumberRange.new(0, 360)
		emitter.RotSpeed = NumberRange.new(-25, 25)
		emitter.Size = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.16),
			NumberSequenceKeypoint.new(1, 0.08),
		})
		emitter.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.12),
			NumberSequenceKeypoint.new(1, 0.45),
		})
		emitter.Parent = snowPart
		SecretWorld.SnowEmitter = emitter
	end

	SecretWorld.Stage = stage
	if stage == 1 then
		if SecretWorld.SnowEmitter then
			SecretWorld.SnowEmitter.Rate = 110
			SecretWorld.SnowEmitter.Speed = NumberRange.new(5, 10)
			SecretWorld.SnowEmitter.Acceleration = Vector3.new(0, -3, 0)
			SecretWorld.SnowEmitter.SpreadAngle = Vector2.new(12, 12)
		end
		if SecretWorld.Atmosphere then SecretWorld.Atmosphere.Density = 0.22 end
		TweenService:Create(FrostVignette, TweenInfo.new(0.6), { BackgroundTransparency = 0.45 }):Play()
	else
		if SecretWorld.SnowEmitter then
			SecretWorld.SnowEmitter.Rate = 290
			SecretWorld.SnowEmitter.Speed = NumberRange.new(12, 20)
			SecretWorld.SnowEmitter.Acceleration = Vector3.new(7, -6, 2)
			SecretWorld.SnowEmitter.SpreadAngle = Vector2.new(28, 28)
		end
		if SecretWorld.Atmosphere then SecretWorld.Atmosphere.Density = 0.42 end
		Lighting.FogEnd = 420
		TweenService:Create(FrostVignette, TweenInfo.new(0.6), { BackgroundTransparency = 0.18 }):Play()
	end
end

local function triggerSecretWorldSequence()
	if SecretWorld.Busy or isKilled or not winterDateActive() then return end
	SecretWorld.Busy = true
	local nextStage = (SecretWorld.Stage + 1) % 3
	if nextStage == 1 then
		playFeedbackSound("rbxassetid://9118823107", 0.35, 1.15)
		safeNotify("ONYX System", L("winter_soon"), 4)
		task.wait(1.4)
		if isKilled or not winterDateActive() then SecretWorld.Busy = false return end
		applyWinterStage(1)
		safeNotify("ONYX System", L("winter_light"), 3)
	elseif nextStage == 2 then
		playFeedbackSound("rbxassetid://9118823107", 0.4, 1.35)
		applyWinterStage(2)
		safeNotify("ONYX System", L("winter_blizzard"), 3)
	else
		playFeedbackSound("rbxassetid://9118823107", 0.3, 0.85)
		applyWinterStage(0)
		safeNotify("ONYX System", L("winter_off"), 3)
	end
	SecretWorld.Busy = false
end

local function scheduleSecretTimeout()
	SecretWorld.StepToken += 1
	local tok = SecretWorld.StepToken
	task.delay(3, function()
		if SecretWorld.StepToken == tok then SecretWorld.Step = 0 end
	end)
end

local function handleSecretToken(token)
	if isKilled or not WinterUI.Active then
		resetSecretSequence()
		return
	end
	if token == "LEFT_SNOW" then
		SecretWorld.Step = 1
		playFeedbackSound("rbxassetid://9118823107", 0.2, 1.0)
		scheduleSecretTimeout()
	elseif token == "RIGHT_SNOW" then
		if SecretWorld.Step == 1 then
			SecretWorld.Step = 2
			playFeedbackSound("rbxassetid://9118823107", 0.25, 1.2)
			scheduleSecretTimeout()
		else
			resetSecretSequence()
		end
	elseif token == "SPEED" then
		if SecretWorld.Step == 2 then
			resetSecretSequence()
			task.spawn(triggerSecretWorldSequence)
		else
			resetSecretSequence()
		end
	else
		resetSecretSequence()
	end
end

local function refreshStepperStrokes()
	for _, stroke in ipairs(StepperStrokeRegistry) do
		if stroke and stroke.Parent then
			if WinterUI.Active then
				stroke.Color = Color3.fromRGB(115, 195, 245)
				stroke.Thickness = 1.6
				stroke.Transparency = 0.22
			else
				stroke.Color = Color3.fromRGB(75, 75, 75)
				stroke.Thickness = 1.4
				stroke.Transparency = 0.35
			end
		end
	end
end

local function refreshButtonStroke(entry)
	local stroke = entry.Stroke
	if not stroke or not stroke.Parent then return end
	if entry.Mode == "panic" then
		stroke.Color = WinterUI.Active and Color3.fromRGB(255, 110, 125) or Color3.fromRGB(210, 65, 65)
		stroke.Thickness = 2.2
		stroke.Transparency = 0.05
		return
	end
	if WinterUI.Active then
		if entry.Active then
			stroke.Color = WINTER_ACTIVE_COLOR
			stroke.Thickness = 2.2
			stroke.Transparency = 0
		else
			stroke.Color = WINTER_IDLE_COLOR
			stroke.Thickness = 1.8
			stroke.Transparency = 0.15
		end
	else
		if entry.Active then
			stroke.Color = NORMAL_ACTIVE_COLOR
			stroke.Thickness = 2
			stroke.Transparency = 0
		else
			stroke.Color = NORMAL_IDLE_COLOR
			stroke.Thickness = 1.5
			stroke.Transparency = 0.25
		end
	end
end

local function CreateButton(name, size, pos, parent, callback, mode, secretToken, localeKey)
	mode = mode or "toggle"
	local Btn = Instance.new("TextButton")
	Btn.Size = size
	Btn.Position = pos
	Btn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	Btn.Text = localeKey and L(localeKey) or name
	Btn.TextColor3 = mode == "panic" and Color3.fromRGB(255, 80, 80) or Color3.fromRGB(255, 255, 255)
	Btn.Font = Enum.Font.GothamMedium
	Btn.TextSize = 13
	Btn.TextScaled = false
	Btn.TextTruncate = Enum.TextTruncate.AtEnd
	Btn.AutoButtonColor = false
	Btn.Parent = parent
	Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)

	local Stroke = Instance.new("UIStroke")
	Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	Stroke.Parent = Btn

	local entry = {
		Btn = Btn,
		Stroke = Stroke,
		Mode = mode,
		Active = false,
		LocaleKey = localeKey,
	}
	table.insert(ButtonRegistry, entry)

	local function setState(newState)
		entry.Active = newState
		refreshButtonStroke(entry)
		callback(entry.Active)
	end

	local function toggle()
		if secretToken ~= nil then handleSecretToken(secretToken) else resetSecretSequence() end
		if mode == "toggle" then setState(not entry.Active) else callback() end
	end

	refreshButtonStroke(entry)
	trackConn(Btn.MouseButton1Click:Connect(toggle))
	return { Btn = Btn, Toggle = toggle, SetState = setState }
end

local function DestroyFlightForces()
	if bodyGyro then bodyGyro:Destroy() bodyGyro = nil end
	if bodyVelocity then bodyVelocity:Destroy() bodyVelocity = nil end
end

local function SetFly(state)
	States.Fly = state
	local char = LocalPlayer.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local root = char and char:FindFirstChild("HumanoidRootPart")

	if state and char and hum and root then
		defaultWalkSpeed = hum.WalkSpeed > 0 and hum.WalkSpeed or 16
		hum.PlatformStand = true
		DestroyFlightForces()

		bodyGyro = Instance.new("BodyGyro")
		bodyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
		bodyGyro.P = 3000
		bodyGyro.Parent = root

		bodyVelocity = Instance.new("BodyVelocity")
		bodyVelocity.MaxForce = Vector3.new(9e9, 9e9, 9e9)
		bodyVelocity.Velocity = Vector3.zero
		bodyVelocity.Parent = root
	else
		DestroyFlightForces()
		if hum then
			hum.PlatformStand = false
			if not States.SpeedHack then hum.WalkSpeed = defaultWalkSpeed end
		end
	end
end

local function KillScript()
	if isKilled then return end
	isKilled = true

	removeWinterWorld()
	SecretWorld.Stage = 0
	resetSecretSequence()

	SetFly(false)
	ToggleESP(false)
	States.NoClip = false
	States.SpeedHack = false
	States.InfJump = false
	States.AntiAFK = false
	States.AntiSit = false
	States.MouseTP = false
	restoreCharacterCollisions(LocalPlayer.Character)
	clearConnections(CharacterConnections)

	local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	if hum then
		pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Seated, true) end)
	end

	clearConnections(PlayerConnections)
	clearConnections(Connections)

	if ScreenGui and ScreenGui.Parent then ScreenGui:Destroy() end
	safeNotify("ONYX System", L("deactivated"), 3)
end

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 50)
Title.Text = L("panel_title")
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.ZIndex = 4
Title.Parent = MainCanvas

local LeftSnowBtn = Instance.new("TextButton")
LeftSnowBtn.Name = "LeftSnowBtn"
LeftSnowBtn.Size = UDim2.fromOffset(26, 26)
LeftSnowBtn.AnchorPoint = Vector2.new(0, 0.5)
LeftSnowBtn.Position = UDim2.new(0, 14, 0.5, 0)
LeftSnowBtn.BackgroundTransparency = 1
LeftSnowBtn.Text = "❄"
LeftSnowBtn.TextColor3 = Color3.fromRGB(220, 242, 255)
LeftSnowBtn.Font = Enum.Font.GothamBold
LeftSnowBtn.TextSize = 17
LeftSnowBtn.Visible = false
LeftSnowBtn.Active = false
LeftSnowBtn.ZIndex = 7
LeftSnowBtn.Parent = Title

local RightSnowBtn = Instance.new("TextButton")
RightSnowBtn.Name = "RightSnowBtn"
RightSnowBtn.Size = UDim2.fromOffset(26, 26)
RightSnowBtn.AnchorPoint = Vector2.new(1, 0.5)
RightSnowBtn.Position = UDim2.new(1, -14, 0.5, 0)
RightSnowBtn.BackgroundTransparency = 1
RightSnowBtn.Text = "❄"
RightSnowBtn.TextColor3 = Color3.fromRGB(220, 242, 255)
RightSnowBtn.Font = Enum.Font.GothamBold
RightSnowBtn.TextSize = 17
RightSnowBtn.Visible = false
RightSnowBtn.Active = false
RightSnowBtn.ZIndex = 7
RightSnowBtn.Parent = Title

local function syncHeaderSnowButtons()
	local show = WinterUI.Active
	LeftSnowBtn.Visible = show
	RightSnowBtn.Visible = show
	LeftSnowBtn.Active = show
	RightSnowBtn.Active = show
end

local btnSize = UDim2.new(0, 220, 0, 34)
local flyObj = CreateButton("FLY (Insert)", btnSize, UDim2.new(0, 20, 0, 56), MainCanvas, SetFly, "toggle", "OTHER", "fly")
local noclipObj = CreateButton("NoClip (Home)", btnSize, UDim2.new(0, 20, 0, 94), MainCanvas, function(s)
	States.NoClip = s
	if s then saveCharacterCollisions(LocalPlayer.Character) else restoreCharacterCollisions(LocalPlayer.Character) end
end, "toggle", "OTHER", "noclip")
local speedObj = CreateButton("Speed (Delete)", btnSize, UDim2.new(0, 20, 0, 132), MainCanvas, function(s)
	States.SpeedHack = s
	local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	if hum and not s then hum.WalkSpeed = defaultWalkSpeed end
end, "toggle", "SPEED", "speed")
local infJumpObj = CreateButton("Inf Jump (End)", btnSize, UDim2.new(0, 20, 0, 170), MainCanvas, function(s)
	States.InfJump = s
end, "toggle", "OTHER", "inf_jump")
local espObj = CreateButton("ESP (PageUp)", btnSize, UDim2.new(0, 20, 0, 208), MainCanvas, ToggleESP, "toggle", "OTHER", "esp")
CreateButton("ESP Info (Nick/Dist)", btnSize, UDim2.new(0, 20, 0, 246), MainCanvas, function(s)
	States.ESPInfo = s
	if States.ESP then ToggleESP(true) end
end, "toggle", "OTHER", "esp_info")
local antiAfkObj = CreateButton("Anti-AFK", btnSize, UDim2.new(0, 20, 0, 284), MainCanvas, function(s)
	States.AntiAFK = s
end, "toggle", "OTHER", "anti_afk")
CreateButton("Anti-Sit", btnSize, UDim2.new(0, 20, 0, 322), MainCanvas, ToggleAntiSit, "toggle", "OTHER", "anti_sit")
CreateButton("Mouse TP", btnSize, UDim2.new(0, 20, 0, 360), MainCanvas, function(s)
	States.MouseTP = s
end, "toggle", "OTHER", "mouse_tp")

local targetRow = Instance.new("Frame")
targetRow.Size = UDim2.new(0, 220, 0, 34)
targetRow.Position = UDim2.new(0, 20, 0, 398)
targetRow.BackgroundTransparency = 1
targetRow.ZIndex = 4
targetRow.Parent = MainCanvas

TargetLabel = Instance.new("TextLabel")
TargetLabel.Size = UDim2.new(1, -78, 1, 0)
TargetLabel.Position = UDim2.new(0, 39, 0, 0)
TargetLabel.BackgroundTransparency = 1
TargetLabel.Text = L("target_none")
TargetLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
TargetLabel.Font = Enum.Font.GothamMedium
TargetLabel.TextSize = 12
TargetLabel.TextTruncate = Enum.TextTruncate.AtEnd
TargetLabel.ZIndex = 4
TargetLabel.Parent = targetRow

CreateButton("<", UDim2.new(0, 35, 0, 30), UDim2.new(0, 0, 0, 2), targetRow, function() cycleTargetPlayer(-1) end, "action", "OTHER")
CreateButton(">", UDim2.new(0, 35, 0, 30), UDim2.new(1, -35, 0, 2), targetRow, function() cycleTargetPlayer(1) end, "action", "OTHER")

CreateButton("TP Selected", UDim2.new(0, 106, 0, 34), UDim2.new(0, 20, 0, 436), MainCanvas, teleportToSelectedPlayer, "action", "OTHER", "tp_selected")
CreateButton("TP Random", UDim2.new(0, 106, 0, 34), UDim2.new(0, 134, 0, 436), MainCanvas, teleportToRandomPlayer, "action", "OTHER", "tp_random")

local function refreshStepperText(ref)
	if not ref or not ref.Box or not ref.Box.Parent then return end
	if ref.Box:IsFocused() then return end
	ref.Box.Text = L(ref.LocaleKey) .. ": " .. formatNumberSpaces(States[ref.ValName])
end

local function CreateStepper(localeKey, pos, valName)
	local f = Instance.new("Frame")
	f.Size = UDim2.new(0, 220, 0, 34)
	f.Position = pos
	f.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
	f.BackgroundTransparency = 0.35
	f.ZIndex = 4
	f.Parent = MainCanvas
	Instance.new("UICorner", f).CornerRadius = UDim.new(0, 6)

	local fStroke = Instance.new("UIStroke")
	fStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	fStroke.Parent = f
	table.insert(StepperStrokeRegistry, fStroke)

	local box = Instance.new("TextBox")
	box.Size = UDim2.new(0, 140, 1, 0)
	box.Position = UDim2.new(0, 8, 0, 0)
	box.BackgroundTransparency = 1
	box.TextColor3 = Color3.fromRGB(220, 235, 245)
	box.Font = Enum.Font.GothamMedium
	box.TextSize = 12
	box.TextXAlignment = Enum.TextXAlignment.Left
	box.TextTruncate = Enum.TextTruncate.AtEnd
	box.ClearTextOnFocus = false
	box.ZIndex = 5
	box.Parent = f

	local ref = { Box = box, LocaleKey = localeKey, ValName = valName }
	table.insert(StepperRefs, ref)
	refreshStepperText(ref)

	trackConn(box.Focused:Connect(function() box.Text = tostring(States[valName]) end))
	trackConn(box.FocusLost:Connect(function()
		States[valName] = parseSpeedInput(box.Text, States[valName])
		refreshStepperText(ref)
	end))

	CreateButton("+", UDim2.new(0, 32, 0, 28), UDim2.new(1, -36, 0, 3), f, function()
		States[valName] = clampSpeed(States[valName] + 10) or MAX_SPEED
		refreshStepperText(ref)
	end, "action", "OTHER")

	CreateButton("-", UDim2.new(0, 32, 0, 28), UDim2.new(1, -72, 0, 3), f, function()
		States[valName] = clampSpeed(States[valName] - 10) or MIN_SPEED
		refreshStepperText(ref)
	end, "action", "OTHER")
end

CreateStepper("fly_speed", UDim2.new(0, 20, 0, 474), "FlySpeed")
CreateStepper("walk_speed", UDim2.new(0, 20, 0, 512), "WalkSpeed")
refreshStepperStrokes()
CreateButton("PANIC (PageDown)", btnSize, UDim2.new(0, 20, 0, 550), MainCanvas, KillScript, "panic", "OTHER", "panic")

local LangMenu = Instance.new("Frame")
LangMenu.Name = "ONYX_LangMenu"
LangMenu.Size = UDim2.new(0, 220, 0, 420)
LangMenu.Position = UDim2.new(0, 20, 0, 56)
LangMenu.BackgroundColor3 = Color3.fromRGB(18, 22, 28)
LangMenu.BorderSizePixel = 0
LangMenu.Visible = false
LangMenu.ZIndex = 20
LangMenu.Parent = MainCanvas
Instance.new("UICorner", LangMenu).CornerRadius = UDim.new(0, 8)

local LangMenuStroke = Instance.new("UIStroke")
LangMenuStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
LangMenuStroke.Color = Color3.fromRGB(125, 215, 255)
LangMenuStroke.Thickness = 1.6
LangMenuStroke.Parent = LangMenu

local LangMenuHeader = Instance.new("TextLabel")
LangMenuHeader.Size = UDim2.new(1, -36, 0, 32)
LangMenuHeader.Position = UDim2.new(0, 10, 0, 0)
LangMenuHeader.BackgroundTransparency = 1
LangMenuHeader.Text = L("lang_menu_title")
LangMenuHeader.TextColor3 = Color3.fromRGB(235, 248, 255)
LangMenuHeader.Font = Enum.Font.GothamBold
LangMenuHeader.TextSize = 13
LangMenuHeader.TextXAlignment = Enum.TextXAlignment.Left
LangMenuHeader.ZIndex = 21
LangMenuHeader.Parent = LangMenu

local LangCloseBtn = Instance.new("TextButton")
LangCloseBtn.Size = UDim2.fromOffset(26, 26)
LangCloseBtn.Position = UDim2.new(1, -30, 0, 3)
LangCloseBtn.BackgroundColor3 = Color3.fromRGB(35, 45, 58)
LangCloseBtn.Text = "X"
LangCloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
LangCloseBtn.Font = Enum.Font.GothamBold
LangCloseBtn.TextSize = 12
LangCloseBtn.ZIndex = 22
LangCloseBtn.Parent = LangMenu
Instance.new("UICorner", LangCloseBtn).CornerRadius = UDim.new(0, 6)

local LangScroll = Instance.new("ScrollingFrame")
LangScroll.Size = UDim2.new(1, -12, 1, -40)
LangScroll.Position = UDim2.new(0, 6, 0, 36)
LangScroll.BackgroundTransparency = 1
LangScroll.ScrollBarThickness = 4
LangScroll.CanvasSize = UDim2.new(0, 0, 0, #LanguageOptions * 34)
LangScroll.ZIndex = 21
LangScroll.Parent = LangMenu

local LangLayout = Instance.new("UIListLayout")
LangLayout.Padding = UDim.new(0, 4)
LangLayout.Parent = LangScroll

local LangOptionButtons = {}

local function refreshLangMenuHighlights()
	for _, item in ipairs(LangOptionButtons) do
		local active = (item.Code == LangMode)
		item.Button.BackgroundColor3 = active and Color3.fromRGB(58, 118, 168) or Color3.fromRGB(28, 38, 50)
		item.Button.TextColor3 = active and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(215, 235, 248)
	end
end

local function applyLocalization()
	if CapTitle and CapTitle.Parent then
		CapTitle.Text = WinterUI.Active and L("winter_cap_title") or L("cap_title")
	end
	if DisplayCap and DisplayCap.Parent then
		DisplayCap.Text = L("captcha_prefix") .. currentCap
	end
	if Input1 and Input1.Parent then Input1.PlaceholderText = L("enter_captcha") end
	if Input2 and Input2.Parent then Input2.PlaceholderText = L("paste_key") end
	if Status and Status.Parent then Status.Text = L("verify_prompt") end
	if WelText and WelText.Parent then WelText.Text = L("welcome") .. LocalPlayer.DisplayName end
	if StatusText and StatusText.Parent then
		StatusText.Text = isVerifying and L("authorized") or L("initializing")
	end
	if Title and Title.Parent then Title.Text = L("panel_title") end
	if LangMenuHeader and LangMenuHeader.Parent then LangMenuHeader.Text = L("lang_menu_title") end

	for _, entry in ipairs(ButtonRegistry) do
		if entry.LocaleKey and entry.Btn and entry.Btn.Parent then
			entry.Btn.Text = L(entry.LocaleKey)
		end
	end

	for _, ref in ipairs(StepperRefs) do refreshStepperText(ref) end
	refreshTargetLabel()
	refreshLangMenuHighlights()
end

local function setLanguageMode(mode)
	LangMode = mode
	if mode == "auto" then CurrentLang = detectGameLanguage() else CurrentLang = mode end
	applyLocalization()
end

for _, opt in ipairs(LanguageOptions) do
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, -6, 0, 30)
	b.BackgroundColor3 = Color3.fromRGB(28, 38, 50)
	b.Text = opt.label
	b.TextColor3 = Color3.fromRGB(215, 235, 248)
	b.Font = Enum.Font.GothamMedium
	b.TextSize = 13
	b.ZIndex = 22
	b.Parent = LangScroll
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)

	table.insert(LangOptionButtons, { Code = opt.code, Button = b })

	trackConn(b.MouseButton1Click:Connect(function()
		setLanguageMode(opt.code)
		LangMenu.Visible = false
	end))
end

trackConn(LangCloseBtn.MouseButton1Click:Connect(function() LangMenu.Visible = false end))

local leftSnowTapCount = 0
local leftSnowTapToken = 0
trackConn(LeftSnowBtn.MouseButton1Click:Connect(function()
	if isKilled then return end
	handleSecretToken("LEFT_SNOW")
	leftSnowTapCount += 1
	leftSnowTapToken += 1
	local tok = leftSnowTapToken
	task.delay(1.2, function()
		if leftSnowTapToken == tok then leftSnowTapCount = 0 end
	end)
	if leftSnowTapCount >= 5 then
		leftSnowTapCount = 0
		resetSecretSequence()
		LangMenu.Visible = not LangMenu.Visible
		refreshLangMenuHighlights()
	end
end))

trackConn(RightSnowBtn.MouseButton1Click:Connect(function()
	if isKilled then return end
	handleSecretToken("RIGHT_SNOW")
end))

applyLocalization()

pcall(function()
	trackConn(LocalizationService:GetPropertyChangedSignal("RobloxLocaleId"):Connect(function()
		if LangMode ~= "auto" then return end
		local nextLang = detectGameLanguage()
		if nextLang ~= CurrentLang then
			CurrentLang = nextLang
			applyLocalization()
		end
	end))
end)

for _, child in ipairs(MainCanvas:GetChildren()) do
	if child:IsA("GuiObject") and child ~= LangMenu and child.ZIndex < 4 then
		child.ZIndex = 4
	end
end

refreshTargetLabel()

trackConn(UIS.InputBegan:Connect(function(i, g)
	if g or isKilled then return end
	if i.KeyCode == Enum.KeyCode.Insert then flyObj.Toggle()
	elseif i.KeyCode == Enum.KeyCode.Home then noclipObj.Toggle()
	elseif i.KeyCode == Enum.KeyCode.Delete then speedObj.Toggle()
	elseif i.KeyCode == Enum.KeyCode.End then infJumpObj.Toggle()
	elseif i.KeyCode == Enum.KeyCode.PageUp then espObj.Toggle()
	elseif i.KeyCode == Enum.KeyCode.PageDown then KillScript()
	elseif i.KeyCode == Enum.KeyCode.RightShift then ToggleUIVisibility()
	elseif i.UserInputType == Enum.UserInputType.MouseButton1 and States.MouseTP then
		local cam = workspace.CurrentCamera
		local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		if cam and root then
			local pos = UIS:GetMouseLocation()
			local ray = cam:ViewportPointToRay(pos.X, pos.Y)
			local params = RaycastParams.new()
			params.FilterDescendantsInstances = { LocalPlayer.Character }
			params.FilterType = Enum.RaycastFilterType.Exclude
			local result = workspace:Raycast(ray.Origin, ray.Direction * 1500, params)
			if result then root.CFrame = CFrame.new(result.Position + Vector3.new(0, 3, 0)) end
		end
	end
end))

trackConn(LocalPlayer.Idled:Connect(function()
	if States.AntiAFK and not isKilled then
		pcall(function()
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.zero)
		end)
	end
end))

local lastEspTick = 0
trackConn(RunService.RenderStepped:Connect(function(dt)
	if isKilled then return end

	local camera = workspace.CurrentCamera
	if SecretWorld.Stage > 0 and camera and SecretWorld.SnowPart then
		SecretWorld.SnowPart.CFrame = camera.CFrame * CFrame.new(0, 12, -8)
	end

	if States.Fly and bodyVelocity and bodyGyro then
		local char = LocalPlayer.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if not root or not camera or UIS:GetFocusedTextBox() then
			if bodyVelocity then bodyVelocity.Velocity = Vector3.zero end
			return
		end
		bodyGyro.CFrame = camera.CFrame
		local dir = Vector3.zero
		if UIS:IsKeyDown(Enum.KeyCode.W) then dir += camera.CFrame.LookVector end
		if UIS:IsKeyDown(Enum.KeyCode.S) then dir -= camera.CFrame.LookVector end
		if UIS:IsKeyDown(Enum.KeyCode.A) then dir -= camera.CFrame.RightVector end
		if UIS:IsKeyDown(Enum.KeyCode.D) then dir += camera.CFrame.RightVector end
		if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then dir += Vector3.new(0, 1, 0) end
		if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.new(0, 1, 0) end
		bodyVelocity.Velocity = dir.Magnitude > 0 and dir.Unit * States.FlySpeed or Vector3.zero
	end

	local now = os.clock()
	if States.ESP and States.ESPInfo and now - lastEspTick >= 0.35 then
		lastEspTick = now
		RefreshESPInfo()
	end

	if now - WinterUI.LastDateCheck >= 60 then
		WinterUI.LastDateCheck = now
		setWinterUI(winterDateActive())
	end

	if WinterUI.Active then
		for _, gradient in ipairs(WinterUI.AnimatedStrokes) do
			if gradient and gradient.Parent then
				gradient.Rotation = (now * 34) % 360
			end
		end
		for _, layerData in ipairs(WinterUI.SnowLayers) do
			local layer = layerData.Layer
			if layer and layer.Parent and layer.Visible then
				for _, p in ipairs(layerData.Particles) do
					if p.Object and p.Object.Parent then
						p.Y += p.Speed * dt
						p.X += (p.Drift + math.sin(now * 1.4 + p.Phase) * p.Sway) * dt
						if p.Y > 1.05 then
							p.Y = -0.04
							p.X = math.random()
						end
						if p.X < -0.04 then p.X = 1.04
						elseif p.X > 1.04 then p.X = -0.04 end
						p.Object.Position = UDim2.fromScale(p.X, p.Y)
					end
				end
			end
		end
	end
end))

trackConn(RunService.Stepped:Connect(function()
	if isKilled then return end
	local char = LocalPlayer.Character
	if not char then return end

	if States.AntiSit then
		local hum = char:FindFirstChildOfClass("Humanoid")
		if hum and (hum.Sit or hum.SeatPart) then unseatCharacter(char) end
	end

	if States.NoClip then
		for _, v in ipairs(char:GetDescendants()) do
			if v:IsA("BasePart") then v.CanCollide = false end
		end
	end

	if States.SpeedHack then
		local hum = char:FindFirstChildOfClass("Humanoid")
		if hum then
			hum.WalkSpeed = UIS:GetFocusedTextBox() and defaultWalkSpeed or States.WalkSpeed
		end
	end
end))

trackConn(UIS.JumpRequest:Connect(function()
	if States.InfJump and not isKilled and not UIS:GetFocusedTextBox() then
		local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
		if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
	end
end))

local function hookPlayer(p)
	if p == LocalPlayer then return end
	local conn = p.CharacterAdded:Connect(function(char)
		refreshTargetLabel()
		if States.ESP and not isKilled then task.spawn(ApplyESP, char) end
	end)
	table.insert(PlayerConnections, conn)
end

for _, p in ipairs(Players:GetPlayers()) do hookPlayer(p) end
trackConn(Players.PlayerAdded:Connect(function(p) hookPlayer(p) refreshTargetLabel() end))
trackConn(Players.PlayerRemoving:Connect(function(p)
	if selectedTargetPlayer == p then selectedTargetPlayer = nil end
	refreshTargetLabel()
end))

trackConn(LocalPlayer.CharacterAdded:Connect(function(char)
	table.clear(savedCollisions)
	bindAntiSitCharacter(char)
	local hum = char:WaitForChild("Humanoid", 10)
	if hum then defaultWalkSpeed = hum.WalkSpeed end
	if States.NoClip then
		task.defer(function()
			if States.NoClip and not isKilled then saveCharacterCollisions(char) end
		end)
	end
	if States.Fly then task.defer(SetFly, true) end
	refreshTargetLabel()
end))

if LocalPlayer.Character then bindAntiSitCharacter(LocalPlayer.Character) end

local function addWinterCardStyle(frame, accent)
	if not frame or not frame.Parent then return end
	frame.BackgroundColor3 = Color3.fromRGB(28, 49, 73)
	frame.BorderSizePixel = 0
	frame.ClipsDescendants = true

	local corner = frame:FindFirstChildOfClass("UICorner")
	if not corner then
		corner = Instance.new("UICorner")
		corner.Parent = frame
	end
	corner.CornerRadius = UDim.new(0, 14)

	local gradient = frame:FindFirstChild("ONYX_WinterCardGradient")
	if not gradient then
		gradient = Instance.new("UIGradient")
		gradient.Name = "ONYX_WinterCardGradient"
		gradient.Parent = frame
	end
	gradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(91, 143, 184)),
		ColorSequenceKeypoint.new(0.48, Color3.fromRGB(47, 82, 119)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(23, 42, 66)),
	})
	gradient.Rotation = 90

	local stroke = frame:FindFirstChild("ONYX_WinterStroke")
	if not stroke then
		stroke = Instance.new("UIStroke")
		stroke.Name = "ONYX_WinterStroke"
		stroke.Parent = frame
	end
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.LineJoinMode = Enum.LineJoinMode.Round
	stroke.Thickness = 2
	stroke.Color = accent or Color3.fromRGB(130, 215, 255)
	stroke.Transparency = 0.05

	local strokeGradient = stroke:FindFirstChild("ONYX_StrokeGradient")
	if not strokeGradient then
		strokeGradient = Instance.new("UIGradient")
		strokeGradient.Name = "ONYX_StrokeGradient"
		strokeGradient.Parent = stroke
	end
	strokeGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(75, 155, 255)),
		ColorSequenceKeypoint.new(0.25, Color3.fromRGB(220, 249, 255)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(105, 205, 255)),
		ColorSequenceKeypoint.new(0.75, Color3.fromRGB(245, 253, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(75, 155, 255)),
	})
	table.insert(WinterUI.AnimatedStrokes, strokeGradient)
end

local function makeGuiSnow(frame, name, flakeCount, zIndex)
	if not frame or not frame.Parent then return end
	local old = frame:FindFirstChild(name)
	if old then old:Destroy() end

	local layer = Instance.new("Frame")
	layer.Name = name
	layer.Size = UDim2.fromScale(1, 1)
	layer.Position = UDim2.fromOffset(0, 0)
	layer.BackgroundTransparency = 1
	layer.BorderSizePixel = 0
	layer.ClipsDescendants = true
	layer.Active = false
	layer.Selectable = false
	layer.ZIndex = zIndex or 2
	layer.Parent = frame

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 14)
	corner.Parent = layer

	local snowRng = Random.new(os.clock() * 10000 % 100000 + flakeCount)
	local particles = {}

	for i = 1, flakeCount do
		local size = snowRng:NextNumber(2, 5.2)
		local flake = Instance.new("Frame")
		flake.Name = "Flake_" .. i
		flake.AnchorPoint = Vector2.new(0.5, 0.5)
		flake.Size = UDim2.fromOffset(size, size)
		flake.Position = UDim2.fromScale(snowRng:NextNumber(), snowRng:NextNumber())
		flake.BackgroundColor3 = Color3.fromRGB(238, 250, 255)
		flake.BackgroundTransparency = snowRng:NextNumber(0.15, 0.55)
		flake.BorderSizePixel = 0
		flake.Active = false
		flake.Selectable = false
		flake.ZIndex = layer.ZIndex
		flake.Parent = layer
		Instance.new("UICorner", flake).CornerRadius = UDim.new(1, 0)

		table.insert(particles, {
			Object = flake,
			X = flake.Position.X.Scale,
			Y = flake.Position.Y.Scale,
			Speed = snowRng:NextNumber(0.06, 0.16),
			Drift = snowRng:NextNumber(-0.02, 0.02),
			Sway = snowRng:NextNumber(0.008, 0.022),
			Phase = snowRng:NextNumber(0, math.pi * 2),
		})
	end

	table.insert(WinterUI.SnowLayers, { Layer = layer, Particles = particles })
end

local function styleWinterInterface()
	WinterUI.AnimatedStrokes = {}
	WinterUI.SnowLayers = {}

	if CaptchaFrame and CaptchaFrame.Parent then
		addWinterCardStyle(CaptchaFrame, Color3.fromRGB(125, 215, 255))
		makeGuiSnow(CaptchaFrame, "ONYX_CaptchaSnow", 32, 2)
	end
	if WelcomeFrame and WelcomeFrame.Parent then
		addWinterCardStyle(WelcomeFrame, Color3.fromRGB(170, 230, 255))
		makeGuiSnow(WelcomeFrame, "ONYX_WelcomeSnow", 26, 2)
	end
	if MainCanvas and MainCanvas.Parent then
		addWinterCardStyle(MainCanvas, Color3.fromRGB(125, 215, 255))
		makeGuiSnow(MainCanvas, "ONYX_PanelSnow", 42, 3)
	end

	for _, field in ipairs({ Input1, Input2 }) do
		if field and field.Parent then
			field.BackgroundColor3 = Color3.fromRGB(235, 245, 253)
			field.BackgroundTransparency = 0
			field.TextColor3 = Color3.fromRGB(18, 39, 61)
			field.PlaceholderColor3 = Color3.fromRGB(91, 116, 139)
			field.Font = Enum.Font.GothamMedium
			field.TextSize = 14
			field.ClearTextOnFocus = false
			field.ZIndex = 11

			local fieldStroke = field:FindFirstChild("ONYX_WinterFieldStroke")
			if not fieldStroke then
				fieldStroke = Instance.new("UIStroke")
				fieldStroke.Name = "ONYX_WinterFieldStroke"
				fieldStroke.Parent = field
			end
			fieldStroke.Color = Color3.fromRGB(137, 205, 245)
			fieldStroke.Thickness = 1
			fieldStroke.Transparency = 0.05
		end
	end

	for _, object in ipairs({ CapTitle, DisplayCap, Status, AvatarImg, WelText, StatusText, LoadingBarBack }) do
		if object and object.Parent then object.ZIndex = 11 end
	end
	if LoadingBarFill then LoadingBarFill.ZIndex = 12 end

	if CapTitle then
		CapTitle.Text = L("winter_cap_title")
		CapTitle.TextColor3 = Color3.fromRGB(245, 251, 255)
		CapTitle.Font = Enum.Font.GothamBold
	end
	if DisplayCap then DisplayCap.TextColor3 = Color3.fromRGB(195, 240, 255) end
	if Status then Status.TextColor3 = Color3.fromRGB(235, 245, 255) end
	if WelText then WelText.TextColor3 = Color3.fromRGB(235, 247, 255) end
	if StatusText then StatusText.TextColor3 = Color3.fromRGB(235, 246, 255) end

	if LoadingBarBack then
		LoadingBarBack.BackgroundColor3 = Color3.fromRGB(70, 100, 130)
		local fillGradient = LoadingBarFill:FindFirstChildOfClass("UIGradient")
		if not fillGradient then
			fillGradient = Instance.new("UIGradient")
			fillGradient.Parent = LoadingBarFill
		end
		fillGradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(75, 150, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 235, 255)),
		})
	end

	if Title then
		Title.Text = L("panel_title")
		Title.TextColor3 = Color3.fromRGB(220, 242, 255)
	end
	syncHeaderSnowButtons()

	for _, item in ipairs(MainCanvas:GetDescendants()) do
		if item:IsA("TextButton") and item ~= LeftSnowBtn and item ~= RightSnowBtn and not item:IsDescendantOf(LangMenu) then
			item.BackgroundColor3 = Color3.fromRGB(24, 46, 69)
			item.TextColor3 = Color3.fromRGB(232, 246, 255)
			item.AutoButtonColor = true
		elseif item:IsA("TextBox") and not item:IsDescendantOf(LangMenu) then
			item.TextColor3 = Color3.fromRGB(232, 246, 255)
		elseif item:IsA("TextLabel") and item ~= Title and not item:IsDescendantOf(LangMenu) then
			if item.TextColor3 == Color3.fromRGB(180, 180, 180) then
				item.TextColor3 = Color3.fromRGB(175, 207, 230)
			end
		end
	end

	refreshStepperStrokes()
	for _, entry in ipairs(ButtonRegistry) do refreshButtonStroke(entry) end
end

local function removeWinterInterfaceStyle()
	syncHeaderSnowButtons()
	resetSecretSequence()

	if SecretWorld.Stage > 0 then
		removeWinterWorld()
		SecretWorld.Stage = 0
	end

	for _, frame in ipairs({ CaptchaFrame, WelcomeFrame, MainCanvas }) do
		if frame and frame.Parent then
			for _, name in ipairs({
				"ONYX_WinterCardGradient",
				"ONYX_WinterStroke",
				"ONYX_WinterShadow",
				"ONYX_WinterAccent",
				"ONYX_CaptchaSnow",
				"ONYX_WelcomeSnow",
				"ONYX_PanelSnow",
			}) do
				local object = frame:FindFirstChild(name)
				if object then object:Destroy() end
			end
			frame.ClipsDescendants = false
		end
	end

	for _, field in ipairs({ Input1, Input2 }) do
		if field and field.Parent then
			field.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
			field.TextColor3 = Color3.fromRGB(255, 255, 255)
			field.PlaceholderColor3 = Color3.fromRGB(160, 160, 160)
			field.ZIndex = 11
			local fieldStroke = field:FindFirstChild("ONYX_WinterFieldStroke")
			if fieldStroke then fieldStroke:Destroy() end
		end
	end

	for _, object in ipairs({ CapTitle, DisplayCap, Status, AvatarImg, WelText, StatusText, LoadingBarBack }) do
		if object and object.Parent then object.ZIndex = 11 end
	end
	if LoadingBarFill then LoadingBarFill.ZIndex = 12 end

	if CaptchaFrame and CaptchaFrame.Parent then CaptchaFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 12) end
	if WelcomeFrame and WelcomeFrame.Parent then WelcomeFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10) end
	if MainCanvas and MainCanvas.Parent then MainCanvas.BackgroundColor3 = Color3.fromRGB(15, 15, 15) end

	if CapTitle then
		CapTitle.Text = L("cap_title")
		CapTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
	end
	if DisplayCap then DisplayCap.TextColor3 = Color3.fromRGB(0, 255, 180) end
	if Status then Status.TextColor3 = Color3.fromRGB(150, 150, 150) end
	if WelText then WelText.TextColor3 = Color3.fromRGB(255, 255, 255) end
	if StatusText then StatusText.TextColor3 = Color3.fromRGB(160, 160, 160) end
	if LoadingBarBack then LoadingBarBack.BackgroundColor3 = Color3.fromRGB(30, 30, 30) end
	if LoadingBarFill then
		local gradient = LoadingBarFill:FindFirstChildOfClass("UIGradient")
		if gradient then gradient:Destroy() end
	end

	if Title then
		Title.Text = L("panel_title")
		Title.TextColor3 = Color3.fromRGB(255, 255, 255)
	end

	for _, item in ipairs(MainCanvas:GetDescendants()) do
		if item:IsA("TextButton") and item ~= LeftSnowBtn and item ~= RightSnowBtn and not item:IsDescendantOf(LangMenu) then
			item.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
			item.TextColor3 = Color3.fromRGB(255, 255, 255)
		elseif item:IsA("TextBox") and not item:IsDescendantOf(LangMenu) then
			item.TextColor3 = Color3.fromRGB(220, 235, 245)
		elseif item:IsA("TextLabel") and item ~= Title and not item:IsDescendantOf(LangMenu) then
			if item.TextColor3 == Color3.fromRGB(175, 207, 230) then
				item.TextColor3 = Color3.fromRGB(180, 180, 180)
			end
		end
	end

	refreshStepperStrokes()
	for _, entry in ipairs(ButtonRegistry) do refreshButtonStroke(entry) end

	table.clear(WinterUI.AnimatedStrokes)
	table.clear(WinterUI.SnowLayers)
end

function setWinterUI(enabled)
	if WinterUI.Active == enabled then return end
	WinterUI.Active = enabled
	if enabled then
		styleWinterInterface()
		safeNotify("❄ ONYX WINTER", L("winter_on"), 4)
	else
		removeWinterInterfaceStyle()
		safeNotify("ONYX PANEL", L("winter_done"), 3)
	end
end

setWinterUI(winterDateActive())
