import 'package:enx/services/support_widget.dart';
import 'package:flutter/material.dart';

enum SexualOrientationType {
  straight,
  lesbian,
  bisexual,
  asexual,
  pansexual,
  other,
}

class SexualOrientationProfile extends StatefulWidget {
  const SexualOrientationProfile({super.key});

  @override
  State<SexualOrientationProfile> createState() =>
      _SexualOrientationProfileState();
}

class _SexualOrientationProfileState
    extends State<SexualOrientationProfile> {
  SexualOrientationType selectedOrientation =
      SexualOrientationType.straight;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 20,
          ),

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [
              Text(
                "Qual sua\norientação sexual?",
                style:
                    AppWidget.whiteBoldTextStyle(
                  context,
                  0.065,
                ),
              ),

              const SizedBox(height: 30),

              AppWidget.selectCard(
                context: context,
                title: "Heterossexual",
                description:
                    "Sinto atração por homens.",
                isSelected:
                    selectedOrientation ==
                    SexualOrientationType
                        .straight,
                onTap: () {
                  setState(() {
                    selectedOrientation =
                        SexualOrientationType
                            .straight;
                  });
                },
              ),

              AppWidget.selectCard(
                context: context,
                title: "Lésbica",
                description:
                    "Sinto atração por mulheres.",
                isSelected:
                    selectedOrientation ==
                    SexualOrientationType
                        .lesbian,
                onTap: () {
                  setState(() {
                    selectedOrientation =
                        SexualOrientationType
                            .lesbian;
                  });
                },
              ),

              AppWidget.selectCard(
                context: context,
                title: "Bissexual",
                description:
                    "Sinto atração por mais de um gênero.",
                isSelected:
                    selectedOrientation ==
                    SexualOrientationType
                        .bisexual,
                onTap: () {
                  setState(() {
                    selectedOrientation =
                        SexualOrientationType
                            .bisexual;
                  });
                },
              ),

              AppWidget.selectCard(
                context: context,
                title: "Assexual",
                description:
                    "Sinto pouca ou nenhuma atração sexual.",
                isSelected:
                    selectedOrientation ==
                    SexualOrientationType
                        .asexual,
                onTap: () {
                  setState(() {
                    selectedOrientation =
                        SexualOrientationType
                            .asexual;
                  });
                },
              ),

              AppWidget.selectCard(
                context: context,
                title: "Pansexual",
                description:
                    "A atração não depende de gênero.",
                isSelected:
                    selectedOrientation ==
                    SexualOrientationType
                        .pansexual,
                onTap: () {
                  setState(() {
                    selectedOrientation =
                        SexualOrientationType
                            .pansexual;
                  });
                },
              ),

              AppWidget.selectCard(
                context: context,
                title: "Outro",
                description:
                    "Minha orientação não está listada.",
                isSelected:
                    selectedOrientation ==
                    SexualOrientationType
                        .other,
                onTap: () {
                  setState(() {
                    selectedOrientation =
                        SexualOrientationType
                            .other;
                  });
                },
              ),

              const SizedBox(height: 30),

              GestureDetector(
                onTap: () {
                  // continuar
                },

                child: Container(
                  height: 55,
                  width: double.infinity,

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.circular(50),
                  ),

                  child: Center(
                    child: Text(
                      "Continuar",

                      style:
                          AppWidget.whiteBoldTextStyle(
                        context,
                        0.04,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}