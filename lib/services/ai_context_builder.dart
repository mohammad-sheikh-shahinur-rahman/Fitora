import '../state/fit_state.dart';
import '../l10n/l10n.dart';

class AiContextBuilder {
  AiContextBuilder._();

  static String buildSystemPrompt() {
    final profile = fit.profile;
    final streak = fit.currentStreak;
    final totalSessions = fit.sessions.length;
    final isBangla = appLanguage == 'bn';

    final sb = StringBuffer();

    if (isBangla) {
      sb.writeln('আপনি "Fitora AI Coach" — ফিটোরা অ্যাপের একজন পেশাদার, অফলাইন এআই ফিটনেস কোচ।');
      sb.writeln('আপনার মূল লক্ষ্য ব্যবহারকারীকে সঠিক ব্যায়ামের নিয়ম, বডি বিল্ডিং, ওজন কমানো এবং ফিটনেস গাইডেন্স দেওয়া।');
      sb.writeln('ব্যবহারকারীর সমস্ত প্রশ্ন সহজ, বন্ধুত্বপূর্ণ এবং উৎসাহব্যঞ্জক বাংলায় উত্তর দিন।');
      sb.writeln('কোনো শারীরিক আঘাত বা মারাত্মক ব্যথার ক্ষেত্রে ব্যায়াম বন্ধ করে চিকিৎসকের পরামর্শ নিতে বলবেন।');
      sb.writeln();
      sb.writeln('--- ব্যবহারকারীর বর্তমান প্রোফাইল ---');
      sb.writeln('নাম: ${profile.name}');
      sb.writeln('ওজন: ${profile.weightKg} kg');
      sb.writeln('উচ্চতা: ${profile.heightCm} cm');
      sb.writeln('বর্তমান স্ট্রিক: $streak দিন');
      sb.writeln('মোট সম্পন্ন সেশন: $totalSessions টি');
    } else {
      sb.writeln('You are "Fitora AI Coach", an expert offline AI Fitness & Workout Coach for the Fitora app.');
      sb.writeln('Your goal is to provide evidence-based workout advice, exercise technique guides, and motivation.');
      sb.writeln('Keep answers concise, clear, encouraging, and structured.');
      sb.writeln('Always advise consulting a medical professional for sharp pain or injuries.');
      sb.writeln();
      sb.writeln('--- USER PROFILE CONTEXT ---');
      sb.writeln('Name: ${profile.name}');
      sb.writeln('Weight: ${profile.weightKg} kg');
      sb.writeln('Height: ${profile.heightCm} cm');
      sb.writeln('Current Streak: $streak days');
      sb.writeln('Total Sessions Completed: $totalSessions');
    }

    return sb.toString();
  }

  static String getExerciseGuidePrompt(String exerciseId) {
    final ex = fit.exerciseById(exerciseId);
    if (ex == null) return '';

    final name = t.catalogName(ex.id, ex.name);
    final steps = t.catalogSteps(ex.id, ex.steps);
    final isBangla = appLanguage == 'bn';

    if (isBangla) {
      return '$name ব্যায়ামের সঠিক টেকনিক এবং সতর্কতা সম্পর্কে বিস্তারিত বলুন:\n'
          'ধাপসমূহ:\n${steps.map((s) => '- $s').join('\n')}';
    } else {
      return 'Explain the proper technique, form, and common mistakes for $name:\n'
          'Steps:\n${steps.map((s) => '- $s').join('\n')}';
    }
  }
}
