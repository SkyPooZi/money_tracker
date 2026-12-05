import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:money_tracker/common/common_button.dart';
import 'package:money_tracker/common/common_text_field.dart';
import 'package:money_tracker/core/helper/snackbar.dart';

import '../bloc/edit_profile/edit_profile_bloc.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final EditProfileBloc _bloc;
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _bloc = context.read<EditProfileBloc>()
      ..add(const EditProfileEvent.started());
  }

  @override
  void dispose() {
    if (!_bloc.isClosed) _bloc.add(const EditProfileEvent.reset());
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profil')),
      body: MultiBlocListener(
        listeners: [
          BlocListener<EditProfileBloc, EditProfileState>(
            listenWhen: (prev, curr) => prev.loadVersion != curr.loadVersion,
            listener: (context, state) {
              if (state.status == EditProfileStatus.ready) {
                _nameController.text = state.name;
                _descriptionController.text = state.description;
              }
            },
          ),
          BlocListener<EditProfileBloc, EditProfileState>(
            listenWhen: (prev, curr) =>
                prev.status != curr.status &&
                curr.status == EditProfileStatus.success,
            listener: (context, state) {
              SnackBarSuccess.showSuccess(context, 'Profil berhasil diperbarui');
              context.pop();
            },
          ),
        ],
        child: BlocBuilder<EditProfileBloc, EditProfileState>(
          builder: (context, state) {
            return SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonTextFormField(
                      key: const Key('name_field'),
                      title: 'Nama',
                      hint: 'Masukkan nama',
                      type: TextInputType.name,
                      icons: Icons.person_outline,
                      controller: _nameController,
                      validator: (_) => state.nameError,
                      onChanged: (value) => _bloc.add(
                        EditProfileEvent.nameChanged(value),
                      ),
                    ),
                    const SizedBox(height: 8),
                    CommonTextFormField(
                      key: const Key('description_field'),
                      title: 'Deskripsi',
                      hint: 'Tulis deskripsi singkat',
                      type: TextInputType.text,
                      icons: Icons.short_text,
                      controller: _descriptionController,
                      validator: (_) => state.descriptionError,
                      onChanged: (value) => _bloc.add(
                        EditProfileEvent.descriptionChanged(value),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: CommonButton(
                        key: const Key('save_profile_button'),
                        text: 'Simpan',
                        haveRequirement: false,
                        isSelected: true,
                        isLoading: state.status == EditProfileStatus.submitting,
                        onPressed: () =>
                            _bloc.add(const EditProfileEvent.submitted()),
                        borderRadius: 12,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
