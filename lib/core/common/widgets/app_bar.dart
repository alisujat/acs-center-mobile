import 'package:blog_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Widget? child;

  const CommonAppBar({super.key, required this.title, this.child});

  @override
  Widget build(BuildContext context) {
    final double appBarHeight = child == null ? 50 : 150;

    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthFailure) {
          ScaffoldMessenger.of(context).clearSnackBars();
          ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Something went wrong')));
        }
      },
      builder: (context, state) {
        return AppBar(
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(appBarHeight - kToolbarHeight),
            child: child ?? const SizedBox.shrink(),
          ),
          backgroundColor: Theme.of(context).colorScheme.onSecondary,
          title: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(title),
          ),
          actions: [
            IconButton(
              tooltip: 'Support',
              icon: const Icon(Icons.support_agent),
              onPressed: () {
                context.read<AuthBloc>().add(AuthSignOut());
              },
            ),
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: IconButton(
                tooltip: 'Logout',
                icon: const Icon(Icons.logout),
                onPressed: () {},
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Size get preferredSize {
    final double height = child == null ? 50 : 150;
    return Size.fromHeight(height);
  }
}
