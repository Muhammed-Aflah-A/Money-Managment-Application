import 'package:flutter/material.dart';
import 'package:money_managment_app/notifier/profile_page_provider.dart';
import 'package:provider/provider.dart';

class ProfilePictureWidget extends StatefulWidget {
  const ProfilePictureWidget({super.key});

  @override
  State<ProfilePictureWidget> createState() => _ProfilePictureWidgetState();
}

class _ProfilePictureWidgetState extends State<ProfilePictureWidget> {
  @override
  Widget build(BuildContext context) {
    final profileProvider = context.watch<ProfilePageProvider>();
    return Center(
      child: Stack(
        children: [
          CircleAvatar(
            radius: 60,
            backgroundColor: Colors.white,
            child: profileProvider.isUploadingProfilePhoto
                ? const CircularProgressIndicator()
                : profileProvider.profilePhoto == null
                ? const Icon(Icons.person, size: 60, color: Colors.black)
                : ClipOval(
                    child: Image.network(
                      profileProvider.profilePhoto!,
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.person,
                          size: 60,
                          color: Colors.black,
                        );
                      },
                    ),
                  ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: CircleAvatar(
              backgroundColor: Colors.black,
              radius: 18,
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: const Icon(Icons.edit, size: 18, color: Colors.white),
                onPressed: profileProvider.isUploadingProfilePhoto
                    ? null
                    : () async {
                        final message = await profileProvider
                            .pickProfileImage();
                        if (!context.mounted || message.isEmpty) {
                          return;
                        }
                        ScaffoldMessenger.of(context)
                            .showSnackBar(SnackBar(content: Text(message)));
                      },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
