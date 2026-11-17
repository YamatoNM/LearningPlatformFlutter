import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../cubits/course_cubit.dart';
import '../cubits/course_state.dart';
import '../widgets/course_card.dart';
import '../widgets/empty_view.dart';
import '../widgets/loading_view.dart';
import '../widgets/error_view.dart';

class FavoritesTab extends StatelessWidget {
  final VoidCallback onExploreCourses;

  const FavoritesTab({super.key, required this.onExploreCourses});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff8f9fc),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        title: Text(
          'My Favorites',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: const Color(0xff16161a),
          ),
        ),
      ),
      body: BlocBuilder<CourseCubit, CourseState>(
        builder: (context, state) {
          if (state is CourseLoadingState || state is CourseInitialState) {
            return const LoadingView();
          }

          if (state is CourseErrorState) {
            return ErrorView(
              errorMessage: state.errorMessage,
              onRetry: () => context.read<CourseCubit>().loadAppData(),
            );
          }

          final appData = (state is CourseSuccessState)
              ? state.appData
              : (state as CourseEmptyState).appData;

          final favoriteCourses =
              appData.courses.where((c) => c.isFavorite).toList();

          if (favoriteCourses.isEmpty) {
            return EmptyView(
              title: 'No Favorite Courses Yet',
              message:
                  'Tap the heart icon on any course in the catalog to add it to your personal favorites list.',
              buttonText: 'Explore Catalog',
              onAction: onExploreCourses,
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            physics: const BouncingScrollPhysics(),
            itemCount: favoriteCourses.length,
            itemBuilder: (context, index) {
              final course = favoriteCourses[index];
              return CourseCard(
                course: course,
                onFavoriteToggle: () => context
                    .read<CourseCubit>()
                    .toggleFavorite(course.id),
              );
            },
          );
        },
      ),
    );
  }
}
