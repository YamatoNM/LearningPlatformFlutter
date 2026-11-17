import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../cubits/course_cubit.dart';
import '../cubits/course_state.dart';
import '../models/course_model.dart';
import '../widgets/loading_view.dart';
import '../widgets/error_view.dart';

class CourseDetailScreen extends StatefulWidget {
  final String courseId;

  const CourseDetailScreen({super.key, required this.courseId});

  @override
  State<CourseDetailScreen> createState() => _CourseDetailScreenState();
}

class _CourseDetailScreenState extends State<CourseDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CourseCubit, CourseState>(
      builder: (context, state) {
        if (state is CourseLoadingState || state is CourseInitialState) {
          return const Scaffold(body: SafeArea(child: LoadingView()));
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

        final course = appData.courses.firstWhere(
          (c) => c.id == widget.courseId,
          orElse: () => appData.courses.first,
        );

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded,
                  color: Color(0xff101012), size: 20),
              onPressed: () => Navigator.of(context).pop(),
            ),
            title: Text(
              'Course Overview',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: const Color(0xff101012),
              ),
            ),
            centerTitle: true,
            actions: [
              IconButton(
                icon: Icon(
                  course.isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_outline_rounded,
                  color: course.isFavorite
                      ? const Color(0xfff2542d)
                      : const Color(0xff898c93),
                ),
                onPressed: () => context
                    .read<CourseCubit>()
                    .toggleFavorite(course.id),
              ),
            ],
          ),
          body: Column(
            children: [
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    const SizedBox(height: 10),
                    // Hero Card matching lab v4.json design
                    _buildHeroCard(course),
                    const SizedBox(height: 18),

                    // Course Title
                    Text(
                      course.title,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xff101012),
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Rating, Duration & Lesson Count Row
                    Row(
                      children: [
                        const Icon(Icons.star_rounded,
                            color: Color(0xffffb300), size: 20),
                        const SizedBox(width: 4),
                        Text(
                          course.formattedRating,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xff101012),
                          ),
                        ),
                        const SizedBox(width: 16),
                        const Icon(Icons.access_time_rounded,
                            color: Color(0xff898c93), size: 18),
                        const SizedBox(width: 4),
                        Text(
                          course.duration,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xff898c93),
                          ),
                        ),
                        const SizedBox(width: 16),
                        const Icon(Icons.book_outlined,
                            color: Color(0xff898c93), size: 18),
                        const SizedBox(width: 4),
                        Text(
                          '${course.lessons.length} lessons',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xff898c93),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Tabs Header ("Lessons" vs "Description")
                    Container(
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xfff5f6fa),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: TabBar(
                        controller: _tabController,
                        indicator: BoxDecoration(
                          color: const Color(0xffff6f00),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        labelColor: Colors.white,
                        unselectedLabelColor: const Color(0xff7a7e8c),
                        labelStyle: GoogleFonts.plusJakartaSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                        unselectedLabelStyle: GoogleFonts.plusJakartaSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                        tabs: const [
                          Tab(text: 'Lessons'),
                          Tab(text: 'Description'),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Tab Content Body
                    SizedBox(
                      height: 340,
                      child: TabBarView(
                        controller: _tabController,
                        children: [
                          // Lessons List Tab
                          _buildLessonsTab(context, course),

                          // Description Tab
                          _buildDescriptionTab(course),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Bottom Sticky Action Bar: Price + Enroll Button
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20, vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 16,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                child: SafeArea(
                  top: false,
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Price',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xff898c93),
                            ),
                          ),
                          Text(
                            course.formattedPrice,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: course.isFree
                                  ? const Color(0xff00c853)
                                  : const Color(0xffff6f00),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                    'Successfully enrolled in "${course.title}"!'),
                                backgroundColor: const Color(0xff00c853),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xffff6f00),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            'Enroll Now',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeroCard(CourseModel course) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: const Color(0xff101012),
        image: course.hero.imageUrl.isNotEmpty
            ? DecorationImage(
                image: NetworkImage(course.hero.imageUrl),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                    Colors.black.withOpacity(0.35), BlendMode.darken),
              )
            : null,
      ),
      child: Stack(
        children: [
          // Category Label Top Left
          Positioned(
            top: 16,
            left: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                course.hero.label.toUpperCase(),
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  letterSpacing: 0.8,
                ),
              ),
            ),
          ),
          // Play Button Center
          Center(
            child: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xffff6f00).withOpacity(0.4),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.play_arrow_rounded,
                color: Color(0xffff6f00),
                size: 34,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLessonsTab(BuildContext context, CourseModel course) {
    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      itemCount: course.lessons.length,
      itemBuilder: (context, index) {
        final lesson = course.lessons[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
            color: const Color(0xfff8f9fc),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xffeeeef4)),
          ),
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: lesson.locked
                    ? const Color(0xffe8ebf0)
                    : lesson.completed
                        ? const Color(0xffe8f5e9)
                        : const Color(0xffffe0cc),
                shape: BoxShape.circle,
              ),
              child: Icon(
                lesson.locked
                    ? Icons.lock_outline_rounded
                    : lesson.completed
                        ? Icons.check_rounded
                        : Icons.play_arrow_rounded,
                color: lesson.locked
                    ? const Color(0xffa4a8ba)
                    : lesson.completed
                        ? const Color(0xff00c853)
                        : const Color(0xffff6f00),
                size: 20,
              ),
            ),
            title: Text(
              lesson.title,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: lesson.locked
                    ? const Color(0xffa4a8ba)
                    : const Color(0xff101012),
              ),
            ),
            subtitle: Text(
              lesson.duration,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: const Color(0xff898c93),
              ),
            ),
            trailing: Icon(
              Icons.chevron_right_rounded,
              color: lesson.locked
                  ? const Color(0xffd0d4dc)
                  : const Color(0xffff6f00),
            ),
            onTap: () {
              if (lesson.locked) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Enroll in course to unlock all lessons.'),
                    duration: Duration(seconds: 2),
                  ),
                );
              } else {
                context
                    .read<CourseCubit>()
                    .toggleLessonCompleted(course.id, lesson.id);
              }
            },
          ),
        );
      },
    );
  }

  Widget _buildDescriptionTab(CourseModel course) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      children: [
        Text(
          'About this Course',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: const Color(0xff101012),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          course.description.isNotEmpty
              ? course.description
              : 'No detailed description available for this course.',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: const Color(0xff606470),
            height: 1.5,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'Instructor',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: const Color(0xff101012),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: const Color(0xff3a46f0),
              child: Text(
                course.author.isNotEmpty ? course.author[0] : 'I',
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  course.author,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xff101012),
                  ),
                ),
                Text(
                  'Senior Developer & Course Author',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xff898c93),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
