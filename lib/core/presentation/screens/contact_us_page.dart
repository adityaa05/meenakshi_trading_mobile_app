import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meenakshitrading/core/domain/providers/auth_providers.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';
import 'package:meenakshitrading/shared/widgets/custom_app_bar.dart';
import 'package:meenakshitrading/shared/widgets/primary_button.dart';
import 'package:meenakshitrading/shared/widgets/primary_text_field.dart';

class ContactUsPage extends ConsumerStatefulWidget {
  const ContactUsPage({super.key});

  @override
  ConsumerState<ContactUsPage> createState() => _ContactUsPageState();
}

class _ContactUsPageState extends ConsumerState<ContactUsPage> {
  final _formKey = GlobalKey<FormState>();

  final subjectController = TextEditingController();
  final messageController = TextEditingController();

  @override
  void dispose() {
    subjectController.dispose();
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomAppBar(
            title: "Contact Us",
            onBackPressed: () => GoRouter.of(context).pop(),
            actionsList: const [],
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PrimaryTextField(
                      controller: subjectController,
                      label: "Subject",
                      hintText: "Enter issue subject",
                      validator: (str) =>
                          str!.isEmpty ? "Subject required" : null,
                    ),
                    16.hGap(),
                    PrimaryTextField(
                      controller: messageController,
                      label: "Message",
                      hintText: "Describe your issue",
                      maxLines: 5,
                      validator: (str) =>
                          str!.isEmpty ? "Message required" : null,
                    ),
                    32.hGap(),
                    PrimaryButton(
                      btnText: "Submit",
                      onPressed: () async {
                        if (!_formKey.currentState!.validate()) return;

                        final payload = {
                          "subject": subjectController.text.trim(),
                          "message": messageController.text.trim(),
                        };

                        final result = await ref
                            .read(userDataProvider.notifier)
                            .raiseNewTicket(context, payload);

                        if (result == true && context.mounted) {
                          GoRouter.of(context).pop();
                        }
                      },
                    ),
                    40.hGap(),
                    Text("FAQs", style: Theme.of(context).textTheme.labelLarge),
                    const SizedBox(height: 16),
                    _faqItem(
                      "I forgot my password. How do I reset it?",
                      "Go to the login page and click on 'Forgot Password'. Follow the instructions sent to your email.",
                    ),
                    _faqItem(
                      "Where can I track my orders?",
                      "You can track your orders in the 'My Orders' section under your account.",
                    ),
                    _faqItem(
                      "How do I update my contact information?",
                      "Navigate to 'My Profile' and update your details. Don’t forget to save changes.",
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _faqItem(String question, String answer) {
    return Theme(
      data: ThemeData(dividerColor: Colors.transparent),
      child: ExpansionTile(
        dense: true,
        tilePadding: EdgeInsets.zero,
        title: Text(question, style: Theme.of(context).textTheme.labelLarge),
        children: [Text(answer, style: const TextStyle(fontSize: 14))],
      ),
    );
  }
}
