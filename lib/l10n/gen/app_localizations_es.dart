// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'AI Vision Assistant';

  @override
  String get appShortName => 'AI Vision';

  @override
  String get splashTagline => 'Tu entorno, contado con claridad';

  @override
  String get splashStarting => 'AI Vision Assistant se está iniciando';

  @override
  String get onbTitle1 => 'Comprende tu entorno';

  @override
  String get onbBody1 =>
      'Apunta el teléfono hacia delante. La IA del dispositivo te habla de objetos cotidianos que ve la cámara, como personas, vehículos, sillas y mesas.';

  @override
  String get onbTitle2 => 'Entérate antes de los obstáculos';

  @override
  String get onbBody2 =>
      'Primero se anuncian los objetos en tu camino, con su dirección: izquierda, delante o derecha. La app nunca inventa una distancia que no puede medir.';

  @override
  String get onbNote2 =>
      'Es una herramienta de apoyo. Sigue usando tu bastón blanco, tu perro guía y tu entrenamiento de movilidad.';

  @override
  String get onbTitle3 => 'Habla en tu idioma';

  @override
  String get onbBody3 =>
      'Pregunta «¿Qué hay delante de mí?» en español, inglés, urdu o hindi. Las respuestas se basan solo en lo que la cámara ha visto hace poco.';

  @override
  String get onbTitle4 => 'Privada por diseño';

  @override
  String get onbBody4 =>
      'La cámara y el micrófono solo se encienden cuando tú los activas. Las imágenes se procesan en tu teléfono y nunca se suben.';

  @override
  String get onbNote4 => 'Pediremos permiso de cámara y micrófono solo cuando uses esas funciones por primera vez.';

  @override
  String get onbSkip => 'Omitir';

  @override
  String get onbSkipLabel => 'Omitir introducción';

  @override
  String get onbNext => 'Siguiente';

  @override
  String get onbGetStarted => 'Empezar';

  @override
  String onbPageOf(int page, int total) {
    return 'Página $page de $total';
  }

  @override
  String get greetingMorning => 'Buenos días';

  @override
  String get greetingAfternoon => 'Buenas tardes';

  @override
  String get greetingEvening => 'Buenas noches';

  @override
  String get homeSubtitle => 'Hola. Listo cuando tú lo estés.';

  @override
  String get homeBackgroundStopped =>
      'La detección se detuvo al salir de la app para proteger tu privacidad. Vuelve a iniciarla cuando la necesites.';

  @override
  String get dismiss => 'Cerrar';

  @override
  String get settings => 'Ajustes';

  @override
  String get sectionStatus => 'Estado';

  @override
  String get sectionQuickActions => 'Accesos rápidos';

  @override
  String get statusCamera => 'Cámara';

  @override
  String get statusOn => 'Activa';

  @override
  String get statusOff => 'Apagada';

  @override
  String get statusPaused => 'En pausa';

  @override
  String get statusStarting => 'Iniciando';

  @override
  String get cameraCaptionOn => 'Detectando a tu alrededor';

  @override
  String get cameraCaptionPaused => 'Cámara abierta, sin analizar';

  @override
  String get cameraCaptionStarting => 'Abriendo la cámara';

  @override
  String get cameraCaptionOff => 'Solo se enciende al iniciar la detección';

  @override
  String get smartDetection => 'Detección inteligente';

  @override
  String get smartCaptionOn => 'Solo se anuncian los cambios importantes';

  @override
  String get smartCaptionOff => 'Se anuncian todos los objetos reconocidos';

  @override
  String get voiceLanguage => 'Idioma de voz';

  @override
  String get voiceCaption => 'Avisos y respuestas';

  @override
  String voiceNotInstalled(String language) {
    return 'Voz en $language no instalada';
  }

  @override
  String get battery => 'Batería';

  @override
  String get batteryAdaptive => 'Adaptativa';

  @override
  String get batteryIdle => 'En reposo';

  @override
  String get batteryCaptionAdaptive => 'El ritmo de análisis se adapta a tu teléfono';

  @override
  String get batteryCaptionIdle => 'Nada se ejecuta en segundo plano';

  @override
  String get voiceAssistant => 'Asistente de voz';

  @override
  String get voiceAssistantSubtitle => 'Pregunta sobre tu entorno';

  @override
  String get detectionResults => 'Resultados de detección';

  @override
  String get noAlertsYet => 'Aún no hay alertas';

  @override
  String recentAlertsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alertas recientes',
      one: '1 alerta reciente',
    );
    return '$_temp0';
  }

  @override
  String get helpSafety => 'Ayuda y seguridad';

  @override
  String get helpSafetySubtitle => 'Cómo usar la app y sus límites';

  @override
  String get settingsSubtitle => 'Idioma, voz, alertas y privacidad';

  @override
  String get safetyTitle => 'Una herramienta de apoyo, no un sustituto';

  @override
  String get safetyBody => 'Sigue usando tu bastón blanco, tu perro guía y tu entrenamiento de movilidad.';

  @override
  String get safetyLink => 'Leer la guía de seguridad';

  @override
  String get safetyLabel =>
      'Seguridad: es una herramienta de apoyo. Sigue usando tu bastón blanco o tu perro guía. Abre la guía de seguridad.';

  @override
  String get liveDetection => 'Detección en vivo';

  @override
  String get heroBody =>
      'Escucha lo que hay a tu alrededor: objetos, en qué lado están y posibles obstáculos en tu camino.';

  @override
  String get heroReady => 'Lista · funciona sin conexión';

  @override
  String get heroDetecting => 'Detectando';

  @override
  String get heroStarting => 'Iniciando…';

  @override
  String get heroNeedsAttention => 'Requiere atención';

  @override
  String detectionStatusLabel(String status) {
    return 'Estado de la detección: $status';
  }

  @override
  String get startDetection => 'Iniciar detección';

  @override
  String get stopDetection => 'Detener detección';

  @override
  String get openCameraView => 'Abrir vista de cámara';

  @override
  String get heroPrivacy => 'Funciona en tu teléfono. Las imágenes de la cámara nunca se suben.';

  @override
  String get camBack => 'Volver al inicio. La detección sigue activa.';

  @override
  String camStatus(String status) {
    return 'Estado: $status';
  }

  @override
  String get camNotRunning => 'Sin funcionar';

  @override
  String get camStopped => 'Detenida';

  @override
  String camVoice(String language) {
    return 'Voz: $language';
  }

  @override
  String get camPreview => 'Vista previa de la cámara';

  @override
  String get camStartingLabel => 'Iniciando la cámara';

  @override
  String get camStartingText => 'Iniciando cámara…';

  @override
  String get camCouldNotStart => 'No se pudo iniciar la detección';

  @override
  String get openSettings => 'Abrir Ajustes';

  @override
  String get tryAgain => 'Reintentar';

  @override
  String get backToHome => 'Volver al inicio';

  @override
  String get lastAlert => 'Última alerta';

  @override
  String get allResults => 'Ver todo';

  @override
  String get camListening => 'Observando la cámara…';

  @override
  String get camNothing => 'Ahora no se reconoce nada';

  @override
  String get pause => 'Pausa';

  @override
  String get resume => 'Reanudar';

  @override
  String get ask => 'Preguntar';

  @override
  String get stop => 'Detener';

  @override
  String hazardAlert(String text) {
    return 'Alerta de peligro: $text';
  }

  @override
  String chipLabel(String label, String direction, int percent) {
    return '$label, $direction, $percent por ciento de confianza';
  }

  @override
  String get problemCameraDenied =>
      'Se necesita permiso de cámara para detectar objetos. Toca Iniciar detección para permitirlo.';

  @override
  String get problemCameraBlocked =>
      'El acceso a la cámara está desactivado para esta app. Abre Ajustes para permitirlo.';

  @override
  String get problemCameraRestricted => 'El acceso a la cámara está restringido en este dispositivo.';

  @override
  String get problemNoCamera => 'No se encontró ninguna cámara utilizable en este dispositivo.';

  @override
  String get problemModelMissing =>
      'El modelo de IA del dispositivo no está instalado, así que la detección no puede funcionar.';

  @override
  String get problemDetectionFailed => 'La detección se detuvo porque el modelo de IA falló varias veces.';

  @override
  String get dirLeft => 'Izquierda';

  @override
  String get dirAhead => 'Delante';

  @override
  String get dirRight => 'Derecha';

  @override
  String get catVehicle => 'Vehículo';

  @override
  String get catPerson => 'Persona';

  @override
  String get catAnimal => 'Animal';

  @override
  String get catObstacle => 'Obstáculo';

  @override
  String get catTraffic => 'Control de tráfico';

  @override
  String get catObject => 'Objeto';

  @override
  String get levelHigh => 'Prioridad alta';

  @override
  String get levelCaution => 'Precaución';

  @override
  String get levelInfo => 'Info';

  @override
  String get distanceNotMeasured =>
      'Distancia: no medida. No hay un sensor ni un modelo de profundidad validado, así que nunca se estima la distancia.';

  @override
  String get inViewNow => 'A la vista ahora';

  @override
  String get recentAlerts => 'Alertas recientes';

  @override
  String get noAlertsBody =>
      'Las alertas aparecen aquí mientras la detección está activa. Solo se guardan hasta que cierras la app.';

  @override
  String get now => 'ahora';

  @override
  String secondsAgo(int n) {
    return 'hace $n s';
  }

  @override
  String minutesAgo(int n) {
    return 'hace $n min';
  }

  @override
  String hoursAgo(int n) {
    return 'hace $n h';
  }

  @override
  String confidence(int percent) {
    return '$percent% de confianza';
  }

  @override
  String get detectionOn => 'Detección activa';

  @override
  String get detectionOff => 'Detección apagada';

  @override
  String get tapToSpeak => 'Toca para hablar';

  @override
  String get listeningCancel => 'Escuchando… toca para cancelar';

  @override
  String get thinking => 'Pensando…';

  @override
  String get speaking => 'Hablando…';

  @override
  String get cancelListening => 'Cancelar escucha';

  @override
  String get speakCommand => 'Decir un comando';

  @override
  String get speakHint => 'Pregunta, por ejemplo, qué hay delante de mí';

  @override
  String get youSaid => 'Dijiste';

  @override
  String get answer => 'Respuesta';

  @override
  String get stopSpeaking => 'Dejar de hablar';

  @override
  String get repeatAlert => 'Repetir alerta';

  @override
  String get trySaying => 'Prueba a decir';

  @override
  String get runCommand => 'Ejecutar este comando';

  @override
  String get assistantFooter =>
      'Las respuestas se basan solo en lo que la cámara vio en los últimos segundos. Los comandos de voz usan el reconocimiento de voz integrado del teléfono, que en algunos teléfonos puede procesar el audio en línea.';

  @override
  String get micBlocked => 'El acceso al micrófono está desactivado para esta app. Abre Ajustes para permitirlo.';

  @override
  String get micNeeded => 'Se necesita permiso de micrófono para los comandos de voz.';

  @override
  String get listenUnavailable => 'El reconocimiento de voz no está disponible en este teléfono.';

  @override
  String get listenNoSpeech => 'No he oído nada.';

  @override
  String get listenNoMatch => 'No te he entendido. Inténtalo de nuevo.';

  @override
  String get listenNetwork => 'En este teléfono el reconocimiento de voz necesita conexión a internet.';

  @override
  String get listenFailed => 'El reconocimiento de voz falló. Inténtalo de nuevo.';

  @override
  String listenFallback(String requested, String used) {
    return 'El reconocimiento de voz en $requested no está disponible en este teléfono, así que escuché en $used.';
  }

  @override
  String voiceFallbackWarning(String requested, String used) {
    return 'La voz en $requested no está instalada en este teléfono, así que los avisos son en $used. Puedes añadir una voz en $requested en los ajustes de texto a voz del teléfono.';
  }

  @override
  String get sectionVoice => 'Voz';

  @override
  String get announcementLanguage => 'Idioma de los avisos';

  @override
  String get announcementLanguageCaption => 'Se usa para alertas habladas, respuestas y comandos de voz.';

  @override
  String get speakingSpeed => 'Velocidad de voz';

  @override
  String get speedSlow => 'Lenta';

  @override
  String get speedNormal => 'Normal';

  @override
  String get speedFast => 'Rápida';

  @override
  String get voiceVolume => 'Volumen de voz';

  @override
  String get testVoice => 'Probar voz';

  @override
  String get sectionAlerts => 'Alertas';

  @override
  String get smartDetectionCaption => 'Anuncia solo los objetos importantes para caminar, y solo cuando algo cambia.';

  @override
  String get frequency => 'Frecuencia de avisos';

  @override
  String get frequencyCaption => 'Cuándo puede volver a anunciarse el mismo objeto.';

  @override
  String get freqLow => 'Menos';

  @override
  String get freqNormal => 'Normal';

  @override
  String get freqHigh => 'Más';

  @override
  String get sensitivity => 'Sensibilidad de alertas';

  @override
  String get sensitivityCaption =>
      'Con más sensibilidad también se anuncian detecciones menos seguras, con más errores.';

  @override
  String get sensLow => 'Baja';

  @override
  String get sensNormal => 'Normal';

  @override
  String get sensHigh => 'Alta';

  @override
  String get sectionFeedback => 'Respuesta';

  @override
  String get haptics => 'Vibración';

  @override
  String get hapticsCaption => 'Vibra con los botones, al iniciar y detener, y con fuerza en alertas urgentes.';

  @override
  String get sounds => 'Efectos de sonido';

  @override
  String get soundsCaption => 'Un clic corto al iniciar, detener o pausar la detección.';

  @override
  String get sectionAppearance => 'Apariencia';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get sectionLanguage => 'Idioma';

  @override
  String get appLanguage => 'Idioma de la app';

  @override
  String get appLanguageCaption => 'Idioma de las pantallas de la app.';

  @override
  String get langSystem => 'Teléfono';

  @override
  String get sectionPrivacy => 'Privacidad';

  @override
  String get privacyFrames => 'Las imágenes de la cámara se procesan en este teléfono. No se sube ninguna imagen.';

  @override
  String get privacyMic =>
      'El micrófono solo se usa mientras das un comando de voz. El reconocedor integrado del teléfono (Apple o Google) convierte la voz en texto y en algunos teléfonos funciona en línea.';

  @override
  String get privacyNoAccount =>
      'Sin cuenta, sin rastreo, sin anuncios. Los ajustes se guardan solo en este dispositivo.';

  @override
  String get privacyPermissions =>
      'Puedes cambiar el acceso a la cámara y al micrófono en cualquier momento en los Ajustes del teléfono.';

  @override
  String get sectionAbout => 'Acerca de';

  @override
  String get modelTitle => 'Modelo de IA en el dispositivo';

  @override
  String modelBody(String name, String license) {
    return '$name, $license. Reconoce sin conexión 80 tipos de objetos cotidianos, como personas, vehículos, sillas, mesas y animales. Aún no detecta escaleras, baches, puertas, paredes ni distancias.';
  }

  @override
  String aboutVersion(String version) {
    return 'AI Vision Assistant $version. Una herramienta de apoyo que no sustituye al bastón blanco, al perro guía ni al entrenamiento en orientación y movilidad.';
  }

  @override
  String get helpNoticeTitle => 'Aviso de seguridad importante';

  @override
  String get helpNoticeBody =>
      'AI Vision Assistant es una herramienta de apoyo. NO sustituye al bastón blanco, al perro guía ni al entrenamiento en orientación y movilidad. Puede pasar por alto objetos, confundirlos o tardar en responder. Confía siempre en tus ayudas de movilidad principales.';

  @override
  String get helpUseTitle => 'Cómo usar la app';

  @override
  String get helpUse1 => 'Sujeta el teléfono en vertical a la altura del pecho, con la cámara trasera hacia delante.';

  @override
  String get helpUse2 => 'Muévete despacio para que la cámara tenga tiempo de entender la escena.';

  @override
  String get helpUse3 => 'Usa auriculares en lugares ruidosos para oír bien las alertas.';

  @override
  String get helpStartTitle => 'Iniciar y detener la detección';

  @override
  String get helpStart1 =>
      'Toca el botón grande Iniciar detección en la pantalla de inicio. Es el primer botón después del saludo.';

  @override
  String get helpStart2 =>
      'La cámara solo se enciende al iniciar la detección y se apaga al detenerla o al salir de la app.';

  @override
  String get helpStart3 => 'Pausa mantiene la cámara abierta pero deja de analizar y hablar. Detener apaga la cámara.';

  @override
  String get helpVoiceTitle => 'Comandos de voz';

  @override
  String get helpVoice1 =>
      'Abre el Asistente de voz y toca el micrófono, o toca Preguntar en la pantalla de la cámara.';

  @override
  String get helpVoice2 =>
      'Di, por ejemplo: «¿Qué hay delante de mí?», «¿Está despejado el camino?», «¿Qué hay a mi izquierda?», «Describe lo que hay alrededor».';

  @override
  String get helpVoice3 => '«Silencio» y «Repite la última alerta» funcionan en cualquier momento.';

  @override
  String get helpVoice4 => 'Los comandos funcionan en el idioma de avisos que elijas en Ajustes.';

  @override
  String get helpCanTitle => 'Lo que la app puede reconocer';

  @override
  String get helpCan1 =>
      '80 tipos de objetos cotidianos, como personas, coches, autobuses, bicicletas, motos, perros, sillas, bancos, mesas, semáforos y señales de stop.';

  @override
  String get helpCan2 => 'En qué lado está un objeto: izquierda, delante o derecha.';

  @override
  String get helpCantTitle => 'No disponible en esta versión';

  @override
  String get helpCant1 =>
      'Escaleras y escalones, baches, puertas y paredes: necesitan modelos específicos y validados que no están instalados.';

  @override
  String get helpCant2 => 'La mayoría de las señales de tráfico: solo se reconocen las de stop y los semáforos.';

  @override
  String get helpCant3 =>
      'Distancia: la app nunca estima distancias. Nunca dirá que un camino está completamente despejado.';

  @override
  String get helpLimitsTitle => 'Limitaciones conocidas';

  @override
  String get helpLimits1 => 'La poca luz, los reflejos, la lluvia y el movimiento rápido reducen la precisión.';

  @override
  String get helpLimits2 =>
      'Los idiomas hablados dependen de las voces instaladas en tu teléfono. Si falta una voz, la app te lo indica y usa el inglés.';

  @override
  String get helpPrivacyTitle => 'Privacidad';

  @override
  String get helpPrivacy1 => 'Las imágenes de la cámara se procesan en tu teléfono y nunca se suben.';

  @override
  String get helpPrivacy2 => 'El micrófono solo se usa mientras das un comando de voz.';

  @override
  String get helpPrivacy3 => 'Sin cuenta, sin rastreo y sin publicidad.';
}
