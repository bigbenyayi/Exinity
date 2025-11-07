import 'package:sqflite/sqflite.dart';

extension DatabaseExceptionExtension on DatabaseException {
  String get userFriendlyErrorMessage {
    if (isNoSuchTableError()) {
      return 'The requested table was not found. Please contact support.';
    } else if (isDuplicateColumnError()) {
      return 'A column with this name already exists. Please check the schema.';
    } else if (isSyntaxError()) {
      return 'A syntax error occurred in the SQL query. Please contact support.';
    } else if (isOpenFailedError()) {
      return 'The database could not be opened. Please try again later.';
    } else if (isDatabaseClosedError()) {
      return 'The database is closed. Please ensure it is open before retrying.';
    } else if (isReadOnlyError()) {
      return 'The database is in read-only mode. Changes are not allowed.';
    } else if (isUniqueConstraintError()) {
      return 'A unique constraint violation occurred. Please check for duplicate values.';
    } else if (isNotNullConstraintError()) {
      return 'A required field is missing. Please ensure all mandatory fields are filled.';
    }
    return 'An unknown database error occurred. Please contact support if this persists.';
  }
}