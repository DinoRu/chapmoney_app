import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import '../../data/models/models.dart';
import '../../service_locator.dart';
import '../blocs/profile/profile_bloc.dart';

class PersonalInfoPage extends StatefulWidget {
  final User user;

  const PersonalInfoPage({super.key, required this.user});

  @override
  State<PersonalInfoPage> createState() => _PersonalInfoPageState();
}

class _PersonalInfoPageState extends State<PersonalInfoPage> {
  late TextEditingController _nameController;
  late TextEditingController _countryController;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.user.fullName);
    _countryController = TextEditingController(text: widget.user.country ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _countryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ProfileBloc>(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Informations personnelles'),
          centerTitle: true,
          actions: [
            if (_isEditing)
              TextButton(
                onPressed: _saveChanges,
                child: Text(
                  'Enregistrer',
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            else
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () => setState(() => _isEditing = true),
              ),
          ],
        ),
        body: BlocConsumer<ProfileBloc, ProfileState>(
          listener: (context, state) {
            state.maybeWhen(
              success: (user) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Profil mis à jour avec succès'),
                    backgroundColor: Colors.green,
                  ),
                );
                setState(() => _isEditing = false);
                Navigator.pop(context, user);
              },
              error: (message) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(message), backgroundColor: Colors.red),
                );
              },
              orElse: () {},
            );
          },
          builder: (context, state) {
            final isLoading = state is ProfileLoading;

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(vertical: 16.w),
              child: Column(
                children: [
                  // Photo de profil
                  _buildProfilePicture(isLoading),

                  SizedBox(height: 32.h),

                  // Formulaire
                  Card(
                    elevation: 1,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Column(
                        children: [
                          _buildField(
                            label: 'Nom complet',
                            controller: _nameController,
                            icon: Icons.person_outline,
                            enabled: _isEditing && !isLoading,
                          ),
                          SizedBox(height: 16.h),
                          _buildField(
                            label: 'Téléphone',
                            value: widget.user.phone,
                            icon: Icons.phone_outlined,
                            enabled: false,
                            hint: 'Non modifiable',
                          ),
                          SizedBox(height: 16.h),
                          _buildField(
                            label: 'Email',
                            value: widget.user.email,
                            icon: Icons.email_outlined,
                            enabled: false,
                            hint: 'Non modifiable',
                          ),
                          SizedBox(height: 16.h),
                          _buildField(
                            label: 'Pays',
                            controller: _countryController,
                            icon: Icons.public,
                            enabled: _isEditing && !isLoading,
                          ),
                        ],
                      ),
                    ),
                  ),

                  if (_isEditing) ...[
                    SizedBox(height: 24.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: SizedBox(
                        width: double.infinity,
                        height: 50.h,
                        child: OutlinedButton(
                          onPressed: isLoading
                              ? null
                              : () {
                                  setState(() {
                                    _isEditing = false;
                                    _nameController.text = widget.user.fullName;
                                    _countryController.text =
                                        widget.user.country ?? '';
                                  });
                                },
                          style: OutlinedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                          ),
                          child: const Text('Annuler'),
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildProfilePicture(bool isLoading) {
    return Center(
      child: Stack(
        children: [
          CircleAvatar(
            radius: 60.r,
            backgroundColor: Colors.blue[100],
            backgroundImage: widget.user.profilePictureUrl != null
                ? NetworkImage(widget.user.profilePictureUrl!)
                : null,
            child: widget.user.profilePictureUrl == null
                ? Text(
                    widget.user.fullName[0].toUpperCase(),
                    style: TextStyle(
                      fontSize: 48.sp,
                      color: Colors.blue[700],
                      fontWeight: FontWeight.bold,
                    ),
                  )
                : null,
          ),
          if (_isEditing && !isLoading)
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                ),
                child: IconButton(
                  icon: Icon(Icons.camera_alt, color: Colors.white, size: 20.w),
                  onPressed: _pickImage,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildField({
    required String label,
    TextEditingController? controller,
    String? value,
    required IconData icon,
    required bool enabled,
    String? hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18.w, color: Colors.grey[600]),
            SizedBox(width: 8.w),
            Text(
              label,
              style: TextStyle(
                fontSize: 12.sp,
                // color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: controller,
          initialValue: controller == null ? value : null,
          enabled: enabled,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(fontSize: 12.sp, color: Colors.grey[400]),
            filled: !enabled,
            // fillColor: Colors.transparent,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: Colors.grey[200]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: Colors.grey[200]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: const BorderSide(color: Colors.blue, width: 2),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: Colors.grey[200]!),
            ),
          ),
          style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  void _pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      // TODO: Upload image to server
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Upload d\'image à implémenter')),
      );
    }
  }

  void _saveChanges() {
    final name = _nameController.text.trim();
    final country = _countryController.text.trim();

    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Le nom ne peut pas être vide'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    context.read<ProfileBloc>().add(
      ProfileEvent.updateProfile(
        update: UserUpdate(
          fullName: name,
          country: country.isEmpty ? null : country,
        ),
      ),
    );
  }
}
