// lib/core/router/app_router.dart

import 'package:app/core/screens/error_screen.dart';
import 'package:app/core/widgets/app_shell.dart';
import 'package:app/features/auth/presentation/providers/onboarding_provider.dart';
import 'package:app/features/auth/presentation/screens/create_group_screen.dart';
import 'package:app/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:app/features/auth/presentation/screens/gender_selection_screen.dart';
import 'package:app/features/auth/presentation/screens/group_options_screen.dart';
import 'package:app/features/auth/presentation/screens/join_group_screen.dart';
import 'package:app/features/auth/presentation/screens/profile_info_screen.dart';
import 'package:app/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:app/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:app/features/auth/presentation/screens/splash_screen.dart';
import 'package:app/features/auth/presentation/screens/verify_email_screen.dart';
import 'package:app/features/auth/presentation/screens/welcome_screen.dart';
import 'package:app/features/calendar/presentation/screens/calendar_screen.dart';
import 'package:app/features/calendar/presentation/screens/medication_list_screen.dart';
import 'package:app/features/calendar/presentation/screens/events_list_screen.dart';
import 'package:app/features/calendar/presentation/screens/routines_list_screen.dart';
import 'package:app/features/calendar/presentation/screens/add_medication_screen.dart';
import 'package:app/features/calendar/presentation/screens/add_event_screen.dart';
import 'package:app/features/calendar/presentation/screens/add_routine_screen.dart';
import 'package:app/features/calendar/presentation/screens/medication_detail_screen.dart';
import 'package:app/features/calendar/presentation/screens/event_detail_screen.dart';
import 'package:app/features/calendar/presentation/screens/routine_detail_screen.dart';
import 'package:app/features/calendar/data/models/medication_model.dart';
import 'package:app/features/calendar/data/models/event_model.dart';
import 'package:app/features/calendar/data/models/routine_model.dart';
import 'package:app/features/chat/presentation/screens/chat_list_screen.dart';
import 'package:app/features/chat/presentation/screens/conversation_screen.dart';
import 'package:app/features/auth/domain/entities/user_profile.dart';
import 'package:app/features/auth/presentation/screens/members_list_screen.dart';
import 'package:app/features/auth/presentation/screens/member_details_screen.dart';
import 'package:app/features/profile/presentation/screens/user_profile_screen.dart';
import 'package:app/features/profile/presentation/screens/patient_profile_screen.dart';
import 'package:app/features/group/presentation/screens/group_management_screen.dart';
import 'package:app/features/settings/presentation/screens/settings_screen.dart';
import 'package:app/features/help/presentation/screens/help_support_screen.dart';
import 'package:app/features/home/presentation/screens/daily_mood_sleep_screen.dart';
import 'package:app/features/home/data/models/daily_mood_model.dart';
import 'package:app/features/health/presentation/screens/health_dashboard_screen.dart';
import 'package:app/features/health/presentation/screens/gds5_questionnaire_screen.dart';
import 'package:app/features/health/presentation/screens/adl_questionnaire_screen.dart';
import 'package:app/features/health/presentation/screens/mini_cog_questionnaire_screen.dart';
import 'package:app/features/health/presentation/screens/npiq_questionnaire_screen.dart';
import 'package:app/features/health/domain/entities/adl_assessment.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../features/home/presentation/screens/home_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateStreamProvider);
  final profileState = ref.watch(currentUserProfileProvider);

  return GoRouter(
    debugLogDiagnostics: true,
    initialLocation: AppRoute.splash.path,
    redirect: (BuildContext context, GoRouterState state) {
      final isAuthenticated = authState.valueOrNull != null;
      final user = authState.valueOrNull;
      final profile = profileState.valueOrNull;

      final hasVerifiedEmail = user?.emailVerified ?? false;
      final hasProfile = profile?.isProfileComplete ?? false;
      final hasGroup = profile?.hasGroup ?? false;

      final currentPath = state.matchedLocation;

      print('[Router] Auth loading: ${authState.isLoading}, Profile loading: ${profileState.isLoading}');
      print('[Router] User: ${user?.email}, Profile: ${profile?.name}, HasGroup: $hasGroup');

      // Estados de carregamento
      if (authState.isLoading || profileState.isLoading) {
        if (currentPath != AppRoute.splash.path) {
          return AppRoute.splash.path;
        }
        return null;
      }

      // Estados de erro
      if (authState.hasError) {
        return AppRoute.error.path;
      }

      // Fluxo de autenticação - Usuário não autenticado
      if (!isAuthenticated) {
        // Permitir navegação apenas em rotas de autenticação
        if (_isAuthRoute(currentPath)) return null;
        return AppRoute.welcome.path;
      }

      // Usuário autenticado - Verificar email (pular em dev)
      if (!hasVerifiedEmail && !user!.isDevMode) {
        if (currentPath == AppRoute.verifyEmail.path) return null;
        return AppRoute.verifyEmail.path;
      }

      // Email verificado - Verificar perfil
      if (!hasProfile) {
        // Se está na seleção de gênero, permitir
        if (currentPath == AppRoute.genderSelection.path) return null;

        // Se está no profileInfo e tem gênero selecionado, permitir
        if (currentPath == AppRoute.profileInfo.path) {
          final onboardingState = ref.read(onboardingProvider);
          if (onboardingState.gender != null) return null;
        }

        // Redirecionar para início do onboarding
        return AppRoute.genderSelection.path;
      }

      // Perfil completo - Verificar grupo
      if (!hasGroup) {
        // Permitir navegação nas telas de grupo
        if (_isGroupRoute(currentPath)) return null;

        // Se está tentando ir para home sem grupo, redirecionar
        if (currentPath == AppRoute.home.path || _isProtectedRoute(currentPath)) {
          return AppRoute.groupOptions.path;
        }

        return AppRoute.groupOptions.path;
      }

      // Usuário completo (autenticado, verificado, com perfil e grupo)

      // Não permitir voltar para rotas de setup
      if (_isAuthRoute(currentPath) ||
          _isOnboardingRoute(currentPath) ||
          _isGroupRoute(currentPath) ||
          currentPath == AppRoute.splash.path) {
        print('[Router] User is complete! Redirecting from setup to home...');
        return AppRoute.home.path;
      }

      // Permitir navegação em rotas protegidas
      if (_isProtectedRoute(currentPath)) {
        print('[Router] User is complete! Allowing protected route: $currentPath');
        return null;
      }

      // Default: ir para home
      if (currentPath == '/' || currentPath == AppRoute.splash.path) {
        print('[Router] User is complete! Redirecting to home from root...');
        return AppRoute.home.path;
      }

      print('[Router] User is complete! Allowing navigation to: $currentPath');
      return null;
    },
    routes: _routes,
    errorBuilder: (context, state) => ErrorScreen(error: state.error),
  );
});

