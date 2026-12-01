import 'package:flutter_3_advicer/2_application/pages/advice/cubit/advicer_cubit.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_3_advicer/2_application/core/services/theme_service.dart';
import 'package:flutter_3_advicer/2_application/pages/advice/widgets/custom_button.dart';
import 'package:flutter_3_advicer/2_application/pages/advice/widgets/error_message.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_3_advicer/2_application/pages/advice/widgets/advice_field.dart';
import 'package:flutter_3_advicer/injection.dart';

class AdvicerPageWrapperPrivider extends StatelessWidget {
  const AdvicerPageWrapperPrivider({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AdvicerCubit>(),
      child: const AdvicerPage(),
    );
  }
}

class AdvicerPage extends StatelessWidget {
  const AdvicerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    final themeService = Provider.of<ThemeService>(context);
    final themeService2 = Provider.of<ThemeService>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Text('Advicer', style: themeData.textTheme.headlineLarge),
        centerTitle: true,
        actions: [
          Switch(
            value: themeService.isDarkMode,
            onChanged: (newValue) {
              themeService2
                  .toggleTheme(); // Toggle the theme using ThemeService
              // Handle theme switch
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 50.0),
        child: Column(
          children: [
            // Add your content here
            Expanded(
              child: Center(
                child: BlocBuilder<AdvicerCubit, AdvicerCubitState>(
                  builder: (context, state) {
                    if (state is AdvicerInitial) {
                      return const Text('Welcome to Advicer!');
                    } else if (state is AdvicerLoading) {
                      return SizedBox(
                        width: 48,
                        height: 48,
                        child: CircularProgressIndicator(
                          color: themeData.colorScheme.secondary,
                          strokeWidth: 4,
                        ),
                      );
                    } else if (state is AdvicerLoaded) {
                      return AdviceField(advice: state.advice);
                    } else if (state is AdvicerError) {
                      return ErrorMessage(message: state.message);
                    }
                    return const ErrorMessage(
                      message: 'uuups, something went wrong!',
                    );
                  },
                ), // Example error message
              ),
            ),
            SizedBox(
              height: 200,
              child: Center(
                child: BlocBuilder<AdvicerCubit, AdvicerCubitState>(
                  builder: (context, state) => CustomButton(
                    isLoading: state is AdvicerLoading,
                    onPressed: () =>
                        context.read<AdvicerCubit>().adviceRequested(),
                  ),
                ),
              ),
            ), // Example button
          ],
        ),
      ),
    );
  }
}
