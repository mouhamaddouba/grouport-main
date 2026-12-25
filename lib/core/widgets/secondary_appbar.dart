import 'package:flutter/material.dart';
import 'package:grouport/core/constants/const_colors.dart';
import 'package:grouport/core/widgets/general_back_button.dart';

class SecondaryAppBar extends StatelessWidget {
  const SecondaryAppBar({
    required this.child,
    Key? key,
    required this.title,
    this.subtitle,
    this.backIcon,
    this.centerTitle = false,
  }) : super(key: key);
  final Widget child;
  final String title;
  final String? subtitle;
  final Widget? backIcon;
  final bool centerTitle;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        color: ColorsManager.primaryBlue,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 5, vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        backIcon ?? const GeneralBackButton(),
                        const SizedBox(width: 5),
                        if (centerTitle) const Spacer(),
                        if (subtitle == null)
                          Text(
                            title,
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                  color: ColorsManager.white,
                                ),
                          ),
                        if (centerTitle) const Spacer(flex: 2),
                      ],
                    ),
                  ),
                  if (subtitle != null)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 16),
                      child: Text(
                        title,
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                              color: ColorsManager.white,
                            ),
                        textAlign: TextAlign.start,
                      ),
                    ),
                  if (subtitle != null)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 16),
                      child: Text(
                        subtitle!,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: ColorsManager.white,
                            ),
                        textAlign: TextAlign.start,
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                color: Colors.white,
                child: Column(
                  children: [
                    Expanded(child: child),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
