import '../models/admin_ai_message.dart';

class AIService {
  AdminAIMessage getInitialMessage() {
    return AdminAIMessage(
      text:
          "Hello! I'm your AI Teaching Assistant. I can help you with:\n\n• Teacher workload analysis\n• Class scheduling optimization\n• Performance insights\n• Resource recommendations\n• Staff development planning",
      isUser: false,
      timestamp: DateTime.now().subtract(const Duration(minutes: 2)),
    );
  }

  Future<AdminAIMessage> generateResponse(String userMessage) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    final lowerMessage = userMessage.toLowerCase();

    if (lowerMessage.contains('workload') || lowerMessage.contains('busy')) {
      return AdminAIMessage(
        text:
            "Based on current data, I notice that:\n\n• Science department teachers have higher workload (avg. 28 hours/week)\n• Arts department is well-balanced (avg. 22 hours/week)\n• 2 teachers are approaching maximum capacity\n\nRecommendation: Consider redistributing some classes or hiring a part-time Science teacher.",
        isUser: false,
        timestamp: DateTime.now(),
      );
    } else if (lowerMessage.contains('schedule') ||
        lowerMessage.contains('timetable')) {
      return AdminAIMessage(
        text:
            "Schedule optimization suggestions:\n\n• Move Physics practicals to morning slots for better focus\n• Avoid back-to-back classes for senior teachers\n• Create buffer periods between different subjects\n• Consider teacher preferences and energy levels\n\nWould you like me to generate a revised schedule?",
        isUser: false,
        timestamp: DateTime.now(),
      );
    } else if (lowerMessage.contains('performance') ||
        lowerMessage.contains('report')) {
      return AdminAIMessage(
        text:
            "Performance Insights:\n\n📊 Top Performers:\n• Dr. Rajesh Kumar (Math) - 94% student satisfaction\n• Ms. Priya Sharma (English) - 92% satisfaction\n\n📈 Improvement Areas:\n• 3 teachers need classroom management training\n• 2 teachers could benefit from tech integration workshops\n\n🎯 Recommendations:\n• Peer mentoring program\n• Monthly skill development sessions",
        isUser: false,
        timestamp: DateTime.now(),
      );
    } else if (lowerMessage.contains('resource') ||
        lowerMessage.contains('allocation')) {
      return AdminAIMessage(
        text:
            "Resource Allocation Analysis:\n\n✅ Well Allocated:\n• Science lab equipment\n• Library resources\n• Sports facilities\n\n⚠️ Needs Attention:\n• Computer lab access (high demand)\n• Art supplies (running low)\n• Projector availability\n\n💡 Suggestions:\n• Create a shared resource calendar\n• Budget for additional tech equipment\n• Implement resource booking system",
        isUser: false,
        timestamp: DateTime.now(),
      );
    } else {
      return AdminAIMessage(
        text:
            "I understand you're asking about teacher management. I can help you analyze workloads, optimize schedules, review performance metrics, or suggest resource allocation strategies. Could you be more specific about what you'd like to focus on?",
        isUser: false,
        timestamp: DateTime.now(),
      );
    }
  }
}
