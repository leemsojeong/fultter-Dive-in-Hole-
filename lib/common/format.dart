/// 12.3초 처럼 소수 한 자리 초로 바꾼다. (스테이지 시계와 순위표가 함께 쓴다)
String formatSeconds(Duration time) =>
    '${(time.inMilliseconds / 1000).toStringAsFixed(1)}초';
