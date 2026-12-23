import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:weddingsite2/core/theme/theme.dart';
import 'package:weddingsite2/core/utils/screen_utils.dart';
import 'package:weddingsite2/shared/widgets/floating_firefly.dart';

class GuestList extends StatefulWidget {
  const GuestList({super.key});

  @override
  State<GuestList> createState() => _GuestListState();
}

class _GuestListState extends State<GuestList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.charcoal,
      body: Stack(
        children: [
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance.collection('guests').snapshots(),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return const Center(child: Text('Something went wrong'));
              }
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              final docs = snapshot.data?.docs ?? [];

              return Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: MyUtility(context).width * 0.08,
                  vertical: 40,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Guest List',
                      style: GoogleFonts.playfairDisplay(
                        color: AppColors.gold,
                        fontSize: MyUtility(context).width / 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Expanded(
                      child: ListView.builder(
                        itemCount: docs.length,
                        itemBuilder: (context, index) {
                          final data =
                              docs[index].data() as Map<String, dynamic>;
                          final name = data['name']?.toString() ?? 'Unknown';
                          final yes = data['yes'] == true;
                          final no = data['no'] == true;
                          final alcohol = data['alcohol'] == true;

                          String status;
                          if (yes) {
                            status = 'Attending';
                          } else if (no) {
                            status = 'Not attending';
                          } else {
                            status = 'No response';
                          }

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    name,
                                    style: GoogleFonts.playfairDisplay(
                                      color: AppColors.white,
                                      fontSize:
                                          MyUtility(context).width / 70,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    status,
                                    style: GoogleFonts.playfairDisplay(
                                      color: AppColors.white,
                                      fontSize:
                                          MyUtility(context).width / 80,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    alcohol
                                        ? 'Alcohol-free'
                                        : 'Standard bar',
                                    style: GoogleFonts.playfairDisplay(
                                      color: AppColors.white,
                                      fontSize:
                                          MyUtility(context).width / 80,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          ...List.generate(3, (_) => const FloatingFirefly()),
        ],
      ),
    );
  }
}
