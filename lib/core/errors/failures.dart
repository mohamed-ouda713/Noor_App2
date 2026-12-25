abstract class Failure {
  const Failure(this.message);

  final String message;
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = 'تعذر الاتصال بالخادم']);
}

class CacheFailure extends Failure {
  const CacheFailure([super.message = 'تعذر تحميل البيانات المحفوظة']);
}

class LocationFailure extends Failure {
  const LocationFailure([super.message = 'تعذر تحديد الموقع']);
}

class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'حدث خطأ غير متوقع']);
}
