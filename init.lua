local MOD_NAME = "RealTimeHUD"
local CONFIG_PATH = "config.json"
local WINDOW_TITLE = "##RealTimeHUD"

local DEFAULTS = {
    language = 1,
    enabled = true,
    previewInSettings = true,
    hideInCombat = false,
    hideInPhotoMode = true,
    hideInBraindance = true,
    position = "top-center",
    offsetX = 0,
    offsetY = 0,
    opacity = 100,
    fontSize = 110,
    fontStyle = 1,
    colorPreset = 2,
    colorR = 0,
    colorG = 255,
    colorB = 204,
    clockMode = 1,
    timeFormat = 1,
    showSeconds = true,
    showDate = false,
    dateFormat = 1,
}

local positions = {
    { id = "top-left", column = 1, row = 1 },
    { id = "top-center", column = 2, row = 1 },
    { id = "top-right", column = 3, row = 1 },
    { id = "middle-left", column = 1, row = 2 },
    { id = "middle-center", column = 2, row = 2 },
    { id = "middle-right", column = 3, row = 2 },
    { id = "bottom-left", column = 1, row = 3 },
    { id = "bottom-center", column = 2, row = 3 },
    { id = "bottom-right", column = 3, row = 3 },
}

local colorPresets = {
    { name = "Custom", r = 0, g = 255, b = 204 },
    { name = "Cyan", r = 0, g = 255, b = 204 },
    { name = "White", r = 255, g = 255, b = 255 },
    { name = "Red", r = 255, g = 64, b = 64 },
    { name = "Green", r = 64, g = 255, b = 128 },
    { name = "Yellow", r = 255, g = 220, b = 64 },
    { name = "Magenta", r = 255, g = 64, b = 220 },
    { name = "Orange", r = 255, g = 150, b = 48 },
}

local LANG_NAMES = {
    "English", "Espanol", "Portugues (BR)", "Francais", "Deutsch",
    "Italiano", "Polski", "Русский", "Українська", "Cestina",
    "Magyar", "Turkce", "简体中文", "繁體中文", "日本語", "한국어", "Hindi"
}

