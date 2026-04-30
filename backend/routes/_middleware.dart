import 'package:backend/core/db/mongo_connection.dart';
import 'package:dart_frog/dart_frog.dart';

/// Root middleware — applies to ALL routes.
/// Provides MongoDB connection and CORS headers.
Handler middleware(Handler handler) {
  return handler
      .use(requestLogger())
      .use(_corsHandler())
      .use(provider<MongoConnection>((_) => MongoConnection.instance));
}

/// Adds CORS headers to allow cross-origin requests from the Flutter app.
Middleware _corsHandler() {
  return (handler) {
    return (context) async {
      // Handle preflight OPTIONS requests
      if (context.request.method == HttpMethod.options) {
        return Response(
          headers: _corsHeaders,
        );
      }

      final response = await handler(context);

      // Add CORS headers to every response
      return response.copyWith(
        headers: {...response.headers, ..._corsHeaders},
      );
    };
  };
}

const _corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Methods': 'GET, POST, PUT, DELETE, OPTIONS',
  'Access-Control-Allow-Headers': 'Content-Type, Authorization',
};
