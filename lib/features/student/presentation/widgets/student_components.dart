import 'package:flutter/material.dart';
import '../../data/models/student_model.dart';

// Colors
const Color primaryColor = Color(0xFF013FC2);
const Color secondaryColor = Color(0xFF6366F1);
const Color backgroundColor = Color(0xFFF8FAFC);
const Color surfaceColor = Colors.white;
const Color textPrimary = Color(0xFF1E293B);
const Color textSecondary = Color(0xFF64748B);
const Color successColor = Color(0xFF10B981);
const Color warningColor = Color(0xFFF59E0B);
const Color errorColor = Color(0xFFEF4444);

class StudentsHeader extends StatelessWidget {
  final bool isSmall;
  final VoidCallback onFilterTap;
  final VoidCallback onMoreTap;

  const StudentsHeader({
    super.key,
    required this.isSmall,
    required this.onFilterTap,
    required this.onMoreTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isSmall ? 20 : 24,
        vertical: 18,
      ),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 25,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Students Management",
                  style: TextStyle(
                    fontSize: isSmall ? 18 : 20,
                    fontWeight: FontWeight.w800,
                    color: textPrimary,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "Dashboard Overview",
                  style: TextStyle(
                    fontSize: isSmall ? 11 : 12.5,
                    color: textSecondary.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              _RoundedIconButton(
                icon: Icons.filter_list_rounded,
                isSmall: isSmall,
                onTap: onFilterTap,
              ),
              const SizedBox(width: 10),
              _RoundedIconButton(
                icon: Icons.more_vert_rounded,
                isSmall: isSmall,
                onTap: onMoreTap,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RoundedIconButton extends StatelessWidget {
  final IconData icon;
  final bool isSmall;
  final VoidCallback onTap;

  const _RoundedIconButton({
    required this.icon,
    required this.isSmall,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.all(isSmall ? 6 : 8),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.04),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: isSmall ? 18 : 20, color: textPrimary),
      ),
    );
  }
}

class FilterTabs extends StatelessWidget {
  final List<String> options;
  final int selectedIndex;
  final Function(int index, String option) onSelect;
  final bool isSmall;

  const FilterTabs({
    super.key,
    required this.options,
    required this.selectedIndex,
    required this.onSelect,
    required this.isSmall,
  });

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(isSmall ? 20 : 24, 16, isSmall ? 20 : 24, 8),
      sliver: SliverToBoxAdapter(
        child: SizedBox(
          height: 40,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: options.length,
            itemBuilder: (context, index) {
              final option = options[index];
              final isSelected = selectedIndex == index;

              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: GestureDetector(
                  onTap: () => onSelect(index, option),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected ? primaryColor : surfaceColor,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected
                            ? primaryColor
                            : const Color(0xFFE2E8F0),
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: primaryColor.withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ]
                          : [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 4,
                                offset: const Offset(0, 1),
                              ),
                            ],
                    ),
                    child: Center(
                      child: Text(
                        option,
                        style: TextStyle(
                          color: isSelected ? Colors.white : textPrimary,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class SearchFilter extends StatelessWidget {
  final Function(String) onChanged;
  final bool isSmall;

  const SearchFilter({
    super.key,
    required this.onChanged,
    required this.isSmall,
  });

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        isSmall ? 20 : 24,
        16,
        isSmall ? 20 : 24,
        16,
      ),
      sliver: SliverToBoxAdapter(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: surfaceColor,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              const Icon(Icons.search_rounded, color: textSecondary, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  onChanged: onChanged,
                  decoration: const InputDecoration(
                    hintText: "Search students by name, class, or ID...",
                    hintStyle: TextStyle(color: textSecondary, fontSize: 14),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 16),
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

class ClassDistributionGrid extends StatelessWidget {
  final List<ClassDistribution> classes;
  final Function(ClassDistribution) onClassTap;
  final bool isSmall;

  const ClassDistributionGrid({
    super.key,
    required this.classes,
    required this.onClassTap,
    required this.isSmall,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 0.65,
      children: classes.map((classData) {
        return _ClassCard(
          classData: classData,
          isSmall: isSmall,
          onTap: () => onClassTap(classData),
        );
      }).toList(),
    );
  }
}

class _ClassCard extends StatelessWidget {
  final ClassDistribution classData;
  final bool isSmall;
  final VoidCallback onTap;

  const _ClassCard({
    required this.classData,
    required this.isSmall,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.school_rounded,
                  color: primaryColor,
                  size: 20,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Class ${classData.className}',
                style: TextStyle(
                  fontSize: isSmall ? 13 : 14,
                  fontWeight: FontWeight.bold,
                  color: textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                '${classData.totalStudents}',
                style: TextStyle(
                  fontSize: isSmall ? 16 : 18,
                  color: successColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Students',
                style: TextStyle(
                  fontSize: isSmall ? 10 : 11,
                  color: textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SectionGrid extends StatelessWidget {
  final List<ClassSection> sections;
  final Function(ClassSection) onSectionTap;
  final bool isSmall;

  const SectionGrid({
    super.key,
    required this.sections,
    required this.onSectionTap,
    required this.isSmall,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.0,
      children: sections.map((section) {
        return _SectionCard(
          section: section,
          isSmall: isSmall,
          onTap: () => onSectionTap(section),
        );
      }).toList(),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final ClassSection section;
  final bool isSmall;
  final VoidCallback onTap;

  const _SectionCard({
    required this.section,
    required this.isSmall,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Align(
                alignment: Alignment.topCenter,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.groups_rounded,
                    color: primaryColor,
                    size: 18,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                section.name,
                style: TextStyle(
                  fontSize: isSmall ? 14 : 15,
                  fontWeight: FontWeight.bold,
                  color: textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${section.studentCount} Students',
                style: TextStyle(
                  fontSize: isSmall ? 12 : 13,
                  color: successColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                section.teacherName,
                style: TextStyle(
                  fontSize: isSmall ? 10 : 11,
                  color: textSecondary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class StudentCard extends StatelessWidget {
  final Student student;
  final bool isSmall;
  final VoidCallback onEmailTap;
  final VoidCallback onMoreTap;

  const StudentCard({
    super.key,
    required this.student,
    required this.isSmall,
    required this.onEmailTap,
    required this.onMoreTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 16 : 20),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: isSmall ? 50 : 56,
            height: isSmall ? 50 : 56,
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              Icons.person_rounded,
              color: primaryColor,
              size: isSmall ? 24 : 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  student.name,
                  style: TextStyle(
                    fontSize: isSmall ? 16 : 17,
                    fontWeight: FontWeight.bold,
                    color: textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  'Class ${student.className}${student.section} • Roll: ${student.rollNo} • ID: ${student.id}',
                  style: TextStyle(
                    fontSize: isSmall ? 12 : 13,
                    color: textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    _StatusChip(
                      text: '${student.attendance} Attendance',
                      color: primaryColor,
                    ),
                    _StatusChip(
                      text: student.feesStatus == 'paid'
                          ? 'Fees Paid'
                          : 'Fees Pending',
                      color: student.feesStatus == 'paid'
                          ? successColor
                          : warningColor,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: successColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  student.status.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 10,
                    color: successColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _ActionButton(icon: Icons.email_rounded, onTap: onEmailTap),
                  const SizedBox(width: 8),
                  _ActionButton(
                    icon: Icons.more_vert_rounded,
                    onTap: onMoreTap,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String text;
  final Color color;

  const _StatusChip({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ActionButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 16, color: textSecondary),
      ),
    );
  }
}

class StudentsListHeader extends StatelessWidget {
  final int count;
  final bool isSmall;

  const StudentsListHeader({
    super.key,
    required this.count,
    required this.isSmall,
  });

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(isSmall ? 20 : 24, 16, isSmall ? 20 : 24, 8),
      sliver: SliverToBoxAdapter(
        child: Row(
          children: [
            Text(
              "Student Records",
              style: TextStyle(
                fontSize: isSmall ? 18 : 20,
                fontWeight: FontWeight.bold,
                color: textPrimary,
              ),
            ),
            const Spacer(),
            Text(
              '$count students',
              style: TextStyle(
                fontSize: isSmall ? 12 : 13,
                color: textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
