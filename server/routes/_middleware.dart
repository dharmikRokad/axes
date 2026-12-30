import 'package:axes_server/data_sources/mongo_data_source.dart';
import 'package:axes_server/repositories/countdown_repository.dart';
import 'package:axes_server/repositories/event_repository.dart';
import 'package:axes_server/repositories/habit_repository.dart';
import 'package:axes_server/repositories/list_repository.dart';
import 'package:axes_server/repositories/user_repository.dart';
import 'package:axes_server/services/countdown_service.dart';
import 'package:axes_server/services/habit_service.dart';
import 'package:axes_server/services/password_service.dart';
import 'package:axes_server/services/recurrence_service.dart';
import 'package:axes_server/services/token_service.dart';
import 'package:dart_frog/dart_frog.dart';
import 'package:dotenv/dotenv.dart';
import 'package:shelf_cors_headers/shelf_cors_headers.dart';

final _recurrenceService = RecurrenceService();
final _habitService = HabitService();
final _countdownService = CountdownService();
final _passwordService = PasswordService();
final _tokenService = TokenService();

final _userRepository = UserRepository();
final _listRepository = ListRepository();
final _eventRepository = EventRepository(recurrenceService: _recurrenceService);
final _habitRepository = HabitRepository();
final _countdownRepository = CountdownRepository();

DotEnv? _env;

/// Root middleware configuring logging, CORS, DB, and DI providers.
Handler middleware(Handler handler) {
  return handler
      .use(requestLogger())
      .use(
        fromShelfMiddleware(
          corsHeaders(
            headers: {
              'Access-Control-Allow-Origin': '*',
              'Access-Control-Allow-Methods':
                  'GET, POST, PUT, PATCH, DELETE, OPTIONS',
              'Access-Control-Allow-Headers':
                  'Origin, Content-Type, Authorization, Accept',
              'Access-Control-Allow-Credentials': 'true',
            },
          ),
        ),
      )
      .use((innerHandler) {
        return (context) async {
          if (_env == null) {
            final env = DotEnv(
              includePlatformEnvironment: true,
              quiet: true,
            )..load();
            _tokenService.updateEnv(env);
            _env = env;
          }
          if (!MongoDataSource.isConnected) {
            await MongoDataSource.init(env: _env);
          }
          return innerHandler(context);
        };
      })
      .use(provider<UserRepository>((_) => _userRepository))
      .use(provider<ListRepository>((_) => _listRepository))
      .use(provider<EventRepository>((_) => _eventRepository))
      .use(provider<HabitRepository>((_) => _habitRepository))
      .use(provider<CountdownRepository>((_) => _countdownRepository))
      .use(provider<PasswordService>((_) => _passwordService))
      .use(provider<TokenService>((_) => _tokenService))
      .use(provider<RecurrenceService>((_) => _recurrenceService))
      .use(provider<HabitService>((_) => _habitService))
      .use(provider<CountdownService>((_) => _countdownService));
}
