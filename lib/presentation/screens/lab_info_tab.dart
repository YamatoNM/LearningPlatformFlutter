import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../blocs/course_cubit.dart';
import '../blocs/course_state.dart';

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
          'Laborator nr 4 - Architecture',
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
            stateName = 'HTTP Loading...';
            stateColor = const Color(0xffff6f00);
          } else if (state is CourseSuccessState) {
            stateName = 'HTTP 200 OK (${state.filteredCourses.length} items)';
            stateColor = const Color(0xff00c853);
          } else if (state is CourseEmptyState) {
            stateName = 'Empty Results';
            stateColor = const Color(0xff7a7e8c);
          } else if (state is CourseErrorState) {
            stateName = 'HTTP Error State';
            stateColor = const Color(0xfff2542d);
          }

          return ListView(
            padding: const EdgeInsets.all(20),
            physics: const BouncingScrollPhysics(),
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xffeeeef4)),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xff1e1e50).withValues(alpha: 0.04),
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
                          'REST API Status',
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
                            color: stateColor.withValues(alpha: 0.12),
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
                      'Laborator nr 4 Verification',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xff16161a),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'HTTP REST API Services, JSON Serialization & Clean Architecture',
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

              Text(
                'Clean Architecture Layers',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xff16161a),
                ),
              ),
              const SizedBox(height: 10),

              _buildLayerCard(
                layerName: '1. Presentation Layer',
                badgeColor: const Color(0xff3a46f0),
                description:
                    'CourseCubit & CourseState, Ecrane UI (Home, Catalog, Favorites, Detail) și Widget-uri reutilizabile.',
              ),
              _buildLayerCard(
                layerName: '2. Domain Layer',
                badgeColor: const Color(0xffff6f00),
                description:
                    'Entități pure Dart (CourseEntity, LessonEntity), Interfața Repozitoriului și UseCase-uri (GetAppDataUseCase, EnrollCourseUseCase).',
              ),
              _buildLayerCard(
                layerName: '3. Data Layer',
                badgeColor: const Color(0xff00c853),
                description:
                    'Modele DTO cu la fromJson/toJson, Data Sources (CourseRemoteDataSource cu package:http & LocalDataSource) și Implementarea Repozitoriului.',
              ),

              const SizedBox(height: 20),

              Text(
                'Requirements Checklist',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xff16161a),
                ),
              ),
              const SizedBox(height: 10),

              _buildCheckItem(
                title: 'HTTP Web Services & REST API',
                subtitle: 'package:http GET/POST requests',
                isChecked: true,
              ),
              _buildCheckItem(
                title: 'JSON Serialization & Deserialization',
                subtitle: 'fromJson / toJson in Data DTO Models',
                isChecked: true,
              ),
              _buildCheckItem(
                title: 'Clean Architecture Principles',
                subtitle: 'Strict separation of Presentation, Domain & Data',
                isChecked: true,
              ),
              _buildCheckItem(
                title: 'Async Operations & Error Handling',
                subtitle: 'Loading, Success, Empty, Error states handled',
                isChecked: true,
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () =>
                          context.read<CourseCubit>().fetchAppData(),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xff3a46f0),
                        side: const BorderSide(color: Color(0xff3a46f0)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: Text(
                        'Execute HTTP GET',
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
                        'Simulate HTTP Error',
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

  Widget _buildLayerCard({
    required String layerName,
    required Color badgeColor,
    required String description,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xffeeeef4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            layerName,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: badgeColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: const Color(0xff606470),
              height: 1.4,
            ),
          ),
        ],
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
