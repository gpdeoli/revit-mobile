import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';
import 'package:revit_mobile/app/di/group_providers.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';
import 'package:revit_mobile/src/city/widgets/city_select_search.dart';
import 'package:revit_mobile/src/group/domain/errors/create_group_error.dart';
import 'package:revit_mobile/src/group/domain/group.dart';
import 'package:revit_mobile/src/group/presentation/create_group/widgets/image_input.dart';
import 'package:revit_mobile/src/shared/domain/image_mimetypes.dart';
import 'package:revit_mobile/src/shared/widgets/custom_snackbar.dart';
import 'package:revit_mobile/src/shared/widgets/custom_switch.dart';
import 'package:revit_mobile/src/shared/widgets/text_input.dart';

class CreateGroupFormPage extends ConsumerStatefulWidget {
  const CreateGroupFormPage({super.key});

  @override
  ConsumerState<CreateGroupFormPage> createState() => _CreateGroupFormState();
}

class _CreateGroupFormState extends ConsumerState<CreateGroupFormPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameCtrl = TextEditingController();
  final _descriptionCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();

  Timer? debounce;

  void _onSearchChanged() {
    debounce?.cancel();
    debounce = Timer(const Duration(milliseconds: 600), () async {
      final query = _cityCtrl.text;
      if (query.length < 3) return;

      ref.read(createGroupVMProvider.notifier).queryCities(query);
    });
  }

  void _submit(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;

    ref.read(createGroupVMProvider.notifier).createGroup(context);
  }

  Future<void> _pickBannerImage() async {
    final picker = ImagePicker();
    final XFile? xFile = await picker.pickImage(source: ImageSource.gallery);

    if (xFile != null) {
      final file = File(xFile.path);
      ref.read(createGroupVMProvider.notifier).setBannerImage(file);

      final mime = lookupMimeType(file.path);
      if (mime == null) return;
      final imageType = fromMime(mime);
      ref.read(createGroupVMProvider.notifier).setBanner(imageType);
    }
  }

  Future<void> _pickMainImage() async {
    final picker = ImagePicker();
    final XFile? xfile = await picker.pickImage(source: ImageSource.gallery);

    if (xfile != null) {
      final file = File(xfile.path);
      ref.read(createGroupVMProvider.notifier).setMainImage(file);

      final mime = lookupMimeType(file.path);
      if (mime == null) return;
      final imageType = fromMime(mime);
      ref.read(createGroupVMProvider.notifier).setMainPhoto(imageType);
    }
  }

  void _removeBannerImage() {
    ref.read(createGroupVMProvider.notifier).setBannerImage(null);
    ref.read(createGroupVMProvider.notifier).setBanner(null);
  }

  void _removeMainImage() {
    ref.read(createGroupVMProvider.notifier).setMainImage(null);
    ref.read(createGroupVMProvider.notifier).setMainPhoto(null);
  }

  @override
  void initState() {
    super.initState();

    _cityCtrl.addListener((_onSearchChanged));
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descriptionCtrl.dispose();
    _cityCtrl.dispose();
    debounce?.cancel();
    super.dispose();
  }

  void _showSnackBar(BuildContext context, CreateGroupError? error) {
    switch (error) {
      case CreateGroupError.imagesNotUploaded:
        CustomSnackbar.show(
          context,
          "O grupo foi criado com sucesso, porém as imagens não foram salvas devido a um erro desconhecido.",
          isWarning: true,
        );
      case CreateGroupError.serverError:
        CustomSnackbar.show(
          context,
          "Erro ao contatar servidor. Tente novamente mais tarde.",
          isError: true,
        );
      case CreateGroupError.unknown:
        CustomSnackbar.show(
          context,
          "Ocorreu um erro inesperado.",
          isError: true,
        );
      case null:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeExtension = Theme.of(context).extension<AppThemeExtension>();

    final state = ref.watch(createGroupVMProvider);

    final canSubmit = state.isFormValid && !state.isLoading;

    ref.listen<CreateGroupError?>(
      createGroupVMProvider.select((vm) => vm.error),
      (previousError, newError) {
        if (newError != null && previousError != newError) {
          _showSnackBar(context, newError);
        }
      },
    );

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 4.h,
              children: [
                SafeArea(
                  bottom: false,
                  child: Container(
                    height: 56.h,
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(horizontal: 8.w),
                    child: Row(
                      spacing: 12.w,
                      children: [
                        IconButton(
                          onPressed: context.pop,
                          icon: Icon(Icons.arrow_back),
                        ),
                        Text(
                          "Criar Grupo",
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ],
                    ),
                  ),
                ),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: state.isLoading
                      ? LinearProgressIndicator(
                          backgroundColor: themeExtension?.groupRelatedColor,
                        )
                      : SizedBox(height: 4.h),
                ),
              ],
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  left: 16.w,
                  right: 16.w,
                  top: 8.h,
                  bottom: 24.h,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    spacing: 25.h,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextInput(
                        controller: _nameCtrl,
                        cursorColor: themeExtension?.groupRelatedColor,
                        labelText: "Nome",
                        hintText: "Mercedes Clube Brasil",
                        onValueChanged: ref
                            .read(createGroupVMProvider.notifier)
                            .setName,
                        validator: ref
                            .read(createGroupVMProvider.notifier)
                            .validateName,
                      ),

                      TextInput(
                        controller: _descriptionCtrl,
                        maxLines: 2,
                        cursorColor: themeExtension?.groupRelatedColor,
                        labelText: "Descrição",
                        hintText: 'O pior grupo de carros do Brasil',
                        onValueChanged: ref
                            .read(createGroupVMProvider.notifier)
                            .setDescription,
                        validator: ref
                            .read(createGroupVMProvider.notifier)
                            .validateDescription,
                      ),

                      CitySelectSearch(
                        controller: _cityCtrl,
                        cities: state.suggestedCities,
                        cursorColor: themeExtension?.groupRelatedColor,
                        onSelected: (id) => ref
                            .read(createGroupVMProvider.notifier)
                            .setCity(id ?? 0),
                      ),

                      CustomSwitch(
                        label: 'Grupo privado',
                        value: state.visibility == GroupVisibility.private,
                        onChanged: (v) => ref
                            .read(createGroupVMProvider.notifier)
                            .setVisibility(v),
                        activeThumbColor: Colors.white,
                        activeTrackColor: themeExtension?.groupRelatedColor,
                      ),

                      Text("Banner do Grupo"),
                      ImageInput(
                        onTap: _pickBannerImage,
                        onRemove: state.bannerImage != null
                            ? _removeBannerImage
                            : null,
                        label: "Toque para selecionar o banner",
                        image: state.bannerImage,
                      ),

                      Text("Foto Principal do Grupo"),
                      ImageInput(
                        onTap: _pickMainImage,
                        onRemove: state.groupImage != null
                            ? _removeMainImage
                            : null,
                        label: "Toque para selecionar a foto do grupo",
                        image: state.groupImage,
                      ),

                      SizedBox(
                        height: 40.h,
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: themeExtension?.groupRelatedColor,
                            foregroundColor:
                                themeExtension?.onGroupRelatedColor,
                          ),
                          onPressed: canSubmit ? () => _submit(context) : null,
                          child: const Text("Criar Grupo"),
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
