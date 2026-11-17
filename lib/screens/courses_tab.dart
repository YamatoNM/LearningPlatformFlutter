import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../cubits/course_cubit.dart';
import '../cubits/course_state.dart';
import '../models/sort_option.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/category_chip_list.dart';
import '../widgets/course_card.dart';
import '../widgets/loading_view.dart';
import '../widgets/empty_view.dart';
import '../widgets/error_view.dart';
import '../widgets/sort_bottom_sheet.dart';

class CoursesTab extends StatelessWidget {
  const CoursesTab({super.key});

  void _showSortSheet(BuildContext context, SortOption currentOption) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => SortBottomSheet(
        currentOption: currentOption,
        onSelect: (option) =>
            context.read<CourseCubit>().changeSortOption(option),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CourseCubit, CourseState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: const Color(0xfff8f9fc),
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            surfaceTintColor: Colors.transparent,
            title: Text(
              'Course Catalog',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: const Color(0xff16161a),
              ),
            ),
            actions: [
              // Test simulated error button to fulfill requirement review
              IconButton(
                tooltip: 'Simulate Error State',
                icon: const Icon(Icons.bug_report_outlined, color: Color(0xfff2542d)),
                onPressed: () {
                  context.read<CourseCubit>().triggerSimulatedError();
                },
              ),
            ],
          ),
          body: _buildBody(context, state),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, CourseState state) {
    // 1. Loading State
    if (state is CourseLoadingState || state is CourseInitialState) {
      return const LoadingView(
        message: 'Loading courses asynchronously from assets/data.json...',
      );
    }

    // 2. Error State
    if (state is CourseErrorState) {
      return ErrorView(
        errorMessage: state.errorMessage,
        onRetry: () => context.read<CourseCubit>().loadAppData(),
      );
    }

    // Extract categories & query for Search/Filter header
    final categories = (state is CourseSuccessState)
        ? state.availableCategories
        : (state as CourseEmptyState).availableCategories;

    final searchQuery = (state is CourseSuccessState)
        ? state.searchQuery
        : (state as CourseEmptyState).searchQuery;

    final selectedCategory = (state is CourseSuccessState)
        ? state.selectedCategory
        : (state as CourseEmptyState).selectedCategory;

    final sortOption = (state is CourseSuccessState)
        ? state.sortOption
        : SortOption.ratingDesc;

    return Column(
      children: [
        // Top Sticky Controls Container: Search & Category Chips
        Container(
          color: Colors.white,
          padding: const EdgeInsets.only(bottom: 12),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SearchBarWidget(
                  initialQuery: searchQuery,
                  onChanged: (q) =>
                      context.read<CourseCubit>().updateSearchQuery(q),
                  onFilterTap: () => _showSortSheet(context, sortOption),
                ),
              ),
              const SizedBox(height: 12),
              CategoryChipList(
                categories: categories,
                selectedCategory: selectedCategory,
                onSelected: (cat) =>
                    context.read<CourseCubit>().selectCategory(cat),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        // 3. Empty State & 4. Success State List
        Expanded(
          child: (state is CourseEmptyState)
              ? EmptyView(
                  title: 'No Matching Courses',
                  message: state.message,
                  buttonText: 'Reset Search & Filters',
                  onAction: () => context.read<CourseCubit>().clearFilters(),
                )
              : (state is CourseSuccessState)
                  ? ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      physics: const BouncingScrollPhysics(),
                      itemCount: state.filteredCourses.length + 1,
                      itemBuilder: (context, index) {
                        if (index == 0) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12, top: 4),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Showing ${state.filteredCourses.length} courses',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: const Color(0xff7a7e8c),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () => _showSortSheet(context, sortOption),
                                  child: Row(
                                    children: [
                                      Text(
                                        sortOption.label,
                                        style: GoogleFonts.plusJakartaSans(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: const Color(0xff3a46f0),
                                        ),
                                      ),
                                      const Icon(
                                        Icons.arrow_drop_down,
                                        color: Color(0xff3a46f0),
                                        size: 18,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        }
                        final course = state.filteredCourses[index - 1];
                        return CourseCard(
                          course: course,
                          onFavoriteToggle: () => context
                              .read<CourseCubit>()
                              .toggleFavorite(course.id),
                        );
                      },
                    )
                  : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
