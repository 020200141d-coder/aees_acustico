// whatsapp_service.dart — Integración WhatsApp vía wa.me.
//
// El esquema wa.me funciona así:
//   https://wa.me/{telefono_sin_+}?text={mensaje_uri_encoded}
//
// Android 11+ requiere que el paquete com.whatsapp esté declarado en
// AndroidManifest.xml <queries> para que canLaunchUrl devuelva true.
// Si WhatsApp no está instalado, abrimos la versión web (web.whatsapp.com).
import 'package:url_launcher/url_launcher.dart';

class WhatsAppService {
  // Número del administrador de AeeS Acústico.
  // Formato: código de país sin '+' + número local (sin espacios/guiones).
  static const String _adminPhone = '51987166001';

  static Future<void> abrirChat({
    String? mensaje,
    String? telefono,
  }) async {
    final phone = (telefono ?? _adminPhone).replaceAll(RegExp(r'\D'), '');
    final texto = Uri.encodeComponent(
        mensaje ?? '¡Hola! Me interesa rentar equipos audiovisuales.');

    // Intentamos primero la URL de app nativa
    final urlNativa = Uri.parse('https://wa.me/$phone?text=$texto');

    if (await canLaunchUrl(urlNativa)) {
      await launchUrl(urlNativa, mode: LaunchMode.externalApplication);
      return;
    }

    // Fallback: abrir WhatsApp Web en el navegador si la app no está instalada
    final urlWeb = Uri.parse('https://web.whatsapp.com/send?phone=$phone&text=$texto');
    if (await canLaunchUrl(urlWeb)) {
      await launchUrl(urlWeb, mode: LaunchMode.externalApplication);
    }
  }

  static Future<void> contactarPorReserva({
    required String clienteNombre,
    required String clienteTel,
    required String equipoNombre,
    required String fechaInicio,
    required String fechaFin,
    required double total,
  }) async {
    final msg =
        '¡Hola $clienteNombre! 👋\n'
        'Te escribimos de *AeeS Acústico* para confirmar tu reserva:\n\n'
        '📦 *Equipo/Combo:* $equipoNombre\n'
        '📅 *Fechas:* $fechaInicio → $fechaFin\n'
        '💰 *Total:* S/. ${total.toStringAsFixed(2)}\n'
        '💳 *Adelanto 50%:* S/. ${(total * 0.5).toStringAsFixed(2)}\n\n'
        'Para confirmar, realiza el adelanto y envíanos el comprobante. ¡Gracias!';
    await abrirChat(mensaje: msg, telefono: clienteTel);
  }

  static Future<void> cotizarEquipo({
    required String equipoNombre,
    required double precioPorDia,
  }) async {
    final msg =
        '¡Hola! Estoy interesado/a en rentar:\n\n'
        '📦 *$equipoNombre*\n'
        '💰 S/. ${precioPorDia.toStringAsFixed(0)}/día\n\n'
        '¿Disponibilidad y condiciones?';
    await abrirChat(mensaje: msg);
  }
}
