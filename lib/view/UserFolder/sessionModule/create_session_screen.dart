import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/UserFolder/sessionModule/invite_participants_screen.dart';


import 'package:Fate/viewModels/controller/prefence_controller/prefence_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/seassion/create_session/create_session_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../viewModels/form_validator/session_validator.dart';

class CreateSessionScreen extends StatefulWidget {
  final PrefenceController prefenceController;
  const CreateSessionScreen({required this.prefenceController, super.key});

  @override
  State<CreateSessionScreen> createState() => _CreateSessionScreenState();
}

class _CreateSessionScreenState extends State<CreateSessionScreen> {
  final CreateSessionController createSessionController =
      Get.put(CreateSessionController());
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    Future.delayed(Duration.zero, () {
      createSessionController
          .setPreferenceData(widget.prefenceController.getPreferencesData());
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BgWidget(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: Colors.transparent,
            title: Text(
              'Create Session',
              style: urbanistFont(
                fontsize: 24,
                fontweight: FontWeight.w400,
                color: Colors.white,
              ),
            ),
            leading: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Image.asset('assets/backbutton.png')),
          ),
          body: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Form(
                key: _formKey,
                child: AppInput(
                  controller:
                      createSessionController.sessionNameController.value,
                  placeHolder: 'Enter your session name',
                  label: 'Session name',
                  validator: validateSessionTitleField,
                ),
              ),
            ],
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.all(12.0),
            child: AppButton(
              onPress: () {
                if (_formKey.currentState!.validate()) {
                  Get.to(
                    () => InviteParticipantsScreen(
                      page: 'createsession',
                      createSessionController: createSessionController,
                    ),
                  );
                }
              },
              text: 'Continue',
              backgroundColor: Colors.amber,
              textColor: Colors.black,
              verticalMargin: 20,
            ),
          ),
        ),
      ),
    );
  }
}