local LOCALES = {
    { -- 1: English
        general = "General", enabled = "Show clock", enabledDesc = "Show the clock during gameplay.",
        previewInSettings = "Live preview in menu", previewInSettingsDesc = "Keep the clock visible while adjusting mod settings.",
        hideInCombat = "Hide in combat", hideInCombatDesc = "Automatically hide the clock while V is in combat.",
        hideInPhotoMode = "Hide in Photo Mode", hideInPhotoModeDesc = "Automatically hide the clock while Photo Mode is active.",
        hideInBraindance = "Hide in Braindance", hideInBraindanceDesc = "Automatically hide the clock during Braindance sessions.",
        clockFormat = "Clock format",
        clockMode = "Clock source", clockModeDesc = "Choose between real PC time, Night City time, or both.",
        clockModes = { "Real time", "Night City time", "Both (Real + NC)" },
        timeFormat = "Time format", timeFormatDesc = "Choose a 24-hour or 12-hour clock.",
        timeFormats = { "24-hour", "12-hour" },
        showSeconds = "Show seconds", showSecondsDesc = "Include seconds in the displayed real time.",
        showDate = "Show date", showDateDesc = "Show the local computer date next to the time.",
        dateFormat = "Date format", dateFormatDesc = "Choose date style (EU, US, or with weekday).",
        dateFormats = { "DD/MM/YYYY", "DD/MM/YY", "MM/DD/YYYY", "Day DD/MM" },
        weekdays = { "Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat" },
        display = "Display", position = "Position", positionDesc = "Choose where the clock appears on the screen.",
        positions = { "Top left", "Top center", "Top right", "Middle left", "Center", "Middle right", "Bottom left", "Bottom center", "Bottom right" },
        offsetX = "Horizontal offset (X)", offsetXDesc = "Fine-tune horizontal position (-200 to +200 px).",
        offsetY = "Vertical offset (Y)", offsetYDesc = "Fine-tune vertical position (-200 to +200 px).",
        opacity = "Opacity", opacityDesc = "Adjust clock transparency (20% to 100%).",
        typography = "Typography", fontSize = "Text size", fontSizeDesc = "Adjust the clock size from 70% to 200%.",
        fontStyle = "Text effect", fontStyleDesc = "Choose clean, neon glow, drop shadow, or dark backdrop.",
        fontStyles = { "Clean", "Neon glow", "Drop shadow", "Dark backdrop" },
        color = "Text color", colorDesc = "Choose a preset color or set custom RGB channels.",
        colorNames = { "Custom", "Cyan", "White", "Red", "Green", "Yellow", "Magenta", "Orange" },
        red = "Red", redDesc = "Red color channel (0-255).",
        green = "Green", greenDesc = "Green color channel (0-255).",
        blue = "Blue", blueDesc = "Blue color channel (0-255)."
    },
    { -- 2: Espanol
        general = "General", enabled = "Mostrar reloj", enabledDesc = "Muestra el reloj durante la partida.",
        previewInSettings = "Vista previa en menu", previewInSettingsDesc = "Mantiene el reloj visible mientras ajustas las opciones del mod.",
        hideInCombat = "Ocultar en combate", hideInCombatDesc = "Oculta el reloj automaticamente cuando V entra en combate.",
        hideInPhotoMode = "Ocultar en Modo Foto", hideInPhotoModeDesc = "Oculta el reloj automaticamente cuando abres el Modo Foto.",
        hideInBraindance = "Ocultar en Neurodanza", hideInBraindanceDesc = "Oculta el reloj automaticamente durante las sesiones de Neurodanza.",
        clockFormat = "Formato del reloj",
        clockMode = "Fuente de hora", clockModeDesc = "Elige entre hora real de tu PC, hora de Night City o ambas.",
        clockModes = { "Hora real", "Hora de Night City", "Ambas (Real + NC)" },
        timeFormat = "Formato de hora", timeFormatDesc = "Elige entre reloj de 24 horas o 12 horas.",
        timeFormats = { "24 horas", "12 horas" },
        showSeconds = "Mostrar segundos", showSecondsDesc = "Incluye los segundos en la hora real mostrada.",
        showDate = "Mostrar fecha", showDateDesc = "Muestra la fecha local junto a la hora.",
        dateFormat = "Formato de fecha", dateFormatDesc = "Elige el estilo de fecha (UE, EE.UU. o con dia).",
        dateFormats = { "DD/MM/AAAA", "DD/MM/AA", "MM/DD/AAAA", "Dia DD/MM" },
        weekdays = { "Dom", "Lun", "Mar", "Mie", "Jue", "Vie", "Sab" },
        display = "Pantalla", position = "Posicion", positionDesc = "Elige donde aparece el reloj en la pantalla.",
        positions = { "Arriba izquierda", "Arriba centro", "Arriba derecha", "Medio izquierda", "Centro", "Medio derecha", "Abajo izquierda", "Abajo centro", "Abajo derecha" },
        offsetX = "Desplazamiento horizontal (X)", offsetXDesc = "Ajuste fino horizontal (-200 a +200 px).",
        offsetY = "Desplazamiento vertical (Y)", offsetYDesc = "Ajuste fino vertical (-200 a +200 px).",
        opacity = "Opacidad", opacityDesc = "Ajusta la transparencia del reloj (20% a 100%).",
        typography = "Tipografia", fontSize = "Tamano de texto", fontSizeDesc = "Ajusta el tamano del reloj entre 70% y 200%.",
        fontStyle = "Efecto de texto", fontStyleDesc = "Elige limpio, brillo neon, sombra o fondo oscuro.",
        fontStyles = { "Limpio", "Brillo neon", "Sombra", "Fondo oscuro" },
        color = "Color de texto", colorDesc = "Elige un color predefinido o ajusta los canales RGB.",
        colorNames = { "Personalizado", "Cian", "Blanco", "Rojo", "Verde", "Amarillo", "Magenta", "Naranja" },
        red = "Rojo", redDesc = "Canal de color rojo (0-255).",
        green = "Verde", greenDesc = "Canal de color verde (0-255).",
        blue = "Azul", blueDesc = "Canal de color azul (0-255)."
    },
    { -- 3: Portugues BR
        general = "Geral", enabled = "Mostrar relogio", enabledDesc = "Mostra o relogio durante o jogo.",
        previewInSettings = "Pre-visualizacao no menu", previewInSettingsDesc = "Mantem o relogio visivel enquanto ajusta as opcoes.",
        hideInCombat = "Ocultar em combate", hideInCombatDesc = "Oculta o relogio automaticamente durante o combate.",
        hideInPhotoMode = "Ocultar no Modo Foto", hideInPhotoModeDesc = "Oculta o relogio automaticamente no Modo Foto.",
        hideInBraindance = "Ocultar em Neurodanca", hideInBraindanceDesc = "Oculta o relogio automaticamente durante a Neurodanca.",
        clockFormat = "Formato do relogio",
        clockMode = "Fonte de hora", clockModeDesc = "Escolha entre hora real do PC, hora de Night City ou ambas.",
        clockModes = { "Hora real", "Hora de Night City", "Ambas (Real + NC)" },
        timeFormat = "Formato de hora", timeFormatDesc = "Escolha um relogio de 24 ou 12 horas.",
        timeFormats = { "24 horas", "12 horas" },
        showSeconds = "Mostrar segundos", showSecondsDesc = "Inclui os segundos na hora real exibida.",
        showDate = "Mostrar data", showDateDesc = "Mostra a data local ao lado da hora.",
        dateFormat = "Formato de data", dateFormatDesc = "Escolha o estilo da data (UE, EUA ou dia).",
        dateFormats = { "DD/MM/AAAA", "DD/MM/AA", "MM/DD/AAAA", "Dia DD/MM" },
        weekdays = { "Dom", "Seg", "Ter", "Qua", "Qui", "Sex", "Sab" },
        display = "Exibicao", position = "Posicao", positionDesc = "Escolha onde o relogio aparece na tela.",
        positions = { "Superior esquerdo", "Superior centro", "Superior direito", "Meio esquerdo", "Centro", "Meio direito", "Inferior esquerdo", "Inferior centro", "Inferior direito" },
        offsetX = "Deslocamento horizontal (X)", offsetXDesc = "Ajuste fino horizontal (-200 a +200 px).",
        offsetY = "Deslocamento vertical (Y)", offsetYDesc = "Ajuste fino vertical (-200 a +200 px).",
        opacity = "Opacidade", opacityDesc = "Ajuste a transparencia do relogio (20% a 100%).",
        typography = "Tipografia", fontSize = "Tamanho do texto", fontSizeDesc = "Ajuste o tamanho do relogio de 70% a 200%.",
        fontStyle = "Efeito de texto", fontStyleDesc = "Escolha limpo, brilho neon, sombra ou fundo escuro.",
        fontStyles = { "Limpo", "Brilho neon", "Sombra", "Fundo escuro" },
        color = "Cor do texto", colorDesc = "Escolha uma cor predefinida ou canais RGB personalizados.",
        colorNames = { "Personalizado", "Ciano", "Branco", "Vermelho", "Verde", "Amarelo", "Magenta", "Laranja" },
        red = "Vermelho", redDesc = "Canal de cor vermelha (0-255).",
        green = "Verde", greenDesc = "Canal de cor verde (0-255).",
        blue = "Azul", blueDesc = "Canal de cor azul (0-255)."
    },
    { -- 4: Francais
        general = "General", enabled = "Afficher l'horloge", enabledDesc = "Affiche l'horloge en jeu.",
        previewInSettings = "Apercu en direct", previewInSettingsDesc = "Garde l'horloge visible dans les parametres du mod.",
        hideInCombat = "Masquer en combat", hideInCombatDesc = "Masque automatiquement l'horloge pendant les combats.",
        hideInPhotoMode = "Masquer en Mode Photo", hideInPhotoModeDesc = "Masque automatiquement l'horloge en Mode Photo.",
        hideInBraindance = "Masquer en Braindance", hideInBraindanceDesc = "Masque automatiquement l'horloge pendant la Braindance.",
        clockFormat = "Format de l'horloge",
        clockMode = "Source de l'heure", clockModeDesc = "Choisissez l'heure reelle, l'heure de Night City ou les deux.",
        clockModes = { "Heure reelle", "Heure Night City", "Les deux (Reel + NC)" },
        timeFormat = "Format de l'heure", timeFormatDesc = "Choisissez un format 24 heures ou 12 heures.",
        timeFormats = { "24 heures", "12 heures" },
        showSeconds = "Afficher les secondes", showSecondsDesc = "Inclut les secondes dans l'heure reelle affichee.",
        showDate = "Afficher la date", showDateDesc = "Affiche la date locale a cote de l'heure.",
        dateFormat = "Format de date", dateFormatDesc = "Choisissez le style de date (UE, US ou jour).",
        dateFormats = { "JJ/MM/AAAA", "JJ/MM/AA", "MM/JJ/AAAA", "Jour JJ/MM" },
        weekdays = { "Dim", "Lun", "Mar", "Mer", "Jeu", "Ven", "Sam" },
        display = "Affichage", position = "Position", positionDesc = "Choisissez ou l'horloge apparait a l'ecran.",
        positions = { "Haut gauche", "Haut centre", "Haut droite", "Milieu gauche", "Centre", "Milieu droite", "Bas gauche", "Bas centre", "Bas droite" },
        offsetX = "Decalage horizontal (X)", offsetXDesc = "Reglage fin horizontal (-200 a +200 px).",
        offsetY = "Decalage vertical (Y)", offsetYDesc = "Reglage fin vertical (-200 a +200 px).",
        opacity = "Opacite", opacityDesc = "Reglez la transparence de l'horloge (20% a 100%).",
        typography = "Typographie", fontSize = "Taille du texte", fontSizeDesc = "Ajuste la taille de l'horloge de 70% a 200%.",
        fontStyle = "Effet de texte", fontStyleDesc = "Choisissez net, lueur neon, ombre ou fond sombre.",
        fontStyles = { "Net", "Lueur neon", "Ombre", "Fond sombre" },
        color = "Couleur du texte", colorDesc = "Choisissez une couleur predefinie ou reglez RVB.",
        colorNames = { "Personnalise", "Cyan", "Blanc", "Rouge", "Vert", "Jaune", "Magenta", "Orange" },
        red = "Rouge", redDesc = "Canal rouge (0-255).",
        green = "Vert", greenDesc = "Canal vert (0-255).",
        blue = "Bleu", blueDesc = "Canal bleu (0-255)."
    },
    { -- 5: Deutsch
        general = "Allgemein", enabled = "Uhr anzeigen", enabledDesc = "Zeigt die Uhr waehrend des Spiels an.",
        previewInSettings = "Live-Vorschau im Menue", previewInSettingsDesc = "Laesst die Uhr in den Mod-Einstellungen sichtbar.",
        hideInCombat = "Im Kampf ausblenden", hideInCombatDesc = "Blendet die Uhr im Kampf automatisch aus.",
        hideInPhotoMode = "Im Fotomodus ausblenden", hideInPhotoModeDesc = "Blendet die Uhr im Fotomodus automatisch aus.",
        hideInBraindance = "In Braindance ausblenden", hideInBraindanceDesc = "Blendet die Uhr waehrend Braindance automatisch aus.",
        clockFormat = "Uhrformat",
        clockMode = "Zeitquelle", clockModeDesc = "Waehle Echtzeit, Night-City-Zeit oder beides.",
        clockModes = { "Echtzeit", "Night City Zeit", "Beides (Echt + NC)" },
        timeFormat = "Zeitformat", timeFormatDesc = "Waehle 24-Stunden- oder 12-Stunden-Format.",
        timeFormats = { "24-Stunden", "12-Stunden" },
        showSeconds = "Sekunden anzeigen", showSecondsDesc = "Sekunden in der angezeigten Echtzeit einschliessen.",
        showDate = "Datum anzeigen", showDateDesc = "Zeigt das lokale Datum neben der Uhrzeit an.",
        dateFormat = "Datumsformat", dateFormatDesc = "Waehle Datumsstil (EU, US oder mit Wochentag).",
        dateFormats = { "TT/MM/JJJJ", "TT/MM/JJ", "MM/TT/JJJJ", "Tag TT/MM" },
        weekdays = { "So", "Mo", "Di", "Mi", "Do", "Fr", "Sa" },
        display = "Anzeige", position = "Position", positionDesc = "Waehle, wo die Uhr auf dem Bildschirm erscheint.",
        positions = { "Oben links", "Oben mitte", "Oben rechts", "Mitte links", "Zentriert", "Mitte rechts", "Unten links", "Unten mitte", "Unten rechts" },
        offsetX = "Horizontaler Versatz (X)", offsetXDesc = "Feinabstimmung horizontal (-200 bis +200 px).",
        offsetY = "Vertikaler Versatz (Y)", offsetYDesc = "Feinabstimmung vertikal (-200 bis +200 px).",
        opacity = "Deckkraft", opacityDesc = "Transparenz der Uhr anpassen (20% bis 100%).",
        typography = "Typografie", fontSize = "Textgroesse", fontSizeDesc = "Passt die Uhrgroesse von 70% bis 200% an.",
        fontStyle = "Texteffekt", fontStyleDesc = "Waehle klar, Neon-Leuchten, Schatten oder dunklen Hintergrund.",
        fontStyles = { "Klar", "Neon-Leuchten", "Schatten", "Dunkler Hintergrund" },
        color = "Textfarbe", colorDesc = "Waehle eine Farbvorlage oder eigene RGB-Kanaele.",
        colorNames = { "Benutzerdefiniert", "Cyan", "Weiss", "Rot", "Gruen", "Gelb", "Magenta", "Orange" },
        red = "Rot", redDesc = "Roter Farbkanal (0-255).",
        green = "Gruen", greenDesc = "Gruener Farbkanal (0-255).",
        blue = "Blau", blueDesc = "Blauer Farbkanal (0-255)."
    },
    { -- 6: Italiano
        general = "Generale", enabled = "Mostra orologio", enabledDesc = "Mostra l'orologio durante il gioco.",
        previewInSettings = "Anteprima nel menu", previewInSettingsDesc = "Mantiene l'orologio visibile nelle impostazioni del mod.",
        hideInCombat = "Nascondi in combattimento", hideInCombatDesc = "Nasconde automaticamente l'orologio in combattimento.",
        hideInPhotoMode = "Nascondi in Modalita Foto", hideInPhotoModeDesc = "Nasconde automaticamente l'orologio in Modalita Foto.",
        hideInBraindance = "Nascondi in Braindance", hideInBraindanceDesc = "Nasconde automaticamente l'orologio durante la Braindance.",
        clockFormat = "Formato orologio",
        clockMode = "Fonte orario", clockModeDesc = "Scegli tra ora reale del PC, ora di Night City o entrambe.",
        clockModes = { "Ora reale", "Ora Night City", "Entrambe (Reale + NC)" },
        timeFormat = "Formato ora", timeFormatDesc = "Scegli tra formato 24 ore o 12 ore.",
        timeFormats = { "24 ore", "12 ore" },
        showSeconds = "Mostra secondi", showSecondsDesc = "Include i secondi nell'orario reale visualizzato.",
        showDate = "Mostra data", showDateDesc = "Mostra la data locale accanto all'orario.",
        dateFormat = "Formato data", dateFormatDesc = "Scegli stile data (UE, USA o giorno).",
        dateFormats = { "GG/MM/AAAA", "GG/MM/AA", "MM/GG/AAAA", "Giorno GG/MM" },
        weekdays = { "Dom", "Lun", "Mar", "Mer", "Gio", "Ven", "Sab" },
        display = "Schermo", position = "Posizione", positionDesc = "Scegli dove appare l'orologio sullo schermo.",
        positions = { "In alto a sinistra", "In alto al centro", "In alto a destra", "Al centro a sinistra", "Centro", "Al centro a destra", "In basso a sinistra", "In basso al centro", "In basso a destra" },
        offsetX = "Spostamento orizzontale (X)", offsetXDesc = "Regolazione fine orizzontale (-200 a +200 px).",
        offsetY = "Spostamento verticale (Y)", offsetYDesc = "Regolazione fine verticale (-200 a +200 px).",
        opacity = "Opacita", opacityDesc = "Regola la trasparenza dell'orologio (20% a 100%).",
        typography = "Tipografia", fontSize = "Dimensione testo", fontSizeDesc = "Regola la dimensione dell'orologio dal 70% al 200%.",
        fontStyle = "Effetto testo", fontStyleDesc = "Scegli pulito, bagliore neon, ombra o sfondo scuro.",
        fontStyles = { "Pulito", "Bagliore neon", "Ombra", "Sfondo scuro" },
        color = "Colore testo", colorDesc = "Scegli un colore predefinito o canali RGB personalizzati.",
        colorNames = { "Personalizzato", "Ciano", "Bianco", "Rosso", "Verde", "Giallo", "Magenta", "Arancione" },
        red = "Rosso", redDesc = "Canale colore rosso (0-255).",
        green = "Verde", greenDesc = "Canale colore verde (0-255).",
        blue = "Blu", blueDesc = "Canale colore blu (0-255)."
    },
    { -- 7: Polski
        general = "Ogolne", enabled = "Pokaz zegar", enabledDesc = "Pokazuje zegar podczas rozgrywki.",
        previewInSettings = "Podglad na zywo w menu", previewInSettingsDesc = "Utrzymuje zegar widoczny podczas zmiany ustawien.",
        hideInCombat = "Ukryj podczas walki", hideInCombatDesc = "Automatycznie ukrywa zegar podczas walki.",
        hideInPhotoMode = "Ukryj w trybie fotograficznym", hideInPhotoModeDesc = "Automatycznie ukrywa zegar w trybie fotograficznym.",
        hideInBraindance = "Ukryj w Braindance", hideInBraindanceDesc = "Automatycznie ukrywa zegar podczas sesji Braindance.",
        clockFormat = "Format zegara",
        clockMode = "Zrodlo czasu", clockModeDesc = "Wybierz czas rzeczywisty, czas Night City lub oba.",
        clockModes = { "Czas rzeczywisty", "Czas Night City", "Oba (Real + NC)" },
        timeFormat = "Format czasu", timeFormatDesc = "Wybierz zegar 24-godzinny lub 12-godzinny.",
        timeFormats = { "24-godzinny", "12-godzinny" },
        showSeconds = "Pokaz sekundy", showSecondsDesc = "Uwzglednia sekundy w wyswietlanym czasie.",
        showDate = "Pokaz date", showDateDesc = "Pokazuje lokalna date obok godziny.",
        dateFormat = "Format daty", dateFormatDesc = "Wybierz styl daty (UE, USA lub z dniem).",
        dateFormats = { "DD/MM/RRRR", "DD/MM/RR", "MM/DD/RRRR", "Dzien DD/MM" },
        weekdays = { "Nie", "Pon", "Wto", "Sro", "Czw", "Pia", "Sob" },
        display = "Wyswietlanie", position = "Pozycja", positionDesc = "Wybierz miejsce wyswietlania zegara na ekranie.",
        positions = { "Gora lewo", "Gora srodek", "Gora prawo", "Srodek lewo", "Centrum", "Srodek prawo", "Dol lewo", "Dol srodek", "Dol prawo" },
        offsetX = "Przesuniecie poziome (X)", offsetXDesc = "Precyzyjna regulacja pozioma (-200 do +200 px).",
        offsetY = "Przesuniecie pionowe (Y)", offsetYDesc = "Precyzyjna regulacja pionowa (-200 do +200 px).",
        opacity = "Przezroczystosc", opacityDesc = "Dostosuj krycie zegara (20% do 100%).",
        typography = "Typografia", fontSize = "Rozmiar tekstu", fontSizeDesc = "Dostosuj rozmiar zegara od 70% do 200%.",
        fontStyle = "Efekt tekstu", fontStyleDesc = "Wybierz czysty, poswiate neonowa, cien lub ciemne tlo.",
        fontStyles = { "Czysty", "Neonowa poswiata", "Cien", "Ciemne tlo" },
        color = "Kolor tekstu", colorDesc = "Wybierz gotowy kolor lub wlasne kanaly RGB.",
        colorNames = { "Wlasny", "Cyjan", "Bialy", "Czerwony", "Zielony", "Zolty", "Magenta", "Pomaranczowy" },
        red = "Czerwony", redDesc = "Kanal czerwony (0-255).",
        green = "Zielony", greenDesc = "Kanal zielony (0-255).",
        blue = "Niebieski", blueDesc = "Kanal niebieski (0-255)."
    },
    { -- 8: Russian
        general = "Общие", enabled = "Показать часы", enabledDesc = "Показывать часы во время игры.",
        previewInSettings = "Предпросмотр в меню", previewInSettingsDesc = "Оставлять часы видимыми при настройке мода.",
        hideInCombat = "Скрывать в бою", hideInCombatDesc = "Автоматически скрывать часы во время боя.",
        hideInPhotoMode = "Скрывать в фоторежиме", hideInPhotoModeDesc = "Автоматически скрывать часы в фоторежиме.",
        hideInBraindance = "Скрывать в брейндансе", hideInBraindanceDesc = "Автоматически скрывать часы во время брейнданса.",
        clockFormat = "Формат часов",
        clockMode = "Источник времени", clockModeDesc = "Выберите реальное время ПК, время Найт-Сити или оба.",
        clockModes = { "Реальное время", "Время Найт-Сити", "Оба (Реал + NC)" },
        timeFormat = "Формат времени", timeFormatDesc = "Выберите 24-часовой или 12-часовой формат.",
        timeFormats = { "24-часовой", "12-часовой" },
        showSeconds = "Показывать секунды", showSecondsDesc = "Отображать секунды вместе с реальным временем.",
        showDate = "Показывать дату", showDateDesc = "Показывать локальную дату рядом со временем.",
        dateFormat = "Формат даты", dateFormatDesc = "Выберите стиль даты (ЕС, США или с днем недели).",
        dateFormats = { "ДД/ММ/ГГГГ", "ДД/ММ/ГГ", "ММ/ДД/ГГГГ", "День ДД/ММ" },
        weekdays = { "Вс", "Пн", "Вт", "Ср", "Чт", "Пт", "Сб" },
        display = "Экран", position = "Позиция", positionDesc = "Выберите расположение часов на экране.",
        positions = { "Сверху слева", "Сверху по центру", "Сверху справа", "По центру слева", "Центр", "По центру справа", "Снизу слева", "Снизу по центру", "Снизу справа" },
        offsetX = "Смещение по горизонтали (X)", offsetXDesc = "Точная настройка по горизонтали (-200 до +200 px).",
        offsetY = "Смещение по вертикали (Y)", offsetYDesc = "Точная настройка по вертикали (-200 до +200 px).",
        opacity = "Непрозрачность", opacityDesc = "Настройка прозрачности часов (от 20% до 100%).",
        typography = "Типографика", fontSize = "Размер текста", fontSizeDesc = "Изменить размер часов от 70% до 200%.",
        fontStyle = "Эффект текста", fontStyleDesc = "Обычный текст, неон, тень или темный фон.",
        fontStyles = { "Обычный", "Неоновое свечение", "Тень", "Темный фон" },
        color = "Цвет текста", colorDesc = "Выберите готовый цвет или настройте каналы RGB.",
        colorNames = { "Свой", "Голубой", "Белый", "Красный", "Зеленый", "Желтый", "Пурпурный", "Оранжевый" },
        red = "Красный", redDesc = "Красный канал (0-255).",
        green = "Зеленый", greenDesc = "Зеленый канал (0-255).",
        blue = "Синий", blueDesc = "Синий канал (0-255)."
    },
    { -- 9: Ukrainian
        general = "Загальні", enabled = "Показати годинник", enabledDesc = "Показувати годинник під час гри.",
        previewInSettings = "Попередній перегляд у меню", previewInSettingsDesc = "Залишати годинник видимим під час налаштування.",
        hideInCombat = "Приховувати в бою", hideInCombatDesc = "Автоматично приховувати годинник під час бою.",
        hideInPhotoMode = "Приховувати у фоторежимі", hideInPhotoModeDesc = "Автоматично приховувати годинник у фоторежимі.",
        hideInBraindance = "Приховувати у брейндансі", hideInBraindanceDesc = "Автоматично приховувати годинник під час брейндансу.",
        clockFormat = "Формат годинника",
        clockMode = "Джерело часу", clockModeDesc = "Оберіть реальний час ПК, час Найт-Сіті або обидва.",
        clockModes = { "Реальний час", "Час Найт-Сіті", "Обидва (Реал + NC)" },
        timeFormat = "Формат часу", timeFormatDesc = "Оберіть 24-годинний або 12-годинний формат.",
        timeFormats = { "24-годинний", "12-годинний" },
        showSeconds = "Показувати секунди", showSecondsDesc = "Відображати секунди разом із реальним часом.",
        showDate = "Показувати дату", showDateDesc = "Показувати локальну дату поруч із часом.",
        dateFormat = "Формат дати", dateFormatDesc = "Оберіть стиль дати (ЄС, США або з днем тижня).",
        dateFormats = { "ДД/ММ/РРРР", "ДД/ММ/РР", "ММ/ДД/РРРР", "День ДД/ММ" },
        weekdays = { "Нд", "Пн", "Вт", "Ср", "Чт", "Пт", "Сб" },
        display = "Екран", position = "Позиція", positionDesc = "Оберіть розташування годинника на екрані.",
        positions = { "Зверху зліва", "Зверху по центру", "Зверху справа", "По центру зліва", "Центр", "По центру справа", "Знизу зліва", "Знизу по центру", "Знизу справа" },
        offsetX = "Зміщення по горизонталі (X)", offsetXDesc = "Точне налаштування по горизонталі (-200 до +200 px).",
        offsetY = "Зміщення по вертикалі (Y)", offsetYDesc = "Точне налаштування по вертикалі (-200 до +200 px).",
        opacity = "Непрозорість", opacityDesc = "Налаштування прозорості годинника (від 20% до 100%).",
        typography = "Типографіка", fontSize = "Розмір тексту", fontSizeDesc = "Змінити розмір годинника від 70% до 200%.",
        fontStyle = "Ефект тексту", fontStyleDesc = "Звичайний вигляд, неон, тінь або темний фон.",
        fontStyles = { "Звичайний", "Неонове світіння", "Тінь", "Темний фон" },
        color = "Колір тексту", colorDesc = "Оберіть готовий колір або налаштуйте канали RGB.",
        colorNames = { "Власний", "Блакитний", "Білий", "Червоний", "Зелений", "Жовтий", "Пурпуровий", "Помаранчевий" },
        red = "Червоний", redDesc = "Червоний канал (0-255).",
        green = "Зелений", greenDesc = "Зелений канал (0-255).",
        blue = "Синій", blueDesc = "Синій канал (0-255)."
    },
    { -- 10: Czech
        general = "Obecne", enabled = "Zobrazit hodiny", enabledDesc = "Zobrazi hodiny behem hrani.",
        previewInSettings = "Nahled v menu", previewInSettingsDesc = "Ponecha hodiny viditelne pri zmene nastaveni.",
        hideInCombat = "Skryt v boji", hideInCombatDesc = "Automaticky skryje hodiny behem boje.",
        hideInPhotoMode = "Skryt ve fotorezimu", hideInPhotoModeDesc = "Automaticky skryje hodiny ve fotorezimu.",
        hideInBraindance = "Skryt v Braindance", hideInBraindanceDesc = "Automaticky skryje hodiny behem Braindance.",
        clockFormat = "Format hodin",
        clockMode = "Zdroj casu", clockModeDesc = "Vyberte skutecny cas PC, cas Night City nebo oboji.",
        clockModes = { "Skutecny cas", "Cas Night City", "Oboji (Real + NC)" },
        timeFormat = "Format casu", timeFormatDesc = "Vyberte 24hodinovy nebo 12hodinovy format.",
        timeFormats = { "24 hodin", "12 hodin" },
        showSeconds = "Zobrazit sekundy", showSecondsDesc = "Zahrne sekundy do zobrazeneho casu.",
        showDate = "Zobrazit datum", showDateDesc = "Zobrazi mistni datum vedle casu.",
        dateFormat = "Format data", dateFormatDesc = "Vyberte styl data (EU, USA nebo se dnem).",
        dateFormats = { "DD/MM/RRRR", "DD/MM/RR", "MM/DD/RRRR", "Den DD/MM" },
        weekdays = { "Ne", "Po", "Ut", "St", "Ct", "Pa", "So" },
        display = "Zobrazeni", position = "Pozice", positionDesc = "Vyberte, kde se hodiny zobrazi na obrazovce.",
        positions = { "Nahore vlevo", "Nahore uprostred", "Nahore vpravo", "Uprostred vlevo", "Stred", "Uprostred vpravo", "Dole vlevo", "Dole uprostred", "Dole vpravo" },
        offsetX = "Vodorovny posun (X)", offsetXDesc = "Jemne doladeni vodorovne polohy (-200 az +200 px).",
        offsetY = "Svisly posun (Y)", offsetYDesc = "Jemne doladeni svisle polohy (-200 az +200 px).",
        opacity = "Pruhlednost", opacityDesc = "Upravte kryti hodin (20% az 100%).",
        typography = "Typografie", fontSize = "Velikost textu", fontSizeDesc = "Upravte velikost hodin od 70% do 200%.",
        fontStyle = "Efekt textu", fontStyleDesc = "Vyberte ciste, neonovou zari, stin nebo tmave pozadi.",
        fontStyles = { "Ciste", "Neonova zare", "Stin", "Tmave pozadi" },
        color = "Barva textu", colorDesc = "Vyberte prednastavenou barvu nebo vlastni RGB kanaly.",
        colorNames = { "Vlastni", "Azurova", "Bila", "Cervena", "Zelena", "Zluta", "Purpurova", "Oranzova" },
        red = "Cervena", redDesc = "Cerveny kanal (0-255).",
        green = "Zelena", greenDesc = "Zeleny kanal (0-255).",
        blue = "Modra", blueDesc = "Modry kanal (0-255)."
    },
    { -- 11: Hungarian
        general = "Altalanos", enabled = "Ora megjelenitese", enabledDesc = "Megjeleniti az orat jatek kozben.",
        previewInSettings = "Elonezet a menuben", previewInSettingsDesc = "Lathato marad az ora a beallitasok modositasa kozben.",
        hideInCombat = "Elrejtes harc kozben", hideInCombatDesc = "Harc kozben automatikusan elrejti az orat.",
        hideInPhotoMode = "Elrejtes fotomodban", hideInPhotoModeDesc = "Fotomodban automatikusan elrejti az orat.",
        hideInBraindance = "Elrejtes Braindance alatt", hideInBraindanceDesc = "Braindance alatt automatikusan elrejti az orat.",
        clockFormat = "Ora formatuma",
        clockMode = "Ido forrasa", clockModeDesc = "Valassz valos PC idot, Night City idot vagy mindkettot.",
        clockModes = { "Valos ido", "Night City ido", "Mindketto (Valos + NC)" },
        timeFormat = "Idoformatum", timeFormatDesc = "Valassz 24 oras vagy 12 oras formatumot.",
        timeFormats = { "24 oras", "12 oras" },
        showSeconds = "Masodpercek mutatasa", showSecondsDesc = "Masodpercek megjelenitese a valos ido mellett.",
        showDate = "Datum mutatasa", showDateDesc = "Helyi datum megjelenitese az ido mellett.",
        dateFormat = "Datumformatum", dateFormatDesc = "Valassz datumstilust (EU, USA vagy nappal).",
        dateFormats = { "NN/HH/EEEE", "NN/HH/EE", "HH/NN/EEEE", "Nap NN/HH" },
        weekdays = { "Vas", "Het", "Ked", "Sze", "Csu", "Pen", "Szo" },
        display = "Megjelenites", position = "Pozicio", positionDesc = "Valaszd ki, hol jelenjen meg az ora a kepernyon.",
        positions = { "Bal felso", "Felso kozep", "Jobb felso", "Bal kozep", "Kozep", "Jobb kozep", "Bal also", "Also kozep", "Jobb also" },
        offsetX = "Vizszintes eltolas (X)", offsetXDesc = "Finomhangolas vizszintesen (-200 es +200 px kozott).",
        offsetY = "Fuggoleges eltolas (Y)", offsetYDesc = "Finomhangolas fuggolegesen (-200 es +200 px kozott).",
        opacity = "Atlatszosag", opacityDesc = "Az ora atlatszosaganak allitasa (20% - 100%).",
        typography = "Tipografia", fontSize = "Szovegmeret", fontSizeDesc = "Az ora meretenek allitasa 70% es 200% kozott.",
        fontStyle = "Szovegeffekt", fontStyleDesc = "Valassz tiszta, neonfeny, arnyek vagy sotet hatter kozul.",
        fontStyles = { "Tiszta", "Neonfeny", "Arnyek", "Sotet hatter" },
        color = "Szovegszin", colorDesc = "Valassz elore beallitott szint vagy egyedi RGB csatornakat.",
        colorNames = { "Egyedi", "Cian", "Feher", "Piros", "Zold", "Sarga", "Magenta", "Narancs" },
        red = "Piros", redDesc = "Piros szincsatorna (0-255).",
        green = "Zold", greenDesc = "Zold szincsatorna (0-255).",
        blue = "Kek", blueDesc = "Kek szincsatorna (0-255)."
    },
    { -- 12: Turkish
        general = "Genel", enabled = "Saati goster", enabledDesc = "Oyun sirasinda saati gosterir.",
        previewInSettings = "Menude canli onizleme", previewInSettingsDesc = "Ayarlari degistirirken saati gorunur tutar.",
        hideInCombat = "Catismada gizle", hideInCombatDesc = "Catisma sirasinda saati otomatik olarak gizler.",
        hideInPhotoMode = "Fotograf Modunda gizle", hideInPhotoModeDesc = "Fotograf Modunda saati otomatik olarak gizler.",
        hideInBraindance = "Braindance sirasinda gizle", hideInBraindanceDesc = "Braindance sirasinda saati otomatik olarak gizler.",
        clockFormat = "Saat bicimi",
        clockMode = "Saat kaynagi", clockModeDesc = "Gercek PC saati, Night City saati veya her ikisini secin.",
        clockModes = { "Gercek saat", "Night City saati", "Ikisi de (Gercek + NC)" },
        timeFormat = "Zaman bicimi", timeFormatDesc = "24 saatlik veya 12 saatlik saati secin.",
        timeFormats = { "24 saat", "12 saat" },
        showSeconds = "Saniyeleri goster", showSecondsDesc = "Gosterilen gercek saate saniyeleri dahil eder.",
        showDate = "Tarihi goster", showDateDesc = "Saatin yaninda yerel tarihi gosterir.",
        dateFormat = "Tarih bicimi", dateFormatDesc = "Tarih stilini secin (AB, ABD veya gun adli).",
        dateFormats = { "GG/AA/YYYY", "GG/AA/YY", "AA/GG/YYYY", "Gun GG/AA" },
        weekdays = { "Paz", "Pzt", "Sal", "Car", "Per", "Cum", "Cmt" },
        display = "Gorunum", position = "Konum", positionDesc = "Saatin ekranda nerede gorunecegini secin.",
        positions = { "Ust sol", "Ust orta", "Ust sag", "Orta sol", "Merkez", "Orta sag", "Alt sol", "Alt orta", "Alt sag" },
        offsetX = "Yatay kaydirma (X)", offsetXDesc = "Ince yatay ayar (-200 ile +200 px arasi).",
        offsetY = "Dikey kaydirma (Y)", offsetYDesc = "Ince dikey ayar (-200 ile +200 px arasi).",
        opacity = "Opaklik", opacityDesc = "Saat seffafligini ayarlayin (%20 - %100).",
        typography = "Tipografi", fontSize = "Metin boyutu", fontSizeDesc = "Saat boyutunu %70 ile %200 arasinda ayarlayin.",
        fontStyle = "Metin efekti", fontStyleDesc = "Sade, neon parilti, golge veya koyu arka plan secin.",
        fontStyles = { "Sade", "Neon parilti", "Golge", "Koyu arka plan" },
        color = "Metin rengi", colorDesc = "Hazir bir renk secin veya ozel RGB kanallarini ayarlayin.",
        colorNames = { "Ozel", "Camgobegi", "Beyaz", "Kirmizi", "Yesil", "Sari", "Macenta", "Turuncu" },
        red = "Kirmizi", redDesc = "Kirmizi renk kanali (0-255).",
        green = "Yesil", greenDesc = "Yesil renk kanali (0-255).",
        blue = "Mavi", blueDesc = "Mavi renk kanali (0-255)."
    },
    { -- 13: Simplified Chinese
        general = "常规", enabled = "显示时钟", enabledDesc = "在游戏过程中显示时钟。",
        previewInSettings = "菜单中实时预览", previewInSettingsDesc = "调整模组设置时保持时钟可见。",
        hideInCombat = "战斗时隐藏", hideInCombatDesc = "进入战斗时自动隐藏时钟。",
        hideInPhotoMode = "拍照模式隐藏", hideInPhotoModeDesc = "开启拍照模式时自动隐藏时钟。",
        hideInBraindance = "超梦体验时隐藏", hideInBraindanceDesc = "进行超梦体验时自动隐藏时钟。",
        clockFormat = "时钟格式",
        clockMode = "时间来源", clockModeDesc = "选择电脑现实时间、夜之城时间或同时显示。",
        clockModes = { "现实时间", "夜之城时间", "双时钟 (现实 + NC)" },
        timeFormat = "时间格式", timeFormatDesc = "选择24小时制或12小时制。",
        timeFormats = { "24小时制", "12小时制" },
        showSeconds = "显示秒数", showSecondsDesc = "在显示的现实时间中包含秒数。",
        showDate = "显示日期", showDateDesc = "在时间旁边显示本地日期。",
        dateFormat = "日期格式", dateFormatDesc = "选择日期样式（欧式、美式或带星期）。",
        dateFormats = { "DD/MM/YYYY", "DD/MM/YY", "MM/DD/YYYY", "星期 DD/MM" },
        weekdays = { "周日", "周一", "周二", "周三", "周四", "周五", "周六" },
        display = "显示", position = "位置", positionDesc = "选择时钟在屏幕上的显示位置。",
        positions = { "左上", "中上", "右上", "左中", "正中", "右中", "左下", "中下", "右下" },
        offsetX = "水平偏移 (X)", offsetXDesc = "微调水平位置（-200 至 +200 像素）。",
        offsetY = "垂直偏移 (Y)", offsetYDesc = "微调垂直位置（-200 至 +200 像素）。",
        opacity = "不透明度", opacityDesc = "调整时钟透明度（20% 至 100%）。",
        typography = "排版", fontSize = "文字大小", fontSizeDesc = "将时钟大小从 70% 调整到 200%。",
        fontStyle = "文字效果", fontStyleDesc = "选择简洁、霓虹发光、阴影或深色背景。",
        fontStyles = { "简洁", "霓虹发光", "阴影", "深色背景" },
        color = "文字颜色", colorDesc = "选择预设颜色或自定义 RGB 通道。",
        colorNames = { "自定义", "青色", "白色", "红色", "绿色", "黄色", "洋红", "橙色" },
        red = "红色", redDesc = "红色通道 (0-255)。",
        green = "绿色", greenDesc = "绿色通道 (0-255)。",
        blue = "蓝色", blueDesc = "蓝色通道 (0-255)。"
    },
    { -- 14: Traditional Chinese
        general = "一般", enabled = "顯示時鐘", enabledDesc = "在遊戲過程中顯示時鐘。",
        previewInSettings = "選單中即時預覽", previewInSettingsDesc = "調整模組設定時保持時鐘可見。",
        hideInCombat = "戰鬥時隱藏", hideInCombatDesc = "進入戰鬥時自動隱藏時鐘。",
        hideInPhotoMode = "拍照模式隱藏", hideInPhotoModeDesc = "開啟拍照模式時自動隱藏時鐘。",
        hideInBraindance = "幻舞體驗時隱藏", hideInBraindanceDesc = "進行幻舞體驗時自動隱藏時鐘。",
        clockFormat = "時鐘格式",
        clockMode = "時間來源", clockModeDesc = "選擇電腦現實時間、夜城時間或同時顯示。",
        clockModes = { "現實時間", "夜城時間", "雙時鐘 (現實 + NC)" },
        timeFormat = "時間格式", timeFormatDesc = "選擇24小時制或12小時制。",
        timeFormats = { "24小時制", "12小時制" },
        showSeconds = "顯示秒數", showSecondsDesc = "在顯示的現實時間中包含秒數。",
        showDate = "顯示日期", showDateDesc = "在時間旁邊顯示本機日期。",
        dateFormat = "日期格式", dateFormatDesc = "選擇日期樣式（歐式、美式或含星期）。",
        dateFormats = { "DD/MM/YYYY", "DD/MM/YY", "MM/DD/YYYY", "星期 DD/MM" },
        weekdays = { "週日", "週一", "週二", "週三", "週四", "週五", "週六" },
        display = "顯示", position = "位置", positionDesc = "選擇時鐘在螢幕上的顯示位置。",
        positions = { "左上", "中上", "右上", "左中", "正中", "右中", "左下", "中下", "右下" },
        offsetX = "水平偏移 (X)", offsetXDesc = "微調水平位置（-200 至 +200 像素）。",
        offsetY = "垂直偏移 (Y)", offsetYDesc = "微調垂直位置（-200 至 +200 像素）。",
        opacity = "不透明度", opacityDesc = "調整時鐘透明度（20% 至 100%）。",
        typography = "排版", fontSize = "文字大小", fontSizeDesc = "將時鐘大小從 70% 調整至 200%。",
        fontStyle = "文字效果", fontStyleDesc = "選擇簡潔、霓虹發光、陰影或深色背景。",
        fontStyles = { "簡潔", "霓虹發光", "陰影", "深色背景" },
        color = "文字顏色", colorDesc = "選擇預設顏色或自訂 RGB 通道。",
        colorNames = { "自訂", "青色", "白色", "紅色", "綠色", "黃色", "洋紅", "橙色" },
        red = "紅色", redDesc = "紅色通道 (0-255)。",
        green = "綠色", greenDesc = "綠色通道 (0-255)。",
        blue = "藍色", blueDesc = "藍色通道 (0-255)。"
    },
    { -- 15: Japanese
        general = "一般", enabled = "時計を表示", enabledDesc = "ゲームプレイ中に時計を表示します。",
        previewInSettings = "設定画面でプレビュー", previewInSettingsDesc = "Mod設定を調整中も時計を表示したままにします。",
        hideInCombat = "戦闘中は非表示", hideInCombatDesc = "戦闘中に時計を自動的に非表示にします。",
        hideInPhotoMode = "フォトモード中は非表示", hideInPhotoModeDesc = "フォトモード起動中に時計を自動的に非表示にします。",
        hideInBraindance = "ブレインダンス中は非表示", hideInBraindanceDesc = "ブレインダンス中は時計を自動的に非表示にします。",
        clockFormat = "時計の形式",
        clockMode = "時刻ソース", clockModeDesc = "PCの現実時刻、ナイトシティ時刻、または両方を表示します。",
        clockModes = { "現実時刻", "ナイトシティ時刻", "両方 (現実 + NC)" },
        timeFormat = "時刻形式", timeFormatDesc = "24時間表記または12時間表記を選択します。",
        timeFormats = { "24時間表記", "12時間表記" },
        showSeconds = "秒を表示", showSecondsDesc = "表示される現実時刻に秒を含めます。",
        showDate = "日付を表示", showDateDesc = "時刻の横にローカル日付を表示します。",
        dateFormat = "日付形式", dateFormatDesc = "日付スタイルを選択します（EU、US、曜日付き）。",
        dateFormats = { "DD/MM/YYYY", "DD/MM/YY", "MM/DD/YYYY", "曜日 DD/MM" },
        weekdays = { "日", "月", "火", "水", "木", "金", "土" },
        display = "表示", position = "表示位置", positionDesc = "画面上のどこに時計を表示するか選択します。",
        positions = { "左上", "中央上", "右上", "左中央", "中央", "右中央", "左下", "中央下", "右下" },
        offsetX = "水平オフセット (X)", offsetXDesc = "水平位置を微調整します（-200〜+200 px）。",
        offsetY = "垂直オフセット (Y)", offsetYDesc = "垂直位置を微調整します（-200〜+200 px）。",
        opacity = "不透明度", opacityDesc = "時計の透明度を調整します（20%〜100%）。",
        typography = "タイポグラフィ", fontSize = "文字サイズ", fontSizeDesc = "時計のサイズを70%〜200%で調整します。",
        fontStyle = "テキスト効果", fontStyleDesc = "シンプル、ネオン発光、ドロップシャドウ、暗い背景から選択。",
        fontStyles = { "シンプル", "ネオン発光", "ドロップシャドウ", "暗い背景" },
        color = "文字色", colorDesc = "プリセット色を選択するかRGBチャンネルを調整します。",
        colorNames = { "カスタム", "シアン", "ホワイト", "レッド", "グリーン", "イエロー", "マゼンタ", "オレンジ" },
        red = "赤 (Red)", redDesc = "赤色チャンネル (0-255)。",
        green = "緑 (Green)", greenDesc = "緑色チャンネル (0-255)。",
        blue = "青 (Blue)", blueDesc = "青色チャンネル (0-255)。"
    },
    { -- 16: Korean
        general = "일반", enabled = "시계 표시", enabledDesc = "게임 플레이 중 시계를 표시합니다.",
        previewInSettings = "설정에서 미리보기", previewInSettingsDesc = "모드 설정을 조정하는 동안 시계를 계속 표시합니다.",
        hideInCombat = "전투 중 숨기기", hideInCombatDesc = "전투 중일 때 시계를 자동으로 숨깁니다.",
        hideInPhotoMode = "포토 모드에서 숨기기", hideInPhotoModeDesc = "포토 모드 활성화 시 시계를 자동으로 숨깁니다.",
        hideInBraindance = "브레인댄스 중 숨기기", hideInBraindanceDesc = "브레인댄스 세션 중 시계를 자동으로 숨깁니다.",
        clockFormat = "시계 형식",
        clockMode = "시간 소스", clockModeDesc = "실제 PC 시간, 나이트 시티 시간 또는 둘 다 선택합니다.",
        clockModes = { "실제 시간", "나이트 시티 시간", "둘 다 (실제 + NC)" },
        timeFormat = "시간 형식", timeFormatDesc = "24시간제 또는 12시간제를 선택합니다.",
        timeFormats = { "24시간제", "12시간제" },
        showSeconds = "초 표시", showSecondsDesc = "표시되는 실제 시간에 초를 포함합니다.",
        showDate = "날짜 표시", showDateDesc = "시간 옆에 로컬 날짜를 표시합니다.",
        dateFormat = "날짜 형식", dateFormatDesc = "날짜 스타일을 선택합니다 (유럽식, 미국식, 요일 포함).",
        dateFormats = { "DD/MM/YYYY", "DD/MM/YY", "MM/DD/YYYY", "요일 DD/MM" },
        weekdays = { "일", "월", "화", "수", "목", "금", "토" },
        display = "화면", position = "위치", positionDesc = "화면에서 시계가 표시될 위치를 선택합니다.",
        positions = { "왼쪽 상단", "가운데 상단", "오른쪽 상단", "왼쪽 중단", "정중앙", "오른쪽 중단", "왼쪽 하단", "가운데 하단", "오른쪽 하단" },
        offsetX = "가로 오프셋 (X)", offsetXDesc = "가로 위치를 미세 조정합니다 (-200 ~ +200 px).",
        offsetY = "세로 오프셋 (Y)", offsetYDesc = "세로 위치를 미세 조정합니다 (-200 ~ +200 px).",
        opacity = "불투명도", opacityDesc = "시계 투명도를 조절합니다 (20% ~ 100%).",
        typography = "글꼴", fontSize = "텍스트 크기", fontSizeDesc = "시계 크기를 70%에서 200%까지 조절합니다.",
        fontStyle = "텍스트 효과", fontStyleDesc = "깔끔함, 네온 효과, 그림자, 어두운 배경 중 선택합니다.",
        fontStyles = { "깔끔함", "네온 효과", "그림자", "어두운 배경" },
        color = "텍스트 색상", colorDesc = "기본 색상을 선택하거나 RGB 채널을 직접 설정합니다.",
        colorNames = { "사용자 지정", "시안", "화이트", "레드", "그린", "옐로우", "마젠타", "오렌지" },
        red = "빨강 (Red)", redDesc = "빨간색 채널 (0-255).",
        green = "초록 (Green)", greenDesc = "초록색 채널 (0-255).",
        blue = "파랑 (Blue)", blueDesc = "파란색 채널 (0-255)."
    },
    { -- 17: Hindi (Hinglish)
        general = "General", enabled = "Ghadi dikhayein", enabledDesc = "Gameplay ke dauran ghadi dikhayein.",
        previewInSettings = "Menu mein live preview", previewInSettingsDesc = "Settings badalte samay ghadi ko screen par rakhein.",
        hideInCombat = "Combat mein chhupayein", hideInCombatDesc = "Combat ke dauran ghadi ko apne aap chhupayein.",
        hideInPhotoMode = "Photo Mode mein chhupayein", hideInPhotoModeDesc = "Photo Mode chalu hone par ghadi ko chhupayein.",
        hideInBraindance = "Braindance mein chhupayein", hideInBraindanceDesc = "Braindance ke dauran ghadi ko apne aap chhupayein.",
        clockFormat = "Ghadi ka format",
        clockMode = "Samay ka source", clockModeDesc = "Real PC time, Night City time ya dono chunein.",
        clockModes = { "Real time", "Night City time", "Dono (Real + NC)" },
        timeFormat = "Samay ka format", timeFormatDesc = "24-hour ya 12-hour ghadi chunein.",
        timeFormats = { "24-hour", "12-hour" },
        showSeconds = "Seconds dikhayein", showSecondsDesc = "Dikhaye gaye real samay mein seconds shamil karein.",
        showDate = "Tareekh dikhayein", showDateDesc = "Samay ke paas local tareekh dikhayein.",
        dateFormat = "Tareekh ka format", dateFormatDesc = "Tareekh ka style chunein (EU, US ya din ke saath).",
        dateFormats = { "DD/MM/YYYY", "DD/MM/YY", "MM/DD/YYYY", "Din DD/MM" },
        weekdays = { "Rav", "Som", "Man", "Bud", "Gur", "Shu", "Sha" },
        display = "Display", position = "Position", positionDesc = "Chunein ki screen par ghadi kahan dikhegi.",
        positions = { "Top left", "Top center", "Top right", "Middle left", "Center", "Middle right", "Bottom left", "Bottom center", "Bottom right" },
        offsetX = "Horizontal offset (X)", offsetXDesc = "Horizontal position ko fine-tune karein (-200 se +200 px).",
        offsetY = "Vertical offset (Y)", offsetYDesc = "Vertical position ko fine-tune karein (-200 se +200 px).",
        opacity = "Opacity", opacityDesc = "Ghadi ki transparency adjust karein (20% se 100%).",
        typography = "Typography", fontSize = "Text size", fontSizeDesc = "Ghadi ka size 70% se 200% tak adjust karein.",
        fontStyle = "Text effect", fontStyleDesc = "Saaf, neon glow, shadow ya dark background chunein.",
        fontStyles = { "Saaf", "Neon glow", "Shadow", "Dark background" },
        color = "Text color", colorDesc = "Preset rang chunein ya custom RGB channels set karein.",
        colorNames = { "Custom", "Cyan", "White", "Red", "Green", "Yellow", "Magenta", "Orange" },
        red = "Red", redDesc = "Red color channel (0-255).",
        green = "Green", greenDesc = "Green color channel (0-255).",
        blue = "Blue", blueDesc = "Blue color channel (0-255)."
    }
}

