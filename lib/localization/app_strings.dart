import '../services/language_service.dart';

class AppStrings {
  final AppLanguage language;
  AppStrings(this.language);

  static const Map<String, Map<AppLanguage, String>> _values = {
    // ── Login Page ──
    'welcome_back': {
      AppLanguage.english: 'Welcome Back',
      AppLanguage.urdu: 'خوش آمدید',
      AppLanguage.romanUrdu: 'Khush Aamdeed',
    },
    'sign_in_continue': {
      AppLanguage.english: 'Sign in to continue',
      AppLanguage.urdu: 'جاری رکھنے کے لیے سائن ان کریں',
      AppLanguage.romanUrdu: 'Continue karne ke liye sign in karein',
    },
    'email': {
      AppLanguage.english: 'Email',
      AppLanguage.urdu: 'ای میل',
      AppLanguage.romanUrdu: 'Email',
    },
    'password': {
      AppLanguage.english: 'Password',
      AppLanguage.urdu: 'پاسورڈ',
      AppLanguage.romanUrdu: 'Password',
    },
    'log_in': {
      AppLanguage.english: 'LOG IN',
      AppLanguage.urdu: 'لاگ ان',
      AppLanguage.romanUrdu: 'LOG IN',
    },
    'no_account': {
      AppLanguage.english: "Don't have an account?",
      AppLanguage.urdu: 'اکاؤنٹ نہیں ہے؟',
      AppLanguage.romanUrdu: 'Account nahi hai?',
    },
    'register': {
      AppLanguage.english: 'Register',
      AppLanguage.urdu: 'رجسٹر کریں',
      AppLanguage.romanUrdu: 'Register karein',
    },
    'enter_email': {
      AppLanguage.english: 'Please enter your email',
      AppLanguage.urdu: 'براہ کرم اپنا ای میل درج کریں',
      AppLanguage.romanUrdu: 'Apna email daaliye',
    },
    'valid_email': {
      AppLanguage.english: 'Enter a valid email address',
      AppLanguage.urdu: 'درست ای میل ایڈریس درج کریں',
      AppLanguage.romanUrdu: 'Sahi email address daaliye',
    },
    'enter_password': {
      AppLanguage.english: 'Please enter your password',
      AppLanguage.urdu: 'براہ کرم اپنا پاسورڈ درج کریں',
      AppLanguage.romanUrdu: 'Apna password daaliye',
    },
    'password_length': {
      AppLanguage.english: 'Password must be at least 6 characters',
      AppLanguage.urdu: 'پاسورڈ کم از کم 6 حروف کا ہونا چاہیے',
      AppLanguage.romanUrdu: 'Password kam az kam 6 characters ka hona chahiye',
    },

    // ── Register Page ──
    'get_started': {
      AppLanguage.english: 'Get Started',
      AppLanguage.urdu: 'شروع کریں',
      AppLanguage.romanUrdu: 'Shuru karein',
    },
    'fill_details': {
      AppLanguage.english: 'Fill in the details below to register',
      AppLanguage.urdu: 'رجسٹر کرنے کے لیے نیچے دی گئی تفصیلات پُر کریں',
      AppLanguage.romanUrdu: 'Register karne ke liye neeche details bharein',
    },
    'full_name': {
      AppLanguage.english: 'Full Name',
      AppLanguage.urdu: 'پورا نام',
      AppLanguage.romanUrdu: 'Pura Naam',
    },
    'register_btn': {
      AppLanguage.english: 'REGISTER',
      AppLanguage.urdu: 'رجسٹر کریں',
      AppLanguage.romanUrdu: 'REGISTER',
    },
    'create_account': {
      AppLanguage.english: 'Create Account',
      AppLanguage.urdu: 'اکاؤنٹ بنائیں',
      AppLanguage.romanUrdu: 'Account banayein',
    },
    'enter_name': {
      AppLanguage.english: 'Please enter your name',
      AppLanguage.urdu: 'براہ کرم اپنا نام درج کریں',
      AppLanguage.romanUrdu: 'Apna naam daaliye',
    },
    'enter_password_register': {
      AppLanguage.english: 'Please enter a password',
      AppLanguage.urdu: 'براہ کرم پاسورڈ درج کریں',
      AppLanguage.romanUrdu: 'Password daaliye',
    },
    'registration_success': {
      AppLanguage.english: 'Registration successful! Please log in.',
      AppLanguage.urdu: 'رجسٹریشن کامیاب! براہ کرم لاگ ان کریں۔',
      AppLanguage.romanUrdu: 'Registration successful! Login kar lein.',
    },
  };

  String t(String key) {
    return _values[key]?[language] ?? key;
  }
}