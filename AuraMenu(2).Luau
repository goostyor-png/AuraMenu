__AuraFixUtil = __AuraFixUtil or {}
local Players = game:GetService("Players")
local TS = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local MPS = game:GetService("MarketplaceService")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")
local GuiService = game:GetService("GuiService")
local TextService = game:GetService("TextService")
local TeleportService = game:GetService("TeleportService")
local Stats = game:GetService("Stats")
local okVU, VU = pcall(game.GetService,
    game,
    "VirtualUser")

local lp = Players.LocalPlayer
local pgui = lp:WaitForChild("PlayerGui")
local genv = (getgenv and getgenv()) or _G
if genv.AuraUnload then pcall(genv.AuraUnload) end
if pgui:FindFirstChild("AuraMenu") then pgui.AuraMenu:Destroy() end
if SoundService:FindFirstChild("AuraSound") then SoundService.AuraSound:Destroy() end
local oldUiSfx = SoundService:FindFirstChild("AuraUISFX")
if oldUiSfx then oldUiSfx:Destroy() end
for _, v in ipairs(Lighting:GetChildren()) do
    if v.Name == "AuraBlur" or v.Name == "AuraEnvBloom" or v.Name == "AuraEnvColor"
        or v.Name == "AuraEnvRays" or v.Name == "AuraEnvDOF" or v.Name == "AuraEnvAtmosphere"
        or v.Name == "AuraEnvSky" or v.Name == "AuraStudioColorGrade" or v.Name == "AuraStudioBloom"
        or v.Name == "AuraStudioBlur" or v.Name == "AuraStudioDepth" or v.Name == "AuraStudioRays" then
        pcall(function() v:Destroy() end)
    end
end
local oldAuraClouds = workspace:FindFirstChildOfClass("Terrain") and workspace.Terrain:FindFirstChild("AuraEnvClouds")
if oldAuraClouds then pcall(function() oldAuraClouds:Destroy() end) end
local oldAuraAmbient = workspace:FindFirstChild("AuraAmbientFX")
if oldAuraAmbient then pcall(function() oldAuraAmbient:Destroy() end) end

local WIN_W, WIN_H, TOP, SB = 420, 270, 36, 104
local WINDOW_DENSITY = .91
local EASE, DIR = Enum.EasingStyle, Enum.EasingDirection
local WHITE = Color3.new(1,
    1,
    1)
local C = {
	bg = Color3.fromRGB(13,
	    13,
	    20),
	    bar = Color3.fromRGB(19,
	    19,
	    28),
	    card = Color3.fromRGB(25,
	    25,
	    37),
	    card2 = Color3.fromRGB(38,
	    38,
	    55),
	    card3 = Color3.fromRGB(31,
	    31,
	    46),
	    border = Color3.fromRGB(73,
	    73,
	    104),
	    text = Color3.fromRGB(238,
	    238,
	    248),
	    sub = Color3.fromRGB(140,
	    140,
	    168),
	    off = Color3.fromRGB(52,
	    52,
	    72),
	    bad = Color3.fromRGB(255,
	    95,
	    105),
	    good = Color3.fromRGB(80,
	    225,
	    140),
	    warn = Color3.fromRGB(255,
	    190,
	    80),
	    softBlue = Color3.fromRGB(95,
	    180,
	    255),
}
local accent = Color3.fromRGB(130,
    100,
    255)
local themeId = "aura"
local themes = {
    aura = {
        name = "Aura Style",
        -- Deep blue-glass surfaces: intentionally brighter than the old near-black palette.
        bg = Color3.fromRGB(23, 30, 48),
        bar = Color3.fromRGB(32, 43, 65),
        card = Color3.fromRGB(42, 56, 83),
        card2 = Color3.fromRGB(55, 72, 104),
        card3 = Color3.fromRGB(48, 63, 91),
        border = Color3.fromRGB(112, 137, 180),
        text = Color3.fromRGB(247, 249, 255),
        sub = Color3.fromRGB(187, 202, 228),
        off = Color3.fromRGB(77, 95, 130),
        bad = Color3.fromRGB(255, 112, 133),
        good = Color3.fromRGB(112, 235, 190),
        warn = Color3.fromRGB(255, 205, 125),
        softBlue = Color3.fromRGB(128, 211, 255),
        accent = Color3.fromRGB(145, 137, 255),
    },
}
local accentReg, gradReg = {}, {}
local reg, conns, trReg, ctl = {}, {}, {}, {}
local rainbow, hue = false, 0
local lang = "English"
local cfg = {}

local EN = {
	["Музыка"] = "Music",
	    ["Эффекты"] = "Effects",
	    ["Визуал"] = "Visuals",
	    ["Разное"] = "Misc",
	    ["Настройки"] = "Settings",
	    ["Громкость звуков"] = "Sound volume",
	    ["ПЛЕЕР"] = "PLAYER",
	    ["Вставьте ID песни"] = "Paste song ID",
	    ["Играть"] = "Play",
	    ["Пауза"] = "Pause",
	    ["Стоп"] = "Stop",
	    ["-10с"] = "-10s",
	    ["+10с"] = "+10s",
	    ["Трек"] = "Track",
	    ["Повтор трека"] = "Repeat track",
	    ["СКОРОСТЬ И ТОНАЛЬНОСТЬ"] = "SPEED & PITCH",
	    ["Скорость"] = "Speed",
	    ["Менять тон со скоростью"] = "Pitch follows speed",
	    ["Тональность"] = "Pitch",
	    ["пт"] = "st",
	    ["ГРОМКОСТЬ"] = "VOLUME",
	    ["Усиление"] = "Gain",
	    ["Сбросить всё"] = "Reset all",
	    ["ПРЕСЕТЫ"] = "PRESETS",
	    ["Сброс"] = "Reset",
	    ["ЭКВАЛАЙЗЕР"] = "EQUALIZER",
	    ["Низкие"] = "Low",
	    ["Средние"] = "Mid",
	    ["Высокие"] = "High",
	    ["ПРОСТРАНСТВО"] = "SPACE",
	    ["Реверберация"] = "Reverb",
	    ["Эхо"] = "Echo",
	    ["Клуб"] = "Club",
	    ["Кино"] = "Cinematic",
	    ["Радио"] = "Radio",
	    ["Тёплый"] = "Warm",
	    ["Яркий звук"] = "Bright Sound",
	    ["Больше пространства"] = "Wide Space",
	    ["Эхо-задержка"] = "Echo delay",
	    ["Обратная связь эха"] = "Echo feedback",
	    ["Длина реверберации"] = "Reverb decay",
	    ["Сброс аудио"] = "Reset audio",
	    ["ВЫРАЗИТЕЛЬНОСТЬ ЗВУКА"] = "SOUND SHAPING",
	    ["НАСТРОЙКИ ПРОСТРАНСТВА"] = "SPACE SETTINGS",
	    ["ОТОБРАЖЕНИЕ"] = "DISPLAY",
	    ["Подсветка игроков"] = "Player highlight",
	    ["Скелет"] = "Skeleton",
	    ["Имена"] = "Names",
	    ["Дистанция"] = "Distance",
	    ["Дальность"] = "Range",
	    ["Стиль"] = "Style",
	    ["Контур"] = "Outline",
	    ["Заливка"] = "Fill",
	    ["Градиент"] = "Gradient",
	    ["ст."] = "studs",
	    ["ОБЩЕЕ"] = "GENERAL",
	    ["Анти-АФК"] = "Anti-AFK",
	    ["Показывать FPS"] = "Show FPS",
	    ["Авто-перезаход"] = "Auto rejoin",
	    ["Поле зрения"] = "Field of view",
	    ["Язык"] = "Language",
	    ["Сохранить конфиг"] = "Save config",
	    ["Загрузить конфиг"] = "Load config",
	    ["ЦВЕТ АКЦЕНТА"] = "ACCENT COLOR",
	    ["Оттенок"] = "Hue",
	    ["ОКНО"] = "WINDOW",
	    ["Прозрачность"] = "Transparency",
	    ["Размер меню"] = "Menu size",
	    ["Размытие фона"] = "Background blur",
    ["Звуки интерфейса"] = "UI sounds",
	    ["Сбросить позицию"] = "Reset position",
	    ["Выгрузить меню"] = "Unload menu",
	    ["Ничего не играет"] = "Nothing playing",
	    ["Введите ID и нажмите «Играть»"] = "Enter an ID and press Play",
	    ["Введите числовой ID"] = "Enter a numeric ID",
	    ["Загрузка..."] = "Loading...",
	    ["Играет"] = "Playing",
	    ["На паузе"] = "Paused",
	    ["Остановлено"] = "Stopped",
	    ["Трек закончился"] = "Track ended",
	    ["Ошибка"] = "Error",
	    ["Не загрузилось: ID закрыт или неверный"] = "Failed to load: ID is private or invalid",
	    ["Трек загружен"] = "Track loaded",
	    ["Не удалось загрузить ID"] = "Could not load ID",
	    ["Пресет: "] = "Preset: ",
	    ["Всё сброшено"] = "Everything reset",
	    ["Акцент изменён"] = "Accent changed",
	    ["Радужный режим"] = "Rainbow mode",
	    ["Радуга выключена"] = "Rainbow off",
	    ["Конфиг сохранён"] = "Config saved",
	    ["Сохранение недоступно"] = "Saving unavailable",
	    ["Конфиг загружен"] = "Config loaded",
	    ["Конфиг не найден"] = "Config not found",
	    ["Переподключение..."] = "Reconnecting...",
	    ["AURA загружено"] = "AURA loaded",
	    ["Найти"] = "Search",
	    ["Поиск..."] = "Searching...",
	    ["Введите хотя бы 2 символа"] = "Enter at least 2 characters",
	    ["Ничего не найдено"] = "No results found",
	    ["Поиск недоступен в этой среде"] = "Search is unavailable here; try an audio ID",
	    ["Пуск / пауза"] = "Play / Pause",
	    ["Ночной"] = "Night",
	    ["Замедленный"] = "Slowed",
	    ["Бас"] = "Bass",
	    ["Золотой час"] = "Golden Hour",
	    ["Ужас"] = "Horror",
	    ["Под водой"] = "Underwater",
	    ["Научная фантастика"] = "Sci-Fi",
	    ["Северное сияние"] = "Aurora",
	    ["Отключить эффекты"] = "Disable effects",
	    ["ВИЗУАЛЬНЫЕ ЭФФЕКТЫ"] = "VISUAL EFFECTS",
	    ["Мягкое свечение и цвет"] = "Soft bloom & color",
	    ["Интенсивность эффекта"] = "Effect intensity",
	    ["ПРЕСЕТЫ ОКРУЖЕНИЯ"] = "ENVIRONMENT PRESETS",
	    ["Толщина скелета"] = "Skeleton thickness",
	    ["Эффект сброшен"] = "Effect reset",
	    ["Активен эффект: "] = "Active effect: ",
	    ["ОЧЕРЕДЬ"] = "QUEUE",
	    ["Очередь пуста"] = "Queue is empty",
	    ["Очередь"] = "Queue",
	    ["В очереди"] = "In queue",
	    ["Очистить очередь"] = "Clear queue",
	    ["Добавить в очередь"] = "Add to queue",
	    ["Играть сейчас"] = "Play now",
	    ["Удалить"] = "Remove",
	    ["Автор неизвестен"] = "Unknown artist",
	    ["ВИЗУАЛЬНЫЙ ESP"] = "VISUAL ESP",
	    ["Рамка игрока"] = "Player box",
	    ["Полоса здоровья"] = "Health bar",
	    ["Трассеры"] = "Tracers",
	    ["Проверка команды"] = "Team check",
	    ["Здоровье в имени"] = "Health in label",
	    ["ЦВЕТ И ПЛАВНОСТЬ"] = "COLOR & SMOOTHNESS",
	    ["Плавность анимаций"] = "Animation smoothness",
	    ["Яркость ESP"] = "ESP brightness",
	    ["Размер подписей"] = "Label size",
	    ["Толщина рамки"] = "Box thickness",
	    ["ИНФОРМАЦИЯ О ПЛЕЕРЕ"] = "PLAYER INFO",
	    ["Треков в очереди"] = "Tracks queued",
	    ["Очередь обновлена"] = "Queue updated",
	    ["Добавлено в очередь"] = "Added to queue",
	    ["Авто-скрытие после выбора"] = "Auto-hide after starting playback",
	    ["Скорость анимаций"] = "Animation speed",
	    ["Сбросить конфиг"] = "Reset settings",
	    ["Всё включить"] = "Enable all",
	    ["Всё скрыть"] = "Hide all",
	    ["Уже в очереди"] = "Already queued",
	    ["Список очищен"] = "List cleared",
	    ["ОКРУЖЕНИЕ"] = "ENVIRONMENT",
	    ["Мягкое свечение"] = "Soft bloom",
	    ["Сила свечения"] = "Bloom strength",
	    ["Цветовой стиль"] = "Color style",
	    ["Солнечные лучи"] = "Sun rays",
	    ["Кино"] = "Cinematic",
	    ["Яркий"] = "Vivid",
	    ["Микшер"] = "Mixer",
	    ["Быстрые настройки"] = "Quick controls",
	    ["Тихо"] = "Quiet",
	    ["Обычный"] = "Normal",
	    ["Громко"] = "Loud",
	    ["Максимум"] = "Maximum",
	    ["Сменить трек"] = "Change track",
	    ["Отмена"] = "Cancel",
	    ["Включено"] = "Enabled",
	    ["Выключено"] = "Disabled",
	    ["БЫСТРЫЕ НАСТРОЙКИ"] = "QUICK SETTINGS",
	    ["ВИЗУАЛИЗАТОР"] = "VISUALIZER",
	    ["Пульсация акцента"] = "Accent pulse",
	    ["Авто-очередь"] = "Auto queue",
	    ["Исходный вид"] = "Original look",
	    ["Кинематограф"] = "Cinematic",
	    ["Неоновые сумерки"] = "Neon Dusk",
	    ["Лавандовый сон"] = "Lavender Dream",
	    ["Изумрудный туман"] = "Emerald Mist",
	    ["Кристальный лёд"] = "Crystal Ice",
	    ["Призматическая аврора"] = "Prismatic Aurora",
	    ["Эффекты окружения"] = "ENVIRONMENT EFFECTS",
	    ["Плавные переходы"] = "Smooth transitions",
	    ["Эффекты отключены"] = "Effects disabled",
	    ["Поиск недоступен в этой среде"] = "Search is unavailable in this client; enter an audio ID",
		    ["Помощь"] = "Help",
	    ["ESP"] = "ESP",
	    ["Напиши вопрос..."] = "Ask a question...",
	    ["Отправить"] = "Send",
		    ["Локально + веб-поиск"] = "Local + web lookup",
    ["Код / Luau"] = "Code / Luau",
    ["Помощь"] = "Help",
	    ["Спросить о функции"] = "Ask about a feature",
	    ["Примеры вопросов"] = "Example questions",
	    ["Очистить чат"] = "Clear chat",
	    ["Свернуть"] = "Minimize",
	    ["Закрыть"] = "Close",
}

local ES = {
    ["Музыка"]="Música",
        ["Эффекты"]="Efectos",
        ["Визуал"]="Visuales",
        ["Разное"]="Varios",
        ["Настройки"]="Ajustes",
        ["Громкость звуков"]="Volumen de sonidos",
        ["ПЛЕЕР"]="REPRODUCTOR",
        ["Вставьте ID песни"]="Introduce el ID de la canción",
        ["Играть"]="Reproducir",
        ["Пауза"]="Pausar",
        ["Стоп"]="Detener",
        ["-10с"]="-10 s",
        ["+10с"]="+10 s",
        ["Трек"]="Pista",
        ["Повтор трека"]="Repetir pista",
        ["СКОРОСТЬ И ТОНАЛЬНОСТЬ"]="VELOCIDAD Y TONO",
        ["Скорость"]="Velocidad",
        ["Менять тон со скоростью"]="Cambiar tono con la velocidad",
        ["Тональность"]="Tono",
        ["пт"]="st",
        ["ГРОМКОСТЬ"]="VOLUMEN",
        ["Усиление"]="Ganancia",
        ["Сбросить всё"]="Restablecer todo",
        ["ПРЕСЕТЫ"]="PREAJUSTES",
        ["Сброс"]="Restablecer",
        ["ЭКВАЛАЙЗЕР"]="ECUALIZADOR",
        ["Низкие"]="Graves",
        ["Средние"]="Medios",
        ["Высокие"]="Agudos",
        ["ПРОСТРАНСТВО"]="ESPACIO",
        ["Реверберация"]="Reverberación",
        ["Эхо"]="Eco",
        ["Клуб"]="Club",
        ["Кино"]="Cine",
        ["Радио"]="Radio",
        ["Тёплый"]="Cálido",
        ["Яркий звук"]="Sonido brillante",
        ["Больше пространства"]="Más amplitud",
        ["Эхо-задержка"]="Retardo del eco",
        ["Обратная связь эха"]="Realimentación del eco",
        ["Длина реверберации"]="Duración de reverberación",
        ["Сброс аудио"]="Restablecer audio",
        ["ВЫРАЗИТЕЛЬНОСТЬ ЗВУКА"]="MOLDEADO DEL SONIDO",
        ["НАСТРОЙКИ ПРОСТРАНСТВА"]="AJUSTES ESPACIALES",
        ["ОТОБРАЖЕНИЕ"]="VISUALIZACIÓN",
        ["Подсветка игроков"]="Resaltar jugadores",
        ["Скелет"]="Esqueleto",
        ["Имена"]="Nombres",
        ["Дистанция"]="Distancia",
        ["Дальность"]="Alcance",
        ["Стиль"]="Estilo",
        ["Контур"]="Contorno",
        ["Заливка"]="Relleno",
        ["Градиент"]="Degradado",
        ["ст."]="studs",
        ["ОБЩЕЕ"]="GENERAL",
        ["Анти-АФК"]="Anti-AFK",
        ["Показывать FPS"]="Mostrar FPS",
        ["Авто-перезаход"]="Reconexión automática",
        ["Поле зрения"]="Campo de visión",
        ["Язык"]="Idioma",
        ["Сохранить конфиг"]="Guardar configuración",
        ["Загрузить конфиг"]="Cargar configuración",
        ["ЦВЕТ АКЦЕНТА"]="COLOR DE ACENTO",
        ["Оттенок"]="Tono de color",
        ["ОКНО"]="VENTANA",
        ["Прозрачность"]="Transparencia",
        ["Размер меню"]="Tamaño del menú",
        ["Размытие фона"]="Desenfoque del fondo",
        ["Звуки интерфейса"]="Sonidos de interfaz",
        ["Сбросить позицию"]="Restablecer posición",
        ["Выгрузить меню"]="Cerrar menú",
        ["Ничего не играет"]="No se está reproduciendo nada",
        ["Введите ID и нажмите «Играть»"]="Introduce un ID y pulsa Reproducir",
        ["Введите числовой ID"]="Introduce un ID numérico",
        ["Загрузка..."]="Cargando...",
        ["Играет"]="Reproduciendo",
        ["На паузе"]="En pausa",
        ["Остановлено"]="Detenido",
        ["Трек закончился"]="La pista terminó",
        ["Ошибка"]="Error",
        ["Не загрузилось: ID закрыт или неверный"]="No se pudo cargar: ID privado o no válido",
        ["Трек загружен"]="Pista cargada",
        ["Не удалось загрузить ID"]="No se pudo cargar el ID",
        ["Пресет: "]="Preajuste: ",
        ["Всё сброшено"]="Todo restablecido",
        ["Акцент изменён"]="Acento cambiado",
        ["Радужный режим"]="Modo arcoíris",
        ["Радуга выключена"]="Arcoíris desactivado",
        ["Конфиг сохранён"]="Configuración guardada",
        ["Сохранение недоступно"]="Guardado no disponible",
        ["Конфиг загружен"]="Configuración cargada",
        ["Конфиг не найден"]="No se encontró la configuración",
        ["Переподключение..."]="Reconectando...",
        ["AURA загружено"]="AURA cargado",
        ["Найти"]="Buscar",
        ["Поиск..."]="Buscando...",
        ["Введите хотя бы 2 символа"]="Introduce al menos 2 caracteres",
        ["Ничего не найдено"]="No se encontraron resultados",
        ["Поиск недоступен в этой среде"]="La búsqueda no está disponible aquí; introduce un ID de audio",
        ["Пуск / пауза"]="Reproducir / pausar",
        ["Ночной"]="Nocturno",
        ["Замедленный"]="Ralentizado",
        ["Бас"]="Graves",
        ["Золотой час"]="Hora dorada",
        ["Ужас"]="Terror",
        ["Под водой"]="Bajo el agua",
        ["Научная фантастика"]="Ciencia ficción",
        ["Северное сияние"]="Aurora boreal",
        ["Отключить эффекты"]="Desactivar efectos",
        ["ВИЗУАЛЬНЫЕ ЭФФЕКТЫ"]="EFECTOS VISUALES",
        ["Мягкое свечение и цвет"]="Brillo suave y color",
        ["Интенсивность эффекта"]="Intensidad del efecto",
        ["ПРЕСЕТЫ ОКРУЖЕНИЯ"]="PREAJUSTES DEL ENTORNO",
        ["Толщина скелета"]="Grosor del esqueleto",
        ["Эффект сброшен"]="Efecto restablecido",
        ["Активен эффект: "]="Efecto activo: ",
        ["ОЧЕРЕДЬ"]="COLA",
        ["Очередь пуста"]="La cola está vacía",
        ["Очередь"]="Cola",
        ["В очереди"]="En la cola",
        ["Очистить очередь"]="Vaciar cola",
        ["Добавить в очередь"]="Añadir a la cola",
        ["Играть сейчас"]="Reproducir ahora",
        ["Удалить"]="Eliminar",
        ["Автор неизвестен"]="Artista desconocido",
        ["ВИЗУАЛЬНЫЙ ESP"]="ESP VISUAL",
        ["Рамка игрока"]="Caja del jugador",
        ["Полоса здоровья"]="Barra de salud",
        ["Трассеры"]="Trazadores",
        ["Проверка команды"]="Comprobar equipo",
        ["Здоровье в имени"]="Salud en la etiqueta",
        ["ЦВЕТ И ПЛАВНОСТЬ"]="COLOR Y SUAVIDAD",
        ["Плавность анимаций"]="Suavidad de animación",
        ["Яркость ESP"]="Brillo del ESP",
        ["Размер подписей"]="Tamaño de etiquetas",
        ["Толщина рамки"]="Grosor de caja",
        ["ИНФОРМАЦИЯ О ПЛЕЕРЕ"]="INFORMACIÓN DEL JUGADOR",
        ["Треков в очереди"]="Pistas en la cola",
        ["Очередь обновлена"]="Cola actualizada",
        ["Добавлено в очередь"]="Añadido a la cola",
        ["Авто-скрытие после выбора"]="Ocultar automáticamente al iniciar",
        ["Скорость анимаций"]="Velocidad de animación",
        ["Сбросить конфиг"]="Restablecer ajustes",
        ["Всё включить"]="Activar todo",
        ["Всё скрыть"]="Ocultar todo",
        ["Уже в очереди"]="Ya está en la cola",
        ["Список очищен"]="Lista vaciada",
        ["ОКРУЖЕНИЕ"]="ENTORNO",
        ["Мягкое свечение"]="Brillo suave",
        ["Сила свечения"]="Intensidad del brillo",
        ["Цветовой стиль"]="Estilo de color",
        ["Солнечные лучи"]="Rayos solares",
        ["Яркий"]="Intenso",
        ["Микшер"]="Mezclador",
        ["Быстрые настройки"]="Controles rápidos",
        ["Тихо"]="Bajo",
        ["Обычный"]="Normal",
        ["Громко"]="Alto",
        ["Максимум"]="Máximo",
        ["Сменить трек"]="Cambiar pista",
        ["Отмена"]="Cancelar",
        ["Включено"]="Activado",
        ["Выключено"]="Desactivado",
        ["БЫСТРЫЕ НАСТРОЙКИ"]="AJUSTES RÁPIDOS",
        ["ВИЗУАЛИЗАТОР"]="VISUALIZADOR",
        ["Пульсация акцента"]="Pulso del acento",
        ["Авто-очередь"]="Cola automática",
        ["Исходный вид"]="Aspecto original",
        ["Кинематограф"]="Cinematográfico",
        ["Неоновые сумерки"]="Crepúsculo neón",
        ["Лавандовый сон"]="Sueño lavanda",
        ["Изумрудный туман"]="Niebla esmeralda",
        ["Кристальный лёд"]="Hielo cristalino",
        ["Призматическая аврора"]="Aurora prismática",
        ["Эффекты окружения"]="EFECTOS DEL ENTORNO",
        ["Плавные переходы"]="Transiciones suaves",
        ["Эффекты отключены"]="Efectos desactivados",
        ["Сила реверберации"]="Intensidad de reverberación",
        ["Мягкий"]="Suave",
        ["Пики"]="Picos",
        ["Спектр"]="Espectro",
        ["Помощь"]="Ayuda",
        ["ESP"]="ESP",
        ["Напиши вопрос..."]="Escribe una pregunta...",
        ["Отправить"]="Enviar",
        ["Локально + веб-поиск"]="Modo local + búsqueda web",
        ["Код / Luau"]="Código / Luau",
        ["Спросить о функции"]="Pregunta por una función",
        ["Примеры вопросов"]="Ejemplos de preguntas",
        ["Очистить чат"]="Borrar chat",
        ["Свернуть"]="Minimizar",
        ["Закрыть"]="Cerrar",
}

do
    EN["Игрок"] = "Player"
    EN["RTX"] = "RTX"
    EN["RTX РЕЖИМЫ"] = "RTX MODES"
    EN["Режим RTX"] = "RTX mode"
    EN["Выкл"] = "Off"
    EN["Неон"] = "Neon"
    EN["Закат"] = "Sunset"
    EN["Кино RTX"] = "Cinema RTX"
    EN["Неон RTX"] = "Neon RTX"
    EN["Закат RTX"] = "Sunset RTX"
    EN["RTX выключен"] = "RTX off"
    EN["Сила RTX"] = "RTX strength"
    EN["Кино"] = "Cinema"
    EN["Аврора"] = "Aurora"
        EN["Сакура"] = "Sakura"
    EN["Roblox audio ID"] = "Roblox audio ID"; ES["Roblox audio ID"] = "ID de audio de Roblox"
    EN["Поиск по выбранному источнику"] = "Searching selected source"; ES["Поиск по выбранному источнику"] = "Buscando en la fuente seleccionada"
    EN["Локальный аудиофайл"] = "Local audio file"; ES["Локальный аудиофайл"] = "Archivo de audio local"
EN["Прям разнос"] = "Going hard"; ES["Прям разнос"] = "Está brutal"
EN["Качает норм"] = "Nice groove"; ES["Качает норм"] = "Buen ritmo"
EN["Мягкий звук"] = "Soft sound"; ES["Мягкий звук"] = "Sonido suave"
EN["Почти тишина"] = "Almost silent"; ES["Почти тишина"] = "Casi silencio"
EN["Бас прям жир"] = "Heavy bass"; ES["Бас прям жир"] = "Bajo potente"
EN["Бас ровный"] = "Steady bass"; ES["Бас ровный"] = "Bajo estable"
EN["Мало баса"] = "Light bass"; ES["Мало баса"] = "Poco bajo"
EN["Темп быстрый"] = "Fast tempo"; ES["Темп быстрый"] = "Ritmo rápido"
EN["Темп средний"] = "Mid tempo"; ES["Темп средний"] = "Ritmo medio"
EN["Темп медленный"] = "Slow tempo"; ES["Темп медленный"] = "Ritmo lento"
EN["Дроп пошёл"] = "Drop incoming"; ES["Дроп пошёл"] = "Viene el drop"
EN["Идёт разгон"] = "Building up"; ES["Идёт разгон"] = "Va subiendo"
EN["Ровный поток"] = "Steady flow"; ES["Ровный поток"] = "Flujo estable"
EN["Тёплый звук"] = "Warm sound"; ES["Тёплый звук"] = "Sonido cálido"
EN["Звук яркий"] = "Bright sound"; ES["Звук яркий"] = "Sonido brillante"
EN["Звук тёмный"] = "Dark sound"; ES["Звук тёмный"] = "Sonido oscuro"
EN["Бит мощный"] = "Strong beat"; ES["Бит мощный"] = "Ritmo fuerte"
EN["Бит мягкий"] = "Soft beat"; ES["Бит мягкий"] = "Ritmo suave"
EN["Всё меняется"] = "Keeps shifting"; ES["Всё меняется"] = "Todo cambia"

        EN["Аврора RTX"] = "Aurora RTX"
        EN["Сакура RTX"] = "Sakura RTX"
        EN["Реакция на музыку"] = "Music reactive"
    EN["Кино: автофокус, плёночное зерно, боке, блики."] = "Cinema: autofocus, film grain, bokeh, flares."
    EN["Неон: ночь, дождь, глитч, мокрые отражения."] = "Neon: night, rain, glitch, wet reflections."
    EN["Закат: золотой час, лучи, облака, искры."] = "Sunset: golden hour, rays, clouds, embers."
    EN["Аврора: северное сияние и звёзды."] = "Aurora: northern lights and stars."
        EN["Сакура: лепестки, мягкий розовый свет."] = "Sakura: petals and soft pink light."
        EN["ДЕТАЛИ КАРТИНКИ"] = "IMAGE DETAILS"
    EN["Кинолента (чёрные полосы)"] = "Letterbox bars"
    EN["Блики от солнца"] = "Sun lens flares"
    EN["Покачивание камеры"] = "Camera sway"
    EN["Оверлей эффектов"] = "Effects overlay"
    EN["Отражения материалов"] = "Material reflections"
    EN["О РЕЖИМАХ"] = "ABOUT MODES"
    EN["Кино: автофокус, плёночное зерно, анаморфные блики."] = "Cinema: autofocus, film grain, anamorphic flares."
    EN["Неон: ночь, дождь, мокрые отражения, молнии."] = "Neon: night, rain, wet reflections, lightning."
    EN["Закат: золотой час, лучи, облака, боке."] = "Sunset: golden hour, god rays, clouds, bokeh."
    EN["ПОЛЁТ"] = "FLIGHT"
    EN["Полёт (F)"] = "Fly (F)"
    EN["Скорость полёта"] = "Fly speed"
    EN["Плавность разгона"] = "Acceleration smoothness"
    EN["ДВИЖЕНИЕ"] = "MOVEMENT"
    EN["AURA.ME"] = "AURA.ME"
    EN["Орбы с лучами"] = "Linked orbs"
    EN["Нимб"] = "Halo"
    EN["Магический круг"] = "Magic circle"
    EN["Крылья света"] = "Light wings"
    EN["Частицы и свечение"] = "Particles & glow"
    EN["Следы рук и ног"] = "Limb trails"
    EN["Рябь от шагов"] = "Step ripples"
    EN["Интенсивность"] = "Intensity"
    EN["Скорость эффектов"] = "Effect speed"
    EN["Количество орбов"] = "Orb count"
    EN["Цвет эффектов"] = "Effect color"
    EN["Акцент"] = "Accent"
    EN["Градиент"] = "Gradient"
    EN["Радуга"] = "Rainbow"
    EN["Аккуратный"] = "Careful"
    EN["Плавный"] = "Smooth"
    EN["Обычный"] = "Normal"
    EN["Голова"] = "Head"
    EN["Тело"] = "Body"
    EN["Рука"] = "Arm"
    EN["Ноги"] = "Legs"
    EN["Рандом"] = "Random"
    EN["Скорость наводки"] = "Aim speed"
    EN["Куда попадать"] = "Hit target"
    EN["Радиус FOV"] = "FOV radius"
    EN["Сила помощи"] = "Assist strength"
    EN["Куда помогать"] = "Assist target"
    EN["Радиус помощи"] = "Assist radius"
    EN["ПРИЦЕЛ"] = "AIMING"
    EN["Дальность цели"] = "Target range"
    EN["Проверка стен"] = "Wall check"
    EN["Показывать круг FOV"] = "Show FOV circle"
    EN["Персонаж не найден"] = "Character not found"
    EN["Aura.Me включена"] = "Aura.Me enabled"
    EN["Уголки рамки"] = "Corner box"
    EN["Стрелки за экраном"] = "Off-screen arrows"
    EN["Точка головы"] = "Head ring"
    EN["Проверка видимости"] = "Visibility check"
    EN["Aimbot (B)"] = "Aimbot (B)"
    EN["Aim Assist (V)"] = "Aim Assist (V)"
    EN["Aura.Me (H)"] = "Aura.Me (H)"
    EN["Noclip (N)"] = "Noclip (N)"
    EN["Быстрые кнопки"] = "Quick buttons"
    EN["Полёт"] = "Fly"
    EN["Мягкий"] = "Soft"
    EN["Пики"] = "Peaks"
    EN["Спектр"] = "Spectrum"
    EN["Сила реверберации"] = "Reverb intensity"
    EN["ПОДСКАЗКИ УПРАВЛЕНИЯ"] = "CONTROLS"
    EN["ПК: F, N, B, V, H, Пробел, Ctrl"] = "PC: F, N, B, V, H, Space, Ctrl"
    EN["Телефон: кнопки слева и ▲ ▼ в полёте"] = "Phone: left buttons and ▲ ▼ while flying"
    EN["БИНДЫ"] = "KEYBINDS"
    EN["Следующий режим RTX"] = "Next RTX mode"
    EN["ESP вкл/выкл"] = "ESP on/off"
    EN["Следующая цель попадания"] = "Next hit target"
    EN["Полёт вверх"] = "Fly up"
    EN["Полёт вниз"] = "Fly down"
    EN["Aimbot по удержанию"] = "Aimbot hold key"
    EN["Открыть/закрыть меню"] = "Open/close menu"
    EN["Нет"] = "None"
    EN["Нажмите клавишу..."] = "Press a key..."
    EN["Нажми на кнопку, затем на клавишу. Backspace снимает бинд, Esc отменяет."] = "Click a button, then press a key. Backspace clears the bind, Esc cancels."
    EN["Сбросить бинды"] = "Reset binds"
    EN["Бинды сброшены"] = "Binds reset"
    EN["ПК: клавиши в Настройки → Бинды"] = "PC: keys in Settings → Keybinds"
    EN["Молнии между орбами"] = "Orb lightning"
    EN["Столб света"] = "Light pillar"
    EN["Двойная спираль"] = "Double helix"
    EN["Остаточные образы"] = "Afterimages"
    EN["Волны импульса"] = "Pulse waves"
    EN["Реакция на музыку"] = "Music reaction"
    EN["Aimbot по зажатой ПКМ"] = "Aimbot on right mouse hold (PC)"
    ES["БИНДЫ"] = "ATAJOS"
    ES["Следующий режим RTX"] = "Siguiente modo RTX"
    ES["ESP вкл/выкл"] = "ESP activar/desactivar"
    ES["Следующая цель попадания"] = "Siguiente zona de impacto"
    ES["Полёт вверх"] = "Volar arriba"
    ES["Полёт вниз"] = "Volar abajo"
    ES["Aimbot по удержанию"] = "Tecla de mantener Aimbot"
    ES["Открыть/закрыть меню"] = "Abrir/cerrar menú"
    ES["Нет"] = "Ninguno"
    ES["Нажмите клавишу..."] = "Pulsa una tecla..."
    ES["Нажми на кнопку, затем на клавишу. Backspace снимает бинд, Esc отменяет."] = "Pulsa un botón y luego una tecla. Retroceso borra el atajo, Esc cancela."
    ES["Сбросить бинды"] = "Restablecer atajos"
    ES["Бинды сброшены"] = "Atajos restablecidos"
    ES["ПК: клавиши в Настройки → Бинды"] = "PC: teclas en Ajustes → Atajos"
    ES["Молнии между орбами"] = "Rayos entre orbes"
    ES["Столб света"] = "Pilar de luz"
    ES["Двойная спираль"] = "Doble hélice"
    ES["Остаточные образы"] = "Imágenes residuales"
    ES["Волны импульса"] = "Ondas de pulso"
    ES["Реакция на музыку"] = "Reacción a la música"
    ES["ПОДСКАЗКИ УПРАВЛЕНИЯ"] = "CONTROLES"
    ES["ПК: F, N, B, V, H, Пробел, Ctrl"] = "PC: F, N, B, V, H, Espacio, Ctrl"
    ES["Телефон: кнопки слева и ▲ ▼ в полёте"] = "Móvil: botones a la izquierda y ▲ ▼ al volar"
    ES["Aimbot по зажатой ПКМ"] = "Aimbot con clic derecho mantenido (PC)"
    ES["Aura.Me включена"] = "Aura.Me activada"
    ES["RTX РЕЖИМЫ"] = "MODOS RTX"
    ES["RTX выключен"] = "RTX desactivado"
    ES["Аккуратный"] = "Cuidadoso"
    ES["Акцент"] = "Acento"
    ES["Блики от солнца"] = "Destellos del sol"
    ES["Выкл"] = "Apag."
    ES["Голова"] = "Cabeza"
    ES["ДВИЖЕНИЕ"] = "MOVIMIENTO"
    ES["ДЕТАЛИ КАРТИНКИ"] = "DETALLES DE IMAGEN"
    ES["Дальность цели"] = "Alcance del objetivo"
    ES["Закат"] = "Atardecer"
    ES["Закат RTX"] = "RTX Atardecer"
    ES["Закат: золотой час, лучи, облака, боке."] = "Atardecer: hora dorada, rayos, nubes, bokeh."
    ES["Игрок"] = "Jugador"
    ES["Интенсивность"] = "Intensidad"
    ES["Кино RTX"] = "RTX Cine"
    ES["Кино: автофокус, плёночное зерно, анаморфные блики."] = "Cine: autoenfoque, grano de película, destellos anamórficos."
    ES["Кинолента (чёрные полосы)"] = "Bandas de cine (negras)"
    ES["Количество орбов"] = "Número de orbes"
    ES["Крылья света"] = "Alas de luz"
    ES["Куда помогать"] = "Dónde ayudar"
    ES["Куда попадать"] = "Dónde apuntar"
    ES["Магический круг"] = "Círculo mágico"
    ES["Неон"] = "Neón"
    ES["Неон RTX"] = "RTX Neón"
    ES["Неон: ночь, дождь, мокрые отражения, молнии."] = "Neón: noche, lluvia, reflejos mojados, rayos."
    ES["Нимб"] = "Halo"
    ES["Ноги"] = "Piernas"
    ES["О РЕЖИМАХ"] = "SOBRE LOS MODOS"
    ES["Оверлей эффектов"] = "Capa de efectos"
    ES["Орбы с лучами"] = "Orbes con rayos"
    ES["Отражения материалов"] = "Reflejos de materiales"
    ES["ПОЛЁТ"] = "VUELO"
    ES["ПРИЦЕЛ"] = "PUNTERÍA"
    ES["Персонаж не найден"] = "Personaje no encontrado"
    ES["Плавность разгона"] = "Suavidad de aceleración"
    ES["Плавный"] = "Suave"
    ES["Показывать круг FOV"] = "Mostrar círculo FOV"
    ES["Покачивание камеры"] = "Balanceo de cámara"
    ES["Полёт (F)"] = "Volar (F)"
    ES["Проверка видимости"] = "Comprobar visibilidad"
    ES["Проверка стен"] = "Comprobar paredes"
    ES["Радиус FOV"] = "Radio FOV"
    ES["Радиус помощи"] = "Radio de ayuda"
    ES["Радуга"] = "Arcoíris"
    ES["Рандом"] = "Aleatorio"
    ES["Режим RTX"] = "Modo RTX"
    ES["Рука"] = "Brazo"
    ES["Рябь от шагов"] = "Ondas al caminar"
    ES["Сила RTX"] = "Fuerza RTX"
    ES["Кино"] = "Cine"
    ES["Аврора"] = "Aurora"
    ES["Сакура"] = "Sakura"
    ES["Аврора RTX"] = "RTX Aurora"
    ES["Сакура RTX"] = "RTX Sakura"
    ES["Реакция на музыку"] = "Reacción a la música"
    ES["Сила помощи"] = "Fuerza de ayuda"
    ES["Скорость наводки"] = "Velocidad de apuntado"
    ES["Скорость полёта"] = "Velocidad de vuelo"
    ES["Скорость эффектов"] = "Velocidad de efectos"
    ES["Следы рук и ног"] = "Estelas de manos y pies"
    ES["Стрелки за экраном"] = "Flechas fuera de pantalla"
    ES["Тело"] = "Cuerpo"
    ES["Точка головы"] = "Anillo de cabeza"
    ES["Уголки рамки"] = "Esquinas del cuadro"
    ES["Цвет эффектов"] = "Color de efectos"
    ES["Частицы и свечение"] = "Partículas y brillo"
    ES["Градиент"] = "Degradado"
    ES["Обычный"] = "Normal"
    ES["RTX"] = "RTX"
    ES["AURA.ME"] = "AURA.ME"
    ES["Aimbot (B)"] = "Aimbot (B)"
    ES["Aim Assist (V)"] = "Aim Assist (V)"
    ES["Aura.Me (H)"] = "Aura.Me (H)"
    ES["Noclip (N)"] = "Noclip (N)"
    ES["Быстрые кнопки"] = "Botones rápidos"
    ES["Полёт"] = "Vuelo"
    ES["Сила реверберации"] = "Intensidad de reverberación"

    EN["Бой"] = "Combat"; ES["Бой"] = "Combate"
    EN["Огонь"] = "Fire"; ES["Огонь"] = "Fuego"
    EN["Лёд"] = "Ice"; ES["Лёд"] = "Hielo"
    EN["Энергетический купол"] = "Energy dome"; ES["Энергетический купол"] = "Cúpula de energía"
    EN["Подсветка окружения"] = "Ambient light"; ES["Подсветка окружения"] = "Luz ambiental"
    EN["Звёздный дождь"] = "Star rain"; ES["Звёздный дождь"] = "Lluvia de estrellas"
    EN["Ударная волна при приземлении"] = "Landing shockwave"; ES["Ударная волна при приземлении"] = "Onda al aterrizar"
    EN["Моментальная наводка в голову"] = "Instant head snap"; ES["Моментальная наводка в голову"] = "Apuntado instantáneo a la cabeza"
    EN["FOV (ОБЩИЙ)"] = "FOV (SHARED)"; ES["FOV (ОБЩИЙ)"] = "FOV (COMPARTIDO)"
    EN["Мягкое сияние"] = "Soft glow"; ES["Мягкое сияние"] = "Resplandor suave"
    EN["Блеск воды"] = "Water shine"; ES["Блеск воды"] = "Brillo del agua"
    EN["Aura.Me"] = "Aura.Me"; ES["Aura.Me"] = "Aura.Me"
    EN["БЫСТРЫЙ ДОСТУП"] = "QUICK ACCESS"; ES["БЫСТРЫЙ ДОСТУП"] = "ACCESO RÁPIDO"
    EN["Скорость вверх/вниз"] = "Vertical speed"; ES["Скорость вверх/вниз"] = "Velocidad vertical"
    EN["Наклон тела в полёте"] = "Body tilt while flying"; ES["Наклон тела в полёте"] = "Inclinación al volar"
    EN["ЦЕЛЬ"] = "TARGET"; ES["ЦЕЛЬ"] = "OBJETIVO"
    EN["УПРАВЛЕНИЕ"] = "CONTROLS"; ES["УПРАВЛЕНИЕ"] = "CONTROLES"
    EN["Показывать метку цели"] = "Show target label"; ES["Показывать метку цели"] = "Mostrar etiqueta del objetivo"
    EN["Клавиши: Настройки → Бинды"] = "Keys: Settings → Binds"; ES["Клавиши: Настройки → Бинды"] = "Teclas: Ajustes → Binds"
    EN["ЭЛЕМЕНТЫ"] = "ELEMENTS"; ES["ЭЛЕМЕНТЫ"] = "ELEMENTOS"
    EN["ДЕТАЛИ"] = "DETAILS"; ES["ДЕТАЛИ"] = "DETALLES"
    EN["КАЧЕСТВО КАРТИНКИ"] = "IMAGE QUALITY"; ES["КАЧЕСТВО КАРТИНКИ"] = "CALIDAD DE IMAGEN"
    EN["Система"] = "System"; ES["Система"] = "Sistema"
    EN["КАМЕРА"] = "CAMERA"; ES["КАМЕРА"] = "CÁMARA"
    EN["Максимальное качество освещения (ПК)"] = "Future lighting (PC)"; ES["Максимальное качество освещения (ПК)"] = "Iluminación de máxima calidad (PC)"
    EN["Мягкие тени и небо"] = "Soft shadows & sky"; ES["Мягкие тени и небо"] = "Sombras suaves y cielo"
    EN["Свечение (Bloom)"] = "Glow (Bloom)"; ES["Свечение (Bloom)"] = "Brillo (Bloom)"
    EN["Цветокоррекция"] = "Color grading"; ES["Цветокоррекция"] = "Corrección de color"
    EN["Объёмная дымка"] = "Volumetric haze"; ES["Объёмная дымка"] = "Neblina volumétrica"
    EN["Глубина резкости"] = "Depth of field"; ES["Глубина резкости"] = "Profundidad de campo"

    EN["Онлайн"] = "Online"; ES["Онлайн"] = "En línea"
    EN["Графика"] = "Graphics"; ES["Графика"] = "Gráficos"
    EN["ОНЛАЙН-ПОИСК"] = "ONLINE SEARCH"; ES["ОНЛАЙН-ПОИСК"] = "BÚSQUEDA EN LÍNEA"
    EN["НАСТРОЙКИ ОНЛАЙН"] = "ONLINE SETTINGS"; ES["НАСТРОЙКИ ОНЛАЙН"] = "AJUSTES EN LÍNEA"
    EN["Название, исполнитель или ссылка"] = "Title, artist or link"; ES["Название, исполнитель или ссылка"] = "Título, artista o enlace"
    EN["Найти"] = "Search"; ES["Найти"] = "Buscar"
    EN["Введите запрос"] = "Enter a search"; ES["Введите запрос"] = "Escribe una búsqueda"
    EN["Поиск..."] = "Searching..."; ES["Поиск..."] = "Buscando..."
    EN["Найдено"] = "Found"; ES["Найдено"] = "Encontrado"
    EN["Скачиваю"] = "Downloading"; ES["Скачиваю"] = "Descargando"
    EN["Готово"] = "Done"; ES["Готово"] = "Listo"
    EN["превью"] = "preview"; ES["превью"] = "vista previa"
    EN["Не удалось скачать трек"] = "Could not download the track"; ES["Не удалось скачать трек"] = "No se pudo descargar la pista"
    EN["Не удалось сохранить файл"] = "Could not save the file"; ES["Не удалось сохранить файл"] = "No se pudo guardar el archivo"
    EN["Исполнитель не поддерживает HTTP-запросы"] = "This executor has no HTTP request support"; ES["Исполнитель не поддерживает HTTP-запросы"] = "Este ejecutor no admite solicitudes HTTP"
    EN["Ошибка поиска"] = "Search error"; ES["Ошибка поиска"] = "Error de búsqueda"
    EN["Deezer недоступен"] = "Deezer is unavailable"; ES["Deezer недоступен"] = "Deezer no disponible"
    EN["YouTube: публичные серверы поиска не отвечают, попробуйте позже или вставьте ссылку"] = "YouTube: public search servers are not responding, try later or paste a link"; ES["YouTube: публичные серверы поиска не отвечают, попробуйте позже или вставьте ссылку"] = "YouTube: los servidores de búsqueda no responden, prueba luego o pega un enlace"
    EN["Бас+"] = "Bass+"; ES["Бас+"] = "Graves+"
    EN["Slow + Space"] = "Slow + Space"; ES["Slow + Space"] = "Lento + Espacio"
    EN["Кино"] = "Cinematic"; ES["Кино"] = "Cine"
    EN["Сбросить пресет"] = "Reset preset"; ES["Сбросить пресет"] = "Restablecer preajuste"
    EN["Очистить кэш скачанных треков"] = "Clear downloaded track cache"; ES["Очистить кэш скачанных треков"] = "Borrar caché de pistas"
    EN["Кэш очищен"] = "Cache cleared"; ES["Кэш очищен"] = "Caché borrada"
end

do
    local translations = {
        ["AIM ASSIST"] = {"AIM ASSIST", "ASISTENCIA DE PUNTERÍA"},
        ["AIMBOT"] = {"AIMBOT", "AIMBOT"},
        ["AURA.ME"] = {"AURA.ME", "AURA.ME"},
        ["FOV (ОБЩИЙ)"] = {"FOV (SHARED)", "FOV (COMPARTIDO)"},
        ["RTX РЕЖИМЫ"] = {"RTX MODES", "MODOS RTX"},
        ["БЫСТРЫЙ ДОСТУП"] = {"QUICK ACCESS", "ACCESO RÁPIDO"},
        ["ДВИЖЕНИЕ"] = {"MOVEMENT", "MOVIMIENTO"},
        ["ДЕТАЛИ"] = {"DETAILS", "DETALLES"},
        ["ДЕТАЛИ КАРТИНКИ"] = {"IMAGE DETAILS", "DETALLES DE IMAGEN"},
        ["КАМЕРА"] = {"CAMERA", "CÁMARA"},
        ["КАЧЕСТВО КАРТИНКИ"] = {"IMAGE QUALITY", "CALIDAD DE IMAGEN"},
        ["О РЕЖИМАХ"] = {"ABOUT MODES", "SOBRE LOS MODOS"},
        ["ПОДСКАЗКИ УПРАВЛЕНИЯ"] = {"CONTROL TIPS", "AYUDA DE CONTROLES"},
        ["ПОЛЁТ"] = {"FLIGHT", "VUELO"},
        ["УПРАВЛЕНИЕ"] = {"CONTROLS", "CONTROLES"},
        ["ЦЕЛЬ"] = {"TARGET", "OBJETIVO"},
        ["ЭЛЕМЕНТЫ"] = {"ELEMENTS", "ELEMENTOS"},
        ["ЭФФЕКТЫ ОКРУЖЕНИЯ"] = {"ENVIRONMENT EFFECTS", "EFECTOS DEL ENTORNO"},
        ["Aim Assist"] = {"Aim Assist", "Asistencia de puntería"},
        ["Aimbot"] = {"Aimbot", "Aimbot"},
        ["Assist"] = {"Assist", "Asistencia"},
        ["Aura"] = {"Aura", "Aura"},
        ["Aimbot по зажатой ПКМ"] = {"Aimbot on right mouse hold (PC)", "Aimbot al mantener clic derecho (PC)"},
        ["Aura.Me"] = {"Aura.Me", "Aura.Me"},
        ["Future-освещение (ПК)"] = {"Future lighting (PC)", "Iluminación Future (PC)"},
        ["Noclip"] = {"Noclip", "Noclip"},
        ["Блеск воды"] = {"Water shine", "Brillo del agua"},
        ["Блики от солнца"] = {"Sun flares", "Destellos solares"},
        ["Волны импульса"] = {"Pulse waves", "Ondas de pulso"},
        ["Глубина резкости"] = {"Depth of field", "Profundidad de campo"},
        ["Двойная спираль"] = {"Double helix", "Doble hélice"},
        ["Звёздный дождь"] = {"Star rain", "Lluvia de estrellas"},
        ["Кинолента (чёрные полосы)"] = {"Letterbox bars", "Bandas cinematográficas"},
        ["Крылья света"] = {"Light wings", "Alas de luz"},
        ["Магический круг"] = {"Magic circle", "Círculo mágico"},
        ["Молнии между орбами"] = {"Lightning between orbs", "Rayos entre orbes"},
        ["Мягкие тени и небо"] = {"Soft shadows & sky", "Sombras suaves y cielo"},
        ["Мягкое сияние"] = {"Soft glow", "Resplandor suave"},
        ["Наклон тела в полёте"] = {"Body tilt while flying", "Inclinación al volar"},
        ["Нимб"] = {"Halo", "Halo"},
        ["Объёмная дымка"] = {"Volumetric haze", "Neblina volumétrica"},
        ["Оверлей эффектов"] = {"Effects overlay", "Capa de efectos"},
        ["Орбы с лучами"] = {"Linked orbs", "Orbes enlazados"},
        ["Остаточные образы"] = {"Afterimages", "Imágenes residuales"},
        ["Отражения материалов"] = {"Material reflections", "Reflejos de materiales"},
        ["Подсветка окружения"] = {"Ambient light", "Luz ambiental"},
        ["Показывать круг FOV"] = {"Show FOV circle", "Mostrar círculo FOV"},
        ["Показывать метку цели"] = {"Show target marker", "Mostrar marcador del objetivo"},
        ["Покачивание камеры"] = {"Camera sway", "Balanceo de cámara"},
        ["Полёт"] = {"Fly", "Volar"},
        ["Проверка видимости"] = {"Visibility check", "Comprobar visibilidad"},
        ["Проверка стен"] = {"Wall check", "Comprobar paredes"},
        ["Реакция на музыку"] = {"Music reaction", "Reacción a la música"},
        ["Рябь от шагов"] = {"Step ripples", "Ondas al caminar"},
        ["Свечение (Bloom)"] = {"Glow (Bloom)", "Brillo (Bloom)"},
        ["Следы рук и ног"] = {"Limb trails", "Estelas de extremidades"},
        ["Столб света"] = {"Light pillar", "Pilar de luz"},
        ["Стрелки за экраном"] = {"Off-screen arrows", "Flechas fuera de pantalla"},
        ["Точка головы"] = {"Head marker", "Marcador de cabeza"},
        ["Уголки рамки"] = {"Corner brackets", "Esquinas del marco"},
        ["Ударная волна при приземлении"] = {"Landing shockwave", "Onda de choque al aterrizar"},
        ["Цветокоррекция"] = {"Color grading", "Corrección de color"},
        ["Частицы и свечение"] = {"Particles & glow", "Partículas y brillo"},
        ["Энергетический купол"] = {"Energy dome", "Cúpula de energía"},
        ["Дальность цели"] = {"Target range", "Alcance del objetivo"},
        ["Интенсивность"] = {"Intensity", "Intensidad"},
        ["Количество орбов"] = {"Orb count", "Número de orbes"},
        ["Плавность разгона"] = {"Acceleration smoothness", "Suavidad de aceleración"},
        ["Радиус FOV"] = {"FOV radius", "Radio FOV"},
        ["Сила RTX"] = {"RTX strength", "Intensidad RTX"},
        ["Сила реверберации"] = {"Reverb intensity", "Intensidad de reverberación"},
        ["Скорость вверх/вниз"] = {"Vertical speed", "Velocidad vertical"},
        ["Скорость полёта"] = {"Flight speed", "Velocidad de vuelo"},
        ["Скорость эффектов"] = {"Effect speed", "Velocidad de efectos"},
        ["Куда помогать"] = {"Assist target", "Objetivo de asistencia"},
        ["Режим RTX"] = {"RTX mode", "Modo RTX"},
        ["Сила помощи"] = {"Assist strength", "Fuerza de asistencia"},
        ["Цвет эффектов"] = {"Effect color", "Color de efectos"},
        ["Сбросить бинды"] = {"Reset keybinds", "Restablecer atajos"},
        ["БИНДЫ"] = {"KEYBINDS", "ATAJOS"},
        ["Клавиши: Настройки → Бинды"] = {"Keys: Settings → Keybinds", "Teclas: Ajustes → Atajos"},
        ["Моментальная наводка в голову"] = {"Instant head tracking", "Seguimiento instantáneo a la cabeza"},
        ["Нажми на кнопку, затем на клавишу. Backspace снимает бинд, Esc отменяет."] = {"Select a bind, then press a key. Backspace clears it; Esc cancels.", "Selecciona un atajo y pulsa una tecla. Retroceso lo borra; Esc cancela."},
        ["ПК: клавиши в Настройки → Бинды"] = {"PC: keys in Settings → Keybinds", "PC: teclas en Ajustes → Atajos"},
        ["Телефон: ▲ ▼ появляются справа во время полёта"] = {"Phone: ▲ ▼ appear on the right while flying", "Móvil: ▲ ▼ aparecen a la derecha al volar"},
        ["Welcome to AURA"] = {"Welcome to AURA", "Te damos la bienvenida a AURA"},
        ["A calmer, cleaner control space."] = {"A calmer, cleaner control space.", "Un espacio de control más limpio y tranquilo."},
        ["Choose your experience"] = {"Choose your experience", "Elige tu experiencia"},
        ["SAFE VERSION"] = {"SAFE VERSION", "VERSIÓN SEGURA"},
        ["A focused set of music, effects and visual customization. No ESP, aim tools or movement exploits."] = {"A focused set of music, effects and visual customization. No ESP, aim tools or movement exploits.", "Música, efectos y personalización visual. Sin ESP, asistencia de apuntado ni modificaciones de movimiento."},
        ["FULL VERSION"] = {"FULL VERSION", "VERSIÓN COMPLETA"},
        ["All available tabs and features, including advanced player and combat tools."] = {"All available tabs and features, including advanced player and combat tools.", "Todas las pestañas y funciones, incluidas las herramientas avanzadas de jugador y combate."},
        ["CONTINUE SAFE"] = {"CONTINUE SAFE", "CONTINUAR EN MODO SEGURO"},
        ["CONTINUE FULL"] = {"CONTINUE FULL", "CONTINUAR EN MODO COMPLETO"},
        ["Your choice is saved in the local config."] = {"Your choice is saved in the local config.", "Tu elección se guarda en la configuración local."},
        ["Loading interface"] = {"Loading interface", "Cargando interfaz"},
        ["AURA / INTERFACE"] = {"AURA / INTERFACE", "AURA / INTERFAZ"},
        ["AIM ASSIST"] = {"AIM ASSIST", "ASISTENCIA DE PUNTERÍA"},
        ["AIMBOT"] = {"AIMBOT", "AIMBOT"},
        ["ЭФФЕКТЫ ОКРУЖЕНИЯ"] = {"ENVIRONMENT EFFECTS", "EFECTOS DEL ENTORNO"},
        ["Aim Assist"] = {"Aim Assist", "Asistencia de puntería"},
        ["Aimbot"] = {"Aimbot", "Aimbot"},
        ["Аудио недоступно: ID закрыт или неверный"] = {"Audio unavailable: ID is private or invalid", "Audio no disponible: ID privado o no válido"},
        ["В папке нет аудиофайлов"] = {"No audio files found in this folder", "No se encontraron archivos de audio en esta carpeta"},
        ["Введите ID или выберите файл"] = {"Enter an ID or choose a file", "Introduce un ID o elige un archivo"},
        ["Введите название настройки или функции"] = {"Enter a setting or feature name", "Introduce el nombre de un ajuste o función"},
        ["Метаданные не найдены"] = {"No metadata found", "No se encontraron metadatos"},
        ["Найдено"] = {"Found", "Encontrados"},
        ["Не удалось воспроизвести файл"] = {"Could not play this file", "No se pudo reproducir este archivo"},
        ["Не удалось открыть локальный файл"] = {"Could not open local file", "No se pudo abrir el archivo local"},
        ["Ожидание трека"] = {"Waiting for track", "Esperando la pista"},
        ["Ошибка загрузки"] = {"Loading error", "Error de carga"},
        ["Ошибка запуска аудио"] = {"Audio playback error", "Error al iniciar el audio"},
        ["Ошибка локального ресурса"] = {"Local asset error", "Error del recurso local"},
        ["Папка Delta/workspace · поддерживаются MP3 / OGG / WAV / FLAC"] = {"Delta/workspace folder · MP3 / OGG / WAV / FLAC supported", "Carpeta Delta/workspace · compatibles MP3 / OGG / WAV / FLAC"},
        ["Путь к папке"] = {"Folder path", "Ruta de la carpeta"},
        ["Ничего не найдено"] = {"No matches found", "No se encontraron coincidencias"},
        ["Поиск информации о треке..."] = {"Looking up track information...", "Buscando información de la pista..."},
        ["Поиск по меню..."] = {"Search the menu...", "Buscar en el menú..."},
        ["Формат не поддержан или файл недоступен"] = {"Unsupported format or file unavailable", "Formato no compatible o archivo no disponible"},
        ["Этот исполнитель не поддерживает локальные аудиофайлы"] = {"This executor does not support local audio files", "Este ejecutor no admite archivos de audio locales"},
        ["Телефон: ▲ ▼ появляются справа во время полёта"] = {"Phone: ▲ ▼ appear on the right while flying", "Móvil: ▲ ▼ aparecen a la derecha al volar"},
        ["01  /  RECOMMENDED"] = {"01  /  RECOMMENDED", "01  /  RECOMENDADO"},
        ["02  /  UNRESTRICTED"] = {"02  /  UNRESTRICTED", "02  /  SIN RESTRICCIONES"},
    }
    for key, values in pairs(translations) do
        EN[key] = values[1]
        ES[key] = values[2]
    end
end

local RU = {
    ["Welcome to AURA"] = "Добро пожаловать в AURA",
    ["A calmer, cleaner control space."] = "Минималистичное пространство для управления.",
    ["Choose your experience"] = "Выберите режим работы",
    ["SAFE VERSION"] = "БЕЗОПАСНАЯ ВЕРСИЯ",
    ["A focused set of music, effects and visual customization. No ESP, aim tools or movement exploits."] = "Музыка, эффекты и косметические настройки. Без ESP, прицеливания и читов на передвижение.",
    ["FULL VERSION"] = "ПОЛНАЯ ВЕРСИЯ",
    ["All available tabs and features, including advanced player and combat tools."] = "Все вкладки и функции, включая расширенные инструменты игрока и боя.",
    ["01  /  RECOMMENDED"] = "01  /  РЕКОМЕНДУЕМ",
    ["02  /  UNRESTRICTED"] = "02  /  БЕЗ ОГРАНИЧЕНИЙ",
    ["Your choice is saved in the local config."] = "Ваш выбор сохранится в локальном конфиге.",
    ["Loading interface"] = "Загрузка интерфейса",
    ["Aim Assist"] = "Помощь при прицеливании",
    ["Aimbot"] = "Аимбот",
    ["Assist"] = "Помощь",
    ["Aura"] = "Аура",
    ["Noclip"] = "Прохождение сквозь стены",
    ["Путь к папке"] = "Путь к папке",
    ["Ничего не найдено"] = "Ничего не найдено",
}

EN["EMBER / HEAT"] = "EMBER / HEAT"; RU["EMBER / HEAT"] = "ЖАР / УГОЛЬЯ"; ES["EMBER / HEAT"] = "BRASA / CALOR"
EN["SOFT / BLOOM"] = "SOFT / BLOOM"; RU["SOFT / BLOOM"] = "НЕЖНОСТЬ / ЦВЕТЕНИЕ"; ES["SOFT / BLOOM"] = "SUAVE / FLORACIÓN"
EN["FROST / AURORA"] = "FROST / AURORA"; RU["FROST / AURORA"] = "ЛЁД / СИЯНИЕ"; ES["FROST / AURORA"] = "HIELO / AURORA"
EN["SUN / GOLD"] = "SUN / GOLD"; RU["SUN / GOLD"] = "СОЛНЦЕ / ЗОЛОТО"; ES["SUN / GOLD"] = "SOL / DORADO"
EN["NEON / FLOW"] = "NEON / FLOW"; RU["NEON / FLOW"] = "НЕОН / ПОТОК"; ES["NEON / FLOW"] = "NEÓN / FLUJO"
EN["Aura Style"] = "Aura Style"; RU["Aura Style"] = "Стиль Aura"; ES["Aura Style"] = "Estilo Aura"
EN["RELEASE NOTES"] = "RELEASE NOTES"; RU["RELEASE NOTES"] = "ОБНОВЛЕНИЯ"; ES["RELEASE NOTES"] = "NOVEDADES"
EN["There will be something here in the future"] = "There will be something here in the future"; RU["There will be something here in the future"] = "Здесь в будущем появится информация."; ES["There will be something here in the future"] = "Aquí aparecerá información en el futuro."
EN["VERSION"] = "VERSION"; RU["VERSION"] = "ВЕРСИЯ"; ES["VERSION"] = "VERSIÓN"
EN["RELEASED"] = "RELEASED"; RU["RELEASED"] = "ВЫПУЩЕНО"; ES["RELEASED"] = "PUBLICADO"
EN["NEW"] = "NEW"; RU["NEW"] = "НОВОЕ"; ES["NEW"] = "NUEVO"
EN["01  /  RELEASE"] = "01  /  RELEASE"; RU["01  /  RELEASE"] = "01  /  ВЫПУСК"; ES["01  /  RELEASE"] = "01  /  LANZAMIENTO"
EN["TRACK ANALYSIS"] = "TRACK ANALYSIS"; RU["TRACK ANALYSIS"] = "АНАЛИЗ ТРЕКА"; ES["TRACK ANALYSIS"] = "ANÁLISIS DE PISTA"
EN["Waiting for a track"] = "Waiting for a track"; RU["Waiting for a track"] = "Ожидание трека"; ES["Waiting for a track"] = "Esperando una pista"
EN["Analyzing full track"] = "Analyzing full track"; RU["Analyzing full track"] = "Полный анализ трека"; ES["Analyzing full track"] = "Analizando la pista completa"
EN["Full track analyzed"] = "Full track analyzed"; RU["Full track analyzed"] = "Трек полностью проанализирован"; ES["Full track analyzed"] = "Análisis completo"
EN["Live signal only"] = "Live signal only"; RU["Live signal only"] = "Только анализ сигнала"; ES["Live signal only"] = "Solo análisis de señal"
EN["Live spectrum only"] = "Live spectrum only"; RU["Live spectrum only"] = "Только живой спектр"; ES["Live spectrum only"] = "Solo espectro en vivo"
EN["Calm"] = "Calm"; RU["Calm"] = "Спокойный"; ES["Calm"] = "Tranquilo"
EN["Balanced"] = "Balanced"; RU["Balanced"] = "Сбалансированный"; ES["Balanced"] = "Equilibrado"
EN["Intense"] = "Intense"; RU["Intense"] = "Энергичный"; ES["Intense"] = "Intenso"
EN["Bright"] = "Bright"; RU["Bright"] = "Яркий"; ES["Bright"] = "Brillante"
EN["Dark"] = "Dark"; RU["Dark"] = "Тёмный"; ES["Dark"] = "Oscuro"
EN["Warm"] = "Warm"; RU["Warm"] = "Тёплый"; ES["Warm"] = "Cálido"
EN["Drop"] = "Drop"; RU["Drop"] = "Дроп"; ES["Drop"] = "Drop"
EN["Build-up"] = "Build-up"; RU["Build-up"] = "Нарастание"; ES["Build-up"] = "Crescendo"
EN["Energy"] = "Energy"; RU["Energy"] = "Энергия"; ES["Energy"] = "Energía"
EN["LOW"] = "LOW"; RU["LOW"] = "НИЗ"; ES["LOW"] = "GRAVE"
EN["MID"] = "MID"; RU["MID"] = "СРЕД"; ES["MID"] = "MEDIO"
EN["HIGH"] = "HIGH"; RU["HIGH"] = "ВЕРХ"; ES["HIGH"] = "AGUDO"
EN["BPM"] = "BPM"; RU["BPM"] = "BPM"; ES["BPM"] = "BPM"
EN["LIVE SPECTRUM"] = "LIVE SPECTRUM"; RU["LIVE SPECTRUM"] = "СПЕКТР В РЕАЛЬНОМ ВРЕМЕНИ"; ES["LIVE SPECTRUM"] = "ESPECTRO EN VIVO"
EN["LEVEL RESPONSE"] = "LEVEL RESPONSE"; RU["LEVEL RESPONSE"] = "РЕАКЦИЯ НА ГРОМКОСТЬ"; ES["LEVEL RESPONSE"] = "RESPUESTA DE NIVEL"

EN["WIDGETS"] = "WIDGETS"; RU["WIDGETS"] = "ВИДЖЕТЫ"; ES["WIDGETS"] = "WIDGETS"
EN["AURA / YOUR SPACE"] = "AURA / YOUR SPACE"; RU["AURA / YOUR SPACE"] = "AURA / ТВОЁ ПРОСТРАНСТВО"; ES["AURA / YOUR SPACE"] = "AURA / TU ESPACIO"
EN["AURA Identity"] = "AURA Identity"; RU["AURA Identity"] = "Идентичность AURA"; ES["AURA Identity"] = "Identidad AURA"
EN["AURA Signal Found"] = "AURA Signal Found"; RU["AURA Signal Found"] = "Сигнал AURA найден"; ES["AURA Signal Found"] = "Señal AURA encontrada"
EN["You found a little secret. Welcome to the quiet side of AURA."] = "You found a little secret. Welcome to the quiet side of AURA."; RU["You found a little secret. Welcome to the quiet side of AURA."] = "Ты нашёл маленький секрет. Добро пожаловать на тихую сторону AURA."; ES["You found a little secret. Welcome to the quiet side of AURA."] = "Encontraste un pequeño secreto. Bienvenido al lado tranquilo de AURA."
EN["Afterglow Unlocked"] = "Afterglow Unlocked"; RU["Afterglow Unlocked"] = "Скрытый режим найден"; ES["Afterglow Unlocked"] = "Resplandor secreto desbloqueado"
EN["A little extra light, just for those who notice the details."] = "A little extra light, just for those who notice the details."; RU["A little extra light, just for those who notice the details."] = "Немного дополнительного света — для тех, кто замечает детали."; ES["A little extra light, just for those who notice the details."] = "Un poco de luz extra para quienes notan los detalles."
EN["LOCAL TIME"] = "LOCAL TIME"; RU["LOCAL TIME"] = "МЕСТНОЕ ВРЕМЯ"; ES["LOCAL TIME"] = "HORA LOCAL"
EN["NOW PLAYING"] = "NOW PLAYING"; RU["NOW PLAYING"] = "СЕЙЧАС ИГРАЕТ"; ES["NOW PLAYING"] = "REPRODUCIENDO"
EN["PERFORMANCE"] = "PERFORMANCE"; RU["PERFORMANCE"] = "ПРОИЗВОДИТЕЛЬНОСТЬ"; ES["PERFORMANCE"] = "RENDIMIENTO"
EN["ACTIVE THEME"] = "ACTIVE THEME"; RU["ACTIVE THEME"] = "ТЕКУЩАЯ ТЕМА"; ES["ACTIVE THEME"] = "TEMA ACTUAL"
EN["SESSION"] = "SESSION"; RU["SESSION"] = "СЕАНС"; ES["SESSION"] = "SESIÓN"
EN["DEVICE CLOCK"] = "DEVICE CLOCK"; RU["DEVICE CLOCK"] = "ЧАСЫ УСТРОЙСТВА"; ES["DEVICE CLOCK"] = "RELOJ DEL DISPOSITIVO"
EN["TRACK STATUS"] = "TRACK STATUS"; RU["TRACK STATUS"] = "СОСТОЯНИЕ ТРЕКА"; ES["TRACK STATUS"] = "ESTADO DE LA PISTA"
EN["FPS / NETWORK"] = "FPS / NETWORK"; RU["FPS / NETWORK"] = "FPS / СЕТЬ"; ES["FPS / RED"] = "FPS / RED"
EN["CURRENT APPEARANCE"] = "CURRENT APPEARANCE"; RU["CURRENT APPEARANCE"] = "ТЕКУЩЕЕ ОФОРМЛЕНИЕ"; ES["CURRENT APPEARANCE"] = "ASPECTO ACTUAL"
EN["SAFE EXPERIENCE"] = "SAFE EXPERIENCE"; RU["SAFE EXPERIENCE"] = "БЕЗОПАСНЫЙ РЕЖИМ"; ES["SAFE EXPERIENCE"] = "MODO SEGURO"
EN["FULL EXPERIENCE"] = "FULL EXPERIENCE"; RU["FULL EXPERIENCE"] = "ПОЛНЫЙ РЕЖИМ"; ES["FULL EXPERIENCE"] = "MODO COMPLETO"
EN["TIME SINCE LAUNCH"] = "TIME SINCE LAUNCH"; RU["TIME SINCE LAUNCH"] = "ВРЕМЯ С ЗАПУСКА"; ES["TIME SINCE LAUNCH"] = "TIEMPO DESDE EL INICIO"
EN["ADD WIDGET"] = "ADD WIDGET"; RU["ADD WIDGET"] = "ДОБАВИТЬ ВИДЖЕТ"; ES["ADD WIDGET"] = "AÑADIR WIDGET"
EN["DONE"] = "DONE"; RU["DONE"] = "ГОТОВО"; ES["DONE"] = "LISTO"
EN["Choose widgets for your dashboard"] = "Choose widgets for your dashboard"; RU["Choose widgets for your dashboard"] = "Выбери виджеты для своей панели"; ES["Choose widgets for your dashboard"] = "Elige widgets para tu panel"
EN["All widgets are already visible"] = "All widgets are already visible"; RU["All widgets are already visible"] = "Все виджеты уже отображаются"; ES["All widgets are already visible"] = "Todos los widgets ya están visibles"
EN["Nothing playing"] = "Nothing playing"; RU["Nothing playing"] = "Ничего не играет"; ES["Nothing playing"] = "Nada se está reproduciendo"
EN["PLAYING"] = "PLAYING"; RU["PLAYING"] = "ВОСПРОИЗВЕДЕНИЕ"; ES["PLAYING"] = "REPRODUCIENDO"
EN["PAUSED"] = "PAUSED"; RU["PAUSED"] = "ПАУЗА"; ES["PAUSED"] = "EN PAUSA"
EN["STOPPED"] = "STOPPED"; RU["STOPPED"] = "ОСТАНОВЛЕНО"; ES["STOPPED"] = "DETENIDO"
EN["SAFE"] = "SAFE"; RU["SAFE"] = "БЕЗОПАСНЫЙ"; ES["SAFE"] = "SEGURO"
EN["FULL"] = "FULL"; RU["FULL"] = "ПОЛНЫЙ"; ES["FULL"] = "COMPLETO"
EN["AURA / PERSONAL SPACE"] = "AURA / PERSONAL SPACE"; RU["AURA / PERSONAL SPACE"] = "AURA / ЛИЧНОЕ ПРОСТРАНСТВО"; ES["AURA / PERSONAL SPACE"] = "AURA / ESPACIO PERSONAL"
EN["AURA signature"] = "AURA signature"; RU["AURA signature"] = "Фирменный звук AURA"; ES["AURA signature"] = "Firma sonora de AURA"

do
    local function add(ru, en, es)
        if EN[ru] == nil then EN[ru] = en end
        if ES[ru] == nil then ES[ru] = es end
    end
    add("ПРЕСЕТЫ", "PRESETS", "PREAJUSTES")
    add("ПЕРСОНАЛЬНЫЕ РЕКОМЕНДАЦИИ", "PERSONALIZED RECOMMENDATIONS", "RECOMENDACIONES PERSONALIZADAS")
    add("Пока нет истории прослушивания — включи несколько треков.", "No listening history yet — play a few tracks first.", "Aún no hay historial: reproduce algunas canciones.")
    add(" треков в профиле · ", " tracks in profile · ", " pistas en el perfil · ")
    add("профиль собирается", "profile is still building", "el perfil aún se está creando")
    add("Подобрать", "Recommend", "Recomendar")
    add("Сбросить профиль", "Reset profile", "Restablecer perfil")
    add("Анализирую историю и ищу похожих исполнителей...", "Analyzing your listening history and finding similar artists...", "Analizando tu historial y buscando artistas similares...")
    add("Не удалось получить похожие треки. Проверь HTTP-доступ и попробуй ещё раз.", "Could not retrieve similar tracks. Check HTTP access and try again.", "No se pudieron obtener canciones similares. Comprueba el acceso HTTP e inténtalo de nuevo.")
    add("Рекомендации пока недоступны", "Recommendations are currently unavailable", "Las recomendaciones no están disponibles ahora")
    add("Сначала прослушай несколько треков, чтобы собрать музыкальный профиль", "Play a few tracks first to build your music profile", "Reproduce algunas canciones para crear tu perfil musical")
    add("Не удалось обновить превью трека", "Could not refresh the track preview", "No se pudo actualizar la vista previa de la canción")
    add("Ранее подобрано", "Previously recommended", "Recomendado anteriormente")
    add("Восстановлены прошлые рекомендации · ", "Previous recommendations restored · ", "Recomendaciones anteriores restauradas · ")
    add("недавно", "recently", "recientemente")
    add(" ч назад", " h ago", " h atrás")
    add("Подобрано ", "Found ", "Encontradas ")
    add(" треков по истории прослушивания.", " tracks based on your listening history.", " canciones según tu historial de escucha.")
    add("похож на ", "similar to ", "similar a ")
    add("Для рекомендаций нужен HTTP-доступ", "Recommendations require HTTP access", "Las recomendaciones requieren acceso HTTP")
    add("РЕАКЦИЯ НА СОСТОЯНИЕ", "STATE REACTIVITY", "REACCIÓN AL ESTADO")
    add("Адаптация к движениям", "Adapt to movement", "Adaptación al movimiento")
    add("Профиль прослушивания очищен.", "Listening profile cleared.", "Perfil de escucha borrado.")
    add("Сила реакции", "Reaction strength", "Intensidad de reacción")
    add("ПОИСК", "SEARCH", "BUSCAR")
    add("ТЕКСТ", "LYRICS", "LETRA")
    add("Ищем текст песни...", "Looking for lyrics...", "Buscando la letra...")
    add("ТЕКСТ ГОТОВ", "LYRICS READY", "LETRA LISTA")
    add("ЗАГРУЗКА ТЕКСТА", "LOADING LYRICS", "CARGANDO LETRA")
    add("ТЕКСТ НЕ НАЙДЕН", "LYRICS NOT FOUND", "LETRA NO ENCONTRADA")
    add("Песня или исполнитель — название", "Artist — title", "Artista — título")
    add("Предыдущая строка", "Previous line", "Línea anterior")
    add("Плавные анимации", "Smooth animations", "Animaciones suaves")
    add("Текст найден — готов к синхронизации", "Lyrics found — ready to sync", "Letra encontrada — lista para sincronizar")
    add("Текст пока не найден", "Lyrics not found yet", "Todavía no se encontró la letra")
    add("Не удалось загрузить песню", "Song download failed", "Falló la descarga de la canción")
    add("Введите название песни", "Enter a song title", "Escribe el título de la canción")
    add("ОШИБКА", "ERROR", "ERROR")
    add("Неизвестный исполнитель", "Unknown artist", "Artista desconocido")
    add("Текст песни не найден", "Lyrics not found", "No se encontró la letra")
    add("Попробуйте другую версию трека", "Try another version of the track", "Prueba otra versión de la canción")
    add("Текст готов", "Lyrics ready", "Letra lista")
    add("ПРИМЕРНО", "ESTIMATED", "APROX.")
    add("НЕТ ТАЙМКОДОВ", "NO TIMESTAMPS", "SIN MARCAS DE TIEMPO")
    add("Найдены слова, но у этого источника нет точных таймкодов", "Lyrics found, but this source has no precise timestamps", "Letra encontrada, pero esta fuente no tiene marcas de tiempo precisas")
    add("Примерная синхронизация", "Approximate timing", "Sincronización aproximada")
    add("Аврора", "Aurora", "Aurora")
    add("Сакура", "Sakura", "Sakura")
    add("Активен эффект: ", "Active effect: ", "Efecto activo: ")
    add("Кино: оптика, автофокус, боке и мягкие блики.", "Cinematic: optics, autofocus, bokeh and soft flares.", "Cine: óptica, enfoque automático, bokeh y destellos suaves.")
    add("Неон: дождь, мокрые отражения и цветные контуры.", "Neon: rain, wet reflections and colored outlines.", "Neón: lluvia, reflejos húmedos y contornos de color.")
    add("Закат: тёплые лучи, облака и парящие искры.", "Sunset: warm rays, clouds and floating sparks.", "Atardecer: rayos cálidos, nubes y chispas flotantes.")
    add("Аврора: экранные переливы северного сияния, мягкое свечение и мерцающие звёзды.", "Aurora: on-screen northern-light ribbons, soft glow and twinkling stars.", "Aurora: cintas de aurora en pantalla, brillo suave y estrellas centelleantes.")
    add("Сакура: нежная розовая цветокоррекция, мягкое боке и падающие экранные лепестки.", "Sakura: soft pink color grading, gentle bokeh and falling on-screen petals.", "Sakura: tonos rosados suaves, bokeh delicado y pétalos cayendo en pantalla.")
    add("Лёгкая оптимизация RTX", "Light RTX optimization", "Optimización ligera de RTX")
    add("ЭКВАЛАЙЗЕР", "EQUALIZER", "ECUALIZADOR")
    add("ДИНАМИКА", "DYNAMICS", "DINÁMICA")
    add("РЕВЕРБЕРАЦИЯ", "REVERB", "REVERBERACIÓN")
    add("ЭХО", "ECHO", "ECO")
    add("МОДУЛЯЦИЯ", "MODULATION", "MODULACIÓN")
    add("РИТМ И ДВИЖЕНИЕ", "RHYTHM & MOTION", "RITMO Y MOVIMIENTO")
    add("ЭФФЕКТЫ НА ЛЕТУ", "LIVE EFFECTS", "EFECTOS EN VIVO")
    add("ИСКАЖЕНИЕ И ВЫСОТА", "DISTORTION & PITCH", "DISTORSIÓN Y TONO")
    add("ОНЛАЙН-ПОИСК", "ONLINE SEARCH", "BÚSQUEDA EN LÍNEA")
    add("НАСТРОЙКИ ОНЛАЙН", "ONLINE SETTINGS", "AJUSTES EN LÍNEA")
    add("ОЧЕРЕДЬ", "QUEUE", "COLA")
    add("Низкие", "Low", "Graves")
    add("Средние", "Mid", "Medios")
    add("Высокие", "High", "Agudos")
    add("Суб-бас", "Sub bass", "Sub-graves")
    add("Присутствие", "Presence", "Presencia")
    add("Воздух", "Air", "Aire")
    add("Авто-баланс громкости", "Auto level balance", "Balance de volumen automático")
    add("Компрессор", "Compressor", "Compresor")
    add("Порог", "Threshold", "Umbral")
    add("Степень сжатия", "Ratio", "Relación")
    add("Атака", "Attack", "Ataque")
    add("Восстановление", "Release", "Liberación")
    add("Усиление после", "Makeup gain", "Ganancia de salida")
    add("Лимитер", "Limiter", "Limitador")
    add("Порог лимитера", "Limiter threshold", "Umbral del limitador")
    add("Гармоники (тепло)", "Harmonics (warmth)", "Armónicos (calidez)")
    add("Насыщение", "Saturation", "Saturación")
    add("Тип помещения", "Room type", "Tipo de sala")
    add("Комната", "Room", "Sala")
    add("Зал", "Hall", "Salón")
    add("Пластина", "Plate", "Placa")
    add("Собор", "Cathedral", "Catedral")
    add("Реверберация", "Reverb", "Reverberación")
    add("Длина реверберации", "Reverb decay", "Duración de la reverberación")
    add("Сила реверберации", "Reverb level", "Nivel de reverberación")
    add("Сухой сигнал", "Dry signal", "Señal seca")
    add("Плотность", "Density", "Densidad")
    add("Рассеивание", "Diffusion", "Difusión")
    add("Эхо", "Echo", "Eco")
    add("Эхо-задержка", "Echo delay", "Retardo del eco")
    add("Обратная связь эха", "Echo feedback", "Realimentación del eco")
    add("Сухой сигнал эха", "Echo dry signal", "Señal seca del eco")
    add("Громкость эха", "Echo level", "Nivel del eco")
    add("Эхо по BPM", "Echo synced to BPM", "Eco sincronizado con BPM")
    add("Доля такта", "Note value", "Valor de nota")
    add("Хорус", "Chorus", "Coro")
    add("Скорость", "Rate", "Velocidad")
    add("Глубина", "Depth", "Profundidad")
    add("Микс", "Mix", "Mezcla")
    add("Ансамбль", "Ensemble", "Ensemble")
    add("Микс ансамбля", "Ensemble mix", "Mezcla del ensemble")
    add("Фленджер", "Flanger", "Flanger")
    add("Тремоло", "Tremolo", "Trémolo")
    add("Частота", "Frequency", "Frecuencia")
    add("Скважность", "Duty", "Ciclo de trabajo")
    add("Вибрато", "Vibrato", "Vibrato")
    add("Скорость вибрато", "Vibrato rate", "Velocidad del vibrato")
    add("Глубина вибрато", "Vibrato depth", "Profundidad del vibrato")
    add("Плавание ленты", "Tape wobble", "Oscilación de cinta")
    add("Сайдчейн-памп", "Sidechain pump", "Bombeo sidechain")
    add("Глубина пампа", "Pump depth", "Profundidad del bombeo")
    add("Памп по BPM", "Pump synced to BPM", "Bombeo sincronizado con BPM")
    add("Доля пампа", "Pump note value", "Valor del bombeo")
    add("Частота пампа", "Pump rate", "Frecuencia del bombeo")
    add("Транс-гейт", "Trance gate", "Trance gate")
    add("Глубина гейта", "Gate depth", "Profundidad del gate")
    add("Открытие гейта", "Gate open time", "Apertura del gate")
    add("Гейт по BPM", "Gate synced to BPM", "Gate sincronizado con BPM")
    add("Доля гейта", "Gate note value", "Valor del gate")
    add("Частота гейта", "Gate rate", "Frecuencia del gate")
    add("Авто-вау", "Auto wah", "Auto wah")
    add("Скорость вау", "Wah rate", "Velocidad del wah")
    add("Центр вау", "Wah center", "Centro del wah")
    add("Размах вау", "Wah range", "Rango del wah")
    add("Резкость вау", "Wah peak", "Pico del wah")
    add("Свип фильтра", "Filter sweep", "Barrido de filtro")
    add("Скорость свипа", "Sweep rate", "Velocidad del barrido")
    add("Срез свипа", "Sweep cutoff", "Corte del barrido")
    add("Глубина свипа", "Sweep depth", "Profundidad del barrido")
    add("Тормоз ленты", "Tape stop", "Freno de cinta")
    add("Разгон ленты", "Tape start", "Arranque de cinta")
    add("Райзер", "Riser", "Riser")
    add("Искажение", "Distortion", "Distorsión")
    add("Уровень искажения", "Distortion level", "Nivel de distorsión")
    add("Тонкая высота", "Fine pitch", "Tono fino")
    add("Студия", "Studio", "Estudio")
    add("Бас-буст", "Bass boost", "Refuerzo de graves")
    add("Клуб", "Club", "Club")
    add("Концерт", "Concert", "Concierto")
    add("Телефон", "Phone", "Teléfono")
    add("Радио FM", "FM radio", "Radio FM")
    add("Подводный", "Underwater", "Submarino")
    add("Космос", "Space", "Espacio")
    add("Лампа", "Tube", "Válvulas")
    add("Вокал", "Vocal", "Voz")
    add("Винил", "Vinyl", "Vinilo")
    add("Ночной драйв", "Night drive", "Conducción nocturna")
    add("Вау-свип", "Wah sweep", "Barrido wah")
    add("Сброс", "Reset", "Restablecer")
    add("Пресет: ", "Preset: ", "Preajuste: ")
    add("Всё сброшено", "Everything reset", "Todo restablecido")
    add("YouTube: конвертация...", "YouTube: converting...", "YouTube: convirtiendo...")
    add("YouTube: поиск не отвечает, попробуйте позже или вставьте ссылку", "YouTube: search is not responding, try later or paste a link", "YouTube: la búsqueda no responde, prueba luego o pega un enlace")
    add("Deezer недоступен", "Deezer is unavailable", "Deezer no disponible")
    add("Источники ищут музыку отдельно; полные версии сверяются по длительности", "Each source works on its own, with no substitution from other sites", "Cada fuente funciona por separado, sin sustitución por otros sitios")
    add("Ошибка поиска", "Search error", "Error de búsqueda")
    add("YouTube: ищу трек в других источниках...", "YouTube: looking for the track in other sources...", "YouTube: buscando la pista en otras fuentes...")
    add("Ничего не найдено", "Nothing found", "No se encontró nada")
    add("Очистить кэш скачанных треков", "Clear downloaded track cache", "Borrar caché de pistas descargadas")
    add("Метаданные не найдены", "Metadata not found", "Metadatos no encontrados")
    add("Deezer: загружаю превью...", "Deezer: downloading preview...", "Deezer: descargando vista previa...")
    add("Deezer: полная версия не найдена, запускаю превью", "Deezer: full version not found; playing the preview", "Deezer: no se encontró la versión completa; se reproduce la vista previa")
    add("Deezer: превью не загрузилось, попробуйте ещё раз", "Deezer: preview failed to load; try again", "Deezer: no se pudo cargar la vista previa; inténtalo de nuevo")
    add("Deezer: HTTP ", "Deezer: HTTP ", "Deezer: HTTP ")
    add("YT Music: публичные конвертеры сейчас недоступны", "YT Music: public converters are currently unavailable", "YT Music: los convertidores públicos no están disponibles")
    add("YT Music: поиск временно недоступен", "YT Music: search is temporarily unavailable", "YT Music: la búsqueda no está disponible temporalmente")
    add("YT Music: конвертация...", "YT Music: converting...", "YT Music: convirtiendo...")
    add("Deezer: обновляю ссылку и загружаю аудио...", "Deezer: refreshing the preview link and downloading audio...", "Deezer: actualizando el enlace de vista previa y descargando audio...")
    add("Deezer: ищу полную версию через YT Music...", "Deezer: looking for a full-length match on YT Music...", "Deezer: buscando una versión completa en YT Music...")
    add("Deezer: превью не загрузилось, попробуйте повторить поиск", "Deezer: preview could not be loaded; try searching again", "Deezer: no se pudo cargar la vista previa; vuelve a buscar")
    add("Deezer HTTP error: ", "Deezer HTTP error: ", "Error HTTP de Deezer: ")
    add("Ищем текст песни...", "Looking for lyrics...", "Buscando la letra...")
    add("Сакура: розовое свечение, мягкое боке и плавно падающие лепестки поверх картинки.", "Sakura: pink glow, soft bokeh and gently falling screen-space petals.", "Sakura: brillo rosa, bokeh suave y pétalos que caen suavemente sobre la imagen.")
end

EN["LYRICS"] = "LYRICS"; RU["LYRICS"] = "ТЕКСТ"; ES["LYRICS"] = "LETRA"
EN["SEARCH"] = "SEARCH"; RU["SEARCH"] = "ПОИСК"; ES["SEARCH"] = "BUSCAR"
EN["СТУДИЯ ПОСТОБРАБОТКИ"] = "POST-PROCESSING STUDIO"; ES["СТУДИЯ ПОСТОБРАБОТКИ"] = "ESTUDIO DE POSTPROCESADO"
EN["Плавающая панель управления"] = "Floating control panel"; ES["Плавающая панель управления"] = "Panel de control flotante"
EN["Включить постобработку"] = "Enable post-processing"; ES["Включить постобработку"] = "Activar postprocesado"
EN["Цветокоррекция"] = "Color grading"; ES["Цветокоррекция"] = "Corrección de color"
EN["Свечение"] = "Bloom"; ES["Свечение"] = "Resplandor"
EN["Глубина резкости"] = "Depth of field"; ES["Глубина резкости"] = "Profundidad de campo"
EN["Мягкое размытие"] = "Soft blur"; ES["Мягкое размытие"] = "Desenfoque suave"
EN["Солнечные лучи"] = "Sun rays"; ES["Солнечные лучи"] = "Rayos solares"
EN["Виньетка"] = "Vignette"; ES["Виньетка"] = "Viñeta"
EN["Готовые стили"] = "LOOK PRESETS"; ES["Готовые стили"] = "ESTILOS PREDEFINIDOS"
EN["Стандарт"] = "Natural"; ES["Стандарт"] = "Natural"
EN["Кино"] = "Cinema"; ES["Кино"] = "Cine"
EN["Тёплый"] = "Warm"; ES["Тёплый"] = "Cálido"
EN["Мечта"] = "Dream"; ES["Мечта"] = "Sueño"
EN["Общая интенсивность"] = "Overall intensity"; ES["Общая интенсивность"] = "Intensidad general"
EN["Насыщенность"] = "Saturation"; ES["Насыщенность"] = "Saturación"
EN["Контраст"] = "Contrast"; ES["Контраст"] = "Contraste"
EN["Яркость"] = "Brightness"; ES["Яркость"] = "Brillo"
EN["Теплота оттенка"] = "Color temperature"; ES["Теплота оттенка"] = "Temperatura de color"
EN["Сила свечения"] = "Bloom intensity"; ES["Сила свечения"] = "Intensidad de resplandor"
EN["Размер свечения"] = "Bloom size"; ES["Размер свечения"] = "Tamaño de resplandor"
EN["Порог свечения"] = "Bloom threshold"; ES["Порог свечения"] = "Umbral de resplandor"
EN["Сила глубины резкости"] = "Depth of field strength"; ES["Сила глубины резкости"] = "Intensidad de profundidad"
EN["Дистанция фокуса"] = "Focus distance"; ES["Дистанция фокуса"] = "Distancia de enfoque"
EN["Зона резкости"] = "Focus range"; ES["Зона резкости"] = "Rango de enfoque"
EN["Сила размытия"] = "Blur strength"; ES["Сила размытия"] = "Intensidad de desenfoque"
EN["Сила солнечных лучей"] = "Sun ray intensity"; ES["Сила солнечных лучей"] = "Intensidad de rayos"
EN["Сила виньетки"] = "Vignette strength"; ES["Сила виньетки"] = "Intensidad de viñeta"
EN["Эффекты работают отдельным слоем и не добавляют объекты в игровой мир."] = "Effects run as a separate post-processing layer and add no objects to the game world."; ES["Эффекты работают отдельным слоем и не добавляют объекты в игровой мир."] = "Los efectos funcionan como una capa independiente y no añaden objetos al mundo del juego."
EN["ПЛАВАЮЩЕЕ УПРАВЛЕНИЕ"] = "FLOATING CONTROLS"; ES["ПЛАВАЮЩЕЕ УПРАВЛЕНИЕ"] = "CONTROLES FLOTANTES"
EN["Панель появится поверх игры. Перетаскивай её за верхнюю часть."] = "The panel floats above the game. Drag it by the header."; ES["Панель появится поверх игры. Перетаскивай её за верхнюю часть."] = "El panel flota sobre el juego. Arrástralo desde el encabezado."
EN["Постобработка выключена"] = "Post-processing disabled"; ES["Постобработка выключена"] = "Postprocesado desactivado"
EN["Постобработка включена"] = "Post-processing enabled"; ES["Постобработка включена"] = "Postprocesado activado"
EN["Стиль применён"] = "Look applied"; ES["Стиль применён"] = "Estilo aplicado"
EN["Панель управления"] = "Control panel"; ES["Панель управления"] = "Panel de control"
EN["Панель скрыта"] = "Control panel hidden"; ES["Панель скрыта"] = "Panel de control oculta"
EN["Панель показана"] = "Control panel shown"; ES["Панель показана"] = "Panel de control visible"

do -- дополнительные переводы
    local function add(ru, en, es) EN[ru], ES[ru] = EN[ru] or en, ES[ru] or es end
    add("КЭШ", "CACHE", "CACHÉ"); add("Ждём трек", "Waiting for a track", "Esperando una pista")
    add("Плавный переход между треками", "Smooth track transitions", "Transición suave entre pistas")
    add("Запоминать последний трек", "Remember last track", "Recordar la última pista")
    add("3D ЛИРИКА В МИРЕ", "3D WORLD LYRICS", "LETRAS 3D EN EL MUNDO")
    add("Лирика в мире", "World lyrics", "Letras en el mundo")
    add("Показать пример", "Show preview", "Ver ejemplo")
    add("Сначала включи «Лирика в мире»", "Turn on “World lyrics” first", "Activa primero «Letras en el mundo»")
    add("Это пример строки прямо в мире", "This is a sample line in the world", "Esta es una línea de ejemplo en el mundo")
    add("Подойди ближе и пройди сквозь слова", "Come closer and walk through the words", "Acércate y atraviesa las palabras")
    add("Как в моде", "Like the mod", "Como el mod")
    add("Шрифт", "Font", "Fuente")
    add("Пиксель", "Pixel", "Píxel")
    add("Код", "Code", "Código")
    add("Жирный", "Bold", "Gruesa")
    add("Цвет", "Color", "Color")
    add("Белый", "White", "Blanco")
    add("Появление", "Entrance", "Aparición")
    add("Фейд", "Fade", "Fundido")
    add("Снизу", "Rise", "Subir")
    add("Поп", "Pop", "Pop")
    add("Печать", "Typing", "Teclear")
    add("Дождь", "Drop", "Lluvia")
    add("Поворот", "Facing", "Giro")
    add("За камерой", "Follow", "Seguir")
    add("На месте", "Fixed", "Fijo")
    add("Полный", "Full", "Total")
    add("Размер букв", "Letter size", "Tamaño de letra")
    add("ст.", "st.", "st.")
    add("с", "s", "s")
    add("Расстояние", "Distance", "Distancia")
    add("Высота", "Height", "Altura")
    add("Разброс в стороны", "Side spread", "Dispersión lateral")
    add("Ширина строки", "Line width", "Ancho de línea")
    add("Длительность появления", "Entrance duration", "Duración de aparición")
    add("Время жизни строки", "Line lifetime", "Duración de la línea")
    add("Старые строки в мире", "Old lines kept", "Líneas anteriores visibles")
    add("Прозрачность текста", "Text transparency", "Transparencia del texto")
    add("Наклон", "Tilt", "Inclinación")
    add("Покачивание", "Floating", "Flotación")
    add("Тень как в Minecraft", "Minecraft-style shadow", "Sombra estilo Minecraft")
    add("Караоке-подсветка слов", "Karaoke word highlight", "Resaltado karaoke")
    add("Слова по очереди", "Word-by-word reveal", "Palabra por palabra")
    add("Пульсация под бас", "Bass pulse", "Pulso con el bajo")
    add("Искры при появлении", "Sparks on entrance", "Chispas al aparecer")
    add("Видно сквозь стены", "Visible through walls", "Visible a través de paredes")
    add("Примерная синхронизация", "Approximate sync", "Sincronización aproximada")
    add("ТЕКСТ И ПОИСК", "LYRICS AND SEARCH", "LETRA Y BÚSQUEDA")
    add("Песня или исполнитель — название", "Song, or artist - title", "Canción, o artista - título")
    add("Найти текст", "Find lyrics", "Buscar letra")
    add("Сдвиг текста", "Lyrics offset", "Desfase de la letra")
    add("Включи песню", "Play a song", "Reproduce una canción")
    add("Ищем текст песни...", "Looking for lyrics...", "Buscando la letra...")
    add("Текст из файла", "Lyrics from file", "Letra del archivo")
    add("Не удалось прочитать файл текста", "Could not read the lyrics file", "No se pudo leer el archivo de letra")
    add("Найдены слова, но у этого источника нет точных таймкодов", "Lyrics found, but without precise timestamps", "Letra encontrada, pero sin marcas de tiempo")
    add("ТЕКСТ НЕ НАЙДЕН", "LYRICS NOT FOUND", "LETRA NO ENCONTRADA")
    add("ПРИМЕРНО", "APPROXIMATE", "APROXIMADO")
    add("ТЕКСТ ГОТОВ", "LYRICS READY", "LETRA LISTA")
    add("Текст пока не найден", "Lyrics not found yet", "Aún no se encontró la letra")
    add("Не удалось загрузить песню", "Could not load the song", "No se pudo cargar la canción")
    add("Введите название песни", "Enter a song title", "Escribe el título de la canción")
    add("МОЯ МУЗЫКА", "MY MUSIC", "MI MÚSICA")
    add("Положи песню и текст с тем же названием в Delta/Workspace или в папку AuraMusic.", "Put a song and lyrics with the same name into Delta/Workspace or the AuraMusic folder.", "Pon la canción y la letra con el mismo nombre en Delta/Workspace o en la carpeta AuraMusic.")
    add("Текст найден в файле", "Lyrics file found", "Archivo de letra encontrado")
    add("Без файла — ищем текст онлайн", "No file — searching lyrics online", "Sin archivo: se busca en línea")
    add("Этот исполнитель не поддерживает локальные аудиофайлы", "This executor does not support local audio files", "Este ejecutor no admite audio local")
    add("Аудиофайлы не найдены", "No audio files found", "No se encontraron archivos de audio")
    add("Обновить список песен", "Refresh song list", "Actualizar lista de canciones")
    add("Стиль применён", "Look applied", "Estilo aplicado")
    add("Кино: мягкая цветокоррекция, деликатное зерно, оптические блики и автофокус.", "Cinema: soft grading, subtle grain, lens flares and autofocus.", "Cine: color suave, grano sutil, destellos y enfoque automático.")
    add("Неон: холодная ночная палитра, цветные экранные блики и выразительный контраст.", "Neon: cold night palette, colored screen glints and strong contrast.", "Neón: paleta nocturna fría, reflejos de color y contraste marcado.")
    add("Закат: тёплая цветокоррекция, мягкие солнечные блики и компактный lens flare.", "Sunset: warm grading, soft sun glints and a compact lens flare.", "Atardecer: color cálido, destellos suaves y un lens flare compacto.")
    add("Сакура: розовая цветокоррекция, мягкое боке и падающие экранные лепестки.", "Sakura: pink grading, soft bokeh and falling screen petals.", "Sakura: color rosa, bokeh suave y pétalos cayendo.")
    add("СЛОИ ЭФФЕКТОВ", "EFFECT LAYERS", "CAPAS DE EFECTOS")
    add("ГОТОВЫЕ СТИЛИ", "LOOK PRESETS", "ESTILOS PREDEFINIDOS")
    add("ОБЩАЯ НАСТРОЙКА", "GENERAL SETTINGS", "AJUSTE GENERAL")
    add("ЦВЕТОКОРРЕКЦИЯ", "COLOR GRADING", "CORRECCIÓN DE COLOR")
    add("СВЕЧЕНИЕ", "BLOOM", "RESPLANDOR")
    add("ГЛУБИНА И МЯГКОСТЬ", "DEPTH AND SOFTNESS", "PROFUNDIDAD Y SUAVIDAD")
    add("СВЕТ И КРАЯ КАДРА", "LIGHT AND FRAME EDGES", "LUZ Y BORDES")
    add("Кино: автофокус, плёночное зерно, боке, блики.", "Cinema: autofocus, film grain, bokeh, flares.", "Cine: autoenfoque, grano, bokeh y destellos.")
    add("Закат: золотой час, лучи, облака, искры.", "Sunset: golden hour, rays, clouds, sparks.", "Atardecer: hora dorada, rayos, nubes y chispas.")
    add("Сакура: лепестки, мягкий розовый свет.", "Sakura: petals and soft pink light.", "Sakura: pétalos y luz rosa suave.")
    add("Неон: ночь, дождь, глитч, мокрые отражения.", "Neon: night, rain, glitch, wet reflections.", "Neón: noche, lluvia, glitch y reflejos mojados.")
    add("Аврора: северное сияние и звёзды.", "Aurora: northern lights and stars.", "Aurora: aurora boreal y estrellas.")
    add("Авто", "Auto", "Auto")
    add("Мод", "Mod", "Mod")
    add("Неон", "Neon", "Neón")
    add("Сакура", "Sakura", "Sakura")
    add("Акцент", "Accent", "Acento")
    add("Радуга", "Rainbow", "Arcoíris")
    add("Обычный", "Normal", "Normal")
    add("Бас буст", "Bass boost", "Potenciar bajos")
    add("Концерт", "Concert", "Concierto")
    add("ЗВУК", "SOUND", "SONIDO")
    add("Приглушить (за стеной)", "Muffle (behind a wall)", "Amortiguar (tras una pared)")
    add("РЕВЕРБ И ЭХО", "REVERB AND ECHO", "REVERB Y ECO")
    add("Сила эха", "Echo amount", "Intensidad del eco")
    add("Сбросить всё", "Reset all", "Restablecer todo")
    add("Декорации в мире", "World decorations", "Decoraciones en el mundo")
    add("Кино: тёплые и бирюзовые тона, блики, зерно и пылинки в воздухе.", "Cinema: teal and warm tones, flares, grain and floating dust.", "Cine: tonos cálidos y turquesa, destellos, grano y polvo.")
    add("Неон: ночной дождь, круги на земле, неоновые огни и молнии.", "Neon: night rain, ripples, neon lights and lightning.", "Neón: lluvia nocturna, ondas, luces de neón y relámpagos.")
    add("Закат: золотой час, листья, светящаяся пыль и стаи птиц.", "Sunset: golden hour, leaves, glowing dust and bird flocks.", "Atardecer: hora dorada, hojas, polvo brillante y aves.")
    add("Аврора: северное сияние, снег и падающие звёзды.", "Aurora: northern lights, snow and shooting stars.", "Aurora: auroras, nieve y estrellas fugaces.")
    add("Сакура: цветущие деревья с фонарями, ковёр и вихрь лепестков.", "Sakura: blooming trees with lanterns, a petal carpet and swirl.", "Sakura: árboles en flor con faroles, alfombra y remolino de pétalos.")
    RU["Roblox audio ID"] = "ID аудио Roblox"
end
local function T(s)
    if lang == "English" then return EN[s] or s end
    if lang == "Español" then return ES[s] or EN[s] or s end
    return RU[s] or s
end

local function bind(o, s, prop)
	prop = prop or "Text"
    pcall(function()
        o:SetAttribute("AuraSourceText", tostring(s))
        o:SetAttribute("AuraEnglishText", tostring(EN[s] or s))
        o:SetAttribute("AuraSpanishText", tostring(ES[s] or EN[s] or s))
    end)
	o[prop] = T(s)
	trReg[#trReg + 1] = function() if o.Parent then o[prop] = T(s) end end
end

local function setLang(i)
	lang = i == 2 and "English" or (i == 3 and "Español" or "Русский")
	cfg.lang = i
    pcall(__AuraFixUtil.saveCfg)
	for _, f in ipairs(trReg) do f() end
	for _, o in pairs(ctl) do if o.Refresh then o.Refresh() end end
end

local function cn(sig, fn)
	local c = sig:Connect(fn)
	conns[#conns + 1] = c
	return c
end

function __AuraFix_tw(o,
    p,
    t,
    st,
    dr)
	local speed = 1
	local duration = math.max(.06,
	    ((t or .2) / speed) * 1.42)
	__AuraFix_activeTweens = __AuraFix_activeTweens or setmetatable({},
	    {__mode = "k"})
	local records = __AuraFix_activeTweens[o]
	if not records then records = {}; __AuraFix_activeTweens[o] = records end
	for i = #records, 1, -1 do
		local rec, overlap = records[i], false
		for property in pairs(p) do if rec.props[property] then overlap = true; break end end
		if overlap then table.remove(records,
		    i); pcall(function() rec.tween:Cancel() end) end
	end
	local tween = TS:Create(o,
	    TweenInfo.new(duration,
	    st or EASE.Quint,
	    dr or DIR.Out),
	    p)
	local record = {tween = tween,
	    props = p}
	records[#records + 1] = record
	tween.Completed:Connect(function()
		local current = __AuraFix_activeTweens and __AuraFix_activeTweens[o]
		if current then
			for i = #current, 1, -1 do if current[i] == record then table.remove(current, i) end end
			if #current == 0 then __AuraFix_activeTweens[o] = nil end
		end
	end)
	tween:Play()
	return tween
end
local tw = __AuraFix_tw

local lo = 0
function __AuraFixUtil.new(class,
    props,
    parent)
	local o = Instance.new(class)
	if o:IsA("GuiObject") then o.BorderSizePixel = 0 end
	if class == "UIListLayout" then o.SortOrder = Enum.SortOrder.LayoutOrder end
	for k, v in pairs(props) do o[k] = v end
	if parent then
		if o:IsA("GuiObject") and parent:FindFirstChildOfClass("UIListLayout") then lo += 1; o.LayoutOrder = lo end
		o.Parent = parent
	end
	return o
end

function __AuraFixUtil.round(o,
    r) __AuraFixUtil.new("UICorner",
    {CornerRadius = UDim.new(0,
    r or 8)},
    o) end
function __AuraFixUtil.stroke(p,
    th,
    col,
    tr)
	return __AuraFixUtil.new("UIStroke",
	    {Thickness = th,
	    Color = col,
	    Transparency = tr,
	    ApplyStrokeMode = Enum.ApplyStrokeMode.Border},
	    p)
end
function __AuraFixUtil.isPress(i) return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch end

function __AuraFixUtil.acc(o,
    prop,
    get)
	get = get or function() return accent end
	o[prop] = get()
    local function update(instant)
        if not o.Parent then return end
        if instant then o[prop] = get() else tw(o, {[prop] = get()}, .68, EASE.Quint, DIR.Out) end
    end
	reg[#reg + 1] = update
    accentReg[#accentReg + 1] = update
end

function __AuraFixUtil.light(c) return c:Lerp(WHITE,
    .65) end
function __AuraFixUtil.dark(c) return c:Lerp(Color3.new(0,
    0,
    0),
    .8) end
function __AuraFixUtil.shift(c)
	local h, s, v = c:ToHSV()
	return Color3.fromHSV((h + .18) % 1,
	    s,
	    v)
end
function __AuraFixUtil.loop(o,
    props,
    t)
	TS:Create(o,
	    TweenInfo.new(t,
	    EASE.Linear,
	    DIR.InOut,
	    -1),
	    props):Play()
end

function __AuraFixUtil.grad(parent,
    mk,
    props)
	local g = __AuraFixUtil.new("UIGradient",
	    props or {},
	    parent)
	g.Color = mk()
    local function update(smooth)
        if not g.Parent then return end
        local target = mk()
        if smooth then
            local ok = pcall(function() tw(g, {Color = target}, .78, EASE.Quint, DIR.Out) end)
            if not ok then g.Color = target end
        else
            g.Color = target
        end
    end
	reg[#reg + 1] = function() update(false) end
    gradReg[#gradReg + 1] = update
	return g
end

function __AuraFixUtil.lbl(parent,
    text,
    size,
    color,
    extra)
	local p = {BackgroundTransparency = 1,
	    TextSize = size or 13,
	    TextColor3 = color or C.text,
	    Font = Enum.Font.GothamMedium,
	    TextXAlignment = Enum.TextXAlignment.Left,
	    Size = UDim2.fromScale(1,
	    1),
	    TextTruncate = Enum.TextTruncate.AtEnd}
	for k, v in pairs(extra or {}) do p[k] = v end
	local o = __AuraFixUtil.new("TextLabel",
	    p,
	    parent)
	if text ~= "" then bind(o,
	    text) end
	return o
end

function __AuraFixUtil.press(b,
    flat)
	local s = __AuraFixUtil.new("UIScale",
	    {Name = "Pop"},
	    b)
	b.ClipsDescendants = true
	local cr = b:FindFirstChildOfClass("UICorner")
	local ov = __AuraFixUtil.new("Frame",
	    {BackgroundColor3 = accent,
	    BackgroundTransparency = 1,
	    Size = UDim2.fromScale(1,
	    1),
	    ZIndex = 4},
	    b)
	if cr then __AuraFixUtil.new("UICorner",
	    {CornerRadius = cr.CornerRadius},
	    ov) end
    __AuraFixUtil.acc(ov, "BackgroundColor3")
	cn(b.MouseEnter,
	    function()
        if __AuraFixUtil.playUiSound then __AuraFixUtil.playUiSound("hover") end
		tw(ov,
		    {BackgroundTransparency = .88},
		    .18,
		    EASE.Sine)
		if not flat then tw(s,
		    {Scale = 1.025},
		    .18,
		    EASE.Quad) end
	end)
	cn(b.MouseLeave,
	    function()
		tw(ov,
		    {BackgroundTransparency = 1},
		    .24,
		    EASE.Sine)
		if not flat then tw(s,
		    {Scale = 1},
		    .2,
		    EASE.Quad) end
	end)
	cn(b.InputBegan,
	    function(i)
		if not __AuraFixUtil.isPress(i) then return end
        if __AuraFixUtil.playUiSound then __AuraFixUtil.playUiSound("click") end
		tw(s,
		    {Scale = .94},
		    .09,
		    EASE.Quad)
		local sz = b.AbsoluteSize
		if flat or sz.X < 1 then return end
		local k = math.max(sz.X,
		    sz.Y) * 2.2
		local rp = __AuraFixUtil.new("Frame",
		    {BackgroundColor3 = accent,
		    BackgroundTransparency = .75,
		    AnchorPoint = Vector2.new(.5,
		    .5),
		    Position = UDim2.fromScale((i.Position.X - b.AbsolutePosition.X) / sz.X,
		    (i.Position.Y - b.AbsolutePosition.Y) / sz.Y),
		    Size = UDim2.fromOffset(0,
		    0),
		    ZIndex = 5},
		    b)
		__AuraFixUtil.round(rp,
		    200)
		tw(rp,
		    {Size = UDim2.fromOffset(k,
		    k),
		    BackgroundTransparency = 1},
		    .55).Completed:Connect(function() rp:Destroy() end)
	end)
	cn(b.InputEnded,
	    function(i) if __AuraFixUtil.isPress(i) then tw(s,
	    {Scale = 1},
	    .24,
	    EASE.Back) end end)
end

local CFG_FILE = "AuraMenu.json"
function __AuraFixUtil.loadCfg()
	local ok, data = pcall(function() return HttpService:JSONDecode(readfile(CFG_FILE)) end)
	if ok and type(data) == "table" then cfg = data; genv.AuraMenuPersistentConfig = data; return true end
	if type(genv.AuraMenuPersistentConfig) == "table" then cfg = genv.AuraMenuPersistentConfig; return true end
	return false
end
function __AuraFixUtil.saveCfg()
	genv.AuraMenuPersistentConfig = cfg
	return pcall(function() writefile(CFG_FILE,
	    HttpService:JSONEncode(cfg)) end)
end
__AuraFixUtil.loadCfg()
if type(cfg.widgets) ~= "table" then cfg.widgets = {} end
if type(cfg.widgetOrder) ~= "table" then cfg.widgetOrder = {} end
themeId = "aura"
cfg.theme = "aura"
for key, value in pairs(themes[themeId]) do
    if key ~= "name" and key ~= "accent" and C[key] ~= nil then C[key] = value end
end
accent = themes[themeId].accent
if cfg.customAccent == true and type(cfg.accent) == "table" and cfg.accent[3] then accent = Color3.new(cfg.accent[1], cfg.accent[2], cfg.accent[3]) end
rainbow = cfg.rainbow == true
lang = cfg.lang == 1 and "Русский" or (cfg.lang == 3 and "Español" or "English")

local uiSfxFolder = Instance.new("Folder")
uiSfxFolder.Name = "AuraUISFX"
uiSfxFolder.Parent = SoundService
do
local uiSfxStart = os.clock()
local uiSfxDefs = {
    click = {ids = {"rbxasset://sounds/button.wav", "rbxassetid://178104975"}, vol = .5, speed = 1, spread = .05, n = 3},
    hover = {ids = {"rbxasset://sounds/clickfast.wav", "rbxassetid://5991592592"}, vol = .14, speed = 1.3, spread = .06, n = 2},
    tick = {ids = {"rbxasset://sounds/clickfast.wav", "rbxassetid://5991592592"}, vol = .16, speed = 1.7, spread = .05, n = 2},
    on = {ids = {"rbxasset://sounds/switch.wav", "rbxasset://sounds/button.wav"}, vol = .5, speed = 1.25, spread = 0, n = 1},
    off = {ids = {"rbxasset://sounds/switch.wav", "rbxasset://sounds/button.wav"}, vol = .5, speed = .82, spread = 0, n = 1},
    tab = {ids = {"rbxasset://sounds/button.wav", "rbxassetid://178104975"}, vol = .4, speed = 1.18, spread = .04, n = 2},
    open = {ids = {"rbxasset://sounds/electronicpingshort.wav", "rbxasset://sounds/switch.wav"}, vol = .35, speed = 1.2, spread = 0, n = 1},
    close = {ids = {"rbxasset://sounds/electronicpingshort.wav", "rbxasset://sounds/switch.wav"}, vol = .35, speed = .8, spread = 0, n = 1},
    notify = {ids = {"rbxasset://sounds/electronicpingshort.wav", "rbxasset://sounds/switch.wav"}, vol = .28, speed = 1.5, spread = 0, n = 1},
}
local uiSfxPool, uiSfxIndex, uiSfxLast = {}, {}, {}
local uiSfxGlobalLast = 0
for kind, def in pairs(uiSfxDefs) do
    local pool = {}
    for i = 1, def.n do
        local audio = Instance.new("Sound")
        audio.Name = kind .. tostring(i)
        audio.SoundId = def.ids[1]
        audio.Volume = def.vol
        audio.PlaybackSpeed = def.speed + (i - 1) * def.spread
        audio.Parent = uiSfxFolder
        pool[i] = audio
    end
    uiSfxPool[kind] = pool
    uiSfxIndex[kind] = 0
    uiSfxLast[kind] = 0
    task.spawn(function()
        for idx = 1, #def.ids do
            for _, audio in ipairs(pool) do pcall(function() audio.SoundId = def.ids[idx] end) end
            local waited = 0
            while waited < 2.5 and not pool[1].IsLoaded do
                task.wait(.1)
                waited += .1
            end
            if pool[1].IsLoaded and pool[1].TimeLength > 0 then break end
        end
    end)
end
function __AuraFixUtil.playUiSound(kind)
    if cfg.uiSounds == false then return end
    local pool = uiSfxPool[kind]
    if not pool or #pool == 0 then return end
    local now = os.clock()
    if (kind == "open" or kind == "close" or kind == "notify") and now - uiSfxStart < 2 then return end
    local quiet = kind == "hover" or kind == "tick"
    if now - uiSfxLast[kind] < (quiet and .05 or .06) then return end
    if not quiet then
        if now - uiSfxGlobalLast < .04 then return end
        uiSfxGlobalLast = now
    end
    uiSfxLast[kind] = now
    uiSfxIndex[kind] = (uiSfxIndex[kind] % #pool) + 1
    local audio = pool[uiSfxIndex[kind]]
    audio.Volume = uiSfxDefs[kind].vol * math.clamp(tonumber(cfg.uiVol) or 1, 0, 2)
    pcall(function()
        audio:Stop()
        audio.TimePosition = 0
        audio:Play()
    end)
end

__AuraFixUtil.ICONS = {}
local ICONS = __AuraFixUtil.ICONS
ICONS["Музыка"] = function(f, r)
    f(2, 9, 5, 5, 2.5)
    f(8, 7, 5, 7, 2.5)
    f(5.6, 1, 1.6, 10, .8)
    f(11.6, 2.2, 1.6, 6.2, .8)
    f(5.6, 1, 7.6, 1.6, .8, -8)
end
ICONS["Онлайн"] = function(f, r)
    r(1, 1, 11.5, 11.5, 6, 1.5)
    f(10.6, 10.6, 4.5, 1.7, .8, 45)
    f(4.3, 2.1, 1.1, 9.3, .5)
    f(1.5, 6.2, 10.5, 1.1, .5)
end
ICONS["Эффекты"] = function(f, r)
    f(7, .4, 2, 15.2, 1)
    f(.4, 7, 15.2, 2, 1)
    f(2.3, 2.3, 11.4, 1.5, .75, 45)
    f(2.3, 2.3, 11.4, 1.5, .75, -45)
    f(6.1, 6.1, 3.8, 3.8, 1.9)
end
ICONS["Визуал"] = function(f, r)
    r(.4, 3, 15.2, 10, 5, 1.4)
    f(6, 5.6, 4, 4.8, 2.4)
    f(7.1, 6.7, 1.8, 2.6, .9)
end
ICONS["Графика"] = function(f, r)
    r(.5, 1.1, 15, 10.8, 2.6, 1.35)
    f(7.25, 11.5, 1.5, 2.2, .7)
    f(4.5, 13.3, 7, 1.5, .75)
    f(3, 4, 10, 1, .5)
end
ICONS["Игрок"] = function(f, r)
    r(5, .8, 6, 6, 3, 1.35)
    r(1.8, 8.2, 12.4, 9.4, 6, 1.35)
end
ICONS["Бой"] = function(f, r)
    r(2, 2, 12, 12, 6, 1.25)
    f(7.1, 0, 1.8, 4.1, .9)
    f(7.1, 11.9, 1.8, 4.1, .9)
    f(0, 7.1, 4.1, 1.8, .9)
    f(11.9, 7.1, 4.1, 1.8, .9)
    f(6, 6, 4, 4, 2)
end
ICONS["Настройки"] = function(f, r)
    f(1, 3, 14, 1.4, .7)
    f(1, 7.3, 14, 1.4, .7)
    f(1, 11.6, 14, 1.4, .7)
    f(4, 1.6, 3, 4.2, 1.5)
    f(9, 5.9, 3, 4.2, 1.5)
    f(6, 10.2, 3, 4.2, 1.5)
end
ICONS["Разное"] = function(f, r)
    f(1, 1, 6, 6, 2)
    f(9, 1, 6, 6, 2)
    f(1, 9, 6, 6, 2)
    r(9, 9, 6, 6, 2, 1.5)
end
ICONS["Aura.Me"] = function(f, r)
    f(5, 5, 6, 6, 3)
    r(0, 0, 16, 16, 8, 1.5)
    f(12.2, 1.2, 2.6, 2.6, 1.3)
end
ICONS["RTX"] = function(f, r)
    r(2.5, 2.5, 11, 11, 2, 1.5, 45)
    f(5.8, 5.8, 4.4, 4.4, 1, 45)
end
ICONS.default = function(f, r)
    f(5, 5, 6, 6, 1, 45)
end
function __AuraFixUtil.buildIcon(proxy, name, scale)
    local draw = ICONS[name] or ICONS.default
    local box = __AuraFixUtil.new("Frame", {AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), Size = UDim2.fromOffset(16, 16), BackgroundTransparency = 1}, proxy)
    local sc = __AuraFixUtil.new("UIScale", {Scale = scale or 1}, box)
    local fills, strokes = {}, {}
    local function f(x, y, w, h, rad, rot)
        local o = __AuraFixUtil.new("Frame", {Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), Rotation = rot or 0, BackgroundColor3 = proxy.TextColor3}, box)
        if rad and rad > 0 then __AuraFixUtil.round(o, rad) end
        fills[#fills + 1] = o
    end
    local function r(x, y, w, h, rad, th, rot)
        local o = __AuraFixUtil.new("Frame", {Position = UDim2.fromOffset(x + th, y + th), Size = UDim2.fromOffset(w - 2 * th, h - 2 * th), Rotation = rot or 0, BackgroundTransparency = 1}, box)
        __AuraFixUtil.round(o, rad)
        strokes[#strokes + 1] = __AuraFixUtil.stroke(o, th, proxy.TextColor3, 0)
    end
    box.ClipsDescendants = draw(f, r) == true
    local function sync()
        local c = proxy.TextColor3
        for _, o in ipairs(fills) do o.BackgroundColor3 = c end
        for _, s in ipairs(strokes) do s.Color = c end
    end
    cn(proxy:GetPropertyChangedSignal("TextColor3"), sync)
    return sc
end
end

local gui = __AuraFixUtil.new("ScreenGui",
    {Name = "AuraMenu",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder = 100},
    pgui)

local blur = __AuraFixUtil.new("BlurEffect",
    {Name = "AuraBlur",
    Size = 0},
    Lighting)
local blurOn = true
local skelLayer = __AuraFixUtil.new("Frame",
    {Name = "ESP",
    BackgroundTransparency = 1,
    Size = UDim2.fromScale(1,
    1)},
    gui)

local toastF, toastToken = nil, 0
function __AuraFixUtil.toast(message,
    col)
    local messageText = tostring(T(message) or message or "")
    toastToken += 1
    local myToken = toastToken
    if __AuraFixUtil.playUiSound then __AuraFixUtil.playUiSound("notify") end
    if toastF and toastF.Parent then pcall(function() toastF:Destroy() end) end
    local camera = workspace.CurrentCamera
    local maxWidth = math.max(180,
        math.min(460,
        (camera and camera.ViewportSize.X or 520) - 24))
    local measured = TextService:GetTextSize(messageText,
        14,
        Enum.Font.GothamMedium,
        Vector2.new(maxWidth - 56,
        80))
    local width = math.clamp(measured.X + 58,
        180,
        maxWidth)
    local height = math.clamp(measured.Y + 20,
        42,
        76)
    local f = __AuraFixUtil.new("TextLabel",
        {
        Name = "AuraToast",
            AnchorPoint = Vector2.new(.5,
            0),
            Position = UDim2.new(.5,
            0,
            0,
            -height - 8),
            Size = UDim2.fromOffset(width,
            height),
            BackgroundColor3 = C.bar,
            BackgroundTransparency = .04,
            BorderSizePixel = 0,
            Text = messageText,
            TextColor3 = C.text,
            TextSize = 14,
            Font = Enum.Font.GothamMedium,
            TextWrapped = true,
            TextTruncate = Enum.TextTruncate.None,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center,
            ZIndex = 250,
            Visible = true,
            },
            gui)
    toastF = f
    __AuraFixUtil.round(f,
        14)
    __AuraFixUtil.stroke(f,
        1.5,
        col or accent,
        .12)
    local scale = __AuraFixUtil.new("UIScale",
        {Scale = .92},
        f)
    TS:Create(f,
        TweenInfo.new(.32,
        EASE.Quint,
        DIR.Out),
        {Position = UDim2.new(.5,
        0,
        0,
        14)}):Play()
    TS:Create(scale,
        TweenInfo.new(.34,
        EASE.Back,
        DIR.Out),
        {Scale = 1}):Play()
    task.delay(2.8,
        function()
        if f.Parent and myToken == toastToken then
            TS:Create(f,
                TweenInfo.new(.28,
                EASE.Quint,
                DIR.In),
                {Position = UDim2.new(.5,
                0,
                0,
                -height - 8),
                TextTransparency = 1,
                BackgroundTransparency = 1}):Play()
            task.delay(.32,
                function() if f.Parent then f:Destroy() end; if toastF == f then toastF = nil end end)
        end
    end)
end

function __AuraFixUtil.drag(handle,
    target,
    bounds)
	local st = {moved = false}
	local active, inp, origin, start
	local function settle()
		active = false
		local windowMotion = target:FindFirstChild("MainWindow")
		if windowMotion then tw(windowMotion,
		    {Rotation = 0},
		    .34,
		    EASE.Back,
		    DIR.Out) end
	end
	cn(handle.InputBegan,
	    function(i)
		if __AuraFixUtil.isPress(i) then
			active,
			    inp,
			    origin,
			    start,
			    st.moved = true,
			    i,
			    i.Position,
			    target.Position,
			    false
			local windowMotion = target:FindFirstChild("MainWindow")
			if windowMotion then tw(windowMotion,
			    {Rotation = 0},
			    .12,
			    EASE.Sine,
			    DIR.Out) end
			i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then settle() end end)
		end
	end)
	cn(UIS.InputChanged,
	    function(i)
		if active and (i == inp or i.UserInputType == Enum.UserInputType.MouseMovement) then
			local d = i.Position - origin
			if d.Magnitude > 6 then st.moved = true end
			if not st.moved then return end
			local W, H = gui.AbsoluteSize.X,
			    gui.AbsoluteSize.Y
			local x0, x1, y0, y1 = bounds(W,
			    H)
			local nx = math.clamp(start.X.Scale * W + start.X.Offset + d.X,
			    x0,
			    x1) - start.X.Scale * W
			local ny = math.clamp(start.Y.Scale * H + start.Y.Offset + d.Y,
			    y0,
			    y1) - start.Y.Scale * H
			tw(target,
			    {Position = UDim2.new(start.X.Scale,
			    nx,
			    start.Y.Scale,
			    ny)},
			    .075,
			    EASE.Quart,
			    DIR.Out)
			local windowMotion = target:FindFirstChild("MainWindow")
			if windowMotion then tw(windowMotion,
			    {Rotation = math.clamp(d.X / 28,
			    -3.5,
			    3.5)},
			    .11,
			    EASE.Sine,
			    DIR.Out) end
		end
	end)
	return st
end

local cam0 = workspace.CurrentCamera
local vp = cam0 and cam0.ViewportSize or Vector2.new(800,
    400)
if vp.Y < 150 then vp = Vector2.new(800,
    400) end
local baseScale = math.clamp(math.min((vp.Y - 40) / WIN_H,
    (vp.X - 16) / WIN_W),
    .52,
    1) * WINDOW_DENSITY
local preferredScale = baseScale / WINDOW_DENSITY
local baseGT, opened, openTok = 0, false, 0
local startPos = UDim2.new(.5,
    0,
    0,
    math.max(6,
    (vp.Y - WIN_H * baseScale) / 2))

local holder = __AuraFixUtil.new("Frame",
    {Name = "Holder",
    Size = UDim2.fromOffset(WIN_W,
    WIN_H),
    AnchorPoint = Vector2.new(.5,
    0),
    Position = startPos,
    BackgroundTransparency = 1},
    gui)
local main = __AuraFixUtil.new("CanvasGroup",
    {Name = "MainWindow",
    AnchorPoint = Vector2.new(.5,
    0),
    Position = UDim2.fromScale(.5,
    0),
    Size = UDim2.fromScale(1,
    1),
    BackgroundColor3 = C.bg,
    GroupTransparency = 1,
    Visible = false,
    ClipsDescendants = true},
    holder)
local mainSurfaceGradient = __AuraFixUtil.new("UIGradient", {
    Rotation = 28,
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(26, 37, 61)),
        ColorSequenceKeypoint.new(.42, Color3.fromRGB(30, 40, 66)),
        ColorSequenceKeypoint.new(.76, Color3.fromRGB(44, 36, 65)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(24, 38, 62)),
    }),
}, main)
local mainSurfaceMotion = TS:Create(mainSurfaceGradient, TweenInfo.new(18, EASE.Sine, DIR.InOut, -1, true), {Rotation = 46})
mainSurfaceMotion:Play()
local mainGlassRim = __AuraFixUtil.new("Frame", {
    Name = "AuraGlassRim",
    Position = UDim2.fromOffset(2, 2),
    Size = UDim2.new(1, -4, 1, -4),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ZIndex = 8,
}, main)
__AuraFixUtil.round(mainGlassRim, 11)
local mainGlassStroke = __AuraFixUtil.stroke(mainGlassRim, 1, accent, .78)
__AuraFixUtil.loop(__AuraFixUtil.grad(mainGlassStroke, function()
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, accent:Lerp(Color3.fromRGB(101, 205, 255), .36)),
        ColorSequenceKeypoint.new(.5, Color3.fromRGB(220, 210, 255)),
        ColorSequenceKeypoint.new(1, accent:Lerp(Color3.fromRGB(101, 205, 255), .36)),
    })
end), {Rotation = 360}, 17)
local mainTopSheen = __AuraFixUtil.new("Frame", {
    Name = "AuraTopSheen",
    Position = UDim2.fromOffset(18, 1),
    Size = UDim2.new(1, -36, 0, 1),
    BackgroundColor3 = Color3.fromRGB(231, 236, 255),
    BackgroundTransparency = .48,
    BorderSizePixel = 0,
    ZIndex = 9,
}, main)
__AuraFixUtil.round(mainTopSheen, 1)
__AuraFixUtil.new("UIGradient", {
    Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(.2, .35),
        NumberSequenceKeypoint.new(.5, .08),
        NumberSequenceKeypoint.new(.8, .35),
        NumberSequenceKeypoint.new(1, 1),
    }),
}, mainTopSheen)
local mainTopBeam = __AuraFixUtil.new("Frame", {
    Name = "AuraTopBeam",
    Position = UDim2.new(0, -82, 0, 3),
    Size = UDim2.fromOffset(74, 2),
    BackgroundColor3 = Color3.fromRGB(229, 235, 255),
    BackgroundTransparency = .34,
    BorderSizePixel = 0,
    ZIndex = 9,
}, main)
__AuraFixUtil.round(mainTopBeam, 2)
__AuraFixUtil.new("UIGradient", {
    Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(.5, .12),
        NumberSequenceKeypoint.new(1, 1),
    }),
}, mainTopBeam)
TS:Create(mainTopBeam, TweenInfo.new(8.5, EASE.Sine, DIR.InOut, -1, true), {
    Position = UDim2.new(1, 8, 0, 3),
}):Play()
local themeFxRoot = __AuraFixUtil.new("Frame", {Name = "ThemeAtmosphere", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ClipsDescendants = true}, main)
local function buildThemeFx()
    local palette = themes.aura
    local layer = __AuraFixUtil.new("CanvasGroup", {Name = "Theme_Aura", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, GroupTransparency = 0, Visible = true, ClipsDescendants = true}, themeFxRoot)
    local function glow(x, y, w, h, color, transparency, rotation)
        local f = __AuraFixUtil.new("Frame", {AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(x, y), Size = UDim2.fromScale(w, h), Rotation = rotation or 0, BackgroundColor3 = color, BackgroundTransparency = transparency, BorderSizePixel = 0}, layer)
        __AuraFixUtil.round(f, 100)
        __AuraFixUtil.new("UIGradient", {Rotation = 90, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(.5, .18), NumberSequenceKeypoint.new(1, 1)})}, f)
        return f
    end
    local function dot(x, y, size, color, alpha)
        local f = __AuraFixUtil.new("Frame", {AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(x, y), Size = UDim2.fromOffset(size, size), BackgroundColor3 = color, BackgroundTransparency = alpha or .3}, layer)
        __AuraFixUtil.round(f, size)
        return f
    end
    local a = glow(.28, .28, 1.1, .22, palette.accent, .93, -18)
    local b = glow(.77, .72, 1.0, .19, palette.softBlue, .95, 16)
    TS:Create(a, TweenInfo.new(11, EASE.Sine, DIR.InOut, -1, true), {Position = UDim2.fromScale(.62, .42), Rotation = -8}):Play()
    TS:Create(b, TweenInfo.new(14, EASE.Sine, DIR.InOut, -1, true), {Position = UDim2.fromScale(.38, .58), Rotation = 24}):Play()
    for i = 1, 12 do
        local f = dot((i * .173) % .96 + .02, (i * .317) % .9 + .05, i % 3 + 1, i % 2 == 0 and palette.softBlue or palette.accent, .72)
        TS:Create(f, TweenInfo.new(4 + i % 4, EASE.Sine, DIR.InOut, -1, true), {Position = f.Position + UDim2.fromScale((i % 2 == 0 and .035 or -.035), -.045), BackgroundTransparency = .92}):Play()
    end
    return layer
end
buildThemeFx()
__AuraFixUtil.round(main,
    12)
local mscale = __AuraFixUtil.new("UIScale",
    {Scale = baseScale},
    main)
local mstroke = __AuraFixUtil.stroke(main,
    2,
    WHITE,
    .15)
__AuraFixUtil.loop(__AuraFixUtil.grad(mstroke,
    function() return ColorSequence.new({ColorSequenceKeypoint.new(0,
    accent),
    ColorSequenceKeypoint.new(.5,
    __AuraFixUtil.dark(accent)),
    ColorSequenceKeypoint.new(1,
    accent)}) end),
    {Rotation = 360},
    5)

local tint = __AuraFixUtil.new("Frame",
    {Size = UDim2.fromScale(1,
    1)},
    main)
__AuraFixUtil.acc(tint,
    "BackgroundColor3")
__AuraFixUtil.new("UIGradient",
    {Rotation = 90,
    Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,
    .88),
    NumberSequenceKeypoint.new(1,
    1)})},
    tint)

for k = 1, 2 do
	local o = __AuraFixUtil.new("Frame",
	    {AnchorPoint = Vector2.new(.5,
	    .5),
	    Size = UDim2.fromOffset(220,
	    220),
	    BackgroundTransparency = .93,
	    Position = UDim2.fromScale(k == 1 and .1 or .95,
	    k == 1 and .05 or .98)},
	    main)
	__AuraFixUtil.round(o,
	    110); __AuraFixUtil.acc(o,
	    "BackgroundColor3")
	TS:Create(o,
	    TweenInfo.new(7 + k * 2,
	    EASE.Sine,
	    DIR.InOut,
	    -1,
	    true),
	    {Position = UDim2.fromScale(k == 1 and .3 or .75,
	    k == 1 and .25 or .8),
	    BackgroundTransparency = .97}):Play()
end

for _ = 1, 14 do
	local sz, d = math.random(3,
	    6), math.random(60,
	    120) / 10
	local pt = __AuraFixUtil.new("Frame",
	    {BackgroundTransparency = .9,
	    Size = UDim2.fromOffset(sz,
	    sz),
	    AnchorPoint = Vector2.new(.5,
	    .5),
	    Position = UDim2.fromScale(math.random(),
	    1.05)},
	    main)
	__AuraFixUtil.round(pt,
	    3); __AuraFixUtil.acc(pt,
	    "BackgroundColor3")
	TS:Create(pt,
	    TweenInfo.new(d,
	    EASE.Linear,
	    DIR.Out,
	    -1),
	    {Position = UDim2.fromScale(math.random(),
	    -.05)}):Play()
	TS:Create(pt,
	    TweenInfo.new(d / 2,
	    EASE.Sine,
	    DIR.InOut,
	    -1,
	    true),
	    {BackgroundTransparency = .55}):Play()
end

do
    local Util = __AuraFixUtil
    local new, acc = Util.new, Util.acc
    local nk = NumberSequenceKeypoint.new

    for i = 1, 26 do
        local s = math.random(1, 2)
        local f = new("Frame", {AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(math.random(), math.random()), Size = UDim2.fromOffset(s, s), BackgroundTransparency = .72, BackgroundColor3 = WHITE}, main)
        Util.round(f, 2)
        if i % 3 ~= 0 then acc(f, "BackgroundColor3") end
        local d = math.random(18, 46) / 10
        task.delay(math.random() * 3, function()
            if f.Parent then TS:Create(f, TweenInfo.new(d, EASE.Sine, DIR.InOut, -1, true), {BackgroundTransparency = .96}):Play() end
        end)
    end

    for k = 1, 3 do
        local s = new("Frame", {AnchorPoint = Vector2.new(.5, .5), Rotation = -28, Size = UDim2.fromOffset(2 + k, 330), Position = UDim2.fromScale(-.2, .5), BackgroundColor3 = WHITE, BackgroundTransparency = .5}, main)
        new("UIGradient", {Rotation = 90, Transparency = NumberSequence.new({nk(0, 1), nk(.5, .82), nk(1, 1)})}, s)
        acc(s, "BackgroundColor3", function() return accent:Lerp(WHITE, .35) end)
        task.spawn(function()
            task.wait(k * 2.3)
            while s.Parent do
                s.Position = UDim2.fromScale(-.15, .3 + math.random() * .4)
                local tt = TS:Create(s, TweenInfo.new(5.5 + k, EASE.Sine, DIR.InOut), {Position = UDim2.fromScale(1.15, .3 + math.random() * .4)})
                tt:Play()
                tt.Completed:Wait()
                task.wait(2 + math.random() * 5)
            end
        end)
    end

    for k = 1, 2 do
        local r = new("Frame", {AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromOffset(110 + k * 40, 110 + k * 40), Position = UDim2.fromScale(k == 1 and .92 or .06, k == 1 and .1 or .92), BackgroundTransparency = 1}, main)
        Util.round(r, 200)
        local st = Util.stroke(r, 1.5, accent, .82)
        acc(st, "Color")
        local g = new("UIGradient", {Transparency = NumberSequence.new({nk(0, 0), nk(.5, .9), nk(1, 0)})}, st)
        Util.loop(g, {Rotation = 360}, 9 + k * 4)
    end

    for gx = 0, 7 do
        for gy = 0, 2 do
            local f = new("Frame", {Position = UDim2.new(1, -150 + gx * 12, 1, -50 + gy * 12), Size = UDim2.fromOffset(2, 2), BackgroundTransparency = .9}, main)
            acc(f, "BackgroundColor3")
            task.delay((gx + gy) * .18, function()
                if f.Parent then TS:Create(f, TweenInfo.new(1.4, EASE.Sine, DIR.InOut, -1, true), {BackgroundTransparency = .55}):Play() end
            end)
        end
    end

    for i = 1, 6 do
        local size = math.random(10, 22)
        local ring = new("Frame", {AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromOffset(size, size), Position = UDim2.fromScale(math.random(), 1.1), BackgroundTransparency = 1}, main)
        Util.round(ring, size)
        local st = Util.stroke(ring, 1, accent, .8)
        acc(st, "Color")
        local d = 9 + math.random() * 8
        task.delay(math.random() * d, function()
            if not ring.Parent then return end
            TS:Create(ring, TweenInfo.new(d, EASE.Linear, DIR.In, -1), {Position = UDim2.fromScale(math.random(), -.1)}):Play()
            TS:Create(st, TweenInfo.new(d / 2, EASE.Sine, DIR.InOut, -1, true), {Transparency = .45}):Play()
        end)
    end

    local scan = new("Frame", {Size = UDim2.new(1, 0, 0, 36), Position = UDim2.new(0, 0, 0, -40), BackgroundColor3 = WHITE, BackgroundTransparency = .5}, main)
    acc(scan, "BackgroundColor3", function() return accent:Lerp(WHITE, .5) end)
    new("UIGradient", {Rotation = 90, Transparency = NumberSequence.new({nk(0, 1), nk(.5, .955), nk(1, 1)})}, scan)
    task.spawn(function()
        while scan.Parent do
            task.wait(4 + math.random() * 3)
            if not scan.Parent then break end
            scan.Position = UDim2.new(0, 0, 0, -40)
            local tt = TS:Create(scan, TweenInfo.new(2.6, EASE.Sine, DIR.InOut), {Position = UDim2.new(0, 0, 1, 4)})
            tt:Play()
            tt.Completed:Wait()
        end
    end)

    task.spawn(function()
        while main.Parent do
            task.wait(3 + math.random() * 5)
            if not main.Parent then break end
            if main.Visible then
                local sx, sy = math.random() * .7, math.random() * .35
                local m = new("Frame", {AnchorPoint = Vector2.new(1, .5), Rotation = 24, Position = UDim2.fromScale(sx, sy), Size = UDim2.fromOffset(0, 2), BackgroundColor3 = WHITE, BackgroundTransparency = .1}, main)
                Util.round(m, 1)
                new("UIGradient", {Transparency = NumberSequence.new({nk(0, 1), nk(1, 0)})}, m)
                TS:Create(m, TweenInfo.new(.7, EASE.Quad, DIR.Out), {Size = UDim2.fromOffset(46, 2), Position = UDim2.fromScale(sx + .18, sy + .12)}):Play()
                task.delay(.55, function()
                    if m.Parent then TS:Create(m, TweenInfo.new(.3), {BackgroundTransparency = 1}):Play() end
                end)
                task.delay(1, function() if m.Parent then m:Destroy() end end)
            end
        end
    end)
    for k = 1, 2 do
        local v = new("Frame", {AnchorPoint = Vector2.new(0, k == 1 and 0 or 1), Position = UDim2.fromScale(0, k == 1 and 0 or 1), Size = UDim2.new(1, 0, 0, 46), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = .8}, main)
        new("UIGradient", {Rotation = k == 1 and 90 or 270, Transparency = NumberSequence.new({nk(0, 0), nk(1, 1)})}, v)
    end

    local glow = new("Frame", {AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(48, 18), Size = UDim2.fromOffset(150, 70), BackgroundTransparency = .93}, main)
    Util.round(glow, 70)
    acc(glow, "BackgroundColor3")
    TS:Create(glow, TweenInfo.new(3.4, EASE.Sine, DIR.InOut, -1, true), {BackgroundTransparency = .97, Size = UDim2.fromOffset(190, 84)}):Play()

    for i = 1, 8 do
        local sz = math.random(2, 3)
        local d = new("Frame", {AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(math.random(), math.random()), Size = UDim2.fromOffset(sz, sz), BackgroundTransparency = .88}, main)
        Util.round(d, 3)
        acc(d, "BackgroundColor3")
        local dur = 9 + math.random() * 8
        TS:Create(d, TweenInfo.new(dur, EASE.Sine, DIR.InOut, -1, true), {Position = UDim2.fromScale(math.random(), math.random())}):Play()
        TS:Create(d, TweenInfo.new(dur / 3, EASE.Sine, DIR.InOut, -1, true), {BackgroundTransparency = .7}):Play()
    end
end

do

    local Util = __AuraFixUtil
    local new, acc = Util.new, Util.acc
    local nk = NumberSequenceKeypoint.new
    local rng = Random.new()
    local half = Vector2.new(.5, .5)

    local COLS, ROWS = 13, 7
    for gx = 0, COLS - 1 do
        for gy = 0, ROWS - 1 do
            local f = new("Frame", {AnchorPoint = half, Position = UDim2.fromScale((gx + .5) / COLS, (gy + .5) / ROWS), Size = UDim2.fromOffset(2, 2), BackgroundTransparency = .94}, main)
            Util.round(f, 2)
            acc(f, "BackgroundColor3")
            task.delay((gx + gy) * .14, function()
                if f.Parent then
                    TS:Create(f, TweenInfo.new(1.7, EASE.Sine, DIR.InOut, -1, true, ((COLS - gx) % 4) * .2), {BackgroundTransparency = .76}):Play()
                end
            end)
        end
    end

    for c = 1, 4 do
        local right, bottom = c % 2 == 0, c > 2
        local ax, ay = right and 1 or 0, bottom and 1 or 0
        local sx, sy = right and -1 or 1, bottom and -1 or 1
        local posY = bottom and UDim2.new(1, -5, 1, -5) or UDim2.new(0, 5, 0, TOP + 5)
        local px = right and -5 or 5
        local pos = UDim2.new(ax, px, posY.Y.Scale, posY.Y.Offset)
        local h = new("Frame", {AnchorPoint = Vector2.new(ax, ay), Position = pos, Size = UDim2.fromOffset(16, 1), BackgroundTransparency = .55}, main)
        local v = new("Frame", {AnchorPoint = Vector2.new(ax, ay), Position = pos, Size = UDim2.fromOffset(1, 16), BackgroundTransparency = .55}, main)
        local node = new("Frame", {AnchorPoint = Vector2.new(ax, ay), Position = pos + UDim2.fromOffset(sx * 3, sy * 3), Size = UDim2.fromOffset(3, 3), BackgroundTransparency = .4}, main)
        Util.round(node, 2)
        for _, o in ipairs({h, v, node}) do
            acc(o, "BackgroundColor3")
            task.delay(c * .45, function()
                if o.Parent then TS:Create(o, TweenInfo.new(2.2, EASE.Sine, DIR.InOut, -1, true), {BackgroundTransparency = .88}):Play() end
            end)
        end
    end

    for _ = 1, 7 do
        local p = new("Frame", {AnchorPoint = half, Position = UDim2.fromScale(rng:NextNumber(), rng:NextNumber()), Size = UDim2.fromOffset(7, 7), BackgroundTransparency = 1}, main)
        local a = new("Frame", {AnchorPoint = half, Position = UDim2.fromScale(.5, .5), Size = UDim2.new(1, 0, 0, 1), BackgroundTransparency = .8}, p)
        local b = new("Frame", {AnchorPoint = half, Position = UDim2.fromScale(.5, .5), Size = UDim2.new(0, 1, 1, 0), BackgroundTransparency = .8}, p)
        acc(a, "BackgroundColor3"); acc(b, "BackgroundColor3")
        local d = 11 + rng:NextNumber() * 9
        TS:Create(p, TweenInfo.new(d, EASE.Sine, DIR.InOut, -1, true), {Position = UDim2.fromScale(rng:NextNumber(), rng:NextNumber()), Rotation = 90}):Play()
        TS:Create(a, TweenInfo.new(d / 3, EASE.Sine, DIR.InOut, -1, true), {BackgroundTransparency = .95}):Play()
        TS:Create(b, TweenInfo.new(d / 3, EASE.Sine, DIR.InOut, -1, true), {BackgroundTransparency = .95}):Play()
    end

    for k = 1, 2 do
        local aur = new("Frame", {AnchorPoint = half, Position = UDim2.fromScale(.5, k == 1 and .35 or .7), Size = UDim2.fromScale(1.6, .2), Rotation = k == 1 and -14 or 10, BackgroundTransparency = .9}, main)
        acc(aur, "BackgroundColor3", function() return k == 1 and accent or Util.shift(accent) end)
        new("UIGradient", {Rotation = 90, Transparency = NumberSequence.new({nk(0, 1), nk(.5, 0), nk(1, 1)})}, aur)
        TS:Create(aur, TweenInfo.new(13 + k * 4, EASE.Sine, DIR.InOut, -1, true), {Position = UDim2.fromScale(.5, k == 1 and .65 or .3), Rotation = k == 1 and -4 or 18, BackgroundTransparency = .94}):Play()
    end

    for k = 1, 3 do
        local y = .22 + k * .2
        local line = new("Frame", {AnchorPoint = Vector2.new(0, .5), Position = UDim2.fromScale(0, y), Size = UDim2.new(1, 0, 0, 1), BackgroundTransparency = .95}, main)
        acc(line, "BackgroundColor3")
        local pk = new("Frame", {AnchorPoint = half, Position = UDim2.fromScale(-.1, y), Size = UDim2.fromOffset(34, 1), BackgroundTransparency = .35, BackgroundColor3 = WHITE}, main)
        new("UIGradient", {Transparency = NumberSequence.new({nk(0, 1), nk(.8, 0), nk(1, 1)})}, pk)
        acc(pk, "BackgroundColor3", function() return accent:Lerp(WHITE, .45) end)
        TS:Create(pk, TweenInfo.new(5 + k * 1.3, EASE.Linear, DIR.Out, -1, false, k * 1.7), {Position = UDim2.fromScale(1.1, y)}):Play()
    end

    for i = 0, 19 do
        local t = new("Frame", {Position = UDim2.new(0, 1, 0, TOP + 8 + i * 9), Size = UDim2.fromOffset(i % 5 == 0 and 5 or 3, 1), BackgroundTransparency = .86}, main)
        acc(t, "BackgroundColor3")
        task.delay(i * .09, function()
            if t.Parent then TS:Create(t, TweenInfo.new(1.1, EASE.Sine, DIR.InOut, -1, true, 1.6), {BackgroundTransparency = .35}):Play() end
        end)
    end

    local grain = {}
    for i = 1, 26 do
        grain[i] = new("Frame", {Size = UDim2.fromOffset(1, 1), BackgroundTransparency = .93, BackgroundColor3 = WHITE, Position = UDim2.fromScale(rng:NextNumber(), rng:NextNumber())}, main)
    end
    task.spawn(function()
        while main.Parent do
            task.wait(.24)
            if main.Visible then
                for _, g in ipairs(grain) do
                    g.Position = UDim2.fromScale(rng:NextNumber(), rng:NextNumber())
                    g.BackgroundTransparency = .88 + rng:NextNumber() * .09
                end
            end
        end
    end)

    task.spawn(function()
        while main.Parent do
            task.wait(1.4 + rng:NextNumber() * 2.4)
            if main.Parent and main.Visible then
                local g = new("Frame", {AnchorPoint = half, Position = UDim2.fromScale(.05 + rng:NextNumber() * .9, .18 + rng:NextNumber() * .75), Size = UDim2.fromOffset(4, 4), BackgroundTransparency = 1}, main)
                local a = new("Frame", {AnchorPoint = half, Position = UDim2.fromScale(.5, .5), Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = WHITE, BackgroundTransparency = .35}, g)
                local b = new("Frame", {AnchorPoint = half, Position = UDim2.fromScale(.5, .5), Size = UDim2.new(0, 1, 1, 0), BackgroundColor3 = WHITE, BackgroundTransparency = .35}, g)
                TS:Create(g, TweenInfo.new(.9, EASE.Quint, DIR.Out), {Size = UDim2.fromOffset(18, 18), Rotation = 45}):Play()
                TS:Create(a, TweenInfo.new(.9, EASE.Sine), {BackgroundTransparency = 1}):Play()
                TS:Create(b, TweenInfo.new(.9, EASE.Sine), {BackgroundTransparency = 1}):Play()
                task.delay(1, function() if g.Parent then g:Destroy() end end)
            end
        end
    end)

    if UIS.MouseEnabled then
        local lens = new("Frame", {AnchorPoint = half, Size = UDim2.fromOffset(120, 120), BackgroundTransparency = 1, Visible = false}, main)
        Util.round(lens, 60)
        acc(lens, "BackgroundColor3")
        local lensS = Util.stroke(lens, 1, accent, 1)
        acc(lensS, "Color")
        local gp, amt = nil, 0
        cn(RS.Heartbeat, function(dt)
            if not main.Visible then return end
            local m = UIS:GetMouseLocation() - GuiService:GetGuiInset()
            local ap, sz = main.AbsolutePosition, main.AbsoluteSize
            local inside = m.X >= ap.X and m.X <= ap.X + sz.X and m.Y >= ap.Y and m.Y <= ap.Y + sz.Y
            local sc = math.max(mscale.Scale, .01)
            if inside then
                local goal = (m - ap) / sc
                gp = gp and gp:Lerp(goal, 1 - math.exp(-dt * 10)) or goal
                lens.Position = UDim2.fromOffset(gp.X, gp.Y)
            end
            amt += ((inside and 1 or 0) - amt) * (1 - math.exp(-dt * 6))
            lens.Visible = amt > .02
            lens.BackgroundTransparency = 1 - .06 * amt
            lensS.Transparency = 1 - .22 * amt
        end)
    end
end

local top = __AuraFixUtil.new("Frame",
    {Size = UDim2.new(1, 0, 0, TOP),
    BackgroundColor3 = C.bar},
    main)
local title = __AuraFixUtil.lbl(top,
    "AURA",
    16,
    WHITE,
    {Position = UDim2.fromOffset(12,
    0),
    Size = UDim2.fromOffset(56,
    TOP),
    Font = Enum.Font.GothamBlack})
__AuraFixUtil.loop(__AuraFixUtil.grad(title,
    function() return ColorSequence.new({ColorSequenceKeypoint.new(0,
    accent),
    ColorSequenceKeypoint.new(.5,
    __AuraFixUtil.light(accent)),
    ColorSequenceKeypoint.new(1,
    accent)}) end,
    {Offset = Vector2.new(-.5,
    0)}),
    {Offset = Vector2.new(.5,
    0)},
    1.8)
title.Active = true
local brandDivider = __AuraFixUtil.new("Frame", {Position = UDim2.fromOffset(65, 9), Size = UDim2.fromOffset(1, 18), BackgroundColor3 = C.border, BackgroundTransparency = .25}, top)
local brandTag = __AuraFixUtil.lbl(top, "AURA / PERSONAL SPACE", 6, C.sub, {Position = UDim2.fromOffset(72, 1), Size = UDim2.fromOffset(112, TOP - 2), Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left})
bind(brandTag, "AURA / PERSONAL SPACE")
brandTag.TextTransparency = .08
brandTag.Active = true
local brandDot = __AuraFixUtil.new("Frame", {Position = UDim2.fromOffset(72, TOP - 7), Size = UDim2.fromOffset(3, 3), BackgroundColor3 = accent, BackgroundTransparency = .08}, top)
__AuraFixUtil.round(brandDot, 3)
local brandDotScale = __AuraFixUtil.new("UIScale", {Scale = 1}, brandDot)
TS:Create(brandDotScale, TweenInfo.new(1.4, EASE.Sine, DIR.InOut, -1, true), {Scale = 1.8}):Play()
local line = __AuraFixUtil.new("Frame",
    {Position = UDim2.new(0,
    0,
    1,
    -2),
    Size = UDim2.new(1,
    0,
    0,
    2)},
    top)
__AuraFixUtil.acc(line,
    "BackgroundColor3")
__AuraFixUtil.loop(__AuraFixUtil.new("UIGradient",
    {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,
    .9),
    NumberSequenceKeypoint.new(.5,
    0),
    NumberSequenceKeypoint.new(1,
    .9)}),
    Offset = Vector2.new(-1,
    0)},
    line),
    {Offset = Vector2.new(1,
    0)},
    2.2)

local mini = {}
local miniF = __AuraFixUtil.new("Frame",
    {BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(1,
    .5),
    Position = UDim2.new(1,
    -188,
    .5,
    0),
    Size = UDim2.fromOffset(16,
    12)},
    top)
for k = 1, 3 do
	local b = __AuraFixUtil.new("Frame",
	    {AnchorPoint = Vector2.new(0,
	    1),
	    Position = UDim2.new(0,
	    (k - 1) * 6,
	    1,
	    0),
	    Size = UDim2.fromOffset(4,
	    3)},
	    miniF)
	__AuraFixUtil.round(b,
	    2); __AuraFixUtil.acc(b,
	    "BackgroundColor3")
	mini[k] = {f = b,
	    h = 3}
end

function __AuraFixUtil.topBtn(kind, n)
	local key = kind == "close" and "bad" or "warn"
	local function base() return C.card2:Lerp(C.card, .4) end
	local b = __AuraFixUtil.new("TextButton",
	    {Text = "",
	    AutoButtonColor = false,
	    BackgroundColor3 = base(),
	    Size = UDim2.fromOffset(28, 22),
	    AnchorPoint = Vector2.new(1, .5),
	    Position = UDim2.new(1, -8 - (n - 1) * 34, .5, -1)},
	    top)
	__AuraFixUtil.round(b, 7)
	__AuraFixUtil.press(b)
	__AuraFixUtil.acc(b, "BackgroundColor3", base)
	__AuraFixUtil.new("UIGradient", {Rotation = 90, Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.new(.74, .74, .8))}, b)
	local st = __AuraFixUtil.stroke(b, 1, C.border, .45)
	__AuraFixUtil.acc(st, "Color", function() return C.border end)
	local icon = __AuraFixUtil.new("Frame", {AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1, ZIndex = 6}, b)
	local sc = __AuraFixUtil.new("UIScale", {Scale = 1}, icon)
	local bars = {}
	local function bar(w, rot, tr)
		local f = __AuraFixUtil.new("Frame", {AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), Size = UDim2.fromOffset(w, 2), Rotation = rot, BackgroundColor3 = C.text:Lerp(C.sub, .45), BackgroundTransparency = tr or 0, ZIndex = 6}, icon)
		__AuraFixUtil.round(f, 1)
		__AuraFixUtil.acc(f, "BackgroundColor3", function() return C.text:Lerp(C.sub, .45) end)
		return f
	end
	if kind == "close" then
		bars.a = bar(13, 45)
		bars.b = bar(13, -45)
	else
		bars.a = bar(11, 0)
		bars.b = bar(11, 90, 1)
		__AuraFixUtil.colBars = bars
	end
	local function hoverColor() return C[key] end
	local function restColor() return C.text:Lerp(C.sub, .45) end
	cn(b.MouseEnter, function()
		tw(st, {Transparency = .05, Color = C[key]}, .2)
		tw(b, {BackgroundColor3 = C[key]:Lerp(C.card2, .72)}, .2)
		tw(bars.a, {BackgroundColor3 = hoverColor()}, .2)
		tw(bars.b, {BackgroundColor3 = hoverColor()}, .2)
		tw(sc, {Scale = 1.15}, .25, EASE.Back)
		if kind == "close" then
			tw(bars.a, {Rotation = 135}, .35, EASE.Back)
			tw(bars.b, {Rotation = 45}, .35, EASE.Back)
		end
	end)
	cn(b.MouseLeave, function()
		tw(st, {Transparency = .45, Color = C.border}, .25)
		tw(b, {BackgroundColor3 = base()}, .25)
		tw(bars.a, {BackgroundColor3 = restColor()}, .25)
		tw(bars.b, {BackgroundColor3 = restColor()}, .25)
		tw(sc, {Scale = 1}, .25, EASE.Back)
		if kind == "close" then
			tw(bars.a, {Rotation = 45}, .35, EASE.Back)
			tw(bars.b, {Rotation = -45}, .35, EASE.Back)
		end
	end)
	return b
end
function __AuraFixUtil.setColIcon(plus)
	local bars = __AuraFixUtil.colBars
	if not bars then return end
	tw(bars.b, {BackgroundTransparency = plus and 0 or 1}, .25, EASE.Quint)
end
local closeB, colB = __AuraFixUtil.topBtn("close", 1), __AuraFixUtil.topBtn("min", 2)

__AuraFixUtil.drag(top,
    holder,
    function(W,
    H) return 40,
    W - 40,
    0,
    H - 40 end)

local side = __AuraFixUtil.new("Frame",
    {Position = UDim2.fromOffset(6,
    TOP + 8),
    Size = UDim2.new(0,
    SB,
    1,
    -TOP - 14),
    BackgroundTransparency = 1},
    main)
local sideDivider = __AuraFixUtil.new("Frame",
    {Position = UDim2.fromOffset(SB + 7,
    TOP + 14),
    Size = UDim2.new(0,
    1,
    1,
    -TOP - 28),
    BackgroundColor3 = WHITE,
    BackgroundTransparency = .92},
    main)
local CPOS = UDim2.fromOffset(SB + 12,
    TOP + 8)
local content = __AuraFixUtil.new("CanvasGroup",
    {Position = CPOS,
    Size = UDim2.new(1,
    -SB - 18,
    1,
    -TOP - 14),
    BackgroundTransparency = 1},
    main)
local isCollapsed, collapseToken = false, 0
local fullMainSize = UDim2.fromScale(1,
    1)
;(function()
local collapsedMainSize = UDim2.new(1,
    0,
    0,
    TOP)

function __AuraFixUtil.setOpen(v)
    if opened == v then return end
    opened = v; openTok += 1; if __AuraFixUtil.playUiSound then __AuraFixUtil.playUiSound(v and "open" or "close") end
    local my = openTok
    local resting = UDim2.fromScale(.5,
        0)
    if v then
        if isCollapsed then
            isCollapsed = false
            collapseToken += 1
            __AuraFixUtil.setColIcon(false)
            main.Size = fullMainSize
            content.Visible = true
            content.GroupTransparency = 0
            side.Visible = true
            sideDivider.Visible = true
        end
        main.Visible = true
        main.Position = resting + UDim2.fromOffset(0,
            22)
        main.Rotation = -2.2
        main.GroupTransparency = 1
        mscale.Scale = baseScale * .82
        tw(blur,
            {Size = blurOn and 13 or 0},
            .72,
            EASE.Sine)
        tw(main,
            {GroupTransparency = baseGT,
            Position = resting,
            Rotation = 0},
            .68,
            EASE.Quint,
            DIR.Out)
        tw(mscale,
            {Scale = baseScale},
            .72,
            EASE.Back,
            DIR.Out)
    else
        tw(main,
            {GroupTransparency = 1,
            Position = resting + UDim2.fromOffset(0,
            22),
            Rotation = 2.2},
            .46,
            EASE.Quint,
            DIR.In)
        tw(blur,
            {Size = 0},
            .48,
            EASE.Sine)
        tw(mscale,
            {Scale = baseScale * .86},
            .46,
            EASE.Quint,
            DIR.In)
        task.delay(.48,
            function() if openTok == my then main.Visible = false; main.Rotation = 0 end end)
    end
end
cn(closeB.Activated,
    function() __AuraFixUtil.setOpen(false) end)

local function setCollapsed(value)
    if isCollapsed == value then return end
    isCollapsed = value
    collapseToken += 1
    local token = collapseToken; if __AuraFixUtil.playUiSound then __AuraFixUtil.playUiSound(value and "off" or "on") end
    __AuraFixUtil.setColIcon(value)
    if value then

        tw(content,
            {GroupTransparency = 1},
            .14,
            EASE.Sine)
        tw(main,
            {Size = collapsedMainSize},
            .32,
            EASE.Quint,
            DIR.Out)
        task.delay(.16,
            function()
            if collapseToken == token and isCollapsed then
                content.Visible = false
                side.Visible = false
                sideDivider.Visible = false
            end
        end)
    else
        content.Visible = true
        side.Visible = true
        sideDivider.Visible = true
        content.GroupTransparency = 1
        tw(main,
            {Size = fullMainSize},
            .38,
            EASE.Back,
            DIR.Out)
        tw(content,
            {GroupTransparency = 0},
            .3,
            EASE.Quint,
            DIR.Out)
    end
end
cn(colB.Activated,
    function()
    if not opened then return end
    setCollapsed(not isCollapsed)
end)

local fab = __AuraFixUtil.new("TextButton",
    {Text = "A",
    Font = Enum.Font.GothamBlack,
    TextSize = 20,
    TextColor3 = WHITE,
    AutoButtonColor = false,
    Size = UDim2.fromOffset(46,
    46),
    Position = UDim2.new(0,
    14,
    .5,
    -23)},
    gui)
__AuraFixUtil.round(fab,
    23); __AuraFixUtil.acc(fab,
    "BackgroundColor3"); __AuraFixUtil.press(fab,
    true)
local fs = __AuraFixUtil.stroke(fab,
    2,
    accent,
    .5); __AuraFixUtil.acc(fs,
    "Color")
TS:Create(fs,
    TweenInfo.new(1.4,
    EASE.Sine,
    DIR.InOut,
    -1,
    true),
    {Thickness = 6,
    Transparency = .9}):Play()
local fabDrag = __AuraFixUtil.drag(fab,
    fab,
    function(W,
    H) return 0,
    W - 46,
    0,
    H - 46 end)
cn(fab.Activated,
    function()
	if fabDrag.moved then return end
	__AuraFixUtil.setOpen(not opened)
	tw(fab,
	    {Rotation = fab.Rotation + 360},
	    .7,
	    EASE.Back)
end)

local cols = {Color3.fromRGB(130,
    100,
    255),
    Color3.fromRGB(0,
    200,
    255),
    Color3.fromRGB(255,
    85,
    150),
    Color3.fromRGB(60,
    220,
    130),
    Color3.fromRGB(255,
    160,
    50),
    Color3.fromRGB(255,
    75,
    85)}
local swb = {}
function __AuraFixUtil.mark(idx)
	for k, b in pairs(swb) do tw(b.S,
	    {Transparency = k == idx and 0 or 1},
	    .25) end
end
function __AuraFixUtil.setAccent(col,
    idx,
    instant)
	accent = col
    cfg.customAccent = true
	cfg.accent = {col.R,
	    col.G,
	    col.B}
	for _, f in ipairs(reg) do f(instant) end
	__AuraFixUtil.mark(idx)
end

function __AuraFixUtil.card(p,
    h)
	local f = __AuraFixUtil.new("Frame",
	    {Size = UDim2.new(1,
	    0,
	    0,
	    h),
	    BackgroundColor3 = C.card},
	    p)
	__AuraFixUtil.round(f,
	    8)
	return f, __AuraFixUtil.stroke(f,
	    1,
	    WHITE,
	    .93)
end

function __AuraFixUtil.hov(b,
    f,
    st)
	cn(b.MouseEnter,
	    function()
        if __AuraFixUtil.playUiSound then __AuraFixUtil.playUiSound("hover") end
        tw(st,
	    {Transparency = .75},
	    .2); tw(f,
	    {BackgroundColor3 = C.card:Lerp(WHITE,
	    .035)},
	    .2) end)
	cn(b.MouseLeave,
	    function() tw(st,
	    {Transparency = .93},
	    .25); tw(f,
	    {BackgroundColor3 = C.card},
	    .25) end)
end

function __AuraFixUtil.section(p,
    text)
	local f = __AuraFixUtil.new("Frame",
	    {Size = UDim2.new(1,
	    0,
	    0,
	    18),
	    BackgroundTransparency = 1},
	    p)
	local bar = __AuraFixUtil.new("Frame",
	    {AnchorPoint = Vector2.new(0,
	    .5),
	    Position = UDim2.new(0,
	    1,
	    .5,
	    1),
	    Size = UDim2.fromOffset(3,
	    10)},
	    f)
	__AuraFixUtil.round(bar,
	    2); __AuraFixUtil.acc(bar,
	    "BackgroundColor3")
	__AuraFixUtil.lbl(f,
	    text,
	    11,
	    C.sub,
	    {Position = UDim2.fromOffset(10,
	    0),
	    Size = UDim2.new(1,
	    -10,
	    1,
	    0),
	    Font = Enum.Font.GothamBold})
	return f
end

function __AuraFixUtil.row(p,
    h)
	local f = __AuraFixUtil.new("Frame",
	    {Size = UDim2.new(1,
	    0,
	    0,
	    h),
	    BackgroundTransparency = 1},
	    p)
	__AuraFixUtil.new("UIListLayout",
	    {FillDirection = Enum.FillDirection.Horizontal,
	    Padding = UDim.new(0,
	    6)},
	    f)
	return f
end

function __AuraFixUtil.button(p,
    text,
    cb,
    primary,
    size)
	local b = __AuraFixUtil.new("TextButton",
	    {Font = Enum.Font.GothamBold,
	    TextSize = 13,
	    TextColor3 = C.text,
	    AutoButtonColor = false,
	    BackgroundColor3 = C.card2,
	    Size = size or UDim2.new(1,
	    0,
	    0,
	    32)},
	    p)
	bind(b,
	    text)
	__AuraFixUtil.round(b,
	    8); __AuraFixUtil.press(b)
	if primary then __AuraFixUtil.acc(b,
	    "BackgroundColor3") end
	if cb then cn(b.Activated,
	    cb) end
	return b
end

function __AuraFixUtil.toggle(p,
    text,
    def,
    cb,
    key)
	local originalDef = def and true or false
	local f, st = __AuraFixUtil.card(p,
	    36)
    f.Name = "Control_" .. tostring(text)
	__AuraFixUtil.lbl(f,
	    text,
	    13,
	    nil,
	    {Position = UDim2.fromOffset(10,
	    0),
	    Size = UDim2.new(1,
	    -60,
	    1,
	    0)})
	local b = __AuraFixUtil.new("TextButton",
	    {Text = "",
	    AutoButtonColor = false,
	    BackgroundTransparency = 1,
	    Size = UDim2.fromScale(1,
	    1)},
	    f)
	local fromCfg = key and cfg[key] ~= nil
	local on = def and true or false
	if fromCfg then on = cfg[key] and true or false end
	local sw = __AuraFixUtil.new("Frame",
	    {AnchorPoint = Vector2.new(1,
	    .5),
	    Position = UDim2.new(1,
	    -10,
	    .5,
	    0),
	    Size = UDim2.fromOffset(38,
	    20)},
	    f)
	__AuraFixUtil.round(sw,
	    10)
	__AuraFixUtil.acc(sw,
	    "BackgroundColor3",
	    function() return on and accent or C.off end)
	local knob = __AuraFixUtil.new("Frame",
	    {BackgroundColor3 = WHITE,
	    AnchorPoint = Vector2.new(0,
	    .5),
	    Size = UDim2.fromOffset(14,
	    14),
	    Position = UDim2.new(0,
	    3,
	    .5,
	    0)},
	    sw)
	__AuraFixUtil.round(knob,
	    7)
	local held = false
	local function place(fast)
		local w = held and 18 or 14
		local props = {Size = UDim2.fromOffset(w,
		    14),
		    Position = UDim2.new(0,
		    on and 35 - w or 3,
		    .5,
		    0)}
		if fast then for k, v in pairs(props) do knob[k] = v end else tw(knob,
		    props,
		    .3,
		    EASE.Back) end
	end
	place(true)
	local obj = {Default = originalDef}
	function obj.Set(v,
	    silent)
		on = v and true or false
		if key then cfg[key] = on end
		tw(sw,
		    {BackgroundColor3 = on and accent or C.off},
		    .2)
		place()
		if not silent and cb then cb(on) end
	end
	cn(b.InputBegan,
	    function(i) if __AuraFixUtil.isPress(i) then held = true; place() end end)
	cn(b.InputEnded,
	    function(i) if __AuraFixUtil.isPress(i) then held = false; place() end end)
	cn(b.Activated,
	    function() obj.Set(not on); if __AuraFixUtil.playUiSound then __AuraFixUtil.playUiSound(on and "on" or "off") end end)
	__AuraFixUtil.hov(b,
	    f,
	    st)
	if key then ctl[key] = obj; cfg[key] = on end
	if fromCfg and cb then cb(on) end
	return obj
end

function __AuraFixUtil.slider(p,
    text,
    min,
    max,
    def,
    fmt,
    cb,
    step,
    key,
    commit)
	local originalDef = def
	local f, st = __AuraFixUtil.card(p,
	    50)
	__AuraFixUtil.lbl(f,
	    text,
	    13,
	    nil,
	    {Position = UDim2.fromOffset(10,
	    5),
	    Size = UDim2.new(1,
	    -90,
	    0,
	    20)})
	local val = __AuraFixUtil.lbl(f,
	    "",
	    12,
	    C.sub,
	    {AnchorPoint = Vector2.new(1,
	    0),
	    Position = UDim2.new(1,
	    -10,
	    0,
	    5),
	    Size = UDim2.fromOffset(76,
	    20),
	    TextXAlignment = Enum.TextXAlignment.Right})
	local hit = __AuraFixUtil.new("TextButton",
	    {Text = "",
	    AutoButtonColor = false,
	    BackgroundTransparency = 1,
	    Position = UDim2.fromOffset(0,
	    26),
	    Size = UDim2.new(1,
	    0,
	    0,
	    24)},
	    f)
	local track = __AuraFixUtil.new("Frame",
	    {BackgroundColor3 = C.card2,
	    AnchorPoint = Vector2.new(0,
	    .5),
	    Position = UDim2.new(0,
	    10,
	    .5,
	    0),
	    Size = UDim2.new(1,
	    -20,
	    0,
	    6)},
	    hit)
	__AuraFixUtil.round(track,
	    3)
	local fill = __AuraFixUtil.new("Frame",
	    {BackgroundColor3 = WHITE,
	    Size = UDim2.fromScale(0,
	    1)},
	    track)
	__AuraFixUtil.round(fill,
	    3)
	__AuraFixUtil.grad(fill,
	    function() return ColorSequence.new(accent:Lerp(Color3.new(0,
	    0,
	    0),
	    .3),
	    accent) end)
	local knob = __AuraFixUtil.new("Frame",
	    {BackgroundColor3 = WHITE,
	    AnchorPoint = Vector2.new(.5,
	    .5),
	    Size = UDim2.fromOffset(14,
	    14),
	    Position = UDim2.fromScale(0,
	    .5),
	    ZIndex = 2},
	    track)
	__AuraFixUtil.round(knob,
	    7)
	local ks = __AuraFixUtil.stroke(knob,
	    0,
	    accent,
	    .55); __AuraFixUtil.acc(ks,
	    "Color")
	local fromCfg = key and cfg[key] ~= nil
	if fromCfg then def = cfg[key] end
	local obj = {Label = val,
	    Dragging = false,
	    Default = originalDef}
	local cur = def
	local function set(v, silent, instant)
		v = math.clamp(v,
		    min,
		    max)
		if step then v = math.floor(v / step + .5) * step end
		cur = v
		if key then cfg[key] = v end
		if not instant and obj.lastTick ~= v then obj.lastTick = v; if __AuraFixUtil.playUiSound then __AuraFixUtil.playUiSound("tick") end end
		local a = (v - min) / (max - min)
		if instant then
			fill.Size = UDim2.fromScale(a,
			    1); knob.Position = UDim2.fromScale(a,
			    .5)
		else
			tw(fill,
			    {Size = UDim2.fromScale(a,
			    1)},
			    .12,
			    EASE.Quad)
			tw(knob,
			    {Position = UDim2.fromScale(a,
			    .5)},
			    .12,
			    EASE.Quad)
		end
		local s = fmt and fmt(v) or tostring(v)
		if val.Text ~= s then val.Text = s end
		if not silent and cb and not (commit and obj.Dragging) then cb(v) end
	end
	local function fromX(x)
		set(min + (max - min) * math.clamp((x - track.AbsolutePosition.X) / track.AbsoluteSize.X,
		    0,
		    1))
	end
	cn(hit.InputBegan,
	    function(i)
		if not __AuraFixUtil.isPress(i) then return end
		obj.Dragging = true
		local sf = f:FindFirstAncestorOfClass("ScrollingFrame")
		if sf then sf.ScrollingEnabled = false end
		fromX(i.Position.X)
		tw(knob,
		    {Size = UDim2.fromOffset(19,
		    19)},
		    .15); tw(ks,
		    {Thickness = 5},
		    .2); tw(val,
		    {TextColor3 = accent},
		    .15)
		local conn
		conn = UIS.InputChanged:Connect(function(c)
			if c == i or c.UserInputType == Enum.UserInputType.MouseMovement then fromX(c.Position.X) end
		end)
		i.Changed:Connect(function()
			if i.UserInputState == Enum.UserInputState.End then
				conn:Disconnect(); obj.Dragging = false
				if sf then sf.ScrollingEnabled = true end
				if commit and cb then cb(cur) end
				tw(knob,
				    {Size = UDim2.fromOffset(14,
				    14)},
				    .25,
				    EASE.Back); tw(ks,
				    {Thickness = 0},
				    .3); tw(val,
				    {TextColor3 = C.sub},
				    .3)
			end
		end)
	end)
	__AuraFixUtil.hov(hit,
	    f,
	    st)
	obj.Set = set
	function obj.Refresh() set(cur,
	    true,
	    true) end
	set(def,
	    not fromCfg,
	    true)
	if key then ctl[key] = obj end
	return obj
end

function __AuraFixUtil.segment(p,
    text,
    opts,
    cb,
    def,
    key)
	local originalDef = def or 1
	local f, st = __AuraFixUtil.card(p,
	    36)
	__AuraFixUtil.lbl(f,
	    text,
	    13,
	    nil,
	    {Position = UDim2.fromOffset(10,
	    0),
	    Size = UDim2.new(.34,
	    -10,
	    1,
	    0)})
	local seg = __AuraFixUtil.new("Frame",
	    {BackgroundColor3 = C.card2,
	    AnchorPoint = Vector2.new(1,
	    .5),
	    Position = UDim2.new(1,
	    -8,
	    .5,
	    0),
	    Size = UDim2.new(.66,
	    -12,
	    0,
	    24)},
	    f)
	__AuraFixUtil.round(seg,
	    6)
	local n = #opts
	local ind = __AuraFixUtil.new("Frame",
	    {Size = UDim2.new(1 / n,
	    -4,
	    1,
	    -4),
	    Position = UDim2.new(0,
	    2,
	    0,
	    2)},
	    seg)
	__AuraFixUtil.round(ind,
	    5); __AuraFixUtil.acc(ind,
	    "BackgroundColor3")
	local btns, cur = {}, 1
	local obj = {Default = originalDef}
	function obj.Set(i,
	    silent,
	    fast)
		i = math.clamp(math.floor(i + .5),
		    1,
		    n)
		cur = i
		if key then cfg[key] = i end
		local pos = UDim2.new((i - 1) / n,
		    2,
		    0,
		    2)
		if fast then ind.Position = pos else tw(ind,
		    {Position = pos},
		    .35,
		    EASE.Back) end
		for k, b in ipairs(btns) do
			local c = k == i and WHITE or C.sub
			if fast then b.TextColor3 = c else tw(b,
			    {TextColor3 = c},
			    .2) end
		end
		if not silent and cb then cb(i) end
	end
	for k, o in ipairs(opts) do
		local b = __AuraFixUtil.new("TextButton",
		    {Font = Enum.Font.GothamBold,
		    TextSize = n > 2 and 10 or 11,
		    TextColor3 = C.sub,
		    BackgroundTransparency = 1,
		    AutoButtonColor = false,
		    Position = UDim2.fromScale((k - 1) / n,
		    0),
		    Size = UDim2.fromScale(1 / n,
		    1),
		    ZIndex = 2},
		    seg)
		bind(b,
		    o)
		btns[k] = b
		cn(b.Activated,
		    function() if cur ~= k then if __AuraFixUtil.playUiSound then __AuraFixUtil.playUiSound("click") end; obj.Set(k) end end)
		cn(b.MouseEnter,
		    function()
            if __AuraFixUtil.playUiSound then __AuraFixUtil.playUiSound("hover") end
            tw(st,
		    {Transparency = .75},
		    .2) end)
		cn(b.MouseLeave,
		    function() tw(st,
		    {Transparency = .93},
		    .25) end)
	end
	local fromCfg = key and cfg[key] ~= nil
	obj.Set(fromCfg and cfg[key] or def or 1,
	    not fromCfg,
	    true)
	if key then ctl[key] = obj end
	return obj
end

__AuraFixUtil.TAB_STEP, __AuraFixUtil.TAB_H = 25, 22
local pages, order = {}, {"Музыка", "Онлайн", "Визуал", "Графика", "Эффекты", "Игрок", "Бой", "Настройки"}
__AuraFixUtil.PAGE_ALIAS = {["Система"] = "Настройки"}
function __AuraFixUtil.page(name)
	local real = __AuraFixUtil.PAGE_ALIAS[name] or name
	if pages[real] then pages[name] = pages[real]; return pages[real] end
	local p = __AuraFixUtil.new("ScrollingFrame",
	    {Name = real,
	    Size = UDim2.fromScale(1,
	    1),
	    BackgroundTransparency = 1,
	    ScrollBarThickness = 3,
	    CanvasSize = UDim2.new(),
	    AutomaticCanvasSize = Enum.AutomaticSize.Y,
	    ScrollingDirection = Enum.ScrollingDirection.Y,
	    Visible = false,
	    ScrollBarImageTransparency = .3},
	    content)
	__AuraFixUtil.new("UIListLayout",
	    {Padding = UDim.new(0,
	    6)},
	    p)
	__AuraFixUtil.new("UIPadding",
	    {PaddingRight = UDim.new(0,
	    6),
	    PaddingBottom = UDim.new(0,
	    6),
	    PaddingTop = UDim.new(0,
	    2)},
	    p)
	__AuraFixUtil.acc(p,
	    "ScrollBarImageColor3")
	pages[real] = p
	if name ~= real then pages[name] = p end
	return p
end

function __AuraFixUtil.fmtT(s) s = math.floor(s); return string.format("%d:%02d",
    s // 60,
    s % 60) end

local sound = __AuraFixUtil.new("Sound",
    {Name = "AuraSound",
    Volume = 1},
    SoundService)
local pitch = __AuraFixUtil.new("PitchShiftSoundEffect", {Octave = 1, Enabled = false}, sound)
local FX = {}
FX.pitch2 = __AuraFixUtil.new("PitchShiftSoundEffect", {Octave = 1, Enabled = false}, sound)
local eq = __AuraFixUtil.new("EqualizerSoundEffect", {LowGain = 0, MidGain = 0, HighGain = 0}, sound)
FX.eq2 = __AuraFixUtil.new("EqualizerSoundEffect", {LowGain = 0, MidGain = 0, HighGain = 0}, sound)
FX.eq3 = __AuraFixUtil.new("EqualizerSoundEffect", {LowGain = 0, MidGain = 0, HighGain = 0}, sound)
FX.eqW = __AuraFixUtil.new("EqualizerSoundEffect", {LowGain = 0, MidGain = 0, HighGain = 0}, sound)
FX.eqS = __AuraFixUtil.new("EqualizerSoundEffect", {LowGain = 0, MidGain = 0, HighGain = 0}, sound)
FX.eqR = __AuraFixUtil.new("EqualizerSoundEffect", {LowGain = 0, MidGain = 0, HighGain = 0}, sound)
FX.distortion = __AuraFixUtil.new("DistortionSoundEffect", {Enabled = false, Level = .08}, sound)
FX.sat = __AuraFixUtil.new("DistortionSoundEffect", {Enabled = false, Level = .04}, sound)
FX.chorus = __AuraFixUtil.new("ChorusSoundEffect", {Enabled = false, Depth = .4, Mix = .35, Rate = .9}, sound)
FX.chorus2 = __AuraFixUtil.new("ChorusSoundEffect", {Enabled = false, Depth = .75, Mix = .3, Rate = .27}, sound)
FX.flange = __AuraFixUtil.new("FlangeSoundEffect", {Enabled = false, Depth = .45, Mix = .4, Rate = .3}, sound)
FX.tremolo = __AuraFixUtil.new("TremoloSoundEffect", {Enabled = false, Depth = .5, Duty = .5, Frequency = 5}, sound)
FX.comp = __AuraFixUtil.new("CompressorSoundEffect", {Enabled = false, Attack = .03, Release = .15, Ratio = 3, Threshold = -22, GainMakeup = 0}, sound)
FX.limit = __AuraFixUtil.new("CompressorSoundEffect", {Enabled = false, Attack = .01, Release = .12, Ratio = 20, Threshold = -3, GainMakeup = 0}, sound)
local echo = __AuraFixUtil.new("EchoSoundEffect", {Enabled = false, Delay = .35, Feedback = .3, DryLevel = 0, WetLevel = -14}, sound)
local reverb = __AuraFixUtil.new("ReverbSoundEffect", {Enabled = false, DecayTime = 2.4, DryLevel = -1.5, WetLevel = -11, Density = 1, Diffusion = .9}, sound)
local function setFxPriority(effect, priority)
    pcall(function() effect.Priority = priority end)
end
for _, entry in ipairs({
    {eq, 100}, {FX.eq2, 99}, {FX.eq3, 98}, {FX.eqW, 90}, {FX.eqS, 89}, {FX.eqR, 88},
    {FX.distortion, 80}, {FX.sat, 79}, {FX.chorus, 72}, {FX.chorus2, 71},
    {FX.flange, 70}, {FX.tremolo, 69}, {echo, 60}, {reverb, 59}, {FX.comp, 30}, {FX.limit, 20},
}) do
    setFxPriority(entry[1], entry[2])
end
local S = {speed = 1,
    semi = 0,
    tape = true,
    db = 0}
__AuraFixUtil.M = {mod = 1, trimDb = 0, speedMul = 1, speedMod = 1, autoTrim = true, token = 0, ph = {}, P = {}}
function __AuraFixUtil.applyAudio()
	local M = __AuraFixUtil.M
	sound.PlaybackSpeed = math.max(.05, S.speed * M.speedMul * M.speedMod)
	local target = 2 ^ (S.semi / 12) * (S.tape and S.speed or 1)
	local oct = math.clamp(target / S.speed,
	    .5,
	    2)
	pitch.Octave = oct
	pitch.Enabled = math.abs(oct - 1) > .001
	sound.Volume = math.min(10 ^ ((S.db + M.trimDb) / 20),
	    10) * M.mod
end
function __AuraFixUtil.retrim()
	local M = __AuraFixUtil.M
	if not M.autoTrim then
		M.trimDb = 0
	else
        local gains = {
            eq.LowGain, eq.MidGain, eq.HighGain,
            FX.eq2.LowGain, FX.eq2.MidGain, FX.eq2.HighGain,
            FX.eq3.LowGain, FX.eq3.MidGain, FX.eq3.HighGain,
            FX.eqW.LowGain, FX.eqW.MidGain, FX.eqW.HighGain,
            FX.eqS.LowGain, FX.eqS.MidGain, FX.eqS.HighGain,
            FX.eqR.LowGain, FX.eqR.MidGain, FX.eqR.HighGain,
        }
        local maxBoost, sumBoost = 0, 0
        for _, g in ipairs(gains) do
            g = tonumber(g) or 0
            if g > 0 then
                sumBoost += g
                if g > maxBoost then maxBoost = g end
            end
        end
        local trim = math.max(maxBoost * .62, sumBoost * .34)
        if FX.comp.Enabled then trim += math.max(0, FX.comp.GainMakeup) * .72 end
        if FX.sat.Enabled then trim += math.max(0, FX.sat.Level) * 3 end
        if FX.distortion.Enabled then trim += math.max(0, FX.distortion.Level) * 2 end
        M.trimDb = -math.min(18, trim)
	end
	__AuraFixUtil.applyAudio()
end

local nameL, statusL, box, play, artL, metaL
local playTok = 0
local resumeTrackBtn
local rememberedTrack = type(cfg.lastTrack) == "table" and cfg.lastTrack or nil
local trackMemoryClock = 0
local knownTitles = {}
local queueItems = {}
local queueList, queueStatus
local queueAutoPlay = true
local visualizerStyle = 1
local musicAccentPulse = true
local touched, trackOK, endedF = false, false, false
local spectrumSource, spectrumAnalyzer, spectrumWire
local audioAnalysis = {state = "idle", energy = 0, bpm = nil, mood = "Balanced", sections = nil, realSpectrum = false, variance = 0}
local musicTaste = type(cfg.musicTaste) == "table" and cfg.musicTaste or {}
if type(musicTaste.history) ~= "table" then musicTaste.history = {} end
for i = #musicTaste.history, 1, -1 do
    local item = musicTaste.history[i]
    if type(item) ~= "table" or type(item.title) ~= "string" then table.remove(musicTaste.history, i) end
end
local function musicTasteKey(title, artist)
    local a = tostring(artist or ""):lower():gsub("[%p%c]", " "):gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", "")
    local t = tostring(title or ""):lower():gsub("[%p%c]", " "):gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", "")
    return a .. "|" .. t
end
local function saveMusicTaste()
    cfg.musicTaste = musicTaste
    pcall(__AuraFixUtil.saveCfg)
    if type(__AuraFix_updateMusicTasteUI) == "function" then pcall(__AuraFix_updateMusicTasteUI) end
end
local function recordMusicTaste(title, artist, info)
    title, artist = tostring(title or ""), tostring(artist or "")
    if title == "" or title:match("^%d+$") or #title > 180 then return end
    local key = musicTasteKey(title, artist)
    local now = os.time()
    local found
    for i = #musicTaste.history, 1, -1 do
        local item = musicTaste.history[i]
        if type(item) == "table" and item.key == key then found = item; break end
    end
    if found then
        found.plays = math.min(tonumber(found.plays) or 1, 999) + 1
        found.lastPlayed = now
        if artist ~= "" then found.artist = artist end
        if info and info.album and info.album ~= "" then found.album = tostring(info.album) end
        if info and info.cover and info.cover ~= "" then found.cover = tostring(info.cover) end
        if info and tonumber(info.full or info.dur) then found.duration = tonumber(info.full or info.dur) end
    else
        table.insert(musicTaste.history, 1, {
            key = key, title = title, artist = artist,
            album = info and tostring(info.album or "") or "",
            cover = info and tostring(info.cover or "") or "",
            duration = info and tonumber(info.full or info.dur) or 0,
            plays = 1, lastPlayed = now,
        })
    end
    table.sort(musicTaste.history, function(a, b)
        return (tonumber(a.lastPlayed) or 0) > (tonumber(b.lastPlayed) or 0)
    end)
    while #musicTaste.history > 80 do table.remove(musicTaste.history) end
    saveMusicTaste()
end
local function getMusicTasteArtists(limit)
    local counts = {}
    local now = os.time()
    for _, item in ipairs(musicTaste.history) do
        if type(item) == "table" then
            local artist = tostring(item.artist or "")
            local key = artist:lower():gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", "")
            if key ~= "" then
                local recency = math.exp(-math.max(0, now - (tonumber(item.lastPlayed) or now)) / 1209600)
                local plays = math.clamp(tonumber(item.plays) or 1, 1, 12)
                if not counts[key] then counts[key] = {name = artist, score = 0, plays = 0} end
                counts[key].score += (1 + math.log(plays + 1)) * (.35 + recency)
                counts[key].plays += plays
            end
        end
    end
    local out = {}
    for _, item in pairs(counts) do out[#out + 1] = item end
    table.sort(out, function(a, b) return a.score > b.score end)
    while #out > (limit or 5) do table.remove(out) end
    return out
end
local function clearAudioAnalyzer()
    if spectrumSource then pcall(function() spectrumSource:Stop() end) end
    for _, object in pairs({spectrumWire, spectrumAnalyzer, spectrumSource}) do
        if object and object.Parent then pcall(function() object:Destroy() end) end
    end
    spectrumWire, spectrumAnalyzer, spectrumSource = nil, nil, nil
    audioAnalysis.realSpectrum = false
end
local function analyzeWaveform(source, token)
    if not source or token ~= playTok then return end
    local length = 0
    pcall(function() length = source.TimeLength end)
    if length <= 0 then
        if token == playTok then audioAnalysis.state = "live" end
        return
    end
    local ok, samples = pcall(function() return source:GetWaveformAsync(NumberRange.new(0, length), 32768) end)
    if not ok or type(samples) ~= "table" or #samples < 64 or token ~= playTok then
        if token == playTok then audioAnalysis.state = "live" end
        return
    end
    local count = #samples
    local sumSquares, peak = 0, 0
    for i = 1, count do
        local value = math.abs(tonumber(samples[i]) or 0)
        sumSquares += value * value
        if value > peak then peak = value end
    end
    local rms = math.sqrt(sumSquares / count)
    local rate = math.clamp(count / length, 2, 110)
    local envLen = math.clamp(math.floor(length * rate), 64, count)
    local block = count / envLen
    local env = table.create(envLen, 0)
    local envMean, envSq = 0, 0
    for i = 1, envLen do
        local first = math.floor((i - 1) * block) + 1
        local last = math.min(count, math.max(first, math.floor(i * block)))
        local acc = 0
        for k = first, last do
            local v = tonumber(samples[k]) or 0
            acc += v * v
        end
        local value = math.sqrt(acc / (last - first + 1))
        env[i] = value
        envMean += value
        envSq += value * value
    end
    envMean /= envLen
    local deviation = math.sqrt(math.max(0, envSq / envLen - envMean * envMean))
    if token ~= playTok then return end
    task.wait()
    local sections = {}
    local sectionCount = math.min(160, envLen)
    for index = 1, sectionCount do
        local first = math.floor((index - 1) * envLen / sectionCount) + 1
        local last = math.max(first, math.floor(index * envLen / sectionCount))
        local acc = 0
        for k = first, last do acc += env[k] end
        sections[index] = acc / (last - first + 1)
    end
    local onset = table.create(envLen, 0)
    local prefix = table.create(envLen + 1, 0)
    for i = 2, envLen do onset[i] = math.max(0, env[i] - env[i - 1]) end
    for i = 1, envLen do prefix[i + 1] = prefix[i] + onset[i] end
    local window = math.max(2, math.floor(rate * .6))
    for i = 1, envLen do
        local lo, hi = math.max(1, i - window), math.min(envLen, i + window)
        local mean = (prefix[hi + 1] - prefix[lo]) / (hi - lo + 1)
        local value = onset[i] - mean * 1.1
        onset[i] = value > 0 and value or 0
    end
    local bpm, confidence = nil, 0
    local lagMin = math.max(2, math.floor(rate * 60 / 205))
    local lagMax = math.min(envLen - 3, math.ceil(rate * 60 / 58))
    local r0 = 0
    for i = 1, envLen do r0 += onset[i] * onset[i] end
    r0 /= envLen
    if lagMax > lagMin + 2 and r0 > 1e-12 then
        local corr = {}
        for lag = lagMin - 1, lagMax + 1 do
            local acc = 0
            for i = 1, envLen - lag do acc += onset[i] * onset[i + lag] end
            corr[lag] = acc / (envLen - lag)
            if lag % 5 == 0 then
                task.wait()
                if token ~= playTok then return end
            end
        end
        local bestLag, bestValue = nil, 0
        for lag = lagMin, lagMax do
            local lagBpm = 60 * rate / lag
            local prior = math.exp(-.5 * (math.log(lagBpm / 118, 2) / .85) ^ 2)
            local value = corr[lag] * (.35 + .65 * prior)
            if corr[lag] >= corr[lag - 1] and corr[lag] >= corr[lag + 1] and value > bestValue then
                bestLag, bestValue = lag, value
            end
        end
        if bestLag then
            local a, b, c = corr[bestLag - 1], corr[bestLag], corr[bestLag + 1]
            local denom = a - 2 * b + c
            local delta = denom ~= 0 and math.clamp(.5 * (a - c) / denom, -.5, .5) or 0
            confidence = b / r0
            if confidence >= .05 then
                bpm = math.floor(math.clamp(60 * rate / (bestLag + delta), 55, 200) + .5)
            end
        end
    end
    local energy = math.clamp(rms * 3.1, 0, 1)
    local variation = math.clamp(deviation * 4.5, 0, 1)
    local mood = energy < .17 and (not bpm or bpm < 112) and "Calm" or ((energy > .48 or (bpm and bpm > 138)) and "Intense" or "Balanced")
    if token ~= playTok then return end
    audioAnalysis.energy = energy
    audioAnalysis.bpm = bpm
    audioAnalysis.mood = mood
    audioAnalysis.variance = variation
    audioAnalysis.sections = sections
    audioAnalysis.state = "complete"
    audioAnalysis.peak = peak
    audioAnalysis.confidence = confidence
end

local function setupAudioAnalyzer(id, token)
    clearAudioAnalyzer()
    audioAnalysis.state = "loading"
    audioAnalysis.sections = nil
    audioAnalysis.energy = 0
    audioAnalysis.bpm = nil
    audioAnalysis.mood = "Balanced"
    local okSource, source = pcall(Instance.new, "AudioPlayer")
    local okAnalyzer, analyzer = pcall(Instance.new, "AudioAnalyzer")
    local okWire, wire = pcall(Instance.new, "Wire")
    if not okSource or not okAnalyzer or not okWire then
        if okSource and source then pcall(function() source:Destroy() end) end
        if okAnalyzer and analyzer then pcall(function() analyzer:Destroy() end) end
        if okWire and wire then pcall(function() wire:Destroy() end) end
        audioAnalysis.state = "live"
        return
    end
    spectrumSource, spectrumAnalyzer, spectrumWire = source, analyzer, wire
    local configured = pcall(function()
        source.Name = "AuraTrackAnalysis"
        source.Parent = SoundService
        source.AutoLoad = true
        source.Asset = tostring(id):match("^%d+$") and ("rbxassetid://" .. tostring(id)) or tostring(id)
        analyzer.Name = "AuraSpectrumAnalyzer"
        analyzer.SpectrumEnabled = true
        local values = Enum.AudioWindowSize:GetEnumItems()
        table.sort(values, function(a, b) return a.Value < b.Value end)
        if #values > 0 then analyzer.WindowSize = values[#values] end
        analyzer.Parent = SoundService
        wire.Name = "AuraAnalysisWire"
        wire.Parent = SoundService
        wire.SourceInstance = source
        wire.SourceName = "Output"
        wire.TargetInstance = analyzer
        wire.TargetName = "Input"
    end)
    if not configured then
        clearAudioAnalyzer()
        audioAnalysis.state = "live"
        return
    end
    task.spawn(function()
        local started = os.clock()
        while token == playTok and source.Parent and not source.IsReady and os.clock() - started < 12 do task.wait(.12) end
        if token ~= playTok then return end
        if not source.Parent or not source.IsReady then
            clearAudioAnalyzer()
            audioAnalysis.state = "live"
            return
        end
        pcall(function() source.TimePosition = math.clamp(sound.TimePosition, 0, math.max(0, source.TimeLength - .05)) end)
        local okPlay = pcall(function() source:Play() end)
        if not okPlay then clearAudioAnalyzer(); audioAnalysis.state = "live"; return end
        audioAnalysis.realSpectrum = true
        audioAnalysis.state = "analyzing"
        task.spawn(analyzeWaveform, source, token)
    end)
end

function __AuraFixUtil.setStatus(t,
    col)
	statusL.Text = t
	tw(statusL,
	    {TextColor3 = col or C.sub},
	    .25)
end
function __AuraFixUtil.idle()
	if touched then return end
	nameL.Text = T("Ничего не играет")
	metaL.Text = T("Ожидание трека")
	__AuraFixUtil.setStatus(T("Введите ID или выберите файл"))
end

do
    local X = {}
    __AuraFixUtil.txt = X

    function X.lower(s)
        s = tostring(s or ""):lower()
        if not s:find("[\128-\255]") then return s end
        local ok, res = pcall(function()
            local buf = {}
            for _, cp in utf8.codes(s) do
                if cp >= 0x410 and cp <= 0x42F then cp += 32
                elseif cp >= 0x400 and cp <= 0x40F then cp += 80
                elseif cp >= 0x490 and cp <= 0x4BF and cp % 2 == 0 then cp += 1
                elseif cp >= 0xC0 and cp <= 0xDE and cp ~= 0xD7 then cp += 32 end
                if cp == 0x451 then cp = 0x435 end
                buf[#buf + 1] = utf8.char(cp)
            end
            return table.concat(buf)
        end)
        return ok and res or s
    end

    function X.trim(s)
        return (tostring(s or ""):gsub("^%s+", ""):gsub("%s+$", ""))
    end

    function X.norm(s)
        s = X.lower(s)
        s = s:gsub("[%p%c]", " ")
        s = s:gsub("%s+", " ")
        return X.trim(s)
    end

    function X.tokens(s)
        local out = {}
        for w in X.norm(s):gmatch("%S+") do out[#out + 1] = w end
        return out
    end

    function X.sim(a, b)
        local ta, tb = X.tokens(a), X.tokens(b)
        if #ta == 0 or #tb == 0 then return 0 end
        local setA, setB, nA, nB, inter = {}, {}, 0, 0, 0
        for _, w in ipairs(ta) do if not setA[w] then setA[w] = true; nA += 1 end end
        for _, w in ipairs(tb) do if not setB[w] then setB[w] = true; nB += 1 end end
        for w in pairs(setA) do if setB[w] then inter += 1 end end
        local jaccard = inter / math.max(1, nA + nB - inter)
        local contain = inter / math.max(1, math.min(nA, nB))
        return math.max(jaccard, contain * .85)
    end

    local JUNK = {}
    for w in ("official video audio lyrics lyric hd hq 4k 8k visualizer visualiser mv clip music version explicit full song premiere out now new free download topic vevo remastered remaster slowed reverb sped up nightcore boosted bass 8d prod by перевод текст клип премьера официальный видео аудио"):gmatch("%S+") do
        JUNK[w] = true
    end

    function X.clean(raw)
        local s = tostring(raw or ""):gsub("_", " ")
        local feats = {}
        local function strip(g)
            local inner = g:sub(2, -2)
            local low = X.lower(inner)
            local f = low:match("^%s*feat%.?%s+(.+)$") or low:match("^%s*ft%.?%s+(.+)$") or low:match("^%s*featuring%s+(.+)$") or low:match("^%s*with%s+(.+)$")
            if f then feats[#feats + 1] = inner:sub(#inner - #f + 1) end
            return " "
        end
        s = s:gsub("%b()", strip)
        s = s:gsub("%b[]", strip)
        s = s:gsub("%b{}", strip)
        for _, pat in ipairs({"%s+[Ff][Ee][Aa][Tt]%.?%s+", "%s+[Ff][Tt]%.%s*", "%s+[Ff][Tt]%s+", "%s+[Ff]eaturing%s+"}) do
            local a, b = s:match("^(.-)" .. pat .. "(.+)$")
            if a and b then s = a; feats[#feats + 1] = b break end
        end
        local rest = s
        for _, sep in ipairs({" %- ", " – ", " — ", " | ", " // ", " ‖ ", " :: "}) do
            rest = rest:gsub(sep, "\1")
        end
        local clean = {}
        for part in rest:gmatch("[^\1]+") do
            local p = X.trim(part)
            if p ~= "" then
                local any, allJunk = false, true
                for w in X.norm(p):gmatch("%S+") do
                    any = true
                    if not JUNK[w] then allJunk = false break end
                end
                if any and not allJunk then clean[#clean + 1] = p end
            end
        end
        if #clean == 0 then clean[1] = X.trim(s) end
        local title, artist
        if #clean >= 2 then artist, title = clean[1], clean[2] else title = clean[1] end
        if artist then artist = X.trim(artist:gsub("%s*%- Topic$", "")) end
        return title or "", artist, feats
    end

    function X.split(query, artistHint)
        local title, artist = X.clean(query)
        local hint = X.trim(artistHint or ""):gsub("%s*%- Topic$", "")
        hint = X.trim(hint)
        local variants = {}
        if title == "" then return variants end
        if hint ~= "" then
            variants[#variants + 1] = {t = title, a = hint}
            if artist and X.sim(artist, hint) < .5 then
                variants[#variants + 1] = {t = title, a = artist}
                variants[#variants + 1] = {t = artist, a = title}
            end
        elseif artist then
            variants[#variants + 1] = {t = title, a = artist}
            variants[#variants + 1] = {t = artist, a = title}
        else
            variants[#variants + 1] = {t = title}
        end
        while #variants > 3 do table.remove(variants) end
        return variants
    end
end

local function executorRequest(url, headers)
	local req
	if type(syn) == "table" and type(syn.request) == "function" then
		req = syn.request
	elseif type(http_request) == "function" then
		req = http_request
	elseif type(request) == "function" then
		req = request
	elseif type(http) == "table" and type(http.request) == "function" then
		req = http.request
	end
	if not req then return nil end
	local opts = {Url = url, Method = "GET", Headers = headers or { ["Accept"] = "application/json" }}
	local ok, res = pcall(req, opts)
	if (not ok or type(res) ~= "table") then
		ok, res = pcall(req, {url = url, method = "GET", headers = headers or { ["Accept"] = "application/json"}})
	end
	if not ok or type(res) ~= "table" then return nil end
	return res.Body or res.body, res
end

local function requestJson(url, headers)
	local body = executorRequest(url, headers)
	if type(body) ~= "string" or body == "" then return nil end
	local ok, decoded = pcall(function() return HttpService:JSONDecode(body) end)
	if ok then return decoded end
	return nil
end

local function setTrackMeta(title, artist, album, token, year)
	if token ~= playTok then return end
	if title and title ~= "" then nameL.Text = title end
	local parts = {}
	if artist and artist ~= "" then table.insert(parts, artist) end
	if album and album ~= "" then table.insert(parts, album) end
	if year and year ~= "" then table.insert(parts, year) end
	metaL.Text = #parts > 0 and table.concat(parts, " · ") or T("Метаданные не найдены")
end

local function loadArtwork(url, token)
	if type(url) ~= "string" or url == "" then return end
	local assetLoader = getcustomasset or getsynasset
	if type(writefile) ~= "function" or type(assetLoader) ~= "function" then return end
	local body = executorRequest(url, { ["Accept"] = "image/*" })
	if type(body) ~= "string" or #body < 128 or token ~= playTok then return end
	local folder = "AuraMusicCache"
	if type(isfolder) == "function" and not isfolder(folder) and type(makefolder) == "function" then
		pcall(makefolder, folder)
	end
	local ext = url:lower():find(".png", 1, true) and ".png" or ".jpg"
	local path = folder .. "/cover_" .. tostring(token) .. ext
	local okWrite = pcall(writefile, path, body)
	if not okWrite then return end
	local okAsset, asset = pcall(assetLoader, path)
	if okAsset and type(asset) == "string" and token == playTok and artL then
		artL.Image = asset
		artL.Visible = true
	end
end

local prepareLyricsWidget
local preloadLyricsForTrack, cancelLyricsPreload

local function lookupTrackMetadata(query, artistHint, token, opts)
	opts = opts or {}
	local X = __AuraFixUtil.txt
	local variants = X.split(query, artistHint)
	if #variants == 0 then return end
	local pool, pending = {}, 0
	local function launch(fn)
		pending += 1
		task.spawn(function()
			local ok, list = pcall(fn)
			if ok and type(list) == "table" then
				for _, candidate in ipairs(list) do pool[#pool + 1] = candidate end
			end
			pending -= 1
		end)
	end
	for _, variant in ipairs(variants) do
		local term = ((variant.a and variant.a ~= "") and (variant.a .. " ") or "") .. variant.t
		local encoded = HttpService:UrlEncode(term)
		launch(function()
			local data = requestJson("https://itunes.apple.com/search?term=" .. encoded .. "&entity=song&limit=8")
			local out = {}
			if data and type(data.results) == "table" then
				for _, item in ipairs(data.results) do
					if item.trackName then
						local cover = item.artworkUrl100 and item.artworkUrl100:gsub("100x100", "600x600")
						out[#out + 1] = {
							title = item.trackName, artist = item.artistName or "", album = item.collectionName,
							dur = (tonumber(item.trackTimeMillis) or 0) / 1000,
							year = tostring(item.releaseDate or ""):match("^(%d%d%d%d)"),
							cover = cover, want = variant,
						}
					end
				end
			end
			return out
		end)
		launch(function()
			local data = requestJson("https://api.deezer.com/search?q=" .. encoded .. "&limit=8")
			local out = {}
			if data and type(data.data) == "table" then
				for _, item in ipairs(data.data) do
					if item.title then
						out[#out + 1] = {
							title = item.title, artist = item.artist and item.artist.name or "",
							album = item.album and item.album.title,
							dur = tonumber(item.duration) or 0,
							isrc = item.isrc,
							cover = item.album and (item.album.cover_xl or item.album.cover_big or item.album.cover_medium),
							want = variant,
						}
					end
				end
			end
			return out
		end)
	end
	local duration = 0
	if opts.getDuration then duration = tonumber(opts.getDuration()) or 0 end
	if duration <= 0 then duration = tonumber(opts.duration) or 0 end
	local function scorePool()
		local best, bestScore, bestTitleScore
		for _, candidate in ipairs(pool) do
			local want = candidate.want
			local titleScore = X.sim(candidate.title, want.t)
			local artistScore = (want.a and want.a ~= "") and X.sim(candidate.artist, want.a) or nil
			local durationScore = 0
			if duration > 20 and candidate.dur > 20 then
				local diff = math.abs(duration - candidate.dur)
				durationScore = diff <= 2.5 and 1 or (diff <= 7 and .65 or (diff <= 16 and .25 or 0))
			end
			local score = artistScore and (titleScore * .5 + artistScore * .35 + durationScore * .15) or (titleScore * .82 + durationScore * .18)
			if titleScore >= .6 and (not artistScore or artistScore >= .3) and (not best or score > bestScore) then
				best, bestScore, bestTitleScore = candidate, score, titleScore
			end
		end
		return best, bestScore or 0, bestTitleScore or 0
	end
	local startedAt = os.clock()
	local best, bestScore, bestTitleScore
	while pending > 0 and os.clock() - startedAt < 4.2 and token == playTok do
		if os.clock() - startedAt > .48 then
			local candidate, score, titleScore = scorePool()
			if candidate and score >= .84 and titleScore >= .95 then best, bestScore, bestTitleScore = candidate, score, titleScore; break end
		end
		task.wait(.06)
	end
	if token ~= playTok then return end
	if not best then best, bestScore, bestTitleScore = scorePool() end
	if token ~= playTok then return end
	if best and not best.isrc then
		for _, candidate in ipairs(pool) do
			if candidate.isrc and X.sim(candidate.title, best.title) >= .9
				and X.sim(candidate.artist, best.artist) >= .8
				and math.abs((tonumber(candidate.dur) or 0) - (tonumber(best.dur) or 0)) <= 3 then
				best.isrc = candidate.isrc
				break
			end
		end
	end
	local finalTitle, finalArtist, finalAlbum, finalYear, cover
	if best and bestScore >= .55 then
		if not opts.keepTitle and bestTitleScore >= .7 then finalTitle = best.title end
		finalArtist = best.artist ~= "" and best.artist or artistHint
		finalAlbum, finalYear = best.album, best.year
		if bestScore >= .65 and best.cover then cover = best.cover end
	else
		finalArtist = artistHint
	end
	cover = cover or opts.cover
	setTrackMeta(finalTitle, finalArtist, finalAlbum, token, finalYear)
	if cover then task.spawn(loadArtwork, cover, token) end
    if prepareLyricsWidget and opts.lyricsTitle then
        local previousArtist = tostring(opts.lyricsArtist or artistHint or "")
        local previousAlbum = tostring((opts.lyricsInfo and opts.lyricsInfo.album) or "")
        local improvedTitle = finalTitle or opts.lyricsTitle
        local improvedArtist = finalArtist or previousArtist
        local improvedAlbum = finalAlbum or previousAlbum
        if improvedArtist ~= previousArtist or improvedAlbum ~= previousAlbum or improvedTitle ~= opts.lyricsTitle
            or (best and best.isrc and tostring(best.isrc) ~= tostring((opts.lyricsInfo and opts.lyricsInfo.isrc) or "")) then
            local improvedInfo = {}
            for key, value in pairs(opts.lyricsInfo or {}) do improvedInfo[key] = value end
            improvedInfo.album = improvedAlbum
            improvedInfo.isrc = (best and best.isrc) or improvedInfo.isrc
            if (tonumber(improvedInfo.full) or 0) <= 0 then
                local matchedDuration = best and tonumber(best.dur) or 0
                if matchedDuration > 45 then
                    improvedInfo.full = matchedDuration
                elseif duration > 45 then
                    improvedInfo.full = duration
                end
            end
            prepareLyricsWidget(improvedTitle, improvedArtist, improvedInfo, token)
        end
    end
end

local function splitTrackName(path)
	local base = tostring(path or ""):gsub("\\", "/"):match("([^/]+)$") or tostring(path or "")
	base = base:gsub("%.[^%.]+$", ""):gsub("_", " ")
	local artist, title = base:match("^(.-)%s+%-%s+(.+)$")
	if artist and title then return title, artist end
	return base, nil
end

function play(raw, mode, suppliedTitle, suppliedArtist, info)
	local id, sourcePath, title, artist
	if mode == "file" then
		sourcePath = tostring(raw or "")
        local localExtension = sourcePath:match("%.([%w]+)$")
        localExtension = localExtension and localExtension:lower()
        if not localExtension or not ({mp3 = true, ogg = true, wav = true, flac = true, m4a = true})[localExtension] then
            __AuraFixUtil.setStatus(T("Формат не поддержан или файл недоступен"), C.bad)
            return
        end
		local assetLoader = getcustomasset or getsynasset
		if type(assetLoader) ~= "function" then
			__AuraFixUtil.setStatus(T("Этот исполнитель не поддерживает локальные аудиофайлы"), C.bad)
			return
		end
		local asset = __AuraFixUtil.loadAsset(sourcePath); local okAsset = asset ~= nil
		if not okAsset or type(asset) ~= "string" then
			__AuraFixUtil.setStatus(T("Не удалось открыть локальный файл"), C.bad)
			return
		end
		title, artist = splitTrackName(sourcePath)
		title = suppliedTitle or title
		artist = suppliedArtist or artist
	else
		id = tostring(raw or ""):gsub("%D", "")
		if id == "" then __AuraFixUtil.setStatus(T("Введите числовой ID"), C.bad) return end
	end
	touched, trackOK, endedF = true, false, false
	playTok += 1
	local my = playTok
    local doSoftTransition = cfg.smartTransition ~= false and sound.IsPlaying
    if doSoftTransition then
        local fadeOut = TS:Create(sound, TweenInfo.new(.13, EASE.Sine, DIR.Out), {Volume = 0})
        fadeOut:Play()
        task.wait(.14)
        if my ~= playTok then return end
    end
    clearAudioAnalyzer()
    audioAnalysis = {state = "live", energy = 0, bpm = nil, mood = "Balanced", sections = nil, realSpectrum = false, variance = 0}
    __AuraFix_audioMeter = {prev = 0, low = 0, mid = 0, high = 0, beat = 0, flux = 0, beatTimes = {}, lastBeat = 0, lastLow = 0, spectrumClock = 0, bpm = nil}
	if artL then artL.Visible = false; artL.Image = "" end
	nameL.Text = title or id
	metaL.Text = artist or (mode == "file" and T("Локальный аудиофайл") or T("Roblox audio ID"))
	sound:Stop()
	if mode == "file" then
		local assetLoader = getcustomasset or getsynasset
		local asset = __AuraFixUtil.loadAsset(sourcePath); local okAsset = asset ~= nil
		if not okAsset or type(asset) ~= "string" then __AuraFixUtil.applyAudio(); __AuraFixUtil.setStatus(T("Ошибка локального ресурса"), C.bad) return end
		sound.SoundId = asset
	else
		sound.SoundId = "rbxassetid://" .. id
	end
	__AuraFixUtil.applyAudio()
    local targetVolume = sound.Volume
    if doSoftTransition then sound.Volume = 0 end
	local okPlay = pcall(function() sound:Play() end)
	if not okPlay then sound.Volume = targetVolume; __AuraFixUtil.setStatus(T("Ошибка запуска аудио"), C.bad) return end
    if mode == "file" and __AuraFixUtil.LW then
        local side = __AuraFixUtil.LW.sidecar(sourcePath)
        if side then
            local copy = {}
            for k, v in pairs(info or {}) do copy[k] = v end
            copy.localLyrics = side
            info = copy
        end
    end
    if prepareLyricsWidget then
        if mode == "file" and title and title ~= "" then
            prepareLyricsWidget(title, artist, info, my)
        else
            prepareLyricsWidget(nil, nil, nil, my)
        end
    end
	__AuraFixUtil.setStatus(T("Загрузка..."))
	if mode == "file" then
		if info and info.online == true then
			task.spawn(lookupTrackMetadata, title, artist, my, {
                cover = info.cover,
                duration = (tonumber(info.full) and tonumber(info.full) > 45) and info.full or nil,
                keepTitle = true,
                lyricsInfo = info,
                lyricsArtist = artist,
                lyricsTitle = title,
                getDuration = function()
                    local fullDuration = tonumber(info.full) or 0
                    if fullDuration > 45 then return fullDuration end
                    local loadedDuration = tonumber(sound.TimeLength) or 0
                    return loadedDuration > 45 and loadedDuration or 0
                end,
            })
		else
			setTrackMeta(title, artist, nil, my)
		end
		task.spawn(setupAudioAnalyzer, sound.SoundId, my)
	else
		metaL.Text = T("Roblox audio ID")
	end
	local t0 = os.clock()
	while my == playTok and not sound.IsLoaded and os.clock() - t0 < (mode == "file" and 25 or 12) do task.wait(.04) end
	if my ~= playTok then return end
	if sound.IsLoaded and sound.TimeLength > 0 then
		trackOK = true
        if doSoftTransition then
            TS:Create(sound, TweenInfo.new(.2, EASE.Sine, DIR.Out), {Volume = targetVolume}):Play()
        end
        rememberedTrack = {
            mode = mode == "file" and "file" or "id",
            id = id or "", path = sourcePath or "",
            title = suppliedTitle or title or id or "",
            artist = suppliedArtist or artist or "", position = 0,
        }
        recordMusicTaste(suppliedTitle or title or id, suppliedArtist or artist or "", info)
        if cfg.trackMemory ~= false then
            cfg.lastTrack = rememberedTrack
            __AuraFixUtil.saveCfg()
            if resumeTrackBtn then resumeTrackBtn.Visible = cfg.trackMemory ~= false end
        end
		__AuraFixUtil.setStatus(T("Трек загружен"), C.good)
		__AuraFixUtil.toast(T("Трек загружен"), C.good)
	else
		sound:Stop()
        sound.Volume = targetVolume
		nameL.Text = T("Ошибка загрузки")
		if mode == "file" then
			__AuraFixUtil.setStatus(T("Формат не поддержан или файл недоступен"), C.bad)
			__AuraFixUtil.toast(T("Не удалось воспроизвести файл"), C.bad)
		else
			__AuraFixUtil.setStatus(T("Аудио недоступно: ID закрыт или неверный"), C.bad)
			__AuraFixUtil.toast(T("Не удалось загрузить ID"), C.bad)
		end
	end
end

local V = {
	hl = true,
	    skel = false,
	    names = true,
	    dist = false,
	    range = 250,
	    style = 1,
	    fps = false,
	    box = true,
	    health = true,
	    tracers = false,
	    teamCheck = false,
	    healthText = false,
	    lineWidth = 1.5,
	    skelWidth = 1.5,
	    labelSize = 13,
	    brightness = 1,
}
local esp = {}
local espAny, espWas = true, false
do
    local Util = __AuraFixUtil
    local new = Util.new
    local kp = ColorSequenceKeypoint.new
    local nk = NumberSequenceKeypoint.new
    local DARK = Color3.fromRGB(10, 10, 16)
    local DIM = Color3.fromRGB(150, 150, 172)
    local PADT, PADB = 54, 14
    local R15 = {
        {"Head", "UpperTorso"}, {"UpperTorso", "LowerTorso"},
        {"UpperTorso", "LeftUpperArm"}, {"LeftUpperArm", "LeftLowerArm"}, {"LeftLowerArm", "LeftHand"},
        {"UpperTorso", "RightUpperArm"}, {"RightUpperArm", "RightLowerArm"}, {"RightLowerArm", "RightHand"},
        {"LowerTorso", "LeftUpperLeg"}, {"LeftUpperLeg", "LeftLowerLeg"}, {"LeftLowerLeg", "LeftFoot"},
        {"LowerTorso", "RightUpperLeg"}, {"RightUpperLeg", "RightLowerLeg"}, {"RightLowerLeg", "RightFoot"},
    }
    local R6 = {
        {"Head", "Torso"}, {"Torso", "Left Arm"}, {"Torso", "Right Arm"},
        {"Torso", "Left Leg"}, {"Torso", "Right Leg"},
    }
    local rayParams = RaycastParams.new()
    rayParams.FilterType = Enum.RaycastFilterType.Exclude
    local lastT = os.clock()

    V.corners = true
    V.arrows = true
    V.headDot = true
    V.visCheck = true

    function Util.refresh()
        espAny = V.hl or V.skel or V.names or V.dist or V.box or V.health or V.tracers or V.healthText or V.arrows or V.headDot
    end

    function Util.colorForHealth(x)
        x = math.clamp(x, 0, 1)
        if x > .5 then return C.warn:Lerp(C.good, (x - .5) * 2) end
        return C.bad:Lerp(C.warn, x * 2)
    end

    function Util.setLine(line, x1, y1, x2, y2, th)
        local dx, dy = x2 - x1, y2 - y1
        line.Position = UDim2.fromOffset((x1 + x2) * .5, (y1 + y2) * .5)
        line.Size = UDim2.fromOffset(math.sqrt(dx * dx + dy * dy), th)
        line.Rotation = math.deg(math.atan2(dy, dx))
    end

    function Util.getCharacterRoot(char)
        if not char then return nil end
        return char:FindFirstChild("HumanoidRootPart")
            or char:FindFirstChild("UpperTorso")
            or char:FindFirstChild("Torso")
            or char.PrimaryPart
    end

    local function frame(parent, props)
        if props.BackgroundTransparency == nil then props.BackgroundTransparency = 1 end
        return new("Frame", props, parent)
    end

    local function accGradient(stroke)
        return new("UIGradient", {Color = ColorSequence.new({kp(0, accent), kp(.5, Util.shift(accent)), kp(1, accent)})}, stroke)
    end

    function Util.attach(plr)
        if plr == lp or esp[plr] then return end
        local hl = new("Highlight", {Name = "AuraHL", DepthMode = Enum.HighlightDepthMode.AlwaysOnTop, Enabled = false, FillTransparency = 1, OutlineTransparency = 1}, workspace)
        local cv = new("CanvasGroup", {Name = "AuraESP", BackgroundTransparency = 1, Visible = false, GroupTransparency = 1}, skelLayer)
        local e = {hl = hl, cv = cv, a = 0, hp = 1, ph = math.random() * 6, bones = {}, lines = {}, brk = {}, vis = true, visT = 0, bt = 0, col = accent, shown = false}
        e.cvScale = new("UIScale", {Scale = .9}, cv)

        e.box = frame(cv, {Name = "Box"})
        Util.round(e.box, 4)
        e.boxStroke = Util.stroke(e.box, 1.5, accent, 0)
        e.boxGrad = accGradient(e.boxStroke)

        e.fill = frame(cv, {Name = "Fill", BackgroundTransparency = 0, BackgroundColor3 = accent})
        Util.round(e.fill, 4)
        new("UIGradient", {Rotation = 90, Transparency = NumberSequence.new({nk(0, .93), nk(1, .66)})}, e.fill)

        for i = 1, 4 do
            local ax = (i == 2 or i == 4) and 1 or 0
            local ay = i >= 3 and 1 or 0
            local h = frame(cv, {AnchorPoint = Vector2.new(ax, ay), BackgroundTransparency = 0, BackgroundColor3 = accent})
            local v = frame(cv, {AnchorPoint = Vector2.new(ax, ay), BackgroundTransparency = 0, BackgroundColor3 = accent})
            Util.round(h, 2)
            Util.round(v, 2)
            e.brk[i] = {h = h, v = v, ax = ax, ay = ay}
        end

        e.hb = frame(cv, {Name = "HealthBack", BackgroundTransparency = .22, BackgroundColor3 = DARK, Size = UDim2.fromOffset(4, 10)})
        Util.round(e.hb, 2)
        Util.stroke(e.hb, 1, Color3.new(0, 0, 0), .35)
        e.hf = frame(e.hb, {AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0, BackgroundColor3 = C.good})
        Util.round(e.hf, 2)
        for q = 1, 3 do
            frame(e.hb, {Position = UDim2.fromScale(0, q / 4), Size = UDim2.new(1, 0, 0, 1), BackgroundTransparency = .3, BackgroundColor3 = Color3.new(0, 0, 0), ZIndex = 3})
        end

        e.tag = new("Frame", {Name = "Tag", AnchorPoint = Vector2.new(.5, 1), AutomaticSize = Enum.AutomaticSize.XY, Size = UDim2.fromOffset(0, 0), BackgroundColor3 = C.bar, BackgroundTransparency = .1, Visible = false}, cv)
        Util.round(e.tag, 7)
        e.tagStroke = Util.stroke(e.tag, 1.2, accent, .2)
        e.tagGrad = accGradient(e.tagStroke)
        e.tagScale = new("UIScale", {}, e.tag)
        new("UIPadding", {PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 9), PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4)}, e.tag)
        new("UIListLayout", {HorizontalAlignment = Enum.HorizontalAlignment.Center, Padding = UDim.new(0, 1)}, e.tag)
        e.nameL = new("TextLabel", {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 16), Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = C.text, Text = "", TextXAlignment = Enum.TextXAlignment.Center}, e.tag)
        e.infoL = new("TextLabel", {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 13), Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = C.sub, Text = "", RichText = true, TextXAlignment = Enum.TextXAlignment.Center}, e.tag)

        e.head = frame(cv, {AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromOffset(10, 10)})
        Util.round(e.head, 30)
        e.headStroke = Util.stroke(e.head, 1.5, accent, .1)

        e.tracer = new("Frame", {AnchorPoint = Vector2.new(.5, .5), BackgroundColor3 = accent, BackgroundTransparency = .2, Visible = false}, skelLayer)
        new("UIGradient", {Transparency = NumberSequence.new({nk(0, .9), nk(1, 0)})}, e.tracer)
        e.tdot = new("Frame", {AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromOffset(6, 6), BackgroundColor3 = accent, Visible = false}, skelLayer)
        Util.round(e.tdot, 6)

        e.arrow = new("TextLabel", {AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromOffset(24, 24), BackgroundTransparency = 1, Text = "▲", Font = Enum.Font.GothamBlack, TextSize = 20, TextColor3 = accent, TextStrokeTransparency = .55, Visible = false}, skelLayer)
        e.arrowD = new("TextLabel", {AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromOffset(54, 14), BackgroundTransparency = 1, Text = "", Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = C.text, TextStrokeTransparency = .4, Visible = false}, skelLayer)
        esp[plr] = e
    end

    function Util.detach(plr)
        local e = esp[plr]
        if not e then return end
        for _, o in ipairs({e.hl, e.cv, e.tracer, e.tdot, e.arrow, e.arrowD}) do
            if o then pcall(function() o:Destroy() end) end
        end
        for _, l in ipairs(e.lines) do pcall(function() l:Destroy() end) end
        esp[plr] = nil
    end

    local function hideAll(e)
        e.cv.Visible = false
        e.tracer.Visible = false
        e.tdot.Visible = false
        e.arrow.Visible = false
        e.arrowD.Visible = false
        for _, l in ipairs(e.lines) do l.Visible = false end
        if e.hl.Enabled then e.hl.Enabled = false end
        e.shown = false
    end

    local function buildBones(e, char, t)
        e.bones = {}
        local list = char:FindFirstChild("UpperTorso") and R15 or R6
        for _, pr in ipairs(list) do
            local a, b = char:FindFirstChild(pr[1]), char:FindFirstChild(pr[2])
            if a and b then e.bones[#e.bones + 1] = {a, b} end
        end
        e.bchar, e.bt = char, t
        while #e.lines < #e.bones do
            local l = new("Frame", {AnchorPoint = Vector2.new(.5, .5), BackgroundColor3 = accent, Visible = false}, skelLayer)
            Util.round(l, 2)
            e.lines[#e.lines + 1] = l
        end
    end

    local function pickColor(e, k)
        local target = e.vis and accent or accent:Lerp(DIM, .55)
        e.col = e.col:Lerp(target, k)
        return e.col
    end

    function Util.updateESP(t)
        local now = os.clock()
        local dt = math.clamp(now - lastT, 0, .1)
        lastT = now
        local cam = workspace.CurrentCamera
        if not cam then return end
        local vs = cam.ViewportSize
        local camPos = cam.CFrame.Position
        local myRoot = Util.getCharacterRoot(lp.Character)
        local origin = myRoot and myRoot.Position or camPos
        local k = 1 - math.exp(-dt * 16)
        local ka = 1 - math.exp(-dt * 9)
        local bright = math.clamp(V.brightness or 1, .2, 1)
        local lw = V.lineWidth or 1.5
        local anyCv = V.box or V.health or V.names or V.dist or V.healthText or V.headDot
        for plr, e in pairs(esp) do
            local char = plr.Character
            local hrp = Util.getCharacterRoot(char)
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if not (hrp and hum) then
                if e.shown then hideAll(e) end
                e.a = 0
                continue
            end
            local d = (hrp.Position - origin).Magnitude
            local sameTeam = V.teamCheck and lp.Team ~= nil and plr.Team ~= nil and lp.Team == plr.Team
            local alive = hum.Health > 0 and d <= V.range and not sameTeam
            e.a += ((alive and 1 or 0) - e.a) * ka
            if e.a < .02 and not alive then
                if e.shown then hideAll(e) end
                continue
            end
            e.shown = true

            if e.char ~= char then
                e.char = char
                e.hl.Adornee = char
                e.bchar = nil
                e.fresh = true
            end

            local head = char:FindFirstChild("Head")
            local headPos = head and head.Position or hrp.Position + Vector3.new(0, 1.5, 0)
            e.visT -= dt
            if e.visT <= 0 then
                e.visT = .12 + math.random() * .06
                if V.visCheck then
                    local ignore = {char}
                    if lp.Character then ignore[2] = lp.Character end
                    rayParams.FilterDescendantsInstances = ignore
                    e.vis = workspace:Raycast(camPos, headPos - camPos, rayParams) == nil
                else
                    e.vis = true
                end
            end
            local col = pickColor(e, k)

            local showHl = V.hl and e.a > .02
            if showHl then
                e.hl.Enabled = true
                local pulse = (math.sin(t * 2.4 + e.ph) + 1) / 2
                if V.style == 1 then
                    e.hl.FillColor, e.hl.OutlineColor = col, col
                    e.hl.FillTransparency = 1
                    e.hl.OutlineTransparency = 1 - e.a * (.35 + .65 * bright)
                elseif V.style == 2 then
                    e.hl.FillColor, e.hl.OutlineColor = col, WHITE
                    e.hl.FillTransparency = 1 - e.a * .55 * bright
                    e.hl.OutlineTransparency = .2 + (1 - e.a) * .8
                else
                    e.hl.FillColor = col:Lerp(Util.shift(col), pulse)
                    e.hl.OutlineColor = Util.shift(col):Lerp(col, pulse)
                    e.hl.FillTransparency = 1 - e.a * (.35 + pulse * .2)
                    e.hl.OutlineTransparency = .1 + (1 - e.a) * .9
                end
            elseif e.hl.Enabled then
                e.hl.Enabled = false
            end

            local pc = cam:WorldToViewportPoint(hrp.Position)
            local onScreen = pc.Z > 0 and pc.X >= -20 and pc.X <= vs.X + 20 and pc.Y >= -20 and pc.Y <= vs.Y + 20

            local feetOff = hum.RigType == Enum.HumanoidRigType.R15 and (hrp.Size.Y / 2 + hum.HipHeight) or 3
            local topW = headPos + Vector3.new(0, (head and head.Size.Y / 2 or 0) + .2, 0)
            local botW = hrp.Position - Vector3.new(0, feetOff + .1, 0)
            local pt, pb = cam:WorldToViewportPoint(topW), cam:WorldToViewportPoint(botW)
            local rectOK = onScreen and pt.Z > 0 and pb.Z > 0

            if rectOK and anyCv then
                local h = math.max(pb.Y - pt.Y, 8)
                local w = h * .52
                local cx = (pt.X + pb.X) * .5
                if e.fresh or not e.cx then
                    e.cx, e.top, e.w, e.h = cx, pt.Y, w, h
                    e.fresh = false
                else
                    e.cx += (cx - e.cx) * k
                    e.top += (pt.Y - e.top) * k
                    e.w += (w - e.w) * k
                    e.h += (h - e.h) * k
                end
                local W, H = e.w, e.h
                local cw = math.max(W + 52, 200)
                local ch = H + PADT + PADB
                local ox = math.floor(e.cx - cw / 2 + .5)
                local oy = math.floor(e.top - PADT + .5)
                e.cv.Position = UDim2.fromOffset(ox, oy)
                e.cv.Size = UDim2.fromOffset(cw, ch)
                e.cv.GroupTransparency = 1 - e.a * bright
                e.cvScale.Scale = .9 + .1 * e.a
                e.cv.Visible = true
                local bx0, by0 = (cw - W) / 2, PADT
                local bx1, by1 = bx0 + W, by0 + H

                local boxOn = V.box
                e.box.Visible = boxOn and not V.corners
                e.fill.Visible = boxOn and V.style >= 2
                if e.box.Visible then
                    e.box.Position = UDim2.fromOffset(bx0, by0)
                    e.box.Size = UDim2.fromOffset(W, H)
                    e.boxStroke.Thickness = lw
                end
                e.boxGrad.Rotation = (t * 70) % 360
                e.tagGrad.Rotation = (t * 70) % 360
                if e.lastAcc ~= accent then
                    e.lastAcc = accent
                    e.boxGrad.Color = ColorSequence.new({kp(0, accent), kp(.5, Util.shift(accent)), kp(1, accent)})
                    e.tagGrad.Color = e.boxGrad.Color
                end
                if e.fill.Visible then
                    e.fill.Position = UDim2.fromOffset(bx0, by0)
                    e.fill.Size = UDim2.fromOffset(W, H)
                    e.fill.BackgroundColor3 = col
                end
                local cornersOn = boxOn and V.corners
                local L = math.clamp(W * .3, 7, 26)
                local th = lw + .5
                for i = 1, 4 do
                    local b = e.brk[i]
                    b.h.Visible, b.v.Visible = cornersOn, cornersOn
                    if cornersOn then
                        local px = b.ax == 1 and bx1 or bx0
                        local py = b.ay == 1 and by1 or by0
                        b.h.Position = UDim2.fromOffset(px, py)
                        b.v.Position = UDim2.fromOffset(px, py)
                        b.h.Size = UDim2.fromOffset(L, th)
                        b.v.Size = UDim2.fromOffset(th, L)
                        b.h.BackgroundColor3, b.v.BackgroundColor3 = col, col
                    end
                end

                if V.health then
                    local real = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
                    e.hp += (real - e.hp) * k
                    e.hb.Visible = true
                    e.hb.Position = UDim2.fromOffset(bx0 - 8, by0)
                    e.hb.Size = UDim2.fromOffset(4, H)
                    e.hf.Size = UDim2.fromScale(1, math.max(e.hp, .02))
                    local hc = Util.colorForHealth(e.hp)
                    if e.hp < .3 then hc = hc:Lerp(WHITE, (math.sin(t * 9) + 1) * .15) end
                    e.hf.BackgroundColor3 = hc
                else
                    e.hb.Visible = false
                end

                if V.headDot and head then
                    local hp2 = cam:WorldToViewportPoint(headPos)
                    if hp2.Z > 0 then
                        local sz = math.clamp(H * .16, 6, 34)
                        e.head.Visible = true
                        e.head.Size = UDim2.fromOffset(sz, sz)
                        e.head.Position = UDim2.fromOffset(hp2.X - ox, hp2.Y - oy)
                        e.headStroke.Color = col
                    else
                        e.head.Visible = false
                    end
                else
                    e.head.Visible = false
                end

                local showName, showInfo = V.names, V.dist or V.healthText
                if showName or showInfo then
                    e.tag.Visible = true
                    e.tag.Position = UDim2.fromOffset(cw / 2, PADT - 6)
                    e.tagScale.Scale = math.clamp(1.06 - d / math.max(V.range, 1) * .38, .64, 1.06)
                    e.tagStroke.Color = col
                    e.nameL.Visible = showName
                    e.nameL.TextSize = V.labelSize
                    e.nameL.Size = UDim2.fromOffset(0, V.labelSize + 3)
                    if showName and e.nameL.Text ~= plr.DisplayName then e.nameL.Text = plr.DisplayName end
                    e.infoL.Visible = showInfo
                    e.infoL.TextSize = math.max(V.labelSize - 2, 8)
                    e.infoL.Size = UDim2.fromOffset(0, math.max(V.labelSize - 2, 8) + 3)
                    if showInfo then
                        local parts = {}
                        if V.dist then parts[#parts + 1] = string.format("%d %s", math.floor(d), T("ст.")) end
                        if V.healthText then
                            local pct = math.floor(math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1) * 100)
                            parts[#parts + 1] = string.format("<font color=\"#%s\">%d%%</font>", Util.colorForHealth(pct / 100):ToHex(), pct)
                        end
                        local s = table.concat(parts, "  ·  ")
                        if e.infoL.Text ~= s then e.infoL.Text = s end
                    end
                else
                    e.tag.Visible = false
                end
            else
                e.cv.Visible = false
                e.fresh = true
            end

            local tcol = col
            if V.tracers and rectOK then
                e.tracer.Visible, e.tdot.Visible = true, true
                Util.setLine(e.tracer, vs.X / 2, vs.Y - 2, pb.X, pb.Y, math.max(lw * .7, 1))
                e.tracer.BackgroundColor3, e.tdot.BackgroundColor3 = tcol, tcol
                e.tracer.BackgroundTransparency = 1 - .85 * e.a * bright
                e.tdot.BackgroundTransparency = 1 - e.a * bright
                e.tdot.Position = UDim2.fromOffset(pb.X, pb.Y)
            else
                e.tracer.Visible, e.tdot.Visible = false, false
            end

            if V.skel and e.a > .02 then
                if e.bchar ~= char or t - e.bt > 2 then buildBones(e, char, t) end
                for i, bone in ipairs(e.bones) do
                    local line = e.lines[i]
                    local a, b = bone[1], bone[2]
                    if a.Parent and b.Parent then
                        local p1, p2 = cam:WorldToViewportPoint(a.Position), cam:WorldToViewportPoint(b.Position)
                        if p1.Z > 0 and p2.Z > 0 then
                            line.Visible = true
                            Util.setLine(line, p1.X, p1.Y, p2.X, p2.Y, V.skelWidth)
                            line.BackgroundColor3 = col
                            line.BackgroundTransparency = 1 - .9 * e.a * bright
                        else
                            line.Visible = false
                        end
                    else
                        line.Visible = false
                    end
                end
                for i = #e.bones + 1, #e.lines do e.lines[i].Visible = false end
            else
                for _, l in ipairs(e.lines) do l.Visible = false end
            end

            if V.arrows and alive and not onScreen then
                local sx, sy = pc.X, pc.Y
                if pc.Z < 0 then sx, sy = vs.X - sx, vs.Y - sy end
                local dx, dy = sx - vs.X / 2, sy - vs.Y / 2
                if dx == 0 and dy == 0 then dy = 1 end
                local ang = math.atan2(dy, dx)
                local px = vs.X / 2 + math.cos(ang) * vs.X * .44
                local py = vs.Y / 2 + math.sin(ang) * vs.Y * .42
                local beat = 1 + math.sin(t * 5 + e.ph) * .08
                e.arrow.Visible, e.arrowD.Visible = true, true
                e.arrow.Position = UDim2.fromOffset(px, py)
                e.arrow.Rotation = math.deg(ang) + 90
                e.arrow.Size = UDim2.fromOffset(24 * beat, 24 * beat)
                e.arrow.TextColor3 = col
                e.arrow.TextTransparency = 1 - e.a * bright
                e.arrowD.Position = UDim2.fromOffset(px - math.cos(ang) * 22, py - math.sin(ang) * 22)
                e.arrowD.Text = string.format("%d", math.floor(d))
                e.arrowD.TextTransparency = 1 - e.a * bright
            else
                e.arrow.Visible, e.arrowD.Visible = false, false
            end
        end
    end
end
for _, p in ipairs(Players:GetPlayers()) do __AuraFixUtil.attach(p) end
cn(Players.PlayerAdded,
    __AuraFixUtil.attach)
cn(Players.PlayerRemoving,
    __AuraFixUtil.detach)

local afkOn, rejoinOn, rejoining = true, false, false
local fovT, fovOn = 70, false
cn(lp.Idled,
    function()
	if afkOn and okVU and VU then
		pcall(function() VU:CaptureController(); VU:ClickButton2(Vector2.new()) end)
	end
end)
function __AuraFixUtil.rejoin()
	if not rejoinOn or rejoining then return end
	rejoining = true
	__AuraFixUtil.toast("Переподключение...")
	task.wait(1)
	local ok = pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId,
	    game.JobId,
	    lp) end)
	if not ok then pcall(function() TeleportService:Teleport(game.PlaceId,
	    lp) end) end
	task.delay(8,
	    function() rejoining = false end)
end
cn(GuiService.ErrorMessageChanged,
    function()
	local ok, m = pcall(function() return GuiService:GetErrorMessage() end)
	if rejoinOn and (not ok or m ~= "") then task.spawn(__AuraFixUtil.rejoin) end
end)
cn(TeleportService.TeleportInitFailed,
    function()
    pcall(__AuraFixUtil.saveCfg)
	if rejoinOn then task.delay(2,
	    function() pcall(function() TeleportService:Teleport(game.PlaceId,
	    lp) end) end) end
end)
pcall(function()
    cn(lp.OnTeleport, function()
        pcall(__AuraFixUtil.saveCfg)
    end)
end)

local fpsAura = __AuraFixUtil.new("Frame",
    {Size = UDim2.fromOffset(120,
    34),
    Position = UDim2.new(1,
    -126,
    0,
    6),
    BackgroundColor3 = accent,
    BackgroundTransparency = 1,
    Visible = false,
    ZIndex = 14},
    gui)
__AuraFixUtil.round(fpsAura,
    17)
local fpsAuraScale = __AuraFixUtil.new("UIScale",
    {Scale = .88},
    fpsAura)
local fpsF = __AuraFixUtil.new("Frame",
    {Size = UDim2.fromOffset(112,
    26),
    Position = UDim2.new(1,
    -122,
    0,
    10),
    BackgroundColor3 = C.bar,
    Visible = false,
    ZIndex = 15},
    gui)
__AuraFixUtil.round(fpsF,
    13)
local fpsStroke = __AuraFixUtil.stroke(fpsF,
    1.2,
    accent,
    .38)
local fpsGradient = __AuraFixUtil.new("UIGradient",
    {Rotation = 0,
    Color = ColorSequence.new({ColorSequenceKeypoint.new(0,
    C.bar),
    ColorSequenceKeypoint.new(.5,
    C.card2),
    ColorSequenceKeypoint.new(1,
    C.bar)}),
    Offset = Vector2.new(-1,
    0)},
    fpsF)
__AuraFixUtil.loop(fpsGradient,
    {Offset = Vector2.new(1,
    0)},
    2.7)
local fpsS = __AuraFixUtil.new("UIScale",
    {Scale = .01},
    fpsF)
local fpsD = __AuraFixUtil.new("Frame",
    {AnchorPoint = Vector2.new(0,
    .5),
    Position = UDim2.new(0,
    10,
    .5,
    0),
    Size = UDim2.fromOffset(8,
    8),
    BackgroundColor3 = C.good,
    ZIndex = 16},
    fpsF)
__AuraFixUtil.round(fpsD,
    4)
local fpsL = __AuraFixUtil.new("TextLabel",
    {BackgroundTransparency = 1,
    Position = UDim2.fromOffset(24,
    0),
    Size = UDim2.new(1,
    -28,
    1,
    0),
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    TextColor3 = C.text,
    TextXAlignment = Enum.TextXAlignment.Left,
    Text = "",
    ZIndex = 16},
    fpsF)
__AuraFixUtil.drag(fpsF,
    fpsF,
    function(W,
    H) return 0,
    W - 112,
    0,
    H - 26 end)
cn(fpsF:GetPropertyChangedSignal("Position"),
    function()
	fpsAura.Position = UDim2.new(fpsF.Position.X.Scale,
	    fpsF.Position.X.Offset - 4,
	    fpsF.Position.Y.Scale,
	    fpsF.Position.Y.Offset - 4)
end)
function __AuraFixUtil.showFps(v)
	if v then
		fpsAura.Visible = true
		fpsF.Visible = true
		fpsAura.BackgroundTransparency = 1
		fpsAuraScale.Scale = .88
		fpsS.Scale = .78
		tw(fpsAura,
		    {BackgroundTransparency = .72},
		    .42,
		    EASE.Sine)
		tw(fpsAuraScale,
		    {Scale = 1},
		    .48,
		    EASE.Back)
		tw(fpsS,
		    {Scale = 1},
		    .48,
		    EASE.Back)
	else
		tw(fpsAura,
		    {BackgroundTransparency = 1},
		    .28,
		    EASE.Sine)
		tw(fpsAuraScale,
		    {Scale = .88},
		    .28,
		    EASE.Quint,
		    DIR.In)
		tw(fpsS,
		    {Scale = .01},
		    .28,
		    EASE.Quint,
		    DIR.In)
		task.delay(.31,
		    function() if not V.fps then fpsF.Visible = false; fpsAura.Visible = false end end)
	end
end
local fpsA, fpsN = 0, 0

local __AuraE = {}
function __AuraFixUtil.unload()
    pcall(__AuraFixUtil.saveCfg)
    pcall(clearAudioAnalyzer)
	pcall(function() RS:UnbindFromRenderStep("AuraMenuLoop") end)
	if __AuraFix_activeTweens then for _, records in pairs(__AuraFix_activeTweens) do for _, record in ipairs(records) do pcall(function() record.tween:Cancel() end) end end; table.clear(__AuraFix_activeTweens) end
	for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
	for plr in pairs(esp) do __AuraFixUtil.detach(plr) end
	if __AuraFixUtil.extraCleanup then pcall(__AuraFixUtil.extraCleanup) end
    for _, object in ipairs({blur,
        sound,
        gui,
        __AuraFix_envBloom,
        __AuraFix_envColor,
        __AuraFix_envRays,
        __AuraFix_envDOF}) do
        if object and object.Parent then pcall(function() object:Destroy() end) end
    end
    if __AuraE.envCleanup then pcall(__AuraE.envCleanup) end
    if uiSfxFolder and uiSfxFolder.Parent then pcall(function() uiSfxFolder:Destroy() end) end
    if __AuraFix_ambientFolder and __AuraFix_ambientFolder.Parent then pcall(function() __AuraFix_ambientFolder:Destroy() end) end
    do local amb = workspace:FindFirstChild("AuraAmbientFX"); if amb then pcall(function() amb:Destroy() end) end end
    genv.AuraUnload = nil
end
genv.AuraUnload = __AuraFixUtil.unload

local __AuraSL = {fx = {}}
function __AuraFixUtil.resetAll()
	__AuraSL.spd.Set(1); __AuraSL.tapeT.Set(true); __AuraSL.semi.Set(0); __AuraSL.vol.Set(0)
	for _, c in pairs(__AuraSL.fx) do c.Set(c.Default) end
end
function __AuraFixUtil.dbfmt(v) return string.format("%+.0f dB",
    v) end

__AuraFix_pg = __AuraFixUtil.page("Музыка")
__AuraFixUtil.section(__AuraFix_pg,
    "ПЛЕЕР")
__AuraFix_idc = __AuraFixUtil.card(__AuraFix_pg,
    42)
box = __AuraFixUtil.new("TextBox",
    {Text = "",
    ClearTextOnFocus = false,
    Font = Enum.Font.GothamMedium,
    TextSize = 13,
    TextColor3 = C.text,
    PlaceholderColor3 = C.sub,
    BackgroundColor3 = C.card2,
    TextXAlignment = Enum.TextXAlignment.Left,
    ClipsDescendants = true,
    Position = UDim2.fromOffset(6,
    6),
    Size = UDim2.new(1,
    -94,
    1,
    -12)},
    __AuraFix_idc)
bind(box,
    "Вставьте ID песни",
    "PlaceholderText")
__AuraFixUtil.round(box,
    6); __AuraFixUtil.new("UIPadding",
    {PaddingLeft = UDim.new(0,
    8)},
    box)
__AuraFix_bs = __AuraFixUtil.stroke(box,
    1.5,
    accent,
    1); __AuraFixUtil.acc(__AuraFix_bs,
    "Color")
cn(box.Focused,
    function() tw(__AuraFix_bs,
    {Transparency = 0},
    .2) end)
cn(box.FocusLost,
    function(enter)
	tw(__AuraFix_bs,
	    {Transparency = 1},
	    .25)
	box.Text = tostring(box.Text or ""):gsub("%D", "")
	if enter then play(box.Text) end
end)
cn(box:GetPropertyChangedSignal("Text"),
    function()
	local s = tostring(box.Text or ""):gsub("%D", "")
	if s ~= box.Text then box.Text = s end
end)
__AuraFix_go = __AuraFixUtil.button(__AuraFix_idc,
    "Играть",
    function() play(box.Text) end,
    true,
    UDim2.new(0,
    76,
    1,
    -12))
__AuraFix_go.Position = UDim2.new(1,
    -82,
    0,
    6)

__AuraFix_np = __AuraFixUtil.card(__AuraFix_pg,
    72)
__AuraFix_vinyl = __AuraFixUtil.new("Frame",
    {AnchorPoint = Vector2.new(0,
    .5),
    Position = UDim2.new(0,
    10,
    .5,
    0),
    Size = UDim2.fromOffset(44,
    44),
    BackgroundColor3 = WHITE},
    __AuraFix_np)
__AuraFixUtil.round(__AuraFix_vinyl,
    22)
__AuraFix_vs = __AuraFixUtil.stroke(__AuraFix_vinyl,
    2,
    accent,
    .4); __AuraFixUtil.acc(__AuraFix_vs,
    "Color")
__AuraFix_hi, __AuraFix_lo2 = Color3.fromRGB(95,
    95,
    118), Color3.fromRGB(22,
    22,
    30)
__AuraFixUtil.new("UIGradient",
    {Rotation = 35,
    Color = ColorSequence.new({ColorSequenceKeypoint.new(0,
    __AuraFix_hi),
    ColorSequenceKeypoint.new(.25,
    __AuraFix_lo2),
    ColorSequenceKeypoint.new(.5,
    __AuraFix_hi),
    ColorSequenceKeypoint.new(.75,
    __AuraFix_lo2),
    ColorSequenceKeypoint.new(1,
    __AuraFix_hi)})},
    __AuraFix_vinyl)
for _, d in ipairs({36,
    28}) do
	local g = __AuraFixUtil.new("Frame",
	    {AnchorPoint = Vector2.new(.5,
	    .5),
	    Position = UDim2.fromScale(.5,
	    .5),
	    Size = UDim2.fromOffset(d,
	    d),
	    BackgroundTransparency = 1},
	    __AuraFix_vinyl)
	__AuraFixUtil.round(g,
	    d / 2); __AuraFixUtil.stroke(g,
	    1,
	    WHITE,
	    .88)
end
__AuraFix_vlab = __AuraFixUtil.new("Frame",
    {AnchorPoint = Vector2.new(.5,
    .5),
    Position = UDim2.fromScale(.5,
    .5),
    Size = UDim2.fromOffset(16,
    16)},
    __AuraFix_vinyl)
__AuraFixUtil.round(__AuraFix_vlab,
    8); __AuraFixUtil.acc(__AuraFix_vlab,
    "BackgroundColor3")
__AuraFix_vhole = __AuraFixUtil.new("Frame",
    {AnchorPoint = Vector2.new(.5,
    .5),
    Position = UDim2.fromScale(.5,
    .5),
    Size = UDim2.fromOffset(4,
    4),
    BackgroundColor3 = C.card},
    __AuraFix_vlab)
__AuraFixUtil.round(__AuraFix_vhole,
    2)
nameL = __AuraFixUtil.lbl(__AuraFix_np,
    "",
    13,
    nil,
    {Position = UDim2.fromOffset(64,
    10),
    Size = UDim2.new(1,
    -74,
    0,
    18),
    Font = Enum.Font.GothamBold})
statusL = __AuraFixUtil.lbl(__AuraFix_np,
    "",
    11,
    C.sub,
    {Position = UDim2.fromOffset(64,
    29),
    Size = UDim2.new(1,
    -74,
    0,
    15)})
metaL = __AuraFixUtil.lbl(__AuraFix_np,
    "",
    10,
    C.sub,
    {Position = UDim2.fromOffset(64,
    47),
    Size = UDim2.new(1,
    -112,
    0,
    15)})
nameL.Size = UDim2.new(1, -112, 0, 18)
statusL.Size = UDim2.new(1, -112, 0, 15)
resumeTrackBtn = __AuraFixUtil.new("TextButton", {
    Text = "↶", Font = Enum.Font.GothamBold, TextSize = 18, TextColor3 = C.sub,
    AutoButtonColor = false, BackgroundColor3 = C.card2,
    AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, -9, .5, 0),
    Size = UDim2.fromOffset(30, 30), Visible = cfg.trackMemory ~= false and rememberedTrack ~= nil,
}, __AuraFix_np)
__AuraFixUtil.round(resumeTrackBtn, 9)
__AuraFixUtil.stroke(resumeTrackBtn, 1, C.border, .38)
__AuraFixUtil.press(resumeTrackBtn)
cn(resumeTrackBtn.Activated, function()
    local saved = rememberedTrack
    if type(saved) ~= "table" then return end
    task.spawn(function()
        if saved.mode == "file" and type(saved.path) == "string" and saved.path ~= "" then
            play(saved.path, "file", saved.title, saved.artist)
        elseif type(saved.id) == "string" and saved.id:match("^%d+$") then
            play(saved.id)
        else
            return
        end
        if trackOK and sound.IsLoaded then
            local resumeAt = math.clamp(tonumber(saved.position) or 0, 0, math.max(0, sound.TimeLength - .15))
            pcall(function() sound.TimePosition = resumeAt end)
            if rememberedTrack then rememberedTrack.position = resumeAt end
            if cfg.trackMemory ~= false then cfg.lastTrack = rememberedTrack; __AuraFixUtil.saveCfg() end
        end
    end)
end)
artL = __AuraFixUtil.new("ImageLabel",
    {BackgroundColor3 = C.card2,
    BackgroundTransparency = 0,
    Position = UDim2.fromOffset(9,
    9),
    Size = UDim2.fromOffset(46,
    46),
    Image = "",
    ScaleType = Enum.ScaleType.Crop,
    Visible = false},
    __AuraFix_np)
__AuraFixUtil.round(artL,
    8)



do
local lyricLines, lyricTrackToken = {}, 0
local lyricsRequestToken = 0
local lyricsCache = {}
local lyricsCacheAt = {}
local lyricsCacheOrder = {}
local lyricsInFlight = {}
local lyricsPreloadToken = 0
local lyricsCurrentTitle, lyricsCurrentArtist, lyricsCurrentInfo = nil, nil, nil
local lyricApproximate = true

local function parseSyncedLyrics(raw)
    local out = {}
    if type(raw) ~= "string" then return out end
    local offset = (tonumber(raw:match("%[offset:%s*([+-]?%d+)%s*%]")) or 0) / 1000
    local normalizedRaw = raw:gsub("(%d%d?%:%d%d)[,](%d+)", "%1.%2")
    for line in normalizedRaw:gmatch("[^\r\n]+") do
        local stamps = {}
        for mm, ss, fraction in line:gmatch("%[(%d+):(%d%d)%.?(%d*)%]") do
            local frac = tonumber("0." .. (fraction ~= "" and fraction or "0")) or 0
            stamps[#stamps + 1] = tonumber(mm) * 60 + tonumber(ss) + frac
        end
        local words = {}
        local cursor = 1
        while true do
            local first, last, mm, ss, fraction = string.find(line, "<(%d+):(%d%d)%.?(%d*)>", cursor)
            if not first then break end
            local nextFirst = string.find(line, "<%d+:%d%d%.?%d*>", last + 1)
            local wordText = line:sub(last + 1, (nextFirst or (#line + 1)) - 1)
            if wordText:match("%S") then
                local frac = tonumber("0." .. (fraction ~= "" and fraction or "0")) or 0
                words[#words + 1] = {
                    time = math.max(0, tonumber(mm) * 60 + tonumber(ss) + frac + offset),
                    text = wordText,
                }
            end
            cursor = last + 1
        end
        local clean = line:gsub("%[%d+:%d%d%.?%d*%]", "")
            :gsub("<%d+:%d%d%.?%d*>", "")
            :gsub("%b[]", "")
            :gsub("^%s+", "")
            :gsub("%s+$", "")
        if clean == "" and #words > 0 then
            local pieces = {}
            for _, word in ipairs(words) do pieces[#pieces + 1] = word.text end
            clean = table.concat(pieces):gsub("^%s+", ""):gsub("%s+$", "")
        end
        if #stamps == 0 and #words > 0 then
            stamps[1] = words[1].time - offset
        end
        table.sort(words, function(a, b) return a.time < b.time end)
        if clean ~= "" and #stamps > 0 then
            for _, stamp in ipairs(stamps) do
                out[#out + 1] = {
                    time = math.max(0, stamp + offset),
                    text = clean,
                    words = #words > 0 and words or nil,
                }
            end
        end
    end
    table.sort(out, function(a, b) return a.time < b.time end)
    local compact = {}
    for _, entry in ipairs(out) do
        local last = compact[#compact]
        if not last or math.abs(last.time - entry.time) > .025 or last.text ~= entry.text then
            compact[#compact + 1] = entry
        end
    end
    return compact
end

local function decodeLyricsYamlText(value)
    value = tostring(value or ""):gsub("%s+$", "")
    if value == "" then return "" end
    if value:sub(1, 1) == '"' then
        local ok, decoded = pcall(function() return HttpService:JSONDecode(value) end)
        if ok and type(decoded) == "string" then return decoded end
        return value:gsub('^"', ""):gsub('"$', "")
    elseif value:sub(1, 1) == "'" then
        return value:gsub("^'", ""):gsub("'$", ""):gsub("''", "'")
    end
    return value:gsub("%s+#.*$", "")
end



local function parseWordSyncedLyrics(raw)
    local out = {}
    if type(raw) ~= "string" or raw == "" then return out end
    local currentLine, currentWord = nil, nil
    local insideLines, insideWords = false, false
    for row in raw:gmatch("[^\r\n]+") do
        local indent = #(row:match("^(%s*)") or "")
        local content = row:gsub("^%s+", "")
        if indent == 0 and content == "lines:" then
            insideLines = true
            insideWords = false
        elseif insideLines then
            local lineText = content:match("^%-%s+text:%s*(.*)$")
            local wordText = content:match("^%-%s+text:%s*(.*)$")
            if indent == 2 and lineText ~= nil then
                currentLine = {text = decodeLyricsYamlText(lineText), time = nil, words = {}}
                out[#out + 1] = currentLine
                currentWord = nil
                insideWords = false
            elseif indent == 4 and content == "words:" then
                insideWords = true
                currentWord = nil
            elseif indent == 6 and insideWords and wordText ~= nil and currentLine then
                currentWord = {text = decodeLyricsYamlText(wordText), time = nil}
                currentLine.words[#currentLine.words + 1] = currentWord
            elseif indent == 4 and currentLine then
                insideWords = false
                local startMs = content:match("^start_ms:%s*(%-?%d+)")
                if startMs then currentLine.time = math.max(0, tonumber(startMs) / 1000) end
            elseif indent == 8 and insideWords and currentWord then
                local startMs = content:match("^start_ms:%s*(%-?%d+)")
                if startMs then currentWord.time = math.max(0, tonumber(startMs) / 1000) end
            end
        end
    end
    local valid = {}
    for _, entry in ipairs(out) do
        local words = {}
        for _, word in ipairs(entry.words or {}) do
            if word.time ~= nil and word.text and word.text ~= "" then
                words[#words + 1] = word
            end
        end
        table.sort(words, function(a, b) return a.time < b.time end)
        if entry.time == nil and #words > 0 then entry.time = words[1].time end
        if entry.text == "" and #words > 0 then
            local pieces = {}
            for _, word in ipairs(words) do pieces[#pieces + 1] = word.text end
            entry.text = table.concat(pieces)
        end
        entry.words = #words > 0 and words or nil
        if entry.time ~= nil and entry.text ~= "" then valid[#valid + 1] = entry end
    end
    table.sort(valid, function(a, b) return a.time < b.time end)
    return valid
end

local function makeEstimatedLyrics(raw, duration)
    local out = {}
    if type(raw) ~= "string" then return out end
    local lines = {}
    for line in raw:gmatch("[^\r\n]+") do
        line = line:gsub("^%s+", ""):gsub("%s+$", "")
        if line ~= "" and not line:match("^%[.-%]$") then
            lines[#lines + 1] = line
        end
        if #lines >= 1000 then break end
    end
    if #lines == 0 then return out end
    local total = tonumber(duration) or 0
    if total <= 0 then total = #lines * 2.15 end
    total = math.max(total, #lines * 1.12)
    local weights, weightSum = {}, 0
    for i, line in ipairs(lines) do
        local wordCount, charCount = 0, #line
        for _ in line:gmatch("%S+") do wordCount += 1 end
        local okLength, codepoints = pcall(function() return utf8.len(line) end)
        if okLength and codepoints then charCount = codepoints end
        local weight = math.clamp(.72 + wordCount * .17 + math.min(charCount / 58, .72), .9, 4.5)
        if line:match("[%.%!%?…:]$") then weight += .22 end
        if line:match("[,;]$") then weight += .1 end
        weights[i] = weight
        weightSum += weight
    end
    local cursor = 0
    for i, line in ipairs(lines) do
        out[#out + 1] = {time = cursor, text = line, estimated = true}
        cursor += total * weights[i] / math.max(weightSum, .001)
    end
    return out
end

local function lyricsPlusTime(value, milliseconds)
    if type(value) == "string" then
        local hh, mm, ss, fraction = value:match("^(%d+):(%d%d):(%d%d)%.?(%d*)$")
        if hh then
            return tonumber(hh) * 3600 + tonumber(mm) * 60 + tonumber(ss) + (tonumber("0." .. (fraction ~= "" and fraction or "0")) or 0)
        end
        local m, sec, frac = value:match("^(%d+):(%d%d)%.?(%d*)$")
        if m then
            return tonumber(m) * 60 + tonumber(sec) + (tonumber("0." .. (frac ~= "" and frac or "0")) or 0)
        end
    end
    local n = tonumber(value)
    if not n then return nil end
    if milliseconds or n >= 1000 then n = n / 1000 end
    return math.max(0, n)
end

local function decodeLyricsXml(value)
    local text = tostring(value or "")
    text = text:gsub("&#x(%x+);", function(hex)
        local code = tonumber(hex, 16)
        if code and utf8 and utf8.char then
            local ok, result = pcall(utf8.char, code)
            if ok then return result end
        end
        return ""
    end)
    text = text:gsub("&#(%d+);", function(decimal)
        local code = tonumber(decimal)
        if code and utf8 and utf8.char then
            local ok, result = pcall(utf8.char, code)
            if ok then return result end
        end
        return ""
    end)
    text = text:gsub("&lt;", "<"):gsub("&gt;", ">")
        :gsub("&quot;", '"'):gsub("&apos;", "'"):gsub("&amp;", "&")
    return text
end

local function parseTTMLClock(value)
    local raw = tostring(value or ""):gsub("s$", "")
    local hh, mm, ss = raw:match("^(%d+):(%d%d):(%d+%.?%d*)$")
    if hh then return tonumber(hh) * 3600 + tonumber(mm) * 60 + tonumber(ss) end
    local minutes, seconds = raw:match("^(%d+):(%d+%.?%d*)$")
    if minutes then return tonumber(minutes) * 60 + tonumber(seconds) end
    return lyricsPlusTime(raw, false)
end

local function parseTTMLLyrics(raw)
    local out = {}
    if type(raw) ~= "string" or raw == "" then return out end
    local function attribute(attrs, name)
        return attrs:match(name .. '%s*=%s*"([^"]+)"')
            or attrs:match(name .. "%s*=%s*'([^']+)'" )
    end
    for paragraphAttrs, inner in raw:gmatch("<p([^>]*)>(.-)</p>") do
        local lineTime = parseTTMLClock(attribute(paragraphAttrs, "begin"))
        local words, stack, activeWord = {}, {}, nil
        local cursor = 1
        while true do
            local first, last, tag = string.find(inner, "<([^>]+)>", cursor)
            if not first then break end
            local plain = inner:sub(cursor, first - 1)
            if plain ~= "" then
                local decoded = decodeLyricsXml(plain)
                if activeWord then
                    activeWord.text = activeWord.text .. decoded
                elseif #words > 0 then
                    words[#words].text = words[#words].text .. decoded
                end
            end
            local closing = tag:match("^%s*/%s*span%s*$") ~= nil
            local selfClosing = tag:match("/%s*$") ~= nil
            local attrs = tag:match("^%s*span(.-)/?%s*$")
            if closing then
                activeWord = table.remove(stack)
            elseif attrs then
                local previousWord = activeWord
                local wordTime = parseTTMLClock(attribute(attrs, "begin"))
                if wordTime then
                    local word = {time = wordTime, text = ""}
                    words[#words + 1] = word
                    activeWord = word
                end
                if not selfClosing then
                    stack[#stack + 1] = previousWord
                else
                    activeWord = previousWord
                end
            elseif tag:match("^%s*br%s*/?%s*$") then
                if activeWord then activeWord.text = activeWord.text .. " "
                elseif #words > 0 then words[#words].text = words[#words].text .. " " end
            end
            cursor = last + 1
        end
        local trailing = inner:sub(cursor)
        if trailing ~= "" then
            local decoded = decodeLyricsXml(trailing)
            if activeWord then activeWord.text = activeWord.text .. decoded
            elseif #words > 0 then words[#words].text = words[#words].text .. decoded end
        end
        local cleanWords = {}
        for _, word in ipairs(words) do
            word.text = tostring(word.text or "")
            if word.time and word.text:match("%S") then cleanWords[#cleanWords + 1] = word end
        end
        table.sort(cleanWords, function(a, b) return a.time < b.time end)
        local lineText
        if #cleanWords > 0 then
            local pieces = {}
            for _, word in ipairs(cleanWords) do pieces[#pieces + 1] = word.text end
            lineText = table.concat(pieces)
            lineTime = lineTime or cleanWords[1].time
        else
            lineText = decodeLyricsXml(inner:gsub("<br%s*/?>", " "):gsub("<[^>]+>", ""))
        end
        lineText = tostring(lineText or ""):gsub("^%s+", ""):gsub("%s+$", "")
        if lineTime and lineText:match("%S") then
            out[#out + 1] = {time = lineTime, text = lineText, words = #cleanWords > 0 and cleanWords or nil}
        end
    end
    table.sort(out, function(a, b) return a.time < b.time end)
    return out
end

local function parseLyricsPlusLines(container)
    local source = container.lines or container.timeline or container.lyricsLines or container.lyrics_lines or container.lyrics
    if type(source) ~= "table" then return nil end
    local function readTime(row)
        if row.startMs ~= nil then return lyricsPlusTime(row.startMs, true) end
        if row.start_ms ~= nil then return lyricsPlusTime(row.start_ms, true) end
        local value = row.time or row.startTime or row.start_time or row.timestamp or row.start
        return lyricsPlusTime(value, false)
    end
    local out = {}
    for _, row in ipairs(source) do
        if type(row) == "table" then
            local wordsSource = row.syllabus or row.syllables or row.words or row.wordGroups or row.word_groups
            local words = {}
            if type(wordsSource) == "table" then
                for _, word in ipairs(wordsSource) do
                    if type(word) == "table" then
                        local wordText = word.text or word.word or word.content or word.value
                        local wordTime = readTime(word)
                        if wordText and wordTime then
                            words[#words + 1] = {time = wordTime, text = tostring(wordText)}
                        end
                    end
                end
            end
            table.sort(words, function(a, b) return a.time < b.time end)
            local lineText = row.text or row.content or row.line or row.lyrics
            if type(lineText) ~= "string" and #words > 0 then
                local pieces = {}
                for _, word in ipairs(words) do pieces[#pieces + 1] = word.text end
                lineText = table.concat(pieces)
            end
            local lineTime = readTime(row)
            if not lineTime and #words > 0 then lineTime = words[1].time end
            if type(lineText) == "string" and lineText:match("%S") and lineTime then
                out[#out + 1] = {time = lineTime, text = lineText, words = #words > 0 and words or nil}
            end
        end
    end
    if #out == 0 then return nil end
    table.sort(out, function(a, b) return a.time < b.time end)
    return out
end

local function normalizeLyricsPlus(payload)
    if type(payload) ~= "table" then return nil end
    local candidates = {}
    local function add(value)
        if type(value) == "table" then
            if #value > 0 then
                for _, item in ipairs(value) do if type(item) == "table" then candidates[#candidates + 1] = item end end
            else
                candidates[#candidates + 1] = value
            end
        end
    end
    add(payload)
    add(payload.result)
    add(payload.data)
    add(payload.response)
    add(payload.lyrics)
    local bestRecord, bestScore = nil, -1
    local matcher = __AuraFixUtil.txt
    local function similarity(a, b, fallback)
        if a == nil or tostring(a) == "" or b == nil or tostring(b) == "" then return fallback end
        local ok, value = pcall(function()
            local direct = matcher and matcher.sim and matcher.sim(tostring(a), tostring(b)) or 0
            local cleanA = matcher and matcher.clean and matcher.clean(tostring(a)) or tostring(a)
            local cleanB = matcher and matcher.clean and matcher.clean(tostring(b)) or tostring(b)
            local cleaned = matcher and matcher.sim and matcher.sim(cleanA, cleanB) or 0
            return math.max(tonumber(direct) or 0, tonumber(cleaned) or 0)
        end)
        return ok and math.clamp(tonumber(value) or 0, 0, 1) or fallback
    end
    for _, item in ipairs(candidates) do
        local record = {
            trackName = item.trackName or item.title or item.name,
            artistName = item.artistName or item.artist,
            albumName = item.albumName or item.album,
            duration = (tonumber(item.duration) and (tonumber(item.duration) >= 1000 and tonumber(item.duration) / 1000 or tonumber(item.duration)))
                or (tonumber(item.durationMs) and tonumber(item.durationMs) / 1000),
            plainLyrics = item.plainLyrics or item.plain_lyrics,
            syncedLyrics = item.syncedLyrics or item.synced_lyrics or item.lrc or item.lyricsLrc or item.lyrics_lrc,
            source = item.source or item.provider,
            lyricsfile = item.lyricsfile or item.lyricsFile or item.wordSyncedLyrics or item.word_synced_lyrics,
            instrumental = item.instrumental == true,
        }
        if type(record.artistName) == "table" then record.artistName = record.artistName.name or record.artistName.title end
        if type(record.albumName) == "table" then record.albumName = record.albumName.name or record.albumName.title end
        local directLines = parseLyricsPlusLines(item)
        if directLines then record.parsedLines = directLines end
        local metadata = item.metadata or payload.metadata
        if type(metadata) == "table" then
            record.source = record.source or metadata.source
            record.duration = record.duration or lyricsPlusTime(metadata.totalDuration)
        end
        local raw = item.lyrics or item.content or item.text
        if type(raw) == "table" and not record.parsedLines then
            local nested = normalizeLyricsPlus(raw)
            if nested then
                if not record.parsedLines then record.parsedLines = nested.parsedLines end
                record.syncedLyrics = record.syncedLyrics or nested.syncedLyrics
                record.plainLyrics = record.plainLyrics or nested.plainLyrics
            end
        elseif type(raw) == "string" then
            if #parseSyncedLyrics(raw) > 0 then
                record.syncedLyrics = record.syncedLyrics or raw
            elseif not record.plainLyrics then
                record.plainLyrics = raw
            end
        end
        if type(record.syncedLyrics) == "string" and record.syncedLyrics ~= "" then
            if #parseSyncedLyrics(record.syncedLyrics) == 0 and not record.parsedLines then
                if not record.plainLyrics then record.plainLyrics = record.syncedLyrics end
                record.syncedLyrics = nil
            end
        end
        if record.parsedLines or (type(record.syncedLyrics) == "string" and record.syncedLyrics ~= "")
            or (type(record.lyricsfile) == "string" and record.lyricsfile ~= "")
            or (type(record.plainLyrics) == "string" and record.plainLyrics ~= "") then
            local quality = 0
            if type(record.parsedLines) == "table" and #record.parsedLines > 0 then
                quality = 3
                for _, line in ipairs(record.parsedLines) do
                    if type(line.words) == "table" and #line.words > 0 then quality = 5 break end
                end
            elseif type(record.lyricsfile) == "string" and record.lyricsfile ~= "" then
                quality = 5
            elseif type(record.syncedLyrics) == "string" and record.syncedLyrics ~= "" then
                quality = 4
            elseif type(record.plainLyrics) == "string" and record.plainLyrics ~= "" then
                quality = 1
            end
            local titleScore = similarity(record.trackName, title, .66)
            local artistScore = similarity(record.artistName, artist, .66)
            local albumScore = similarity(record.albumName, album, .66)
            local durationScore = .66
            local candidateDuration = tonumber(record.duration) or 0
            if numericDuration > 0 and candidateDuration > 0 then
                local difference = math.abs(candidateDuration - numericDuration)
                local tolerance = math.max(8, numericDuration * .04)
                if difference > math.max(14, numericDuration * .08) then
                    durationScore = 0
                else
                    durationScore = math.max(0, 1 - difference / tolerance)
                end
            end
            local score = titleScore * .43 + artistScore * .29 + durationScore * .14
                + albumScore * .06 + math.min(quality, 5) * .016
            if titleScore < .52 or artistScore < .38 then score = -1 end
            if score > bestScore then bestRecord, bestScore = record, score end
        end
    end
    return bestRecord
end

local function lyricsRecordQuality(item)
    if type(item) ~= "table" then return 0 end
    local lines = item.parsedLines or {}
    for _, line in ipairs(lines) do
        if type(line.words) == "table" and #line.words > 0 then return 4 end
    end
    if type(item.lyricsfile) == "string" and item.lyricsfile ~= "" then return 4 end
    if type(item.syncedLyrics) == "string" and item.syncedLyrics ~= "" then return 3 end
    if #lines > 0 then return 3 end
    if type(item.plainLyrics) == "string" and item.plainLyrics ~= "" then return 1 end
    return 0
end

local function makeLyricsCacheKey(title, artist, duration, album, videoId, isrc)
    local numericDuration = tonumber(duration) or 0
    local cacheDuration = numericDuration > 0 and tostring(math.floor(numericDuration + .5)) or "unknown"
    return tostring(title):lower() .. "|" .. tostring(artist or ""):lower() .. "|" .. tostring(album or ""):lower()
        .. "|" .. cacheDuration .. "|" .. tostring(videoId or "") .. "|" .. tostring(isrc or "")
end

local function getLyricsRecord(title, artist, duration, album, videoId, isrc)
    local numericDuration = tonumber(duration) or 0
    videoId = tostring(videoId or "")
    if videoId == "" then videoId = nil end
    isrc = tostring(isrc or "")
    if isrc == "" then isrc = nil end
    local cacheKey = makeLyricsCacheKey(title, artist, numericDuration, album, videoId, isrc)
    local cached = lyricsCache[cacheKey]
    if cached ~= nil then
        local ttl = cached == false and 120 or 1800
        if os.clock() - (lyricsCacheAt[cacheKey] or 0) < ttl then
            if cached == false then return nil end
            return cached
        end
    end
    local running = lyricsInFlight[cacheKey]
    if running then
        local waitStart = os.clock()
        while not running.done and os.clock() - waitStart < 9 do task.wait(.05) end
        if running.done then return running.record end
        return nil
    end
    local runningState = {done = false, record = nil}
    lyricsInFlight[cacheKey] = runningState
    local function finish(record)
        lyricsCache[cacheKey] = record or false
        lyricsCacheAt[cacheKey] = os.clock()
        lyricsCacheOrder[#lyricsCacheOrder + 1] = cacheKey
        while #lyricsCacheOrder > 100 do
            local oldest = table.remove(lyricsCacheOrder, 1)
            if oldest ~= cacheKey then lyricsCache[oldest], lyricsCacheAt[oldest] = nil, nil end
        end
        runningState.record = record
        runningState.done = true
        if lyricsInFlight[cacheKey] == runningState then lyricsInFlight[cacheKey] = nil end
        return record
    end
    local headers = {
        ["Accept"] = "application/json",
        ["User-Agent"] = "AuraMenu-Lyrics/3.0 (https://github.com/goostyor-png/AuraMenu)",
        ["X-Client-Package"] = "AuraMenu <https://github.com/goostyor-png/AuraMenu>",
    }
    local function hasLyrics(item)
        return lyricsRecordQuality(item) > 0 and not (type(item) == "table" and item.instrumental)
    end
    local matcher = __AuraFixUtil.txt
    local function matchScore(item)
        if type(item) ~= "table" then return -1 end
        local titleName = item.trackName or item.title or item.name
        local artistName = item.artistName or item.artist
        local albumName = item.albumName or item.album
        local titleScore = titleName and .0 or .68
        local artistScore = artistName and .0 or .68
        if titleName then
            local ok, value = pcall(function()
                local direct = matcher and matcher.sim and matcher.sim(tostring(titleName), tostring(title)) or 0
                local candidateClean = matcher and matcher.clean and matcher.clean(tostring(titleName)) or tostring(titleName)
                local targetClean = matcher and matcher.clean and matcher.clean(tostring(title)) or tostring(title)
                local cleaned = matcher and matcher.sim and matcher.sim(candidateClean, targetClean) or 0
                return math.max(tonumber(direct) or 0, tonumber(cleaned) or 0)
            end)
            if ok then titleScore = tonumber(value) or 0 end
        end
        if artistName then
            local ok, value = pcall(function()
                local direct = matcher and matcher.sim and matcher.sim(tostring(artistName), tostring(artist or "")) or 0
                local candidateClean = matcher and matcher.clean and matcher.clean(tostring(artistName)) or tostring(artistName)
                local targetClean = matcher and matcher.clean and matcher.clean(tostring(artist or "")) or tostring(artist or "")
                local cleaned = matcher and matcher.sim and matcher.sim(candidateClean, targetClean) or 0
                return math.max(tonumber(direct) or 0, tonumber(cleaned) or 0)
            end)
            if ok then artistScore = tonumber(value) or 0 end
        end
        if videoId and tostring(item.videoId or "") == videoId then
            return .86 + math.min(lyricsRecordQuality(item), 4) * .025
        end
        local candidateDuration = tonumber(item.duration) or 0
        local durationScore = .68
        if numericDuration > 0 and candidateDuration > 0 then
            local diff = math.abs(candidateDuration - numericDuration)
            local tolerance = math.max(5, numericDuration * .025)
            if diff > math.max(12, numericDuration * .075) then return -1 end
            durationScore = math.max(0, 1 - diff / tolerance)
        end
        if titleScore < .62 or artistScore < .42 then return -1 end
        local albumScore = .68
        if album and tostring(album) ~= "" and albumName and tostring(albumName) ~= "" then
            local ok, value = pcall(matcher.sim, tostring(albumName), tostring(album))
            if ok then albumScore = tonumber(value) or 0 end
            if albumScore < .2 then albumScore = albumScore * .65 end
        end
        local function editionFlags(value)
            local lower = tostring(value or ""):lower()
            local flags = {}
            for _, tag in ipairs({"live", "remix", "cover", "karaoke", "instrumental", "sped up", "slowed", "nightcore", "acoustic", "demo", "remaster", "radio edit", "extended mix"}) do
                flags[tag] = lower:find(tag, 1, true) ~= nil
            end
            return flags
        end
        local wantedFlags = editionFlags(title)
        local candidateFlags = editionFlags(titleName)
        local versionPenalty = 0
        for tag, wanted in pairs(wantedFlags) do
            if wanted ~= candidateFlags[tag] then versionPenalty += .035 end
        end
        versionPenalty = math.min(versionPenalty, .14)
        local quality = math.min(lyricsRecordQuality(item), 4)
        local confidence = tostring(item.confidence or ""):lower()
        local confidencePenalty = confidence == "low" and .075 or (confidence == "medium" and .025 or 0)
        return titleScore * .44 + artistScore * .28 + durationScore * .17 + albumScore * .07
            + quality * .01 - versionPenalty - confidencePenalty
    end
    local function unisonLookup(useVideoId)
        if not (useVideoId and videoId) and (not artist or tostring(artist) == "") then return nil end
        local query
        if useVideoId and videoId then
            query = "v=" .. HttpService:UrlEncode(videoId)
        else
            query = ((isrc and isrc ~= "") and ("isrc=" .. HttpService:UrlEncode(isrc) .. "&") or "")
                .. "song=" .. HttpService:UrlEncode(tostring(title))
                .. "&artist=" .. HttpService:UrlEncode(tostring(artist or ""))
                .. ((album and album ~= "") and ("&album=" .. HttpService:UrlEncode(tostring(album))) or "")
                .. ((numericDuration > 0) and ("&duration=" .. tostring(math.floor(numericDuration + .5))) or "")
        end
        local payload = requestJson("https://unison.betterlyrics.org/lyrics?" .. query, headers)
        if type(payload) ~= "table" or payload.success ~= true or type(payload.data) ~= "table" then return nil end
        local data = payload.data
        local raw = data.lyrics
        if type(raw) ~= "string" or raw == "" then return nil end
        local record = {
            trackName = data.song or title,
            artistName = data.artist or artist,
            albumName = data.album or album,
            duration = tonumber(data.duration) or numericDuration,
            isrc = data.isrc or isrc,
            source = "Unison",
            videoId = data.videoId or videoId,
            confidence = data.confidence,
            syncType = data.syncType,
            unisonCredit = {
                videoId = data.videoId or videoId,
                keyId = type(data.submitter) == "table" and data.submitter.keyId or nil,
                displayName = type(data.submitter) == "table" and data.submitter.displayName or nil,
            },
        }
        local format = tostring(data.format or ""):lower()
        if format == "ttml" then
            record.parsedLines = parseTTMLLyrics(raw)
        elseif format == "lrc" then
            record.syncedLyrics = raw
        else
            record.plainLyrics = raw
        end
        if not hasLyrics(record) then return nil end
        return record
    end
    local function lyricsPlusUrl(host)
        return host .. "/v2/lyrics/get?title=" .. HttpService:UrlEncode(tostring(title))
            .. "&artist=" .. HttpService:UrlEncode(tostring(artist or ""))
            .. ((album and album ~= "") and ("&album=" .. HttpService:UrlEncode(tostring(album))) or "")
            .. ((numericDuration > 0) and ("&duration=" .. tostring(numericDuration)) or "")
            .. ((isrc and isrc ~= "") and ("&isrc=" .. HttpService:UrlEncode(isrc)) or "")
            .. "&source=apple,lyricsplus,musixmatch,spotify,qq"
    end
    local exactUrl
    if artist and tostring(artist) ~= "" then
        exactUrl = "https://lrclib.net/api/get?track_name=" .. HttpService:UrlEncode(tostring(title))
            .. "&artist_name=" .. HttpService:UrlEncode(tostring(artist))
        if album and tostring(album) ~= "" then exactUrl = exactUrl .. "&album_name=" .. HttpService:UrlEncode(tostring(album)) end
        if numericDuration >= 1 and numericDuration <= 3600 then exactUrl = exactUrl .. "&duration=" .. tostring(math.floor(numericDuration + .5)) end
    end
    local stage = {unisonDone = false, lyricsPlusDone = false, exactDone = false}
    local function launch(key, callback)
        task.spawn(function()
            local ok, result = pcall(callback)
            if ok then stage[key] = result end
            stage[key .. "Done"] = true
        end)
    end
    launch("unison", function() return unisonLookup(videoId ~= nil) end)
    launch("lyricsPlus", function() return requestJson(lyricsPlusUrl("https://lyricsplus.prjktla.my.id"), headers) end)
    if exactUrl then
        launch("exact", function() return requestJson(exactUrl, headers) end)
    else
        stage.exactDone = true
    end
    local firstStarted = os.clock()
    local firstDeadline = firstStarted + 3.7
    local firstBest, firstBestScore = nil, -1
    while os.clock() < firstDeadline do
        local unison = stage.unison
        if hasLyrics(unison) and videoId and tostring(unison.videoId or "") == videoId
            and tostring(unison.syncType or ""):lower() == "richsync"
            and tostring(unison.confidence or ""):lower() == "high"
            and lyricsRecordQuality(unison) >= 4 then
            return finish(unison)
        end
        if stage.lyricsPlusDone and not stage.lyricsPlusParsed then
            stage.lyricsPlusCandidate = normalizeLyricsPlus(stage.lyricsPlus)
            stage.lyricsPlusParsed = true
        end
        if stage.lyricsPlusDone and stage.exactDone then
            local earlyCandidate, earlyScore = nil, -1
            local function checkEarly(candidate)
                if hasLyrics(candidate) then
                    local score = matchScore(candidate)
                    if score > earlyScore then earlyCandidate, earlyScore = candidate, score end
                end
            end
            checkEarly(stage.unison)
            checkEarly(stage.lyricsPlusCandidate)
            checkEarly(stage.exact)
            if earlyCandidate and earlyScore >= .93 and lyricsRecordQuality(earlyCandidate) >= 3
                and (stage.unisonDone or os.clock() - firstStarted >= 1.35) then
                return finish(earlyCandidate)
            end
        end
        local allDone = stage.unisonDone and stage.lyricsPlusDone and stage.exactDone
        if allDone then break end
        task.wait(.045)
    end
    local function consider(item, score)
        if hasLyrics(item) then
            score = tonumber(score) or matchScore(item)
            if score >= .48 and score > firstBestScore then
                firstBest, firstBestScore = item, score
            end
        end
    end
    if stage.unison then consider(stage.unison) end
    if stage.lyricsPlus then
        local candidate = stage.lyricsPlusCandidate or normalizeLyricsPlus(stage.lyricsPlus)
        consider(candidate)
    end
    if stage.exact then consider(stage.exact) end
    local currentQuality = lyricsRecordQuality(firstBest)
    if firstBest and firstBestScore >= .84 and currentQuality >= 3 then
        return finish(firstBest)
    end
    local fallback = {unisonDone = false, structuredDone = false, broadDone = false, kugouDone = false,
        ovhDone = not (artist and artist ~= "")}
    local function fallbackLaunch(key, callback)
        task.spawn(function()
            local ok, result = pcall(callback)
            if ok then fallback[key] = result end
            fallback[key .. "Done"] = true
        end)
    end
    if not hasLyrics(stage.unison) or lyricsRecordQuality(stage.unison) < 3 then
        fallbackLaunch("unison", function() return unisonLookup(false) end)
    else
        fallback.unisonDone = true
    end
    local structured = "https://lrclib.net/api/search?track_name=" .. HttpService:UrlEncode(tostring(title))
    if artist and artist ~= "" then structured = structured .. "&artist_name=" .. HttpService:UrlEncode(tostring(artist)) end
    if album and album ~= "" then structured = structured .. "&album_name=" .. HttpService:UrlEncode(tostring(album)) end
    fallbackLaunch("structured", function() return requestJson(structured, headers) end)
    local broadTerm = tostring(title) .. (artist and artist ~= "" and (" " .. tostring(artist)) or "")
    fallbackLaunch("broad", function()
        return requestJson("https://lrclib.net/api/search?q=" .. HttpService:UrlEncode(broadTerm), headers)
    end)
    fallbackLaunch("kugou", function()
        local url = "https://api.betterlyrics.org/kugou/getLyrics?s=" .. HttpService:UrlEncode(tostring(title))
            .. "&a=" .. HttpService:UrlEncode(tostring(artist or ""))
            .. "&al=" .. HttpService:UrlEncode(tostring(album or ""))
            .. "&d=" .. tostring(math.floor(numericDuration > 0 and numericDuration or 0))
        local payload = requestJson(url, headers)
        if type(payload) ~= "table" or type(payload.lyrics) ~= "string" or payload.lyrics == "" then return nil end
        local record = {trackName = title, artistName = artist, albumName = album, duration = numericDuration, source = "Kugou"}
        if #parseSyncedLyrics(payload.lyrics) > 0 then record.syncedLyrics = payload.lyrics else record.plainLyrics = payload.lyrics end
        return record
    end)
    if artist and artist ~= "" then
        fallbackLaunch("ovh", function()
            local url = "https://api.lyrics.ovh/v1/" .. HttpService:UrlEncode(tostring(artist)) .. "/" .. HttpService:UrlEncode(tostring(title))
            local payload = requestJson(url, headers)
            if type(payload) == "table" and type(payload.lyrics) == "string" and payload.lyrics ~= "" then
                return {plainLyrics = payload.lyrics, trackName = title, artistName = artist, source = "Lyrics.ovh"}
            end
            return nil
        end)
    end
    local needMirrors = currentQuality < 4
    local mirrorResults, mirrorDone = {}, 0
    if needMirrors then
        local mirrors = {"https://lyricsplus.binimum.org", "https://lyricsplus-seven.vercel.app"}
        for index, host in ipairs(mirrors) do
            task.spawn(function()
                local payload = requestJson(lyricsPlusUrl(host), headers)
                mirrorResults[index] = normalizeLyricsPlus(payload)
                mirrorDone += 1
            end)
        end
    end
    local fallbackDeadline = os.clock() + 2.75
    while os.clock() < fallbackDeadline do
        local done = fallback.unisonDone and fallback.structuredDone and fallback.broadDone and fallback.kugouDone and fallback.ovhDone
        if done and (not needMirrors or mirrorDone >= 2) then break end
        task.wait(.045)
    end
    if fallback.unison then consider(fallback.unison) end
    local function chooseBest(list)
        if type(list) ~= "table" then return nil, -1 end
        local best, scoreBest = nil, -1
        for _, candidate in ipairs(list) do
            if hasLyrics(candidate) then
                local score = matchScore(candidate)
                if score > scoreBest then best, scoreBest = candidate, score end
            end
        end
        return best, scoreBest
    end
    local structuredBest, structuredScore = chooseBest(fallback.structured)
    consider(structuredBest, structuredScore)
    local broadBest, broadScore = chooseBest(fallback.broad)
    consider(broadBest, broadScore)
    consider(fallback.kugou)
    for index = 1, 2 do consider(mirrorResults[index]) end
    if not firstBest and fallback.ovh then consider(fallback.ovh) end
    if firstBest and hasLyrics(firstBest) then return finish(firstBest) end
    return finish(nil)
end

local function normalizeLyricTimeline(lines, expectedDuration)
    if type(lines) ~= "table" then return {} end
    local duration = tonumber(expectedDuration) or 0
    local prepared = {}
    for _, sourceLine in ipairs(lines) do
        if type(sourceLine) == "table" then
            local stamp = tonumber(sourceLine.time)
            local text = tostring(sourceLine.text or "")
            if stamp and stamp == stamp and stamp >= 0 and text:match("%S")
                and (duration <= 0 or stamp <= duration + math.max(18, duration * .12)) then
                local line = {time = stamp, text = text, estimated = sourceLine.estimated == true}
                local sourceWords = sourceLine.words
                if type(sourceWords) == "table" and #sourceWords > 0 then
                    local words = {}
                    local firstWordTime, lastWordTime
                    for _, sourceWord in ipairs(sourceWords) do
                        if type(sourceWord) == "table" then
                            local wordTime = tonumber(sourceWord.time)
                            local wordText = tostring(sourceWord.text or "")
                            if wordTime and wordTime == wordTime and wordTime >= 0 and wordText ~= "" then
                                words[#words + 1] = {time = wordTime, text = wordText}
                                firstWordTime = firstWordTime and math.min(firstWordTime, wordTime) or wordTime
                                lastWordTime = lastWordTime and math.max(lastWordTime, wordTime) or wordTime
                            end
                        end
                    end
                    table.sort(words, function(a, b) return a.time < b.time end)
                    if #words > 0 then
                        local relativeLimit = math.max(3.5, stamp * .16)
                        if stamp >= 6 and lastWordTime <= relativeLimit then
                            for _, word in ipairs(words) do word.time += stamp end
                            firstWordTime += stamp
                        end
                        if firstWordTime < stamp and stamp - firstWordTime <= .45 then
                            line.time = firstWordTime
                        end
                        line.words = words
                    end
                end
                prepared[#prepared + 1] = line
            end
        end
    end
    table.sort(prepared, function(a, b) return a.time < b.time end)
    local compact, previous = {}, nil
    for _, line in ipairs(prepared) do
        if previous and math.abs(line.time - previous.time) <= .045 then
            if line.text ~= previous.text then
                previous.text = previous.text .. "  ·  " .. line.text
                if line.words and #line.words > 0 then
                    previous.words = previous.words or {}
                    for _, word in ipairs(line.words) do previous.words[#previous.words + 1] = word end
                    table.sort(previous.words, function(a, b) return a.time < b.time end)
                end
            elseif line.words and #line.words > 0 and not previous.words then
                previous.words = line.words
            end
        else
            compact[#compact + 1] = line
            previous = line
        end
    end
    return compact
end

-- ===== 3D-лирика в мире =====
do
    local U = __AuraFixUtil
    local LW = {}
    U.LW = LW
    local D = {lw3dOn = true, lwStyle = 1, lwColor = 1, lwSize = 1.6, lwDist = 26}
    local function g(k)
        local v = cfg[k]
        if v == nil then return D[k] end
        return v
    end
    local C3 = Color3.fromRGB
    local STYLES = {
        { -- Мод: пиксельная типографика с ледяным свечением
            font = Enum.Font.Arcade, a = C3(250, 253, 255), b = C3(116, 205, 255), glow = .9, enter = "fade",
            shadow = true, sparks = 22, petals = 0, trail = 1, bob = .08, bar = true},
        { -- Неон
            font = Enum.Font.GothamBlack, a = C3(90, 240, 255), b = C3(255, 70, 200), glow = 1.2, enter = "pop",
            shadow = false, sparks = 42, petals = 0, trail = 1, bob = .3, bar = true},
        { -- Сакура
            font = Enum.Font.FredokaOne, a = C3(255, 246, 251), b = C3(255, 138, 190), glow = .95, enter = "swirl",
            shadow = true, sparks = 26, petals = 32, trail = 1, bob = .36, bar = true},
        { -- Кино: золото
            font = Enum.Font.Garamond, a = C3(255, 249, 229), b = C3(255, 190, 100), glow = .85, enter = "rise",
            shadow = true, sparks = 22, petals = 0, trail = 1, bob = .22, bar = true},
    }
    -- Larger typography and more breathing room make the lyrics read as a world-scale installation.
    local TEXT, LINE_H, PAD, WRAP = 88, 106, 154, 920
    local lines, folder = {}, nil
    local lastList, lastIndex, clock, level = nil, nil, 0, 0

    local function ease(t) return 1 - (1 - t) ^ 3 end
    local function back(t) return 1 + 2.7 * (t - 1) ^ 3 + 1.7 * (t - 1) ^ 2 end

    local function getFolder()
        if not folder or not folder.Parent then
            folder = Instance.new("Folder")
            folder.Name = "AuraLyrics3D"
            folder.Parent = workspace
        end
        return folder
    end

    local function measure(text, font)
        return TextService:GetTextSize(text, TEXT, font, Vector2.new(8000, 200)).X
    end

    local function splitWords(entry, gap)
        local out, total = {}, 0
        local text = tostring(entry.text or "")
        for _ in text:gmatch("%S+") do total += 1 end
        if type(entry.words) == "table" then
            local glue = false
            for _, w in ipairs(entry.words) do
                local raw = tostring(w.text or "")
                local clean = raw:gsub("^%s+", ""):gsub("%s+$", "")
                if clean ~= "" then
                    if glue and not raw:match("^%s") then
                        out[#out].text ..= clean
                    else
                        out[#out + 1] = {text = clean, time = tonumber(w.time) or tonumber(entry.time) or 0}
                    end
                    glue = not raw:match("%s$")
                end
            end
        end
        if #out == 0 or #out < total then
            out = {}
            for w in text:gmatch("%S+") do out[#out + 1] = {text = w} end
            local span = math.min(math.max(gap, .5) * .8, #out * .45)
            for i, w in ipairs(out) do w.time = (tonumber(entry.time) or 0) + span * (i - 1) / #out end
        end
        local finish = (tonumber(entry.time) or 0) + math.min(math.max(gap, .5) * .9, #out * .55 + .4)
        for i, w in ipairs(out) do
            w.stop = out[i + 1] and out[i + 1].time or math.max(finish, w.time + .25)
        end
        return out
    end

    local function label(parent, char, font, z, w)
        local t = Instance.new("TextLabel")
        t.BackgroundTransparency = 1
        t.Font, t.TextSize, t.Text = font, TEXT, char
        t.AnchorPoint = Vector2.new(.5, .5)
        t.Size = UDim2.fromOffset(w, LINE_H)
        t.TextColor3 = WHITE
        t.TextTransparency = 1
        t.ZIndex = z
        t.Parent = parent
        return t
    end

    local function stroke(parent, thickness)
        local s = Instance.new("UIStroke")
        s.Thickness, s.Transparency = thickness, 1
        s.Parent = parent
        return s
    end

    local function placement(gap)
        local cam = workspace.CurrentCamera
        local origin = cam.CFrame.Position
        local look = cam.CFrame.LookVector
        local flat = Vector3.new(look.X, 0, look.Z)
        flat = flat.Magnitude > .05 and flat.Unit or Vector3.new(0, 0, -1)
        local right = Vector3.new(-flat.Z, 0, flat.X)
        local char = game:GetService("Players").LocalPlayer.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local speed = 0
        if root then
            local v = root.AssemblyLinearVelocity
            speed = math.max(0, Vector3.new(v.X, 0, v.Z):Dot(flat))
        end
        local dist = g("lwDist") + math.min(speed * math.min(gap, 4) * .5, 40)
        local offset = flat * dist + right * ((math.random() * 2 - 1) * 4) + Vector3.new(0, 2.5, 0)
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        params.FilterDescendantsInstances = {getFolder(), char}
        local hit = workspace:Raycast(origin, offset, params)
        if hit then offset = offset.Unit * math.max(6, (hit.Position - origin).Magnitude - 2) end
        return origin + offset
    end

    local function remove(i)
        local L = table.remove(lines, i)
        if L then L.part:Destroy() end
    end

    local function palette(style)
        local mode = g("lwColor")
        if mode == 2 then return accent:Lerp(WHITE, .65), accent end
        if mode == 3 then return WHITE, C3(225, 232, 245) end
        return style.a, style.b
    end

    local function spawn(entry, gap, demo)
        if not workspace.CurrentCamera then return end
        local style = STYLES[g("lwStyle")] or STYLES[1]
        local a, b = palette(style)
        local words = splitWords(entry, gap)
        if #words == 0 then return end
        local lineStart, lineStop = math.huge, 0
        for _, word in ipairs(words) do
            local wordStart = tonumber(word.time) or tonumber(entry.time) or 0
            local wordStop = tonumber(word.stop) or (wordStart + .5)
            lineStart = math.min(lineStart, wordStart)
            lineStop = math.max(lineStop, wordStop)
        end
        if lineStart == math.huge then lineStart = tonumber(entry.time) or 0 end
        lineStop = math.max(lineStop, lineStart + .5)
        local space = math.max(measure("a a", style.font) - measure("aa", style.font), TEXT * .3)
        local rows, row = {}, {w = 0}
        for _, w in ipairs(words) do
            w.chars, w.w = {}, 0
            for _, code in utf8.codes(w.text) do
                local ch = utf8.char(code)
                local cw = math.max(measure(ch, style.font), TEXT * .18)
                w.chars[#w.chars + 1] = {ch = ch, w = cw, x = w.w + cw / 2}
                w.w += cw
            end
            if #row > 0 and row.w + space + w.w > WRAP then
                rows[#rows + 1] = row
                row = {w = 0}
            end
            row.w += (#row > 0 and space or 0) + w.w
            row[#row + 1] = w
        end
        rows[#rows + 1] = row
        local width = 0
        for _, r in ipairs(rows) do width = math.max(width, r.w) end
        local cw, ch = width + PAD * 2, #rows * LINE_H + PAD * 2
        local pps = TEXT / (g("lwSize") * 1.22)

        local part = Instance.new("Part")
        part.Name = "LyricLine"
        part.Anchored, part.CanCollide, part.CanTouch, part.CanQuery, part.CastShadow = true, false, false, false, false
        part.Transparency = 1
        part.Size = Vector3.new(cw / pps, ch / pps, .05)
        local pos = placement(gap)
        local camPos = workspace.CurrentCamera.CFrame.Position
        part.CFrame = CFrame.lookAt(pos, Vector3.new(camPos.X, pos.Y, camPos.Z))
        local sg = Instance.new("SurfaceGui")
        sg.Face = Enum.NormalId.Front
        sg.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
        sg.CanvasSize = Vector2.new(cw, ch)
        sg.LightInfluence = 0
        sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        sg.Parent = part

        -- Layered glass stage: a visible backing, animated rim, live title and audio progress.
        local panel = Instance.new("Frame")
        panel.Name = "AuraLyricGlass"
        panel.Position = UDim2.fromOffset(9, 9)
        panel.Size = UDim2.new(1, -18, 1, -18)
        panel.BackgroundColor3 = C3(10, 15, 31)
        panel.BackgroundTransparency = .12
        panel.BorderSizePixel = 0
        panel.ZIndex = 0
        panel.Parent = sg
        U.round(panel, 28)
        local panelGradient = Instance.new("UIGradient")
        panelGradient.Rotation = 18
        panelGradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, C3(10, 19, 39)),
            ColorSequenceKeypoint.new(.48, C3(22, 20, 46)),
            ColorSequenceKeypoint.new(1, C3(12, 27, 45)),
        })
        panelGradient.Parent = panel
        local panelStroke = Instance.new("UIStroke")
        panelStroke.Thickness = 3
        panelStroke.Color = a
        panelStroke.Transparency = .24
        panelStroke.Parent = panel

        local rim = Instance.new("Frame")
        rim.Name = "InnerGlassRim"
        rim.Position = UDim2.fromOffset(8, 8)
        rim.Size = UDim2.new(1, -16, 1, -16)
        rim.BackgroundTransparency = 1
        rim.BorderSizePixel = 0
        rim.ZIndex = 1
        rim.Parent = panel
        U.round(rim, 21)
        local rimStroke = Instance.new("UIStroke")
        rimStroke.Thickness = 1
        rimStroke.Color = C3(224, 238, 255)
        rimStroke.Transparency = .72
        rimStroke.Parent = rim

        local topRail = Instance.new("Frame")
        topRail.Name = "AuroraRail"
        topRail.Position = UDim2.fromOffset(30, 23)
        topRail.Size = UDim2.new(1, -60, 0, 3)
        topRail.BackgroundColor3 = a
        topRail.BackgroundTransparency = .12
        topRail.BorderSizePixel = 0
        topRail.ZIndex = 2
        topRail.Parent = sg
        U.round(topRail, 3)
        local railGradient = Instance.new("UIGradient")
        railGradient.Color = ColorSequence.new(C3(255, 255, 255), b)
        railGradient.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(.18, .12),
            NumberSequenceKeypoint.new(.5, 0), NumberSequenceKeypoint.new(.82, .12),
            NumberSequenceKeypoint.new(1, 1),
        })
        railGradient.Parent = topRail

        local header = Instance.new("TextLabel")
        header.Name = "LiveLyricsHeader"
        header.BackgroundTransparency = 1
        header.Position = UDim2.fromOffset(32, 34)
        header.Size = UDim2.fromOffset(260, 23)
        header.Font = Enum.Font.GothamBold
        header.Text = "A U R A   /   L I V E   L Y R I C S"
        header.TextSize = 14
        header.TextColor3 = C3(238, 246, 255)
        header.TextTransparency = .22
        header.TextXAlignment = Enum.TextXAlignment.Left
        header.ZIndex = 2
        header.Parent = sg

        local headerHint = Instance.new("TextLabel")
        headerHint.Name = "SyncLabel"
        headerHint.BackgroundTransparency = 1
        headerHint.AnchorPoint = Vector2.new(1, 0)
        headerHint.Position = UDim2.new(1, -32, 0, 37)
        headerHint.Size = UDim2.fromOffset(190, 18)
        headerHint.Font = Enum.Font.GothamMedium
        headerHint.Text = "WORD-SYNC  •  3D AUDIO"
        headerHint.TextSize = 10
        headerHint.TextColor3 = b
        headerHint.TextTransparency = .24
        headerHint.TextXAlignment = Enum.TextXAlignment.Right
        headerHint.ZIndex = 2
        headerHint.Visible = cw >= 560
        headerHint.Parent = sg

        local cornerNodes = {}
        for i = 1, 4 do
            local node = Instance.new("Frame")
            node.Name = "CornerLight" .. i
            node.Size = UDim2.fromOffset(8, 8)
            node.AnchorPoint = Vector2.new(.5, .5)
            node.Position = UDim2.new(i % 2 == 1 and 0 or 1, i % 2 == 1 and 22 or -22,
                i <= 2 and 0 or 1, i <= 2 and 22 or -22)
            node.BackgroundColor3 = i % 2 == 0 and b or a
            node.BackgroundTransparency = .08
            node.BorderSizePixel = 0
            node.ZIndex = 3
            node.Parent = sg
            U.round(node, 8)
            cornerNodes[#cornerNodes + 1] = node
        end

        local trackWidth = math.max(150, cw - 220)
        local progressTrack = Instance.new("Frame")
        progressTrack.Name = "LyricProgressTrack"
        progressTrack.AnchorPoint = Vector2.new(.5, .5)
        progressTrack.Position = UDim2.new(.5, 0, 1, -47)
        progressTrack.Size = UDim2.fromOffset(trackWidth, 6)
        progressTrack.BackgroundColor3 = C3(72, 86, 117)
        progressTrack.BackgroundTransparency = .34
        progressTrack.BorderSizePixel = 0
        progressTrack.ZIndex = 3
        progressTrack.Parent = sg
        U.round(progressTrack, 8)
        local bar = Instance.new("Frame")
        bar.Name = "LyricProgressFill"
        bar.AnchorPoint = Vector2.new(0, .5)
        bar.Position = UDim2.fromScale(0, .5)
        bar.Size = UDim2.new(0, 0, 1, 0)
        bar.BackgroundColor3 = b
        bar.BorderSizePixel = 0
        bar.ZIndex = 4
        bar.Parent = progressTrack
        U.round(bar, 8)
        local barGlow = Instance.new("UIStroke")
        barGlow.Thickness = 2
        barGlow.Color = a
        barGlow.Transparency = .34
        barGlow.Parent = bar

        local equalizer = {}
        local EQ_COUNT = 23
        local eqGap, eqWidth = 5, 3
        for i = 1, EQ_COUNT do
            local eq = Instance.new("Frame")
            eq.Name = "AudioPulse" .. i
            eq.AnchorPoint = Vector2.new(.5, .5)
            eq.Position = UDim2.new(.5, (i - (EQ_COUNT + 1) / 2) * (eqWidth + eqGap), 1, -24)
            eq.Size = UDim2.fromOffset(eqWidth, 4)
            eq.BackgroundColor3 = i % 3 == 0 and b or a
            eq.BackgroundTransparency = .2
            eq.BorderSizePixel = 0
            eq.ZIndex = 3
            eq.Parent = sg
            U.round(eq, 4)
            equalizer[i] = eq
        end

        local letters, count = {}, 0
        for ri, r in ipairs(rows) do
            local x = (cw - r.w) / 2
            local y = PAD + (ri - .5) * LINE_H
            for _, w in ipairs(r) do
                for ci, c in ipairs(w.chars) do
                    local l = {x = x + c.x, y = y, word = w, at = (ci - 1) / #w.chars, part = 1 / #w.chars,
                        index = count, seed = math.random() * 6.28}
                    l.far = label(sg, c.ch, style.font, 1, c.w + 4)
                    l.farStroke = stroke(l.far, 22)
                    l.near = label(sg, c.ch, style.font, 2, c.w + 4)
                    l.nearStroke = stroke(l.near, 9)
                    if style.shadow then l.shadow = label(sg, c.ch, style.font, 3, c.w + 4) end
                    l.main = label(sg, c.ch, style.font, 4, c.w + 4)
                    l.gradient = Instance.new("UIGradient")
                    l.gradient.Rotation = 90
                    l.gradient.Parent = l.main
                    letters[#letters + 1] = l
                    count += 1
                end
                x += w.w + space
            end
        end

        local petals = {}
        for i = 1, style.petals do
            local f = Instance.new("Frame")
            f.BorderSizePixel = 0
            f.AnchorPoint = Vector2.new(.5, .5)
            f.BackgroundColor3 = C3(255, 170 + math.random(60), 205 + math.random(40))
            f.BackgroundTransparency = 1
            f.ZIndex = i % 3 == 0 and 5 or 0
            f.Parent = sg
            U.round(f, 40)
            petals[i] = {frame = f, x = math.random() * cw, y = math.random() * ch, size = math.random(12, 28),
                speed = math.random(25, 70), seed = math.random() * 6.28}
        end

        local worldGlow = Instance.new("PointLight")
        worldGlow.Name = "AuraLyricGlow"
        worldGlow.Color = a:Lerp(b, .5)
        worldGlow.Brightness = .9
        worldGlow.Range = math.clamp(10 + g("lwSize") * 4, 12, 28)
        worldGlow.Shadows = false
        worldGlow.Parent = part
        part.Parent = getFolder()

        local emitter
        if style.sparks > 0 then
            emitter = Instance.new("ParticleEmitter")
            emitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
            emitter.Rate = style.sparks * .12
            emitter.Lifetime = NumberRange.new(.8, 1.8)
            emitter.Speed = NumberRange.new(.3, 2.2)
            emitter.SpreadAngle = Vector2.new(180, 180)
            emitter.Drag, emitter.LightEmission, emitter.LightInfluence = 1.5, 1, 0
            emitter.Color = ColorSequence.new(a, b)
            emitter.Size = NumberSequence.new(g("lwSize") * .32, 0)
            emitter.Transparency = NumberSequence.new(.05, 1)
            emitter.RotSpeed = NumberRange.new(-120, 120)
            emitter.Parent = part
            emitter:Emit(style.sparks)
        end

        lines[#lines + 1] = {part = part, style = style, letters = letters, petals = petals, bar = bar, emitter = emitter,
            panel = panel, panelStroke = panelStroke, rimStroke = rimStroke, panelGradient = panelGradient,
            topRail = topRail, header = header, headerHint = headerHint, progressTrack = progressTrack,
            equalizer = equalizer, worldGlow = worldGlow, lineStart = lineStart, lineStop = lineStop,
            width = cw, height = ch, textWidth = width, pos = pos, born = clock, seed = math.random() * 6.28,
            entry = entry, demo = demo, rank = 0, count = count}
    end

    local function retire()
        local rank = 0
        for i = #lines, 1, -1 do
            local L = lines[i]
            if not L.dying then
                rank += 1
                L.rank = rank
                if rank > L.style.trail then L.dying = clock end
            end
        end
        while #lines > 4 do remove(1) end
    end

    local function render(position)
        local cam = workspace.CurrentCamera
        if not cam then return end
        for i = #lines, 1, -1 do
            local L = lines[i]
            local style, age = L.style, clock - L.born
            if not L.dying and age > 12 then L.dying = clock end
            if L.dying and L.emitter then L.emitter.Enabled = false end
            local out = L.dying and math.clamp((clock - L.dying) / .85, 0, 1) or 0
            if out >= 1 then
                remove(i)
                continue
            end
            local dim = L.rank > 0 and .5 ^ L.rank or 1
            local a, b = palette(style)
            local rainbow = g("lwColor") == 4
            if rainbow then
                a = Color3.fromHSV((clock * .12 + .02) % 1, .66, 1)
                b = Color3.fromHSV((clock * .12 + .11) % 1, .78, 1)
            end
            local now = L.demo and (L.entry.time + age) or position
            local at = L.pos + Vector3.new(0, math.sin(clock * 1.5 + L.seed) * style.bob, 0)
            local eye = cam.CFrame.Position
            local target = Vector3.new(eye.X, at.Y, eye.Z)
            if (target - at).Magnitude > .5 then L.part.CFrame = CFrame.lookAt(at, target) end

            for _, l in ipairs(L.letters) do
                local t = math.clamp((age - l.index * math.min(.028, .8 / L.count)) / .5, 0, 1)
                local e = ease(t)
                local x, y, rot = l.x, l.y, 0
                local alpha = e
                if style.enter == "rise" then
                    y += (1 - e) * 90
                elseif style.enter == "pop" then
                    y -= (1 - back(t)) * -70
                    alpha = math.min(1, t * 2.5)
                elseif style.enter == "swirl" then
                    x += math.cos(l.seed + t * 3) * (1 - e) * 110
                    y += math.sin(l.seed + t * 3) * (1 - e) * 110
                    rot = (1 - e) * 140
                end
                -- караоке: буква заполняется по ходу слова, поющееся слово подпрыгивает волной
                local w = l.word
                local progress = math.clamp((now - w.time) / math.max(w.stop - w.time, .05), 0, 1)
                local lit = math.clamp((progress - l.at) / l.part, 0, 1)
                if L.rank == 0 and now >= w.time and now < w.stop then
                    y -= math.sin(math.clamp(progress * 1.6 - l.at * .6, 0, 1) * math.pi) * 22
                end
                if style == STYLES[1] then lit = math.max(lit, .18) end
                -- уход: буквы разлетаются вверх
                if out > 0 then
                    local k = out * out
                    x += math.cos(l.seed) * k * 90
                    y -= (60 + math.sin(l.seed) * 45) * k
                    rot += math.sin(l.seed * 3) * k * 55
                    alpha *= 1 - out
                end
                alpha *= dim
                local wave = .5 + .5 * math.sin(clock * 2.2 - l.x * .012)
                local top, bottom = a, a:Lerp(b, .55 + wave * .45)
                if rainbow then
                    top = Color3.fromHSV((clock * .12 + l.x / L.width) % 1, .35, 1)
                    bottom = Color3.fromHSV((clock * .12 + l.x / L.width + .08) % 1, .7, 1)
                end
                local body = alpha * (.68 + .32 * lit)
                local position2 = UDim2.fromOffset(x, y)
                l.main.Position, l.main.Rotation, l.main.TextTransparency = position2, rot, 1 - body
                l.gradient.Color = ColorSequence.new(top, bottom)
                local shine = style.glow * (.6 + .4 * lit) * (1 + level * .6)
                l.near.Position, l.near.Rotation = position2, rot
                l.far.Position, l.far.Rotation = position2, rot
                l.nearStroke.Color, l.farStroke.Color = b, b
                l.nearStroke.Transparency = 1 - math.min(1, alpha * shine * .58)
                l.farStroke.Transparency = 1 - math.min(1, alpha * shine * .24)
                if l.shadow then
                    l.shadow.Position, l.shadow.Rotation = UDim2.fromOffset(x + 7, y + 7), rot
                    l.shadow.TextColor3 = b:Lerp(Color3.new(0, 0, 0), .8)
                    l.shadow.TextTransparency = 1 - body * .85
                end
            end

            local visible = ease(math.clamp(age / .7, 0, 1)) * (1 - out) * dim
            local lineProgress = math.clamp((now - L.lineStart) / math.max(L.lineStop - L.lineStart, .5), 0, 1)
            if L.panel then
                L.panel.BackgroundTransparency = .12 + (1 - visible) * .88
                L.panelGradient.Rotation = 18 + math.sin(clock * .22 + L.seed) * 7
                L.panelStroke.Color = b:Lerp(WHITE, .18 + level * .18)
                L.panelStroke.Transparency = .2 + (1 - visible) * .8
                L.rimStroke.Transparency = .7 + (1 - visible) * .3
                L.topRail.BackgroundColor3 = a:Lerp(b, .5 + .5 * math.sin(clock * 1.4 + L.seed))
                L.topRail.BackgroundTransparency = .16 + (1 - visible) * .84
                L.header.TextTransparency = .24 + (1 - visible) * .76
                L.headerHint.TextColor3 = b
                L.headerHint.TextTransparency = .26 + (1 - visible) * .74
                L.progressTrack.BackgroundTransparency = .34 + (1 - visible) * .66
                L.bar.Size = UDim2.new(lineProgress, 0, 1, 0)
                L.bar.BackgroundColor3 = b
                L.bar.BackgroundTransparency = .08 + (1 - visible) * .92
                L.worldGlow.Color = a:Lerp(b, .5)
                L.worldGlow.Brightness = (.55 + level * 1.2) * visible
                for eqIndex, eq in ipairs(L.equalizer) do
                    local pulse = math.abs(math.sin(clock * (3.2 + eqIndex * .035) + eqIndex * .72 + L.seed))
                    local height = 3 + pulse * (5 + level * 17)
                    eq.Size = UDim2.fromOffset(3, height)
                    eq.BackgroundTransparency = .18 + (1 - visible) * .82
                end
            end
            for _, p in ipairs(L.petals) do
                p.y = (p.y + p.speed * 1 / 60) % L.height
                local f = p.frame
                f.Position = UDim2.fromOffset((p.x + math.sin(clock * 1.2 + p.seed) * 45 + clock * 18) % L.width, p.y)
                f.Size = UDim2.fromOffset(p.size, p.size * (.3 + .45 * math.abs(math.sin(clock * 2 + p.seed))))
                f.Rotation = (clock * 60 + p.seed * 57) % 360
                local edge = math.clamp(math.min(p.y, L.height - p.y) / 90, 0, 1)
                f.BackgroundTransparency = 1 - visible * edge * .85
            end

        end
    end

    function LW.clear(keepDemo)
        for i = #lines, 1, -1 do
            if not (keepDemo and lines[i].demo) then remove(i) end
        end
        lastList, lastIndex = nil, nil
    end

    function LW.feed(list, index, position)
        if not g("lw3dOn") then return end
        if list == lastList and index == lastIndex then return end
        lastList, lastIndex = list, index
        retire()
        local entry = list[index]
        if not entry then return end
        local nextEntry = list[index + 1]
        local gap = nextEntry and ((tonumber(nextEntry.time) or position + 3) - (tonumber(entry.time) or position)) or 3
        spawn(entry, math.max(gap, 0), false)
    end

    function LW.preview()
        LW.clear()
        local samples = {"Это пример строки прямо в мире", "Подойди ближе и пройди сквозь слова"}
        spawn({text = T(samples[math.random(#samples)]), time = 0}, 5, true)
    end

    function LW.step(dt, position)
        clock += dt
        local target = sound.IsPlaying and math.clamp((sound.PlaybackLoudness or 0) / 420, 0, 1) or 0
        level += (target - level) * (1 - math.exp(-dt * 12))
        if #lines > 0 then render(position) end
    end

    function LW.destroy()
        LW.clear()
        if folder then folder:Destroy(); folder = nil end
    end

    local saveToken = 0
    function LW.changed()
        if not g("lw3dOn") then LW.clear() end
        lastIndex = nil
        saveToken += 1
        local mine = saveToken
        task.delay(.8, function()
            if mine == saveToken then U.saveCfg() end
        end)
    end
end

-- ===== универсальный разбор файлов с текстом песни =====
local function cp1251ToUtf8(s)
    local special = {[0x84] = 0x201E, [0x85] = 0x2026, [0x91] = 0x2018, [0x92] = 0x2019, [0x93] = 0x201C,
        [0x94] = 0x201D, [0x96] = 0x2013, [0x97] = 0x2014, [0xA0] = 0xA0, [0xA8] = 0x401, [0xB8] = 0x451,
        [0xAB] = 0xAB, [0xBB] = 0xBB, [0xB9] = 0x2116, [0xAA] = 0x404, [0xBA] = 0x454, [0xAF] = 0x407,
        [0xBF] = 0x457, [0xB2] = 0x406, [0xB3] = 0x456}
    return (s:gsub("[\128-\255]", function(ch)
        local b = string.byte(ch)
        return utf8.char(b >= 0xC0 and (0x410 + b - 0xC0) or special[b] or 63)
    end))
end

local function decodeText(raw)
    local b1, b2 = string.byte(raw, 1, 2)
    if (b1 == 0xFF and b2 == 0xFE) or (b1 == 0xFE and b2 == 0xFF) then
        local little, out, high = b1 == 0xFF, {}, nil
        for i = 3, #raw - 1, 2 do
            local x, y = string.byte(raw, i, i + 1)
            local c = little and (x + y * 256) or (x * 256 + y)
            if c >= 0xD800 and c < 0xDC00 then
                high = c
            elseif c >= 0xDC00 and c < 0xE000 then
                if high then out[#out + 1] = utf8.char(0x10000 + (high - 0xD800) * 1024 + c - 0xDC00) end
                high = nil
            else
                out[#out + 1] = utf8.char(c)
            end
        end
        raw = table.concat(out)
    end
    raw = raw:gsub("^\239\187\191", "")
    if not utf8.len(raw) then raw = cp1251ToUtf8(raw) end
    return (raw:gsub("\r\n?", "\n"))
end

local function trimText(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end

-- mm:ss, mm:ss.xx, mm:ss:xx, hh:mm:ss.xxx, mm.ss.xx, запятая вместо точки
local function parseStamp(s)
    s = trimText(s):gsub(",", ".")
    local h, m, sec = s:match("^(%d+):(%d+):(%d+%.%d*)$")
    if h then return h * 3600 + m * 60 + tonumber(sec) end
    local a, b, f = s:match("^(%d+):(%d+):(%d+)$")
    if not a then a, b, f = s:match("^(%d+)%.(%d%d)%.(%d+)$") end
    if a then return a * 60 + b + tonumber("0." .. f) end
    local mm, ss = s:match("^(%d+):(%d+%.?%d*)$")
    if mm then return mm * 60 + tonumber(ss) end
    return nil
end

local function parseLrc(text)
    local offset = (tonumber(text:match("%[%s*[Oo]ffset%s*:%s*([+-]?%d+)")) or 0) / 1000
    local out = {}
    for line in text:gmatch("[^\n]+") do
        line = trimText(line)
        line = line:match("^%[bg:%s*(.*)%]$") or line
        local tags, cursor = {}, 1
        while true do
            local first, last, open, body = line:find("([%[<])([%d:%.,%s]+)[%]>]", cursor)
            if not first then break end
            local t = parseStamp(body)
            if t then tags[#tags + 1] = {first = first, last = last, time = t, square = open == "["} end
            cursor = last + 1
        end
        if #tags > 0 then
            local stamps, at, i = {}, 1, 1
            while tags[i] and tags[i].square and trimText(line:sub(at, tags[i].first - 1)) == "" do
                stamps[#stamps + 1] = tags[i].time
                at = tags[i].last + 1
                i += 1
            end
            local words, pieces = {}, {}
            local wordTime = stamps[#stamps]
            local function push(segment)
                if segment == "" then return end
                if #pieces == 0 then
                    segment = segment:gsub("^%s*v%d+:%s*", ""):gsub("^%s*[MFD]:%s*", "")
                end
                pieces[#pieces + 1] = segment
                if wordTime then words[#words + 1] = {text = segment, time = math.max(0, wordTime - offset)} end
            end
            local inner = false
            while tags[i] do
                push(line:sub(at, tags[i].first - 1))
                wordTime = tags[i].time
                if not stamps[1] then stamps[1] = wordTime end
                at = tags[i].last + 1
                inner = true
                i += 1
            end
            push(line:sub(at))
            if inner and #stamps > 1 then stamps = {stamps[1]} end
            local clean = trimText(table.concat(pieces):gsub("%s+", " "))
            for _, stamp in ipairs(stamps) do
                out[#out + 1] = {time = math.max(0, stamp - offset), text = clean,
                    words = (inner and #words > 0) and words or nil}
            end
        end
    end
    return out
end

-- KRC / QRC / YRC (расшифрованные, время в миллисекундах)
local function parseMsFormat(text)
    local out = {}
    for line in text:gmatch("[^\n]+") do
        local start, _, body = line:match("^%s*%[(%d+),(%d+)%](.*)$")
        if start then
            local words = {}
            if body:find("<%-?%d+,%d+") then
                for off, _, word in body:gmatch("<(%-?%d+),(%d+),?%-?%d*>([^<]*)") do
                    words[#words + 1] = {text = word, time = (start + off) / 1000}
                end
            elseif body:find("^%(%d+,%d+,%-?%d+%)") then
                local marks, cursor = {}, 1
                while true do
                    local a, b, t = body:find("%((%d+),%d+,%-?%d+%)", cursor)
                    if not a then break end
                    marks[#marks + 1] = {a = a, b = b, t = tonumber(t)}
                    cursor = b + 1
                end
                for i, mark in ipairs(marks) do
                    local stop = marks[i + 1] and marks[i + 1].a - 1 or #body
                    words[#words + 1] = {text = body:sub(mark.b + 1, stop), time = mark.t / 1000}
                end
            else
                local cursor = 1
                while true do
                    local a, b, t = body:find("%((%d+),%d+%)", cursor)
                    if not a then break end
                    words[#words + 1] = {text = body:sub(cursor, a - 1), time = tonumber(t) / 1000}
                    cursor = b + 1
                end
            end
            local pieces = {}
            for _, w in ipairs(words) do pieces[#pieces + 1] = w.text end
            local clean = trimText(#words > 0 and table.concat(pieces) or body)
            out[#out + 1] = {time = start / 1000, text = clean, words = #words > 0 and words or nil}
        end
    end
    return out
end

-- SRT / VTT / SBV
local function parseCues(text)
    local out, current, stop = {}, nil, nil
    local function close()
        if current and current.text ~= "" then
            out[#out + 1] = current
            if stop then out[#out + 1] = {time = stop, text = "", ending = true} end
        end
        current = nil
    end
    for line in (text .. "\n"):gmatch("([^\n]*)\n") do
        local a, b = line:match("^%s*([%d:%.,]+)%s*%-%->%s*([%d:%.,]+)")
        if not a then a, b = line:match("^%s*(%d+:%d+:%d+%.%d+),(%d+:%d+:%d+%.%d+)%s*$") end
        if a and parseStamp(a) then
            close()
            current, stop = {time = parseStamp(a), text = ""}, parseStamp(b)
        elseif trimText(line) == "" then
            close()
        elseif current then
            local clean = trimText(line:gsub("<[^>]*>", ""):gsub("{\\[^}]*}", ""))
            current.text = trimText(current.text .. " " .. clean)
        end
    end
    close()
    return out
end

local function parseAss(text)
    local out = {}
    for line in text:gmatch("[^\n]+") do
        local a, b, body = line:match("^Dialogue:[^,]*,([^,]+),([^,]+),[^,]*,[^,]*,[^,]*,[^,]*,[^,]*,[^,]*,(.*)$")
        local start = a and parseStamp(a)
        if start then
            local words, passed = {}, 0
            for length, word in body:gmatch("{\\[kK][fo]?(%d+)[^}]*}([^{]*)") do
                words[#words + 1] = {text = word, time = start + passed / 100}
                passed += tonumber(length)
            end
            local clean = trimText(body:gsub("{[^}]*}", ""):gsub("\\[Nnh]", " "))
            out[#out + 1] = {time = start, text = clean, words = #words > 0 and words or nil}
            if parseStamp(b) then out[#out + 1] = {time = parseStamp(b), text = "", ending = true} end
        end
    end
    return out
end

-- сортировка, склейка перевода с тем же временем, лишние «пустые» метки
local function tidy(list)
    for i, e in ipairs(list) do e.order = i end
    table.sort(list, function(a, b)
        if a.time ~= b.time then return a.time < b.time end
        return a.order < b.order
    end)
    local out = {}
    for _, e in ipairs(list) do
        local last = out[#out]
        if last and math.abs(last.time - e.time) < .02 then
            if last.text == "" then
                out[#out] = e
            elseif e.text ~= "" and e.text ~= last.text then
                last.text = last.text .. " / " .. e.text
                last.words = nil
            end
        elseif not (e.ending and list[e.order + 1] and list[e.order + 1].time - e.time < .6) then
            out[#out + 1] = e
        end
    end
    return out
end
-- ===== локальные файлы, статус и синхронизация лирики =====
do
    local U, LW = __AuraFixUtil, __AuraFixUtil.LW
    local LYRIC_EXT = {"lrc", "ttml", "srt", "vtt", "qrc", "krc", "yrc", "ass", "ssa", "sbv", "xml", "txt"}
    local status = {key = "Включи песню", extra = "", label = nil}

    local function paint()
        if status.label and status.label.Parent then status.label.Text = T(status.key) .. status.extra end
    end
    function LW.status(key, extra)
        status.key, status.extra = key, extra or ""
        paint()
    end
    function LW.bindStatus(label)
        status.label = label
        trReg[#trReg + 1] = paint
        paint()
    end

    local function baseName(path)
        return (tostring(path):gsub("\\", "/"):match("([^/]+)$") or tostring(path))
    end
    local function listDir(dir)
        if type(listfiles) ~= "function" then return {} end
        local tries = dir == "" and {"", ".", "./"} or {dir}
        for _, p in ipairs(tries) do
            local ok, files = pcall(listfiles, p)
            if ok and type(files) == "table" and #files > 0 then return files end
        end
        return {}
    end
    LW.listDir, LW.baseName = listDir, baseName

    -- ищет Mistake.lrc (или Mistake.mp3.lrc) рядом с песней, в корне и в AuraMusic
    function LW.sidecar(audioPath)
        local rel = U.wsPath(audioPath)
        local full = baseName(rel):lower()
        local stem = full:gsub("%.[^%.]+$", "")
        for _, dir in ipairs({rel:match("^(.*)/[^/]*$") or "", "", "AuraMusic"}) do
            local found = {}
            for _, file in ipairs(listDir(dir)) do
                found[baseName(file):lower()] = U.wsPath(file)
            end
            for _, ext in ipairs(LYRIC_EXT) do
                local hit = found[stem .. "." .. ext] or found[full .. "." .. ext]
                if hit then return hit end
            end
        end
        return nil
    end

    function LW.loadLocal(path, duration)
        if type(readfile) ~= "function" then return {} end
        local ok, raw = pcall(readfile, path)
        if not ok or type(raw) ~= "string" or raw == "" then return {} end
        local text = decodeText(raw)
        local lines = {}
        if text:find("<tt[%s>]") then
            lines = parseTTMLLyrics(text) or {}
        elseif text:find("\nDialogue:") or text:find("^Dialogue:") then
            lines = tidy(parseAss(text))
        elseif text:find("%-%->") or text:find("%d+:%d+:%d+%.%d+,%d+:%d+:%d+%.%d+") then
            lines = tidy(parseCues(text))
        elseif text:find("%[%d+,%d+%]") then
            lines = tidy(parseMsFormat(text))
        elseif text:find("\nlines:") or text:find("^lines:") then
            lines = parseWordSyncedLyrics(text)
        end
        if #lines == 0 then lines = tidy(parseLrc(text)) end
        if #lines == 0 then lines = makeEstimatedLyrics(text, duration) end
        return lines
    end
end

local function resetLyrics(title, artist, info)
    lyricLines = {}
    lyricsRequestToken += 1
    lyricsCurrentTitle = title and tostring(title) or nil
    lyricsCurrentArtist = artist and tostring(artist) or nil
    lyricsCurrentInfo = {}
    for key, value in pairs(info or {}) do lyricsCurrentInfo[key] = value end
    __AuraFixUtil.LW.clear()
end

local function requestArgs(title, artist, info)
    local fullDuration = tonumber(info and info.full) or 0
    if fullDuration <= 45 then
        fullDuration = 0
        local loaded = tonumber(sound.TimeLength) or 0
        if not (info and info.skipLiveDuration) and sound.IsLoaded and loaded > 45 then fullDuration = loaded end
    end
    local videoId = tostring(info and info.videoId or "")
    local isrc = tostring(info and info.isrc or "")
    return tostring(title), artist, fullDuration, info and info.album or nil,
        videoId ~= "" and videoId or nil, isrc ~= "" and isrc or nil
end

prepareLyricsWidget = function(title, artist, info, token, forceRefresh)
    local LW = __AuraFixUtil.LW
    lyricTrackToken = token
    resetLyrics(title, artist, info)
    local localPath = info and info.localLyrics
    if not title or (not localPath and tostring(title):match("^%d+$")) then
        LW.status("Включи песню")
        return
    end
    LW.status("Ищем текст песни...")
    local requestToken = lyricsRequestToken
    local function alive()
        return lyricTrackToken == playTok and requestToken == lyricsRequestToken and gui.Parent ~= nil
    end
    task.spawn(function()
        if localPath then
            local started = os.clock()
            while alive() and not sound.IsLoaded and os.clock() - started < 15 do task.wait(.1) end
            if not alive() then return end
            local ok, lines = pcall(LW.loadLocal, localPath, sound.TimeLength)
            if ok and #lines > 0 then
                lyricLines = lines
                LW.status("Текст из файла", ": " .. LW.baseName(localPath))
                return
            end
            LW.status("Не удалось прочитать файл текста", ": " .. LW.baseName(localPath))
            return
        end
        local name, who, fullDuration, album, videoId, isrc = requestArgs(title, artist, info)
        if forceRefresh then
            local key = makeLyricsCacheKey(name, who, fullDuration, album, videoId, isrc)
            lyricsCache[key], lyricsCacheAt[key] = nil, nil
        end
        local okRecord, record = pcall(getLyricsRecord, name, who, fullDuration, album, videoId, isrc)
        if not alive() then return end
        if not okRecord then record = nil end
        local lines = record and record.parsedLines or {}
        if #lines == 0 and record then
            lines = parseWordSyncedLyrics(record.lyricsfile)
            if #lines == 0 then lines = parseSyncedLyrics(record.syncedLyrics) end
        end
        if #lines == 0 and record and record.plainLyrics then
            if not lyricApproximate then
                LW.status("Найдены слова, но у этого источника нет точных таймкодов")
                return
            end
            local estimate = tonumber(record.duration) or fullDuration
            lines = makeEstimatedLyrics(record.plainLyrics, estimate > 45 and estimate or 0)
        end
        local duration = fullDuration > 45 and fullDuration or (tonumber(sound.TimeLength) or 0)
        lines = normalizeLyricTimeline(lines, duration)
        if #lines == 0 then
            LW.status("ТЕКСТ НЕ НАЙДЕН")
            return
        end
        table.sort(lines, function(a, b) return (tonumber(a.time) or 0) < (tonumber(b.time) or 0) end)
        lyricLines = lines
        -- источник Unison просит указывать авторство
        local credit = record.unisonCredit
        local by = ""
        if type(credit) == "table" then
            by = " · Lyrics from Unison"
            if tostring(credit.displayName or "") ~= "" then by ..= " · " .. tostring(credit.displayName) end
        end
        LW.status(lines[1].estimated and "ПРИМЕРНО" or "ТЕКСТ ГОТОВ", by)
    end)
end

preloadLyricsForTrack = function(title, artist, info)
    if not title or tostring(title):match("^%d+$") then return nil end
    lyricsPreloadToken += 1
    lyricTrackToken = -1
    resetLyrics(title, artist, info)
    __AuraFixUtil.LW.status("Ищем текст песни...")
    local mine = lyricsPreloadToken
    task.spawn(function()
        local ok, record = pcall(getLyricsRecord, requestArgs(title, artist, info))
        if mine ~= lyricsPreloadToken or lyricTrackToken ~= -1 then return end
        __AuraFixUtil.LW.status(ok and record and "ТЕКСТ ГОТОВ" or "Текст пока не найден")
    end)
    return mine
end

cancelLyricsPreload = function(preloadToken)
    if preloadToken == lyricsPreloadToken and lyricTrackToken == -1 then
        __AuraFixUtil.LW.status("Не удалось загрузить песню")
    end
end

function __AuraFixUtil.LW.search(query)
    query = tostring(query or ""):gsub("^%s+", ""):gsub("%s+$", "")
    if query == "" then __AuraFixUtil.toast("Введите название песни", C.warn) return end
    local artist, title = query:match("^(.-)%s+%-%s+(.+)$")
    if not title then title, artist = query, lyricsCurrentArtist end
    prepareLyricsWidget(title, artist, {skipLiveDuration = true}, playTok, true)
end

-- кнопка «Стоп» меняет playTok, лирика должна остаться с тем же треком
__AuraFixUtil.LFX = {rebind = function(token)
    if lyricTrackToken == token - 1 then lyricTrackToken = token end
end}

local lyricSyncConnection
local warned3d = false
lyricSyncConnection = RS.Heartbeat:Connect(function(dt)
    local LW = __AuraFixUtil.LW
    if not gui.Parent then
        lyricSyncConnection:Disconnect()
        LW.destroy()
        return
    end
    local ok, err = pcall(function()
        if lyricTrackToken ~= playTok or #lyricLines == 0 or not sound.IsLoaded then
            LW.clear(true)
            LW.step(dt, 0) -- пример работает и без трека
            return
        end
        local position = math.max(0, tonumber(sound.TimePosition) or 0)
        LW.step(dt, position)
        local lo, hi, found = 1, #lyricLines, 0
        while lo <= hi do
            local mid = (lo + hi) // 2
            if (tonumber(lyricLines[mid].time) or 0) <= position then
                found, lo = mid, mid + 1
            else
                hi = mid - 1
            end
        end
        LW.feed(lyricLines, found, position)
    end)
    if not ok and not warned3d then warned3d = true; warn("[AuraLyrics3D] " .. tostring(err)) end
end)
end


cn(UIS.InputBegan, function(input)
    local kind = input.UserInputType
    if kind ~= Enum.UserInputType.MouseButton1 and kind ~= Enum.UserInputType.Touch then return end
    local hit = pgui:GetGuiObjectsAtPosition(input.Position.X, input.Position.Y)[1]
    while hit and not hit:IsA("GuiButton") do hit = hit.Parent end
    if not hit or not hit:IsDescendantOf(gui) then return end
    local at = Vector2.new(input.Position.X, input.Position.Y) - gui.AbsolutePosition
    local ripple = __AuraFixUtil.new("Frame", {AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(at.X, at.Y),
        Size = UDim2.fromOffset(6, 6), BackgroundColor3 = accent, BackgroundTransparency = .5, BorderSizePixel = 0, ZIndex = 200}, gui)
    __AuraFixUtil.round(ripple, 100)
    local grow = TS:Create(ripple, TweenInfo.new(.38, EASE.Quint, DIR.Out), {Size = UDim2.fromOffset(34, 34), BackgroundTransparency = 1})
    grow.Completed:Connect(function() ripple:Destroy() end)
    grow:Play()
end)

trReg[#trReg + 1] = __AuraFixUtil.idle
__AuraFixUtil.idle()
__AuraFix_po = __AuraFixUtil.page("Онлайн")
__AuraFix_pl = __AuraFix_po

function __AuraFix_clearGenerated(parent)
	for _, child in ipairs(parent:GetChildren()) do
		if not child:IsA("UIListLayout") and not child:IsA("UIPadding") then child:Destroy() end
	end
end

function __AuraFix_renderQueue()
	if not queueList then return end
	__AuraFix_clearGenerated(queueList)
	local count = #queueItems
	queueStatus.Text = count > 0 and (T("В очереди") .. ": " .. tostring(count)) or T("Очередь пуста")
	if count == 0 then
		local empty = __AuraFixUtil.new("Frame",
		    {Size = UDim2.new(1,
		    0,
		    0,
		    28),
		    BackgroundColor3 = C.card3,
		    BackgroundTransparency = .2},
		    queueList)
		__AuraFixUtil.round(empty,
		    7)
		__AuraFixUtil.lbl(empty,
		    T("Очередь пуста"),
		    11,
		    C.sub,
		    {Position = UDim2.fromOffset(10,
		    0),
		    Size = UDim2.new(1,
		    -20,
		    1,
		    0)})
		return
	end
	for index, item in ipairs(queueItems) do
		local rowFrame = __AuraFixUtil.new("Frame",
		    {Size = UDim2.new(1,
		    0,
		    0,
		    36),
		    BackgroundColor3 = C.card,
		    BackgroundTransparency = .05},
		    queueList)
		__AuraFixUtil.round(rowFrame,
		    7)
		local countLabel = __AuraFixUtil.new("TextLabel",
		    {BackgroundColor3 = C.card2,
		    Position = UDim2.fromOffset(5,
		    5),
		    Size = UDim2.fromOffset(26,
		    26),
		    Font = Enum.Font.GothamBold,
		    TextSize = 11,
		    TextColor3 = accent,
		    Text = string.format("%02d",
		    index)},
		    rowFrame)
		__AuraFixUtil.round(countLabel,
		    6)
		local titleLabel = __AuraFixUtil.lbl(rowFrame,
		    item.title or item.id,
		    11,
		    C.text,
		    {Position = UDim2.fromOffset(38,
		    1),
		    Size = UDim2.new(1,
		    -116,
		    1,
		    -2),
		    Font = Enum.Font.GothamMedium})
		local playNow = __AuraFixUtil.new("TextButton",
		    {Text = "▶",
		    Font = Enum.Font.GothamBold,
		    TextSize = 12,
		    TextColor3 = WHITE,
		    AutoButtonColor = false,
		    BackgroundColor3 = accent,
		    AnchorPoint = Vector2.new(1,
		    .5),
		    Position = UDim2.new(1,
		    -40,
		    .5,
		    0),
		    Size = UDim2.fromOffset(30,
		    26)},
		    rowFrame)
		__AuraFixUtil.round(playNow,
		    6)
		__AuraFixUtil.press(playNow,
		    true)
		cn(playNow.Activated,
		    function()
			table.remove(queueItems,
			    index)
			__AuraFix_renderQueue()
			if item.path then
				play(item.path, "file", item.title, item.artist, item.info)
			else
				box.Text = item.id
				play(item.id)
			end
		end)
		local remove = __AuraFixUtil.new("TextButton",
		    {Text = "×",
		    Font = Enum.Font.GothamBold,
		    TextSize = 16,
		    TextColor3 = C.sub,
		    AutoButtonColor = false,
		    BackgroundColor3 = C.card2,
		    AnchorPoint = Vector2.new(1,
		    .5),
		    Position = UDim2.new(1,
		    -6,
		    .5,
		    0),
		    Size = UDim2.fromOffset(28,
		    26)},
		    rowFrame)
		__AuraFixUtil.round(remove,
		    6)
		__AuraFixUtil.press(remove,
		    true)
		cn(remove.Activated,
		    function()
			table.remove(queueItems,
			    index)
			__AuraFix_renderQueue()
		end)
		cn(rowFrame.MouseEnter,
		    function() tw(rowFrame,
		    {BackgroundColor3 = C.card2},
		    .15) end)
		cn(rowFrame.MouseLeave,
		    function() tw(rowFrame,
		    {BackgroundColor3 = C.card},
		    .2) end)
	end
end

function __AuraFix_addToQueue(id,
    title,
    artist)
	id = tostring(id or "")
	if not id:match("^%d+$") then return end
	for _, item in ipairs(queueItems) do
		if item.id == id then
			__AuraFixUtil.toast("Уже в очереди",
			    C.warn)
			return
		end
	end
	table.insert(queueItems,
	    {id = id,
	    title = title or knownTitles[id] or id,
	    artist = artist})
	__AuraFix_renderQueue()
	__AuraFixUtil.toast("Добавлено в очередь",
	    C.good)
end

__AuraFix_renderQueue()

do
    local U = __AuraFixUtil
    local function canon(value)
        local s = tostring(value or ""):gsub("\\", "/"):gsub("/+", "/")
        if #s > 1 then s = s:gsub("/$", "") end
        return s
    end
    function U.wsPath(path)
        local p = canon(path)
        local rel = p:match("^.-/[Dd]elta/[Ww]orkspace/(.+)$") or p:match("^.-/[Ww]orkspace/(.+)$")
        if not rel and p:find("^%./") then rel = p:sub(3) end
        return rel or p
    end
    function U.loadAsset(path)
        local loader = getcustomasset or getsynasset
        if type(loader) ~= "function" then return nil end
        local tried, list = {}, {}
        local function add(p)
            if p and p ~= "" and not tried[p] then tried[p] = true; list[#list + 1] = p end
        end
        add(path)
        add(U.wsPath(path))
        add((canon(path):gsub("^%./", "")))
        add(canon(path))
        for _, p in ipairs(list) do
            local ok, asset = pcall(loader, p)
            if ok and type(asset) == "string" and asset ~= "" then return asset end
        end
        return nil
    end
end

do
    local U = __AuraFixUtil
    local X = U.txt
    local page = __AuraFix_po
    local CACHE = "AuraMusicCache"
    local UA = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"
    local savedOnlineSource = tonumber(cfg.onlineSource)
    local sourceIdx, busy, token = (savedOnlineSource == 2 and 2 or (savedOnlineSource == 4 and 1 or 1)), false, 0
    local results = {}
    local statusLbl, listFrame, searchBox
    local hintActive = true
    local trim = X.trim

    local function httpFn()
        if type(syn) == "table" and type(syn.request) == "function" then return syn.request end
        if type(http_request) == "function" then return http_request end
        if type(request) == "function" then return request end
        if type(http) == "table" and type(http.request) == "function" then return http.request end
        if type(fluxus) == "table" and type(fluxus.request) == "function" then return fluxus.request end
        return nil
    end
    local function rawRequest(opts)
        local fn = httpFn()
        if not fn then return nil, 0 end
        local ok, res = pcall(fn, opts)
        if not ok or type(res) ~= "table" then
            ok, res = pcall(fn, {url = opts.Url, method = opts.Method, headers = opts.Headers, body = opts.Body})
        end
        if not ok or type(res) ~= "table" then return nil, 0 end
        local code = tonumber(res.StatusCode or res.status_code or res.Status or res.status) or 0
        return res.Body or res.body, code
    end
    local function get(url, headers)
        headers = headers or {}
        headers["User-Agent"] = headers["User-Agent"] or UA
        return rawRequest({Url = url, Method = "GET", Headers = headers})
    end
    local function decode(body)
        if type(body) ~= "string" or body == "" then return nil end
        local ok, data = pcall(function() return HttpService:JSONDecode(body) end)
        if ok then return data end
        return nil
    end
    local function getJson(url, headers)
        local body, code = get(url, headers or {["Accept"] = "application/json"})
        return decode(body), code
    end
    local function postJson(url, payload, headers)
        headers = headers or {}
        headers["Content-Type"] = "application/json"
        headers["Accept"] = headers["Accept"] or "application/json"
        headers["User-Agent"] = headers["User-Agent"] or UA
        local body, code = rawRequest({Url = url, Method = "POST", Headers = headers, Body = HttpService:JSONEncode(payload)})
        return decode(body), code
    end
    local function enc(s) return HttpService:UrlEncode(tostring(s)) end

    local function race(jobs, timeout)
        local winner, finished, total = nil, 0, #jobs
        for _, job in ipairs(jobs) do
            task.spawn(function()
                local ok, res = pcall(job)
                finished += 1
                if ok and res and not winner then winner = res end
            end)
        end
        local startedAt = os.clock()
        while not winner and finished < total and os.clock() - startedAt < (timeout or 30) do task.wait(.1) end
        return winner
    end

    local function ensureCache()
        if type(isfolder) == "function" and type(makefolder) == "function" then
            local ok, exists = pcall(isfolder, CACHE)
            if ok and not exists then pcall(makefolder, CACHE) end
        end
    end
    local function isCached(path)
        if type(isfile) ~= "function" then return false end
        local ok, v = pcall(isfile, path)
        return ok and v == true
    end
    local function validAudio(body)
        if type(body) ~= "string" or #body < 8000 then return false end
        local h4 = body:sub(1, 4)
        if body:sub(1, 3) == "ID3" or h4 == "OggS" or h4 == "RIFF" or h4 == "fLaC" or body:sub(5, 8) == "ftyp" then return true end
        local a, b = body:byte(1), body:byte(2)
        return a == 0xFF and b ~= nil and b >= 0xE0
    end
    local function stripId3(body)
        if body:sub(1, 3) ~= "ID3" or #body < 10 then return body end
        local b7, b8, b9, b10 = body:byte(7, 10)
        local size = b7 * 2097152 + b8 * 16384 + b9 * 128 + b10
        return body:sub(11 + size)
    end
    local function parseClock(s)
        s = tostring(s or "")
        if not s:find("^%d+:%d+") then return 0 end
        local total = 0
        for n in s:gmatch("%d+") do total = total * 60 + tonumber(n) end
        return total
    end

    local function searchDeezer(q)
        q = trim(tostring(q or ""))
        if q == "" then return {}, nil end
        
        
        local endpoints = {
            "https://api.deezer.com/search?q=" .. enc(q) .. "&limit=30",
            "https://api.deezer.com/search/track?q=" .. enc(q) .. "&limit=30",
        }
        local d, code
        for _, endpoint in ipairs(endpoints) do
            local candidate, status = getJson(endpoint, { ["Accept"] = "application/json" })
            if type(candidate) == "table" and type(candidate.data) == "table" then
                d, code = candidate, status
                if #candidate.data > 0 then break end
            else
                code = status or code
            end
        end
        if type(d) ~= "table" or type(d.data) ~= "table" then
            return nil, code and code > 0 and ("Deezer HTTP error: " .. tostring(code)) or "Deezer недоступен"
        end
        local out, seen = {}, {}
        for _, t in ipairs(d.data) do
            local id = tostring(t.id or "")
            local preview = tostring(t.preview or "")
            if id ~= "" and preview ~= "" and not seen[id] then
                seen[id] = true
                out[#out + 1] = {src = "deezer", id = id, title = t.title or "?", artist = t.artist and t.artist.name or "",
                    album = t.album and t.album.title or "", dur = 30, full = tonumber(t.duration) or 0, url = preview, snip = true,
                    cover = t.album and (t.album.cover_big or t.album.cover_medium or t.album.cover)}
            end
        end
        return #out > 0 and out or nil, #out == 0 and "Ничего не найдено" or nil
    end

    local YT_KEY_WEB = "AIzaSyAO_FJ2SlqU8Q4STEHLGCilw_Y9_11qcW8"
    local YT_KEY_MUSIC = "AIzaSyC9XL3ZjWddXya6X74dJoCTL-WEYFDNX30"
    local YT_VER = "2.20250820.01.00"
    local YTM_VER = "1.20260707.12.00"
    local function ytText(node)
        if type(node) ~= "table" then return "" end
        if node.simpleText then return tostring(node.simpleText) end
        if type(node.runs) == "table" then
            local parts = {}
            for _, run in ipairs(node.runs) do parts[#parts + 1] = tostring(run.text or "") end
            return table.concat(parts)
        end
        return ""
    end
    local function collect(node, key, out, depth)
        if type(node) ~= "table" or depth > 20 then return end
        if type(node[key]) == "table" then out[#out + 1] = node[key] end
        if #node > 0 then
            for _, v in ipairs(node) do collect(v, key, out, depth + 1) end
        else
            for k, v in pairs(node) do
                if k ~= key then collect(v, key, out, depth + 1) end
            end
        end
    end
    local function searchYTWeb(q)
        local d = postJson("https://www.youtube.com/youtubei/v1/search?prettyPrint=false&key=" .. YT_KEY_WEB,
            {context = {client = {clientName = "WEB", clientVersion = YT_VER, hl = "en", gl = "US"}}, query = q, params = "EgIQAQ=="},
            {["Origin"] = "https://www.youtube.com", ["X-YouTube-Client-Name"] = "1", ["X-YouTube-Client-Version"] = YT_VER})
        if type(d) ~= "table" then return nil end
        local found, out = {}, {}
        collect(d, "videoRenderer", found, 0)
        for _, v in ipairs(found) do
            local length = ytText(v.lengthText)
            if v.videoId and length ~= "" then
                local artist = ytText(v.ownerText):gsub("%s*%- Topic$", "")
                out[#out + 1] = {src = "yt", id = v.videoId, title = ytText(v.title), artist = artist, dur = parseClock(length),
                    cover = "https://i.ytimg.com/vi/" .. v.videoId .. "/hqdefault.jpg"}
            end
        end
        return out
    end
    local function searchYTMusic(q)
        for _, params in ipairs({"EgWKAQIIAWoKEAkQBRAKEAMQBA==", ""}) do
            local payload = {context = {client = {clientName = "WEB_REMIX", clientVersion = YTM_VER, hl = "en", gl = "US"}}, query = q}
            if params ~= "" then payload.params = params end
            local d = postJson("https://music.youtube.com/youtubei/v1/search?prettyPrint=false&key=" .. YT_KEY_MUSIC, payload,
                {["Origin"] = "https://music.youtube.com", ["Referer"] = "https://music.youtube.com/", ["X-YouTube-Client-Name"] = "67", ["X-YouTube-Client-Version"] = YTM_VER})
            if type(d) == "table" then
                local items, out = {}, {}
                collect(d, "musicResponsiveListItemRenderer", items, 0)
                for _, it in ipairs(items) do
                    local vid = it.playlistItemData and it.playlistItemData.videoId
                    local cols = it.flexColumns
                    if vid and type(cols) == "table" and cols[1] then
                        local c1 = cols[1].musicResponsiveListItemFlexColumnRenderer
                        local c2 = cols[2] and cols[2].musicResponsiveListItemFlexColumnRenderer
                        local title = c1 and ytText(c1.text) or ""
                        local artist, album, dur = "", "", 0
                        if c2 and c2.text and type(c2.text.runs) == "table" then
                            local fields = {}
                            for _, run in ipairs(c2.text.runs) do
                                local tx = tostring(run.text or "")
                                if tx ~= " • " and tx:find("%S") then fields[#fields + 1] = tx end
                            end
                            if fields[1] == "Song" or fields[1] == "Video" then table.remove(fields, 1) end
                            artist = fields[1] or ""
                            album = fields[2] or ""
                            for _, f in ipairs(fields) do
                                if f:find("^%d+:%d+") then
                                    dur = parseClock(f)
                                    if album == f then album = "" end
                                end
                            end
                        end
                        local cover
                        local thumb = it.thumbnail and it.thumbnail.musicThumbnailRenderer and it.thumbnail.musicThumbnailRenderer.thumbnail
                        if thumb and type(thumb.thumbnails) == "table" and #thumb.thumbnails > 0 then
                            cover = thumb.thumbnails[#thumb.thumbnails].url
                        end
                        if title ~= "" then
                            out[#out + 1] = {src = "yt", id = vid, title = title, artist = artist, album = album, dur = dur,
                                full = dur, cover = cover or ("https://i.ytimg.com/vi/" .. vid .. "/hqdefault.jpg")}
                        end
                    end
                end
                if #out > 0 then return out end
            end
        end
        return nil
    end
    local PIPED = {"https://pipedapi.kavin.rocks", "https://pipedapi.adminforge.de", "https://api.piped.private.coffee"}
    local INVID = {"https://inv.nadeko.net", "https://yewtu.be", "https://invidious.nerdvpn.de"}
    local function searchYTLegacy(q)
        local jobs = {}
        for _, host in ipairs(PIPED) do
            jobs[#jobs + 1] = function()
                local d = getJson(host .. "/search?q=" .. enc(q) .. "&filter=videos")
                if d and type(d.items) == "table" then
                    local out = {}
                    for _, it in ipairs(d.items) do
                        local id = tostring(it.url or ""):match("[?&]v=([%w_%-]+)")
                        if id then out[#out + 1] = {src = "yt", id = id, title = it.title or "?", artist = it.uploaderName or "", dur = math.max(0, tonumber(it.duration) or 0), cover = "https://i.ytimg.com/vi/" .. id .. "/hqdefault.jpg"} end
                    end
                    if #out > 0 then return out end
                end
            end
        end
        for _, host in ipairs(INVID) do
            jobs[#jobs + 1] = function()
                local d = getJson(host .. "/api/v1/search?type=video&q=" .. enc(q))
                if type(d) == "table" and #d > 0 then
                    local out = {}
                    for _, it in ipairs(d) do
                        if it.videoId then out[#out + 1] = {src = "yt", id = it.videoId, title = it.title or "?", artist = it.author or "", dur = tonumber(it.lengthSeconds) or 0, cover = "https://i.ytimg.com/vi/" .. it.videoId .. "/hqdefault.jpg"} end
                    end
                    if #out > 0 then return out end
                end
            end
        end
        return race(jobs, 20)
    end
    local function searchYT(q)
        
        local music, web = nil, nil
        local musicDone, webDone = false, false
        task.spawn(function()
            local ok, result = pcall(searchYTMusic, q)
            if ok and type(result) == "table" and #result > 0 then music = result end
            musicDone = true
        end)
        task.spawn(function()
            local ok, result = pcall(searchYTWeb, q)
            if ok and type(result) == "table" and #result > 0 then web = result end
            webDone = true
        end)
        local startedAt = os.clock()
        while os.clock() - startedAt < 1.55 and not (musicDone and webDone) do
            task.wait(.05)
        end
        if music and web then
            local merged, seen = {}, {}
            local function append(list)
                for _, item in ipairs(list) do
                    local key = tostring(item.id or "")
                    if key ~= "" and not seen[key] then
                        seen[key] = true
                        merged[#merged + 1] = item
                        if #merged >= 30 then return end
                    end
                end
            end
            append(music)
            append(web)
            if #merged > 0 then return merged end
        end
        if music then return music end
        if web then return web end
        local okLegacy, legacy = pcall(searchYTLegacy, q)
        if okLegacy and type(legacy) == "table" and #legacy > 0 then return legacy end
        return nil, "YT Music: поиск временно недоступен"
    end

    local COBALT_STATIC = {"https://cobalt-api.meowing.de", "https://nuko-c.meowing.de", "https://cobalt-api.kwiatekmiki.com"}
    local cobaltFound
    local function discoverCobalt()
        if cobaltFound then return cobaltFound end
        cobaltFound = {}
        for _, listUrl in ipairs({"https://instances.cobalt.best/api/instances.json", "https://instances.hyper.lol/instances.json"}) do
            local ok = pcall(function()
                local list = getJson(listUrl)
                if type(list) ~= "table" then return end
                local scored = {}
                for _, it in ipairs(list) do
                    if type(it) == "table" then
                        local api = it.api or it.apiURL or it.api_url
                        local services = it.services
                        local mediaOk = true
                        if type(services) == "table" then
                            mediaOk = services.youtube == true
                            if not mediaOk then
                                for _, service in ipairs(services) do
                                    local name = tostring(service):lower()
                                    if name == "youtube" then mediaOk = true break end
                                end
                            end
                        end
                        local needsAuth = type(it.info) == "table" and it.info.auth == true
                        if api and mediaOk and it.online ~= false and not needsAuth then
                            api = tostring(api)
                            if not api:find("^https?://") then api = tostring(it.protocol or "https") .. "://" .. api end
                            scored[#scored + 1] = {url = api, score = tonumber(it.score) or 0}
                        end
                    end
                end
                table.sort(scored, function(a, b) return a.score > b.score end)
                for i = 1, math.min(8, #scored) do cobaltFound[#cobaltFound + 1] = scored[i].url end
            end)
            if ok and #cobaltFound > 0 then break end
        end
        return cobaltFound
    end
    local function cobaltFetch(base, videoUrl, key)
        local headers = {["Accept"] = "application/json", ["Content-Type"] = "application/json", ["User-Agent"] = UA}
        if key ~= "" then headers["Authorization"] = "Api-Key " .. key end
        local payloads = {
            {path = "/", data = {url = videoUrl, downloadMode = "audio", audioFormat = "mp3", audioBitrate = "192"}},
        }
        for _, pl in ipairs(payloads) do
            local raw = rawRequest({Url = base .. pl.path, Method = "POST", Headers = headers, Body = HttpService:JSONEncode(pl.data)})
            local d = decode(raw)
            if type(d) == "table" then
                local links = {}
                if d.status == "tunnel" or d.status == "redirect" or d.status == "stream" or d.status == "success" then
                    if type(d.url) == "string" then links[#links + 1] = d.url end
                elseif d.status == "picker" then
                    if type(d.audio) == "string" then links[#links + 1] = d.audio end
                    if type(d.picker) == "table" then
                        for _, option in ipairs(d.picker) do if type(option) == "table" and type(option.url) == "string" then links[#links + 1] = option.url end end
                    end
                elseif d.status == "local-processing" and type(d.tunnel) == "table" then
                    for _, option in ipairs(d.tunnel) do
                        if type(option) == "string" and option:find("^https?://") then links[#links + 1] = option
                        elseif type(option) == "table" and type(option.url) == "string" then links[#links + 1] = option.url end
                    end
                end
                if #links == 0 and type(d.tunnel) == "table" then
                    for _, option in ipairs(d.tunnel) do
                        if type(option) == "string" and option:find("^https?://") then links[#links + 1] = option
                        elseif type(option) == "table" and type(option.url) == "string" then links[#links + 1] = option.url end
                    end
                end
                for _, link in ipairs(links) do
                    local audio = get(link, {["Accept"] = "*/*"})
                    if validAudio(audio) then return audio end
                end
            end
        end
        return nil
    end
    local function fetchLink(link)
        if type(link) ~= "string" or not link:find("^https?://") then return nil end
        local audio = get(link, {["Accept"] = "*/*"})
        if validAudio(audio) then return audio end
        return nil
    end
    local function ytmp3geFetch(videoUrl)
        local body = rawRequest({Url = "https://ytmp3.ge/api/convert", Method = "POST",
            Headers = {["Content-Type"] = "application/x-www-form-urlencoded", ["Accept"] = "application/json", ["User-Agent"] = UA, ["Origin"] = "https://ytmp3.ge", ["Referer"] = "https://ytmp3.ge/"},
            Body = "youtube_url=" .. enc(videoUrl) .. "&quality=192"})
        local d = decode(body)
        if type(d) == "table" and d.success ~= false then return fetchLink(d.downloadUrl) end
        return nil
    end
    local SAVENOW = {"https://p.savenow.to", "https://p.oceansaver.in"}
    local SAVENOW_KEY = "dfcb6d76f2f6a9894gjkege8a4ab232222"
    local function savenowFetch(base, videoUrl)
        local d = getJson(base .. "/ajax/download.php?copyright=0&format=mp3&url=" .. enc(videoUrl) .. "&api=" .. SAVENOW_KEY)
        if type(d) ~= "table" or not d.success then return nil end
        local progress = d.progress_url or (d.id and ("https://p.oceansaver.in/ajax/progress.php?id=" .. tostring(d.id)))
        if not progress then return nil end
        local startedAt = os.clock()
        while os.clock() - startedAt < 50 do
            local p = getJson(progress)
            if type(p) == "table" then
                local link = p.download_url
                if (type(link) ~= "string" or link == "") and type(p.alternative_download_urls) == "table" then
                    local alt = p.alternative_download_urls[1]
                    link = type(alt) == "table" and (alt.url or alt.download_url) or alt
                end
                if type(link) == "string" and link ~= "" and (tonumber(p.progress) or 0) >= 1000 then
                    local audio = fetchLink(link)
                    if audio then return audio end
                    return nil
                end
                if p.success == 0 and tonumber(p.progress) == 0 and p.text and tostring(p.text):lower():find("error") then return nil end
            end
            task.wait(1.5)
        end
        return nil
    end
    local downloadYT
    local function matchOther(r)
        local q = trim((r.artist ~= "" and (r.artist .. " ") or "") .. r.title)
        q = q:gsub("%b()", " "):gsub("%b[]", " "):gsub("%s+", " ")
        local okSearch, list = pcall(searchYT, q)
        if not okSearch or type(list) ~= "table" then return nil end
        local best, bestScore = nil, -1
        for i = 1, math.min(#list, 8) do
            local candidate = list[i]
            local durationOk = not (candidate.dur and candidate.dur > 0 and r.full and r.full > 0)
                or math.abs(candidate.dur - r.full) <= math.max(22, r.full * .11)
            if durationOk then
                local titleScore, artistScore = 0, 0
                if X and type(X.sim) == "function" then
                    local okT, st = pcall(X.sim, candidate.title or "", r.title or "")
                    if okT then titleScore = tonumber(st) or 0 end
                    local okA, sa = pcall(X.sim, candidate.artist or "", r.artist or "")
                    if okA then artistScore = tonumber(sa) or 0 end
                else
                    titleScore = tostring(candidate.title or ""):lower() == tostring(r.title or ""):lower() and 1 or 0
                    artistScore = tostring(candidate.artist or ""):lower() == tostring(r.artist or ""):lower() and .7 or 0
                end
                local score = titleScore * .7 + artistScore * .2 + (durationOk and .1 or 0) - (i - 1) * .002
                if score > bestScore then best, bestScore = candidate, score end
            end
        end
        if best and bestScore >= .55 and downloadYT then
            local body = downloadYT(best)
            if validAudio(body) then best.fullResolved = true; return body, best end
        end
        return nil
    end
    downloadYT = function(r, stage)
        local key = ""
        local bases, seen = {}, {}
        local function add(u)
            u = trim(tostring(u or "")):gsub("/+$", "")
            if u ~= "" and u:find("^https?://") and not seen[u] then seen[u] = true; bases[#bases + 1] = u end
        end
        local url = "https://www.youtube.com/watch?v=" .. r.id
        local jobs = {}
        jobs[#jobs + 1] = function() return ytmp3geFetch(url) end
        for _, host in ipairs(SAVENOW) do jobs[#jobs + 1] = function() return savenowFetch(host, url) end end
        for _, b in ipairs(COBALT_STATIC) do add(b) end
        for _, b in ipairs(discoverCobalt()) do add(b) end
        for i = 1, math.min(#bases, 8) do
            local base = bases[i]
            jobs[#jobs + 1] = function() return cobaltFetch(base, url, key) end
        end
        return race(jobs, 60)
    end

    local function downloadDeezer(r)
        
        
        local preview = tostring(r.url or "")
        if preview == "" then return nil end
        local body = get(preview, { ["Accept"] = "*/*", ["Referer"] = "https://www.deezer.com/" })
        if validAudio(body) then return body end
        
        body = get(preview, { ["Accept"] = "*/*" })
        if validAudio(body) then return body end
        return nil
    end

    local function fetchTrack(r, onDone, stage)
        ensureCache()
        local safe = tostring(r.id):gsub("[^%w_%-]", "")
        local ext = r.ext or "mp3"
        local path = CACHE .. "/" .. r.src .. "_" .. safe .. "." .. ext
        if isCached(path) then
            if type(readfile) ~= "function" then onDone(path, nil, r) return end
            local okRead, cachedBody = pcall(readfile, path)
            if okRead and validAudio(cachedBody) then onDone(path, nil, r) return end
            if type(delfile) == "function" then pcall(delfile, path) end
        end
        local body, used = nil, r
        if r.src == "yt" then
            stage("YT Music: конвертация...")
            body = downloadYT(r, stage)
        elseif r.src == "deezer" then
            stage("Deezer: загружаю превью...")
            body = downloadDeezer(r)
            if not validAudio(body) then
                stage("Deezer: ищу полную версию через YT Music...")
                local matched, match = matchOther(r)
                if validAudio(matched) then body, used = matched, match or r end
            end
        else
            body = get(r.url, { ["Accept"] = "*/*" })
        end
        if not validAudio(body) then
            local message = r.src == "yt" and "YT Music: публичные конвертеры сейчас недоступны" or
                (r.src == "deezer" and "Deezer: превью не загрузилось, попробуйте повторить поиск" or "Не удалось скачать трек")
            onDone(nil, message)
            return
        end
        if not pcall(writefile, path, body) then onDone(nil, "Не удалось сохранить файл") return end
        onDone(path, nil, used)
    end

    local SOURCES = {
        {name = "Deezer", search = searchDeezer},
        {name = "YT Music", search = searchYT},
    }


    local function setStatus(text, col)
        if not statusLbl or not statusLbl.Parent then return end
        hintActive = false
        local display = tostring(text or "")
        local httpPrefix = "Deezer HTTP error: "
        if display:sub(1, #httpPrefix) == httpPrefix then
            display = T("Deezer HTTP error: ") .. display:sub(#httpPrefix + 1)
        else
            display = T(display)
        end
        statusLbl.Text = display
        statusLbl.TextColor3 = col or C.sub
    end
    local function fmtDur(s)
        s = tonumber(s) or 0
        return s > 0 and U.fmtT(s) or ""
    end

    local function render()
        __AuraFix_clearGenerated(listFrame)
        for i, r in ipairs(results) do
            local row = U.new("Frame", {Size = UDim2.new(1, 0, 0, 46), BackgroundColor3 = C.card, BackgroundTransparency = .035, LayoutOrder = i}, listFrame)
            U.round(row, 8)
            U.stroke(row, 1, C.border, .76)
            U.lbl(row, "", 11, C.text, {Text = r.title, Position = UDim2.fromOffset(10, 4), Size = UDim2.new(1, -116, 0, 17), Font = Enum.Font.GothamBold, TextTruncate = Enum.TextTruncate.AtEnd})
            local sub = (r.artist ~= "" and r.artist or "—")
            if fmtDur(r.dur) ~= "" then sub = sub .. " · " .. fmtDur(r.dur) end
            if r.snip then sub = sub .. " · " .. T("превью") end
            if r.reason and r.reason ~= "" then sub = sub .. " · " .. tostring(r.reason) end
            U.lbl(row, "", 9, C.sub, {Text = sub, Position = UDim2.fromOffset(10, 25), Size = UDim2.new(1, -116, 0, 14), TextTruncate = Enum.TextTruncate.AtEnd})

            local function act(kind)
                if r.busy then return end
                r.busy = true
                local preloadTicket
                if kind == "play" and preloadLyricsForTrack then
                    preloadTicket = preloadLyricsForTrack(r.title, r.artist, {
                        full = tonumber(r.full) or tonumber(r.dur) or 0,
                        album = r.album or "",
                        cover = r.cover,
                        videoId = r.src == "yt" and r.id or nil,
                        online = true,
                    })
                end
                setStatus(T("Скачиваю") .. ": " .. r.title)
                task.spawn(function()
                    if r.src == "deezer" and (not r.url or r.url == "") and r.id then
                        local fresh = getJson("https://api.deezer.com/track/" .. enc(r.id), { ["Accept"] = "application/json" })
                        if type(fresh) == "table" then
                            r.url = fresh.preview or r.url
                            r.full = tonumber(fresh.duration) or r.full
                            r.cover = (fresh.album and (fresh.album.cover_xl or fresh.album.cover_big or fresh.album.cover_medium)) or r.cover
                        end
                    end
                    if r.src == "deezer" and (not r.url or r.url == "") then
                        r.busy = false
                        setStatus(T("Не удалось обновить превью трека"), C.bad)
                        return
                    end
                    fetchTrack(r, function(path, err, used)
                        r.busy = false
                        if not path then
                            if cancelLyricsPreload then cancelLyricsPreload(preloadTicket) end
                            setStatus(err or "Не удалось скачать трек", C.bad)
                            U.toast(err or "Не удалось скачать трек", C.bad)
                            return
                        end
                        setStatus("Готово", C.good)
                        if used and used.fullResolved then
                            r.snip = false
                            r.dur = used.dur or r.full or r.dur
                        end
                        local info = {
            cover = (used and used.cover) or r.cover,
            dur = (used and used.dur) or r.dur or r.full,
            full = (used and tonumber(used.full)) or tonumber(r.full) or tonumber(r.dur) or 0,
            album = (used and used.album) or r.album or "",
            videoId = (used and used.src == "yt" and used.id) or (r.src == "yt" and r.id) or nil,
            keepTitle = true,
            online = true,
        }
                        if kind == "play" then
                            play(path, "file", r.title, r.artist, info)
                        else
                            for _, queued in ipairs(queueItems) do
                                if queued.path == path then U.toast("Уже в очереди", C.warn) return end
                            end
                            table.insert(queueItems, {path = path, title = r.title, artist = r.artist, info = info})
                            __AuraFix_renderQueue()
                            U.toast("Добавлено в очередь", C.good)
                        end
                    end, function(text) setStatus(text) end)
                end)
            end

            local playBtn = U.new("TextButton", {Text = "▶", Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = WHITE, AutoButtonColor = false, BackgroundColor3 = accent, AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, -7, .5, 0), Size = UDim2.fromOffset(31, 29)}, row)
            U.round(playBtn, 7)
            U.press(playBtn, true)
            cn(playBtn.Activated, function() act("play") end)
            local addBtn = U.new("TextButton", {Text = "+", Font = Enum.Font.GothamBold, TextSize = 17, TextColor3 = C.text, AutoButtonColor = false, BackgroundColor3 = C.card2, AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, -43, .5, 0), Size = UDim2.fromOffset(29, 29)}, row)
            U.round(addBtn, 7)
            U.press(addBtn, true)
            cn(addBtn.Activated, function() act("queue") end)
        end
    end

    local function doSearch()
        local q = trim(searchBox.Text or "")
        if q == "" then U.toast("Введите запрос", C.warn) return end
        if busy then return end
        if not httpFn() then
            setStatus("Исполнитель не поддерживает HTTP-запросы", C.bad)
            return
        end
        busy = true
        token += 1
        local my = token
        setStatus("Поиск...")
        task.spawn(function()
            local list, err
            local isLink = q:find("^https?://") ~= nil
            local lowered = q:lower()
            local ytId = isLink and (lowered:find("music%.youtube%.com/") or lowered:find("youtube%.com/") or lowered:find("youtu%.be/")) and q:match("[?&]v=([%w_%-]+)")
            if not ytId and isLink then ytId = q:match("youtu%.be/([%w_%-]+)") end
            local okSearch = pcall(function()
                if ytId then
                    local d = getJson("https://www.youtube.com/oembed?format=json&url=" .. enc("https://www.youtube.com/watch?v=" .. ytId))
                    list = {{src = "yt", id = ytId, title = d and d.title or ("YouTube " .. ytId), artist = d and d.author_name or "", dur = 0, cover = "https://i.ytimg.com/vi/" .. ytId .. "/hqdefault.jpg"}}
                elseif isLink and (lowered:find("%.mp3") or lowered:find("%.ogg") or lowered:find("%.wav") or lowered:find("%.flac") or lowered:find("%.m4a")) then
                    local ext = lowered:match("%.(mp3)") or lowered:match("%.(ogg)") or lowered:match("%.(wav)") or lowered:match("%.(flac)") or lowered:match("%.(m4a)")
                    local name = q:match("([^/?#]+)%.%w+[?#]?[^/]*$") or "audio"
                    list = {{src = "url", id = tostring(#q) .. name, title = name, artist = q:match("^https?://([^/]+)") or "", dur = 0, url = q, ext = ext}}
                else
                    list, err = SOURCES[sourceIdx].search(q)
                end
            end)
            if not okSearch then err = "Ошибка поиска" end
            busy = false
            if my ~= token then return end
            results = list or {}
            render()
            if #results > 0 then setStatus(T("Найдено") .. ": " .. tostring(#results), C.good) else setStatus(err or "Ничего не найдено", C.warn) end
        end)
    end

    U.section(page, "ОНЛАЙН-ПОИСК")
    local chipCard = U.card(page, 52)
    local chips = {}
    local function paintChips()
        for i, chip in ipairs(chips) do
            tw(chip, {BackgroundColor3 = i == sourceIdx and accent or C.card2}, .15)
        end
    end
    for i, src in ipairs(SOURCES) do
        local col, rowN = (i - 1) % 2, math.floor((i - 1) / 2)
        local chip = U.new("TextButton", {Text = src.name, Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = C.text, AutoButtonColor = false,
            BackgroundColor3 = C.card2, Position = UDim2.new(col / 2, 6, 0, 8 + rowN * 36), Size = UDim2.new(.5, -9, 0, 29)}, chipCard)
        U.round(chip, 7)
        U.press(chip, true)
        U.acc(chip, "BackgroundColor3", function() return i == sourceIdx and accent or C.card2 end)
        chips[i] = chip
        cn(chip.Activated, function()
            sourceIdx = i
            cfg.onlineSource = i
            paintChips()
        end)
    end
    if savedOnlineSource == 2 then sourceIdx = 2 else sourceIdx = 1 end
    cfg.onlineSource = sourceIdx
    paintChips()

    local searchCard = U.card(page, 42)
    searchBox = U.new("TextBox", {Text = "", ClearTextOnFocus = false, Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = C.text, PlaceholderColor3 = C.sub,
        PlaceholderText = T("Название, исполнитель или ссылка"), BackgroundColor3 = C.card2, TextXAlignment = Enum.TextXAlignment.Left, ClipsDescendants = true,
        Position = UDim2.fromOffset(6, 6), Size = UDim2.new(1, -94, 1, -12)}, searchCard)
    U.round(searchBox, 6)
    U.new("UIPadding", {PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 6)}, searchBox)
    local goBtn = U.button(searchCard, "Найти", doSearch, true, UDim2.new(0, 76, 1, -12))
    goBtn.Position = UDim2.new(1, -82, 0, 6)
    cn(searchBox.FocusLost, function(enter) if enter then doSearch() end end)
    trReg[#trReg + 1] = function() if searchBox.Parent then searchBox.PlaceholderText = T("Название, исполнитель или ссылка") end end

    statusLbl = U.lbl(page, "", 10, C.sub, {Size = UDim2.new(1, 0, 0, 28)})
    statusLbl.Text = T("Поиск по выбранному источнику")
    statusLbl.TextWrapped = true
    statusLbl.TextTruncate = Enum.TextTruncate.None
    trReg[#trReg + 1] = function()
        if hintActive and statusLbl.Parent then statusLbl.Text = T("Поиск по выбранному источнику") end
    end

    listFrame = U.new("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1}, page)
    U.new("UIListLayout", {Padding = UDim.new(0, 4)}, listFrame)

    U.section(page, T("ПЕРСОНАЛЬНЫЕ РЕКОМЕНДАЦИИ"))
    local recCard = U.card(page, 58)
    local recInfo = U.lbl(recCard, "", 10, C.sub, {Position = UDim2.fromOffset(10, 4), Size = UDim2.new(1, -130, 0, 18), TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd})
    local recStatus = U.lbl(page, "", 10, C.sub, {Size = UDim2.new(1, 0, 0, 22), TextWrapped = true})
    local recBusy = false
    local recRunToken = 0
    local function updateRecInfo()
        local seeds = getMusicTasteArtists(3)
        local trackCount = #musicTaste.history
        if trackCount == 0 then
            recInfo.Text = T("Пока нет истории прослушивания — включи несколько треков.")
        else
            local names = {}
            for i = 1, math.min(3, #seeds) do names[#names + 1] = seeds[i].name end
            recInfo.Text = tostring(trackCount) .. T(" треков в профиле · ") .. (#names > 0 and table.concat(names, ", ") or T("профиль собирается"))
        end
    end
    __AuraFix_updateMusicTasteUI = updateRecInfo
    local function saveRecommendationCache(items)
        local cache = {}
        for i = 1, math.min(30, #items) do
            local r = items[i]
            cache[#cache + 1] = {
                id = tostring(r.id or ""), title = tostring(r.title or ""), artist = tostring(r.artist or ""),
                album = tostring(r.album or ""), dur = tonumber(r.dur) or 0, full = tonumber(r.full) or tonumber(r.dur) or 0,
                cover = tostring(r.cover or ""), reason = tostring(r.reason or ""), src = "deezer",
            }
        end
        cfg.musicRecCache = {savedAt = os.time(), items = cache}
        pcall(U.saveCfg)
    end
    local function renderRecommendationCache()
        local cache = type(cfg.musicRecCache) == "table" and cfg.musicRecCache.items or nil
        if type(cache) ~= "table" or #cache == 0 then return false end
        local restored = {}
        local listened = {}
        for _, item in ipairs(musicTaste.history) do
            if type(item) == "table" then listened[musicTasteKey(item.title, item.artist)] = true end
        end
        for _, r in ipairs(cache) do
            if type(r) == "table" and tostring(r.id or ""):match("^%d+$") and r.title and r.artist
                and not listened[musicTasteKey(r.title, r.artist)] then
                restored[#restored + 1] = {
                    src = "deezer", id = tostring(r.id), title = tostring(r.title), artist = tostring(r.artist),
                    album = tostring(r.album or ""), dur = tonumber(r.dur) or 0, full = tonumber(r.full) or tonumber(r.dur) or 0,
                    cover = tostring(r.cover or ""), reason = tostring(r.reason or T("Ранее подобрано")), snip = true,
                }
            end
        end
        if #restored == 0 then return false end
        results = restored
        render()
        local age = math.max(0, os.time() - (tonumber(cfg.musicRecCache.savedAt) or os.time()))
        recStatus.Text = T("Восстановлены прошлые рекомендации · ") .. (age < 60 and T("недавно") or (math.floor(age / 3600) .. T(" ч назад")))
        return true
    end
    local function buildRecommendations()
        if recBusy then return end
        if not httpFn() then U.toast(T("Для рекомендаций нужен HTTP-доступ"), C.bad); return end
        local seeds = getMusicTasteArtists(3)
        if #seeds == 0 then U.toast(T("Сначала прослушай несколько треков, чтобы собрать музыкальный профиль"), C.warn); updateRecInfo(); return end
        recBusy = true
        recStatus.Text = T("Анализирую историю и ищу похожих исполнителей...")
        recRunToken += 1
        local myToken = recRunToken
        task.spawn(function()
            local artistIds, relatedArtists, seenArtists = {}, {}, {}
            for i = 1, math.min(3, #seeds) do
                local seed = seeds[i]
                local payload = getJson("https://api.deezer.com/search/artist?q=" .. enc(seed.name) .. "&limit=5", { ["Accept"] = "application/json" })
                local bestId
                if type(payload) == "table" and type(payload.data) == "table" then
                    for _, candidate in ipairs(payload.data) do
                        local name = tostring(candidate.name or "")
                        if name ~= "" and X.sim(name, seed.name) >= .55 then bestId = tonumber(candidate.id); break end
                    end
                end
                if bestId then
                    artistIds[#artistIds + 1] = {id = bestId, name = seed.name}
                    local related = getJson("https://api.deezer.com/artist/" .. tostring(bestId) .. "/related?limit=6", { ["Accept"] = "application/json" })
                    if type(related) == "table" and type(related.data) == "table" then
                        for rank, artist in ipairs(related.data) do
                            local id = tonumber(artist.id)
                            local name = tostring(artist.name or "")
                            local key = tostring(id or "")
                            if id and name ~= "" and not seenArtists[key] then
                                seenArtists[key] = true
                                relatedArtists[#relatedArtists + 1] = {id = id, name = name, seed = seed.name, rank = rank}
                            end
                        end
                    end
                end
                task.wait(.04)
            end
            if #relatedArtists == 0 then
                for _, seed in ipairs(artistIds) do relatedArtists[#relatedArtists + 1] = {id = seed.id, name = seed.name, seed = seed.name, rank = 6} end
            end
            table.sort(relatedArtists, function(a, b) return a.rank < b.rank end)
            local candidateArtists = {}
            for i = 1, math.min(6, #relatedArtists) do candidateArtists[#candidateArtists + 1] = relatedArtists[i] end
            local candidates, seenTracks = {}, {}
            local collectionOpen = true
            local listened = {}
            for _, item in ipairs(musicTaste.history) do
                listened[musicTasteKey(item.title, item.artist)] = true
            end
            local pending = #candidateArtists
            for _, artist in ipairs(candidateArtists) do
                task.spawn(function()
                    local payload = getJson("https://api.deezer.com/artist/" .. tostring(artist.id) .. "/top?limit=8", { ["Accept"] = "application/json" })
                    if type(payload) == "table" and type(payload.data) == "table" then
                        for rank, track in ipairs(payload.data) do
                            local id = tostring(track.id or "")
                            local title = tostring(track.title or "")
                            local artistName = track.artist and tostring(track.artist.name or artist.name) or artist.name
                            local key = musicTasteKey(title, artistName)
                            if collectionOpen and id:match("^%d+$") and title ~= "" and not seenTracks[id] and not listened[key] then
                                seenTracks[id] = true
                                candidates[#candidates + 1] = {
                                    src = "deezer", id = id, title = title, artist = artistName,
                                    album = track.album and tostring(track.album.title or "") or "",
                                    dur = tonumber(track.duration) or 0, full = tonumber(track.duration) or 0,
                                    cover = track.album and (track.album.cover_xl or track.album.cover_big or track.album.cover_medium) or "",
                                    url = track.preview, snip = true, reason = T("похож на ") .. artist.seed,
                                    rankScore = (7 - artist.rank) * 10 + (9 - rank),
                                }
                            end
                        end
                    end
                    pending -= 1
                end)
            end
            local waitStart = os.clock()
            while pending > 0 and os.clock() - waitStart < 16 do task.wait(.08) end
            collectionOpen = false
            table.sort(candidates, function(a, b) return (a.rankScore or 0) > (b.rankScore or 0) end)
            local final, seenArtistsInResults = {}, {}
            for _, item in ipairs(candidates) do
                local akey = tostring(item.artist or ""):lower()
                local artistCount = seenArtistsInResults[akey] or 0
                if artistCount < 3 then
                    final[#final + 1] = item
                    seenArtistsInResults[akey] = artistCount + 1
                    if #final >= 18 then break end
                end
            end
            recBusy = false
            if myToken ~= recRunToken then return end
            if #final == 0 then
                recStatus.Text = T("Не удалось получить похожие треки. Проверь HTTP-доступ и попробуй ещё раз.")
                U.toast(T("Рекомендации пока недоступны"), C.warn)
                return
            end
            results = final
            render()
            saveRecommendationCache(final)
            recStatus.Text = T("Подобрано ") .. tostring(#final) .. T(" треков по истории прослушивания.")
            updateRecInfo()
        end)
    end
    local recButton = U.button(recCard, T("Подобрать"), buildRecommendations, true, UDim2.new(0, 104, 0, 27))
    recButton.Position = UDim2.new(1, -110, 1, -31)
    local clearTasteButton = U.button(recCard, T("Сбросить профиль"), function()
        recRunToken += 1
        recBusy = false
        musicTaste.history = {}
        cfg.musicTaste = musicTaste
        cfg.musicRecCache = nil
        pcall(U.saveCfg)
        results = {}
        render()
        recStatus.Text = T("Профиль прослушивания очищен.")
        updateRecInfo()
    end, false, UDim2.new(0, 104, 0, 24))
    clearTasteButton.Position = UDim2.new(1, -110, 0, 4)
    updateRecInfo()
    renderRecommendationCache()

    __AuraFix_queueHeading = __AuraFixUtil.section(__AuraFix_po,
        "ОЧЕРЕДЬ")
    __AuraFix_queueInfo = __AuraFixUtil.card(__AuraFix_po,
        30)
    queueStatus = __AuraFixUtil.lbl(__AuraFix_queueInfo,
        "Очередь пуста",
        11,
        C.sub,
        {Position = UDim2.fromOffset(10,
        0),
        Size = UDim2.new(1,
        -96,
        1,
        0)})
    __AuraFix_clearQueueButton = __AuraFixUtil.button(__AuraFix_queueInfo,
        "Очистить очередь",
        function()
    	table.clear(queueItems)
    	if queueList then
    		for _, child in ipairs(queueList:GetChildren()) do
    			if not child:IsA("UIListLayout") then child:Destroy() end
    		end
    	end
    	queueStatus.Text = T("Очередь пуста")
    	__AuraFixUtil.toast("Список очищен")
    end,
        false,
        UDim2.new(0,
        90,
        1,
        -8))
    __AuraFix_clearQueueButton.Position = UDim2.new(1,
        -94,
        0,
        4)
    __AuraFixUtil.toggle(__AuraFix_po, "Авто-очередь", true, function(v) queueAutoPlay = v end, "queueAutoPlay")
    queueList = __AuraFixUtil.new("Frame",
        {Size = UDim2.new(1,
        0,
        0,
        0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1},
        __AuraFix_po)
    __AuraFixUtil.new("UIListLayout",
        {Padding = UDim.new(0,
        4),
        SortOrder = Enum.SortOrder.LayoutOrder},
        queueList)

    __AuraFix_renderQueue()

    U.section(page, "КЭШ")
    U.button(page, "Очистить кэш скачанных треков", function()
        local removed = 0
        if type(listfiles) == "function" and type(delfile) == "function" then
            local ok, files = pcall(listfiles, CACHE)
            if ok and type(files) == "table" then
                for _, f in ipairs(files) do
                    local lower = tostring(f):lower()
                    if lower:find("%.mp3$") or lower:find("%.ogg$") or lower:find("%.wav$") or lower:find("%.flac$") or lower:find("%.m4a$") or lower:find("%.jpg$") or lower:find("%.png$") then
                        if pcall(delfile, f) then removed += 1 end
                    end
                end
            end
        end
        U.toast(T("Кэш очищен") .. ": " .. tostring(removed), C.good)
    end)
end

__AuraFix_vc = __AuraFixUtil.card(__AuraFix_pg,
    56)
local __AuraFix_visualGlow = __AuraFixUtil.new("Frame", {AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.56),Size=UDim2.fromScale(1,.72),BackgroundColor3=accent,BackgroundTransparency=.975,BorderSizePixel=0,ZIndex=0}, __AuraFix_vc)
__AuraFixUtil.new("UIGradient", {Rotation=90,Color=ColorSequence.new(__AuraFixUtil.light(accent),accent),Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(.5,.35),NumberSequenceKeypoint.new(1,1)})}, __AuraFix_visualGlow)
local __AuraFix_visualLine = __AuraFixUtil.new("Frame", {Position=UDim2.new(0,8,1,-6),Size=UDim2.new(1,-16,0,1),BackgroundColor3=accent,BackgroundTransparency=.72,ZIndex=1}, __AuraFix_vc)
__AuraFixUtil.acc(__AuraFix_visualLine,"BackgroundColor3")
__AuraFix_bars = {}
local VISUAL_BAR_COUNT = 64
for n = 1, VISUAL_BAR_COUNT do
    local b = __AuraFixUtil.new("Frame", {
        BackgroundColor3 = WHITE,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new((n - 1) / VISUAL_BAR_COUNT, 1, 1, -6),
        Size = UDim2.new(1 / VISUAL_BAR_COUNT, -2, 0, 3),
    }, __AuraFix_vc)
    __AuraFixUtil.round(b, 2)
    __AuraFixUtil.grad(b, function()
        return ColorSequence.new(__AuraFixUtil.light(accent):Lerp(accent, .4), accent)
    end, {Rotation = 90})
    local cap = __AuraFixUtil.new("Frame", {
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new((n - 1) / VISUAL_BAR_COUNT, 1, 1, -11),
        Size = UDim2.new(1 / VISUAL_BAR_COUNT, -2, 0, 2),
    }, __AuraFix_vc)
    __AuraFixUtil.round(cap, 1)
    __AuraFixUtil.acc(cap, "BackgroundColor3")
    __AuraFix_bars[n] = {f = b, c = cap, h = 0, p = 0}
end
__AuraFix_analysisCard = __AuraFixUtil.card(__AuraFix_pg, 102)
local __AuraFix_analysisTitle = __AuraFixUtil.lbl(__AuraFix_analysisCard, "TRACK ANALYSIS", 8, C.sub, {Position = UDim2.fromOffset(9, 4), Size = UDim2.new(1, -18, 0, 12), Font = Enum.Font.GothamBold})
bind(__AuraFix_analysisTitle, "TRACK ANALYSIS")
__AuraFix_analysisMood = __AuraFixUtil.lbl(__AuraFix_analysisCard, T("Waiting for a track"), 10, C.text, {Position = UDim2.fromOffset(9, 17), Size = UDim2.new(1, -94, 0, 16), Font = Enum.Font.GothamBold, TextTruncate = Enum.TextTruncate.AtEnd})
local __AuraFix_analysisBpm = __AuraFixUtil.lbl(__AuraFix_analysisCard, "BPM  —", 9, accent, {AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -9, 0, 16), Size = UDim2.fromOffset(80, 16), TextXAlignment = Enum.TextXAlignment.Right, Font = Enum.Font.GothamBold})
__AuraFixUtil.acc(__AuraFix_analysisBpm, "TextColor3")
__AuraFix_analysisEnergyLabel = __AuraFixUtil.lbl(__AuraFix_analysisCard, "Energy", 6, C.sub, {Position = UDim2.fromOffset(9, 34), Size = UDim2.fromOffset(46, 8), Font = Enum.Font.GothamBold})
__AuraFix_analysisTrack = __AuraFixUtil.new("Frame", {Position = UDim2.fromOffset(9, 44), Size = UDim2.new(1, -18, 0, 2), BackgroundColor3 = C.card2}, __AuraFix_analysisCard)
__AuraFixUtil.round(__AuraFix_analysisTrack, 2)
__AuraFix_analysisFill = __AuraFixUtil.new("Frame", {Size = UDim2.fromScale(0, 1), BackgroundColor3 = accent}, __AuraFix_analysisTrack)
__AuraFixUtil.round(__AuraFix_analysisFill, 2)
__AuraFixUtil.acc(__AuraFix_analysisFill, "BackgroundColor3")
local __AuraFix_bandFills = {}
for index, data in ipairs({{"LOW", 0, accent}, {"MID", .34, C.softBlue}, {"HIGH", .68, C.warn}}) do
    local slot = __AuraFixUtil.new("Frame", {Position = UDim2.new(data[2], 0, 0, 53), Size = UDim2.new(index == 1 and .31 or (index == 2 and .31 or .32), -3, 0, 2), BackgroundColor3 = C.card2}, __AuraFix_analysisCard)
    __AuraFixUtil.round(slot, 2)
    local fill = __AuraFixUtil.new("Frame", {Size = UDim2.fromScale(0, 1), BackgroundColor3 = data[3]}, slot)
    __AuraFixUtil.round(fill, 2)
    local label = __AuraFixUtil.lbl(__AuraFix_analysisCard, data[1], 5, C.sub, {Position = UDim2.new(data[2], 0, 0, 56), Size = UDim2.new(.31, -2, 0, 6), Font = Enum.Font.GothamBold})
    __AuraFix_bandFills[index] = fill
    if index == 1 then __AuraFixUtil.acc(fill, "BackgroundColor3") elseif index == 2 then __AuraFixUtil.acc(fill, "BackgroundColor3", function() return C.softBlue end) else __AuraFixUtil.acc(fill, "BackgroundColor3", function() return C.warn end) end
end
local __AuraFix_analysisInsights = {}
for index, phrase in ipairs({"Качает норм", "Бас прям жир", "Темп быстрый", "Бит мягкий"}) do
    local col = (index - 1) % 2
    local row = math.floor((index - 1) / 2)
    local x = col / 2
    local y = 68 + row * 16
    local pill = __AuraFixUtil.new("Frame", {Position = UDim2.new(x, 0, 0, y), Size = UDim2.new(.5, -4, 0, 14), BackgroundColor3 = C.card2, BackgroundTransparency = .1}, __AuraFix_analysisCard)
    __AuraFixUtil.round(pill, 5)
    local label = __AuraFixUtil.lbl(pill, T(phrase), 6, C.sub, {Position = UDim2.fromOffset(2, 0), Size = UDim2.new(1, -4, 1, 0), TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd, Font = Enum.Font.GothamBold})
    __AuraFix_analysisInsights[index] = label
end
__AuraSL.prog = __AuraFixUtil.slider(__AuraFix_pg,
    "Трек",
    0,
    1,
    0,
    function(v)
	local l = sound.TimeLength
	return __AuraFixUtil.fmtT(v * l) .. " / " .. __AuraFixUtil.fmtT(l)
end,
    function(v)
	if sound.TimeLength > 0 then sound.TimePosition = v * sound.TimeLength end
end,
    nil,
    nil,
    true)
__AuraFix_r = __AuraFixUtil.row(__AuraFix_pg,
    32)
__AuraFix_q = UDim2.new(.25,
    -5,
    1,
    0)
__AuraFixUtil.button(__AuraFix_r,
    "-10с",
    function() sound.TimePosition = math.max(0,
    sound.TimePosition - 10) end,
    false,
    __AuraFix_q)
__AuraSL.pauseB = __AuraFixUtil.button(__AuraFix_r,
    "Пауза",
    function()
	if sound.IsPlaying then sound:Pause()
	elseif sound.IsPaused then sound:Resume()
	elseif sound.SoundId ~= "" then endedF = false; sound:Play() end
end,
    true,
    __AuraFix_q)
__AuraFixUtil.button(__AuraFix_r,
    "Стоп",
    function()
	local bound = __AuraFixUtil.LFX and __AuraFixUtil.LFX.rebind
	playTok += 1
	if bound then bound(playTok) end
	sound:Stop()
	if not trackOK and touched then __AuraFixUtil.setStatus(T("Остановлено")) end
end,
    false,
    __AuraFix_q)
__AuraFixUtil.button(__AuraFix_r,
    "+10с",
    function() sound.TimePosition = math.min(sound.TimeLength,
    sound.TimePosition + 10) end,
    false,
    __AuraFix_q)
__AuraFixUtil.toggle(__AuraFix_pg,
    "Повтор трека",
    false,
    function(v) sound.Looped = v end,
    "loop")
__AuraFixUtil.toggle(__AuraFix_pg, "Плавный переход между треками", true, function(v) cfg.smartTransition = v end, "smartTransition")
__AuraFixUtil.toggle(__AuraFix_pg, "Запоминать последний трек", true, function(v)
    cfg.trackMemory = v
    if v and rememberedTrack then cfg.lastTrack = rememberedTrack else cfg.lastTrack = nil end
    __AuraFixUtil.saveCfg()
    if resumeTrackBtn then resumeTrackBtn.Visible = v and rememberedTrack ~= nil end
end, "trackMemory")

do
    local U, page, LW = __AuraFixUtil, __AuraFix_pg, nil
    local AUDIO = {mp3 = true, ogg = true, wav = true, flac = true, m4a = true}
    U.section(page, "МОЯ МУЗЫКА")
    local hint = U.card(page, 44)
    U.lbl(hint, "Положи песню и текст с тем же названием в Delta/Workspace или в папку AuraMusic.", 10, C.sub,
        {Position = UDim2.fromOffset(10, 3), Size = UDim2.new(1, -20, 1, -6), TextWrapped = true})
    local list = U.new("Frame", {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, 0, 0, 0)}, nil)
    U.new("UIListLayout", {Padding = UDim.new(0, 5)}, list)
    local function row(parent, path, name, lyrics)
        local f = U.card(parent, 40)
        U.new("TextLabel", {BackgroundTransparency = 1, Text = name, Font = Enum.Font.GothamBold, TextSize = 12,
            TextColor3 = C.text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
            Position = UDim2.fromOffset(10, 4), Size = UDim2.new(1, -60, 0, 17)}, f)
        U.lbl(f, lyrics and "Текст найден в файле" or "Без файла — ищем текст онлайн", 9, lyrics and C.good or C.sub,
            {Position = UDim2.fromOffset(10, 21), Size = UDim2.new(1, -60, 0, 13)})
        local b = U.new("TextButton", {Text = "▶", Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = WHITE,
            AutoButtonColor = false, BackgroundColor3 = accent, AnchorPoint = Vector2.new(1, .5),
            Position = UDim2.new(1, -7, .5, 0), Size = UDim2.fromOffset(34, 28)}, f)
        U.round(b, 7); U.press(b); U.acc(b, "BackgroundColor3")
        cn(b.Activated, function()
            local title, artist = name:gsub("%.[^%.]+$", ""), nil
            local a, t = title:match("^(.-)%s+%-%s+(.+)$")
            if a then artist, title = a, t end
            task.spawn(play, path, "file", title, artist)
        end)
    end
    local function scan(silent)
        LW = U.LW
        for _, child in ipairs(list:GetChildren()) do
            if child:IsA("GuiObject") then child:Destroy() end
        end
        if type(listfiles) ~= "function" or not LW then
            if not silent then U.toast("Этот исполнитель не поддерживает локальные аудиофайлы", C.bad) end
            return
        end
        if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder("AuraMusic") then
            pcall(makefolder, "AuraMusic")
        end
        local seen, count = {}, 0
        for _, dir in ipairs({"", "AuraMusic"}) do
            for _, file in ipairs(LW.listDir(dir)) do
                local path, name = U.wsPath(file), LW.baseName(file)
                local ext = name:match("%.(%w+)$")
                if ext and AUDIO[ext:lower()] and not seen[path] then
                    seen[path] = true
                    count += 1
                    row(list, path, name, LW.sidecar(path) ~= nil)
                end
            end
        end
        if count == 0 and not silent then U.toast("Аудиофайлы не найдены", C.warn) end
    end
    U.button(page, "Обновить список песен", function() scan(false) end, true)
    list.LayoutOrder = U.new("Frame", {Visible = false}, page).LayoutOrder
    list.Parent = page
    task.delay(2, function() if gui.Parent then scan(true) end end)
end

__AuraFixUtil.section(__AuraFix_pg,
    "СКОРОСТЬ И ТОНАЛЬНОСТЬ")
__AuraSL.spd = __AuraFixUtil.slider(__AuraFix_pg,
    "Скорость",
    .25,
    3,
    1,
    function(v) return string.format("%.2fx",
    v) end,
    function(v) S.speed = v; __AuraFixUtil.applyAudio() end,
    .05,
    "speed")
__AuraSL.tapeT = __AuraFixUtil.toggle(__AuraFix_pg,
    "Менять тон со скоростью",
    true,
    function(v) S.tape = v; __AuraFixUtil.applyAudio() end,
    "tape")
__AuraSL.semi = __AuraFixUtil.slider(__AuraFix_pg,
    "Тональность",
    -12,
    12,
    0,
    function(v) return string.format("%+.0f %s",
    v,
    T("пт")) end,
    function(v) S.semi = v; __AuraFixUtil.applyAudio() end,
    1,
    "semi")
__AuraFixUtil.section(__AuraFix_pg,
    "ГРОМКОСТЬ")
__AuraSL.vol = __AuraFixUtil.slider(__AuraFix_pg,
    "Усиление",
    -40,
    20,
    0,
    __AuraFixUtil.dbfmt,
    function(v) S.db = v; __AuraFixUtil.applyAudio() end,
    1,
    "db")
__AuraFix_volumeQuick = __AuraFixUtil.row(__AuraFix_pg,
    30)
__AuraFixUtil.button(__AuraFix_volumeQuick,
    "Тихо",
    function() __AuraSL.vol.Set(-12); __AuraFixUtil.toast("Тихо") end,
    false,
    __AuraFix_q)
__AuraFixUtil.button(__AuraFix_volumeQuick,
    "Обычный",
    function() __AuraSL.vol.Set(0); __AuraFixUtil.toast("Обычный") end,
    false,
    __AuraFix_q)
__AuraFixUtil.button(__AuraFix_volumeQuick,
    "Громко",
    function() __AuraSL.vol.Set(8); __AuraFixUtil.toast("Громко") end,
    false,
    __AuraFix_q)
__AuraFixUtil.button(__AuraFix_volumeQuick,
    "Максимум",
    function() __AuraSL.vol.Set(16); __AuraFixUtil.toast("Максимум",
    C.warn) end,
    false,
    __AuraFix_q)
__AuraFixUtil.section(__AuraFix_pg,
    "ВИЗУАЛИЗАТОР")
__AuraFixUtil.segment(__AuraFix_pg,
    "Стиль",
    {"Мягкий",
    "Пики",
    "Спектр"},
    function(i) visualizerStyle = i end,
    1,
    "visualizerStyle")
__AuraFixUtil.toggle(__AuraFix_pg,
    "Пульсация акцента",
    true,
    function(v) musicAccentPulse = v end,
    "musicAccentPulse")

__AuraFix_pe = __AuraFixUtil.page("Эффекты")
do
    local U = __AuraFixUtil
    local pe = __AuraFix_pe
    local M, FX = U.M, FX
    local limiter = FX.limit
    local controls, chips, current = {}, {}, nil
    local applying = false

    local function refresh()
        U.retrim()
        local boosted = (controls.fxBoost and (cfg.fxBoost or 0) > 0) or (cfg.bass or 0) > 0 or (cfg.treb or 0) > 0
        limiter.Threshold = -2
        limiter.Enabled = boosted and true or false
    end
    local function paint(name)
        current = name
        for key, button in pairs(chips) do
            TS:Create(button, TweenInfo.new(.2), {BackgroundColor3 = key == name and accent or C.card2}):Play()
        end
    end
    local function touched()
        if not applying and current then paint(nil) end
        refresh()
    end
    local function slider(key, text, min, max, def, fmt, apply, step)
        local fromCfg = cfg[key] ~= nil
        controls[key] = U.slider(pe, text, min, max, def, fmt, function(v) apply(v); touched() end, step, key)
        __AuraSL.fx[key] = controls[key]
        if not fromCfg then apply(def) end
    end
    local function toggle(key, text, apply)
        local fromCfg = cfg[key] ~= nil
        controls[key] = U.toggle(pe, text, false, function(v) apply(v); touched() end, key)
        __AuraSL.fx[key] = controls[key]
        if not fromCfg then apply(false) end
    end
    local function pct(v) return string.format("%d%%", v) end

    local PRESETS = {
        {"Обычный", {}},
        {"Бас буст", {fxBoost = 65, bass = 2, treb = 1}},
        {"Slowed + Reverb", {speed = .85, reverb = true, fxRevAmount = 55, bass = 2, treb = -2}},
        {"Nightcore", {speed = 1.2, treb = 2}},
        {"Lo-Fi", {speed = .95, fxMuffle = 45, bass = 3, reverb = true, fxRevAmount = 20}},
        {"Концерт", {reverb = true, fxRevAmount = 70, echo = true, fxEchoAmount = 18, bass = 1, treb = 1}},
    }
    local DEFAULT = {bass = 0, mid = 0, treb = 0, fxBoost = 0, fxMuffle = 0, reverb = false, fxRevAmount = 40,
        echo = false, fxEchoAmount = 30, speed = 1}

    local function applyPreset(name, values)
        applying = true
        M.token += 1
        M.speedMul, M.speedMod, M.mod = 1, 1, 1
        for key, default in pairs(DEFAULT) do
            local v = values[key]
            if v == nil then v = default end
            if key == "speed" then
                __AuraSL.tapeT.Set(true)
                __AuraSL.spd.Set(v)
            elseif controls[key] then
                controls[key].Set(v)
            end
        end
        applying = false
        refresh()
        paint(name)
    end

    U.section(pe, "ПРЕСЕТЫ")
    local row
    for i, item in ipairs(PRESETS) do
        if (i - 1) % 2 == 0 then row = U.row(pe, 34) end
        local button = U.button(row, item[1], function()
            applyPreset(item[1], item[2])
            U.toast(T("Пресет: ") .. T(item[1]))
        end, false, UDim2.new(.5, -3, 1, 0))
        button.TextSize = 12
        chips[item[1]] = button
    end

    U.section(pe, "ЗВУК")
    slider("fxBoost", "Бас буст", 0, 100, 0, pct, function(v) FX.eq2.LowGain = v * .1 end, 5)
    slider("bass", "Низкие", -20, 10, 0, U.dbfmt, function(v) eq.LowGain = v end, 1)
    slider("mid", "Средние", -20, 10, 0, U.dbfmt, function(v) eq.MidGain = v end, 1)
    slider("treb", "Высокие", -20, 10, 0, U.dbfmt, function(v) eq.HighGain = v end, 1)
    slider("fxMuffle", "Приглушить (за стеной)", 0, 100, 0, pct, function(v)
        FX.eqS.HighGain = -v * .4
        FX.eqS.MidGain = -v * .12
    end, 5)

    U.section(pe, "РЕВЕРБ И ЭХО")
    toggle("reverb", "Реверберация", function(v) reverb.Enabled = v end)
    slider("fxRevAmount", "Сила реверберации", 0, 100, 40, pct, function(v)
        reverb.DecayTime = 1 + v * .05
        reverb.WetLevel = -24 + v * .2
        reverb.DryLevel = -v * .025
        reverb.Density, reverb.Diffusion = 1, .9
    end, 5)
    toggle("echo", "Эхо", function(v) echo.Enabled = v end)
    slider("fxEchoAmount", "Сила эха", 0, 100, 30, pct, function(v)
        echo.Delay = .3
        echo.Feedback = .1 + v * .005
        echo.WetLevel = -24 + v * .18
        echo.DryLevel = 0
    end, 5)
    U.button(pe, "Сбросить всё", function()
        applyPreset("Обычный", {})
        U.toast("Всё сброшено", C.good)
    end)
    refresh()
end

__AuraFix_envBloom = Instance.new("BloomEffect")
__AuraFix_envBloom.Name = "AuraEnvBloom"
__AuraFix_envBloom.Enabled = false
__AuraFix_envBloom.Intensity = 0
__AuraFix_envBloom.Size = 24
__AuraFix_envBloom.Threshold = 1
__AuraFix_envBloom.Parent = Lighting

__AuraFix_envColor = Instance.new("ColorCorrectionEffect")
__AuraFix_envColor.Name = "AuraEnvColor"
__AuraFix_envColor.Enabled = false
__AuraFix_envColor.Brightness = 0
__AuraFix_envColor.Contrast = 0
__AuraFix_envColor.Saturation = 0
__AuraFix_envColor.TintColor = WHITE
__AuraFix_envColor.Parent = Lighting

__AuraFix_envRays = Instance.new("SunRaysEffect")
__AuraFix_envRays.Name = "AuraEnvRays"
__AuraFix_envRays.Enabled = false
__AuraFix_envRays.Intensity = 0
__AuraFix_envRays.Spread = .75
__AuraFix_envRays.Parent = Lighting

__AuraFix_envDOF = Instance.new("DepthOfFieldEffect")
__AuraFix_envDOF.Name = "AuraEnvDOF"
__AuraFix_envDOF.Enabled = false
__AuraFix_envDOF.FarIntensity = 0
__AuraFix_envDOF.NearIntensity = 0
__AuraFix_envDOF.FocusDistance = 50
__AuraFix_envDOF.InFocusRadius = 50
__AuraFix_envDOF.Parent = Lighting

__AuraE.envLightingBase = {
    Brightness = Lighting.Brightness,
        ClockTime = Lighting.ClockTime,
        Ambient = Lighting.Ambient,
        OutdoorAmbient = Lighting.OutdoorAmbient,
        ExposureCompensation = Lighting.ExposureCompensation,
        GlobalShadows = Lighting.GlobalShadows,
        FogColor = Lighting.FogColor,
        FogStart = Lighting.FogStart,
        FogEnd = Lighting.FogEnd,
}
__AuraE.envAtmo = Lighting:FindFirstChildOfClass("Atmosphere")
__AuraE.envCreatedAtmo = __AuraE.envAtmo == nil
if not __AuraE.envAtmo then
    __AuraE.envAtmo = Instance.new("Atmosphere")
    __AuraE.envAtmo.Name = "AuraEnvAtmosphere"
    __AuraE.envAtmo.Density = 0
    __AuraE.envAtmo.Offset = .25
    __AuraE.envAtmo.Haze = 0
    __AuraE.envAtmo.Glare = 0
    __AuraE.envAtmo.Color = WHITE
    __AuraE.envAtmo.Decay = WHITE
    __AuraE.envAtmo.Parent = Lighting
end
__AuraE.envAtmoBase = {
    Density = __AuraE.envAtmo.Density,
        Offset = __AuraE.envAtmo.Offset,
        Haze = __AuraE.envAtmo.Haze,
        Glare = __AuraE.envAtmo.Glare,
        Color = __AuraE.envAtmo.Color,
        Decay = __AuraE.envAtmo.Decay,
}
__AuraE.envTerrain = workspace:FindFirstChildOfClass("Terrain") or workspace.Terrain
__AuraE.envOriginalSkies = {}
for _, object in ipairs(Lighting:GetChildren()) do
    if object:IsA("Sky") and object.Name ~= "AuraEnvSky" then __AuraE.envOriginalSkies[#__AuraE.envOriginalSkies + 1] = object end
end
__AuraE.envSky = Instance.new("Sky")
__AuraE.envSky.Name = "AuraEnvSky"
__AuraE.envSky.CelestialBodiesShown = true
__AuraE.envSky.StarCount = 3000
__AuraE.envSky.SunAngularSize = 12
__AuraE.envSky.MoonAngularSize = 11
__AuraE.envSkyIsActive = false
__AuraE.envClouds = __AuraE.envTerrain:FindFirstChildOfClass("Clouds")
__AuraE.envCreatedClouds = __AuraE.envClouds == nil
if not __AuraE.envClouds then
    __AuraE.envClouds = Instance.new("Clouds")
    __AuraE.envClouds.Name = "AuraEnvClouds"
    __AuraE.envClouds.Cover = 0
    __AuraE.envClouds.Density = 0
    __AuraE.envClouds.Color = WHITE
end
__AuraE.envCloudBase = {Cover = __AuraE.envClouds.Cover,
    Density = __AuraE.envClouds.Density,
    Color = __AuraE.envClouds.Color}
__AuraE.envCleanup = function()
    if __AuraE.envOverlayGui then pcall(function() __AuraE.envOverlayGui:Destroy() end) end
    __AuraE.envOverlayGui, __AuraE.envOverlayData = nil, nil
    pcall(function()
        Lighting.Brightness = __AuraE.envLightingBase.Brightness
        Lighting.ClockTime = __AuraE.envLightingBase.ClockTime
        Lighting.Ambient = __AuraE.envLightingBase.Ambient
        Lighting.OutdoorAmbient = __AuraE.envLightingBase.OutdoorAmbient
        Lighting.ExposureCompensation = __AuraE.envLightingBase.ExposureCompensation
        Lighting.FogColor = __AuraE.envLightingBase.FogColor
        Lighting.FogStart = __AuraE.envLightingBase.FogStart
        Lighting.FogEnd = __AuraE.envLightingBase.FogEnd
        Lighting.GlobalShadows = __AuraE.envLightingBase.GlobalShadows
    end)
    if __AuraE.envSky and __AuraE.envSky.Parent then pcall(function() __AuraE.envSky:Destroy() end) end
    for _, sky in ipairs(__AuraE.envOriginalSkies) do
        if sky and sky.Parent ~= Lighting then pcall(function() sky.Parent = Lighting end) end
    end
    if __AuraE.envClouds then
        if __AuraE.envCreatedClouds then
            pcall(function() __AuraE.envClouds:Destroy() end)
        elseif __AuraE.envClouds.Parent then
            pcall(function() for property,
                value in pairs(__AuraE.envCloudBase) do __AuraE.envClouds[property] = value end end)
        end
    end
    if __AuraE.envCreatedAtmo then
        if __AuraE.envAtmo and __AuraE.envAtmo.Parent then pcall(function() __AuraE.envAtmo:Destroy() end) end
    elseif __AuraE.envAtmo and __AuraE.envAtmo.Parent then
        pcall(function() for property,
            value in pairs(__AuraE.envAtmoBase) do __AuraE.envAtmo[property] = value end end)
    end
end

__AuraE.envPreset = math.floor(tonumber(cfg.envPreset) or 0)
if __AuraE.envPreset < 0 or __AuraE.envPreset > 7 then __AuraE.envPreset = 0 end
__AuraE.envOn = cfg.envBloom == true
__AuraE.envStrength = math.clamp(tonumber(cfg.envBloomStrength) or 60,
    0,
    100)
__AuraE.envBaseBloom, __AuraE.envPhase, __AuraE.envTick, __AuraE.envApplyToken = .32, 0, 0, 0
__AuraE.envButtons = {}

__AuraE.envSkySets = {
    [1] = {Bk = "rbxassetid://271042516",
        Dn = "rbxassetid://271077243",
        Ft = "rbxassetid://271042556",
        Lf = "rbxassetid://271042310",
        Rt = "rbxassetid://271042467",
        Up = "rbxassetid://271077958"},
        [2] = {Bk = "rbxassetid://166509999",
        Dn = "rbxassetid://166509999",
        Ft = "rbxassetid://166509999",
        Lf = "rbxassetid://166509999",
        Rt = "rbxassetid://166509999",
        Up = "rbxassetid://166509999"},
        [3] = {Bk = "rbxassetid://159454299",
        Dn = "rbxassetid://159454299",
        Ft = "rbxassetid://159454299",
        Lf = "rbxassetid://159454299",
        Rt = "rbxassetid://159454299",
        Up = "rbxassetid://159454299"},
}
__AuraE.envPresets = {
    [0] = {name = "Исходный вид",
        clockTime = __AuraE.envLightingBase.ClockTime,
        lightBrightness = __AuraE.envLightingBase.Brightness,
        ambient = __AuraE.envLightingBase.Ambient,
        outdoorAmbient = __AuraE.envLightingBase.OutdoorAmbient,
        exposure = __AuraE.envLightingBase.ExposureCompensation,
        fogColor = __AuraE.envLightingBase.FogColor,
        fogStart = __AuraE.envLightingBase.FogStart,
        fogEnd = __AuraE.envLightingBase.FogEnd,
        bloom = 0,
        size = 24,
        threshold = 1,
        brightness = 0,
        contrast = 0,
        saturation = 0,
        tint = WHITE,
        rays = 0,
        spread = .75,
        atmo = {Density = __AuraE.envAtmoBase.Density,
        Offset = __AuraE.envAtmoBase.Offset,
        Haze = __AuraE.envAtmoBase.Haze,
        Glare = __AuraE.envAtmoBase.Glare,
        Color = __AuraE.envAtmoBase.Color,
        Decay = __AuraE.envAtmoBase.Decay},
        dofFar = 0,
        dofNear = 0,
        focus = 50,
        radius = 50},
        [1] = {name = "Кинематограф",
        clockTime = 17.4,
        lightBrightness = 2.4,
        ambient = Color3.fromRGB(105,
        91,
        115),
        outdoorAmbient = Color3.fromRGB(151,
        124,
        135),
        exposure = .12,
        fogColor = Color3.fromRGB(198,
        145,
        128),
        fogStart = 0,
        fogEnd = 900,
        sky = 2,
        skyRotation = 0,
        cloudCover = .18,
        cloudDensity = .32,
        cloudColor = Color3.fromRGB(231,
        216,
        255),
        bloom = .48,
        size = 36,
        threshold = .82,
        brightness = .025,
        contrast = .16,
        saturation = .18,
        tint = Color3.fromRGB(255,
        225,
        197),
        rays = .055,
        spread = .82,
        atmo = {Density = .18,
        Offset = .22,
        Haze = .72,
        Glare = .12,
        Color = Color3.fromRGB(255,
        226,
        199),
        Decay = Color3.fromRGB(115,
        104,
        125)},
        dofFar = .025,
        dofNear = 0,
        focus = 65,
        radius = 90},
        [2] = {name = "Неоновые сумерки",
        clockTime = 19.6,
        lightBrightness = 1.8,
        ambient = Color3.fromRGB(76,
        65,
        132),
        outdoorAmbient = Color3.fromRGB(91,
        81,
        155),
        exposure = .05,
        fogColor = Color3.fromRGB(80,
        72,
        155),
        fogStart = 0,
        fogEnd = 700,
        sky = 3,
        skyRotation = 35,
        cloudCover = .28,
        cloudDensity = .48,
        cloudColor = Color3.fromRGB(170,
        157,
        255),
        bloom = .62,
        size = 42,
        threshold = .72,
        brightness = .015,
        contrast = .24,
        saturation = .32,
        tint = Color3.fromRGB(222,
        194,
        255),
        rays = .02,
        spread = .9,
        atmo = {Density = .14,
        Offset = .15,
        Haze = .9,
        Glare = .1,
        Color = Color3.fromRGB(185,
        169,
        255),
        Decay = Color3.fromRGB(65,
        86,
        157)},
        dofFar = .015,
        dofNear = 0,
        focus = 70,
        radius = 100},
        [3] = {name = "Лавандовый сон",
        clockTime = 16.8,
        lightBrightness = 2.3,
        ambient = Color3.fromRGB(130,
        100,
        160),
        outdoorAmbient = Color3.fromRGB(170,
        140,
        195),
        exposure = .1,
        fogColor = Color3.fromRGB(192,
        160,
        220),
        fogStart = 0,
        fogEnd = 1000,
        sky = 3,
        skyRotation = 105,
        cloudCover = .22,
        cloudDensity = .40,
        cloudColor = Color3.fromRGB(205,
        190,
        255),
        bloom = .52,
        size = 38,
        threshold = .78,
        brightness = .035,
        contrast = .13,
        saturation = .28,
        tint = Color3.fromRGB(231,
        214,
        255),
        rays = .025,
        spread = .78,
        atmo = {Density = .12,
        Offset = .27,
        Haze = .55,
        Glare = .08,
        Color = Color3.fromRGB(227,
        207,
        255),
        Decay = Color3.fromRGB(139,
        128,
        184)},
        dofFar = .04,
        dofNear = .01,
        focus = 60,
        radius = 120},
        [4] = {name = "Изумрудный туман",
        clockTime = 7.1,
        lightBrightness = 1.7,
        ambient = Color3.fromRGB(55,
        112,
        95),
        outdoorAmbient = Color3.fromRGB(77,
        150,
        120),
        exposure = -.08,
        fogColor = Color3.fromRGB(78,
        160,
        124),
        fogStart = 0,
        fogEnd = 500,
        sky = 3,
        skyRotation = 185,
        cloudCover = .34,
        cloudDensity = .54,
        cloudColor = Color3.fromRGB(145,
        255,
        210),
        bloom = .43,
        size = 34,
        threshold = .86,
        brightness = -.015,
        contrast = .2,
        saturation = .24,
        tint = Color3.fromRGB(190,
        255,
        225),
        rays = .018,
        spread = .76,
        atmo = {Density = .24,
        Offset = .18,
        Haze = 1.55,
        Glare = .03,
        Color = Color3.fromRGB(167,
        244,
        208),
        Decay = Color3.fromRGB(61,
        112,
        99)},
        dofFar = .015,
        dofNear = 0,
        focus = 55,
        radius = 100},
        [5] = {name = "Кристальный лёд",
        clockTime = 10.5,
        lightBrightness = 2.8,
        ambient = Color3.fromRGB(115,
        160,
        195),
        outdoorAmbient = Color3.fromRGB(160,
        205,
        235),
        exposure = .18,
        fogColor = Color3.fromRGB(170,
        215,
        255),
        fogStart = 0,
        fogEnd = 1200,
        sky = 1,
        skyRotation = 235,
        cloudCover = .16,
        cloudDensity = .30,
        cloudColor = Color3.fromRGB(185,
        231,
        255),
        bloom = .46,
        size = 36,
        threshold = .8,
        brightness = .025,
        contrast = .17,
        saturation = .18,
        tint = Color3.fromRGB(196,
        235,
        255),
        rays = .065,
        spread = .88,
        atmo = {Density = .10,
        Offset = .30,
        Haze = .42,
        Glare = .14,
        Color = Color3.fromRGB(197,
        232,
        255),
        Decay = Color3.fromRGB(111,
        153,
        202)},
        dofFar = .02,
        dofNear = 0,
        focus = 75,
        radius = 110},

    [6] = {name = "Аврора",
        clockTime = 20.2,
        lightBrightness = 2.1,
        ambient = Color3.fromRGB(65,
        125,
        130),
        outdoorAmbient = Color3.fromRGB(95,
        175,
        155),
        exposure = .08,
        fogColor = Color3.fromRGB(95,
        190,
        175),
        fogStart = 0,
        fogEnd = 850,
        sky = 3,
        skyRotation = 0,
        cloudCover = .26,
        cloudDensity = .47,
        cloudColor = Color3.fromRGB(145,
        255,
        226),
        bloom = .58,
        size = 40,
        threshold = .76,
        brightness = .02,
        contrast = .19,
        saturation = .32,
        tint = Color3.fromRGB(175,
        255,
        228),
        rays = .028,
        spread = .86,
        atmo = {Density = .13,
        Offset = .25,
        Haze = .82,
        Glare = .09,
        Color = Color3.fromRGB(169,
        255,
        229),
        Decay = Color3.fromRGB(93,
        106,
        190)},
        dofFar = .015,
        dofNear = 0,
        focus = 70,
        radius = 100},

    [7] = {name = "Сакура",
        clockTime = 8.2, lightBrightness = 2.7,
        ambient = Color3.fromRGB(145, 100, 125), outdoorAmbient = Color3.fromRGB(220, 158, 182),
        exposure = .12, fogColor = Color3.fromRGB(241, 183, 205), fogStart = 0, fogEnd = 1350,
        sky = 2, skyRotation = 75, cloudCover = .18, cloudDensity = .28, cloudColor = Color3.fromRGB(255, 210, 229),
        bloom = .72, size = 48, threshold = .72, brightness = .035, contrast = .12, saturation = .34,
        tint = Color3.fromRGB(255, 218, 234), rays = .075, spread = .9,
        atmo = {Density = .10, Offset = .28, Haze = .52, Glare = .16, Color = Color3.fromRGB(255, 205, 224), Decay = Color3.fromRGB(166, 120, 165)},
        dofFar = .025, dofNear = .005, focus = 75, radius = 130},

}

__AuraE.envOverlayGui = nil
__AuraE.envOverlayData = nil
local function __AuraFix_clearEnvOverlay()
    if __AuraE.envOverlayGui then pcall(function() __AuraE.envOverlayGui:Destroy() end) end
    __AuraE.envOverlayGui, __AuraE.envOverlayData = nil, nil
end
local function __AuraFix_makeEnvOverlay(index)
    __AuraFix_clearEnvOverlay()
    if not pgui or not pgui.Parent then return end
    local gui = Instance.new("ScreenGui")
    gui.Name = "AuraEnvironmentOverlay"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 7
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.Parent = pgui
    local data = {mode = index, t = 0, pulse = 0, items = {}}
    __AuraE.envOverlayGui, __AuraE.envOverlayData = gui, data
    local function frame(props)
        local f = Instance.new("Frame")
        for k, v in pairs(props) do f[k] = v end
        f.Parent = gui
        return f
    end
    local function fade(f, rotation, keypoints)
        local g = Instance.new("UIGradient")
        g.Rotation = rotation
        g.Transparency = NumberSequence.new(keypoints)
        g.Parent = f
    end
    if index == 6 then
        local hues = {Color3.fromRGB(60, 255, 194), Color3.fromRGB(100, 185, 255), Color3.fromRGB(175, 120, 255), Color3.fromRGB(75, 255, 220)}
        for i = 1, 7 do
            local ribbon = frame({AnchorPoint = Vector2.new(.5, 0), Position = UDim2.fromScale((i - .5) / 7, -.03),
                Size = UDim2.new(.34, 0, .72, 0), BackgroundColor3 = hues[(i - 1) % #hues + 1],
                BackgroundTransparency = .935, BorderSizePixel = 0, Rotation = (i - 3) * 4, ZIndex = 1})
            fade(ribbon, 90, {NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(.2, .7), NumberSequenceKeypoint.new(.6, .88), NumberSequenceKeypoint.new(1, 1)})
            data.items[#data.items + 1] = {kind = "ribbon", f = ribbon, base = (i - .5) / 7, phase = i * 1.7, speed = .12 + i * .025}
        end
        for i = 1, 40 do
            local star = frame({AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(math.random(), math.random() * .7),
                Size = UDim2.fromOffset(math.random(1, 3), math.random(1, 3)), BackgroundColor3 = Color3.fromRGB(224, 255, 246),
                BackgroundTransparency = .45, BorderSizePixel = 0, ZIndex = 2})
            data.items[#data.items + 1] = {kind = "star", f = star, phase = math.random() * 6.28, speed = .6 + math.random() * 1.5}
        end
    elseif index == 7 then
        local skyWash = frame({Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(255, 226, 239), BackgroundTransparency = .975, BorderSizePixel = 0, ZIndex = 1})
        fade(skyWash, 90, {NumberSequenceKeypoint.new(0, .16), NumberSequenceKeypoint.new(.55, .55), NumberSequenceKeypoint.new(1, .08)})
        local glow = frame({AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .42), Size = UDim2.fromScale(.86, .54), BackgroundColor3 = Color3.fromRGB(255, 177, 214), BackgroundTransparency = .955, BorderSizePixel = 0, ZIndex = 1})
        fade(glow, 90, {NumberSequenceKeypoint.new(0, .08), NumberSequenceKeypoint.new(1, 1)})
        data.glow = glow
        local moonHalo = frame({AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.77, .2), Size = UDim2.fromOffset(132, 132), BackgroundColor3 = Color3.fromRGB(255, 220, 235), BackgroundTransparency = .96, BorderSizePixel = 0, ZIndex = 1})
        local haloCorner = Instance.new("UICorner"); haloCorner.CornerRadius = UDim.new(1, 0); haloCorner.Parent = moonHalo
        fade(moonHalo, 90, {NumberSequenceKeypoint.new(0, .1), NumberSequenceKeypoint.new(1, 1)})
        data.moon = moonHalo
        for i = 1, 4 do
            local branch = frame({AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(i % 2 == 0 and .03 or .97, .12 + i * .14),
                Size = UDim2.fromScale(.34, .008), BackgroundColor3 = Color3.fromRGB(89, 58, 75), BackgroundTransparency = .72, BorderSizePixel = 0, Rotation = (i % 2 == 0 and 22 or -22), ZIndex = 2})
            data.items[#data.items + 1] = {kind = "branch", f = branch, phase = i * 1.1}
        end
        for i = 1, 42 do
            local w = math.random(5, 10)
            local petal = frame({AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(math.random(), math.random()),
                Size = UDim2.fromOffset(w, math.random(9, 17)), BackgroundColor3 = ({Color3.fromRGB(255, 235, 245), Color3.fromRGB(255, 178, 211), Color3.fromRGB(243, 147, 190), Color3.fromRGB(255, 211, 228)})[math.random(1, 4)],
                BackgroundTransparency = .13 + math.random() * .22, BorderSizePixel = 0, Rotation = math.random(0, 180), ZIndex = math.random(2, 3)})
            local corner = Instance.new("UICorner"); corner.CornerRadius = UDim.new(1, 0); corner.Parent = petal
            data.items[#data.items + 1] = {kind = "petal", f = petal, x = math.random(), y = math.random(), speed = .025 + math.random() * .085,
                drift = .01 + math.random() * .026, phase = math.random() * 6.28, spin = math.random(-55, 55), rot = math.random(0, 180)}
        end
        for i = 1, 22 do
            local pollen = frame({AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(math.random(), math.random()), Size = UDim2.fromOffset(math.random(1, 3), math.random(1, 3)),
                BackgroundColor3 = i % 2 == 0 and Color3.fromRGB(255, 247, 225) or Color3.fromRGB(255, 213, 232), BackgroundTransparency = .42, BorderSizePixel = 0, ZIndex = 2})
            data.items[#data.items + 1] = {kind = "pollen", f = pollen, x = math.random(), y = math.random(), phase = math.random() * 6.28, speed = .01 + math.random() * .035}
        end

    end
end
function __AuraE.setEnvironmentOverlay(index, active)
    if not active or index < 6 or index > 7 then
        __AuraFix_clearEnvOverlay()
        return
    end
    if __AuraE.envOverlayData and __AuraE.envOverlayData.mode == index then return end
    __AuraFix_makeEnvOverlay(index)
end
function __AuraE.updateEnvironmentOverlay(dt)
    local d = __AuraE.envOverlayData
    if not d or not __AuraE.envOverlayGui or not __AuraE.envOverlayGui.Parent then return end
    dt = math.min(tonumber(dt) or 0, .08)
    d.t += dt
    if d.mode == 6 then
        for _, it in ipairs(d.items) do
            if it.kind == "ribbon" then
                local sway = math.sin(d.t * it.speed + it.phase)
                it.f.Position = UDim2.fromScale(it.base + sway * .045, -.03)
                it.f.Rotation = sway * 8
                it.f.BackgroundTransparency = .93 + (1 - math.abs(sway)) * .025
            elseif it.kind == "star" then
                it.f.BackgroundTransparency = .38 + .5 * (math.sin(d.t * it.speed + it.phase) + 1) * .5
            end
        end
    elseif d.mode == 7 then
        for _, it in ipairs(d.items) do
            if it.kind == "petal" then
                it.y += it.speed * dt
                it.x += math.sin(d.t * 1.1 + it.phase) * it.drift * dt
                if it.y > 1.08 then it.y, it.x = -.06, math.random() end
                if it.x < -.05 then it.x = 1.05 elseif it.x > 1.05 then it.x = -.05 end
                it.f.Position = UDim2.fromScale(it.x, it.y)
                it.f.Rotation = (it.rot + d.t * it.spin) % 360
            elseif it.kind == "pollen" then
                it.y -= it.speed * dt
                it.x += math.sin(d.t * .65 + it.phase) * .012 * dt
                if it.y < -.04 then it.y, it.x = 1.04, math.random() end
                it.f.Position = UDim2.fromScale(it.x, it.y)
                it.f.BackgroundTransparency = .38 + (math.sin(d.t * 1.1 + it.phase) + 1) * .22
            elseif it.kind == "branch" then
                it.f.Rotation += math.sin(d.t * .18 + it.phase) * dt * .12
            end
        end
        if d.glow then d.glow.BackgroundTransparency = .955 + math.sin(d.t * .22) * .012 end
        if d.moon then d.moon.BackgroundTransparency = .958 + math.sin(d.t * .16) * .012 end

    end
end

function __AuraFixUtil.applyEnvironmentPreset(index)
    index = math.floor(tonumber(index) or 0)
    if index < 0 or index > 7 then index = 0 end
    __AuraE.envPreset = index
    cfg.envPreset = index
    __AuraE.envApplyToken += 1
    local token = __AuraE.envApplyToken
    local p = __AuraE.envPresets[index] or __AuraE.envPresets[0]
    local active = __AuraE.envOn and index ~= 0 and __AuraE.envStrength > 0
    if __AuraE.setEnvironmentOverlay then __AuraE.setEnvironmentOverlay(index, active) end
    __AuraE.envBaseBloom = p.bloom

    __AuraFix_envBloom.Enabled = active or __AuraFix_envBloom.Enabled
    __AuraFix_envColor.Enabled = active or __AuraFix_envColor.Enabled
    __AuraFix_envRays.Enabled = active or __AuraFix_envRays.Enabled
    __AuraFix_envDOF.Enabled = active or __AuraFix_envDOF.Enabled

    if active then
        pcall(function()
            Lighting.Brightness = p.lightBrightness or __AuraE.envLightingBase.Brightness
            Lighting.ClockTime = p.clockTime or __AuraE.envLightingBase.ClockTime
            Lighting.Ambient = p.ambient or __AuraE.envLightingBase.Ambient
            Lighting.OutdoorAmbient = p.outdoorAmbient or __AuraE.envLightingBase.OutdoorAmbient
            Lighting.ExposureCompensation = p.exposure or __AuraE.envLightingBase.ExposureCompensation
            Lighting.FogColor = p.fogColor or __AuraE.envLightingBase.FogColor
            Lighting.FogStart = p.fogStart or __AuraE.envLightingBase.FogStart
            Lighting.FogEnd = p.fogEnd or __AuraE.envLightingBase.FogEnd
            Lighting.GlobalShadows = true
        end)
        for _, originalSky in ipairs(__AuraE.envOriginalSkies) do
            if originalSky and originalSky.Parent == Lighting then originalSky.Parent = nil end
        end
        local skySet = __AuraE.envSkySets[p.sky or 1] or __AuraE.envSkySets[1]
        for property, value in pairs(skySet) do __AuraE.envSky[property] = value end
        __AuraE.envSky.SkyboxOrientation = Vector3.new(0,
            p.skyRotation or 0,
            0)
        __AuraE.envSky.Parent = Lighting
        __AuraE.envSkyIsActive = true
        if __AuraE.envClouds.Parent ~= __AuraE.envTerrain then __AuraE.envClouds.Parent = __AuraE.envTerrain end
        __AuraE.envClouds.Cover = math.clamp(p.cloudCover or .2,
            0,
            1)
        __AuraE.envClouds.Density = math.clamp(p.cloudDensity or .35,
            0,
            1)
        __AuraE.envClouds.Color = p.cloudColor or WHITE
    else
        pcall(function()
            Lighting.Brightness = __AuraE.envLightingBase.Brightness
            Lighting.ClockTime = __AuraE.envLightingBase.ClockTime
            Lighting.Ambient = __AuraE.envLightingBase.Ambient
            Lighting.OutdoorAmbient = __AuraE.envLightingBase.OutdoorAmbient
            Lighting.ExposureCompensation = __AuraE.envLightingBase.ExposureCompensation
            Lighting.FogColor = __AuraE.envLightingBase.FogColor
            Lighting.FogStart = __AuraE.envLightingBase.FogStart
            Lighting.FogEnd = __AuraE.envLightingBase.FogEnd
            Lighting.GlobalShadows = __AuraE.envLightingBase.GlobalShadows
        end)
        if __AuraE.envSky.Parent then __AuraE.envSky.Parent = nil end
        __AuraE.envSkyIsActive = false
        for _, originalSky in ipairs(__AuraE.envOriginalSkies) do
            if originalSky and originalSky.Parent ~= Lighting then pcall(function() originalSky.Parent = Lighting end) end
        end
        if __AuraE.envCreatedClouds then
            if __AuraE.envClouds.Parent then __AuraE.envClouds.Parent = nil end
        elseif __AuraE.envClouds.Parent == __AuraE.envTerrain then
            __AuraE.envClouds.Cover, __AuraE.envClouds.Density, __AuraE.envClouds.Color = __AuraE.envCloudBase.Cover, __AuraE.envCloudBase.Density, __AuraE.envCloudBase.Color
        end
    end

    local strength = math.clamp(__AuraE.envStrength / 60,
        0,
        1.65)
    local bloomGoal = active and math.clamp(p.bloom * strength,
        0,
        1) or 0
    local colorGoal = active and p or __AuraE.envPresets[0]
    local atmoGoal = active and p.atmo or __AuraE.envPresets[0].atmo
    tw(__AuraFix_envBloom,
        {Intensity = bloomGoal,
        Size = active and p.size or 24,
        Threshold = active and p.threshold or 1},
        .72,
        EASE.Sine)
    local colorTween = tw(__AuraFix_envColor,
        {Brightness = colorGoal.brightness,
        Contrast = colorGoal.contrast,
        Saturation = colorGoal.saturation,
        TintColor = colorGoal.tint},
        .78,
        EASE.Sine)
    tw(__AuraFix_envRays,
        {Intensity = active and p.rays * strength or 0,
        Spread = active and p.spread or .75},
        .72,
        EASE.Sine)
    tw(__AuraFix_envDOF,
        {FarIntensity = active and p.dofFar or 0,
        NearIntensity = active and p.dofNear or 0,
        FocusDistance = active and p.focus or 50,
        InFocusRadius = active and p.radius or 50},
        .78,
        EASE.Sine)
    tw(__AuraE.envAtmo,
        {Density = atmoGoal.Density,
        Offset = atmoGoal.Offset,
        Haze = atmoGoal.Haze,
        Glare = atmoGoal.Glare,
        Color = atmoGoal.Color,
        Decay = atmoGoal.Decay},
        .85,
        EASE.Sine)
    colorTween.Completed:Connect(function()
        if __AuraE.envApplyToken ~= token then return end
        if not active then
            __AuraFix_envBloom.Enabled = false
            __AuraFix_envColor.Enabled = false
            __AuraFix_envRays.Enabled = false
            __AuraFix_envDOF.Enabled = false
        end
    end)
    for i, b in ipairs(__AuraE.envButtons) do
        if b and b.Parent then tw(b,
            {BackgroundColor3 = i - 1 == index and accent or C.card2},
            .32,
            EASE.Quint) end
    end
end

function __AuraFixUtil.selectEnvironmentPreset(index)
    __AuraE.envOn = true
    cfg.envBloom = true
    if ctl.envBloom then ctl.envBloom.Set(true,
        true) end
    __AuraFixUtil.applyEnvironmentPreset(index)
    __AuraFixUtil.toast(T("Активен эффект: ") .. T((__AuraE.envPresets[index] or __AuraE.envPresets[0]).name),
        C.good)
end

__AuraFix_pv = __AuraFixUtil.page("Визуал")
do
    local U, page = __AuraFixUtil, __AuraFix_pv
    local LW = U.LW
    local function changed() LW.changed() end

    U.section(page, "3D ЛИРИКА В МИРЕ")
    U.toggle(page, "Лирика в мире", true, changed, "lw3dOn")
    U.segment(page, "Стиль", {"Мод", "Неон", "Сакура", "Кино"}, changed, 1, "lwStyle")
    U.segment(page, "Цвет", {"Авто", "Акцент", "Белый", "Радуга"}, changed, 1, "lwColor")
    U.slider(page, "Размер букв", 1, 3.5, 1.6, function(v) return string.format("%.1f", v) end, changed, .1, "lwSize")
    U.slider(page, "Расстояние", 12, 60, 26, function(v) return string.format("%d", v) end, changed, 1, "lwDist")
    U.button(page, "Показать пример", function()
        if cfg.lw3dOn == false then U.toast("Сначала включи «Лирика в мире»", C.warn) return end
        LW.preview()
    end, true)

    local statusCard = U.card(page, 40)
    LW.bindStatus(U.new("TextLabel", {BackgroundTransparency = 1, Text = "", Font = Enum.Font.GothamMedium, TextSize = 11,
        TextColor3 = C.sub, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left,
        Position = UDim2.fromOffset(10, 3), Size = UDim2.new(1, -20, 1, -6)}, statusCard))
    local searchCard = U.card(page, 36)
    local box = U.new("TextBox", {Text = "", ClearTextOnFocus = false, Font = Enum.Font.GothamMedium, TextSize = 11,
        TextColor3 = C.text, PlaceholderColor3 = C.sub, TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1,
        Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -20, 1, 0)}, searchCard)
    local function placeholder() box.PlaceholderText = T("Песня или исполнитель — название") end
    trReg[#trReg + 1] = placeholder
    placeholder()
    cn(box.FocusLost, function(enter) if enter then LW.search(box.Text) end end)
    U.button(page, "Найти текст", function() LW.search(box.Text) end, true)
end
__AuraFixUtil.section(__AuraFix_pv,
    "ОТОБРАЖЕНИЕ")
__AuraFixUtil.toggle(__AuraFix_pv,
    "Подсветка игроков",
    true,
    function(v) V.hl = v; __AuraFixUtil.refresh() end,
    "hl")
__AuraFixUtil.toggle(__AuraFix_pv,
    "Рамка игрока",
    true,
    function(v) V.box = v; __AuraFixUtil.refresh() end,
    "box")
__AuraFixUtil.toggle(__AuraFix_pv,
    "Полоса здоровья",
    true,
    function(v) V.health = v; __AuraFixUtil.refresh() end,
    "health")
__AuraFixUtil.toggle(__AuraFix_pv,
    "Трассеры",
    false,
    function(v) V.tracers = v; __AuraFixUtil.refresh() end,
    "tracers")
__AuraFixUtil.toggle(__AuraFix_pv,
    "Скелет",
    false,
    function(v) V.skel = v; __AuraFixUtil.refresh() end,
    "skel")
__AuraFixUtil.toggle(__AuraFix_pv,
    "Имена",
    true,
    function(v) V.names = v; __AuraFixUtil.refresh() end,
    "names")
__AuraFixUtil.toggle(__AuraFix_pv,
    "Дистанция",
    false,
    function(v) V.dist = v; __AuraFixUtil.refresh() end,
    "dist")
__AuraFixUtil.toggle(__AuraFix_pv,
    "Здоровье в имени",
    false,
    function(v) V.healthText = v; __AuraFixUtil.refresh() end,
    "healthText")
__AuraFixUtil.toggle(__AuraFix_pv,
    "Проверка команды",
    false,
    function(v) V.teamCheck = v; __AuraFixUtil.refresh() end,
    "teamCheck")
__AuraFixUtil.slider(__AuraFix_pv,
    "Дальность",
    50,
    1000,
    250,
    function(v) return string.format("%d %s",
    v,
    T("ст.")) end,
    function(v) V.range = v end,
    10,
    "range")
__AuraFixUtil.segment(__AuraFix_pv,
    "Стиль",
    {"Контур",
    "Заливка",
    "Градиент"},
    function(i) V.style = i end,
    1,
    "style")
__AuraFixUtil.section(__AuraFix_pv,
    "ЦВЕТ И ПЛАВНОСТЬ")
__AuraFixUtil.slider(__AuraFix_pv,
    "Яркость ESP",
    25,
    100,
    100,
    function(v) return string.format("%d%%",
    v) end,
    function(v) V.brightness = v / 100 end,
    5,
    "espBrightness")
__AuraFixUtil.slider(__AuraFix_pv,
    "Размер подписей",
    10,
    18,
    13,
    function(v) return string.format("%d px",
    v) end,
    function(v) V.labelSize = v end,
    1,
    "labelSize")
__AuraFixUtil.slider(__AuraFix_pv,
    "Толщина рамки",
    1,
    4,
    1.5,
    function(v) return string.format("%.1f px",
    v) end,
    function(v) V.lineWidth = v end,
    .5,
    "lineWidth")
__AuraFixUtil.slider(__AuraFix_pv,
    "Толщина скелета",
    1,
    4,
    1.5,
    function(v) return string.format("%.1f px",
    v) end,
    function(v) V.skelWidth = v end,
    .5,
    "skelWidth")
do
    __AuraFixUtil.toggle(__AuraFix_pv, "Уголки рамки", true, function(v) V.corners = v end, "corners")
    __AuraFixUtil.toggle(__AuraFix_pv, "Стрелки за экраном", true, function(v) V.arrows = v; __AuraFixUtil.refresh() end, "arrows")
    __AuraFixUtil.toggle(__AuraFix_pv, "Точка головы", true, function(v) V.headDot = v; __AuraFixUtil.refresh() end, "headDot")
    __AuraFixUtil.toggle(__AuraFix_pv, "Проверка видимости", true, function(v) V.visCheck = v end, "visCheck")
end
__AuraFix_espActions = __AuraFixUtil.row(__AuraFix_pv,
    32)
__AuraFixUtil.button(__AuraFix_espActions,
    "Всё включить",
    function()
	for _, key in ipairs({"hl",
	    "box",
	    "health",
	    "tracers",
	    "skel",
	    "names",
	    "dist",
	    "healthText"}) do
		if ctl[key] then ctl[key].Set(true) end
	end
	__AuraFixUtil.refresh()
	__AuraFixUtil.toast("Включено",
	    C.good)
end,
    true,
    UDim2.new(.5,
    -3,
    1,
    0))
__AuraFixUtil.button(__AuraFix_espActions,
    "Всё скрыть",
    function()
	for _, key in ipairs({"hl",
	    "box",
	    "health",
	    "tracers",
	    "skel",
	    "names",
	    "dist",
	    "healthText"}) do
		if ctl[key] then ctl[key].Set(false) end
	end
	__AuraFixUtil.refresh()
	__AuraFixUtil.toast("Выключено",
	    C.warn)
end,
    false,
    UDim2.new(.5,
    -3,
    1,
    0))

__AuraFix_pm = __AuraFixUtil.page("Система")
__AuraFixUtil.section(__AuraFix_pm,
    "ОБЩЕЕ")
__AuraFixUtil.toggle(__AuraFix_pm,
    "Анти-АФК",
    true,
    function(v) afkOn = v end,
    "afk")
__AuraFixUtil.toggle(__AuraFix_pm,
    "Показывать FPS",
    false,
    function(v) V.fps = v; __AuraFixUtil.showFps(v) end,
    "fps")
__AuraFixUtil.toggle(__AuraFix_pm,
    "Авто-перезаход",
    false,
    function(v) rejoinOn = v end,
    "rejoin")
__AuraFix_ps = __AuraFixUtil.page("Настройки")
__AuraFixUtil.section(__AuraFix_ps,
    "ЦВЕТ АКЦЕНТА")
__AuraFix_swc = __AuraFixUtil.card(__AuraFix_ps,
    46)
__AuraFixUtil.new("UIListLayout",
    {FillDirection = Enum.FillDirection.Horizontal,
    HorizontalAlignment = Enum.HorizontalAlignment.Center,
    VerticalAlignment = Enum.VerticalAlignment.Center,
    Padding = UDim.new(0,
    10)},
    __AuraFix_swc)
for k, col in ipairs(cols) do
	local b = __AuraFixUtil.new("TextButton",
	    {Text = "",
	    AutoButtonColor = false,
	    BackgroundColor3 = col,
	    Size = UDim2.fromOffset(26,
	    26)},
	    __AuraFix_swc)
	__AuraFixUtil.round(b,
	    13); __AuraFixUtil.press(b,
	    true)
	swb[k] = {S = __AuraFixUtil.stroke(b,
	    2,
	    WHITE,
	    1)}
	cn(b.Activated,
	    function() rainbow = false; cfg.rainbow = false; __AuraFixUtil.setAccent(col,
	    k); __AuraFixUtil.toast("Акцент изменён") end)
end
__AuraFix_rb = __AuraFixUtil.new("TextButton",
    {Text = "",
    AutoButtonColor = false,
    BackgroundColor3 = WHITE,
    Size = UDim2.fromOffset(26,
    26)},
    __AuraFix_swc)
__AuraFixUtil.round(__AuraFix_rb,
    13); __AuraFixUtil.press(__AuraFix_rb,
    true)
__AuraFixUtil.new("UIGradient",
    {Rotation = 45,
    Color = ColorSequence.new({ColorSequenceKeypoint.new(0,
    Color3.fromRGB(255,
    80,
    80)),
    ColorSequenceKeypoint.new(.33,
    Color3.fromRGB(80,
    255,
    120)),
    ColorSequenceKeypoint.new(.66,
    Color3.fromRGB(80,
    140,
    255)),
    ColorSequenceKeypoint.new(1,
    Color3.fromRGB(255,
    80,
    200))})},
    __AuraFix_rb)
swb[7] = {S = __AuraFixUtil.stroke(__AuraFix_rb,
    2,
    WHITE,
    1)}
cn(__AuraFix_rb.Activated,
    function()
	rainbow = not rainbow
	cfg.rainbow = rainbow
	if rainbow then __AuraFixUtil.mark(7) else __AuraFixUtil.mark(0) end
	__AuraFixUtil.toast(rainbow and "Радужный режим" or "Радуга выключена")
end)
do
	local sel = 0
	for k, c in ipairs(cols) do
		if (c.R - accent.R) ^ 2 + (c.G - accent.G) ^ 2 + (c.B - accent.B) ^ 2 < 1e-4 then sel = k end
	end
	__AuraFixUtil.mark(rainbow and 7 or sel)
end
__AuraFixUtil.slider(__AuraFix_ps,
    "Оттенок",
    0,
    360,
    (accent:ToHSV()) * 360,
    function(v) return string.format("%.0f°",
    v) end,
    function(v)
	rainbow = false; cfg.rainbow = false
	__AuraFixUtil.setAccent(Color3.fromHSV(v / 360,
	    .65,
	    1),
	    0,
	    true)
end,
    1)
__AuraFixUtil.section(__AuraFix_ps,
    "ОКНО")
__AuraFixUtil.slider(__AuraFix_ps,
    "Прозрачность",
    0,
    50,
    0,
    function(v) return string.format("%.0f%%",
    v) end,
    function(v)
	baseGT = v / 100
	if opened then tw(main,
	    {GroupTransparency = baseGT},
	    .2) end
end,
    1,
    "gt")
__AuraFixUtil.slider(__AuraFix_ps,
    "Размер меню",
    60,
    130,
    baseScale * 100,
    function(v) return string.format("%.0f%%",
    v) end,
    function(v)
	local camera = workspace.CurrentCamera
	local size = camera and camera.ViewportSize or Vector2.new(800,
	    400)

    preferredScale = math.clamp(v / 100, .52, 1.30)
    local fitScale = math.clamp(math.min((size.Y - 40) / WIN_H, (size.X - 16) / WIN_W), .48, 1)
    baseScale = math.min(preferredScale, fitScale) * WINDOW_DENSITY
	tw(mscale,
	    {Scale = baseScale},
	    .32,
	    EASE.Quint)
	startPos = UDim2.new(.5,
	    0,
	    0,
	    math.max(6,
	    (size.Y - WIN_H * baseScale) / 2))
end,
    5,
    "size")
__AuraFixUtil.toggle(__AuraFix_ps,
    "Размытие фона",
    true,
    function(v)
	blurOn = v
	if opened then tw(blur,
	    {Size = v and 14 or 0},
	    .3) end
end,
    "blur")
__AuraFixUtil.toggle(__AuraFix_ps,
    "Звуки интерфейса",
    true,
    function(v) cfg.uiSounds = v end,
    "uiSounds")
__AuraFixUtil.slider(__AuraFix_ps,
    "Громкость звуков",
    0,
    1.5,
    1,
    function(v) return string.format("%d%%", math.floor(v * 100 + .5)) end,
    function(v) cfg.uiVol = v end,
    .05,
    "uiVol")

__AuraFixUtil.section(__AuraFix_ps,
    "ОБЩЕЕ")
__AuraFixUtil.segment(__AuraFix_ps,
    "Язык",
    {"Русский",
    "English",
    "Español"},
    setLang,
    2,
    "lang")
__AuraFix_cr = __AuraFixUtil.row(__AuraFix_ps,
    32)
__AuraFix_half = UDim2.new(.5,
    -3,
    1,
    0)
__AuraFixUtil.button(__AuraFix_cr,
    "Сохранить конфиг",
    function()
	local ok = __AuraFixUtil.saveCfg()
	__AuraFixUtil.toast(ok and "Конфиг сохранён" or "Сохранение недоступно",
	    ok and C.good or C.bad)
end,
    true,
    __AuraFix_half)
__AuraFixUtil.button(__AuraFix_cr,
    "Загрузить конфиг",
    function()
	if __AuraFixUtil.loadCfg() then
		for k, o in pairs(ctl) do if cfg[k] ~= nil then o.Set(cfg[k]) end end
		rainbow = cfg.rainbow == true
		if rainbow then __AuraFixUtil.mark(7)
		elseif type(cfg.accent) == "table" and cfg.accent[3] then __AuraFixUtil.setAccent(Color3.new(cfg.accent[1],
		    cfg.accent[2],
		    cfg.accent[3]),
		    0) end
		__AuraFixUtil.toast("Конфиг загружен",
		    C.good)
	else
		__AuraFixUtil.toast("Конфиг не найден",
		    C.bad)
	end
end,
    false,
    __AuraFix_half)
__AuraFix_settingsQuick = __AuraFixUtil.row(__AuraFix_ps,
    32)
__AuraFixUtil.button(__AuraFix_settingsQuick,
    "Сбросить позицию",
    function() tw(holder,
    {Position = startPos},
    .6,
    EASE.Back) end,
    false,
    UDim2.new(.5,
    -3,
    1,
    0))
__AuraFixUtil.button(__AuraFix_settingsQuick,
    "Сбросить конфиг",
    function()
	cfg = {}
	rainbow = false
	for _, control in pairs(ctl) do
		if control.Default ~= nil and control.Set then pcall(function() control.Set(control.Default) end) end
	end
	cfg.rainbow = false

	__AuraE.envPreset,
	    __AuraE.envOn,
	    __AuraE.envStrength = 0,
	    false,
	    60
	cfg.envPreset,
	    cfg.envBloom,
	    cfg.envBloomStrength = 0,
	    false,
	    60
	if ctl.envBloom then ctl.envBloom.Set(false,
	    true) end
	if ctl.envBloomStrength then ctl.envBloomStrength.Set(60,
	    true) end
	__AuraFixUtil.applyEnvironmentPreset(0)
	__AuraFixUtil.setAccent(themes[themeId].accent, 1)
    cfg.customAccent = false
	pcall(__AuraFixUtil.saveCfg)
	__AuraFixUtil.toast("Всё сброшено",
	    C.warn)
end,
    false,
    UDim2.new(.5,
    -3,
    1,
    0))
__AuraFixUtil.section(__AuraFix_ps,
    "ИНФОРМАЦИЯ О ПЛЕЕРЕ")
__AuraFix_aboutCard = __AuraFixUtil.card(__AuraFix_ps,
    56)
__AuraFix_aboutOrb = __AuraFixUtil.new("Frame",
    {Position = UDim2.fromOffset(10,
    10),
    Size = UDim2.fromOffset(36,
    36),
    BackgroundColor3 = accent},
    __AuraFix_aboutCard)
__AuraFixUtil.round(__AuraFix_aboutOrb,
    18)
__AuraFixUtil.new("UIGradient",
    {Rotation = 45,
    Color = ColorSequence.new(__AuraFixUtil.light(accent),
    __AuraFixUtil.dark(accent))},
    __AuraFix_aboutOrb)
__AuraFixUtil.lbl(__AuraFix_aboutOrb,
    "A",
    18,
    WHITE,
    {TextXAlignment = Enum.TextXAlignment.Center,
    Font = Enum.Font.GothamBlack})
__AuraFixUtil.lbl(__AuraFix_aboutCard,
    lp.DisplayName,
    12,
    C.text,
    {Position = UDim2.fromOffset(56,
    8),
    Size = UDim2.new(1,
    -66,
    0,
    18),
    Font = Enum.Font.GothamBold})
__AuraFixUtil.lbl(__AuraFix_aboutCard,
    "@" .. lp.Name .. " · " .. tostring(lp.UserId),
    10,
    C.sub,
    {Position = UDim2.fromOffset(56,
    27),
    Size = UDim2.new(1,
    -66,
    0,
    16)})

do
    local Util = __AuraFixUtil
    local new = Util.new
    local nk = NumberSequenceKeypoint.new

    Util.cleanups = Util.cleanups or {}
    function Util.extraCleanup()
        for _, f in ipairs(Util.cleanups) do pcall(f) end
    end

    local function parts()
        local ch = lp.Character
        return ch, ch and ch:FindFirstChild("HumanoidRootPart"), ch and ch:FindFirstChildOfClass("Humanoid")
    end

    local FLY = {on = false, speed = 60, smooth = 8, vel = Vector3.zero, kUp = false, kDown = false, tUp = false, tDown = false}
    Util.fly = FLY

    local function flyStop()
        for _, k in ipairs({"att", "lv", "ao"}) do
            if FLY[k] then pcall(function() FLY[k]:Destroy() end) FLY[k] = nil end
        end
        local _, _, hum = parts()
        if hum then
            hum.PlatformStand = false
            hum:ChangeState(Enum.HumanoidStateType.Freefall)
        end
        FLY.vel = Vector3.zero
    end

    local function flyStart()
        flyStop()
        local _, hrp, hum = parts()
        if not (hrp and hum) then return false end
        FLY.att = new("Attachment", {Name = "AuraFlyAtt"}, hrp)
        FLY.lv = new("LinearVelocity", {Name = "AuraFlyLV", Attachment0 = FLY.att, MaxForce = 1e9, VelocityConstraintMode = Enum.VelocityConstraintMode.Vector, RelativeTo = Enum.ActuatorRelativeTo.World, VectorVelocity = Vector3.zero}, hrp)
        FLY.ao = new("AlignOrientation", {Name = "AuraFlyAO", Attachment0 = FLY.att, Mode = Enum.OrientationAlignmentMode.OneAttachment, MaxTorque = 1e8, Responsiveness = 22, CFrame = hrp.CFrame}, hrp)
        hum.PlatformStand = true
        FLY.vel = hrp.AssemblyLinearVelocity
        return true
    end

    local flyBtns = {}
    for idx, info in ipairs({{"▲", "tUp", -122}, {"▼", "tDown", -70}}) do
        local b = new("TextButton", {Text = info[1], Font = Enum.Font.GothamBlack, TextSize = 20, TextColor3 = WHITE, AutoButtonColor = false, BackgroundColor3 = C.bar, BackgroundTransparency = .1, AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, -18, .5, info[3]), Size = UDim2.fromOffset(48, 48), Visible = false}, gui)
        Util.round(b, 24)
        local st = Util.stroke(b, 1.6, accent, .25)
        Util.acc(st, "Color")
        Util.press(b)
        cn(b.MouseButton1Down, function() FLY[info[2]] = true end)
        cn(b.MouseButton1Up, function() FLY[info[2]] = false end)
        cn(b.MouseLeave, function() FLY[info[2]] = false end)
        flyBtns[idx] = b
    end

    function Util.flySet(v)
        v = v and true or false
        if v == FLY.on then return end
        if v then
            if not flyStart() then
                Util.toast("Персонаж не найден", C.bad)
                if Util.flyToggle then task.defer(Util.flyToggle.Set, false, true) end
                return
            end
            FLY.on = true
        else
            FLY.on = false
            flyStop()
        end
        for _, b in ipairs(flyBtns) do
            if v and UIS.TouchEnabled then
                b.Visible = true
                b.Size = UDim2.fromOffset(30, 30)
                tw(b, {Size = UDim2.fromOffset(48, 48)}, .35, EASE.Back)
            else
                b.Visible = false
            end
        end
    end

    cn(RS.Heartbeat, function(dt)
        if not FLY.on then return end
        local _, hrp, hum = parts()
        local cam = workspace.CurrentCamera
        if not (hrp and hum and cam and FLY.lv and FLY.lv.Parent) then return end
        local cf = cam.CFrame
        local look, right = cf.LookVector, cf.RightVector
        local flatLook = Vector3.new(look.X, 0, look.Z)
        local flatRight = Vector3.new(right.X, 0, right.Z)
        flatLook = flatLook.Magnitude > .001 and flatLook.Unit or Vector3.new(0, 0, -1)
        flatRight = flatRight.Magnitude > .001 and flatRight.Unit or Vector3.new(1, 0, 0)
        local md = hum.MoveDirection
        local f, s = md:Dot(flatLook), md:Dot(flatRight)
        local vert = ((FLY.kUp or FLY.tUp) and 1 or 0) - ((FLY.kDown or FLY.tDown) and 1 or 0)
        local target = (look * f + right * s) * FLY.speed + Vector3.new(0, vert * FLY.speed * (FLY.vmul or .8), 0)
        FLY.vel = FLY.vel:Lerp(target, 1 - math.exp(-dt * FLY.smooth))
        FLY.lv.VectorVelocity = FLY.vel
        local hv = Vector3.new(FLY.vel.X, 0, FLY.vel.Z)
        local ratio = math.clamp(hv.Magnitude / math.max(FLY.speed, 1), 0, 1)
        local tilt = FLY.tiltOn == false and 0 or math.rad(-ratio * 22 * (f >= 0 and 1 or -1))
        local roll = FLY.tiltOn == false and 0 or math.rad(-s * ratio * 14)
        FLY.ao.CFrame = CFrame.lookAt(Vector3.zero, flatLook) * CFrame.Angles(tilt, 0, roll)
    end)

    cn(lp.CharacterAdded, function(ch)
        if not FLY.on then return end
        task.spawn(function()
            ch:WaitForChild("HumanoidRootPart", 6)
            ch:WaitForChild("Humanoid", 6)
            task.wait(.4)
            if FLY.on then flyStart() end
        end)
    end)

    local NC = {on = false, rec = setmetatable({}, {__mode = "k"})}
    Util.noclip = NC
    function Util.noclipSet(v)
        NC.on = v and true or false
        if not NC.on then
            for p in pairs(NC.rec) do
                if p.Parent then p.CanCollide = true end
            end
            table.clear(NC.rec)
        end
    end
    cn(RS.Stepped, function()
        if not NC.on then return end
        local ch = lp.Character
        if not ch then return end
        for _, p in ipairs(ch:GetDescendants()) do
            if p:IsA("BasePart") and p.CanCollide then
                NC.rec[p] = true
                p.CanCollide = false
            end
        end
    end)

    local KC, UT = Enum.KeyCode, Enum.UserInputType
    local DEFAULT_BINDS = {
        fly = {"K", KC.F}, noclip = {"K", KC.N}, aimbot = {"K", KC.B}, assist = {"K", KC.V}, aura = {"K", KC.H},
        menu = {"K", KC.RightShift}, up = {"K", KC.Space}, down = {"K", KC.LeftControl}, hold = {"M", UT.MouseButton2},
    }
    Util.defaultBinds = DEFAULT_BINDS
    Util.binds = {}

    local function decodeBind(str)
        local kind, name = tostring(str):match("^(%a):(.+)$")
        if not kind then return nil end
        local ok, v = pcall(function() return kind == "K" and KC[name] or UT[name] end)
        if ok and v then return {kind, v} end
        return nil
    end
    function Util.encodeBind(b) return b and (b[1] .. ":" .. b[2].Name) or "" end

    local saved = type(cfg.binds) == "table" and cfg.binds or {}
    for id, def in pairs(DEFAULT_BINDS) do
        if saved[id] == "" then Util.binds[id] = nil
        else Util.binds[id] = decodeBind(saved[id]) or {def[1], def[2]} end
    end
    for _, id in ipairs({"rtx", "esp", "nextpart"}) do Util.binds[id] = decodeBind(saved[id]) end

    function Util.isBind(id, i)
        local b = Util.binds[id]
        if not b then return false end
        if b[1] == "K" then return i.KeyCode == b[2] end
        return i.UserInputType == b[2]
    end
    function Util.bindDown(id)
        local b = Util.binds[id]
        if not b then return false end
        if b[1] == "K" then return UIS:IsKeyDown(b[2]) end
        return UIS:IsMouseButtonPressed(b[2])
    end
    function Util.setBind(id, b)
        cfg.binds = type(cfg.binds) == "table" and cfg.binds or {}
        if b then
            for oid, ob in pairs(Util.binds) do
                if oid ~= id and ob[1] == b[1] and ob[2] == b[2] then
                    Util.binds[oid] = nil
                    cfg.binds[oid] = ""
                end
            end
        end
        Util.binds[id] = b
        cfg.binds[id] = Util.encodeBind(b)
        pcall(Util.saveCfg)
    end

    local ESP_KEYS = {"hl", "box", "health", "tracers", "skel", "names", "dist", "healthText"}
    Util.actions = {
        fly = function() if Util.flyToggle then Util.flyToggle.Set(not FLY.on) end end,
        noclip = function() if Util.noclipToggle then Util.noclipToggle.Set(not NC.on) end end,
        aimbot = function() if Util.aimToggle then Util.aimToggle.Set(not Util.aim.on) end end,
        assist = function() if Util.assistToggle then Util.assistToggle.Set(not Util.aim.assist) end end,
        aura = function() if Util.auraToggle then Util.auraToggle.Set(not Util.auraMe.on) end end,
        rtx = function() if Util.rtxSeg then Util.rtxSeg.Set((Util.rtx.mode + 1) % (#Util.rtx.modes + 1) + 1) end end,
        nextpart = function() if ctl.aimPart then ctl.aimPart.Set(Util.aim.part % 5 + 1) end end,
        esp = function()
            local anyOn = false
            for _, k in ipairs(ESP_KEYS) do if V[k] then anyOn = true end end
            for _, k in ipairs(ESP_KEYS) do if ctl[k] then ctl[k].Set(not anyOn) end end
            Util.refresh()
        end,
    }

    cn(UIS.InputBegan, function(i, gp)
        if UIS:GetFocusedTextBox() or Util.listening then return end
            if Util.isBind("up", i) then FLY.kUp = true end
            if Util.isBind("down", i) then FLY.kDown = true end
        if gp then return end
        for id, fn in pairs(Util.actions) do
            if Util.isBind(id, i) then fn() end
        end
    end)
    cn(UIS.InputEnded, function(i)
            if Util.isBind("up", i) then FLY.kUp = false end
            if Util.isBind("down", i) then FLY.kDown = false end
    end)

    local AIM = {
        on = false, assist = false, mode = 1, amode = 1, part = 1, apart = 1,
        fov = 140, afov = 90, range = 400, wall = true, team = false, showFov = true, hold = true,
        lastInput = 0, rollT = 0, aimPart = nil, target = nil, label = "",
    }
    Util.aim = AIM
    local RATES = {2.6, 5.4, 9}
    local GROUPS = {
        head = {"Head"},
        body = {"UpperTorso", "Torso", "LowerTorso", "HumanoidRootPart"},
        arms = {"LeftUpperArm", "RightUpperArm", "LeftLowerArm", "RightLowerArm", "LeftHand", "RightHand", "Left Arm", "Right Arm"},
        legs = {"LeftUpperLeg", "RightUpperLeg", "LeftLowerLeg", "RightLowerLeg", "LeftFoot", "RightFoot", "Left Leg", "Right Leg"},
    }
    local ORDER = {"head", "body", "arms", "legs"}
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude

    local function pickGroup(sel)
        if sel <= 4 then return ORDER[sel] end
        local pass = {}
        for _, g in ipairs(ORDER) do
            if math.random() < .5 then pass[#pass + 1] = g end
        end
        if #pass == 0 then return ORDER[math.random(1, 4)] end
        return pass[math.random(1, #pass)]
    end

    local function resolvePart(char, sel)
        local g = pickGroup(sel)
        local list = {}
        for _, n in ipairs(GROUPS[g]) do
            local p = char:FindFirstChild(n)
            if p and p:IsA("BasePart") then list[#list + 1] = p end
        end
        if #list == 0 then return char:FindFirstChild("HumanoidRootPart"), g end
        if g == "body" or g == "head" then return list[1], g end
        return list[math.random(1, #list)], g
    end

    local function visibleTo(cam, char, part)
        local ignore = {char}
        if lp.Character then ignore[2] = lp.Character end
        rp.FilterDescendantsInstances = ignore
        return workspace:Raycast(cam.CFrame.Position, part.Position - cam.CFrame.Position, rp) == nil
    end

    local function scan(cam, fovPx, prev)
        local vs = cam.ViewportSize
        local center = Vector2.new(vs.X / 2, vs.Y / 2)
        local best, bestScore
        for _, plr in ipairs(Players:GetPlayers()) do
            local ch = plr ~= lp and plr.Character
            local hum = ch and ch:FindFirstChildOfClass("Humanoid")
            local root = ch and ch:FindFirstChild("HumanoidRootPart")
            if hum and root and hum.Health > 0 and not (AIM.team and lp.Team ~= nil and plr.Team == lp.Team) then
                if (root.Position - cam.CFrame.Position).Magnitude <= AIM.range then
                    local p = cam:WorldToViewportPoint(root.Position)
                    if p.Z > 0 then
                        local sd = (Vector2.new(p.X, p.Y) - center).Magnitude
                        if sd <= fovPx * (plr == prev and 1.3 or 1) and (not AIM.wall or visibleTo(cam, ch, root)) then
                            local score = sd - (plr == prev and 40 or 0)
                            if not bestScore or score < bestScore then best, bestScore = plr, score end
                        end
                    end
                end
            end
        end
        return best
    end

    local function mkRing(thick)
        local f = new("Frame", {AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), Size = UDim2.fromOffset(280, 280), BackgroundTransparency = 1, Visible = false}, skelLayer)
        Util.round(f, 600)
        local st = Util.stroke(f, thick, accent, .4)
        Util.acc(st, "Color")
        local g = new("UIGradient", {Transparency = NumberSequence.new({nk(0, 0), nk(.5, .75), nk(1, 0)})}, st)
        Util.loop(g, {Rotation = 360}, 7)
        return f, st
    end
    local ringBot, ringBotS = mkRing(1.6)
    local ringAss, ringAssS = mkRing(1.2)
    local reticle = new("Frame", {AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromOffset(26, 26), BackgroundTransparency = 1, Visible = false}, skelLayer)
    Util.round(reticle, 20)
    local retS = Util.stroke(reticle, 2, accent, .1)
    Util.acc(retS, "Color")
    local retDot = new("Frame", {AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), Size = UDim2.fromOffset(4, 4), BackgroundColor3 = WHITE}, reticle)
    Util.round(retDot, 4)
    local retLabel = new("TextLabel", {AnchorPoint = Vector2.new(.5, 0), Position = UDim2.new(.5, 0, 1, 4), Size = UDim2.fromOffset(80, 14), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = C.text, TextStrokeTransparency = .4, Text = ""}, reticle)
    local retScale = new("UIScale", {Scale = 1}, reticle)
    local ringWas = {bot = false, ass = false}

    local function setRing(f, key, v)
        if ringWas[key] == v then return end
        ringWas[key] = v
        if v then
            f.Visible = true
            f.Size = UDim2.fromOffset(f.Size.X.Offset * .85, f.Size.Y.Offset * .85)
        else
            f.Visible = false
        end
    end

    cn(UIS.InputChanged, function(i)
        local t = i.UserInputType
        if (t == Enum.UserInputType.MouseMovement and i.Delta.Magnitude > 0)
            or t == Enum.UserInputType.Touch
            or (t == Enum.UserInputType.Gamepad1 and i.KeyCode == Enum.KeyCode.Thumbstick2) then
            AIM.lastInput = os.clock()
        end
    end)

    local retPos
    local function step(dt)
        local cam = workspace.CurrentCamera
        if not cam then return end
        local botHeld = AIM.on and (not AIM.hold or UIS.TouchEnabled or not Util.binds.hold or Util.bindDown("hold"))
        local assistLive = AIM.assist and (os.clock() - AIM.lastInput) < .22
        local useBot = botHeld
        local useAssist = not useBot and assistLive

        setRing(ringBot, "bot", (AIM.on or AIM.assist) and AIM.showFov)
        setRing(ringAss, "ass", false)
        local kf = 1 - math.exp(-dt * 12)
        if ringBot.Visible then
            local s = AIM.fov * 2
            ringBot.Size = UDim2.fromOffset(ringBot.Size.X.Offset + (s - ringBot.Size.X.Offset) * kf, ringBot.Size.Y.Offset + (s - ringBot.Size.Y.Offset) * kf)
            ringBotS.Transparency = (useBot or useAssist) and .15 or .5
        end
        if ringAss.Visible then
            local s = AIM.fov * 2
            ringAss.Size = UDim2.fromOffset(ringAss.Size.X.Offset + (s - ringAss.Size.X.Offset) * kf, ringAss.Size.Y.Offset + (s - ringAss.Size.Y.Offset) * kf)
            ringAssS.Transparency = useAssist and .2 or .6
        end

        if not (useBot or useAssist) then
            AIM.target = nil
            reticle.Visible = false
            return
        end

        local fovPx = AIM.fov
        local prev = AIM.target
        local plr = scan(cam, fovPx, prev)
        if plr ~= prev then
            AIM.target = plr
            AIM.aimPart = nil
            if plr then
                reticle.Visible = true
                retScale.Scale = 1.8
                tw(retScale, {Scale = 1}, .35, EASE.Back)
            end
        end
        local ch = plr and plr.Character
        if not ch then
            reticle.Visible = false
            return
        end

        AIM.rollT -= dt
        local sel = useBot and 1 or AIM.apart
        if AIM.lastSel ~= sel then AIM.lastSel = sel; AIM.aimPart = nil end
        if not AIM.aimPart or not AIM.aimPart.Parent or AIM.rollT <= 0 then
            local p, g = resolvePart(ch, sel)
            AIM.aimPart, AIM.label = p, g
            AIM.rollT = .8 + math.random() * .8
        end
        local part = AIM.aimPart
        if not part then return end

        local tp = part.Position + part.AssemblyLinearVelocity * .05
        local cf = cam.CFrame
        if useBot then

            cam.CFrame = CFrame.lookAt(cf.Position, tp)
        else

            local rate = RATES[AIM.amode] * .55
            cam.CFrame = cf:Lerp(CFrame.lookAt(cf.Position, tp), 1 - math.exp(-dt * rate))
        end

        local sp = cam:WorldToViewportPoint(part.Position)
        if sp.Z > 0 then
            local goal = Vector2.new(sp.X, sp.Y)
            retPos = retPos and retPos:Lerp(goal, 1 - math.exp(-dt * 20)) or goal
            reticle.Position = UDim2.fromOffset(retPos.X, retPos.Y)
            reticle.Rotation = (os.clock() * 90) % 360
            retLabel.Rotation = -reticle.Rotation
            retLabel.Text = AIM.showLabel == false and "" or string.upper(AIM.label)
            reticle.Visible = true
        else
            reticle.Visible = false
        end
    end
    RS:BindToRenderStep("AuraAimLoop", Enum.RenderPriority.Camera.Value + 2, step)

    Util.cleanups[#Util.cleanups + 1] = function()
        pcall(function() RS:UnbindFromRenderStep("AuraAimLoop") end)
        FLY.on = false
        flyStop()
        Util.noclipSet(false)
    end
end

do
    local Util = __AuraFixUtil
    local new = Util.new
    local nk = NumberSequenceKeypoint.new
    local kp = ColorSequenceKeypoint.new
    local tau = math.pi * 2

    local AM = {
        on = false, orbs = true, halo = true, sigil = true, wings = true, motes = true, trails = true, ripples = true,
        power = 100, speed = 100, orbCount = 5, colorMode = 1,
        pillar = true, helix = true, arcs = true, ghosts = true, waves = true, music = true, flash = 0, waveT = 2,
        dome = true, light = true, rain = true, landing = true, build = {},
        stateReactive = cfg.amStateReactive ~= false, statePower = math.clamp(tonumber(cfg.amStatePower) or 100, 0, 150),
        state = "idle", statePowerMul = 1, stateSpeedMul = 1, stateTargetPower = 1, stateTargetSpeed = 1,
    }
    Util.auraMe = AM

    local folder
    local fx = {}
    local movers, moverCF = {}, {}
    local colorParts = {}
    local colorT = 0
    local rippleT = 0
    local groundY = 0
    local groundSmooth
    local t0 = os.clock()
    local ghostT = 0

    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude

    local function palette(t, i)
        local mode = AM.colorMode
        if mode == 3 then
            return Color3.fromHSV((t * .12 + (i or 0) * .07) % 1, .62, 1)
        elseif mode == 2 then
            local k = (math.sin(t * .8 + (i or 0) * .6) + 1) / 2
            return accent:Lerp(Util.shift(accent), k)
        elseif mode == 4 then
            return Color3.fromHSV(.01 + .08 * (math.sin(t * 1.3 + (i or 0) * .6) + 1) / 2, .85, 1)
        elseif mode == 5 then
            return Color3.fromHSV(.5 + .1 * (math.sin(t * .9 + (i or 0) * .5) + 1) / 2, .55, 1)
        end
        return accent
    end

    local function mkPart(size, shape, name)
        local p = Instance.new("Part")
        p.Name = name or "AuraMePart"
        p.Anchored = true
        p.CanCollide = false
        p.CanQuery = false
        p.CanTouch = false
        p.CastShadow = false
        p.Massless = true
        p.Material = Enum.Material.Neon
        p.Size = size
        p.Shape = shape or Enum.PartType.Block
        p.TopSurface = Enum.SurfaceType.Smooth
        p.BottomSurface = Enum.SurfaceType.Smooth
        p.Color = accent
        p.Parent = folder
        return p
    end

    local function track(p, role, idx)
        colorParts[#colorParts + 1] = {part = p, role = role, idx = idx or 0}
        return p
    end

    local function attachment(parent, pos)
        local a = Instance.new("Attachment")
        a.Position = pos or Vector3.zero
        a.Parent = parent
        return a
    end

    local function clearFx()
        for _, group in pairs(fx) do
            if type(group) == "table" and group.destroy then pcall(group.destroy) end
        end
        table.clear(fx)
        table.clear(movers)
        table.clear(moverCF)
        table.clear(colorParts)
        if folder then pcall(function() folder:Destroy() end) folder = nil end
    end

    local function addMover(p)
        movers[#movers + 1] = p
        return #movers
    end

    local function buildOrbs(root)
        local group = {items = {}}
        local n = AM.orbCount
        for i = 1, n do
            local orb = track(mkPart(Vector3.new(.5, .5, .5), Enum.PartType.Ball, "AuraOrb"), "main", i)
            local light = Instance.new("PointLight")
            light.Range, light.Brightness, light.Color = 6, 1.2, accent
            light.Parent = orb
            local a0 = attachment(orb, Vector3.new(0, 0, -.2))
            local a1 = attachment(orb, Vector3.new(0, 0, .2))
            local trail = Instance.new("Trail")
            trail.Attachment0, trail.Attachment1 = a0, a1
            trail.Lifetime = .55
            trail.LightEmission = 1
            trail.Transparency = NumberSequence.new({nk(0, .15), nk(1, 1)})
            trail.WidthScale = NumberSequence.new({nk(0, 1), nk(1, 0)})
            trail.Color = ColorSequence.new(accent)
            trail.Parent = orb
            group.items[i] = {part = orb, idx = addMover(orb), light = light, trail = trail, phase = (i - 1) / n * tau}
        end
        group.arcs = {}
        if AM.arcs then
            group.rootAtt = attachment(root, Vector3.new(0, .4, 0))
            for i = 1, n do
                local b = Instance.new("Beam")
                b.Attachment0 = group.rootAtt
                b.Attachment1 = attachment(group.items[i].part)
                b.Segments = 14
                b.FaceCamera = true
                b.LightEmission = 1
                b.Width0, b.Width1 = .06, .1
                b.Transparency = NumberSequence.new(.35)
                b.Color = ColorSequence.new(accent)
                b.Parent = root
                group.arcs[i] = b
            end
        end
        group.beams = {}
        for i = 1, n do
            local a = group.items[i].part
            local b = group.items[i % n + 1].part
            local beam = Instance.new("Beam")
            beam.Attachment0 = attachment(a)
            beam.Attachment1 = attachment(b)
            beam.Width0, beam.Width1 = .07, .07
            beam.LightEmission = 1
            beam.FaceCamera = true
            beam.Transparency = NumberSequence.new({nk(0, .55), nk(.5, .8), nk(1, .55)})
            beam.Color = ColorSequence.new(accent)
            beam.Parent = a
            group.beams[i] = beam
        end
        function group.update(t, dt, cf, k)
            local sp = (AM.speed / 100) * (AM.stateSpeedMul or 1)
            local r = 3.1 + math.sin(t * .9 * sp) * .35
            for i, o in ipairs(group.items) do
                local ang = t * 1.25 * sp + o.phase
                local y = .4 + math.sin(t * 1.7 * sp + i * 1.3) * 1.15 + math.sin(ang * .5) * .4
                local pos = cf * Vector3.new(math.cos(ang) * r, y, math.sin(ang) * r)
                local sz = (.42 + .12 * math.sin(t * 3 + i)) * k
                o.part.Size = Vector3.new(sz, sz, sz)
                moverCF[o.idx] = CFrame.new(pos)
                o.light.Brightness = 1.2 * k
                o.trail.Lifetime = .45 + .25 * sp
            end
            group.jt = (group.jt or 0) - dt
            if group.jt <= 0 then
                group.jt = .04
                for _, b in ipairs(group.arcs) do
                    b.CurveSize0 = (math.random() - .5) * 4
                    b.CurveSize1 = (math.random() - .5) * 4
                    b.Width0 = .03 + math.random() * .08
                    b.Transparency = NumberSequence.new(.2 + math.random() * .5)
                end
            end
        end
        function group.recolor(c1, c2)
            for i, o in ipairs(group.items) do
                local c = palette(os.clock() - t0, i)
                o.light.Color = c
                o.trail.Color = ColorSequence.new(c, c2)
            end
            for _, b in ipairs(group.beams) do b.Color = ColorSequence.new(c1, c2) end
            for _, b in ipairs(group.arcs) do b.Color = ColorSequence.new(c1, c2) end
        end
        function group.destroy()
            for _, b in ipairs(group.arcs) do pcall(function() b:Destroy() end) end
            if group.rootAtt then pcall(function() group.rootAtt:Destroy() end) end
        end
        fx.orbs = group
    end

    local function buildHalo()
        local group = {segs = {}}
        local N = 30
        for i = 1, N do
            local p = track(mkPart(Vector3.new(.34, .07, .1), nil, "AuraHalo"), "main", i)
            group.segs[i] = {part = p, idx = addMover(p), a = (i - 1) / N * tau}
        end
        local sparkle = {}
        for i = 1, 6 do
            local s = track(mkPart(Vector3.new(.16, .16, .16), Enum.PartType.Ball, "AuraHaloSpark"), "light", i)
            sparkle[i] = {part = s, idx = addMover(s), a = (i - 1) / 6 * tau}
        end
        group.sparkle = sparkle
        function group.update(t, dt, cf, k)
            local sp = (AM.speed / 100) * (AM.stateSpeedMul or 1)
            local pulse = 1 + math.sin(t * 2.4 * sp) * .06
            local R = 1.48 * pulse * (.8 + .2 * k)
            local y = 3.62 + math.sin(t * 1.6 * sp) * .14
            local spin = t * 1.02 * sp
            for i, s in ipairs(group.segs) do
                local a = s.a + spin
                local pos = cf * Vector3.new(math.cos(a) * R, y, math.sin(a) * R)
                local look = cf * Vector3.new(math.cos(a) * (R + 1), y, math.sin(a) * (R + 1))
                moverCF[s.idx] = CFrame.lookAt(pos, look)
                s.part.Transparency = .12 + .2 * (1 - (math.sin(a * 2 - t * 3) + 1) / 2)
            end
            for i, s in ipairs(group.sparkle) do
                local a = -s.a - spin * 2.2
                local pos = cf * Vector3.new(math.cos(a) * (R + .15), y + math.sin(t * 5 + i * 2) * .18, math.sin(a) * (R + .15))
                moverCF[s.idx] = CFrame.new(pos)
                local sz = .14 + .12 * math.abs(math.sin(t * 4.4 + i))
                s.part.Size = Vector3.new(sz, sz, sz)
            end
        end
        fx.halo = group
    end

    local function buildSigil()
        local group = {rings = {}, spokes = {}}
        local function ring(count, radius, size, role)
            local list = {}
            for i = 1, count do
                local p = track(mkPart(size, nil, "AuraSigil"), role, i)
                p.Transparency = .25
                list[i] = {part = p, idx = addMover(p), a = (i - 1) / count * tau}
            end
            return {list = list, radius = radius, count = count}
        end
        group.rings[1] = ring(40, 4.6, Vector3.new(.12, .06, .5), "main")
        group.rings[2] = ring(28, 3.3, Vector3.new(.1, .06, .4), "light")
        group.rings[3] = ring(16, 1.9, Vector3.new(.09, .06, .3), "main")
        group.disc = track(mkPart(Vector3.new(.05, 9, 9), Enum.PartType.Cylinder, "AuraDisc"), "main", 1)
        group.disc.Transparency = .86
        group.discIdx = addMover(group.disc)
        for tri = 0, 1 do
            for e = 1, 3 do
                local p = track(mkPart(Vector3.new(.09, .06, 1), nil, "AuraSigilLine"), "light", e + tri * 3)
                p.Transparency = .18
                group.spokes[#group.spokes + 1] = {part = p, idx = addMover(p), tri = tri, e = e}
            end
        end
        for i = 1, 6 do
            local p = track(mkPart(Vector3.new(.22, .06, .22), nil, "AuraRune"), "main", i)
            group.spokes[#group.spokes + 1] = {part = p, idx = addMover(p), rune = i}
        end
        function group.update(t, dt, cf, k)
            local sp = (AM.speed / 100) * (AM.stateSpeedMul or 1)
            local base = Vector3.new(cf.Position.X, groundY + .06, cf.Position.Z)
            local grow = math.clamp(k, .3, 1.4)
            local fl = AM.flash or 0
            local dsz = (8.4 + math.sin(t * 1.6 * sp) * .5 + fl * 2) * grow
            group.disc.Size = Vector3.new(.05, dsz, dsz)
            group.disc.Transparency = math.clamp(.88 - fl * .3 + math.sin(t * 2 * sp) * .02, .45, .95)
            moverCF[group.discIdx] = CFrame.new(base.X, base.Y - .03, base.Z) * CFrame.Angles(0, 0, math.rad(90))
            for ri, rg in ipairs(group.rings) do
                local dir = ri == 2 and -1 or 1
                local spin = t * (.35 + ri * .12) * sp * dir
                local R = rg.radius * grow * (1 + math.sin(t * 1.4 * sp + ri) * .015)
                for _, s in ipairs(rg.list) do
                    local a = s.a + spin
                    local pos = base + Vector3.new(math.cos(a) * R, 0, math.sin(a) * R)
                    moverCF[s.idx] = CFrame.lookAt(pos, pos + Vector3.new(-math.sin(a), 0, math.cos(a)))
                    local w = (math.sin(a * 3 - t * 2.2 * sp) + 1) / 2
                    s.part.Transparency = math.max(0, .12 + (1 - w) * .5 - fl * .3)
                end
            end
            local R = 4.3 * grow
            local spin = t * .5 * sp
            for _, s in ipairs(group.spokes) do
                if s.tri then
                    local a1 = spin + s.tri * math.pi / 3 + (s.e - 1) / 3 * tau
                    local a2 = spin + s.tri * math.pi / 3 + s.e / 3 * tau
                    local p1 = base + Vector3.new(math.cos(a1) * R, 0, math.sin(a1) * R)
                    local p2 = base + Vector3.new(math.cos(a2) * R, 0, math.sin(a2) * R)
                    local mid = (p1 + p2) / 2
                    local len = (p2 - p1).Magnitude
                    s.part.Size = Vector3.new(.09, .06, len)
                    moverCF[s.idx] = CFrame.lookAt(mid, p2)
                else
                    local a = -spin * 1.6 + (s.rune - 1) / 6 * tau
                    local pos = base + Vector3.new(math.cos(a) * 2.6 * grow, .02, math.sin(a) * 2.6 * grow)
                    moverCF[s.idx] = CFrame.new(pos) * CFrame.Angles(0, a + t, 0)
                    local pulse = .2 + .5 * (math.sin(t * 3 + s.rune) + 1) / 2
                    s.part.Transparency = pulse
                end
            end
        end
        fx.sigil = group
    end

    local function buildWings()
        local group = {sides = {-1, 1}, feathers = {}}
        local COUNT = 10
        for _, side in ipairs(group.sides) do
            for i = 1, COUNT do
                local len = 3.4 - (i - 1) * .26
                local p = track(mkPart(Vector3.new(.2, len, .05), nil, "AuraWing"), "wing", i)
                group.feathers[#group.feathers + 1] = {part = p, idx = addMover(p), side = side, i = i, len = len}
            end
        end
        function group.update(t, dt, cf, k, speedRatio)
            local sp = (AM.speed / 100) * (AM.stateSpeedMul or 1)
            local flap = math.sin(t * (2.2 + speedRatio * 3) * sp)
            local flap2 = math.sin(t * (2.2 + speedRatio * 3) * sp - .6)
            local open = .55 + .12 * flap + speedRatio * .25 + ((AM.stateReactive and (AM.state == "jump" or AM.state == "fall")) and .16 or 0)
            for _, f in ipairs(group.feathers) do
                local spread = math.rad(6 + (f.i - 1) * 10.5 + (f.i * 3) * flap2) * (1 + open * .6)
                local pivot = cf * CFrame.new(f.side * .3, .55, .62)
                local swing = CFrame.Angles(0, f.side * math.rad(-28 - speedRatio * 14 + flap * 6), f.side * -(math.rad(18) + spread))
                local tip = CFrame.new(0, f.len / 2, 0)
                moverCF[f.idx] = pivot * swing * tip
                f.part.Transparency = .1 + (f.i - 1) * .06 + (1 - k) * .3
            end
        end
        fx.wings = group
    end

    local function buildMotes(root, torso)
        local group = {}
        local e1 = Instance.new("ParticleEmitter")
        e1.Name = "AuraMotes"
        e1.Texture = "rbxasset://textures/particles/sparkles_main.dds"
        e1.Rate = 28
        e1.Lifetime = NumberRange.new(1.2, 2.2)
        e1.Speed = NumberRange.new(.4, 1.6)
        e1.SpreadAngle = Vector2.new(180, 180)
        e1.Acceleration = Vector3.new(0, 2.2, 0)
        e1.Drag = 1.2
        e1.LightEmission = 1
        e1.Size = NumberSequence.new({nk(0, 0), nk(.25, .28), nk(1, 0)})
        e1.Transparency = NumberSequence.new({nk(0, 1), nk(.15, .1), nk(1, 1)})
        e1.Color = ColorSequence.new(accent)
        e1.Rotation = NumberRange.new(0, 360)
        e1.RotSpeed = NumberRange.new(-60, 60)
        e1.Shape = Enum.ParticleEmitterShape.Cylinder
        e1.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward
        e1.Parent = torso
        local e2 = Instance.new("ParticleEmitter")
        e2.Name = "AuraMist"
        e2.Texture = "rbxasset://textures/particles/smoke_main.dds"
        e2.Rate = 9
        e2.Lifetime = NumberRange.new(1.6, 2.6)
        e2.Speed = NumberRange.new(.2, .8)
        e2.SpreadAngle = Vector2.new(180, 180)
        e2.LightEmission = .8
        e2.LightInfluence = 0
        e2.Size = NumberSequence.new({nk(0, 1.4), nk(1, 3.2)})
        e2.Transparency = NumberSequence.new({nk(0, 1), nk(.3, .86), nk(1, 1)})
        e2.Color = ColorSequence.new(accent)
        e2.Parent = root
        local light = Instance.new("PointLight")
        light.Range, light.Brightness, light.Color, light.Shadows = 16, 1.6, accent, false
        light.Parent = root
        local hl = Instance.new("Highlight")
        hl.Name = "AuraMeGlow"
        hl.DepthMode = Enum.HighlightDepthMode.Occluded
        hl.FillColor, hl.OutlineColor = accent, accent
        hl.FillTransparency, hl.OutlineTransparency = .88, .35
        hl.Adornee = lp.Character
        hl.Parent = folder
        group.e1, group.e2, group.light, group.hl = e1, e2, light, hl
        function group.update(t, dt, cf, k, speedRatio)
            local sp = (AM.speed / 100) * (AM.stateSpeedMul or 1)
            e1.Rate = 28 * k * (1 + speedRatio)
            e2.Rate = 9 * k
            light.Brightness = (1.3 + math.sin(t * 2.6 * sp) * .45) * k
            light.Range = 14 + math.sin(t * 1.3 * sp) * 2.5
            hl.OutlineTransparency = .35 + (1 - k) * .4 + (math.sin(t * 3.1 * sp) + 1) * .08
            hl.FillTransparency = .9 - .05 * math.sin(t * 2 * sp)
        end
        function group.recolor(c1, c2)
            local seq = ColorSequence.new(c1, c2)
            e1.Color, e2.Color = seq, seq
            light.Color = c1
            hl.FillColor, hl.OutlineColor = c1, c2
        end
        function group.destroy()
            for _, o in ipairs({e1, e2, light, hl}) do pcall(function() o:Destroy() end) end
        end
        fx.motes = group
    end

    local function buildTrails(ch)
        local group = {trails = {}, objs = {}}
        local anchors = {
            {"RightHand", "Right Arm"}, {"LeftHand", "Left Arm"},
            {"RightFoot", "Right Leg"}, {"LeftFoot", "Left Leg"},
        }
        for _, names in ipairs(anchors) do
            local part = ch:FindFirstChild(names[1]) or ch:FindFirstChild(names[2])
            if part then
                local a0 = attachment(part, Vector3.new(0, -.25, -.12))
                local a1 = attachment(part, Vector3.new(0, -.25, .12))
                local tr = Instance.new("Trail")
                tr.Attachment0, tr.Attachment1 = a0, a1
                tr.Lifetime = .6
                tr.MinLength = .05
                tr.LightEmission = 1
                tr.FaceCamera = true
                tr.Transparency = NumberSequence.new({nk(0, .2), nk(.6, .7), nk(1, 1)})
                tr.WidthScale = NumberSequence.new({nk(0, 1), nk(1, 0)})
                tr.Color = ColorSequence.new(accent)
                tr.Parent = part
                group.trails[#group.trails + 1] = tr
                group.objs[#group.objs + 1] = a0
                group.objs[#group.objs + 1] = a1
                group.objs[#group.objs + 1] = tr
            end
        end
        function group.update(t, dt, cf, k)
            local moving = AM.state == "walk" or AM.state == "run" or AM.state == "jump" or AM.state == "fall"
            for _, tr in ipairs(group.trails) do
                tr.Enabled = not AM.stateReactive or moving
                tr.Lifetime = (.3 + .4 * AM.speed / 100) * k * (AM.state == "run" and 1.18 or 1)
            end
        end
        function group.recolor(c1, c2)
            for _, tr in ipairs(group.trails) do tr.Color = ColorSequence.new(c1, c2) end
        end
        function group.destroy()
            for _, o in ipairs(group.objs) do pcall(function() o:Destroy() end) end
        end
        fx.trails = group
    end

    local function spawnRipple(pos, c, big)
        local ring = mkPart(Vector3.new(.05, 1, 1), Enum.PartType.Cylinder, "AuraRipple")
        ring.Color = c
        ring.Transparency = .35
        ring.CFrame = CFrame.new(pos.X, groundY + .08, pos.Z) * CFrame.Angles(0, 0, math.rad(90))
        local grow = big and 17 or (6.5 + math.random() * 2)
        if big then ring.Transparency = .2 end
        local info = TweenInfo.new(big and 1.3 or .9, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
        TS:Create(ring, info, {Size = Vector3.new(.05, grow, grow), Transparency = 1}):Play()
        task.delay(big and 1.4 or .95, function() if ring.Parent then ring:Destroy() end end)
    end

    local function buildPillar()
        local g = {layers = {}}
        for i, d in ipairs({{14, 1.3, .78}, {14, 2.2, .88}, {14, 3.4, .94}}) do
            local p = track(mkPart(Vector3.new(d[1], d[2], d[2]), Enum.PartType.Cylinder, "AuraPillar"), "main", i)
            p.Transparency = d[3]
            g.layers[i] = {part = p, idx = addMover(p), h = d[1], d = d[2], tr = d[3]}
        end
        local em = Instance.new("ParticleEmitter")
        em.Texture = "rbxasset://textures/particles/sparkles_main.dds"
        em.Rate = 22
        em.Lifetime = NumberRange.new(1, 1.8)
        em.Speed = NumberRange.new(5, 9)
        em.EmissionDirection = Enum.NormalId.Right
        em.SpreadAngle = Vector2.new(6, 6)
        em.LightEmission = 1
        em.Size = NumberSequence.new({nk(0, .1), nk(.3, .32), nk(1, 0)})
        em.Transparency = NumberSequence.new({nk(0, 1), nk(.2, .15), nk(1, 1)})
        em.Color = ColorSequence.new(accent)
        em.Parent = g.layers[1].part
        function g.update(t, dt, cf, k)
            local sp = (AM.speed / 100) * (AM.stateSpeedMul or 1)
            local base = Vector3.new(cf.Position.X, groundY, cf.Position.Z)
            for i, l in ipairs(g.layers) do
                local pulse = (1 + math.sin(t * (1.6 + i * .5) * sp + i) * .1) * (.7 + .3 * k)
                l.part.Size = Vector3.new(l.h, l.d * pulse, l.d * pulse)
                moverCF[l.idx] = CFrame.new(base.X, base.Y + l.h / 2, base.Z) * CFrame.Angles(0, 0, math.rad(90))
                l.part.Transparency = math.clamp(l.tr - (k - 1) * .06 + math.sin(t * 2 + i) * .03, .5, .98)
            end
            em.Rate = 22 * k
        end
        function g.recolor(c1, c2) em.Color = ColorSequence.new(c1, c2) end
        function g.destroy() pcall(function() em:Destroy() end) end
        fx.pillar = g
    end

    local function buildHelix()
        local g = {pts = {}}
        for s = 1, 2 do
            for i = 1, 14 do
                local p = track(mkPart(Vector3.new(.2, .2, .2), Enum.PartType.Ball, "AuraHelix"), "light", i)
                g.pts[#g.pts + 1] = {part = p, idx = addMover(p), s = s, i = i}
            end
        end
        function g.update(t, dt, cf, k)
            local sp = (AM.speed / 100) * (AM.stateSpeedMul or 1)
            for _, h in ipairs(g.pts) do
                local u = (t * .3 * sp + h.i / 14) % 1
                local edge = math.abs(u * 2 - 1)
                local ang = u * math.pi * 4.4 + t * 2 * sp + h.s * math.pi
                local r = 1.9 + .25 * math.sin(t + h.i)
                moverCF[h.idx] = CFrame.new(cf * Vector3.new(math.cos(ang) * r, -2.6 + u * 7.4, math.sin(ang) * r))
                local sz = .24 * (1 - edge * .7) * k
                h.part.Size = Vector3.new(sz, sz, sz)
                h.part.Transparency = .1 + edge * .6
            end
        end
        fx.helix = g
    end

    local function spawnGhost(ch, c)
        if not folder or #folder:GetChildren() > 420 then return end
        for _, p in ipairs(ch:GetChildren()) do
            if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" and p.Transparency < 1 then
                local g = p:Clone()
                for _, d in ipairs(g:GetChildren()) do
                    if not d:IsA("SpecialMesh") then d:Destroy() end
                end
                g.Anchored, g.CanCollide, g.CanQuery, g.CanTouch, g.Massless, g.CastShadow = true, false, false, false, true, false
                g.Material = Enum.Material.Neon
                g.Color = c
                g.Transparency = .55
                if g:IsA("MeshPart") then g.TextureID = "" end
                g.CFrame = p.CFrame
                g.Parent = folder
                TS:Create(g, TweenInfo.new(.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Transparency = 1}):Play()
                task.delay(.6, function() if g.Parent then g:Destroy() end end)
            end
        end
    end

    function Util.auraBurst()
        if not (AM.on and folder) then return end
        local ch = lp.Character
        local root = ch and ch:FindFirstChild("HumanoidRootPart")
        if not root then return end
        for i = 1, 3 do
            task.delay((i - 1) * .16, function()
                if AM.on and folder then spawnRipple(root.Position, palette(os.clock() - t0, i), true) end
            end)
        end
        if fx.motes then fx.motes.e1:Emit(90) end
        AM.flash = 1
    end

    function AM.build.dome()
        local p = track(mkPart(Vector3.new(7, 7, 7), Enum.PartType.Ball, "AuraDome"), "main", 1)
        p.Material = Enum.Material.ForceField
        p.Transparency = .8
        local outer = track(mkPart(Vector3.new(7.8, 7.8, 7.8), Enum.PartType.Ball, "AuraDomeGlow"), "light", 2)
        outer.Material = Enum.Material.Neon
        outer.Transparency = .94
        outer.Color = accent
        local g = {idx = addMover(p), outerIdx = addMover(outer)}
        function g.update(t, dt, cf, k, speedRatio)
            local sp = (AM.speed / 100) * (AM.stateSpeedMul or 1)
            local s = 7.2 * (1 + math.sin(t * 1.7 * sp) * .04 + (speedRatio or 0) * .06) * (.9 + .1 * k)
            local shell = s * (1.09 + math.sin(t * 1.35 * sp) * .012)
            local center = CFrame.new(cf.Position + Vector3.new(0, .3, 0))
            p.Size = Vector3.new(s, s, s)
            outer.Size = Vector3.new(shell, shell, shell)
            moverCF[g.idx] = center
            moverCF[g.outerIdx] = center
            p.Transparency = math.clamp(.76 - (k - 1) * .12 - (AM.flash or 0) * .2 + math.sin(t * 2.1) * .035, .48, .94)
            outer.Transparency = math.clamp(.955 - (k - 1) * .025 - (AM.flash or 0) * .09 + math.sin(t * 1.7) * .018, .86, .985)
            outer.Color = palette(t, 2)
        end
        fx.dome = g
    end

    function AM.build.light(root)
        local l = Instance.new("PointLight")
        l.Name = "AuraMeLight"
        l.Range, l.Brightness, l.Shadows, l.Color = 19, 2.1, false, accent
        l.Parent = root
        local g = {}
        function g.update(t, dt, cf, k)
            local meter = AM.music and __AuraFix_audioMeter
            local beat = meter and meter.beat or 0
            l.Brightness = (1.4 + beat * 1.8) * k + (AM.flash or 0) * 2.5
            l.Range = 16 + 7 * k
        end
        function g.recolor(c1) l.Color = c1 end
        function g.destroy() pcall(function() l:Destroy() end) end
        fx.light = g
    end

    function AM.build.rain()
        local p = mkPart(Vector3.new(16, .4, 16), Enum.PartType.Block, "AuraRain")
        p.Transparency = 1
        local em = Instance.new("ParticleEmitter")
        em.Texture = "rbxasset://textures/particles/sparkles_main.dds"
        em.Shape = Enum.ParticleEmitterShape.Box
        em.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
        em.EmissionDirection = Enum.NormalId.Bottom
        em.Rate = 26
        em.Lifetime = NumberRange.new(1.4, 2.2)
        em.Speed = NumberRange.new(7, 11)
        em.SpreadAngle = Vector2.new(4, 4)
        em.Acceleration = Vector3.new(0, -4, 0)
        em.LightEmission = 1
        em.Size = NumberSequence.new({nk(0, .08), nk(.4, .26), nk(1, 0)})
        em.Transparency = NumberSequence.new({nk(0, 1), nk(.15, .2), nk(1, 1)})
        em.Color = ColorSequence.new(accent)
        em.Parent = p
        local g = {idx = addMover(p)}
        function g.update(t, dt, cf, k)
            moverCF[g.idx] = CFrame.new(cf.Position + Vector3.new(0, 13, 0))
            em.Rate = 26 * k * (AM.speed / 100) * (AM.stateSpeedMul or 1)
        end
        function g.recolor(c1, c2) em.Color = ColorSequence.new(c1, c2) end
        function g.destroy() pcall(function() em:Destroy() end) end
        fx.rain = g
    end

    local function rebuild()
        clearFx()
        if not AM.on then return end
        local ch = lp.Character
        local root = ch and ch:FindFirstChild("HumanoidRootPart")
        local torso = ch and (ch:FindFirstChild("UpperTorso") or ch:FindFirstChild("Torso") or root)
        if not (ch and root) then return end
        folder = Instance.new("Folder")
        folder.Name = "AuraMeFX"
        folder.Parent = workspace
        if AM.orbs then buildOrbs(root) end
        if AM.halo then buildHalo() end
        if AM.sigil then buildSigil() end
        if AM.wings then buildWings() end
        if AM.motes then buildMotes(root, torso) end
        if AM.trails then buildTrails(ch) end
        if AM.pillar then buildPillar() end
        if AM.helix then buildHelix() end
        if AM.dome then AM.build.dome() end
        if AM.light then AM.build.light(root) end
        if AM.rain then AM.build.rain() end
        fx.ripples = AM.ripples and {} or nil
    end
    Util.auraMeRebuild = rebuild

    function Util.auraMeSet(v)
        AM.on = v and true or false
        cfg.amEnabled = AM.on
        pcall(Util.saveCfg)
        rebuild()
        if AM.on then
            Util.toast("Aura.Me включена", C.good)
            task.delay(.15, Util.auraBurst)
        end
    end

    cn(lp.CharacterAdded, function(ch)
        AM.state = "idle"
        AM.statePowerMul, AM.stateSpeedMul = 1, 1
        AM.airborne, AM.fall = false, 0
        if not AM.on then return end
        task.spawn(function()
            ch:WaitForChild("HumanoidRootPart", 6)
            ch:WaitForChild("Humanoid", 6)
            task.wait(.5)
            if AM.on then rebuild() end
        end)
    end)

    local STATE_PROFILES = {
        idle = {power = .82, speed = .58}, walk = {power = .98, speed = .92},
        run = {power = 1.2, speed = 1.28}, jump = {power = 1.28, speed = 1.32},
        fall = {power = 1.08, speed = 1.08}, climb = {power = 1.02, speed = .92},
        swim = {power = 1.06, speed = .82}, seated = {power = .68, speed = .5},
    }
    local lastPos
    local function step(dt)
        if not AM.on or not folder then return end
        local ch = lp.Character
        local root = ch and ch:FindFirstChild("HumanoidRootPart")
        if not root then return end
        local hum = ch:FindFirstChildOfClass("Humanoid")
        local state = "idle"
        if hum and hum.Health > 0 then
            local humState = hum:GetState()
            local horizontalSpeed = Vector3.new(root.AssemblyLinearVelocity.X, 0, root.AssemblyLinearVelocity.Z).Magnitude
            if hum.Sit or humState == Enum.HumanoidStateType.Seated then
                state = "seated"
            elseif humState == Enum.HumanoidStateType.Swimming then
                state = "swim"
            elseif humState == Enum.HumanoidStateType.Climbing then
                state = "climb"
            elseif humState == Enum.HumanoidStateType.Jumping then
                state = "jump"
            elseif hum.FloorMaterial == Enum.Material.Air or humState == Enum.HumanoidStateType.Freefall or humState == Enum.HumanoidStateType.FallingDown then
                state = root.AssemblyLinearVelocity.Y > 1.5 and "jump" or "fall"
            elseif hum.MoveDirection.Magnitude > .05 then
                state = horizontalSpeed > math.max(17, hum.WalkSpeed * .95) and "run" or "walk"
            end
        end
        local wasState = AM.state
        if state ~= AM.state then
            AM.state = state
            if AM.stateReactive and state == "jump" and wasState ~= "fall" and wasState ~= "jump" then
                AM.flash = math.max(AM.flash or 0, .38)
                if fx.motes and fx.motes.e1 then pcall(function() fx.motes.e1:Emit(22) end) end
            end
        end
        local profile = AM.stateReactive and STATE_PROFILES[state] or nil
        local reaction = math.clamp((AM.statePower or 100) / 100, 0, 1.5)
        local powerGoal = profile and (1 + (profile.power - 1) * reaction) or 1
        local speedGoal = profile and (1 + (profile.speed - 1) * reaction) or 1
        local blend = 1 - math.exp(-dt * 5.5)
        AM.statePowerMul = (AM.statePowerMul or 1) + (powerGoal - (AM.statePowerMul or 1)) * blend
        AM.stateSpeedMul = (AM.stateSpeedMul or 1) + (speedGoal - (AM.stateSpeedMul or 1)) * blend
        local t = os.clock() - t0
        local meter = AM.music and __AuraFix_audioMeter
        local beat = meter and meter.beat or 0
        local k = AM.power / 100 * (1 + beat * .45) * (AM.statePowerMul or 1)
        AM.flash = math.max(0, (AM.flash or 0) - dt * 1.6)

        rp.FilterDescendantsInstances = {ch, folder}
        local hit = workspace:Raycast(root.Position, Vector3.new(0, -14, 0), rp)
        local gy = hit and hit.Position.Y or (root.Position.Y - 3)
        groundSmooth = groundSmooth and groundSmooth + (gy - groundSmooth) * (1 - math.exp(-dt * 14)) or gy
        groundY = groundSmooth

        local vel = root.AssemblyLinearVelocity
        local speedRatio = math.clamp(Vector3.new(vel.X, 0, vel.Z).Magnitude / 24, 0, 1)
        local cf = CFrame.new(root.Position) * (root.CFrame - root.CFrame.Position)
        local flat = CFrame.new(root.Position) * CFrame.Angles(0, math.atan2(-root.CFrame.LookVector.X, -root.CFrame.LookVector.Z), 0)

        for name, group in pairs(fx) do
            if type(group) == "table" and group.update then
                local base = (name == "wings") and cf or flat
                group.update(t, dt, base, k, speedRatio)
            end
        end

        if #movers > 0 then
            workspace:BulkMoveTo(movers, moverCF, Enum.BulkMoveMode.FireCFrameChanged)
        end

        colorT -= dt
        if colorT <= 0 then
            colorT = .05
            local c1 = palette(t, 0)
            local c2 = Util.shift(c1)
            for _, entry in ipairs(colorParts) do
                local p = entry.part
                if p.Parent then
                    local c = palette(t, entry.idx)
                    if entry.role == "light" then c = c:Lerp(WHITE, .45)
                    elseif entry.role == "wing" then c = c:Lerp(c2, (entry.idx - 1) / 10) end
                    p.Color = c
                end
            end
            for _, group in pairs(fx) do
                if type(group) == "table" and group.recolor then group.recolor(c1, c2) end
            end
        end

        if AM.landing then
            local hum = ch:FindFirstChildOfClass("Humanoid")
            local grounded = hum and hum.FloorMaterial ~= Enum.Material.Air
            if not grounded then
                AM.fall = math.min(AM.fall or 0, vel.Y)
            elseif AM.airborne then
                if (AM.fall or 0) < -28 then
                    local c = palette(t, 3)
                    for i = 1, 2 do
                        task.delay((i - 1) * .12, function()
                            if AM.on and folder then spawnRipple(root.Position, c, true) end
                        end)
                    end
                    if fx.motes then fx.motes.e1:Emit(60) end
                    AM.flash = 1
                end
                AM.fall = 0
            end
            AM.airborne = not grounded
        end

        if AM.waves then
            AM.waveT -= dt
            if AM.waveT <= 0 then
                AM.waveT = 3.2 / math.max((AM.speed / 100) * (AM.stateSpeedMul or 1), .4)
                AM.flash = 1
                spawnRipple(root.Position, palette(t, 2), true)
                if fx.motes then fx.motes.e1:Emit(24) end
            end
        end
        if AM.ghosts and speedRatio > .3 then
            ghostT -= dt
            if ghostT <= 0 then
                ghostT = .09
                spawnGhost(ch, palette(t, math.random(1, 5)))
            end
        end

        if AM.ripples and fx.ripples then
            rippleT -= dt
            local moving = speedRatio > .08 and hit ~= nil
            if rippleT <= 0 and moving then
                rippleT = .42 - speedRatio * .2
                spawnRipple(root.Position, palette(t, 1))
            end
        end
    end
    RS:BindToRenderStep("AuraMeLoop", Enum.RenderPriority.Character.Value + 5, step)

    Util.cleanups[#Util.cleanups + 1] = function()
        pcall(function() RS:UnbindFromRenderStep("AuraMeLoop") end)
        AM.on = false
        clearFx()
    end
end

do
    local Util = __AuraFixUtil
    local new = Util.new
    local kp, nk = ColorSequenceKeypoint.new, NumberSequenceKeypoint.new
    local BLACK = Color3.new(0, 0, 0)

    local RTX = {
        mode = 0, k = 1, modes = {}, fx = {}, tweens = {}, refl = {}, lights = {}, ctx = nil, t0 = os.clock(),
        opt = {letterbox = true, flare = true, sway = true, reflect = true, overlay = true, performance = cfg.rtxPerf == true},
        updateAccum = 0,
        clockCur = 12, clockTarget = 12, clockAmp = 0, clockSpeed = .05,
        vig = 0, vigTarget = 0, bars = 0, barsTarget = 0, reflToken = 0, adapt = 0,
    }
    Util.rtx = RTX

    local LIGHT_KEYS = {
        "Brightness", "Ambient", "OutdoorAmbient", "ColorShift_Top", "ColorShift_Bottom",
        "EnvironmentDiffuseScale", "EnvironmentSpecularScale", "ExposureCompensation",
        "ShadowSoftness", "FogColor", "FogEnd", "FogStart", "GeographicLatitude",
    }
    local DEFAULTS = {
        bloom = {Intensity = 0, Size = 24, Threshold = 1},
        cc = {Brightness = 0, Contrast = 0, Saturation = 0, TintColor = WHITE},
        rays = {Intensity = 0, Spread = .5},
        dof = {FarIntensity = 0, NearIntensity = 0, FocusDistance = 50, InFocusRadius = 30},
        atmo = {Density = 0, Offset = 0, Color = Color3.fromRGB(199, 199, 199), Decay = Color3.fromRGB(106, 112, 125), Glare = 0, Haze = 0},
        glow = {Intensity = 0, Size = 120, Threshold = 1.2},
    }
    local rayP = RaycastParams.new()
    rayP.FilterType = Enum.RaycastFilterType.Exclude

    local function merge(base, over)
        local o = {}
        for k, v in pairs(base) do o[k] = v end
        for k, v in pairs(over or {}) do o[k] = v end
        return o
    end
    RTX.merge = merge

    local function tweenTo(inst, props, dur)
        if not inst or not props or next(props) == nil then return end
        local ok, tween = pcall(function()
            return TS:Create(inst, TweenInfo.new(dur, EASE.Sine, DIR.InOut), props)
        end)
        if ok and tween then
            tween:Play()
        else
            for k, v in pairs(props) do pcall(function() inst[k] = v end) end
        end
    end
    RTX.tweenTo = tweenTo

    local function mkFx(class, name, props)
        local o = Instance.new(class)
        o.Name = name
        for k, v in pairs(props) do pcall(function() o[k] = v end) end
        o.Parent = Lighting
        return o
    end

    local function ensureFx()
        local fx = RTX.fx
        if not fx.bloom then fx.bloom = mkFx("BloomEffect", "AuraRTX_Bloom", DEFAULTS.bloom) end
        if not fx.cc then fx.cc = mkFx("ColorCorrectionEffect", "AuraRTX_CC", DEFAULTS.cc) end
        if not fx.glow then fx.glow = mkFx("BloomEffect", "AuraRTX_Glow", DEFAULTS.glow) end
        if not fx.flash then fx.flash = mkFx("ColorCorrectionEffect", "AuraRTX_Flash", DEFAULTS.cc) end
        if not fx.rays then fx.rays = mkFx("SunRaysEffect", "AuraRTX_Rays", DEFAULTS.rays) end
        if not fx.dof then fx.dof = mkFx("DepthOfFieldEffect", "AuraRTX_DOF", DEFAULTS.dof) end
        if not fx.atmo then
            local existing = Lighting:FindFirstChildOfClass("Atmosphere")
            if existing then
                fx.atmo, fx.atmoOwn = existing, false
                fx.atmoSnap = {Density = existing.Density, Offset = existing.Offset, Color = existing.Color, Decay = existing.Decay, Glare = existing.Glare, Haze = existing.Haze}
            else
                fx.atmo, fx.atmoOwn = mkFx("Atmosphere", "AuraRTX_Atmo", DEFAULTS.atmo), true
            end
        end
    end

    local function snapshot()
        RTX.snap = {ClockTime = Lighting.ClockTime}
        for _, key in ipairs(LIGHT_KEYS) do
            pcall(function() RTX.snap[key] = Lighting[key] end)
        end
        local terrain = workspace:FindFirstChildOfClass("Terrain")
        if terrain then
            RTX.terrainSnap = {WaterReflectance = terrain.WaterReflectance, WaterTransparency = terrain.WaterTransparency, WaterWaveSize = terrain.WaterWaveSize}
        end
    end

    local function vigEdge(sg, pos, size, anchor, rot)
        local f = new("Frame", {BackgroundColor3 = BLACK, BackgroundTransparency = 1, AnchorPoint = anchor, Position = pos, Size = size}, sg)
        new("UIGradient", {Rotation = rot, Transparency = NumberSequence.new({nk(0, 0), nk(.5, .55), nk(1, 1)})}, f)
        return f
    end

    local function buildOverlay()
        local sg = new("ScreenGui", {Name = "AuraRTXOverlay", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 4, ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, pgui)
        RTX.sg = sg
        RTX.layer = new("CanvasGroup", {Name = "ModeLayer", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}, sg)
        RTX.vigs = {
            vigEdge(sg, UDim2.fromScale(.5, 0), UDim2.fromScale(1, .32), Vector2.new(.5, 0), 90),
            vigEdge(sg, UDim2.fromScale(.5, 1), UDim2.fromScale(1, .32), Vector2.new(.5, 1), 270),
            vigEdge(sg, UDim2.fromScale(0, .5), UDim2.fromScale(.26, 1), Vector2.new(0, .5), 0),
            vigEdge(sg, UDim2.fromScale(1, .5), UDim2.fromScale(.26, 1), Vector2.new(1, .5), 180),
        }
        RTX.barTop = new("Frame", {BackgroundColor3 = BLACK, Size = UDim2.fromScale(1, 0)}, sg)
        RTX.barBot = new("Frame", {AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), BackgroundColor3 = BLACK, Size = UDim2.fromScale(1, 0)}, sg)
        RTX.flashF = new("Frame", {BackgroundColor3 = WHITE, BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 5}, sg)
    end

    function RTX.chroma(layer, a)
        for side = 1, 2 do
            local left = side == 1
            local f = new("Frame", {AnchorPoint = Vector2.new(left and 0 or 1, 0), Position = UDim2.fromScale(left and 0 or 1, 0), Size = UDim2.fromScale(.045, 1), BackgroundColor3 = left and Color3.fromRGB(255, 60, 60) or Color3.fromRGB(60, 200, 255), BackgroundTransparency = 1 - a}, layer)
            new("UIGradient", {Rotation = left and 0 or 180, Transparency = NumberSequence.new({nk(0, 0), nk(1, 1)})}, f)
        end
    end

    function RTX.circle(parent, size, pos, color, fillTr, strokeTr)
        local f = new("Frame", {AnchorPoint = Vector2.new(.5, .5), Position = pos, Size = UDim2.fromOffset(size, size), BackgroundColor3 = color, BackgroundTransparency = fillTr}, parent)
        Util.round(f, size)
        if strokeTr then Util.stroke(f, 1.2, color, strokeTr) end
        return f
    end

    function RTX.focusDistance(cam)
        rayP.FilterDescendantsInstances = {lp.Character, RTX.folder}
        local hit = workspace:Raycast(cam.CFrame.Position, cam.CFrame.LookVector * 400, rayP)
        return hit and (hit.Position - cam.CFrame.Position).Magnitude or 400
    end

    function RTX.buildFlare(parent, cfg)
        local flare = {cur = 0, ghosts = {}}
        flare.glow = RTX.circle(parent, cfg.glow or 260, UDim2.fromScale(.5, .5), cfg.color, 1)
        new("UIGradient", {Transparency = NumberSequence.new({nk(0, 0), nk(.6, .7), nk(1, 1)}), Rotation = 0}, flare.glow)
        flare.streak = new("Frame", {AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromOffset(cfg.streakW or 600, cfg.streakH or 3), BackgroundColor3 = cfg.streakColor or cfg.color, BackgroundTransparency = 1}, parent)
        new("UIGradient", {Transparency = NumberSequence.new({nk(0, 1), nk(.5, 0), nk(1, 1)})}, flare.streak)
        for i, g in ipairs(cfg.ghosts or {}) do
            local c = RTX.circle(parent, g.size, UDim2.fromScale(.5, .5), g.color or cfg.color, 1, nil)
            if g.ring then Util.stroke(c, g.ring, g.color or cfg.color, 1) end
            flare.ghosts[i] = {frame = c, ratio = g.ratio, tr = g.tr or .85, ring = g.ring}
        end
        function flare.update(dt, cam, vs, power)
            local sunDir = Lighting:GetSunDirection()
            local camPos = cam.CFrame.Position
            local p3 = cam:WorldToViewportPoint(camPos + sunDir * 900)
            local target = 0
            local sp = Vector2.new(p3.X, p3.Y)
            local center = Vector2.new(vs.X / 2, vs.Y / 2)
            if p3.Z > 0 and RTX.opt.flare then
                rayP.FilterDescendantsInstances = {lp.Character, RTX.folder}
                local hit = workspace:Raycast(camPos, sunDir * 900, rayP)
                if not hit then
                    local dn = (sp - center).Magnitude / (vs.Magnitude * .5)
                    target = math.clamp(1.3 - dn, 0, 1) * power
                end
            end
            flare.cur += (target - flare.cur) * (1 - math.exp(-dt * 6))
            local a = flare.cur
            local show = a > .01
            flare.glow.Visible, flare.streak.Visible = show, show
            for _, g in ipairs(flare.ghosts) do g.frame.Visible = show end
            if not show then return end
            flare.glow.Position = UDim2.fromOffset(sp.X, sp.Y)
            flare.glow.BackgroundTransparency = 1 - a * (cfg.glowA or .55)
            flare.streak.Position = UDim2.fromOffset(sp.X, sp.Y)
            flare.streak.BackgroundTransparency = 1 - a * (cfg.streakA or .9)
            for _, g in ipairs(flare.ghosts) do
                local p = center + (center - sp) * g.ratio
                g.frame.Position = UDim2.fromOffset(p.X, p.Y)
                g.frame.BackgroundTransparency = g.ring and 1 or (1 - (1 - g.tr) * a)
                if g.ring then
                    local st = g.frame:FindFirstChildOfClass("UIStroke")
                    if st then st.Transparency = 1 - (1 - g.tr) * a end
                end
            end
        end
        return flare
    end


    function RTX.refreshRefl(cfg)
        RTX.reflToken += 1
        local my = RTX.reflToken
        task.spawn(function()
            for part, orig in pairs(RTX.refl) do
                if part.Parent then part.Reflectance = orig end
            end
            table.clear(RTX.refl)
            if not (cfg and RTX.opt.reflect) then return end
            local n = 0
            local maxParts = math.clamp(tonumber(cfg.maxParts) or 9000, 100, 9000)
            for _, d in ipairs(workspace:GetDescendants()) do
                if my ~= RTX.reflToken then return end
                if d:IsA("BasePart") and not d:IsA("Terrain") and cfg.materials[d.Material] and d.Transparency < .95 then
                    local mdl = d:FindFirstAncestorWhichIsA("Model")
                    if not (mdl and mdl:FindFirstChildOfClass("Humanoid")) and not d:IsDescendantOf(RTX.folder or workspace.Terrain) then
                        RTX.refl[d] = d.Reflectance
                        d.Reflectance = math.max(d.Reflectance, cfg.amount * RTX.k)
                        n += 1
                        if n % 300 == 0 then task.wait() end
                        if n >= maxParts then return end
                    end
                end
            end
        end)
    end

    RTX.opt.future = not UIS.TouchEnabled
    RTX.opt.shadows, RTX.opt.glow, RTX.opt.grade, RTX.opt.haze, RTX.opt.dof = true, true, true, true, true
    RTX.opt.softglow, RTX.opt.water = true, true

    function RTX.polish(p, atmoBase)
        local k = math.min(RTX.k, 1.5)
        local q = {}
        for key, v in pairs(p) do q[key] = v end
        q.light, q.bloom, q.cc = merge({}, p.light), merge({}, p.bloom), merge({}, p.cc)
        q.dof, q.atmo = merge({}, p.dof), merge({}, p.atmo)
        if RTX.opt.shadows then
            local cur = q.light.ShadowSoftness or (RTX.snap and RTX.snap.ShadowSoftness) or .2
            q.light.ShadowSoftness = math.clamp(math.max(cur, .26 + .1 * k), 0, 1)
            q.light.EnvironmentSpecularScale = 1
            q.light.EnvironmentDiffuseScale = math.clamp(math.max(q.light.EnvironmentDiffuseScale or 0, .8), 0, 1)
        end
        if RTX.opt.glow then
            q.bloom.Intensity = (q.bloom.Intensity or 0) + .12 * k
            q.bloom.Size = math.max(q.bloom.Size or 24, 30)
            q.bloom.Threshold = math.clamp((q.bloom.Threshold or 1) - .08 * k, .5, 4)
        end
        if RTX.opt.softglow then
            q.glow = {Intensity = .16 * k, Size = 120, Threshold = math.clamp(1.15 - .1 * k, .6, 2)}
        end
        if RTX.opt.water and RTX.terrainSnap and p.terrain then
            q.terrain = merge({}, p.terrain)
            local current = q.terrain.WaterReflectance or RTX.terrainSnap.WaterReflectance or 1
            q.terrain.WaterReflectance = math.clamp(math.max(current, .65 + .2 * k), 0, 1)
            q.terrain.WaterTransparency = math.clamp(q.terrain.WaterTransparency or RTX.terrainSnap.WaterTransparency or .5, 0, 1) * .85
        end
        if RTX.opt.haze then
            q.rays = merge({}, p.rays)
            q.rays.Intensity = (q.rays.Intensity or 0) + .03 * k
        end
        if RTX.opt.grade then
            q.cc.Contrast = (q.cc.Contrast or 0) + .05 * k
            q.cc.Saturation = (q.cc.Saturation or 0) + .06 * k
        end
        if RTX.opt.haze then
            local base = q.atmo.Haze
            if base == nil then base = atmoBase and atmoBase.Haze or 0 end
            q.atmo.Haze = math.clamp(base + .7 * k, 0, 10)
        end
        if not RTX.opt.dof then
            q.dof.FarIntensity, q.dof.NearIntensity = 0, 0
        end
        return q
    end

    function RTX.setTech(on)
        
        
        if on then
            if RTX.techSnap == nil and gethiddenproperty then
                local ok, value = pcall(gethiddenproperty, Lighting, "Technology")
                if ok then RTX.techSnap = value end
            end
            if sethiddenproperty then
                local ok = pcall(sethiddenproperty, Lighting, "Technology", Enum.Technology.Future)
                RTX.techChanged = ok or RTX.techChanged == true
            end
        else
            if RTX.techChanged and RTX.techSnap ~= nil and sethiddenproperty then
                pcall(sethiddenproperty, Lighting, "Technology", RTX.techSnap)
            end
            RTX.techSnap, RTX.techChanged = nil, false
        end
    end

    local function applyProfile(dur)
        local m = RTX.modes[RTX.mode]
        if not m then return end
        local p = m.profile(RTX.k)
        local fx = RTX.fx
        local lightBase = {}
        for _, key in ipairs(LIGHT_KEYS) do lightBase[key] = RTX.snap[key] end
        local atmoBase = fx.atmoOwn and DEFAULTS.atmo or fx.atmoSnap
        p = RTX.polish(p, atmoBase)
        tweenTo(Lighting, merge(lightBase, p.light), dur)
        tweenTo(fx.bloom, merge(DEFAULTS.bloom, p.bloom), dur)
        tweenTo(fx.glow, merge(DEFAULTS.glow, p.glow), dur)
        tweenTo(fx.cc, merge(DEFAULTS.cc, p.cc), dur)
        tweenTo(fx.rays, merge(DEFAULTS.rays, p.rays), dur)
        tweenTo(fx.dof, merge(DEFAULTS.dof, p.dof), dur)
        tweenTo(fx.atmo, merge(atmoBase, p.atmo), dur)
        local terrain = workspace:FindFirstChildOfClass("Terrain")
        if terrain and RTX.terrainSnap and p.terrain then tweenTo(terrain, merge(RTX.terrainSnap, p.terrain), dur) end
        RTX.vigTarget = p.vig or .3
        RTX.barsTarget = p.bars or 0
        RTX.clockTarget = p.clock or RTX.clockCur
        RTX.clockAmp, RTX.clockSpeed = p.clockAmp or 0, p.clockSpeed or .05
        RTX.expBase = p.light and p.light.ExposureCompensation or RTX.snap.ExposureCompensation
        RTX.refreshRefl(p.refl)
    end
    RTX.applyProfile = applyProfile

    function RTX.kick(amount, dur)
        local fx = RTX.fx
        if not fx.flash then return end
        fx.flash.Brightness = amount
        tweenTo(fx.flash, {Brightness = 0}, dur)
        local mode = RTX.modes[RTX.mode]
        if RTX.flashF then
            if mode and mode.worldOnly then
                RTX.flashF.BackgroundTransparency = 1
            else
                RTX.flashF.BackgroundTransparency = 1 - amount * .8
                TS:Create(RTX.flashF, TweenInfo.new(dur, EASE.Quad, DIR.Out), {BackgroundTransparency = 1}):Play()
            end
        end
    end

    local function initMode()
        local m = RTX.modes[RTX.mode]
        RTX.ctx = m.init and m.init(RTX.layer) or {}
    end

    local function loop(dt)
        local m = RTX.modes[RTX.mode]
        local cam = workspace.CurrentCamera
        if not (m and cam and RTX.sg) then return end
        local t = os.clock() - RTX.t0
        local ka = 1 - math.exp(-dt * 2.2)
        RTX.vig += (RTX.vigTarget - RTX.vig) * ka
        local worldOnly = m.worldOnly == true
        local vTot = worldOnly and 0 or math.clamp(RTX.vig + (RTX.musicVig or 0), 0, 1)
        for _, f in ipairs(RTX.vigs) do f.BackgroundTransparency = 1 - vTot end
        local bTarget = worldOnly and 0 or RTX.barsTarget
        if bTarget > 0 then bTarget = math.min(.2, bTarget + (RTX.musicBars or 0)) end
        RTX.bars += ((RTX.opt.letterbox and bTarget or 0) - RTX.bars) * ka
        RTX.barTop.Size = UDim2.fromScale(1, RTX.bars)
        RTX.barBot.Size = UDim2.fromScale(1, RTX.bars)
        RTX.clockCur += (RTX.clockTarget - RTX.clockCur) * (1 - math.exp(-dt * 1.2))
        RTX.clockPh = (RTX.clockPh or 0) + dt * RTX.clockSpeed * (1 + (RTX.musicSpeed or 0))
        Lighting.ClockTime = (RTX.clockCur + math.sin(RTX.clockPh) * RTX.clockAmp) % 24
        RTX.layer.Visible = (not worldOnly) and RTX.opt.overlay
        local runModeUpdate, modeDt = true, dt
        if RTX.opt.performance then
            RTX.updateAccum += dt
            if RTX.updateAccum < (1/30) then
                runModeUpdate = false
            else
                modeDt, RTX.updateAccum = RTX.updateAccum, 0
            end
        else
            RTX.updateAccum = 0
        end
        if runModeUpdate and m.update then m.update(RTX.ctx, t, modeDt, cam, cam.ViewportSize) end
        local fl = RTX.ctx and RTX.ctx.flare
        RTX.adapt += ((fl and fl.cur * .45 * RTX.k or 0) - RTX.adapt) * (1 - math.exp(-dt * 1.6))
        if t > 3 and RTX.expBase then Lighting.ExposureCompensation = RTX.expBase - RTX.adapt + (RTX.musicExp or 0) end
        if RTX.opt.sway then
            local k = RTX.k * .0011
            cam.CFrame = cam.CFrame * CFrame.Angles(math.sin(t * .71) * k, math.cos(t * .53) * k, math.sin(t * .37) * k * .7)
            local sk = RTX.shake or 0
            if sk > .00005 then
                cam.CFrame = cam.CFrame * CFrame.Angles(math.noise(t * 23, 1.3) * sk, math.noise(t * 19, 7.1) * sk, math.noise(t * 29, 3.7) * sk * .6)
            end
        end
    end

    function RTX.start(idx)
        if RTX.sg then RTX.sg:Destroy() RTX.sg = nil end
        RTX.folder = nil
        snapshot()
        ensureFx()
        if RTX.opt.future then RTX.setTech(true) end
        buildOverlay()
        RTX.t0 = os.clock()
        RTX.clockPh = 0
        RTX.clockCur = Lighting.ClockTime
        RTX.clockTarget = RTX.clockCur
        RTX.mode = idx
        initMode()
        applyProfile(2.4)
        RS:BindToRenderStep("AuraRTXLoop", Enum.RenderPriority.Camera.Value + 3, loop)
    end

    function RTX.switch(idx)
        local old = RTX.modes[RTX.mode]
        if old and old.destroy then pcall(old.destroy, RTX.ctx) end
        for _, c in ipairs(RTX.layer:GetChildren()) do c:Destroy() end
        for _, l in pairs(RTX.lights) do pcall(function() l:Destroy() end) end
        table.clear(RTX.lights)
        RTX.mode = idx
        if RTX.opt.future then RTX.setTech(true) else RTX.setTech(false) end
        initMode()
        applyProfile(1.8)
    end

    function RTX.stop()
        if RTX.mode == 0 then return end
        RTX.setTech(false)
        pcall(function() RS:UnbindFromRenderStep("AuraRTXLoop") end)
        local old = RTX.modes[RTX.mode]
        if old and old.destroy then pcall(old.destroy, RTX.ctx) end
        RTX.mode = 0
        RTX.ctx = nil
        RTX.refreshRefl(nil)
        for _, l in pairs(RTX.lights) do pcall(function() l:Destroy() end) end
        table.clear(RTX.lights)
        local fx, snap = RTX.fx, RTX.snap
        local lightBack = {}
        for _, key in ipairs(LIGHT_KEYS) do lightBack[key] = snap[key] end
        lightBack.ClockTime = snap.ClockTime
        tweenTo(Lighting, lightBack, 1.6)
        for _, name in ipairs({"bloom", "glow", "cc", "rays", "dof"}) do tweenTo(fx[name], DEFAULTS[name], 1.6) end
        if fx.atmo then tweenTo(fx.atmo, fx.atmoOwn and DEFAULTS.atmo or fx.atmoSnap, 1.6) end
        local terrain = workspace:FindFirstChildOfClass("Terrain")
        if terrain and RTX.terrainSnap then tweenTo(terrain, RTX.terrainSnap, 1.6) end
        RTX.vigTarget, RTX.barsTarget = 0, 0
        local sg, vigs, top, bot = RTX.sg, RTX.vigs, RTX.barTop, RTX.barBot
        TS:Create(RTX.layer, TweenInfo.new(.8), {GroupTransparency = 1}):Play()
        for _, f in ipairs(vigs) do TS:Create(f, TweenInfo.new(1.2), {BackgroundTransparency = 1}):Play() end
        TS:Create(top, TweenInfo.new(1.2, EASE.Quint, DIR.InOut), {Size = UDim2.fromScale(1, 0)}):Play()
        TS:Create(bot, TweenInfo.new(1.2, EASE.Quint, DIR.InOut), {Size = UDim2.fromScale(1, 0)}):Play()
        task.delay(1.8, function()
            if RTX.mode ~= 0 then return end
            if sg then sg:Destroy() end
            RTX.sg = nil
            for name, o in pairs(fx) do
                if typeof(o) == "Instance" and (name ~= "atmo" or fx.atmoOwn) then pcall(function() o:Destroy() end) end
            end
            table.clear(fx)
            RTX.folder = nil
        end)
    end

    function RTX.set(idx)
        if idx ~= 0 and not RTX.modes[idx] then return end
        if idx == RTX.mode then return end
        if idx == 0 then RTX.stop()
        elseif RTX.mode == 0 then RTX.start(idx)
        else RTX.switch(idx) end
    end

    Util.cleanups = Util.cleanups or {}
    Util.cleanups[#Util.cleanups + 1] = function()
        pcall(function() RS:UnbindFromRenderStep("AuraRTXLoop") end)
        if RTX.mode ~= 0 then
            RTX.setTech(false)
            local old = RTX.modes[RTX.mode]
            if old and old.destroy then pcall(old.destroy, RTX.ctx) end
            RTX.mode = 0
            RTX.refreshRefl(nil)
            if RTX.snap then
                for key, v in pairs(RTX.snap) do pcall(function() Lighting[key] = v end) end
            end
            for _, l in pairs(RTX.lights) do pcall(function() l:Destroy() end) end
            for name, o in pairs(RTX.fx) do
                if typeof(o) == "Instance" and (name ~= "atmo" or RTX.fx.atmoOwn) then pcall(function() o:Destroy() end) end
            end
            if RTX.sg then RTX.sg:Destroy() end
            RTX.folder = nil
        end
    end
end

do -- ===== RTX режимы: кино, неон, закат, аврора, сакура =====
    local Util = __AuraFixUtil
    local RTX, new = Util.rtx, Util.new
    local nk, kp = NumberSequenceKeypoint.new, ColorSequenceKeypoint.new
    local MAT, TAU, rnd, random = Enum.Material, math.pi * 2, Random.new(), math.random
    local C3, V3 = Color3.fromRGB, Vector3.new
    local Players = game:GetService("Players")
    RTX.opt.music = true
    RTX.opt.world = cfg.rtxWorld ~= false
    local GLOSS = {[MAT.Metal] = true, [MAT.Glass] = true, [MAT.Marble] = true, [MAT.Granite] = true, [MAT.Concrete] = true,
        [MAT.SmoothPlastic] = true, [MAT.Foil] = true, [MAT.DiamondPlate] = true, [MAT.Ice] = true}
    local WET = {[MAT.Concrete] = true, [MAT.Asphalt] = true, [MAT.Plastic] = true, [MAT.SmoothPlastic] = true,
        [MAT.Metal] = true, [MAT.Glass] = true, [MAT.Brick] = true, [MAT.Pavement] = true, [MAT.Slate] = true}

    local function range(a, b) return rnd:NextNumber(a, b) end
    local function pick(t) return t[random(#t)] end
    local function light()
        return RTX.opt.performance or UIS.TouchEnabled
    end
    local function character()
        local c = Players.LocalPlayer.Character
        return c, c and c:FindFirstChild("HumanoidRootPart")
    end

    local function part(folder, props, mesh)
        local p = Instance.new("Part")
        p.Anchored, p.CanCollide, p.CanTouch, p.CanQuery, p.CastShadow = true, false, false, false, false
        p.Material = MAT.SmoothPlastic
        p.TopSurface, p.BottomSurface = Enum.SurfaceType.Smooth, Enum.SurfaceType.Smooth
        for k, v in pairs(props) do p[k] = v end
        if mesh then
            local m = Instance.new("SpecialMesh")
            m.MeshType = mesh
            m.Parent = p
        end
        p.Parent = folder
        return p
    end

    local function ground(folder, from, depth)
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        params.FilterDescendantsInstances = {folder, (character())}
        return workspace:Raycast(from, V3(0, -(depth or 200), 0), params)
    end

    -- мировой рой частиц: падение, ветер, кружение, лежание на земле
    local function swarm(ctx, count, opt)
        local list = {}
        local function reset(f, center, initial)
            local angle, dist = range(0, TAU), math.sqrt(random()) * opt.radius
            f.pos = center + V3(math.cos(angle) * dist, initial and range(-4, opt.top) or range(opt.top * .55, opt.top), math.sin(angle) * dist)
            f.speed, f.phase, f.rest = range(opt.speed[1], opt.speed[2]), range(0, TAU), 0
            f.rot = V3(range(0, TAU), range(0, TAU), range(0, TAU))
            f.spin = V3(range(-2.5, 2.5), range(-2.5, 2.5), range(-2.5, 2.5))
            local hit = opt.settle and ground(ctx.folder, f.pos, opt.top + 80)
            f.floor = hit and hit.Position.Y + .06 or center.Y - 14
            if f.pos.Y < f.floor then f.pos = V3(f.pos.X, f.floor + range(1, opt.top), f.pos.Z) end
        end
        local parts, frames = {}, {}
        local center = workspace.CurrentCamera.CFrame.Position
        for i = 1, count do
            local f = {part = opt.make(ctx.folder, i)}
            reset(f, center, true)
            f.part.CFrame = CFrame.new(f.pos)
            list[i] = f
        end
        return function(dt, clock, eye, wind, boost)
            table.clear(parts)
            table.clear(frames)
            local budget = 6
            for _, f in ipairs(list) do
                local flat = V3(f.pos.X - eye.X, 0, f.pos.Z - eye.Z).Magnitude
                if flat > opt.radius * 1.35 or f.rest > (opt.lie or 0) then
                    if budget > 0 then
                        budget -= 1
                        reset(f, eye, false)
                    end
                end
                if opt.settle and f.pos.Y <= f.floor then
                    f.rest += dt
                else
                    local sway = V3(math.sin(clock * 1.3 + f.phase), math.sin(clock * 2.1 + f.phase) * .25,
                        math.cos(clock * 1.1 + f.phase * 1.7)) * opt.sway
                    f.pos += (wind * (opt.windScale or 1) + sway - V3(0, f.speed * (boost or 1), 0)) * dt
                    f.rot += f.spin * dt
                    if not opt.settle and f.pos.Y < eye.Y - 14 then f.rest = 1e9 end
                end
                local lying = opt.settle and f.pos.Y <= f.floor
                if lying then f.pos = V3(f.pos.X, f.floor, f.pos.Z) end
                parts[#parts + 1] = f.part
                frames[#frames + 1] = CFrame.new(f.pos) * (lying and CFrame.Angles(0, f.rot.Y, 0)
                    or opt.upright and CFrame.identity or CFrame.Angles(f.rot.X, f.rot.Y, f.rot.Z))
            end
            workspace:BulkMoveTo(parts, frames, Enum.BulkMoveMode.FireCFrameChanged)
        end
    end

    -- ---------- сакура: деревья с цветущей кроной и фонарями ----------
    local PINK = {C3(255, 183, 213), C3(255, 160, 200), C3(255, 207, 228), C3(247, 137, 186), C3(255, 232, 242)}
    local BARK = {C3(74, 48, 44), C3(92, 60, 52), C3(62, 40, 40)}

    local function limb(folder, a, b, thick)
        local dir = (b - a).Unit
        local up = dir:Cross(V3(0, 0, 1))
        up = up.Magnitude > .01 and up.Unit or V3(0, 1, 0)
        return part(folder, {Shape = Enum.PartType.Cylinder, Size = V3((b - a).Magnitude + thick * .35, thick, thick),
            Color = pick(BARK), Material = MAT.Wood, CastShadow = true,
            CFrame = CFrame.fromMatrix((a + b) / 2, dir, up)})
    end

    local function blossom(folder, tree, center, size)
        for i = 1, light() and 4 or 7 do
            local offset = i == 1 and V3(0, 0, 0) or V3(range(-.55, .55), range(-.3, .45), range(-.55, .55)) * size
            local d = size * (i == 1 and 1 or range(.45, .75))
            local p = part(folder, {Shape = Enum.PartType.Ball, Size = V3(d, d, d), Color = pick(PINK),
                Transparency = i <= 2 and .08 or range(.25, .5), Material = i % 5 == 0 and MAT.Neon or MAT.Grass,
                CFrame = CFrame.new(center + offset)})
            if i % 5 == 0 then p.Transparency = .72 end
            tree.crown[#tree.crown + 1] = {part = p, base = center + offset, phase = range(0, TAU)}
        end
    end

    local function lantern(folder, tree, top)
        local pos = top - V3(0, range(2, 3.4), 0)
        limb(folder, top, pos + V3(0, .7, 0), .07)
        local body = part(folder, {Size = V3(1.1, 1.4, 1.1), Color = C3(255, 172, 120), Material = MAT.Neon,
            Transparency = .12, CFrame = CFrame.new(pos)}, Enum.MeshType.Sphere)
        for _, dy in ipairs({.72, -.72}) do
            part(folder, {Size = V3(.6, .16, .6), Color = C3(60, 28, 28), CFrame = CFrame.new(pos + V3(0, dy, 0))})
        end
        local glow = Instance.new("PointLight")
        glow.Color, glow.Range, glow.Brightness = C3(255, 160, 130), 17, 1.6
        glow.Parent = body
        tree.lamps[#tree.lamps + 1] = {light = glow, phase = range(0, TAU)}
    end

    local function growTree(root, base, scale, withLantern)
        local folder = Instance.new("Model")
        folder.Name = "Sakura"
        folder.Parent = root
        local tree = {folder = folder, crown = {}, lamps = {}}
        local lean = V3(range(-.22, .22), 1, range(-.22, .22))
        local a = base - V3(0, .5, 0)
        local thick = 2.1 * scale
        for i = 1, 3 do
            local b = a + (lean + V3(range(-.18, .18), 0, range(-.18, .18))) * (3.7 * scale)
            limb(folder, a, b, thick * (1 - (i - 1) * .2))
            a = b
        end
        for i = 1, 5 do
            local angle = i / 5 * TAU + range(-.4, .4)
            local out = V3(math.cos(angle), range(.25, .8), math.sin(angle))
            local mid = a + out * (3.6 * scale)
            local tip = mid + (out + V3(0, range(-.35, .35), 0)) * (3 * scale)
            limb(folder, a, mid, thick * .34)
            limb(folder, mid, tip, thick * .19)
            blossom(folder, tree, tip, range(4.2, 5.6) * scale)
            blossom(folder, tree, mid + V3(0, 1.4 * scale, 0), range(3, 4.2) * scale)
            if withLantern and i % 2 == 1 then lantern(folder, tree, mid) end
        end
        blossom(folder, tree, a + V3(0, 3.4 * scale, 0), 6.2 * scale)
        -- ковёр из опавших лепестков
        for _ = 1, light() and 14 or 34 do
            local angle, dist = range(0, TAU), math.sqrt(random()) * 9 * scale
            local hit = ground(root, base + V3(math.cos(angle) * dist, 6, math.sin(angle) * dist), 20)
            if hit then
                part(folder, {Size = V3(range(.45, .9), .05, range(.3, .6)), Color = pick(PINK),
                    CFrame = CFrame.new(hit.Position + V3(0, .04, 0)) * CFrame.Angles(0, range(0, TAU), 0)}, Enum.MeshType.Sphere)
            end
        end
        -- плавный «рост»
        for _, d in ipairs(folder:GetChildren()) do
            if d:IsA("BasePart") then
                local size = d.Size
                d.Size = size * .15
                TS:Create(d, TweenInfo.new(range(.8, 1.7), EASE.Back, DIR.Out), {Size = size}):Play()
            end
        end
        return tree
    end

    local function grove(ctx)
        local _, root = character()
        if not root then return end
        for _, tree in ipairs(ctx.trees) do tree.folder:Destroy() end
        table.clear(ctx.trees)
        ctx.anchor = root.Position
        local wanted, placed = light() and 6 or 11, {}
        for attempt = 1, 70 do
            if #placed >= wanted then break end
            local angle, dist = attempt * 2.399 + range(-.3, .3), range(24, 46 + attempt)
            local hit = ground(ctx.folder, ctx.anchor + V3(math.cos(angle) * dist, 45, math.sin(angle) * dist), 90)
            if hit and hit.Normal.Y > .85 and math.abs(hit.Position.Y - ctx.anchor.Y) < 22 then
                local free = true
                for _, other in ipairs(placed) do
                    if (other - hit.Position).Magnitude < 19 then free = false break end
                end
                if free then
                    placed[#placed + 1] = hit.Position
                    ctx.trees[#ctx.trees + 1] = growTree(ctx.folder, hit.Position, range(.85, 1.25), #placed % 2 == 1)
                end
            end
        end
    end

    -- ---------- общий каркас режима ----------
    local function register(index, spec)
        local M = {}
        M.profile = spec.profile
        function M.init(layer)
            local ctx = {layer = layer, clock = 0, level = 0, beat = 0, last = 0, updaters = {}, trees = {}, extra = {}}
            ctx.folder = Instance.new("Folder")
            ctx.folder.Name = "AuraRTXWorld"
            ctx.folder.Parent = workspace
            RTX.folder = ctx.folder
            local terrain = workspace:FindFirstChildOfClass("Terrain")
            if terrain and spec.clouds then
                local clouds = terrain:FindFirstChildOfClass("Clouds")
                if clouds then
                    ctx.cloudSnap = {Cover = clouds.Cover, Density = clouds.Density, Color = clouds.Color}
                else
                    clouds = Instance.new("Clouds")
                    clouds.Cover, clouds.Density = 0, 0
                    clouds.Parent = terrain
                    ctx.ownClouds = true
                end
                ctx.clouds = clouds
                RTX.tweenTo(clouds, spec.clouds, 3)
            end
            if spec.flare then ctx.flare = RTX.buildFlare(layer, spec.flare) end
            ctx.worldOn = RTX.opt.world
            if spec.init then spec.init(ctx, layer) end
            if ctx.worldOn and spec.world then
                local ok, err = pcall(spec.world, ctx)
                if not ok then warn("[AuraRTX] " .. tostring(err)) end
            end
            return ctx
        end
        function M.update(ctx, t, dt, cam, vs)
            if not ctx or not ctx.folder then return end
            dt = math.min(dt, .1)
            ctx.clock += dt
            local loud = (RTX.opt.music and sound.IsPlaying) and math.clamp(sound.PlaybackLoudness / 430, 0, 1) or 0
            if loud - ctx.last > .11 and loud > .3 then ctx.beat = 1 end
            ctx.last = loud
            ctx.level += (loud - ctx.level) * (1 - math.exp(-dt * 9))
            ctx.beat *= math.exp(-dt * 6)
            RTX.musicExp = ctx.beat * .07 * RTX.k
            RTX.musicVig = ctx.beat * .05
            -- переключатель декораций работает на лету
            if ctx.worldOn ~= RTX.opt.world then
                ctx.worldOn = RTX.opt.world
                ctx.folder:ClearAllChildren()
                table.clear(ctx.updaters)
                table.clear(ctx.trees)
                if ctx.worldOn and spec.world then pcall(spec.world, ctx) end
            end
            local eye = cam.CFrame.Position
            local gust = math.max(0, math.sin(ctx.clock * .33) * math.sin(ctx.clock * .11 + 2)) ^ 2
            local wind = V3(2.2 + gust * 11 + ctx.level * 3, 0, .8 + gust * 4)
            for _, update in ipairs(ctx.updaters) do update(dt, ctx.clock, eye, wind, 1 + ctx.beat * .6) end
            if ctx.flare then ctx.flare.update(dt, cam, vs, RTX.k) end
            if spec.update then spec.update(ctx, dt, cam, vs, eye, wind) end
        end
        function M.destroy(ctx)
            if not ctx then return end
            if ctx.folder then ctx.folder:Destroy(); ctx.folder = nil end
            for _, o in ipairs(ctx.extra) do pcall(function() o:Destroy() end) end
            if ctx.clouds then
                if ctx.ownClouds then ctx.clouds:Destroy() else RTX.tweenTo(ctx.clouds, ctx.cloudSnap, 1.5) end
            end
            RTX.musicExp, RTX.musicVig = 0, 0
        end
        RTX.modes[index] = M
    end

    local function motes(ctx, count, color, size, speed, sway, material)
        ctx.updaters[#ctx.updaters + 1] = swarm(ctx, count, {radius = 40, top = 22, speed = speed, sway = sway, windScale = .15,
            make = function(folder)
                local d = range(size * .6, size * 1.4)
                return part(folder, {Shape = Enum.PartType.Ball, Size = V3(d, d, d), Color = color,
                    Material = material or MAT.Neon, Transparency = range(.15, .55)})
            end})
    end

    local function overlayTint(layer, color, alpha, rotation)
        local f = new("Frame", {BackgroundColor3 = color, BackgroundTransparency = 1 - alpha, Size = UDim2.fromScale(1, 1)}, layer)
        new("UIGradient", {Rotation = rotation, Transparency = NumberSequence.new({nk(0, 0), nk(.5, .9), nk(1, 1)})}, f)
        return f
    end

    -- ---------- 1. КИНО ----------
    register(1, {
        profile = function(k)
            return {
                light = {Brightness = 2.6, ExposureCompensation = .1 * k, EnvironmentDiffuseScale = 1, EnvironmentSpecularScale = 1,
                    ShadowSoftness = .15, Ambient = C3(58, 68, 88), OutdoorAmbient = C3(100, 112, 134),
                    ColorShift_Top = C3(255, 220, 180), ColorShift_Bottom = C3(18, 44, 60), GeographicLatitude = 41},
                bloom = {Intensity = .55 * k, Size = 40, Threshold = 1.15},
                cc = {Brightness = 0, Contrast = .2 * k, Saturation = .1 * k, TintColor = C3(255, 244, 233)},
                rays = {Intensity = .14 * k, Spread = .6},
                dof = {FarIntensity = .24 * k, NearIntensity = .08 * k, FocusDistance = 40, InFocusRadius = 26},
                atmo = {Density = .27, Offset = .22, Color = C3(196, 208, 230), Decay = C3(88, 112, 140), Glare = .3, Haze = 1.1},
                terrain = {WaterReflectance = 1, WaterTransparency = .72},
                vig = math.clamp(.46 * k, 0, .75), bars = .105, clock = 16.2, clockAmp = .12, clockSpeed = .02,
                refl = {materials = GLOSS, amount = .15},
            }
        end,
        clouds = {Cover = .58, Density = .5, Color = C3(255, 232, 214)},
        flare = {color = C3(255, 214, 170), streakColor = C3(120, 180, 255), streakW = 1100, streakH = 2, glow = 300, streakA = .75,
            ghosts = {{size = 70, ratio = .45, color = C3(120, 200, 255), tr = .9}, {size = 150, ratio = .9, tr = .93},
                {size = 40, ratio = 1.3, color = C3(255, 150, 90), tr = .86}}},
        init = function(ctx, layer)
            overlayTint(layer, C3(255, 140, 70), .16, 40)
            overlayTint(layer, C3(30, 130, 170), .12, 220)
            ctx.grain, ctx.grainT, ctx.focus = {}, 0, 40
            for i = 1, light() and 24 or 60 do
                ctx.grain[i] = new("Frame", {Size = UDim2.fromOffset(2, 2), BackgroundTransparency = .84,
                    BackgroundColor3 = i % 2 == 0 and WHITE or Color3.new(0, 0, 0)}, layer)
            end
        end,
        world = function(ctx) motes(ctx, light() and 40 or 90, C3(255, 232, 205), .09, {-.15, .35}, .5) end,
        update = function(ctx, dt, cam)
            ctx.grainT += dt
            if ctx.grainT > .06 then
                ctx.grainT = 0
                for _, g in ipairs(ctx.grain) do g.Position = UDim2.fromScale(random(), random()) end
            end
            ctx.focus += (RTX.focusDistance(cam) - ctx.focus) * (1 - math.exp(-dt * 4))
            if ctx.clock > 3 and RTX.fx.dof then RTX.fx.dof.FocusDistance = math.clamp(ctx.focus, 8, 250) end
        end,
    })

    -- ---------- 2. НЕОН ----------
    register(2, {
        profile = function(k)
            return {
                light = {Brightness = 1.3, ExposureCompensation = .08 * k, EnvironmentDiffuseScale = .7, EnvironmentSpecularScale = 1,
                    ShadowSoftness = .3, Ambient = C3(68, 34, 108), OutdoorAmbient = C3(72, 56, 140),
                    ColorShift_Top = C3(90, 150, 255), ColorShift_Bottom = C3(255, 40, 160), GeographicLatitude = 30},
                bloom = {Intensity = 1.15 * k, Size = 46, Threshold = .9},
                cc = {Brightness = .01, Contrast = .24 * k, Saturation = .34 * k, TintColor = C3(226, 214, 255)},
                rays = {Intensity = .02, Spread = .3},
                dof = {FarIntensity = .16 * k, NearIntensity = 0, FocusDistance = 50, InFocusRadius = 45},
                atmo = {Density = .33, Offset = .1, Color = C3(96, 62, 160), Decay = C3(20, 190, 220), Glare = 0, Haze = 1.6},
                terrain = {WaterReflectance = 1, WaterTransparency = .55},
                vig = math.clamp(.55 * k, 0, .8), bars = .06, clock = .4, clockAmp = .06, clockSpeed = .02,
                refl = {materials = WET, amount = .26},
            }
        end,
        clouds = {Cover = .75, Density = .65, Color = C3(94, 52, 140)},
        init = function(ctx, layer)
            RTX.chroma(layer, .09)
            overlayTint(layer, C3(255, 30, 150), .18, 70)
            overlayTint(layer, C3(20, 210, 255), .16, 250)
            ctx.flashIn = range(7, 13)
        end,
        world = function(ctx)
            ctx.updaters[#ctx.updaters + 1] = swarm(ctx, light() and 130 or 320, {radius = 46, top = 38, speed = {52, 72}, sway = 0,
                windScale = .7, upright = true, make = function(folder, i)
                    return part(folder, {Size = V3(.035, range(1.3, 2.4), .035), Material = MAT.Neon, Transparency = .5,
                        Color = i % 7 == 0 and C3(255, 90, 200) or C3(130, 200, 255)})
                end})
            local rings, orbs = {}, {}
            for i = 1, light() and 14 or 34 do
                rings[i] = {part = part(ctx.folder, {Shape = Enum.PartType.Cylinder, Size = V3(.03, .2, .2), Material = MAT.Neon,
                    Color = i % 2 == 0 and C3(80, 230, 255) or C3(255, 70, 190), Transparency = 1}), age = random()}
            end
            for i = 1, 6 do
                local color = i % 2 == 0 and C3(30, 220, 255) or C3(255, 40, 170)
                local p = part(ctx.folder, {Shape = Enum.PartType.Ball, Size = V3(.8, .8, .8), Material = MAT.Neon, Color = color})
                local l = Instance.new("PointLight")
                l.Color, l.Range, l.Brightness, l.Parent = color, 28, 2.5, p
                orbs[i] = {part = p, light = l, angle = i / 6 * TAU}
            end
            ctx.updaters[#ctx.updaters + 1] = function(dt, clock, eye)
                local _, root = character()
                local center = root and root.Position or eye
                for _, r in ipairs(rings) do
                    r.age += dt * 1.5
                    if r.age >= 1 then
                        r.age = 0
                        local hit = ground(ctx.folder, center + V3(range(-26, 26), 12, range(-26, 26)), 40)
                        r.at = hit and hit.Position
                    end
                    if r.at then
                        local d = .3 + r.age * 3.4
                        r.part.Size = V3(.03, d, d)
                        r.part.CFrame = CFrame.new(r.at + V3(0, .05, 0)) * CFrame.Angles(0, 0, math.pi / 2)
                        r.part.Transparency = .55 + r.age * .45
                    end
                end
                for i, o in ipairs(orbs) do
                    local a = o.angle + clock * .18
                    o.part.Position = center + V3(math.cos(a) * 19, 3 + math.sin(clock + i) * 2.5, math.sin(a) * 19)
                    o.light.Brightness = 2 + ctx.beat * 4
                end
            end
        end,
        update = function(ctx, dt)
            ctx.flashIn -= dt
            if ctx.flashIn <= 0 then
                ctx.flashIn = range(8, 16)
                RTX.kick(.3, .5)
                task.delay(.13, function() if RTX.mode == 2 then RTX.kick(.18, .8) end end)
            end
        end,
    })

    -- ---------- 3. ЗАКАТ ----------
    register(3, {
        profile = function(k)
            return {
                light = {Brightness = 2.8, ExposureCompensation = .06 * k, EnvironmentDiffuseScale = 1, EnvironmentSpecularScale = 1,
                    ShadowSoftness = .22, Ambient = C3(112, 68, 70), OutdoorAmbient = C3(172, 110, 92),
                    ColorShift_Top = C3(255, 160, 80), ColorShift_Bottom = C3(90, 40, 80), GeographicLatitude = 36},
                bloom = {Intensity = .7 * k, Size = 46, Threshold = 1.15},
                cc = {Brightness = .01, Contrast = .14 * k, Saturation = .22 * k, TintColor = C3(255, 231, 212)},
                rays = {Intensity = .28 * k, Spread = .85},
                dof = {FarIntensity = .16 * k, NearIntensity = 0, FocusDistance = 55, InFocusRadius = 45},
                atmo = {Density = .34, Offset = .25, Color = C3(255, 172, 112), Decay = C3(150, 72, 108), Glare = 2.2, Haze = 1.5},
                terrain = {WaterReflectance = 1, WaterTransparency = .6},
                vig = math.clamp(.38 * k, 0, .7), bars = .06, clock = 17.55, clockAmp = .08, clockSpeed = .02,
                refl = {materials = GLOSS, amount = .14},
            }
        end,
        clouds = {Cover = .62, Density = .42, Color = C3(255, 158, 118)},
        flare = {color = C3(255, 176, 96), streakW = 900, streakH = 4, glow = 420, glowA = .6,
            ghosts = {{size = 90, ratio = .55, color = C3(255, 120, 150), tr = .9}, {size = 46, ratio = 1.1, tr = .85},
                {size = 180, ratio = 1.45, color = C3(255, 200, 120), tr = .93}}},
        init = function(ctx, layer)
            overlayTint(layer, C3(255, 120, 50), .2, 90)
            overlayTint(layer, C3(120, 50, 140), .14, 270)
        end,
        world = function(ctx)
            motes(ctx, light() and 50 or 120, C3(255, 196, 108), .12, {-.3, .25}, .8)
            ctx.updaters[#ctx.updaters + 1] = swarm(ctx, light() and 18 or 45, {radius = 45, top = 26, speed = {1.4, 2.6}, sway = 2.4,
                settle = true, lie = 5, make = function(folder)
                    return part(folder, {Size = V3(range(.5, .8), .06, range(.35, .55)),
                        Color = pick({C3(235, 120, 45), C3(250, 170, 60), C3(190, 70, 40), C3(255, 200, 90)})}, Enum.MeshType.Sphere)
                end})
            -- стаи птиц на фоне заката
            local birds = {}
            for i = 1, 11 do
                local function wing()
                    return part(ctx.folder, {Size = V3(2.4, .12, .8), Color = C3(48, 26, 36)}, Enum.MeshType.Sphere)
                end
                birds[i] = {left = wing(), right = wing(), row = math.floor(i / 2), side = i % 2 == 0 and 1 or -1, phase = range(0, 1)}
            end
            ctx.updaters[#ctx.updaters + 1] = function(_, clock, eye)
                local a = clock * .045
                local head = eye + V3(math.cos(a) * 210, 85 + math.sin(clock * .2) * 8, math.sin(a) * 210)
                local look = CFrame.lookAt(head, head + V3(-math.sin(a), 0, math.cos(a)))
                for _, b in ipairs(birds) do
                    local body = look * CFrame.new(b.side * b.row * 4.5, math.sin(clock + b.phase * 6), b.row * 5)
                    local flap = math.sin(clock * 6 + b.phase * 3) * .55
                    b.left.CFrame = body * CFrame.Angles(0, 0, -flap) * CFrame.new(-1.15, 0, 0)
                    b.right.CFrame = body * CFrame.Angles(0, 0, flap) * CFrame.new(1.15, 0, 0)
                end
            end
        end,
    })

    -- ---------- 4. АВРОРА ----------
    register(4, {
        profile = function(k)
            return {
                light = {Brightness = 1.6, ExposureCompensation = .12 * k, EnvironmentDiffuseScale = .8, EnvironmentSpecularScale = 1,
                    ShadowSoftness = .35, Ambient = C3(44, 70, 104), OutdoorAmbient = C3(62, 108, 140),
                    ColorShift_Top = C3(110, 255, 200), ColorShift_Bottom = C3(60, 40, 120), GeographicLatitude = 66},
                bloom = {Intensity = .9 * k, Size = 46, Threshold = .95},
                cc = {Brightness = .01, Contrast = .15 * k, Saturation = .2 * k, TintColor = C3(214, 240, 255)},
                rays = {Intensity = .03, Spread = .4},
                dof = {FarIntensity = .08 * k, NearIntensity = 0, FocusDistance = 60, InFocusRadius = 60},
                atmo = {Density = .26, Offset = .15, Color = C3(64, 110, 150), Decay = C3(26, 30, 74), Glare = 0, Haze = .8},
                terrain = {WaterReflectance = 1, WaterTransparency = .55},
                vig = math.clamp(.42 * k, 0, .75), bars = .05, clock = 0, clockAmp = .05, clockSpeed = .015,
                refl = {materials = WET, amount = .16},
            }
        end,
        clouds = {Cover = .25, Density = .2, Color = C3(70, 100, 140)},
        init = function(ctx, layer)
            overlayTint(layer, C3(60, 255, 180), .1, 90)
            overlayTint(layer, C3(130, 80, 255), .1, 25)
            ctx.starIn = 3
        end,
        world = function(ctx)
            ctx.updaters[#ctx.updaters + 1] = swarm(ctx, light() and 120 or 300, {radius = 48, top = 30, speed = {2, 4.5}, sway = 1.3,
                settle = true, lie = 3, windScale = .5, make = function(folder)
                    local d = range(.07, .18)
                    return part(folder, {Shape = Enum.PartType.Ball, Size = V3(d, d, d), Color = C3(232, 248, 255), Material = MAT.Neon,
                        Transparency = .25})
                end})
            local anchor = part(ctx.folder, {Size = V3(.1, .1, .1), Transparency = 1})
            local ribbons = {}
            local palette = {{C3(60, 255, 170), C3(40, 200, 255)}, {C3(90, 140, 255), C3(190, 90, 255)}, {C3(80, 255, 210), C3(255, 110, 220)}}
            for r = 1, 3 do
                local points = {}
                for i = 1, 13 do
                    local a = Instance.new("Attachment")
                    a.Parent = anchor
                    points[i] = a
                    if i > 1 then
                        for layerIndex = 1, 2 do
                            local beam = Instance.new("Beam")
                            beam.Attachment0, beam.Attachment1 = points[i - 1], a
                            beam.Width0, beam.Width1 = layerIndex * 46, layerIndex * 46
                            beam.FaceCamera, beam.LightEmission, beam.LightInfluence, beam.Segments = true, 1, 0, 8
                            beam.Color = ColorSequence.new(palette[r][1], palette[r][2])
                            local edge = (i == 2 or i == 13) and .97 or (layerIndex == 1 and .72 or .9)
                            beam.Transparency = NumberSequence.new(edge)
                            beam.Parent = anchor
                        end
                    end
                end
                ribbons[r] = points
            end
            ctx.updaters[#ctx.updaters + 1] = function(_, clock, eye)
                anchor.Position = eye
                for r, points in ipairs(ribbons) do
                    for i, a in ipairs(points) do
                        local f = (i - 7) / 6
                        local x = f * 620
                        local y = 190 + r * 42 + math.sin(clock * .32 + i * .55 + r * 2) * 36 - f * f * 45
                        local z = -330 + r * 130 + math.cos(clock * .23 + i * .42 + r) * 85
                        a.Position = V3(x, y, z)
                    end
                end
            end
        end,
        update = function(ctx, dt, _, _, eye)
            ctx.starIn -= dt
            if ctx.starIn <= 0 and ctx.worldOn then
                ctx.starIn = range(2.5, 6)
                local from = eye + V3(range(-300, 300), range(150, 260), range(-300, 300))
                local star = part(ctx.folder, {Shape = Enum.PartType.Ball, Size = V3(1.4, 1.4, 1.4), Material = MAT.Neon,
                    Color = WHITE, Position = from})
                local a, b, trail = Instance.new("Attachment"), Instance.new("Attachment"), Instance.new("Trail")
                a.Position, b.Position = V3(0, .7, 0), V3(0, -.7, 0)
                a.Parent, b.Parent = star, star
                trail.Attachment0, trail.Attachment1, trail.Lifetime = a, b, .7
                trail.LightEmission, trail.LightInfluence, trail.FaceCamera = 1, 0, true
                trail.Transparency = NumberSequence.new(0, 1)
                trail.Parent = star
                local tween = TS:Create(star, TweenInfo.new(1.3, EASE.Sine, DIR.Out),
                    {Position = from + V3(range(-220, 220), -90, range(-220, 220)), Transparency = 1})
                tween.Completed:Connect(function() star:Destroy() end)
                tween:Play()
            end
        end,
    })

    -- ---------- 5. САКУРА ----------
    register(5, {
        profile = function(k)
            return {
                light = {Brightness = 2.5, ExposureCompensation = .05 * k, EnvironmentDiffuseScale = 1, EnvironmentSpecularScale = .9,
                    ShadowSoftness = .4, Ambient = C3(128, 88, 116), OutdoorAmbient = C3(186, 138, 170),
                    ColorShift_Top = C3(255, 184, 190), ColorShift_Bottom = C3(120, 80, 150), GeographicLatitude = 35},
                bloom = {Intensity = .75 * k, Size = 40, Threshold = 1.2},
                cc = {Brightness = .015, Contrast = .09 * k, Saturation = .17 * k, TintColor = C3(255, 232, 242)},
                rays = {Intensity = .2 * k, Spread = .9},
                dof = {FarIntensity = .2 * k, NearIntensity = .05 * k, FocusDistance = 34, InFocusRadius = 34},
                atmo = {Density = .31, Offset = .3, Color = C3(255, 196, 220), Decay = C3(148, 106, 176), Glare = 1.2, Haze = 1},
                terrain = {WaterReflectance = 1, WaterTransparency = .65},
                vig = math.clamp(.26 * k, 0, .6), bars = 0, clock = 17.35, clockAmp = .1, clockSpeed = .02,
                refl = {materials = GLOSS, amount = .1},
            }
        end,
        clouds = {Cover = .6, Density = .38, Color = C3(255, 190, 214)},
        flare = {color = C3(255, 186, 206), streakW = 700, streakH = 3, glow = 380, glowA = .6,
            ghosts = {{size = 60, ratio = .5, color = C3(255, 220, 235), tr = .88}, {size = 120, ratio = 1.05, color = C3(200, 160, 255), tr = .93},
                {size = 34, ratio = 1.4, tr = .84}}},
        init = function(ctx, layer)
            overlayTint(layer, C3(255, 140, 190), .2, 50)
            overlayTint(layer, C3(170, 130, 255), .13, 235)
            -- лепестки близко к «объективу»
            ctx.near = {}
            for i = 1, light() and 7 or 16 do
                local size = random(9, 26)
                local f = new("Frame", {AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromOffset(size, size * .62),
                    BackgroundColor3 = pick(PINK), BackgroundTransparency = .18 + size / 55}, layer)
                Util.round(f, size)
                new("UIGradient", {Rotation = 35, Color = ColorSequence.new(WHITE, C3(255, 170, 205))}, f)
                ctx.near[i] = {frame = f, x = random(), y = random(), speed = .025 + size / 480, phase = range(0, TAU), size = size}
            end
        end,
        world = function(ctx)
            local function petal(folder, i)
                local s = range(.34, .62)
                return part(folder, {Size = V3(s, .045, s * .7), Color = pick(PINK), Material = i % 9 == 0 and MAT.Neon or MAT.SmoothPlastic,
                    Transparency = i % 9 == 0 and .2 or 0}, Enum.MeshType.Sphere)
            end
            ctx.updaters[#ctx.updaters + 1] = swarm(ctx, light() and 170 or 430, {radius = 46, top = 28, speed = {1.1, 3}, sway = 2.1,
                settle = true, lie = 7, make = petal})
            -- вихрь лепестков вокруг персонажа
            local vortex = {}
            for i = 1, light() and 20 or 46 do
                vortex[i] = {part = petal(ctx.folder, i), angle = range(0, TAU), radius = range(2.6, 6.5), height = range(0, 1),
                    speed = range(.5, 1.3)}
            end
            -- светлячки-духи
            motes(ctx, light() and 24 or 60, C3(255, 214, 232), .13, {-.45, .15}, 1.2)
            ctx.swirl = 0
            ctx.updaters[#ctx.updaters + 1] = function(dt, clock, eye)
                local _, root = character()
                local center = root and root.Position
                if not center then return end
                local moving = math.clamp(root.AssemblyLinearVelocity.Magnitude / 20, 0, 1)
                ctx.swirl += (math.max(moving, ctx.level * .7) - ctx.swirl) * (1 - math.exp(-dt * 2))
                for _, v in ipairs(vortex) do
                    v.angle += dt * v.speed * (1 + ctx.swirl * 2.2 + ctx.beat * 2)
                    v.height = (v.height + dt * .06 * (1 + ctx.swirl * 2)) % 1
                    local r = v.radius * (.7 + v.height * .7)
                    v.part.CFrame = CFrame.new(center + V3(math.cos(v.angle) * r, -2.8 + v.height * 9, math.sin(v.angle) * r))
                        * CFrame.Angles(clock * v.speed * 2, v.angle, v.angle * 1.7)
                    v.part.Transparency = math.clamp(math.abs(v.height - .5) * 2.4 - .25, 0, 1)
                end
            end
            grove(ctx)
            ctx.updaters[#ctx.updaters + 1] = function(_, clock, _, wind)
                local parts, frames = {}, {}
                local _, root = character()
                for _, tree in ipairs(ctx.trees) do
                    for _, c in ipairs(tree.crown) do
                        -- крона дышит на ветру
                        local s = math.sin(clock * 1.4 + c.phase) * .012 * wind.X
                        if root and (c.base - root.Position).Magnitude < 130 then
                            parts[#parts + 1] = c.part
                            frames[#frames + 1] = CFrame.new(c.base + V3(s, math.sin(clock * 1.9 + c.phase) * .08 + ctx.beat * .18, s * .4))
                        end
                    end
                    for _, l in ipairs(tree.lamps) do
                        l.light.Brightness = 1.5 + math.sin(clock * 3 + l.phase) * .25 + ctx.beat * 1.6
                    end
                end
                workspace:BulkMoveTo(parts, frames, Enum.BulkMoveMode.FireCFrameChanged)
            end
        end,
        update = function(ctx, dt, _, _, _, wind)
            for _, p in ipairs(ctx.near) do
                p.x = (p.x + dt * wind.X * .012) % 1.1
                p.y = (p.y + dt * p.speed) % 1.1
                p.frame.Position = UDim2.fromScale(p.x - .05 + math.sin(ctx.clock + p.phase) * .025, p.y - .05)
                p.frame.Rotation = (ctx.clock * 40 + p.phase * 57) % 360
                p.frame.Size = UDim2.fromOffset(p.size, p.size * (.25 + .45 * math.abs(math.sin(ctx.clock * 1.6 + p.phase))))
            end
            -- игрок ушёл далеко: сажаем новую рощу вокруг него
            local _, root = character()
            if ctx.worldOn and root and (not ctx.anchor or (root.Position - ctx.anchor).Magnitude > 75) then
                ctx.regrow = (ctx.regrow or 0) + dt
                if ctx.regrow > 1 then ctx.regrow = 0; grove(ctx) end
            end
        end,
    })
end


do
    local Util = __AuraFixUtil
    local function readNumber(key, default, minValue, maxValue)
        local value = tonumber(cfg[key])
        if value == nil then value = default end
        return math.clamp(value, minValue, maxValue)
    end
    local function makeEffect(className, name)
        local previous = Lighting:FindFirstChild(name)
        if previous then pcall(function() previous:Destroy() end) end
        local ok, object = pcall(Instance.new, className)
        if not ok or not object then return nil end
        object.Name = name
        object.Enabled = false
        object.Parent = Lighting
        return object
    end
    local Studio = {fx = {}, tweens = {}, saveToken = 0, controls = {}}
    Studio.fx.cc = makeEffect("ColorCorrectionEffect", "AuraStudioColorGrade")
    Studio.fx.bloom = makeEffect("BloomEffect", "AuraStudioBloom")
    Studio.fx.blur = makeEffect("BlurEffect", "AuraStudioBlur")
    Studio.fx.depth = makeEffect("DepthOfFieldEffect", "AuraStudioDepth")
    Studio.fx.rays = makeEffect("SunRaysEffect", "AuraStudioRays")
    local previousOverlay = pgui:FindFirstChild("AuraPostProcessingOverlay")
    if previousOverlay then pcall(function() previousOverlay:Destroy() end) end
    Studio.gui = Util.new("ScreenGui", {
        Name = "AuraPostProcessingOverlay",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 5,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }, pgui)
    local function edge(position, size, anchor, rotation)
        local frame = Util.new("Frame", {
            AnchorPoint = anchor,
            Position = position,
            Size = size,
            BackgroundColor3 = Color3.new(0, 0, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Visible = false,
            ZIndex = 1,
        }, Studio.gui)
        Util.new("UIGradient", {
            Rotation = rotation,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(.58, .58),
                NumberSequenceKeypoint.new(1, 1),
            }),
        }, frame)
        return frame
    end
    Studio.vignette = {
        edge(UDim2.fromScale(.5, 0), UDim2.fromScale(1, .34), Vector2.new(.5, 0), 90),
        edge(UDim2.fromScale(.5, 1), UDim2.fromScale(1, .34), Vector2.new(.5, 1), 270),
        edge(UDim2.fromScale(0, .5), UDim2.fromScale(.25, 1), Vector2.new(0, .5), 0),
        edge(UDim2.fromScale(1, .5), UDim2.fromScale(.25, 1), Vector2.new(1, .5), 180),
    }
    local function enabled(key, default)
        if cfg[key] == nil then return default end
        return cfg[key] == true
    end
    local function cancelTween(key)
        local active = Studio.tweens[key]
        if active then pcall(function() active:Cancel() end) end
        Studio.tweens[key] = nil
    end
    local function transition(key, object, active, target, neutral)
        if not object then return end
        cancelTween(key)
        if not active and not object.Enabled then
            for property, value in pairs(neutral) do pcall(function() object[property] = value end) end
            return
        end
        if active then object.Enabled = true end
        local ok, tween = pcall(function()
            return TS:Create(object, TweenInfo.new(.38, EASE.Quint, DIR.Out), active and target or neutral)
        end)
        if not ok or not tween then
            for property, value in pairs(active and target or neutral) do pcall(function() object[property] = value end) end
            object.Enabled = active
            return
        end
        Studio.tweens[key] = tween
        tween.Completed:Connect(function()
            if Studio.tweens[key] == tween and not active then object.Enabled = false end
            if Studio.tweens[key] == tween then Studio.tweens[key] = nil end
        end)
        tween:Play()
    end
    function Studio.saveLater()
        Studio.saveToken += 1
        local token = Studio.saveToken
        task.delay(.7, function()
            if token == Studio.saveToken and gui and gui.Parent then pcall(Util.saveCfg) end
        end)
    end
    function Studio.apply()
        local master = enabled("postfxEnabled", false)
        local strength = readNumber("postStrength", 100, 0, 150) / 100
        local saturation = math.clamp(readNumber("postSat", 0, -100, 100) / 100 * strength, -1, 1)
        local contrast = math.clamp(readNumber("postContrast", 0, -100, 100) / 100 * .65 * strength, -1, 1)
        local brightness = math.clamp(readNumber("postBright", 0, -40, 40) / 100 * .32 * strength, -.5, .5)
        local warmth = readNumber("postWarmth", 0, -100, 100) / 100 * strength
        local tint = Color3.new(1, 1, 1)
        if warmth > 0 then
            tint = tint:Lerp(Color3.fromRGB(255, 218, 184), math.clamp(warmth * .58, 0, .58))
        elseif warmth < 0 then
            tint = tint:Lerp(Color3.fromRGB(185, 215, 255), math.clamp(-warmth * .52, 0, .52))
        end
        local gradeOn = master and enabled("postGradeEnabled", true)
        transition("cc", Studio.fx.cc, gradeOn, {
            Brightness = brightness,
            Contrast = contrast,
            Saturation = saturation,
            TintColor = tint,
        }, {Brightness = 0, Contrast = 0, Saturation = 0, TintColor = Color3.new(1, 1, 1)})
        local bloomOn = master and enabled("postBloomEnabled", true)
        transition("bloom", Studio.fx.bloom, bloomOn, {
            Intensity = readNumber("postBloomIntensity", 24, 0, 100) / 100 * 1.35 * strength,
            Size = readNumber("postBloomSize", 32, 8, 56),
            Threshold = readNumber("postBloomThreshold", 100, 50, 200) / 100,
        }, {Intensity = 0, Size = 24, Threshold = 1})
        local depthOn = master and enabled("postDofEnabled", false)
        local depthAmount = readNumber("postDofAmount", 0, 0, 100) / 100 * strength
        transition("depth", Studio.fx.depth, depthOn, {
            FarIntensity = math.clamp(depthAmount * .72, 0, 1),
            NearIntensity = math.clamp(depthAmount * .16, 0, 1),
            FocusDistance = readNumber("postDofFocus", 70, 10, 350),
            InFocusRadius = readNumber("postDofRadius", 30, 5, 100),
        }, {FarIntensity = 0, NearIntensity = 0})
        local blurOn = master and enabled("postBlurEnabled", false)
        transition("blur", Studio.fx.blur, blurOn, {
            Size = readNumber("postBlurAmount", 0, 0, 100) / 100 * 10 * strength,
        }, {Size = 0})
        local raysOn = master and enabled("postRaysEnabled", false)
        transition("rays", Studio.fx.rays, raysOn, {
            Intensity = readNumber("postRaysAmount", 0, 0, 100) / 100 * .18 * strength,
            Spread = .78,
        }, {Intensity = 0, Spread = .78})
        local vignetteOn = master and enabled("postVignetteEnabled", true)
        local vignetteTransparency = 1 - readNumber("postVignetteAmount", 20, 0, 100) / 100 * .62 * strength
        Studio.vignetteToken = (Studio.vignetteToken or 0) + 1
        local vignetteToken = Studio.vignetteToken
        for _, frame in ipairs(Studio.vignette) do
            local active = vignetteOn and vignetteTransparency < .999
            if active then frame.Visible = true end
            local tween = tw(frame, {BackgroundTransparency = active and vignetteTransparency or 1}, .38, EASE.Quint, DIR.Out)
            if not active then
                tween.Completed:Connect(function()
                    if Studio.vignetteToken == vignetteToken and not (enabled("postfxEnabled", false) and enabled("postVignetteEnabled", true)) and frame.Parent then frame.Visible = false end
                end)
            end
        end
    end
    function Studio.cleanup()
        for key in pairs(Studio.tweens) do cancelTween(key) end
        for _, object in pairs(Studio.fx) do if object then pcall(function() object:Destroy() end) end end
        if Studio.gui then pcall(function() Studio.gui:Destroy() end) end
    end
    Util.postStudio = Studio
    Util.cleanups = Util.cleanups or {}
    Util.cleanups[#Util.cleanups + 1] = Studio.cleanup
end

do
    local Util = __AuraFixUtil
    local RTX, FLY, AIM, AM = Util.rtx, Util.fly, Util.aim, Util.auraMe
    local function fmtPct(v) return string.format("%d%%", v) end

    local pr = Util.page("Графика")
    Util.section(pr, "RTX РЕЖИМЫ")
    local rtxLabels = {"Кино", "Неон", "Закат", "Аврора", "Сакура"}
    local rtxFull = {"Кино RTX", "Неон RTX", "Закат RTX", "Аврора RTX", "Сакура RTX"}
    local rtxBtns, rtxCur = {}, 0
    local function rtxPaint()
        for i = 0, #rtxLabels do
            local b = rtxBtns[i]
            if b then
                TS:Create(b, TweenInfo.new(.25), {BackgroundColor3 = i == rtxCur and accent or C.card2, TextColor3 = i == rtxCur and WHITE or C.sub}):Play()
            end
        end
    end
    local function rtxPick(i)
        rtxCur = i
        RTX.set(i)
        rtxPaint()
        if i > 0 then Util.toast(T("Активен эффект: ") .. T(rtxFull[i]), C.good)
        else Util.toast("RTX выключен", C.warn) end
    end
    Util.rtxSeg = {Set = function(i) rtxPick(math.clamp((i or 1) - 1, 0, #rtxLabels)) end}
    rtxBtns[0] = Util.button(pr, "Выкл", function() rtxPick(0) end)
    rtxBtns[0].Size = UDim2.new(1, 0, 0, 30)
    rtxBtns[0].TextSize = 12
    for first = 1, #rtxLabels, 3 do
        local row = Util.row(pr, 30)
        for i = first, math.min(first + 2, #rtxLabels) do
            local b = Util.button(row, rtxLabels[i], function() rtxPick(i) end, false, UDim2.new(1 / 3, -4, 1, 0))
            b.TextSize = 11
            rtxBtns[i] = b
        end
    end
    rtxPaint()
    Util.slider(pr, "Сила RTX", 20, 150, 100, fmtPct, function(v)
        RTX.k = v / 100
        if RTX.mode ~= 0 then RTX.applyProfile(.5) end
    end, 5, "rtxK", true)
    Util.section(pr, "ДЕТАЛИ КАРТИНКИ")
    Util.toggle(pr, "Кинолента (чёрные полосы)", true, function(v) RTX.opt.letterbox = v end, "rtxBars")
    Util.toggle(pr, "Блики от солнца", true, function(v) RTX.opt.flare = v end, "rtxFlare")
    Util.toggle(pr, "Покачивание камеры", true, function(v) RTX.opt.sway = v end, "rtxSway")
    Util.toggle(pr, "Оверлей эффектов", true, function(v) RTX.opt.overlay = v end, "rtxOverlay")
    Util.toggle(pr, "Реакция на музыку", true, function(v) RTX.opt.music = v end, "rtxMusic")
    Util.toggle(pr, "Декорации в мире", true, function(v) RTX.opt.world = v end, "rtxWorld")
    Util.toggle(pr, "Лёгкая оптимизация RTX", false, function(v) RTX.opt.performance = v; RTX.updateAccum = 0 end, "rtxPerf")
    Util.toggle(pr, "Отражения материалов", true, function(v)
        RTX.opt.reflect = v
        if RTX.mode ~= 0 then RTX.applyProfile(.1) end
    end, "rtxRefl")
    Util.section(pr, "КАЧЕСТВО КАРТИНКИ")
    local function rtxOpt(key)
        return function(v)
            RTX.opt[key] = v
            if RTX.mode ~= 0 then RTX.applyProfile(.8) end
        end
    end
    Util.toggle(pr, "Future-освещение (ПК)", not UIS.TouchEnabled, function(v)
        RTX.opt.future = v
        if RTX.mode ~= 0 then RTX.setTech(v) end
    end, "rtxFuture")
    Util.toggle(pr, "Мягкие тени и небо", true, rtxOpt("shadows"), "rtxShadows")
    Util.toggle(pr, "Свечение (Bloom)", true, rtxOpt("glow"), "rtxGlow")
    Util.toggle(pr, "Мягкое сияние", true, rtxOpt("softglow"), "rtxSoftGlow")
    Util.toggle(pr, "Блеск воды", true, rtxOpt("water"), "rtxWater")
    Util.toggle(pr, "Цветокоррекция", true, rtxOpt("grade"), "rtxGrade")
    Util.toggle(pr, "Объёмная дымка", true, rtxOpt("haze"), "rtxHaze")
    Util.toggle(pr, "Глубина резкости", true, rtxOpt("dof"), "rtxDof")
    Util.section(pr, "О РЕЖИМАХ")
    local infoLines = {"Кино: тёплые и бирюзовые тона, блики, зерно и пылинки в воздухе.", "Неон: ночной дождь, круги на земле, неоновые огни и молнии.", "Закат: золотой час, листья, светящаяся пыль и стаи птиц.", "Аврора: северное сияние, снег и падающие звёзды.", "Сакура: цветущие деревья с фонарями, ковёр и вихрь лепестков."}
    local info = Util.card(pr, 12 + #infoLines * 31)
    for i, line in ipairs(infoLines) do
        Util.lbl(info, line, 11, C.sub, {Position = UDim2.fromOffset(10, 6 + (i - 1) * 31), Size = UDim2.new(1, -20, 0, 29), TextWrapped = true})
    end

    local Studio = Util.postStudio
    Util.section(pr, "СТУДИЯ ПОСТОБРАБОТКИ")
    local studioHint = Util.card(pr, 42)
    Util.lbl(studioHint, "Эффекты работают отдельным слоем и не добавляют объекты в игровой мир.", 10, C.sub, {Position = UDim2.fromOffset(10, 5), Size = UDim2.new(1, -20, 1, -10), TextWrapped = true, TextTruncate = Enum.TextTruncate.None})
    local function studioToggle(label, key, default)
        Studio.controls[key] = Util.toggle(pr, label, default, function()
            Studio.apply()
            Studio.saveLater()
        end, key)
    end
    studioToggle("Включить постобработку", "postfxEnabled", false)
    Util.section(pr, "СЛОИ ЭФФЕКТОВ")
    studioToggle("Цветокоррекция", "postGradeEnabled", true)
    studioToggle("Свечение", "postBloomEnabled", true)
    studioToggle("Глубина резкости", "postDofEnabled", false)
    studioToggle("Мягкое размытие", "postBlurEnabled", false)
    studioToggle("Солнечные лучи", "postRaysEnabled", false)
    studioToggle("Виньетка", "postVignetteEnabled", true)
    Util.section(pr, "ГОТОВЫЕ СТИЛИ")
    local studioPresets = {
        {name = "Стандарт", values = {postfxEnabled = true, postGradeEnabled = true, postBloomEnabled = true, postDofEnabled = false, postBlurEnabled = false, postRaysEnabled = false, postVignetteEnabled = true, postStrength = 100, postSat = 4, postContrast = 5, postBright = 0, postWarmth = 0, postBloomIntensity = 18, postBloomSize = 28, postBloomThreshold = 110, postDofAmount = 0, postDofFocus = 70, postDofRadius = 30, postBlurAmount = 0, postRaysAmount = 0, postVignetteAmount = 12}},
        {name = "Кино", values = {postfxEnabled = true, postGradeEnabled = true, postBloomEnabled = true, postDofEnabled = true, postBlurEnabled = false, postRaysEnabled = true, postVignetteEnabled = true, postStrength = 100, postSat = 8, postContrast = 22, postBright = -3, postWarmth = 18, postBloomIntensity = 28, postBloomSize = 38, postBloomThreshold = 95, postDofAmount = 28, postDofFocus = 65, postDofRadius = 24, postBlurAmount = 0, postRaysAmount = 18, postVignetteAmount = 28}},
        {name = "Тёплый", values = {postfxEnabled = true, postGradeEnabled = true, postBloomEnabled = true, postDofEnabled = false, postBlurEnabled = false, postRaysEnabled = false, postVignetteEnabled = true, postStrength = 100, postSat = 16, postContrast = 8, postBright = 4, postWarmth = 48, postBloomIntensity = 23, postBloomSize = 34, postBloomThreshold = 100, postDofAmount = 0, postDofFocus = 70, postDofRadius = 30, postBlurAmount = 0, postRaysAmount = 0, postVignetteAmount = 16}},
        {name = "Мечта", values = {postfxEnabled = true, postGradeEnabled = true, postBloomEnabled = true, postDofEnabled = true, postBlurEnabled = true, postRaysEnabled = false, postVignetteEnabled = true, postStrength = 95, postSat = 24, postContrast = -8, postBright = 8, postWarmth = -10, postBloomIntensity = 42, postBloomSize = 50, postBloomThreshold = 82, postDofAmount = 34, postDofFocus = 48, postDofRadius = 38, postBlurAmount = 8, postRaysAmount = 0, postVignetteAmount = 15}},
    }
    local presetRow = Util.row(pr, 32)
    for index, preset in ipairs(studioPresets) do
        local button = Util.button(presetRow, preset.name, function()
            for key, value in pairs(preset.values) do
                local control = Studio.controls[key]
                if control and control.Set then control.Set(value, false, true) else cfg[key] = value end
            end
            Studio.apply()
            Studio.saveLater()
            Util.toast(T("Стиль применён") .. ": " .. T(preset.name), C.good)
        end, false, UDim2.new(.25, -4, 1, 0))
        button.TextSize = 10
    end
    Util.section(pr, "ОБЩАЯ НАСТРОЙКА")
    local function studioSlider(key, label, minValue, maxValue, default, step, formatter)
        Studio.controls[key] = Util.slider(pr, label, minValue, maxValue, default, formatter, function()
            Studio.apply()
            Studio.saveLater()
        end, step, key)
    end
    local function pct(value) return string.format("%d%%", value) end
    local function signed(value) return string.format("%+d", value) end
    studioSlider("postStrength", "Общая интенсивность", 0, 150, 100, 5, pct)
    Util.section(pr, "ЦВЕТОКОРРЕКЦИЯ")
    studioSlider("postSat", "Насыщенность", -100, 100, 0, 2, signed)
    studioSlider("postContrast", "Контраст", -100, 100, 0, 2, signed)
    studioSlider("postBright", "Яркость", -40, 40, 0, 1, signed)
    studioSlider("postWarmth", "Теплота оттенка", -100, 100, 0, 2, signed)
    Util.section(pr, "СВЕЧЕНИЕ")
    studioSlider("postBloomIntensity", "Сила свечения", 0, 100, 18, 2, pct)
    studioSlider("postBloomSize", "Размер свечения", 8, 56, 28, 1, function(v) return tostring(v) end)
    studioSlider("postBloomThreshold", "Порог свечения", 50, 200, 110, 5, function(v) return string.format("%.2f", v / 100) end)
    Util.section(pr, "ГЛУБИНА И МЯГКОСТЬ")
    studioSlider("postDofAmount", "Сила глубины резкости", 0, 100, 0, 2, pct)
    studioSlider("postDofFocus", "Дистанция фокуса", 10, 350, 70, 5, function(v) return tostring(v) end)
    studioSlider("postDofRadius", "Зона резкости", 5, 100, 30, 1, function(v) return tostring(v) end)
    studioSlider("postBlurAmount", "Сила размытия", 0, 100, 0, 2, pct)
    Util.section(pr, "СВЕТ И КРАЯ КАДРА")
    studioSlider("postRaysAmount", "Сила солнечных лучей", 0, 100, 0, 2, pct)
    studioSlider("postVignetteAmount", "Сила виньетки", 0, 100, 20, 2, pct)
    Studio.apply()

    Util.section(pr, "ЭФФЕКТЫ ОКРУЖЕНИЯ")
    Util.toggle(pr, "Мягкое свечение", __AuraE.envOn, function(v)
        __AuraE.envOn = v
        if v and __AuraE.envPreset == 0 then
            __AuraE.envPreset = 1
            cfg.envPreset = 1
        end
        Util.applyEnvironmentPreset(__AuraE.envPreset)
    end, "envBloom")
    Util.slider(pr, "Сила свечения", 0, 100, __AuraE.envStrength, fmtPct, function(v)
        __AuraE.envStrength = v
        Util.applyEnvironmentPreset(__AuraE.envPreset)
    end, 5, "envBloomStrength")
    Util.section(pr, "ПРЕСЕТЫ ОКРУЖЕНИЯ")
    local environmentPresets = {
        "Исходный вид",
        "Кинематограф",
        "Неоновые сумерки",
        "Лавандовый сон",
        "Изумрудный туман",
        "Кристальный лёд",
        "Аврора",
        "Сакура",
    }
    for first = 1, #environmentPresets, 2 do
        local row = Util.row(pr, 30)
        local count = math.min(2, #environmentPresets - first + 1)
        for offset = 0, count - 1 do
            local index = first + offset
            local presetIndex = index - 1
            local presetName = environmentPresets[index]
            local buttonWidth = count == 1 and UDim2.new(1, 0, 1, 0) or UDim2.new(.5, -3, 1, 0)
            local button = Util.button(row, presetName, function()
                if presetIndex == 0 then
                    __AuraE.envOn = false
                    cfg.envBloom = false
                    if ctl.envBloom then ctl.envBloom.Set(false, true) end
                    Util.applyEnvironmentPreset(0)
                    Util.toast("Эффект сброшен", C.warn)
                else
                    Util.selectEnvironmentPreset(presetIndex)
                end
            end, false, buttonWidth)
            button.TextSize = 11
            __AuraE.envButtons[index] = button
        end
    end

    local NC = Util.noclip
    local int = function(v) return string.format("%d", v) end
    local modeOpts = {"Аккуратный", "Плавный", "Обычный"}
    local hitOpts = {"Голова", "Тело", "Рука", "Ноги", "Рандом"}

    local pp = Util.page("Игрок")
    Util.section(pp, "БЫСТРЫЙ ДОСТУП")
    do
    local chipCard = Util.card(pp, 46)
    local chipDefs = {
        {"Полёт", function() return FLY.on end, function() Util.flyToggle.Set(not FLY.on) end},
        {"Noclip", function() return NC.on end, function() Util.noclipToggle.Set(not NC.on) end},
        {"Aimbot", function() return AIM.on end, function() Util.aimToggle.Set(not AIM.on) end},
        {"Assist", function() return AIM.assist end, function() Util.assistToggle.Set(not AIM.assist) end},
        {"Aura", function() return AM.on end, function() Util.auraToggle.Set(not AM.on) end},
    }
    local chips = {}
    for i, d in ipairs(chipDefs) do
        local b = Util.new("TextButton", {Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = C.text, AutoButtonColor = false, BackgroundColor3 = C.card2, Position = UDim2.new((i - 1) / #chipDefs, 3, 0, 6), Size = UDim2.new(1 / #chipDefs, -6, 1, -12)}, chipCard)
        bind(b, d[1])
        Util.round(b, 8)
        local st = Util.stroke(b, 1.2, accent, .6)
        Util.acc(st, "Color")
        Util.press(b)
        cn(b.Activated, function() d[3]() end)
        chips[i] = {b = b, get = d[2], on = false}
    end
    local chipAcc = 0
    cn(RS.Heartbeat, function(dt)
        chipAcc += dt
        if chipAcc < .12 then return end
        chipAcc = 0
        for _, it in ipairs(chips) do
            local now = it.get() and true or false
            if now ~= it.on then
                it.on = now
                tw(it.b, {BackgroundColor3 = now and accent or C.card2, TextColor3 = now and WHITE or C.text}, .25)
            elseif now then
                it.b.BackgroundColor3 = accent
            end
        end
    end)
    end

    Util.section(pp, "ПОЛЁТ")
    Util.flyToggle = Util.toggle(pp, "Полёт", false, function(v) Util.flySet(v) end)
    Util.slider(pp, "Скорость полёта", 10, 300, 60, int, function(v) FLY.speed = v end, 1, "flySpeed")
    Util.slider(pp, "Плавность разгона", 1, 20, 8, int, function(v) FLY.smooth = v end, 1, "flySmooth")
    Util.slider(pp, "Скорость вверх/вниз", 20, 150, 80, fmtPct, function(v) FLY.vmul = v / 100 end, 5, "flyVert")
    Util.toggle(pp, "Наклон тела в полёте", true, function(v) FLY.tiltOn = v end, "flyTilt")
    Util.section(pp, "ДВИЖЕНИЕ")
    Util.noclipToggle = Util.toggle(pp, "Noclip", false, function(v) Util.noclipSet(v) end)
    Util.section(pp, "КАМЕРА")
Util.slider(pp,
    "Поле зрения",
    50,
    120,
    70,
    function(v) return string.format("%.0f°",
    v) end,
    function(v) fovT = v; fovOn = true end,
    1,
    "fov")

    local pc = Util.page("Бой")
    Util.section(pc, "AIMBOT")
    Util.aimToggle = Util.toggle(pc, "Aimbot", false, function(v) AIM.on = v end)
    Util.toggle(pc, "Aimbot по зажатой ПКМ", true, function(v) AIM.hold = v end, "aimHold")
    local aimInfo = Util.card(pc, 28)
    Util.lbl(aimInfo, "Моментальная наводка в голову", 11, C.sub, {Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -20, 1, 0)})

    Util.section(pc, "AIM ASSIST")
    Util.assistToggle = Util.toggle(pc, "Aim Assist", false, function(v) AIM.assist = v end)
    Util.segment(pc, "Сила помощи", modeOpts, function(i) AIM.amode = i end, 1, "assistMode")
    Util.segment(pc, "Куда помогать", hitOpts, function(i) AIM.apart = i end, 1, "assistPart")

    Util.section(pc, "FOV (ОБЩИЙ)")
    Util.slider(pc, "Радиус FOV", 30, 400, 140, function(v) return string.format("%d px", v) end, function(v) AIM.fov = v end, 5, "aimFov")
    Util.toggle(pc, "Показывать круг FOV", true, function(v) AIM.showFov = v end, "aimShowFov")

    Util.section(pc, "ЦЕЛЬ")
    Util.slider(pc, "Дальность цели", 50, 1000, 400, function(v) return string.format("%d %s", v, T("ст.")) end, function(v) AIM.range = v end, 10, "aimRange")
    Util.toggle(pc, "Проверка стен", true, function(v) AIM.wall = v end, "aimWall")
    Util.toggle(pc, "Проверка команды", false, function(v) AIM.team = v end, "aimTeam")
    Util.toggle(pc, "Показывать метку цели", true, function(v) AIM.showLabel = v end, "aimShowLabel")

    Util.section(pc, "УПРАВЛЕНИЕ")
    local combatHelp = Util.card(pc, 30)
    Util.lbl(combatHelp, "Клавиши: Настройки → Бинды", 11, C.sub, {Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -20, 1, 0)})

    local pa = Util.page("Графика")
    local function rebuild() if AM.on then Util.auraMeRebuild() end end
    Util.section(pa, "AURA.ME")
    Util.auraToggle = Util.toggle(pa, "Aura.Me", false, function(v) Util.auraMeSet(v) end, "amEnabled")
    Util.slider(pa, "Интенсивность", 20, 200, 100, fmtPct, function(v) AM.power = v; pcall(Util.saveCfg) end, 5, "amPower", true)
    Util.slider(pa, "Скорость эффектов", 40, 250, 100, fmtPct, function(v) AM.speed = v; pcall(Util.saveCfg) end, 5, "amSpeed", true)
    Util.slider(pa, "Количество орбов", 2, 8, 5, int, function(v) AM.orbCount = v; rebuild(); pcall(Util.saveCfg) end, 1, "amOrbCount", true)
    Util.segment(pa, "Цвет эффектов", {"Акцент", "Градиент", "Радуга", "Огонь", "Лёд"}, function(i) AM.colorMode = i; pcall(Util.saveCfg) end, 1, "amColor")

    Util.section(pa, "ЭЛЕМЕНТЫ")
    Util.toggle(pa, "Орбы с лучами", true, function(v) AM.orbs = v; rebuild(); pcall(Util.saveCfg) end, "amOrbs")
    Util.toggle(pa, "Молнии между орбами", true, function(v) AM.arcs = v; rebuild(); pcall(Util.saveCfg) end, "amArcs")
    Util.toggle(pa, "Столб света", true, function(v) AM.pillar = v; rebuild(); pcall(Util.saveCfg) end, "amPillar")
    Util.toggle(pa, "Двойная спираль", true, function(v) AM.helix = v; rebuild(); pcall(Util.saveCfg) end, "amHelix")
    Util.toggle(pa, "Нимб", true, function(v) AM.halo = v; rebuild(); pcall(Util.saveCfg) end, "amHalo")
    Util.toggle(pa, "Магический круг", true, function(v) AM.sigil = v; rebuild(); pcall(Util.saveCfg) end, "amSigil")
    Util.toggle(pa, "Крылья света", true, function(v) AM.wings = v; rebuild(); pcall(Util.saveCfg) end, "amWings")
    Util.toggle(pa, "Частицы и свечение", true, function(v) AM.motes = v; rebuild(); pcall(Util.saveCfg) end, "amMotes")
    Util.toggle(pa, "Энергетический купол", true, function(v) AM.dome = v; rebuild(); pcall(Util.saveCfg) end, "amDome")
    Util.toggle(pa, "Подсветка окружения", true, function(v) AM.light = v; rebuild(); pcall(Util.saveCfg) end, "amLight")
    Util.toggle(pa, "Звёздный дождь", true, function(v) AM.rain = v; rebuild(); pcall(Util.saveCfg) end, "amRain")

    Util.section(pa, "ДЕТАЛИ")
    Util.toggle(pa, "Остаточные образы", true, function(v) AM.ghosts = v; pcall(Util.saveCfg) end, "amGhosts")
    Util.toggle(pa, "Волны импульса", true, function(v) AM.waves = v; pcall(Util.saveCfg) end, "amWaves")
    Util.toggle(pa, "Реакция на музыку", true, function(v) AM.music = v; pcall(Util.saveCfg) end, "amMusic")
    Util.toggle(pa, "Ударная волна при приземлении", true, function(v) AM.landing = v; pcall(Util.saveCfg) end, "amLanding")
    Util.toggle(pa, "Следы рук и ног", true, function(v) AM.trails = v; rebuild(); pcall(Util.saveCfg) end, "amTrails")
    Util.toggle(pa, "Рябь от шагов", true, function(v) AM.ripples = v; rebuild(); pcall(Util.saveCfg) end, "amRipples")
    Util.section(pa, T("РЕАКЦИЯ НА СОСТОЯНИЕ"))
    Util.toggle(pa, T("Адаптация к движениям"), true, function(v) AM.stateReactive = v; cfg.amStateReactive = v; pcall(Util.saveCfg) end, "amStateReactive")
    Util.slider(pa, T("Сила реакции"), 0, 150, 100, fmtPct, function(v) AM.statePower = v; cfg.amStatePower = v; pcall(Util.saveCfg) end, 5, "amStatePower", true)
    Util.section(pp, "ПОДСКАЗКИ УПРАВЛЕНИЯ")
    local help = Util.card(pp, 50)
    Util.lbl(help, "ПК: клавиши в Настройки → Бинды", 11, C.sub, {Position = UDim2.fromOffset(10, 6), Size = UDim2.new(1, -20, 0, 18)})
    Util.lbl(help, "Телефон: ▲ ▼ появляются справа во время полёта", 11, C.sub, {Position = UDim2.fromOffset(10, 26), Size = UDim2.new(1, -20, 0, 18)})

end

do
    local Util = __AuraFixUtil
    local ps = __AuraFix_ps
    local KC, UT = Enum.KeyCode, Enum.UserInputType
    local ROWS = {
        {"fly", "Полёт"}, {"noclip", "Noclip"}, {"aimbot", "Aimbot"}, {"assist", "Aim Assist"}, {"aura", "Aura.Me"},
        {"rtx", "Следующий режим RTX"}, {"esp", "ESP вкл/выкл"}, {"nextpart", "Следующая цель попадания"},
        {"up", "Полёт вверх"}, {"down", "Полёт вниз"}, {"hold", "Aimbot по удержанию"}, {"menu", "Открыть/закрыть меню"},
    }

    local function keyName(b)
        if not b then return T("Нет") end
        if b[1] == "M" then
            return b[2] == UT.MouseButton2 and "M2" or (b[2] == UT.MouseButton3 and "M3" or b[2].Name)
        end
        local s = UIS:GetStringForKeyCode(b[2])
        if s and s ~= "" and #s <= 2 then return string.upper(s) end
        return b[2].Name
    end

    local head, headStroke = Util.card(ps, 38)
    Util.lbl(head, "БИНДЫ", 13, C.text, {Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -60, 1, 0), Font = Enum.Font.GothamBold})
    local hit = Util.new("TextButton", {Text = "", BackgroundTransparency = 1, AutoButtonColor = false, Size = UDim2.new(1, -48, 1, 0)}, head)
    local arrow = Util.new("TextButton", {Text = "↓", Font = Enum.Font.GothamBlack, TextSize = 18, TextColor3 = WHITE, AutoButtonColor = false, BackgroundColor3 = C.card2, AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, -8, .5, 0), Size = UDim2.fromOffset(32, 26)}, head)
    Util.round(arrow, 8)
    Util.press(arrow)
    local arrowStroke = Util.stroke(arrow, 1.5, accent, .55)
    Util.acc(arrowStroke, "Color")

    local body = Util.new("Frame", {Name = "BindBody", BackgroundTransparency = 1, ClipsDescendants = true, Size = UDim2.new(1, 0, 0, 0)}, ps)
    local inner = Util.new("Frame", {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, 0, 0, 0)}, body)
    local layout = Util.new("UIListLayout", {Padding = UDim.new(0, 5)}, inner)
    Util.new("UIPadding", {PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 4)}, inner)

    local hint = Util.card(inner, 40)
    Util.lbl(hint, "Нажми на кнопку, затем на клавишу. Backspace снимает бинд, Esc отменяет.", 10, C.sub, {Position = UDim2.fromOffset(10, 3), Size = UDim2.new(1, -20, 1, -6), TextWrapped = true, TextTruncate = Enum.TextTruncate.None})

    local rowBtns, current, curBtn, curStroke = {}, nil, nil, nil
    local function refresh()
        for id, b in pairs(rowBtns) do
            if current ~= id then b.Text = keyName(Util.binds[id]) end
        end
    end
    trReg[#trReg + 1] = refresh

    local function stopListen()
        if curBtn then
            tw(curStroke, {Transparency = 1}, .2)
            tw(curBtn, {BackgroundColor3 = C.card2}, .2)
        end
        current, curBtn, curStroke = nil, nil, nil
        task.defer(function() if not current then Util.listening = false end end)
        refresh()
    end

    local function startListen(id, b, bs)
        if current then stopListen() end
        current, curBtn, curStroke = id, b, bs
        Util.listening = true
        b.Text = T("Нажмите клавишу...")
        tw(bs, {Transparency = .1}, .2)
        tw(b, {BackgroundColor3 = C.card3}, .2)
    end

    for _, r in ipairs(ROWS) do
        local f = Util.card(inner, 32)
        f.Name = "Bind_" .. r[1]
        Util.lbl(f, r[2], 12, nil, {Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -118, 1, 0)})
        local b = Util.new("TextButton", {Text = "", Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = C.text, AutoButtonColor = false, BackgroundColor3 = C.card2, AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, -8, .5, 0), Size = UDim2.fromOffset(98, 22)}, f)
        Util.round(b, 6)
        Util.press(b, true)
        local bs = Util.stroke(b, 1.2, accent, 1)
        rowBtns[r[1]] = b
        cn(b.Activated, function() startListen(r[1], b, bs) end)
    end

    Util.button(inner, "Сбросить бинды", function()
        stopListen()
        Util.binds = {}
        for id, def in pairs(Util.defaultBinds) do Util.binds[id] = {def[1], def[2]} end
        cfg.binds = {}
        pcall(Util.saveCfg)
        refresh()
        Util.toast("Бинды сброшены", C.good)
    end)
    refresh()

    cn(UIS.InputBegan, function(i)
        if not current then return end
        local id, ut = current, i.UserInputType
        if ut == UT.Keyboard and i.KeyCode ~= KC.Unknown then
            if i.KeyCode == KC.Escape then stopListen() return end
            if i.KeyCode == KC.Backspace or i.KeyCode == KC.Delete then
                Util.setBind(id, nil)
            else
                Util.setBind(id, {"K", i.KeyCode})
            end
            stopListen()
        elseif ut == UT.MouseButton2 or ut == UT.MouseButton3 then
            Util.setBind(id, {"M", ut})
            stopListen()
        elseif ut == UT.Gamepad1 and i.KeyCode ~= KC.Unknown and not tostring(i.KeyCode):find("Thumbstick") then
            Util.setBind(id, {"K", i.KeyCode})
            stopListen()
        end
    end)

    local open, tok = false, 0
    local function setOpen(v)
        if open == v then return end
        open = v
        tok += 1
        local my = tok
        if not v then stopListen() end
        tw(arrow, {Rotation = v and 180 or 0}, .55, EASE.Back)
        tw(headStroke, {Transparency = v and .25 or .93}, .35)
        local n = 0
        for _, c in ipairs(inner:GetChildren()) do
            if c:IsA("GuiObject") then
                n += 1
                local sc = c:FindFirstChild("Pop") or Util.new("UIScale", {Name = "Pop"}, c)
                if v then
                    sc.Scale = .86
                    task.delay(.08 + n * .035, function()
                        if c.Parent and open and my == tok then tw(sc, {Scale = 1}, .5, EASE.Back) end
                    end)
                else
                    tw(sc, {Scale = .9}, .2)
                end
            end
        end
        if v then
            tw(body, {Size = UDim2.new(1, 0, 0, layout.AbsoluteContentSize.Y + 6)}, .6, EASE.Quint)
            task.delay(.95, function()
                if not (open and my == tok) then return end
                local maxY = math.max(0, ps.AbsoluteCanvasSize.Y - ps.AbsoluteWindowSize.Y)
                TS:Create(ps, TweenInfo.new(.5, EASE.Quint, DIR.Out), {CanvasPosition = Vector2.new(0, maxY)}):Play()
            end)
        else
            tw(body, {Size = UDim2.new(1, 0, 0, 0)}, .5, EASE.Quart, DIR.InOut)
        end
    end
    cn(arrow.Activated, function() setOpen(not open) end)
    cn(hit.Activated, function() setOpen(not open) end)
end

__AuraFixUtil.button(__AuraFix_ps, "Выгрузить меню", function() __AuraFixUtil.setOpen(false); task.delay(.4, __AuraFixUtil.unload) end)

__AuraFix_tabBtns, __AuraFix_cur, __AuraFix_tok = {}, nil, nil
__AuraFix_tabGlyphObjects = {}
__AuraFix_tabIconScale = {}
__AuraFix_visibleOrder = order
__AuraFix_ind = __AuraFixUtil.new("Frame",
    {Size = UDim2.new(1, 0, 0, __AuraFixUtil.TAB_H),
    BackgroundTransparency = .8},
    side)
__AuraFixUtil.round(__AuraFix_ind,
    8); __AuraFixUtil.acc(__AuraFix_ind,
    "BackgroundColor3")
__AuraFix_ibar = __AuraFixUtil.new("Frame",
    {Size = UDim2.new(0,
    3,
    .6,
    0),
    AnchorPoint = Vector2.new(0,
    .5),
    Position = UDim2.new(0,
    4,
    .5,
    0)},
    __AuraFix_ind)
__AuraFixUtil.round(__AuraFix_ibar,
    2); __AuraFixUtil.acc(__AuraFix_ibar,
    "BackgroundColor3")

function __AuraFix_popIn(name)
	local n = 0
	for _, c in ipairs(pages[name]:GetChildren()) do
		if c:IsA("GuiObject") and c.Visible then
			n += 1
			if n > 12 then break end
			local sc = c:FindFirstChild("Pop") or __AuraFixUtil.new("UIScale", {Name = "Pop"}, c)
			sc.Scale = .92
			task.delay(n * .02, function() if c.Parent and pages[name].Visible then tw(sc, {Scale = 1}, .5, EASE.Back) end end)
		end
	end
end

function __AuraFix_selectTab(name, instant)
	if __AuraFix_cur == name then return end
    local visibleOrder = __AuraFix_visibleOrder or order
	local prevIdx = __AuraFix_cur and table.find(visibleOrder, __AuraFix_cur) or 1
	local newIdx = table.find(visibleOrder, name)
    if not newIdx or not pages[name] then return end
	local dirY = newIdx >= prevIdx and 1 or -1
	__AuraFix_cur = name
	local my = {}
	__AuraFix_tok = my
	for n, b in pairs(__AuraFix_tabBtns) do tw(b, {TextColor3 = n == name and C.text or C.sub}, .25) end
	for n, g in pairs(__AuraFix_tabGlyphObjects) do tw(g, {TextColor3 = n == name and accent or C.sub}, .25) end
	for n, s in pairs(__AuraFix_tabIconScale) do tw(s, {Scale = n == name and 1.15 or 1}, .35, EASE.Back) end
	tw(__AuraFix_ind, {Position = UDim2.fromOffset(0, (newIdx - 1) * __AuraFixUtil.TAB_STEP)}, .45, EASE.Back)
	local function swap() for n, p in pairs(pages) do p.Visible = (__AuraFixUtil.PAGE_ALIAS[n] or n) == name end end
	if instant then swap(); __AuraFix_popIn(name) return end
	task.spawn(function()
		tw(content, {GroupTransparency = 1, Position = CPOS + UDim2.fromOffset(0, -8 * dirY)}, .16, EASE.Quad, DIR.In).Completed:Wait()
		if __AuraFix_tok ~= my then return end
		swap()
		content.Position = CPOS + UDim2.fromOffset(0, 12 * dirY)
		__AuraFix_popIn(name)
		tw(content, {GroupTransparency = 0, Position = CPOS}, .4, EASE.Quint)
	end)
end

for i, name in ipairs(order) do
	local b = __AuraFixUtil.new("TextButton",
	    {Text = "",
	    BackgroundTransparency = 1,
	    AutoButtonColor = false,
	    Position = UDim2.fromOffset(0, (i - 1) * __AuraFixUtil.TAB_STEP),
	    Size = UDim2.new(1, 0, 0, __AuraFixUtil.TAB_H)},
	    side)
    local label = __AuraFixUtil.new("TextLabel", {
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        TextColor3 = C.sub,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextWrapped = false,
        Position = UDim2.fromOffset(40, 0),
        Size = UDim2.new(1, -44, 1, 0),
        ZIndex = 3,
    }, b)
    bind(label, name)
	local glyph = __AuraFixUtil.new("TextLabel",
	    {BackgroundTransparency = 1,
	    Font = Enum.Font.GothamBold,
	    TextSize = 15,
	    TextColor3 = C.sub,
	    Text = "",
	    AnchorPoint = Vector2.new(0, .5),
	    Position = UDim2.new(0, 8, .5, 0),
	    Size = UDim2.fromOffset(18, 18),
	    TextXAlignment = Enum.TextXAlignment.Center,
	    TextYAlignment = Enum.TextYAlignment.Center,
        ZIndex = 4},
	    b)
	__AuraFixUtil.acc(glyph,
	    "TextColor3",
	    function() return __AuraFix_cur == name and accent or C.sub end)
	__AuraFix_tabBtns[name] = label
    __AuraFix_tabGlyphObjects[name] = glyph
    __AuraFix_tabIconScale[name] = __AuraFixUtil.buildIcon(glyph, name)
	cn(b.Activated,
	    function()
        if __AuraFixUtil.playUiSound then __AuraFixUtil.playUiSound("tab") end
        __AuraFix_selectTab(name)
    end)
	cn(b.MouseEnter,
	    function()
        if __AuraFixUtil.playUiSound then __AuraFixUtil.playUiSound("hover") end
		if __AuraFix_cur ~= name then
			tw(label,
			    {TextColor3 = C.text:Lerp(C.sub,
			    .45)},
			    .2)
			tw(glyph,
			    {TextColor3 = accent},
			    .2)
		end
	end)
	cn(b.MouseLeave,
	    function()
		tw(label,
		    {TextColor3 = __AuraFix_cur == name and C.text or C.sub},
		    .25)
		tw(glyph,
		    {TextColor3 = __AuraFix_cur == name and accent or C.sub},
		    .25)
	end)
end

;(function()

cn(sound.Stopped, function()
    if spectrumSource then pcall(function() spectrumSource:Stop() end) end
end)
cn(sound.Ended,
    function()
	if sound.Looped then return end
	endedF = true
	if queueAutoPlay and #queueItems > 0 then
		task.delay(.15,
		    function()
			if not sound.IsPlaying and #queueItems > 0 and gui.Parent then
				local nextItem = table.remove(queueItems,
				    1)
				__AuraFix_renderQueue()
				if nextItem.path then
					play(nextItem.path, "file", nextItem.title, nextItem.artist, nextItem.info)
				else
					box.Text = nextItem.id
					play(nextItem.id)
				end
			end
		end)
	end
end)
cn(UIS.InputBegan,
    function(i,
    gp)
	if not gp and not __AuraFixUtil.listening and __AuraFixUtil.isBind("menu", i) then __AuraFixUtil.setOpen(not opened) end
end)

__AuraFix_spinV = 0
RS:BindToRenderStep("AuraMenuLoop",
    Enum.RenderPriority.Camera.Value + 1,
    function(dt)
	local t = os.clock()
	if rainbow then
		hue = (hue + dt * .2) % 1
		accent = Color3.fromHSV(hue,
		    .65,
		    1)
		for _, f in ipairs(reg) do f(true) end
	end
	if fovOn then
		local c = workspace.CurrentCamera
		if c then c.FieldOfView += (fovT - c.FieldOfView) * math.min(1,
		    dt * 8) end
	end
	if (espAny or espWas) then __AuraFixUtil.updateESP(t) end
	espWas = espAny
	if V.fps then
		fpsA += dt; fpsN += 1
		if fpsA >= .4 then
			local f = math.floor(fpsN / fpsA + .5)
			fpsA,
			    fpsN = 0,
			    0
			local ok, ping = pcall(function() return Stats.Network.ServerStatsItem["Data Ping"]:GetValue() end)
			local statusColor = f >= 50 and C.good or (f >= 30 and Color3.fromRGB(255,
			    190,
			    70) or C.bad)
			fpsL.Text = f .. " FPS · " .. (ok and math.floor(ping + .5) .. " ms" or "-- ms")
			tw(fpsD,
			    {BackgroundColor3 = statusColor,
			    Size = UDim2.fromOffset(9,
			    9)},
			    .12,
			    EASE.Sine)
		task.delay(.13,
		    function() if fpsD.Parent then tw(fpsD,
		    {Size = UDim2.fromOffset(8,
		    8)},
		    .22,
		    EASE.Back) end end)
			tw(fpsStroke,
			    {Color = statusColor,
			    Transparency = .23},
			    .18,
			    EASE.Sine)
			fpsS.Scale = 1.035
			tw(fpsS,
			    {Scale = 1},
			    .25,
			    EASE.Back,
			    DIR.Out)
			tw(fpsAura,
			    {BackgroundColor3 = statusColor},
			    .24,
			    EASE.Sine)
		end
	end

    local playing = sound.IsPlaying
    if cfg.trackMemory ~= false and trackOK and (playing or sound.IsPaused) then
        trackMemoryClock += dt
        if trackMemoryClock >= 4 and rememberedTrack then
            trackMemoryClock = 0
            rememberedTrack.position = math.max(0, sound.TimePosition)
            cfg.lastTrack = rememberedTrack
            __AuraFixUtil.saveCfg()
        end
    else
        trackMemoryClock = 0
    end
    local rawLoud = playing and math.clamp(sound.PlaybackLoudness / 420, 0, 1) or 0
    __AuraFix_audioMeter = __AuraFix_audioMeter or {prev = 0, low = 0, mid = 0, high = 0, beat = 0, flux = 0, beatTimes = {}, lastBeat = 0, lastLow = 0, spectrumClock = 0, bpm = nil}
    local meter = __AuraFix_audioMeter
    meter.syncClock = meter.syncClock or 0
    meter.beatTimes = meter.beatTimes or {}
    meter.lastBeat = meter.lastBeat or 0
    meter.lastLow = meter.lastLow or 0
    meter.spectrumClock = meter.spectrumClock or 0
    local hasSpectrum = false
    local spectrumLow, spectrumMid, spectrumHigh = rawLoud, rawLoud, rawLoud
    meter.syncClock += dt
    if spectrumSource and spectrumSource.Parent and meter.syncClock >= .12 then
        meter.syncClock = 0
        if playing then
            pcall(function()
                if not spectrumSource.IsPlaying then
                    spectrumSource.TimePosition = math.clamp(sound.TimePosition, 0, math.max(0, spectrumSource.TimeLength - .05))
                    spectrumSource:Play()
                elseif math.abs(spectrumSource.TimePosition - sound.TimePosition) > .14 then
                    spectrumSource.TimePosition = math.clamp(sound.TimePosition, 0, math.max(0, spectrumSource.TimeLength - .05))
                end
            end)
        elseif spectrumSource.IsPlaying then
            pcall(function() spectrumSource:Stop() end)
        end
    end
    if playing and spectrumAnalyzer and audioAnalysis.realSpectrum then
        meter.spectrumClock += dt
        if meter.spectrumClock >= .012 then
            meter.spectrumClock = 0
            local okSpectrum, bins = pcall(function() return spectrumAnalyzer:GetSpectrum() end)
            if okSpectrum and type(bins) == 'table' and #bins > 8 then
                local function band(minHz, maxHz)
                    local first = math.max(1, math.floor(minHz / 24000 * #bins) + 1)
                    local last = math.min(#bins, math.max(first, math.ceil(maxHz / 24000 * #bins)))
                    local total, count = 0, 0
                    for i = first, last do total += math.max(0, tonumber(bins[i]) or 0); count += 1 end
                    return math.clamp(total / math.max(1, count) * 8.5, 0, 1)
                end
                spectrumLow = band(35, 250)
                spectrumMid = band(250, 4200)
                spectrumHigh = band(4200, 15000)
                meter.spectrumBands = {spectrumLow, spectrumMid, spectrumHigh}
                meter.spectrumAt = os.clock()
                do
                    local nb = #__AuraFix_bars
                    local nBins = #bins
                    local binHz = 24000 / nBins
                    local T = meter.barT or {}
                    meter.barT = T
                    local fLo, fHi = 45, 15500
                    local span = math.log(fHi / fLo)
                    local gmax = 0
                    for n = 1, nb do
                        local f0 = fLo * math.exp(span * (n - 1) / nb)
                        local f1 = fLo * math.exp(span * n / nb)
                        local i0, i1 = f0 / binHz + 1, f1 / binHz + 1
                        local a
                        if i1 - i0 < 1 then
                            local c = math.clamp((i0 + i1) * .5, 1, nBins)
                            local lo = math.min(nBins - 1, math.floor(c))
                            local fr = c - lo
                            a = math.max(0, tonumber(bins[lo]) or 0) * (1 - fr) + math.max(0, tonumber(bins[lo + 1]) or 0) * fr
                        else
                            local lo, hi = math.max(1, math.floor(i0)), math.min(nBins, math.ceil(i1))
                            local sum, mx = 0, 0
                            for i = lo, hi do
                                local v = math.max(0, tonumber(bins[i]) or 0)
                                sum += v * v
                                if v > mx then mx = v end
                            end
                            a = math.sqrt(sum / (hi - lo + 1)) * .45 + mx * .55
                        end
                        local x = (n - 1) / math.max(1, nb - 1)
                        local v = (20 * math.log10(math.max(a, 1e-6)) + 74) / 54 + x * .14
                        T[n] = v
                        if v > gmax then gmax = v end
                    end
                    meter.gmax = math.max(.55, gmax, (meter.gmax or .8) - .006)
                    local gain = meter.gmax ^ .6
                    for n = 1, nb do
                        T[n] = math.clamp((T[n] / gain - .1) / .9, 0, 1)
                    end
                end
            end
        end
        if meter.spectrumBands and os.clock() - (meter.spectrumAt or 0) < .2 then
            spectrumLow, spectrumMid, spectrumHigh = meter.spectrumBands[1], meter.spectrumBands[2], meter.spectrumBands[3]
            hasSpectrum = true
        end
        local analyzerLevel = 0
        pcall(function() analyzerLevel = math.clamp(spectrumAnalyzer.RmsLevel * 3.5, 0, 1) end)
        rawLoud = math.max(rawLoud, analyzerLevel)
    end
    local targetLow = hasSpectrum and spectrumLow or rawLoud * .8
    local targetMid = hasSpectrum and spectrumMid or rawLoud
    local targetHigh = hasSpectrum and spectrumHigh or rawLoud * .62
    local attack = math.max(0, rawLoud - meter.prev, (targetLow - meter.lastLow) * (hasSpectrum and 1.7 or 1))
    meter.low += (targetLow - meter.low) * math.min(1, dt * (hasSpectrum and 13 or 3.2))
    meter.mid += (targetMid - meter.mid) * math.min(1, dt * (hasSpectrum and 11 or 8.5))
    meter.high += (targetHigh - meter.high) * math.min(1, dt * (hasSpectrum and 16 or 17))
    meter.flux += ((attack * 2.2) - meter.flux) * math.min(1, dt * 12)
    meter.beat = math.max(0, meter.beat - dt * 2.8)
    local now = os.clock()
    local beatThreshold = math.max(.065, (meter.avg or 0) * .42)
    if playing and attack > beatThreshold and rawLoud > .11 and now - (meter.lastBeat or 0) > .22 then
        meter.beat = math.clamp(attack * 5.5, .18, 1)
        if meter.lastBeat and meter.lastBeat > 0 then
            local gap = now - meter.lastBeat
            if gap >= .25 and gap <= 1.5 then
                table.insert(meter.beatTimes, gap)
                while #meter.beatTimes > 9 do table.remove(meter.beatTimes, 1) end
                if #meter.beatTimes >= 3 then
                    local sorted = table.clone(meter.beatTimes)
                    table.sort(sorted)
                    local interval = sorted[math.floor((#sorted + 1) / 2)]
                    local bpm = interval and 60 / interval or nil
                    if bpm then
                        if bpm < 72 then bpm *= 2 elseif bpm > 168 then bpm /= 2 end
                        meter.bpm = math.floor(math.clamp(bpm, 55, 190) + .5)
                    end
                end
            end
        end
        meter.lastBeat = now
    end
    meter.avg = (meter.avg or 0) + (rawLoud - (meter.avg or 0)) * math.min(1, dt * 1.1)
    meter.prev = rawLoud
    meter.lastLow = targetLow
    meter.realSpectrum = hasSpectrum
    do
        local F = meter.F
        if not F then
            F = {sub = 0, bass = 0, lowmid = 0, mid = 0, pres = 0, air = 0, kickM = 0, kickV = 0, kickCd = 0, snareM = 0, snareV = 0, snareCd = 0,
                hatM = 0, hatV = 0, hatCd = 0, eFast = 0, eSlow = 0, eLong = 0, bright = .4, dropCd = 0, prevT = {}, gaps = {}, hist = {}, lastKick = 0, lastHigh = 0, lastMid = 0}
            meter.F = F
        end
        local bt = meter.barT
        local nb = bt and #bt or 0
        local fresh = hasSpectrum and nb >= 16
        local function seg(a0, b0, fallback)
            if not fresh then return fallback end
            local i0 = math.max(1, math.floor(a0 * nb) + 1)
            local i1 = math.min(nb, math.max(i0, math.ceil(b0 * nb)))
            local s, c = 0, 0
            for i = i0, i1 do s += bt[i] or 0; c += 1 end
            return s / math.max(1, c)
        end
        local rl, rm, rh = meter.low, meter.mid, meter.high
        local vals = {
            sub = seg(0, .09, rl * .9), bass = seg(.09, .25, rl), lowmid = seg(.25, .43, (rl + rm) * .5),
            mid = seg(.43, .65, rm), pres = seg(.65, .84, (rm + rh) * .5), air = seg(.84, 1, rh),
        }
        for name, v in pairs(vals) do
            local cur = F[name]
            F[name] = cur + (v - cur) * math.min(1, dt * (v > cur and 32 or 8))
            meter[name] = F[name]
        end
        local fk, fm, fh = 0, 0, 0
        if fresh then
            local pt = F.prevT
            for i = 1, nb do
                local d = (bt[i] or 0) - (pt[i] or bt[i] or 0)
                if d > 0 then
                    local x = i / nb
                    if x < .25 then fk += d elseif x < .65 then fm += d else fh += d end
                end
                pt[i] = bt[i] or 0
            end
            fk = math.min(1, fk / math.max(1, nb * .25) * 5)
            fm = math.min(1, fm / math.max(1, nb * .4) * 5)
            fh = math.min(1, fh / math.max(1, nb * .35) * 5)
        else
            fk = math.min(1, math.max(0, attack) * 3)
            fm = math.min(1, math.max(0, rm - F.lastMid) * 6)
            fh = math.min(1, math.max(0, rh - F.lastHigh) * 6)
        end
        F.lastMid, F.lastHigh = rm, rh
        local function onset(name, x, gap, floor)
            local mean, var = F[name .. "M"], F[name .. "V"]
            local thr = mean + 1.5 * math.sqrt(var) + floor
            local k = math.min(1, dt * 2.2)
            F[name .. "M"] = mean + (x - mean) * k
            F[name .. "V"] = var + ((x - mean) ^ 2 - var) * k
            F[name .. "Cd"] = F[name .. "Cd"] - dt
            if playing and x > thr and F[name .. "Cd"] <= 0 then
                F[name .. "Cd"] = gap
                return math.clamp((x - thr) / math.max(.06, thr) + .55, .35, 1)
            end
            return 0
        end
        local kh = onset("kick", fk, .16, .06)
        local sh = onset("snare", fm, .14, .07)
        local hh = onset("hat", fh, .07, .08)
        meter.kickHit = math.max(0, (meter.kickHit or 0) - dt * 5)
        meter.snareHit = math.max(0, (meter.snareHit or 0) - dt * 6)
        meter.hatHit = math.max(0, (meter.hatHit or 0) - dt * 9)
        if kh > 0 then
            meter.kickHit = math.max(meter.kickHit, kh)
            meter.kickId = (meter.kickId or 0) + 1
            meter.kickStr = kh
            if F.lastKick > 0 then
                local g = now - F.lastKick
                if g >= .25 and g <= 1.6 then
                    local bpmG = 60 / g
                    while bpmG < 75 do bpmG *= 2 end
                    while bpmG > 170 do bpmG /= 2 end
                    for k2, v2 in pairs(F.hist) do F.hist[k2] = v2 * .97 end
                    local bin = math.floor(bpmG / 2 + .5)
                    F.hist[bin] = (F.hist[bin] or 0) + 1
                    F.hist[bin - 1] = (F.hist[bin - 1] or 0) + .5
                    F.hist[bin + 1] = (F.hist[bin + 1] or 0) + .5
                    local best, bestV = nil, 0
                    for k2, v2 in pairs(F.hist) do
                        if v2 > bestV then best, bestV = k2, v2 end
                    end
                    if best and bestV >= 3 then
                        meter.bpm2 = best * 2
                        meter.bpm = meter.bpm2
                    end
                end
            end
            F.lastKick = now
        end
        if sh > 0 then
            meter.snareHit = math.max(meter.snareHit, sh)
            meter.snareId = (meter.snareId or 0) + 1
            meter.snareStr = sh
        end
        if hh > 0 then meter.hatHit = math.max(meter.hatHit, hh) end
        local e = math.clamp(rl * .35 + rm * .4 + rh * .25, 0, 1)
        F.eFast += (e - F.eFast) * math.min(1, dt * 6)
        F.eSlow += (e - F.eSlow) * math.min(1, dt * .7)
        F.eLong += (e - F.eLong) * math.min(1, dt * .15)
        meter.eFast, meter.eSlow, meter.eLong = F.eFast, F.eSlow, F.eLong
        meter.build = math.clamp((F.eSlow - F.eLong) * 5, 0, 1)
        F.dropCd = math.max(0, F.dropCd - dt)
        meter.drop = math.max(0, (meter.drop or 0) - dt * .7)
        if playing and F.dropCd <= 0 and F.eFast - F.eSlow > .2 and F.eLong < .55 and meter.kickHit > .4 then
            meter.drop = 1
            F.dropCd = 8
        end
        local c = F.bright
        if fresh then
            local sw, sv = 0, 0
            for i = 1, nb do
                local v = bt[i] or 0
                sw += v * i
                sv += v
            end
            if sv > .6 then c = sw / sv / nb end
        else
            c = math.clamp((rh * .8 + rm * .4) / (rl + rm + rh + .02), 0, 1)
        end
        F.bright += (c - F.bright) * math.min(1, dt * 3)
        meter.bright = F.bright
        local bpmNow = audioAnalysis.bpm or meter.bpm2 or meter.bpm
        local ref = F.lastKick > 0 and F.lastKick or (meter.lastBeat or 0)
        if bpmNow and ref > 0 and now - ref < 2.5 then
            local period = 60 / math.clamp(bpmNow, 55, 190)
            local phase = ((now - ref) / period) % 1
            meter.phase = phase
            meter.pulse = (1 - phase) ^ 3 * math.clamp(F.eFast * 1.6 + .25, 0, 1)
        else
            meter.phase = (meter.phase or 0) + dt * .5
            if meter.phase > 1 then meter.phase -= 1 end
            meter.pulse = meter.kickHit
        end
        meter.playing = playing
        local secV = 0
        if audioAnalysis.sections and sound.TimeLength > 0 then
            local si = math.clamp(math.floor(sound.TimePosition / sound.TimeLength * #audioAnalysis.sections) + 1, 1, #audioAnalysis.sections)
            secV = audioAnalysis.sections[si] or 0
        end
        meter.section = secV
        meter.energy = math.clamp(F.eSlow * .6 + secV * .4 + (audioAnalysis.energy or 0) * .2, 0, 1)
    end
    local loud = math.clamp(meter.low * .35 + meter.mid * .4 + meter.high * .25 + meter.beat * .18, 0, 1)
    if audioAnalysis.sections and sound.TimeLength > 0 then
        local sectionIndex = math.clamp(math.floor(sound.TimePosition / sound.TimeLength * #audioAnalysis.sections) + 1, 1, #audioAnalysis.sections)
        local sectionValue = audioAnalysis.sections[sectionIndex] or 0
        loud = math.clamp(loud * (.82 + sectionValue * .42), 0, 1)
    end
    if __AuraFix_analysisMood and __AuraFix_analysisMood.Parent then
        if not touched or not trackOK then
            __AuraFix_analysisMood.Text = T('Ждём трек')
            __AuraFix_analysisBpm.Text = 'BPM  —'
            local idlePhrases = {"Качает норм", "Бас прям жир", "Темп быстрый", "Бит мягкий"}
            for index, phrase in ipairs(idlePhrases) do
                local label = __AuraFix_analysisInsights and __AuraFix_analysisInsights[index]
                if label and label.Parent then label.Text = T(phrase) end
            end
            tw(__AuraFix_analysisFill, {Size = UDim2.fromScale(0, 1)}, .25)
        else
            local mood = (loud > .56 or (meter.bpm and meter.bpm > 145) or meter.beat > .72) and 'Intense' or (loud < .17 and (not meter.bpm or meter.bpm < 112) and 'Calm' or 'Balanced')
            local tone = (meter.bright or .4) > .58 and 'Bright' or ((meter.bright or .4) < .34 and 'Dark' or 'Warm')
            __AuraFix_analysisMood.Text = T(mood) .. '  ·  ' .. T(tone)
            local phrases = {
                (loud > .62 or meter.beat > .76) and 'Прям разнос' or (loud < .16 and 'Почти тишина' or 'Качает норм'),
                (meter.bass or meter.low or 0) > .62 and 'Бас прям жир' or ((meter.bass or meter.low or 0) < .24 and 'Мало баса' or 'Бас ровный'),
                (meter.bpm or audioAnalysis.bpm or 0) > 145 and 'Темп быстрый' or ((meter.bpm or audioAnalysis.bpm or 0) > 0 and (meter.bpm or audioAnalysis.bpm) < 112 and 'Темп медленный' or 'Темп средний'),
                ((meter.kickHit or 0) > .52 or (meter.beat or 0) > .68) and 'Бит мощный' or ((meter.drop or 0) > .35 and 'Дроп пошёл' or 'Бит мягкий'),
            }
            for index, phrase in ipairs(phrases) do
                local label = __AuraFix_analysisInsights and __AuraFix_analysisInsights[index]
                if label and label.Parent then label.Text = T(phrase) end
            end
            local bpm = audioAnalysis.bpm or meter.bpm
            __AuraFix_analysisBpm.Text = 'BPM  ' .. (bpm and ('~' .. tostring(bpm)) or '—')
            __AuraFix_analysisFill.Size = UDim2.fromScale(math.clamp(audioAnalysis.state == 'complete' and (audioAnalysis.energy * .28 + loud * .72) or loud, 0, 1), 1)
            local bandValues = {math.max(meter.sub or 0, meter.bass or meter.low), math.max(meter.lowmid or 0, meter.mid), math.max(meter.pres or 0, meter.air or meter.high)}
            for index, value in ipairs(bandValues) do
                local fill = __AuraFix_bandFills and __AuraFix_bandFills[index]
                if fill and fill.Parent then fill.Size = UDim2.fromScale(math.clamp(value, 0, 1), 1) end
            end
        end
    end

    if __AuraE.updateEnvironmentOverlay then __AuraE.updateEnvironmentOverlay(dt) end
    if __AuraE.envOn and __AuraE.envPreset == 6 and __AuraE.envStrength > 0 then
        if __AuraE.envSkyIsActive and __AuraE.envSky.Parent == Lighting then
            local skyRotation = __AuraE.envSky.SkyboxOrientation.Y + math.max(0,
                dt) * 1.8
            __AuraE.envSky.SkyboxOrientation = Vector3.new(0,
                skyRotation % 360,
                0)
        end
        __AuraE.envPhase += math.max(0,
            dt) * .22
        __AuraE.envTick += dt
        if __AuraE.envTick >= (1 / 30) then
            __AuraE.envTick = 0
            local wave = (math.sin(__AuraE.envPhase * 1.9) + 1) * .5
            local wave2 = (math.sin(__AuraE.envPhase * 1.27 + 1.4) + 1) * .5
            local hueNow = (.44 + wave * .34 + wave2 * .08) % 1
            __AuraFix_envColor.TintColor = Color3.fromHSV(hueNow,
                .14 + wave * .17,
                1)
            __AuraFix_envColor.Saturation = .10 + wave * .14
            __AuraFix_envBloom.Intensity = math.clamp(__AuraE.envBaseBloom * __AuraE.envStrength / 60 * (.88 + wave * .22),
                0,
                .8)
            __AuraFix_envRays.Intensity = .018 + wave2 * .018
            __AuraE.envAtmo.Color = Color3.fromHSV((hueNow + .02) % 1,
                .35,
                1)
            __AuraE.envAtmo.Decay = Color3.fromHSV((hueNow + .14) % 1,
                .42,
                .58)
        end
    end
	if not main.Visible then return end
	for k, m in ipairs(mini) do
		local target = playing and 3 + (.5 + .5 * math.sin(t * (6 + k * 1.7) + k)) * 9 * (.4 + loud * .6) or 3
		m.h += (target - m.h) * .25
		m.f.Size = UDim2.fromOffset(4,
		    math.floor(m.h + .5))
	end
	if not pages["Музыка"].Visible then return end
	local barT, nb, sty = meter.barT, #__AuraFix_bars, visualizerStyle
	local useReal = playing and hasSpectrum and barT ~= nil
	for n, b in ipairs(__AuraFix_bars) do
        local x = (n - 1) / math.max(1, nb - 1)
        local target
        if useReal then
            local v = barT[n] or 0
            local l, r = barT[n - 1] or v, barT[n + 1] or v
            if sty == 1 then v = (l + v * 2.4 + r) / 4.4
            elseif sty == 2 then v = math.max(v, (l + r) * .42); v = v ^ 1.22 * 1.16
            else v = math.sqrt(math.max(0,v)) * .72 + (l + r) * .11 end
            target = math.clamp(v + meter.beat * .06 * (1 - x), 0, 1)
        else
            local bass = meter.low * (1 - x * .68)
            local midBand = meter.mid * (1 - math.abs(x - .5) * 1.25)
            local treble = meter.high * (.22 + x * .78)
            local ripple = math.abs(math.sin(t * (2.2 + x * 5.5) + n * .63))
            local texture = math.abs(math.sin(t * 1.7 + n * .29) * math.cos(t * 3.1 + n * .17))
            local response = bass * .82 + midBand * .55 + treble * .48 + meter.flux * (.2 + x * .55)
            target = playing and math.clamp(response * (.55 + ripple * .45) + texture * meter.beat * .22, 0, 1) or 0
        end
        local rate = target > b.h and (sty == 2 and 46 or 34) or (sty == 1 and 7.5 or 10.5)
        b.h += (target - b.h) * (1 - math.exp(-dt * rate))
        b.p = math.max(b.h, b.p - dt * (sty == 2 and 1.1 or (1.5 + meter.high * 2)))
        b.f.Size = UDim2.new(1 / math.max(1, nb), -2, 0, 3 + b.h * 42)
        b.c.Position = UDim2.new((n - 1) / math.max(1, nb), 1, 1, -11 - b.p * 42)
    end
	__AuraFix_spinV += ((playing and 150 or 0) - __AuraFix_spinV) * math.min(1,
	    dt * 3)
	__AuraFix_vinyl.Rotation = (__AuraFix_vinyl.Rotation + __AuraFix_spinV * dt) % 360
	__AuraFix_vs.Thickness = musicAccentPulse and (2 + loud * 3) or 2
	local len = sound.TimeLength
	if not __AuraSL.prog.Dragging then __AuraSL.prog.Set(len > 0 and sound.TimePosition / len or 0,
	    true,
	    true) end
	local want = T(playing and "Пауза" or "Играть")
	if __AuraSL.pauseB.Text ~= want then __AuraSL.pauseB.Text = want end
	if trackOK then
		local s = playing and "Играет" or (sound.IsPaused and "На паузе" or (endedF and "Трек закончился" or "Остановлено"))
		s = T(s)
		if statusL.Text ~= s then __AuraFixUtil.setStatus(s,
		    playing and C.good or C.sub) end
	end
end)

__AuraFixUtil.applyEnvironmentPreset(__AuraE.envPreset)
do
    local hooked = setmetatable({}, {__mode = "k"})
    local function hook(o)
        if hooked[o] then return end
        if o:IsA("GuiButton") then
            hooked[o] = true
            cn(o.Activated, function()
                if not o:FindFirstChild("Pop") then __AuraFixUtil.playUiSound("click") end
            end)
        elseif o:IsA("TextBox") then
            hooked[o] = true
            cn(o.Focused, function() __AuraFixUtil.playUiSound("tick") end)
            cn(o.FocusLost, function(enter) __AuraFixUtil.playUiSound(enter and "on" or "hover") end)
        end
    end
    for _, o in ipairs(gui:GetDescendants()) do hook(o) end
    cn(gui.DescendantAdded, hook)
end
__AuraFix_selectTab(order[1], true)
__AuraFixUtil.setOpen(false)

local intro = __AuraFixUtil.new("Frame", {Name = "AuraWelcome", Size = UDim2.fromScale(1, 1), BackgroundColor3 = C.bg, BackgroundTransparency = 0, Active = true, ZIndex = 300}, gui)
local introGlow, introGlowSize = {}, {300, 200, 120}
for index, diameter in ipairs(introGlowSize) do
    local glow = __AuraFixUtil.new("Frame", {AnchorPoint = Vector2.new(.5, .5), Position = UDim2.new(.5, 0, .5, -4), Size = UDim2.fromOffset(diameter * .6, diameter * .6), BackgroundColor3 = accent, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 300 + index}, intro)
    __AuraFixUtil.round(glow, diameter)
    introGlow[index] = glow
end
local introHolder = __AuraFixUtil.new("Frame", {AnchorPoint = Vector2.new(.5, .5), Position = UDim2.new(.5, 0, .5, -4), Size = UDim2.fromOffset(240, 46), BackgroundTransparency = 1, ZIndex = 305}, intro)
local introSpacing = __AuraFixUtil.new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 22), SortOrder = Enum.SortOrder.LayoutOrder}, introHolder)
local introLetters = {}
for index, character in ipairs({"A", "U", "R", "A"}) do
    introLetters[index] = __AuraFixUtil.new("TextLabel", {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 46), Font = Enum.Font.GothamBlack, TextSize = 32, TextColor3 = WHITE, Text = character, TextTransparency = 1, LayoutOrder = index, ZIndex = 306}, introHolder)
end
local introLine = __AuraFixUtil.new("Frame", {AnchorPoint = Vector2.new(.5, .5), Position = UDim2.new(.5, 0, .5, 28), Size = UDim2.fromOffset(0, 2), BackgroundColor3 = accent, BackgroundTransparency = .1, BorderSizePixel = 0, ZIndex = 306}, intro)
__AuraFixUtil.round(introLine, 1)
local introSub = __AuraFixUtil.lbl(intro, T("Музыка") .. "  ·  " .. T("Эффекты") .. "  ·  " .. T("Визуал"), 9, C.sub, {AnchorPoint = Vector2.new(.5, .5), Position = UDim2.new(.5, 0, .5, 46), Size = UDim2.fromOffset(260, 14), TextXAlignment = Enum.TextXAlignment.Center, TextTransparency = 1, ZIndex = 306})

local function refreshDeviceLayout()
    local camera = workspace.CurrentCamera
    if not camera then return end
    local viewport = camera.ViewportSize
    local fitScale = math.clamp(math.min((viewport.Y - 40) / WIN_H, (viewport.X - 16) / WIN_W), .48, 1)
    baseScale = math.min(preferredScale, fitScale) * WINDOW_DENSITY
    mscale.Scale = baseScale
    startPos = UDim2.new(.5, 0, 0, math.max(6, (viewport.Y - WIN_H * baseScale) / 2))
    holder.Position = startPos
end
local activeLayoutCamera
local function watchLayoutCamera()
    local camera = workspace.CurrentCamera
    if camera == activeLayoutCamera then return end
    activeLayoutCamera = camera
    if camera then cn(camera:GetPropertyChangedSignal("ViewportSize"), refreshDeviceLayout) end
    refreshDeviceLayout()
end
cn(workspace:GetPropertyChangedSignal("CurrentCamera"), watchLayoutCamera)
watchLayoutCamera()

local function playIntro()
    local fadeIn = TweenInfo.new(.6, EASE.Quint, DIR.Out)
    for index, glow in ipairs(introGlow) do
        local diameter = introGlowSize[index]
        TS:Create(glow, TweenInfo.new(1.5, EASE.Quint, DIR.Out), {BackgroundTransparency = .93 - index * .012, Size = UDim2.fromOffset(diameter, diameter)}):Play()
    end
    TS:Create(introSpacing, TweenInfo.new(1.2, EASE.Quint, DIR.Out), {Padding = UDim.new(0, 8)}):Play()
    for index, letter in ipairs(introLetters) do
        task.delay((index - 1) * .08, function()
            if letter.Parent then TS:Create(letter, fadeIn, {TextTransparency = 0}):Play() end
        end)
    end
    task.wait(.4)
    TS:Create(introLine, TweenInfo.new(.8, EASE.Quint, DIR.Out), {Size = UDim2.fromOffset(120, 2)}):Play()
    TS:Create(introSub, fadeIn, {TextTransparency = .35}):Play()
    task.wait(1.05)
    local fadeOut = TweenInfo.new(.5, EASE.Quad, DIR.In)
    TS:Create(introSpacing, fadeOut, {Padding = UDim.new(0, 16)}):Play()
    for _, letter in ipairs(introLetters) do TS:Create(letter, fadeOut, {TextTransparency = 1}):Play() end
    for _, glow in ipairs(introGlow) do TS:Create(glow, fadeOut, {BackgroundTransparency = 1}):Play() end
    TS:Create(introSub, fadeOut, {TextTransparency = 1}):Play()
    TS:Create(introLine, fadeOut, {BackgroundTransparency = 1}):Play()
    TS:Create(intro, fadeOut, {BackgroundTransparency = 1}):Play()
    __AuraFixUtil.setOpen(true)
    task.wait(.55)
    if intro.Parent then intro:Destroy() end
    __AuraFixUtil.toast("AURA загружено")
end
task.spawn(function()
    local ok = pcall(playIntro)
    if not ok then
        if intro.Parent then intro:Destroy() end
        __AuraFixUtil.setOpen(true)
    end
end)
end)()
end)()