local config = {}
for k, v in pairs(DEFAULTS) do
    config[k] = v
end

local menuState = {
    gameplay = false,
    cinematic = false,
    photoMode = false,
    braindance = false,
    pause = false,
    title = false,
    inventory = false,
    hub = false,
    settings = false,
    credits = false,
    saveMenu = false,
    loadMenu = false,
    modSettings = false,
}

local windowFlags = ImGuiWindowFlags.NoDecoration
    + ImGuiWindowFlags.NoBackground
    + ImGuiWindowFlags.NoInputs
    + ImGuiWindowFlags.NoSavedSettings
    + ImGuiWindowFlags.AlwaysAutoResize

local lastTimestamp = -1
local lastNcMinute = -1
local clockText = ""

local function log(message)
    print("[" .. MOD_NAME .. "] " .. message)
end

local function validPosition(value)
    for _, position in ipairs(positions) do
        if position.id == value then
            return true
        end
    end
    return false
end

local function clampInteger(value, minimum, maximum, fallback)
    if type(value) ~= "number" then
        return fallback
    end
    return math.max(minimum, math.min(maximum, math.floor(value)))
end

local function saveConfig()
    lastTimestamp = -1
    lastNcMinute = -1
    local encodedOk, encoded = pcall(json.encode, config)
    if not encodedOk or type(encoded) ~= "string" then
        log("ERROR: could not encode config.json.")
        return false
    end

    local file, err = io.open(CONFIG_PATH, "w")
    if not file then
        log("ERROR: could not write config.json: " .. tostring(err))
        return false
    end

    local writeOk, writeErr = file:write(encoded)
    local closeOk, closeErr = file:close()
    if not writeOk or not closeOk then
        log("ERROR: could not finish writing config.json: " .. tostring(writeErr or closeErr))
        return false
    end
    return true
