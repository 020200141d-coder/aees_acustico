// ============================================================================
//  seed_data_service.dart
//
//  DATOS DE DEMOSTRACIÓN — carga 35 equipos AV reales en Firestore.
//
//  ¿Por qué existe esto?
//  En un proyecto académico/demo, la base de datos empieza vacía.
//  Este servicio permite llenar el inventario con un solo tap desde
//  el AdminDashboard → Tab Resumen → "Cargar inventario demo".
//
//  Seguridad anti-duplicados:
//  Antes de cargar, verifica si ya existen 5+ documentos en la colección.
//  Si ya hay datos, no hace nada y devuelve un mensaje informativo.
//
//  Los precios están en Soles peruanos (S/.) y reflejan valores reales
//  del mercado de renta AV en Lima, Perú (2024).
//
//  Uso:
//   final msg = await SeedDataService.cargarInventario();
//   // msg = "Se cargaron 35 equipos" o "El inventario ya tiene datos"
// ============================================================================

import 'package:cloud_firestore/cloud_firestore.dart';

class SeedDataService {
  static final _db = FirebaseFirestore.instance;

  static Future<String> cargarInventario() async {
    // Verificación rápida: limit(5) evita descargar toda la colección
    final existing = await _db.collection('equipos').limit(5).get();
    if (existing.docs.length >= 5) {
      return 'El inventario ya tiene datos (${existing.docs.length}+ equipos).';
    }

    // WriteBatch: todas las escrituras van en una sola transacción atómica.
    // Si alguna falla, ninguna se guarda. Firestore acepta hasta 500 ops por batch.
    final batch = _db.batch();
    for (final eq in _equipos) {
      final ref = _db.collection('equipos').doc(); // ID generado por Firestore
      batch.set(ref, {
        ...eq,
        'creadoEn':      DateTime.now().toIso8601String(),
        'actualizadoEn': DateTime.now().toIso8601String(),
      });
    }
    await batch.commit();
    return 'Se cargaron ${_equipos.length} equipos correctamente.';
  }

