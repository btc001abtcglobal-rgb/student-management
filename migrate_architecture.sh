#!/bin/bash

# Flutter Project Architecture Reorganization Script
# This script completes the migration to clean architecture

set -e  # Exit on error

echo "🚀 Starting Flutter Architecture Reorganization..."
echo ""

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Navigate to project root
cd "$(dirname "$0")/.."

echo -e "${BLUE}Phase 1: Completing Feature Migrations${NC}"
echo "=========================================="

# Teacher feature (if not already moved)
echo -e "${YELLOW}Migrating Teacher feature...${NC}"
[ -f "lib/features/academics/presentation/admin/teachers_screen.dart" ] && \
  mv lib/features/academics/presentation/admin/teachers_screen.dart lib/features/teacher/presentation/screens/ || true
[ -f "lib/features/academics/presentation/teacher/teacher_academics_screen.dart" ] && \
  mv lib/features/academics/presentation/teacher/teacher_academics_screen.dart lib/features/teacher/presentation/screens/ || true
[ -f "lib/features/academics/presentation/teacher/teacher_attendance_screen.dart" ] && \
  mv lib/features/academics/presentation/teacher/teacher_attendance_screen.dart lib/features/teacher/presentation/screens/ || true

# Attendance feature
echo -e "${YELLOW}Migrating Attendance feature...${NC}"
[ -f "lib/features/academics/presentation/admin/attendance_screen.dart" ] && \
  mv lib/features/academics/presentation/admin/attendance_screen.dart lib/features/attendance/presentation/screens/ || true
[ -f "lib/features/academics/presentation/parent/parents_attendance_screen.dart" ] && \
  mv lib/features/academics/presentation/parent/parents_attendance_screen.dart lib/features/attendance/presentation/screens/ || true

# Homework feature
echo -e "${YELLOW}Migrating Homework feature...${NC}"
[ -f "lib/features/academics/presentation/parent/parents_homeworks_screen.dart" ] && \
  mv lib/features/academics/presentation/parent/parents_homeworks_screen.dart lib/features/homework/presentation/screens/ || true
[ -f "lib/features/academics/presentation/student/student_task.dart" ] && \
  mv lib/features/academics/presentation/student/student_task.dart lib/features/homework/presentation/screens/ || true

# Marks feature
echo -e "${YELLOW}Migrating Marks feature...${NC}"
[ -f "lib/features/academics/presentation/parent/parents_marks_screen.dart" ] && \
  mv lib/features/academics/presentation/parent/parents_marks_screen.dart lib/features/marks/presentation/screens/ || true

echo ""
echo -e "${BLUE}Phase 2: User/Profile Feature Migration${NC}"
echo "=========================================="

# Create user feature structure if not exists
mkdir -p lib/features/user/presentation/screens

# Move profile screens
echo -e "${YELLOW}Migrating profile screens to User feature...${NC}"
[ -f "lib/features/auth/presentation/admin_profile_screen.dart" ] && \
  mv lib/features/auth/presentation/admin_profile_screen.dart lib/features/user/presentation/screens/ || true
[ -f "lib/features/auth/presentation/teacher_profile_screen.dart" ] && \
  mv lib/features/auth/presentation/teacher_profile_screen.dart lib/features/user/presentation/screens/ || true
[ -f "lib/features/auth/presentation/teacher_edit_profile_screen.dart" ] && \
  mv lib/features/auth/presentation/teacher_edit_profile_screen.dart lib/features/user/presentation/screens/ || true
[ -f "lib/features/auth/presentation/student_profile.dart" ] && \
  mv lib/features/auth/presentation/student_profile.dart lib/features/user/presentation/screens/ || true
[ -f "lib/features/auth/presentation/parent_profile.dart" ] && \
  mv lib/features/auth/presentation/parent_profile.dart lib/features/user/presentation/screens/ || true

echo ""
echo -e "${BLUE}Phase 3: Auth Feature Reorganization${NC}"
echo "=========================================="

# Create auth presentation structure
mkdir -p lib/features/auth/presentation/screens

# Move auth screens
echo -e "${YELLOW}Organizing auth screens...${NC}"
[ -f "lib/features/auth/presentation/login_screen.dart" ] && \
  mv lib/features/auth/presentation/login_screen.dart lib/features/auth/presentation/screens/ || true
[ -f "lib/features/auth/presentation/forgot_password_screen.dart" ] && \
  mv lib/features/auth/presentation/forgot_password_screen.dart lib/features/auth/presentation/screens/ || true
[ -f "lib/features/auth/presentation/otp_screen.dart" ] && \
  mv lib/features/auth/presentation/otp_screen.dart lib/features/auth/presentation/screens/ || true
