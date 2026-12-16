import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

// Esto es lo que antes era el hook usePermissions.ts.
// En Flutter no hay hooks, asÃ­ que lo hago con una clase normal.
// Ya no necesita el context: los diÃ¡logos se abren con Get.dialog.
class PermissionsService {
  final ImagePicker _picker = ImagePicker();

  PermissionStatus? cameraStatus;
  PermissionStatus? mediaLibraryStatus;

  // Alerta cuando el usuario no da permiso (antes Alert.alert)
  Future<void> _showDeniedDialog(String title, String message, bool blocked) {
    return Get.dialog(
      AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(blocked ? 'Cancelar' : 'Entendido'),
          ),
          // si estÃ¡ bloqueado, dejamos abrir los ajustes del mÃ³vil
          if (blocked)
            TextButton(
              onPressed: () {
                Get.back();
                openAppSettings();
              },
              child: const Text('Abrir Ajustes'),
            ),
        ],
      ),
    );
  }

  // Pedir permiso para la cÃ¡mara
  Future<bool> requestCameraPermission() async {
    // en la web el navegador ya pide el permiso solo
    if (kIsWeb) return true;

    final status = await Permission.camera.request();
    cameraStatus = status;

    if (!status.isGranted) {
      final blocked = status.isPermanentlyDenied;
      await _showDeniedDialog(
        'Permiso de CÃ¡mara Denegado',
        blocked
            ? 'Los permisos estÃ¡n bloqueados en los ajustes de tu telÃ©fono. Puedes activarlos en Ajustes.'
            : 'Necesitamos permiso de la cÃ¡mara para hacer la foto del libro o autor.',
        blocked,
      );
      return false;
    }
    return true;
  }

  // Pedir permiso para la galerÃ­a
  Future<bool> requestMediaLibraryPermission() async {
    if (kIsWeb) return true;

    // En Android image_picker no necesita permiso para la galerÃ­a
    if (defaultTargetPlatform == TargetPlatform.android) {
      mediaLibraryStatus = PermissionStatus.granted;
      return true;
    }

    final status = await Permission.photos.request();
    mediaLibraryStatus = status;

    // limited significa que solo deja ver algunas fotos, tambiÃ©n vale
    if (!status.isGranted && !status.isLimited) {
      final blocked = status.isPermanentlyDenied;
      await _showDeniedDialog(
        'Permiso de GalerÃ­a Denegado',
        blocked
            ? 'Permiso desactivado. Puedes activarlo en los ajustes del dispositivo.'
            : 'Necesitamos permiso para elegir una imagen de tu galerÃ­a.',
        blocked,
      );
      return false;
    }
    return true;
  }

  // Abrir la cÃ¡mara. Devuelve la ruta de la foto o null si cancela
  Future<String?> takePhoto() async {
    if (!await requestCameraPermission()) return null;

    final file = await _picker.pickImage(source: ImageSource.camera, imageQuality: 80);
    return file?.path;
  }

  // Abrir la galerÃ­a para elegir una foto
  Future<String?> pickImage() async {
    if (!await requestMediaLibraryPermission()) return null;

    final file = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    return file?.path;
  }
}
