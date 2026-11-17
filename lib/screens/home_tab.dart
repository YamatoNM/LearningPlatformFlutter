import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../cubits/course_cubit.dart';
import '../cubits/course_state.dart';
import '../widgets/course_card.dart';
import '../widgets/learned_today_widget.dart';
import '../widgets/learning_plan_card.dart';
import '../widgets/loading_view.dart';
import '../widgets/error_view.dart';

class HomeTab extends StatelessWidget {
  final VoidCallback onNavigateToCatalog;

  const HomeTab({super.key, required this.onNavigateToCatalog});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CourseCubit, CourseState>(
      builder: (context, state) {
        if (state is CourseLoadingState || state is CourseInitialState) {
          return const Scaffold(
            body: SafeArea(child: LoadingView()),
          );
        }

        if (state is CourseErrorState) {
          return Scaffold(
            body: SafeArea(
              child: ErrorView(
                errorMessage: state.errorMessage,
                onRetry: () => context.read<CourseCubit>().loadAppData(),
              ),
            ),
          );
        }

        final appData = (state is CourseSuccessState)
            ? state.appData
            : (state as CourseEmptyState).appData;

        final header = appData.header;
        final learnedToday = appData.learnedToday;
        final learningPlans = appData.learningPlanItems;
        final meetup = appData.meetup;
        final featuredCourses = appData.courses;

        return Scaffold(
          backgroundColor: const Color(0xfff8f9fc),
          body: SafeArea(
            child: RefreshIndicator(
              onRefresh: () => context.read<CourseCubit>().loadAppData(),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics()),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                children: [
                  // Header Row: Avatar, Greeting, Subtitle, Notification
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            header.greeting,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              color: const Color(0xff101012),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            header.subtitle,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xff898c93),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          // Notification Bell
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(color: const Color(0xffeeeef4)),
                            ),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                const Icon(
                                  Icons.notifications_none_rounded,
                                  color: Color(0xff101012),
                                  size: 24,
                                ),
                                if (header.hasUnreadNotification)
                                  Positioned(
                                    top: 10,
                                    right: 12,
                                    child: Container(
                                      width: 8,
                                      height: 8,
                                      decoration: const BoxDecoration(
                                        color: Color(0xfff2542d),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          // Avatar
                          CircleAvatar(
                            radius: 22,
                            backgroundColor: const Color(0xff3a46f0),
                            backgroundImage: header.avatarUrl.isNotEmpty
                                ? NetworkImage(header.avatarUrl)
                                : null,
                            child: header.avatarUrl.isEmpty
                                ? const Text(
                                    'K',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  )
                                : null,
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Learned Today Card
                  LearnedTodayWidget(data: learnedToday),

                  const SizedBox(height: 20),

                  // Learning Prompt Banner ("What do you want to learn today?")
                  Container(
                    width: double.infinity,
                    height: 160,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: const LinearGradient(
                        colors: [Color(0xff3a46f0), Color(0xff6c77ff)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xff3a46f0).withOpacity(0.3),
                          blurRadius: 16,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          right: -20,
                          bottom: -20,
                          child: Opacity(
                            opacity: 0.15,
                            child: Icon(
                              Icons.menu_book_rounded,
                              size: 180,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: 220,
                                child: Text(
                                  'What do you want to learn today?',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white,
                                    height: 1.3,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 14),
                              ElevatedButton(
                                onPressed: onNavigateToCatalog,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xffff6f00),
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 18, vertical: 10),
                                  elevation: 0,
                                ),
                                child: Text(
                                  'Get Started',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Learning Plan Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Learning Plan',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xff101012),
                        ),
                      ),
                      Text(
                        '${learningPlans.length} active',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xff898c93),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ...learningPlans
                      .map((item) => LearningPlanCard(item: item)),

                  const SizedBox(height: 24),

                  // Featured Courses Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Featured Courses',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xff101012),
                        ),
                      ),
                      GestureDetector(
                        onTap: onNavigateToCatalog,
                        child: Text(
                          'View All',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xff3a46f0),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ...featuredCourses.take(3).map((course) {
                    return CourseCard(
                      course: course,
                      onFavoriteToggle: () => context
                          .read<CourseCubit>()
                          .toggleFavorite(course.id),
                    );
                  }),

                  const SizedBox(height: 16),

                  // Meetup Banner
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xfffff8f3),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xffffe0cc)),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: const Color(0xffff6f00).withOpacity(0.12),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.groups_rounded,
                            color: Color(0xffff6f00),
                            size: 26,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                meetup.title,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: const Color(0xff101012),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                meetup.subtitle,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xff898c93),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Color(0xffff6f00),
                          size: 16,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
