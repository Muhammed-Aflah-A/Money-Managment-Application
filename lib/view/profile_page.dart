import 'package:flutter/material.dart';
import 'package:money_managment_app/notifier/profile_page_provider.dart';
import 'package:money_managment_app/widgets/app_bar_widget.dart';
import 'package:money_managment_app/widgets/edit_profile_dialogue_widget.dart';
import 'package:money_managment_app/widgets/otp_verification_dialogue_widget.dart';
import 'package:money_managment_app/widgets/phone_number_dialogue_widget.dart';
import 'package:money_managment_app/widgets/profile_detail_tile_widget.dart';
import 'package:money_managment_app/widgets/profile_picture_widget.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    final profileProvider = context.watch<ProfilePageProvider>();
    return Scaffold(
      appBar: AppBarWidget(title: "Profile"),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const ProfilePictureWidget(),
            const SizedBox(height: 30),
            ProfileDetailTileWidget(
              icon: Icons.person_outline,
              title: 'Name',
              subtitle: profileProvider.displayName ?? 'User',
              onEdit: () {
                profileProvider.editingField = EditingField.name;
                profileProvider.editController.text =
                    profileProvider.displayName ?? '';
                showDialog(
                  context: context,
                  builder: (context) {
                    return EditProfileDialogueWidget(
                      title: 'Edit Name',
                      labelText: 'Name',
                      controller: profileProvider.editController,
                      formKey: profileProvider.formKey,
                      onSaved: (newValue) {
                        profileProvider.savedName = newValue?.trim();
                      },
                      validator: profileProvider.validateName,
                      onCancel: () {
                        profileProvider.clearEditController();
                        Navigator.pop(context);
                      },
                      isSaving: profileProvider.isSaving,
                      onSave: () async {
                        final message = await profileProvider.save();
                        if (!context.mounted || message.isEmpty) {
                          return;
                        }
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context)
                            .showSnackBar(SnackBar(content: Text(message)));
                      },
                    );
                  },
                );
              },
            ),
            ProfileDetailTileWidget(
              icon: Icons.email_outlined,
              title: 'Email',
              subtitle: profileProvider.email ?? 'No email',
            ),
            ProfileDetailTileWidget(
              icon: Icons.phone_outlined,
              title: 'Mobile Number',
              subtitle: profileProvider.phoneNumber ?? 'Add mobile number',
              onEdit: () {
                profileProvider.editController.text =
                    profileProvider.phoneNumber ?? '';
                profileProvider.editingField = EditingField.phone;
                showDialog(
                  context: context,
                  builder: (context) {
                    return Consumer<ProfilePageProvider>(
                      builder: (context, profileProvider, child) {
                        return PhoneNumberDialogueWidget(
                          controller: profileProvider.editController,
                          formKey: profileProvider.formKey,
                          validator: profileProvider.validatePhone,
                          onCancel: () {
                            profileProvider.clearEditController();
                            Navigator.pop(context);
                          },
                          onSaved: (newValue) {
                            profileProvider.savedPhone = newValue?.trim();
                          },
                          isSendingOtp: profileProvider.isSendingOtp,
                          onSendOtp: () async {
                            final message = await profileProvider.save();
                            if (!context.mounted) return;
                            if (message == 'OTP sent successfully') {
                              Navigator.pop(context);
                              if (!context.mounted) return;
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return Consumer<ProfilePageProvider>(
                                    builder: (context, profileProvider, child) {
                                      return OtpVerificationDialogueWidget(
                                        controller:
                                            profileProvider.otpController,
                                        isVerifying:
                                            profileProvider.isVerifyingOtp,
                                        onCancel: () {
                                          profileProvider.clearOtpController();
                                          Navigator.pop(context);
                                        },
                                        onVerify: () async {
                                          final message = await profileProvider
                                              .verifyPhoneOtp();
                                          if (!context.mounted) return;
                                          if (message ==
                                              'Mobile number updated successfully') {
                                            Navigator.pop(context);
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              SnackBar(content: Text(message)),
                                            );
                                          } else {
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              SnackBar(content: Text(message)),
                                            );
                                          }
                                        },
                                      );
                                    },
                                  );
                                },
                              );
                            } else {
                              ScaffoldMessenger.of(
                                context,
                              ).showSnackBar(SnackBar(content: Text(message)));
                            }
                          },
                        );
                      },
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
