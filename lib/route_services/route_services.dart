import 'package:go_router/go_router.dart';
import 'package:wisenquire/view/AdsManager_screen/adsmanager_screen.dart';
import 'package:wisenquire/view/Authentication_screen/companyinfo_screen.dart';
import 'package:wisenquire/view/Authentication_screen/login_screen.dart';
import 'package:wisenquire/view/Authentication_screen/otp_screen.dart';
import 'package:wisenquire/view/Authentication_screen/registration_screen.dart';
import 'package:wisenquire/view/Authentication_screen/splash_screen.dart';
import 'package:wisenquire/view/BottonNavbar_screen/bottomnavbar_screen.dart';
import 'package:wisenquire/view/Chats_screen/chats_screen.dart';
import 'package:wisenquire/view/Contact_screen/contact_screen.dart';
import 'package:wisenquire/view/Drawer_Screen/Automation_screen/automation_screen.dart';
import 'package:wisenquire/view/Drawer_Screen/Automation_screen/widgets/auto_reply.dart';
import 'package:wisenquire/view/Drawer_Screen/Automation_screen/widgets/timezone.dart';
import 'package:wisenquire/view/Drawer_Screen/Automation_screen/widgets/workinghour.dart';
import 'package:wisenquire/view/Drawer_Screen/profile_screen.dart';
import 'package:wisenquire/view/Home_screen/home_screen.dart';
import 'package:wisenquire/view/Drawer_Screen/theme_screen.dart';

final router = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: "/splash",
      name: "splash_screen",
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: "/login",
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: "/register",
      builder: (context, state) => const RegistrationScreen(),
    ),
    GoRoute(
      path: "/otpscreen",
      builder: (context, state) => const OtpScreen(),
    ),
    GoRoute(
      path: "/companyscreen",
      builder: (context, state) => const CompanyinfoScreen(),
    ),
    GoRoute(
      path: "/profile",
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: "/theme",
      builder: (context, state) => const ThemeScreen(),
    ),
    ShellRoute(
      builder: (context, state, child) => BottomnavbarScreen(child: child),
      routes: [
        GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
        GoRoute(
            path: '/chat', builder: (context, state) => const ChatsScreen()),
        GoRoute(
            path: '/contact',
            builder: (context, state) => const ContactScreen()),
        GoRoute(
            path: '/adsmanager',
            builder: (context, state) => const AdsmanagerScreen()),
      ],
    ),
    GoRoute(
      path: "/automations",
      builder: (context, state) => const AutomationScreen(),
    ),
    GoRoute(
      path: "/timezone",
      builder: (context, state) => const Timezone(),
    ),
    GoRoute(
      path: "/workinghour",
      builder: (context, state) => const Workinghour(),
    ),
     GoRoute(
      path: "/autoreply",
      builder: (context, state) => const AutoReply(),
    ),
  ],
);
