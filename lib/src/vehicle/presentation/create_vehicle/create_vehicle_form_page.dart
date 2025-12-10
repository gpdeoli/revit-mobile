import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' hide TextInput;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';
import 'package:revit_mobile/app/di/vehicle_providers.dart';
import 'package:revit_mobile/app/themes/colors.dart';
import 'package:revit_mobile/src/shared/domain/image_mimetypes.dart';
import 'package:revit_mobile/src/shared/widgets/custom_snackbar.dart';
import 'package:revit_mobile/src/shared/widgets/text_input.dart';
import 'package:revit_mobile/src/vehicle/domain/errors/create_vehicle_error.dart';
import 'package:revit_mobile/src/vehicle/presentation/create_vehicle/widgets/image_input.dart';

class CreateVehicleFormPage extends ConsumerStatefulWidget {
  const CreateVehicleFormPage({super.key});

  @override
  ConsumerState<CreateVehicleFormPage> createState() =>
      _CreateVehicleFormState();
}

class _CreateVehicleFormState extends ConsumerState<CreateVehicleFormPage> {
  final _formKey = GlobalKey<FormState>();
  bool _isPickingImage = false;

  final _nicknameCtrl = TextEditingController();
  final _brandCtrl = TextEditingController();
  final _modelCtrl = TextEditingController();
  final _yearCtrl = TextEditingController();
  final _versionCtrl = TextEditingController();

  void _submit(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;

    ref.read(createVehicleVMProvider.notifier).createVehicle(context);
  }

  Future<void> _pickMainImage() async {
    if (_isPickingImage) return;

    setState(() {
      _isPickingImage = true;
    });

    try {
      final picker = ImagePicker();
      final XFile? xFile = await picker.pickImage(source: ImageSource.gallery);

      if (xFile != null) {
        final file = File(xFile.path);
        ref.read(createVehicleVMProvider.notifier).setMainPhotoImage(file);

        final mime = lookupMimeType(file.path);
        if (mime == null) return;
        final imageType = fromMime(mime);
        ref.read(createVehicleVMProvider.notifier).setMainPhoto(imageType);
      }
    } catch (e) {
      print('error picking vehicle image');
    } finally {
      if (mounted) {
        setState(() {
          _isPickingImage = false;
        });
      }
    }
  }

  void _removeMainImage() {
    ref.read(createVehicleVMProvider.notifier).setMainPhotoImage(null);
    ref.read(createVehicleVMProvider.notifier).setMainPhoto(null);
  }

  @override
  void dispose() {
    _nicknameCtrl.dispose();
    _brandCtrl.dispose();
    _modelCtrl.dispose();
    _yearCtrl.dispose();
    _versionCtrl.dispose();
    super.dispose();
  }

  void _showSnackBar(BuildContext context, CreateVehicleError? error) {
    switch (error) {
      case CreateVehicleError.imagesNotUploaded:
        CustomSnackbar.show(
          context,
          'O veículo foi criado com sucesso, porém a imagem não foi salva devido a um erro desconhecido.',
          isWarning: true,
        );
        break;
      case CreateVehicleError.serverError:
        CustomSnackbar.show(
          context,
          'Erro ao contatar servidor. Tente novamente mais tarde.',
          isError: true,
        );
        break;
      case CreateVehicleError.unknown:
        CustomSnackbar.show(
          context,
          'Ocorreu um erro inesperado.',
          isError: true,
        );
        break;
      case null:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final state = ref.watch(createVehicleVMProvider);

    final canSubmit = state.isFormValid && !state.isLoading;

    ref.listen<CreateVehicleError?>(
      createVehicleVMProvider.select((vm) => vm.error),
      (previousError, newError) {
        if (newError != null && previousError != newError) {
          _showSnackBar(context, newError);
        }
      },
    );

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text(
          'Adicionar Veículo',
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (state.isLoading)
              LinearProgressIndicator(
                backgroundColor: colorScheme.primary.withAlpha(26),
              )
            else
              SizedBox(height: 4.h),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(16.w),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextInput(
                        controller: _nicknameCtrl,
                        cursorColor: colorScheme.primary,
                        labelText: 'Apelido do Veículo',
                        hintText: 'Meu Corolla',
                        onValueChanged: ref
                            .read(createVehicleVMProvider.notifier)
                            .setNickname,
                        validator: ref
                            .read(createVehicleVMProvider.notifier)
                            .validateNickname,
                      ),
                      SizedBox(height: 20.h),
                      TextInput(
                        controller: _brandCtrl,
                        cursorColor: colorScheme.primary,
                        labelText: 'Marca',
                        hintText: 'Toyota',
                        onValueChanged: ref
                            .read(createVehicleVMProvider.notifier)
                            .setBrand,
                        validator: ref
                            .read(createVehicleVMProvider.notifier)
                            .validateBrand,
                      ),
                      SizedBox(height: 20.h),
                      TextInput(
                        controller: _modelCtrl,
                        cursorColor: colorScheme.primary,
                        labelText: 'Modelo',
                        hintText: 'Corolla',
                        onValueChanged: ref
                            .read(createVehicleVMProvider.notifier)
                            .setModel,
                        validator: ref
                            .read(createVehicleVMProvider.notifier)
                            .validateModel,
                      ),
                      SizedBox(height: 20.h),
                      TextInput(
                        controller: _yearCtrl,
                        cursorColor: colorScheme.primary,
                        labelText: 'Ano',
                        hintText: '2023',
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        onValueChanged: (value) {
                          final year = int.tryParse(value);
                          ref
                              .read(createVehicleVMProvider.notifier)
                              .setYear(year);
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return ref
                                .read(createVehicleVMProvider.notifier)
                                .validateYear(null);
                          }
                          final year = int.tryParse(value);
                          return ref
                              .read(createVehicleVMProvider.notifier)
                              .validateYear(year);
                        },
                      ),
                      SizedBox(height: 20.h),
                      TextInput(
                        controller: _versionCtrl,
                        cursorColor: colorScheme.primary,
                        labelText: 'Versão (Opcional)',
                        hintText: 'XEi',
                        onValueChanged: ref
                            .read(createVehicleVMProvider.notifier)
                            .setVersion,
                      ),
                      SizedBox(height: 20.h),
                      Text(
                        'Foto Principal do Veículo',
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      SizedBox(height: 8.h),
                      VehicleImageInput(
                        onTap: _pickMainImage,
                        onRemove: state.mainPhotoImage != null
                            ? _removeMainImage
                            : null,
                        label: 'Toque para selecionar a foto do veículo',
                      ),
                      SizedBox(height: 32.h),
                      SizedBox(
                        height: 50.h,
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.orange500,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: canSubmit ? () => _submit(context) : null,
                          child: const Text('Adicionar Veículo'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