end

local function loadConfig()
    local file = io.open(CONFIG_PATH, "r")
    if not file then
        saveConfig()
        return
    end

    local contents = file:read("*a")
    file:close()

    local decodedOk, data = pcall(json.decode, contents)
    if not decodedOk or type(data) ~= "table" then
        log("WARNING: config.json is invalid; using defaults until a setting is changed.")
        return
    end

    config.language = clampInteger(data.language, 1, #LOCALES, DEFAULTS.language)
    if type(data.enabled) == "boolean" then config.enabled = data.enabled end
    if type(data.previewInSettings) == "boolean" then config.previewInSettings = data.previewInSettings end
    if type(data.hideInCombat) == "boolean" then config.hideInCombat = data.hideInCombat end
    if type(data.hideInPhotoMode) == "boolean" then config.hideInPhotoMode = data.hideInPhotoMode end
    if type(data.hideInBraindance) == "boolean" then config.hideInBraindance = data.hideInBraindance end
    if type(data.position) == "string" and validPosition(data.position) then
        config.position = data.position
    end
    config.offsetX = clampInteger(data.offsetX, -200, 200, DEFAULTS.offsetX)
    config.offsetY = clampInteger(data.offsetY, -200, 200, DEFAULTS.offsetY)
    config.opacity = clampInteger(data.opacity, 20, 100, DEFAULTS.opacity)
    config.fontSize = clampInteger(data.fontSize, 70, 200, DEFAULTS.fontSize)
    config.fontStyle = clampInteger(data.fontStyle, 1, 4, DEFAULTS.fontStyle)
    config.colorPreset = clampInteger(data.colorPreset, 1, #colorPresets, DEFAULTS.colorPreset)
    config.colorR = clampInteger(data.colorR, 0, 255, DEFAULTS.colorR)
    config.colorG = clampInteger(data.colorG, 0, 255, DEFAULTS.colorG)
    config.colorB = clampInteger(data.colorB, 0, 255, DEFAULTS.colorB)
    config.clockMode = clampInteger(data.clockMode, 1, 3, DEFAULTS.clockMode)
    config.timeFormat = clampInteger(data.timeFormat, 1, 2, DEFAULTS.timeFormat)
    if type(data.showSeconds) == "boolean" then config.showSeconds = data.showSeconds end
    if type(data.showDate) == "boolean" then config.showDate = data.showDate end
    config.dateFormat = clampInteger(data.dateFormat, 1, 4, DEFAULTS.dateFormat)
end

local function getPositionIndex(positionId)
    for index, position in ipairs(positions) do
        if position.id == positionId then
            return index
        end
    end
    return 2
end

local function buildRealTimeHUDOptions(nativeSettings)
    local t = LOCALES[config.language] or LOCALES[1]

    nativeSettings.addSubcategory("/realtimehud/general", t.general)
    nativeSettings.addSwitch(
        "/realtimehud/general", t.enabled, t.enabledDesc,
        config.enabled, DEFAULTS.enabled,
        function(value) config.enabled = value; saveConfig() end
    )
    nativeSettings.addSwitch(
        "/realtimehud/general", t.previewInSettings, t.previewInSettingsDesc,
        config.previewInSettings, DEFAULTS.previewInSettings,
        function(value) config.previewInSettings = value; saveConfig() end
    )
    nativeSettings.addSwitch(
        "/realtimehud/general", t.hideInCombat, t.hideInCombatDesc,
        config.hideInCombat, DEFAULTS.hideInCombat,
        function(value) config.hideInCombat = value; saveConfig() end
    )
    nativeSettings.addSwitch(
        "/realtimehud/general", t.hideInPhotoMode, t.hideInPhotoModeDesc,
        config.hideInPhotoMode, DEFAULTS.hideInPhotoMode,
        function(value) config.hideInPhotoMode = value; saveConfig() end
    )
    nativeSettings.addSwitch(
        "/realtimehud/general", t.hideInBraindance, t.hideInBraindanceDesc,
        config.hideInBraindance, DEFAULTS.hideInBraindance,
        function(value) config.hideInBraindance = value; saveConfig() end
    )

    nativeSettings.addSubcategory("/realtimehud/clock", t.clockFormat)
    nativeSettings.addSelectorString(
        "/realtimehud/clock", t.clockMode, t.clockModeDesc,
        t.clockModes, config.clockMode, DEFAULTS.clockMode,
        function(index) config.clockMode = index; saveConfig() end
    )
    nativeSettings.addSelectorString(
        "/realtimehud/clock", t.timeFormat, t.timeFormatDesc,
        t.timeFormats, config.timeFormat, DEFAULTS.timeFormat,
        function(index) config.timeFormat = index; saveConfig() end
    )
    nativeSettings.addSwitch(
        "/realtimehud/clock", t.showSeconds, t.showSecondsDesc,
        config.showSeconds, DEFAULTS.showSeconds,
        function(value) config.showSeconds = value; saveConfig() end
    )
    nativeSettings.addSwitch(
        "/realtimehud/clock", t.showDate, t.showDateDesc,
        config.showDate, DEFAULTS.showDate,
        function(value) config.showDate = value; saveConfig() end
    )
    nativeSettings.addSelectorString(
        "/realtimehud/clock", t.dateFormat, t.dateFormatDesc,
        t.dateFormats, config.dateFormat, DEFAULTS.dateFormat,
        function(index) config.dateFormat = index; saveConfig() end
    )

    nativeSettings.addSubcategory("/realtimehud/position", t.display)
    nativeSettings.addSelectorString(
        "/realtimehud/position", t.position, t.positionDesc,
        t.positions, getPositionIndex(config.position), getPositionIndex(DEFAULTS.position),
        function(index)
            local selected = positions[index]
            if selected then config.position = selected.id; saveConfig() end
        end
    )
    nativeSettings.addRangeInt(
        "/realtimehud/position", t.offsetX, t.offsetXDesc,
        -200, 200, 2, config.offsetX, DEFAULTS.offsetX,
        function(value) config.offsetX = value; saveConfig() end
    )
    nativeSettings.addRangeInt(
        "/realtimehud/position", t.offsetY, t.offsetYDesc,
        -200, 200, 2, config.offsetY, DEFAULTS.offsetY,
        function(value) config.offsetY = value; saveConfig() end
    )
    nativeSettings.addRangeInt(
        "/realtimehud/position", t.opacity, t.opacityDesc,
        20, 100, 5, config.opacity, DEFAULTS.opacity,
        function(value) config.opacity = value; saveConfig() end
    )

    nativeSettings.addSubcategory("/realtimehud/typography", t.typography)
    nativeSettings.addRangeInt(
        "/realtimehud/typography", t.fontSize, t.fontSizeDesc,
        70, 200, 5, config.fontSize, DEFAULTS.fontSize,
        function(value) config.fontSize = value; saveConfig() end
    )
    nativeSettings.addSelectorString(
        "/realtimehud/typography", t.fontStyle, t.fontStyleDesc,
        t.fontStyles, config.fontStyle, DEFAULTS.fontStyle,
        function(index) config.fontStyle = index; saveConfig() end
    )

    local colorOptions = {}
    local changingFromPreset = false
    nativeSettings.addSubcategory("/realtimehud/color", t.color)
    colorOptions.preset = nativeSettings.addSelectorString(
        "/realtimehud/color", t.color, t.colorDesc,
        t.colorNames, config.colorPreset, DEFAULTS.colorPreset,
        function(index)
            local preset = colorPresets[index]
            if not preset then return end
            config.colorPreset = index
            if index ~= 1 then
                changingFromPreset = true
                config.colorR = preset.r
                config.colorG = preset.g
                config.colorB = preset.b
                nativeSettings.setOption(colorOptions.red, config.colorR)
                nativeSettings.setOption(colorOptions.green, config.colorG)
                nativeSettings.setOption(colorOptions.blue, config.colorB)
                changingFromPreset = false
            end
            saveConfig()
        end
    )

    local function onCustomColorChanged(channel, value)
        config[channel] = value
        if not changingFromPreset and config.colorPreset ~= 1 then
            config.colorPreset = 1
            nativeSettings.setOption(colorOptions.preset, 1)
        end
        saveConfig()
    end

    colorOptions.red = nativeSettings.addRangeInt(
        "/realtimehud/color", t.red, t.redDesc,
        0, 255, 1, config.colorR, DEFAULTS.colorR,
        function(value) onCustomColorChanged("colorR", value) end
    )
    colorOptions.green = nativeSettings.addRangeInt(
        "/realtimehud/color", t.green, t.greenDesc,
        0, 255, 1, config.colorG, DEFAULTS.colorG,
        function(value) onCustomColorChanged("colorG", value) end
    )
    colorOptions.blue = nativeSettings.addRangeInt(
        "/realtimehud/color", t.blue, t.blueDesc,
        0, 255, 1, config.colorB, DEFAULTS.colorB,
        function(value) onCustomColorChanged("colorB", value) end
    )
end

local function buildSettings()
    local nativeSettings = GetMod("nativeSettings")
    if not nativeSettings then
        log("Native Settings UI is not installed; the clock still works with defaults.")
        return
    end

    nativeSettings.addTab("/realtimehud", "RealTimeHUD")
    nativeSettings.addSubcategory("/realtimehud/lang", "Language / Idioma")
    nativeSettings.addSelectorString(
        "/realtimehud/lang",
        "Language / Idioma",
        "Select menu language.",
        LANG_NAMES,
        config.language,
        DEFAULTS.language,
        function(index)
            config.language = index
            saveConfig()
            nativeSettings.removeSubcategory("/realtimehud/general")
            nativeSettings.removeSubcategory("/realtimehud/clock")
            nativeSettings.removeSubcategory("/realtimehud/position")
            nativeSettings.removeSubcategory("/realtimehud/typography")
            nativeSettings.removeSubcategory("/realtimehud/color")
            buildRealTimeHUDOptions(nativeSettings)
        end
    )

    buildRealTimeHUDOptions(nativeSettings)
end

local function getCurrentSceneTier()
    local ok, sceneTier = pcall(function()
        local player = Game.GetPlayer()
        if not player then return nil end

        local blackboardDefs = Game.GetAllBlackboardDefs()
        local blackboard = Game.GetBlackboardSystem():GetLocalInstanced(
            player:GetEntityID(),
            blackboardDefs.PlayerStateMachine
        )
        return blackboard:GetInt(blackboardDefs.PlayerStateMachine.SceneTier)
    end)

    if not ok then
        return nil
    end
    return sceneTier
end

local function syncInitialGameplayState()
    pcall(function()
        local player = Game.GetPlayer()
        if player and player:IsAttached() then
            menuState.gameplay = true
            local sceneTier = getCurrentSceneTier()
            menuState.cinematic = type(sceneTier) == "number" and sceneTier >= 3
        end
    end)
end

local function observeMenuState()
    Observe("QuestTrackerGameController", "OnInitialize", function()
        menuState.gameplay = true
        local sceneTier = getCurrentSceneTier()
        menuState.cinematic = type(sceneTier) ~= "number" or sceneTier >= 3
    end)
    Observe("QuestTrackerGameController", "OnUninitialize", function()
        menuState.gameplay = false
        menuState.cinematic = false
    end)
    Observe("PlayerVisionModeController", "OnRestrictedSceneChanged", function(_, sceneTier)
        if type(sceneTier) ~= "number" then sceneTier = _ end
        if type(sceneTier) ~= "number" then return end
        menuState.cinematic = sceneTier >= 3
    end)
    Observe("PauseMenuGameController", "OnInitialize", function() menuState.pause = true end)
    Observe("PauseMenuGameController", "OnUninitialize", function() menuState.pause = false end)
    Observe("SingleplayerMenuGameController", "OnInitialize", function() menuState.title = true end)
    Observe("SingleplayerMenuGameController", "OnUninitialize", function() menuState.title = false end)
    Observe("gameuiInventoryGameController", "OnInitialize", function() menuState.inventory = true end)
    Observe("gameuiInventoryGameController", "OnUninitialize", function() menuState.inventory = false end)
    Observe("MenuHubGameController", "OnInitialize", function() menuState.hub = true end)
    Observe("MenuHubGameController", "OnUninitialize", function() menuState.hub = false end)
    Observe("SettingsMainGameController", "OnInitialize", function() menuState.settings = true end)
    Observe("SettingsMainGameController", "OnUninitialize", function() menuState.settings = false end)
    Observe("CreditsGameController", "OnInitialize", function() menuState.credits = true end)
    Observe("CreditsGameController", "OnUpdate", function() menuState.credits = true end)
    Observe("CreditsGameController", "OnUninitialize", function() menuState.credits = false end)
    Observe("MenuScenario_FinalBoards", "OnEnterScenario", function() menuState.credits = true end)
    Observe("MenuScenario_FinalBoards", "OnLeaveScenario", function() menuState.credits = false end)
    Observe("MenuScenario_FinalBoardsEp1", "OnEnterScenario", function() menuState.credits = true end)
    Observe("MenuScenario_FinalBoardsEp1", "OnLeaveScenario", function() menuState.credits = false end)
    Observe("MenuScenario_CreditsPickerPause", "OnEnterScenario", function() menuState.credits = true end)
    Observe("MenuScenario_CreditsPickerPause", "OnLeaveScenario", function() menuState.credits = false end)
    Observe("MenuScenario_CreditsPicker", "OnEnterScenario", function() menuState.credits = true end)
    Observe("MenuScenario_CreditsPicker", "OnLeaveScenario", function() menuState.credits = false end)
    Observe("MenuScenario_Credits", "OnEnterScenario", function() menuState.credits = true end)
    Observe("MenuScenario_Credits", "OnLeaveScenario", function() menuState.credits = false end)
    Observe("MenuScenario_CreditsEp1", "OnEnterScenario", function() menuState.credits = true end)
    Observe("MenuScenario_CreditsEp1", "OnLeaveScenario", function() menuState.credits = false end)
    Observe("SaveGameMenuGameController", "OnInitialize", function() menuState.saveMenu = true end)
    Observe("SaveGameMenuGameController", "OnUninitialize", function() menuState.saveMenu = false end)
    Observe("LoadGameMenuGameController", "OnInitialize", function() menuState.loadMenu = true end)
    Observe("LoadGameMenuGameController", "OnUninitialize", function() menuState.loadMenu = false end)
    Observe("ModStngsMainGameController", "OnInitialize", function() menuState.modSettings = true end)
    Observe("ModStngsMainGameController", "OnUninitialize", function() menuState.modSettings = false end)
end

local inCombatCache = false
local stateTimer = 0

local function canShowClock()
    if not config.enabled or not menuState.gameplay then
        return false
    end

    local sysHandler = Game.GetSystemRequestsHandler()
    if not sysHandler or sysHandler:IsPreGame() then
        return false
    end

    local player = Game.GetPlayer()
    if not player or not player:IsAttached() then
        return false
    end

    if sysHandler:IsGamePaused() then
        if (menuState.modSettings or menuState.settings) and not menuState.saveMenu and not menuState.loadMenu and not menuState.credits and config.previewInSettings then
            return true
        end
        return false
    end

    if menuState.cinematic or menuState.pause or menuState.title or menuState.inventory or menuState.hub or menuState.settings or menuState.credits or menuState.saveMenu or menuState.loadMenu or menuState.modSettings then
        return false
    end
    if config.hideInPhotoMode and menuState.photoMode then
        return false
    end
    if config.hideInBraindance and menuState.braindance then
        return false
    end
    if config.hideInCombat and inCombatCache then
        return false
    end
    return true
end


local function formatRealTime(timestamp)
    local timeFormat = config.timeFormat == 2 and "%I:%M" or "%H:%M"
    if config.showSeconds then
        timeFormat = timeFormat .. ":%S"
    end
    if config.timeFormat == 2 then
        timeFormat = timeFormat .. " %p"
    end

    local formatted = os.date(timeFormat, timestamp)
    if config.timeFormat == 2 then
        formatted = formatted:gsub("^0", "")
    end

    if config.showDate then
        local dateStr = ""
        if config.dateFormat == 4 then
            local t = LOCALES[config.language] or LOCALES[1]
            local dateTable = os.date("*t", timestamp)
            local dayName = (t.weekdays and t.weekdays[dateTable.wday]) or os.date("%a", timestamp)
            dateStr = dayName .. " " .. os.date("%d/%m", timestamp)
        else
            local datePatterns = { "%d/%m/%Y", "%d/%m/%y", "%m/%d/%Y" }
            local dateFormat = datePatterns[config.dateFormat] or "%d/%m/%Y"
            dateStr = os.date(dateFormat, timestamp)
        end
        formatted = formatted .. " | " .. dateStr
    end

    return formatted
end

local function getNightCityTime()
    local ncHours, ncMinutes = 0, 0
    local ok = pcall(function()
        local gt = Game.GetTimeSystem():GetGameTime()
        ncHours = gt:Hours()
        ncMinutes = gt:Minutes()
    end)
    if not ok then
        return "NC --:--", -1
    end

    local minuteKey = ncHours * 60 + ncMinutes
    if config.timeFormat == 2 then
        local suffix = ncHours >= 12 and "PM" or "AM"
        local h12 = ncHours % 12
        if h12 == 0 then h12 = 12 end
        return string.format("NC %d:%02d %s", h12, ncMinutes, suffix), minuteKey
    else
        return string.format("NC %02d:%02d", ncHours, ncMinutes), minuteKey
    end
end

local function updateClockText()
    local timestamp = os.time()
    local ncText, ncMinute = "", -1

    if config.clockMode == 2 or config.clockMode == 3 then
        ncText, ncMinute = getNightCityTime()
    end

    if timestamp == lastTimestamp and ncMinute == lastNcMinute and clockText ~= "" then
        return
    end

    if config.clockMode == 1 then
        clockText = formatRealTime(timestamp)
    elseif config.clockMode == 2 then
        clockText = ncText
    else
        clockText = formatRealTime(timestamp) .. "  |  " .. ncText
    end

    lastTimestamp = timestamp
    lastNcMinute = ncMinute
end

local function drawClock()
    if not canShowClock() then
        return
    end

    local screenWidth, screenHeight = GetDisplayResolution()
    if type(screenWidth) ~= "number" or type(screenHeight) ~= "number" then
        return
    end

    updateClockText()

    local selectedPosition = positions[getPositionIndex(config.position)]
    local xPositions = { 18, screenWidth / 2, screenWidth - 18 }
    local yPositions = { 18, screenHeight / 2, screenHeight - 18 }
    local pivots = { 0, 0.5, 1 }
    local column = selectedPosition.column
    local row = selectedPosition.row
    local x = xPositions[column] + config.offsetX
    local y = yPositions[row] + config.offsetY
    local pivotX = pivots[column]
    local pivotY = pivots[row]

    local red = config.colorR / 255
    local green = config.colorG / 255
    local blue = config.colorB / 255
    local masterAlpha = config.opacity / 100
    local withBackdrop = (config.fontStyle == 4)

    ImGui.SetNextWindowPos(x, y, ImGuiCond.Always, pivotX, pivotY)
    local flags = windowFlags
    if withBackdrop then
        flags = flags - ImGuiWindowFlags.NoBackground
        ImGui.SetNextWindowBgAlpha(0.55 * masterAlpha)
        ImGui.PushStyleColor(ImGuiCol.WindowBg, 0.04, 0.05, 0.07, 1.0)
        ImGui.PushStyleVar(ImGuiStyleVar.WindowRounding, 6.0)
        ImGui.PushStyleVar(ImGuiStyleVar.WindowPadding, 10.0, 5.0)
    else
        ImGui.SetNextWindowBgAlpha(0)
    end

    if ImGui.Begin(WINDOW_TITLE, flags) then
        ImGui.SetWindowFontScale(config.fontSize / 100)
        local startX, startY = ImGui.GetCursorPos()

        if config.fontStyle == 2 then
            for ox = -1, 1, 2 do
                for oy = -1, 1, 2 do
                    ImGui.SetCursorPos(startX + ox, startY + oy)
                    ImGui.PushStyleColor(ImGuiCol.Text, red, green, blue, 0.28 * masterAlpha)
                    ImGui.Text(clockText)
                    ImGui.PopStyleColor()
                end
            end
        elseif config.fontStyle == 3 then
            ImGui.SetCursorPos(startX + 2, startY + 2)
            ImGui.PushStyleColor(ImGuiCol.Text, 0, 0, 0, 0.85 * masterAlpha)
            ImGui.Text(clockText)
            ImGui.PopStyleColor()
        end

        ImGui.SetCursorPos(startX, startY)
        ImGui.PushStyleColor(ImGuiCol.Text, red, green, blue, masterAlpha)
        ImGui.Text(clockText)
        ImGui.PopStyleColor()
        ImGui.SetWindowFontScale(1)
    end

    ImGui.End()
    if withBackdrop then
        ImGui.PopStyleVar(2)
        ImGui.PopStyleColor()
    end
end

registerForEvent("onUpdate", function(delta)
    if not menuState.gameplay then
        inCombatCache = false
        menuState.photoMode = false
        menuState.braindance = false
        return
    end

    stateTimer = stateTimer + delta
    if stateTimer < 0.25 then return end
    stateTimer = 0

    pcall(function()
        local player = Game.GetPlayer()
        inCombatCache = config.hideInCombat and player ~= nil and player:IsInCombat()

        local pmSys = Game.GetPhotoModeSystem()
        menuState.photoMode = config.hideInPhotoMode and pmSys ~= nil and pmSys:IsPhotoModeActive()

        local bbDefs = Game.GetAllBlackboardDefs()
        local bdBB = Game.GetBlackboardSystem():Get(bbDefs.Braindance)
        menuState.braindance = config.hideInBraindance and bdBB ~= nil and bdBB:GetBool(bbDefs.Braindance.IsActive)
    end)
end)

registerForEvent("onInit", function()
    loadConfig()
    observeMenuState()
    syncInitialGameplayState()
    pcall(buildSettings)
    log("Loaded. Local time & Night City time ready.")
end)

registerForEvent("onDraw", drawClock)
