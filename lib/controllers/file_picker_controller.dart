import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/helper/check_permission.dart';

class FilePickerController extends GetxController {
  static FilePickerController get instance => Get.find();
  final ImagePicker _picker = ImagePicker();

  final Rx<XFile?> _image = Rx<XFile?>(null);
  final RxList<XFile> _images = <XFile>[].obs;
  final Rx<PlatformFile?> _document = Rx<PlatformFile?>(null);

  List<XFile> get images => _images;
  PlatformFile? get document => _document.value;
  XFile? get image => _image.value;

  // Pick a single image
  Future<void> pickStoreSingleImage() async {
    final XFile? pickedImage =
        await _picker.pickImage(source: ImageSource.gallery);
    if (pickedImage != null) {
      _image.value = pickedImage;
    }
    update();
  }

  // Pick a single image
  Future<void> pickSingleImage() async {
    final XFile? pickedImage =
        await _picker.pickImage(source: ImageSource.gallery);
    if (pickedImage != null) {
      _image.value = pickedImage;
      update();
    }
  }

  // Pick multiple images from gallery
  Future<void> pickStoreImages() async {
    bool hasPermission = await PermissionManager.checkStoragePermission();
    if (!hasPermission) {
      MySnackBar.customToast(message: "Permission denied");
      return;
    }
    final List<XFile>? pickedImages = await _picker.pickMultiImage();
    if (pickedImages != null) {
      _images.addAll(pickedImages);
    }
    update();
  }

  // Pick a single document
  Future<void> pickStoreDocument() async {
    final result = await FilePicker.platform.pickFiles();
    if (result != null) {
      _document.value = result.files.first;
    }
    update();
  }

  // Remove all picked images
  void removeImages() {
    _images.clear();
    update();
  }

  // Remove a single picked image
  void removeSingleImage(int index) {
    if (index >= 0 && index < _images.length) {
      _images.removeAt(index);
    }
    update();
  }

  // Remove
  void removeImage() {
    _image.value = null;
    update();
  }

  // Remove the picked document
  void removePickedDocument() {
    _document.value = null;
    update();
  }

  // Clear all picked files
  void clearAll() {
    _images.clear();
    _image.value = null;
    _document.value = null;
    update();
  }
}
