import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../cubits/course_cubit.dart';
import '../cubits/course_state.dart';

class LabInfoTab extends StatelessWidget {
  const LabInfoTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff8f9fc),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        title: Text(
          'Laborator nr 3 - Details',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: const Color(0xff16161a),
          ),
        ),
      ),
      body: BlocBuilder<CourseCubit, CourseState>(
        builder: (context, state) {
          String stateName = 'Unknown';
          Color stateColor = const Color(0xff3a46f0);

          if (state is CourseLoadingState) {
            stateName = 'LoadingState';
            stateColor = const Color(0xffff6f00);
          } else if (state is CourseSuccessState) {
            stateName = 'SuccessState (${state.filteredCourses.length} items)';
            stateColor = const Color(0xff00c853);
          } else if (state is CourseEmptyState) {
            stateName = 'EmptyState';
            stateColor = const Color(0xff7a7e8c);
          } else if (state is CourseErrorState) {
            stateName = 'ErrorState';
            stateColor = const Color(0xfff2542d);
          }

          return ListView(
            padding: const EdgeInsets.all(20),
            physics: const BouncingScrollPhysics(),
            children: [
              // Header Status Card
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xffeeeef4)),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xff1e1e50).withOpacity(0.04),
                      blurRadius: 14,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Current App State',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xff7a7e8c),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: stateColor.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: Text(
                            stateName,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: stateColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Requirements Verification',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xff16161a),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'State Management, Async Programming & Modular Architecture',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xff7a7e8c),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Checklist Section
              Text(
                'Implemented Features',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xff16161a),
                ),
              ),
              const SizedBox(height: 10),

              _buildCheckItem(
                title: 'State Management Package',
                subtitle: 'flutter_bloc (CourseCubit & CourseState)',
                isChecked: true,
              ),
              _buildCheckItem(
                title: 'Asynchronous Data Loading',
                subtitle: 'Loads assets/data.json via CourseRepository',
                isChecked: true,
              ),
              _buildCheckItem(
                title: 'Required States Handled',
                subtitle: 'Loading, Success, Empty, and Error states',
                isChecked: true,
              ),
              _buildCheckItem(
                title: 'Search & Category Filtering',
                subtitle: 'Real-time search query and category chips',
                isChecked: true,
              ),
              _buildCheckItem(
                title: 'Sorting Functionality',
                subtitle: 'Sort by Title, Rating, Price, and Duration',
                isChecked: true,
              ),
              _buildCheckItem(
                title: 'Favorites Management',
                subtitle: 'Reactive add/remove favorites across all screens',
                isChecked: true,
              ),
              _buildCheckItem(
                title: 'Details Navigation',
                subtitle: 'Course overview page matching lab v4.json schema',
                isChecked: true,
              ),

              const SizedBox(height: 20),

              // Interactive State Testing Buttons
              Text(
                'Test Application States',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xff16161a),
                ),
              ),
              const SizedBox(height: 10),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () =>
                          context.read<CourseCubit>().loadAppData(),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xff3a46f0),
                        side: const BorderSide(color: Color(0xff3a46f0)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: Text(
                        'Reload (Success)',
                        style: GoogleFonts.plusJakartaSans(
                            fontSize: 12, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () =>
                          context.read<CourseCubit>().triggerSimulatedError(),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xfff2542d),
                        side: const BorderSide(color: Color(0xfff2542d)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: Text(
                        'Simulate Error',
                        style: GoogleFonts.plusJakartaSans(
                            fontSize: 12, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildCheckItem({
    required String title,
    required String subtitle,
    required bool isChecked,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xffeeeef4)),
      ),
      child: Row(
        children: [
          Icon(
            isChecked ? Icons.check_circle_rounded : Icons.radio_button_unchecked,
            color: isChecked ? const Color(0xff00c853) : const Color(0xffa4a8ba),
            size: 22,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xff16161a),
                  ),
                ),
                Text(
                  subtitle,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xff7a7e8c),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