[ -f "lib/features/auth/presentation/reset_password_screen.dart" ] && \
  mv lib/features/auth/presentation/reset_password_screen.dart lib/features/auth/presentation/screens/ || true
[ -f "lib/features/auth/presentation/role_based_screen.dart" ] && \
  mv lib/features/auth/presentation/role_based_screen.dart lib/features/auth/presentation/screens/ || true

echo ""
echo -e "${BLUE}Phase 4: AI Assistant Feature${NC}"
echo "=========================================="

# Rename AI to ai_assistant
echo -e "${YELLOW}Renaming AI feature to ai_assistant...${NC}"
[ -d "lib/features/AI" ] && mv lib/features/AI lib/features/ai_assistant || true

# Move AI files
[ -f "lib/features/ai_assistant/data/services/ai_service.dart" ] && \
  mv lib/features/ai_assistant/data/services/ai_service.dart lib/features/ai_assistant/data/datasources/ || true
[ -f "lib/features/ai_assistant/data/models/admin_ai_message.dart" ] && \
  mv lib/features/ai_assistant/data/models/admin_ai_message.dart lib/features/ai_assistant/data/models/ai_message_model.dart || true
[ -f "lib/features/ai_assistant/presentation/screens/admin_ai_screen.dart" ] && \
  mv lib/features/ai_assistant/presentation/screens/admin_ai_screen.dart lib/features/ai_assistant/presentation/screens/ai_chat_screen.dart || true

# Move AI chat dialog from dashboard
[ -f "lib/features/dashboard/widgets/ai_chat_dialog.dart" ] && \
  mv lib/features/dashboard/widgets/ai_chat_dialog.dart lib/features/ai_assistant/presentation/widgets/ || true

echo ""
echo -e "${BLUE}Phase 5: Chat Feature Reorganization${NC}"
echo "=========================================="

# Create chat structure
mkdir -p lib/features/chat/presentation/screens

# Move and rename chat screens
echo -e "${YELLOW}Organizing chat screens...${NC}"
[ -f "lib/features/chat/teacher_chat_list_screen.dart" ] && \
  mv lib/features/chat/teacher_chat_list_screen.dart lib/features/chat/presentation/screens/chat_list_screen.dart || true
[ -f "lib/features/chat/teacher_chat_screen.dart" ] && \
  mv lib/features/chat/teacher_chat_screen.dart lib/features/chat/presentation/screens/chat_screen.dart || true

echo ""
echo -e "${BLUE}Phase 6: Dashboard Feature Reorganization${NC}"
echo "=========================================="

# Create dashboard structure
mkdir -p lib/features/dashboard/presentation/screens

# Move and rename dashboard screens
echo -e "${YELLOW}Organizing dashboard screens...${NC}"
[ -f "lib/features/dashboard/admin_dashboard.dart" ] && \
  mv lib/features/dashboard/admin_dashboard.dart lib/features/dashboard/presentation/screens/admin_dashboard_screen.dart || true
[ -f "lib/features/dashboard/teacher.dashbaord.dart" ] && \
  mv lib/features/dashboard/teacher.dashbaord.dart lib/features/dashboard/presentation/screens/teacher_dashboard_screen.dart || true
[ -f "lib/features/dashboard/student_dashboard_screen.dart" ] && \
  mv lib/features/dashboard/student_dashboard_screen.dart lib/features/dashboard/presentation/screens/ || true
[ -f "lib/features/dashboard/parents_dashboard.dart" ] && \
  mv lib/features/dashboard/parents_dashboard.dart lib/features/dashboard/presentation/screens/parent_dashboard_screen.dart || true

echo ""
echo -e "${BLUE}Phase 7: Cleanup${NC}"
echo "=========================================="

# Remove empty directories
echo -e "${YELLOW}Removing empty directories...${NC}"
find lib/features -type d -empty -delete 2>/dev/null || true
[ -d "lib/widgets" ] && rmdir lib/widgets 2>/dev/null || true
[ -d "lib/features/navigation" ] && rm -rf lib/features/navigation || true
[ -d "lib/features/academics" ] && rm -rf lib/features/academics || true
[ -d "lib/features/auth/providers" ] && rmdir lib/features/auth/providers 2>/dev/null || true

echo ""
echo -e "${GREEN}✅ File migration complete!${NC}"
echo ""
echo -e "${YELLOW}⚠️  IMPORTANT NEXT STEPS:${NC}"
echo "1. Run: flutter pub get"
echo "2. Update all import statements (see import_updates.md)"
echo "3. Run: flutter analyze"
echo "4. Fix any remaining import errors"
echo "5. Run: flutter test"
echo "6. Build and test the app"
echo ""
echo -e "${BLUE}📝 See migration_report.md for detailed changes${NC}"