  static final List<Map<String, dynamic>> _equipos = [
    // ─── AUDIO ────────────────────────────────────────────────
    {
      'nombre': 'JBL SRX835P',
      'descripcion': 'Bafle activo 15" con amplificador clase D 2000W. '
          'Sistema de sonido profesional para eventos medianos y grandes. '
          'DSP integrado, conectividad XLR, ideal para eventos de 200-500 personas.',
      'categoria': 'Audio',
      'estado': 'disponible',
      'cantidadTotal': 4,
      'cantidadDisponible': 4,
      'precioPorDia': 250.0,
      'marca': 'JBL',
      'modelo': 'SRX835P',
      'potenciaWatts': 2000,
      'codigo': 'AUD-001',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },
    {
      'nombre': 'QSC K12.2',
      'descripcion': 'Bafle activo 12" con 2000W de potencia. '
          'Liviano y potente, ideal para monitores de escenario o PA compacto. '
          'Cobertura 75°×75°, DSP avanzado con 4 modos EQ.',
      'categoria': 'Audio',
      'estado': 'disponible',
      'cantidadTotal': 6,
      'cantidadDisponible': 6,
      'precioPorDia': 150.0,
      'marca': 'QSC',
      'modelo': 'K12.2',
      'potenciaWatts': 2000,
      'codigo': 'AUD-002',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },
    {
      'nombre': 'QSC KW181 Subwoofer',
      'descripcion': 'Subwoofer activo 18" con 1000W RMS. '
          'Bajo potente y controlado para refuerzo de graves profesional. '
          'Soporta modo cardioid para mayor control direccional.',
      'categoria': 'Audio',
      'estado': 'disponible',
      'cantidadTotal': 4,
      'cantidadDisponible': 4,
      'precioPorDia': 200.0,
      'marca': 'QSC',
      'modelo': 'KW181',
      'potenciaWatts': 1000,
      'codigo': 'AUD-003',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },
    {
      'nombre': 'RCF NX932-A',
      'descripcion': 'Bafle activo 12" con subwoofer integrado 1400W. '
          'Sistema 2-vías compacto y de alta potencia. '
          'FiRPhase DSP, RDNet para gestión remota.',
      'categoria': 'Audio',
      'estado': 'disponible',
      'cantidadTotal': 4,
      'cantidadDisponible': 4,
      'precioPorDia': 180.0,
      'marca': 'RCF',
      'modelo': 'NX932-A',
      'potenciaWatts': 1400,
      'codigo': 'AUD-004',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },
    {
      'nombre': 'Allen & Heath SQ-5',
      'descripcion': 'Consola digital 48 canales con 16 faders. '
          'Procesamiento XCVI de 96kHz, 36 bus internos, '
          'efectos integrados DEEP, pantalla táctil 7". '
          'Para eventos corporativos y conciertos profesionales.',
      'categoria': 'Audio',
      'estado': 'disponible',
      'cantidadTotal': 2,
      'cantidadDisponible': 2,
      'precioPorDia': 350.0,
      'marca': 'Allen & Heath',
      'modelo': 'SQ-5',
      'potenciaWatts': 0,
      'codigo': 'AUD-005',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },
    {
      'nombre': 'Yamaha MG16XU Mixer',
      'descripcion': 'Mezcladora analógica 16 canales con efectos SPX y USB. '
          'Preamps reconfigurables D-PRE, compresor por canal, '
          'ideal para eventos medianos y instalaciones.',
      'categoria': 'Audio',
      'estado': 'disponible',
      'cantidadTotal': 3,
      'cantidadDisponible': 3,
      'precioPorDia': 120.0,
      'marca': 'Yamaha',
      'modelo': 'MG16XU',
      'potenciaWatts': 0,
      'codigo': 'AUD-006',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },
    {
      'nombre': 'Shure SM58 Micrófono Vocal',
      'descripcion': 'Micrófono dinámico cardioide para voz, el estándar mundial. '
          'Filtro de esfera contra pops, manejo de pico SPL 150dB. '
          'Para shows en vivo, presentaciones y conferencias.',
      'categoria': 'Audio',
      'estado': 'disponible',
      'cantidadTotal': 10,
      'cantidadDisponible': 10,
      'precioPorDia': 30.0,
      'marca': 'Shure',
      'modelo': 'SM58',
      'potenciaWatts': 0,
      'codigo': 'AUD-007',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },
    {
      'nombre': 'Sennheiser EW 100 G4 Inalámbrico',
      'descripcion': 'Sistema inalámbrico UHF para voz con transmisor de mano. '
          'Rango 100m, diversidad de antenas, LCD de alta visibilidad. '
          'Frecuencia sincronizable, batería 8h.',
      'categoria': 'Audio',
      'estado': 'disponible',
      'cantidadTotal': 6,
      'cantidadDisponible': 6,
      'precioPorDia': 80.0,
      'marca': 'Sennheiser',
      'modelo': 'EW 100 G4',
      'potenciaWatts': 0,
      'codigo': 'AUD-008',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },
    {
      'nombre': 'Crown XTi 4002 Amplificador',
      'descripcion': 'Amplificador de potencia 2x1200W a 4Ω. '
          'DSP integrado con EQ, compresor y crossover. '
          'PFC, bajo consumo, rackmount 2U.',
      'categoria': 'Audio',
      'estado': 'disponible',
      'cantidadTotal': 4,
      'cantidadDisponible': 4,
      'precioPorDia': 130.0,
      'marca': 'Crown',
      'modelo': 'XTi 4002',
      'potenciaWatts': 2400,
      'codigo': 'AUD-009',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },
    {
      'nombre': 'dbx DriveRack PA2 Procesador',
      'descripcion': 'Procesador de sistema de PA con configuración automática. '
          'EQ gráfico 28 bandas, crossover estéreo, limitador, '
          'feedback destructor, RTA integrado.',
      'categoria': 'Audio',
      'estado': 'disponible',
      'cantidadTotal': 3,
      'cantidadDisponible': 3,
      'precioPorDia': 90.0,
      'marca': 'dbx',
      'modelo': 'DriveRack PA2',
      'potenciaWatts': 0,
      'codigo': 'AUD-010',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },

    // ─── ILUMINACIÓN ──────────────────────────────────────────
    {
      'nombre': 'Chauvet Intimidator Spot 260X',
      'descripcion': 'Moving head LED 65W, cabeza móvil spot. '
          'Pan 540°, tilt 270°, gobo fijo y giratorio, '
          'prisma, iris, dimmer. Ideal para eventos nocturnos y shows.',
      'categoria': 'Iluminación',
      'estado': 'disponible',
      'cantidadTotal': 8,
      'cantidadDisponible': 8,
      'precioPorDia': 150.0,
      'marca': 'Chauvet DJ',
      'modelo': 'Intimidator Spot 260X',
      'potenciaWatts': 65,
      'codigo': 'LUZ-001',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },
    {
      'nombre': 'Chauvet GigBar 2 Sistema 4-en-1',
      'descripcion': 'Sistema de iluminación 4-en-1: pares LED, strobe, '
          'derby y laser. Control IRC, DMX 512, '
          'sonoreactivo. Para DJ, bares y eventos pequeños.',
      'categoria': 'Iluminación',
      'estado': 'disponible',
      'cantidadTotal': 6,
      'cantidadDisponible': 6,
      'precioPorDia': 100.0,
      'marca': 'Chauvet DJ',
      'modelo': 'GigBar 2',
      'potenciaWatts': 120,
      'codigo': 'LUZ-002',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },
    {
      'nombre': 'Chauvet Rogue R1 Spot (par)',
      'descripcion': 'Moving head LED profesional 130W. '
          'Pan 540°, tilt 270°, CMY + fijo, '
          'zoom variable 13°-30°, doble prisma. '
          'Para conciertos, teatro y eventos premium.',
      'categoria': 'Iluminación',
      'estado': 'disponible',
      'cantidadTotal': 4,
      'cantidadDisponible': 4,
      'precioPorDia': 350.0,
      'marca': 'Chauvet Professional',
      'modelo': 'Rogue R1 Spot',
      'potenciaWatts': 260,
      'codigo': 'LUZ-003',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },
    {
      'nombre': 'ADJ Mega Par Profile Plus LED',
      'descripcion': 'Par LED RGBA 10×10W, mezcla de colores amplia. '
          'Ángulo de apertura 25°, control DMX 3/6ch, '
          'sonoreactivo, maestro/esclavo.',
      'categoria': 'Iluminación',
      'estado': 'disponible',
      'cantidadTotal': 12,
      'cantidadDisponible': 12,
      'precioPorDia': 25.0,
      'marca': 'ADJ',
      'modelo': 'Mega Par Profile Plus',
      'potenciaWatts': 100,
      'codigo': 'LUZ-004',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },
    {
      'nombre': 'Chauvet Hurricane 1000 Máq. Humo',
      'descripcion': 'Máquina de humo 1000W con control remoto. '
          'Calentamiento en 5 minutos, salida 155 m³/min. '
          'Para efectos especiales en shows y eventos.',
      'categoria': 'Iluminación',
      'estado': 'disponible',
      'cantidadTotal': 4,
      'cantidadDisponible': 4,
      'precioPorDia': 60.0,
      'marca': 'Chauvet DJ',
      'modelo': 'Hurricane 1000',
      'potenciaWatts': 1000,
      'codigo': 'LUZ-005',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },
    {
      'nombre': 'ADJ Entour Hazer',
      'descripcion': 'Máquina de hazer (niebla fina) continua. '
          'Fluido especial de hazer, tiempo de calentamiento 5min, '
          'filtro HEPA. Crea atmósferas para luces de haz visibles.',
      'categoria': 'Iluminación',
      'estado': 'disponible',
      'cantidadTotal': 2,
      'cantidadDisponible': 2,
      'precioPorDia': 80.0,
      'marca': 'ADJ',
      'modelo': 'Entour Hazer',
      'potenciaWatts': 700,
      'codigo': 'LUZ-006',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },
    {
      'nombre': 'Controlador DMX Chauvet Obey 70',
      'descripcion': 'Controlador DMX 192 canales, 12 canales × 16 fixtures. '
          'Blackout, strobe, modo auto/chase/sound, MIDI. '
          'Para control de toda la iluminación de un evento.',
      'categoria': 'Iluminación',
      'estado': 'disponible',
      'cantidadTotal': 2,
      'cantidadDisponible': 2,
      'precioPorDia': 70.0,
      'marca': 'Chauvet DJ',
      'modelo': 'Obey 70',
      'potenciaWatts': 0,
      'codigo': 'LUZ-007',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },

    // ─── VIDEO ────────────────────────────────────────────────
    {
      'nombre': 'Epson EB-L615U Proyector Láser',
      'descripcion': 'Proyector láser WUXGA 6000 lúmenes. '
          'Sin mantenimiento de lámpara, 20000h de vida, '
          'relación contraste 2.5M:1, conectividad HDMI/LAN. '
          'Para presentaciones corporativas y eventos.',
      'categoria': 'Video',
      'estado': 'disponible',
      'cantidadTotal': 2,
      'cantidadDisponible': 2,
      'precioPorDia': 380.0,
      'marca': 'Epson',
      'modelo': 'EB-L615U',
      'potenciaWatts': 485,
      'codigo': 'VID-001',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },
    {
      'nombre': 'BenQ LH710 Proyector Láser',
      'descripcion': 'Proyector láser Full HD 4000 lúmenes. '
          'DLP, contraste 100000:1, HDMI dual, USB, '
          'instalación flexible 360°. Para conferencias y eventos.',
      'categoria': 'Video',
      'estado': 'disponible',
      'cantidadTotal': 3,
      'cantidadDisponible': 3,
      'precioPorDia': 280.0,
      'marca': 'BenQ',
      'modelo': 'LH710',
      'potenciaWatts': 370,
      'codigo': 'VID-002',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },
    {
      'nombre': 'Pantalla de Proyección 100" Tripié',
      'descripcion': 'Pantalla de proyección 100" en tripié. '
          'Superficie matte white, formato 4:3 y 16:9, '
          'instalación rápida, transportable. '
          'Para presentaciones y eventos en interiores.',
      'categoria': 'Video',
      'estado': 'disponible',
      'cantidadTotal': 4,
      'cantidadDisponible': 4,
      'precioPorDia': 80.0,
      'marca': 'Genérico Pro',
      'modelo': 'Tripod 100"',
      'potenciaWatts': 0,
      'codigo': 'VID-003',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },
    {
      'nombre': 'Panel LED P4 (1m²)',
      'descripcion': 'Panel LED de alta resolución P4 (pitch 4mm). '
          'Brillo 4500 nits, refresh rate 3840Hz, '
          'conexión en cascada hasta 20m². '
          'Para publicidad, escenarios y eventos nocturnos.',
      'categoria': 'Video',
      'estado': 'disponible',
      'cantidadTotal': 16,
      'cantidadDisponible': 16,
      'precioPorDia': 500.0,
      'marca': 'Absen / Novastar',
      'modelo': 'Panel P4 Indoor',
      'potenciaWatts': 320,
      'codigo': 'VID-004',
      'fotoUrl': null,
      'ubicacion': 'Almacén especial',
    },
    {
      'nombre': 'Monitor Confianza 32" HDMI',
      'descripcion': 'Monitor 32" Full HD para confianza de escenario. '
          'HDMI/VGA, soporte de piso incluido, ángulo ajustable. '
          'Para que los presentadores vean su contenido.',
      'categoria': 'Video',
      'estado': 'disponible',
      'cantidadTotal': 4,
      'cantidadDisponible': 4,
      'precioPorDia': 70.0,
      'marca': 'LG / Samsung',
      'modelo': 'Monitor 32" FHD',
      'potenciaWatts': 50,
      'codigo': 'VID-005',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },
    {
      'nombre': 'Switcher HDMI Kramer VS-411X',
      'descripcion': 'Switcher HDMI 4×1 con escala automática. '
          'Resolución hasta 4K, control RS-232/IR/IP, '
          'cambio sin corte de señal. Para presentaciones multi-fuente.',
      'categoria': 'Video',
      'estado': 'disponible',
      'cantidadTotal': 3,
      'cantidadDisponible': 3,
      'precioPorDia': 60.0,
      'marca': 'Kramer',
      'modelo': 'VS-411X',
      'potenciaWatts': 12,
      'codigo': 'VID-006',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },

    // ─── ESTRUCTURA ───────────────────────────────────────────
    {
      'nombre': 'Truss Crank Stand Box 6m',
      'descripcion': 'Torre de truss con manivela, altura hasta 6m. '
          'Capacidad de carga 100kg, base de 1.5m×1.5m, '
          'aluminio grado 6082-T6. Para colgar bafles y luces.',
      'categoria': 'Estructura',
      'estado': 'disponible',
      'cantidadTotal': 4,
      'cantidadDisponible': 4,
      'precioPorDia': 100.0,
      'marca': 'Global Truss',
      'modelo': 'CS/2-250',
      'potenciaWatts': 0,
      'codigo': 'EST-001',
      'fotoUrl': null,
      'ubicacion': 'Almacén de estructuras',
    },
    {
      'nombre': 'Sección Box Truss F34 3m',
      'descripcion': 'Sección de truss cuadrada F34, 3 metros de largo. '
          'Aluminio 290mm×290mm, carga hasta 600kg/m. '
          'Para estructuras de escenario y pasarelas.',
      'categoria': 'Estructura',
      'estado': 'disponible',
      'cantidadTotal': 12,
      'cantidadDisponible': 12,
      'precioPorDia': 50.0,
      'marca': 'Global Truss',
      'modelo': 'F34 300',
      'potenciaWatts': 0,
      'codigo': 'EST-002',
      'fotoUrl': null,
      'ubicacion': 'Almacén de estructuras',
    },
    {
      'nombre': 'Tarima de Escenario 1m×1m',
      'descripcion': 'Módulo de tarima portátil 1m×1m, altura ajustable 40-80cm. '
          'Superficie antideslizante, soporta 750kg/m², '
          'conexión rápida por abrazadera. Para escenarios temporales.',
      'categoria': 'Estructura',
      'estado': 'disponible',
      'cantidadTotal': 20,
      'cantidadDisponible': 20,
      'precioPorDia': 35.0,
      'marca': 'Prolyte / Milos',
      'modelo': 'Tarima 1x1m',
      'potenciaWatts': 0,
      'codigo': 'EST-003',
      'fotoUrl': null,
      'ubicacion': 'Almacén de estructuras',
    },
    {
      'nombre': 'Stand Speakón (par)',
      'descripcion': 'Par de trípodes para bafles, altura 1.20m-1.90m. '
          'Capacidad de carga 50kg c/u, base plegable, '
          'con bolsa de transporte incluida.',
      'categoria': 'Estructura',
      'estado': 'disponible',
      'cantidadTotal': 6,
      'cantidadDisponible': 6,
      'precioPorDia': 30.0,
      'marca': 'Ultimate Support',
      'modelo': 'TS-100B',
      'potenciaWatts': 0,
      'codigo': 'EST-004',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },

    // ─── ELÉCTRICO ────────────────────────────────────────────
    {
      'nombre': 'Generador Honda EU7000iS',
      'descripcion': 'Generador inverter silenciado 7000W. '
          'Bajo nivel de ruido 52-60dB, autonomía 6.5h a plena carga, '
          'salida limpia THD<2.5%. Para eventos sin red eléctrica.',
      'categoria': 'Eléctrico',
      'estado': 'disponible',
      'cantidadTotal': 2,
      'cantidadDisponible': 2,
      'precioPorDia': 350.0,
      'marca': 'Honda',
      'modelo': 'EU7000iS',
      'potenciaWatts': 7000,
      'codigo': 'ELE-001',
      'fotoUrl': null,
      'ubicacion': 'Almacén de generadores',
    },
    {
      'nombre': 'Generador Kipor KDE16E3 15kVA',
      'descripcion': 'Generador trifásico 15kVA diesel silenciado. '
          'ATS automático, panel de control digital, '
          'tanque 25L autonomía 8h. Para eventos grandes.',
      'categoria': 'Eléctrico',
      'estado': 'disponible',
      'cantidadTotal': 1,
      'cantidadDisponible': 1,
      'precioPorDia': 550.0,
      'marca': 'Kipor',
      'modelo': 'KDE16E3',
      'potenciaWatts': 15000,
      'codigo': 'ELE-002',
      'fotoUrl': null,
      'ubicacion': 'Almacén de generadores',
    },
    {
      'nombre': 'Caja Distribución Eléctrica 63A',
      'descripcion': 'Caja de distribución eléctrica 63A trifásica. '
          '6 salidas Schuko + 2 Speakon Power, '
          'breakers individuales, voltímetro digital. '
          'Rack 4U, cableado interior 6mm².',
      'categoria': 'Eléctrico',
      'estado': 'disponible',
      'cantidadTotal': 4,
      'cantidadDisponible': 4,
      'precioPorDia': 80.0,
      'marca': 'Distro Box Pro',
      'modelo': 'DB-63A',
      'potenciaWatts': 0,
      'codigo': 'ELE-003',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },
    {
      'nombre': 'Cable Extensión 20m 4×2.5mm²',
      'descripcion': 'Cable de extensión industrial 20m, sección 4×2.5mm². '
          'Conector Schuko macho/hembra, carcasa reforzada, '
          'enrollado en carrete. Hasta 16A / 3500W.',
      'categoria': 'Eléctrico',
      'estado': 'disponible',
      'cantidadTotal': 10,
      'cantidadDisponible': 10,
      'precioPorDia': 20.0,
      'marca': 'Legrand',
      'modelo': 'Extension 20m',
      'potenciaWatts': 0,
      'codigo': 'ELE-004',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },
    {
      'nombre': 'UPS APC Smart-UPS 1500VA',
      'descripcion': 'UPS online 1500VA / 1000W para equipos de audio/video. '
          'Regulación de voltaje AVR, 8 tomas protegidas, '
          'pantalla LCD, software PowerChute. Protege consolas y racks.',
      'categoria': 'Eléctrico',
      'estado': 'disponible',
      'cantidadTotal': 2,
      'cantidadDisponible': 2,
      'precioPorDia': 60.0,
      'marca': 'APC',
      'modelo': 'Smart-UPS 1500VA',
      'potenciaWatts': 0,
      'codigo': 'ELE-005',
      'fotoUrl': null,
      'ubicacion': 'Almacén principal',
    },
  ];
}
