import 'package:flutter/material.dart';
import 'package:money_managment_app/notifier/profile_page_provider.dart';
import 'package:money_managment_app/notifier/sign_in_page_provider.dart';
import 'package:money_managment_app/widgets/drawer_list_tile_widget.dart';
import 'package:provider/provider.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final signInProvider = context.watch<SignInPageProvider>();
    final profileProvider = context.watch<ProfilePageProvider>();
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Colors.black87),
            accountName: Text(profileProvider.displayName ?? 'User'),
            accountEmail: Text(profileProvider.email ?? 'No email'),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: profileProvider.profilePhoto == null
                  ? const Icon(Icons.person, size: 30, color: Colors.black)
                  : ClipOval(
                      child: SizedBox.expand(
                        child: Image.network(
                          profileProvider.profilePhoto!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.person,
                              size: 30,
                              color: Colors.black,
                            );
                          },
                        ),
                      ),
                    ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                DrawerListTileWidget(
                  icon: Icons.person,
                  title: 'Profile',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, "/profile_page");
                  },
                ),
                DrawerListTileWidget(
                  icon: Icons.account_balance_wallet,
                  title: 'Transactions',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, "/transactions_page");
                  },
                ),
                DrawerListTileWidget(
                  icon: Icons.bar_chart,
                  title: 'Statistics',
                  onTap: () {},
                ),
                DrawerListTileWidget(
                  icon: Icons.settings,
                  title: 'Settings',
                  onTap: () {},
                ),
                DrawerListTileWidget(
                  icon: Icons.list,
                  title: 'Expenses',
                  onTap: () async {},
                ),
              ],
            ),
          ),
          const Divider(),
          DrawerListTileWidget(
            icon: Icons.logout,
            iconColor: Colors.red,
            title: 'Logout',
            textColor: Colors.red,
            showArrow: false,
            onTap: () async {
              await signInProvider.logout();
            },
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