bool _isAuthRoute(String path) {
  return [
    AppRoute.welcome.path,
    AppRoute.signIn.path,
    AppRoute.signUp.path,
    AppRoute.forgotPassword.path,
    AppRoute.verifyEmail.path,
  ].contains(path);
}

bool _isOnboardingRoute(String path) {
  return [
    AppRoute.genderSelection.path,
    AppRoute.profileInfo.path,
  ].contains(path);
}

bool _isGroupRoute(String path) {
  return [
    AppRoute.groupOptions.path,
    AppRoute.createGroup.path,
    AppRoute.joinGroup.path,
  ].contains(path);
}

bool _isProtectedRoute(String path) {
  // Rotas que requerem autenticação completa
  return path == AppRoute.home.path ||
         path.startsWith('/home') ||
         path == AppRoute.calendar.path ||
         path.startsWith('/calendar') ||
         path == AppRoute.medications.path ||
         path.startsWith('/medications') ||
         path == AppRoute.events.path ||
         path.startsWith('/events') ||
         path == AppRoute.routines.path ||
         path.startsWith('/routines') ||
         path == AppRoute.chat.path ||
         path.startsWith('/chat') ||
         path == AppRoute.myProfile.path ||
         path == AppRoute.patientProfile.path ||
         path == AppRoute.group.path ||
         path == AppRoute.settings.path ||
         path == AppRoute.help.path ||
         path == AppRoute.members.path ||
         path.startsWith('/members');
}

