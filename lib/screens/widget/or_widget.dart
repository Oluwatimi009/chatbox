import 'package:chatboxapp/core/constant/constant.dart';
import 'package:chatboxapp/core/extensions/theme_extension.dart';
import 'package:flutter/material.dart';

class OrWidget extends StatelessWidget {
  const OrWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Divider(color: AppColor.primary)),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("OR", style: context.textTheme.titleMedium),
        ),
        Expanded(child: Divider(color: AppColor.primary)),
      ],
    );
  }
}
