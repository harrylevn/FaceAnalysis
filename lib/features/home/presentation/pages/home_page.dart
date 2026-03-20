import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_app/core/constants/app_dimens.dart';
import 'package:flutter_app/core/constants/app_strings.dart';
import 'package:flutter_app/features/home/presentation/cubit/home_cubit.dart';
import 'package:flutter_app/features/home/presentation/cubit/home_state.dart';
import 'package:flutter_app/features/home/presentation/widgets/home_item_card.dart';

/// Main home screen, automatically loads content on first render.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().loadItems();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.home)),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) => switch (state) {
          HomeInitial() || HomeLoading() =>
            const Center(child: CircularProgressIndicator()),
          HomeLoaded(:final items) => items.isEmpty
              ? const Center(child: Text(AppStrings.welcome))
              : ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) =>
                      HomeItemCard(item: items[index]),
                ),
          HomeFailure(:final message) => _ErrorView(message: message),
        },
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: AppDimens.spaceMD),
          FilledButton(
            onPressed: () => context.read<HomeCubit>().loadItems(),
            child: const Text(AppStrings.retry),
          ),
        ],
      ),
    );
  }
}