List<RouteBase> get _routes => [
      // Rotas não autenticadas
      GoRoute(
        path: AppRoute.splash.path,
        name: AppRoute.splash.name,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoute.error.path,
        name: AppRoute.error.name,
        builder: (context, state) => ErrorScreen(
          error: state.extra as Object?,
        ),
      ),
      GoRoute(
        path: AppRoute.welcome.path,
        name: AppRoute.welcome.name,
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: AppRoute.signIn.path,
        name: AppRoute.signIn.name,
        builder: (context, state) => const SignInScreen(),
      ),
      GoRoute(
        path: AppRoute.signUp.path,
        name: AppRoute.signUp.name,
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: AppRoute.forgotPassword.path,
        name: AppRoute.forgotPassword.name,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),

      // Verificação de email
      GoRoute(
        path: AppRoute.verifyEmail.path,
        name: AppRoute.verifyEmail.name,
        builder: (context, state) => const VerifyEmailScreen(),
      ),

      // Onboarding - Perfil
      GoRoute(
        path: AppRoute.genderSelection.path,
        name: AppRoute.genderSelection.name,
        builder: (context, state) => const GenderSelectionScreen(),
      ),
      GoRoute(
        path: AppRoute.profileInfo.path,
        name: AppRoute.profileInfo.name,
        builder: (context, state) => const ProfileInfoScreen(),
      ),

      // Grupo
      GoRoute(
        path: AppRoute.groupOptions.path,
        name: AppRoute.groupOptions.name,
        builder: (context, state) => const GroupOptionsScreen(),
      ),
      GoRoute(
        path: AppRoute.createGroup.path,
        name: AppRoute.createGroup.name,
        builder: (context, state) => const CreateGroupScreen(),
      ),
      GoRoute(
        path: AppRoute.joinGroup.path,
        name: AppRoute.joinGroup.name,
        builder: (context, state) => const JoinGroupScreen(),
      ),

      // Rotas protegidas com Shell
      ShellRoute(
        builder: (context, state, child) => AppShell(child: child),
        routes: [
          GoRoute(
            path: AppRoute.home.path,
            name: AppRoute.home.name,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: HomeScreen(),
            ),
          ),
          GoRoute(
            path: AppRoute.calendar.path,
            name: AppRoute.calendar.name,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: CalendarScreen(),
            ),
            /*routes: [
              GoRoute(
                path: 'medication-form',
                name: AppRoute.medicationForm.name,
                builder: (context, state) => const MedicationFormScreen(),
              ),
            ],*/
          ),
          GoRoute(
            path: AppRoute.medications.path,
            name: AppRoute.medications.name,
            builder: (context, state) => const MedicationListScreen(),
          ),
          GoRoute(
            path: AppRoute.addMedication.path,
            name: AppRoute.addMedication.name,
            builder: (context, state) => const AddMedicationScreen(),
          ),
          GoRoute(
            path: AppRoute.medicationDetail.path,
            name: AppRoute.medicationDetail.name,
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return MedicationDetailScreen(medicationId: id);
            },
          ),
          GoRoute(
            path: AppRoute.editMedication.path,
            name: AppRoute.editMedication.name,
            builder: (context, state) {
              final medicationId = state.pathParameters['id']!;
              // Pass medicationId via extra to avoid path issues
              final medication = state.extra as Medication?;
              return AddMedicationScreen(
                initialMedication: medication,
                medicationId: medicationId,
              );
            },
          ),
          GoRoute(
            path: AppRoute.events.path,
            name: AppRoute.events.name,
            builder: (context, state) => const EventsListScreen(),
          ),
          GoRoute(
            path: AppRoute.routines.path,
            name: AppRoute.routines.name,
            builder: (context, state) => const RoutinesListScreen(),
          ),
          GoRoute(
            path: AppRoute.addEvent.path,
            name: AppRoute.addEvent.name,
            builder: (context, state) => const AddEventScreen(),
          ),
          GoRoute(
            path: AppRoute.addRoutine.path,
            name: AppRoute.addRoutine.name,
            builder: (context, state) => const AddRoutineScreen(),
          ),
          GoRoute(
            path: AppRoute.eventDetail.path,
            name: AppRoute.eventDetail.name,
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return EventDetailScreen(eventId: id);
            },
          ),
          GoRoute(
            path: AppRoute.editEvent.path,
            name: AppRoute.editEvent.name,
            builder: (context, state) {
              final eventId = state.pathParameters['id']!;
              final event = state.extra as Event?;
              return AddEventScreen(
                initialEvent: event,
                eventId: eventId,
              );
            },
          ),
          GoRoute(
            path: AppRoute.routineDetail.path,
            name: AppRoute.routineDetail.name,
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return RoutineDetailScreen(routineId: id);
            },
          ),
          GoRoute(
            path: AppRoute.editRoutine.path,
            name: AppRoute.editRoutine.name,
            builder: (context, state) {
              final routineId = state.pathParameters['id']!;
              final routine = state.extra as Routine?;
              return AddRoutineScreen(
                initialRoutine: routine,
                routineId: routineId,
              );
            },
          ),
          // Chat routes
          GoRoute(
            path: AppRoute.chat.path,
            name: AppRoute.chat.name,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: ChatListScreen(),
            ),
          ),
          GoRoute(
            path: AppRoute.conversation.path,
            name: AppRoute.conversation.name,
            builder: (context, state) {
              final chatId = state.pathParameters['chatId']!;
              final partner = state.extra as UserProfile;
              return ConversationScreen(
                chatId: chatId,
                chatPartner: partner,
              );
            },
          ),
          // Members routes
          GoRoute(
            path: AppRoute.members.path,
            name: AppRoute.members.name,
            builder: (context, state) => const MembersListScreen(),
          ),
          GoRoute(
            path: AppRoute.memberDetails.path,
            name: AppRoute.memberDetails.name,
            builder: (context, state) {
              final userId = state.pathParameters['userId']!;
              return MemberDetailsScreen(userId: userId);
            },
          ),
          // Profile & Group routes
          GoRoute(
            path: AppRoute.myProfile.path,
            name: AppRoute.myProfile.name,
            builder: (context, state) => const UserProfileScreen(),
          ),
          GoRoute(
            path: AppRoute.patientProfile.path,
            name: AppRoute.patientProfile.name,
            builder: (context, state) => const PatientProfileScreen(),
          ),
          GoRoute(
            path: AppRoute.group.path,
            name: AppRoute.group.name,
            builder: (context, state) => const GroupManagementScreen(),
          ),
          GoRoute(
            path: AppRoute.settings.path,
            name: AppRoute.settings.name,
            builder: (context, state) => const SettingsScreen(),
          ),
          GoRoute(
            path: AppRoute.help.path,
            name: AppRoute.help.name,
            builder: (context, state) => const HelpSupportScreen(),
          ),
          // Mood & Sleep entry
          GoRoute(
            path: AppRoute.moodSleep.path,
            name: AppRoute.moodSleep.name,
            builder: (context, state) {
              final initialMood = state.extra as PatientMood?;
              return DailyMoodSleepScreen(initialMood: initialMood);
            },
          ),
          // Health Dashboard & Assessments
          GoRoute(
            path: AppRoute.healthDashboard.path,
            name: AppRoute.healthDashboard.name,
            builder: (context, state) => const HealthDashboardScreen(),
          ),
          GoRoute(
            path: AppRoute.gds5Questionnaire.path,
            name: AppRoute.gds5Questionnaire.name,
            builder: (context, state) => const Gds5QuestionnaireScreen(),
          ),
          GoRoute(
            path: AppRoute.adlQuestionnaire.path,
            name: AppRoute.adlQuestionnaire.name,
            builder: (context, state) {
              final assessmentType = state.extra as AdlType? ?? AdlType.adl;
              return AdlQuestionnaireScreen(assessmentType: assessmentType);
            },
          ),
          GoRoute(
            path: AppRoute.miniCogQuestionnaire.path,
            name: AppRoute.miniCogQuestionnaire.name,
            builder: (context, state) => const MiniCogQuestionnaireScreen(),
          ),
          GoRoute(
            path: AppRoute.npiqQuestionnaire.path,
            name: AppRoute.npiqQuestionnaire.name,
            builder: (context, state) => const NpiqQuestionnaireScreen(),
          ),
          /*GoRoute(
            path: AppRoute.profile.path,
            name: AppRoute.profile.name,
            pageBuilder: (context, state) => NoTransitionPage(
              child: const ProfileScreen(),
            ),
            routes: [
              GoRoute(
                path: 'change-password',
                name: AppRoute.changePassword.name,
                builder: (context, state) => const ChangePasswordScreen(),
              ),
            ],
          ),*/
        ],
      ),
    ];

enum AppRoute {
  // Initial
  splash('/splash', 'splash'),
  error('/error', 'error'),
  
  // Auth
  welcome('/welcome', 'welcome'),
  signIn('/sign-in', 'signIn'),
  signUp('/sign-up', 'signUp'),
  forgotPassword('/forgot-password', 'forgotPassword'),
  verifyEmail('/verify-email', 'verifyEmail'),
  
  // Onboarding
  genderSelection('/gender-selection', 'genderSelection'),
  profileInfo('/profile-info', 'profileInfo'),
  
  // Group
  groupOptions('/group-options', 'groupOptions'),
  createGroup('/create-group', 'createGroup'),
  joinGroup('/join-group', 'joinGroup'),
  
  // Protected
  home('/home', 'home'),
  calendar('/calendar', 'calendar'),
  medications('/medications', 'medications'),
  addMedication('/medications/add', 'addMedication'),
  medicationDetail('/medications/:id', 'medicationDetail'),
  editMedication('/medications/edit/:id', 'editMedication'),
  events('/events', 'events'),
  addEvent('/events/add', 'addEvent'),
  eventDetail('/events/:id', 'eventDetail'),
  editEvent('/events/edit/:id', 'editEvent'),
  routines('/routines', 'routines'),
  addRoutine('/routines/add', 'addRoutine'),
  routineDetail('/routines/:id', 'routineDetail'),
  editRoutine('/routines/edit/:id', 'editRoutine'),
  medicationForm('/calendar/medication-form', 'medicationForm'),
  chat('/chat', 'chat'),
  conversation('/chat/:chatId', 'conversation'),
  profile('/profile', 'profile'),
  changePassword('/profile/change-password', 'changePassword'),

  // Members
  members('/members', 'members'),
  memberDetails('/members/:userId', 'memberDetails'),

  // Profile & Settings
  myProfile('/my-profile', 'myProfile'),
  patientProfile('/patient-profile', 'patientProfile'),
  group('/group', 'group'),
  settings('/settings', 'settings'),
  help('/help', 'help'),

  // Health Monitoring
  moodSleep('/mood-sleep', 'moodSleep'),
  healthDashboard('/health', 'healthDashboard'),
  gds5Questionnaire('/health/gds5', 'gds5Questionnaire'),
  adlQuestionnaire('/health/adl', 'adlQuestionnaire'),
  miniCogQuestionnaire('/health/mini-cog', 'miniCogQuestionnaire'),
  npiqQuestionnaire('/health/npiq', 'npiqQuestionnaire');

  final String path;
  final String name;

  const AppRoute(this.path, this.name);
}