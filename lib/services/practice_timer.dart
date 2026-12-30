enum TimerStatus {idle, running, paused}

  class PracticeTimer {
    PracticeTimer({DateTime Function() now = DateTime.now}) : _now = now;

    final DateTime Function() _now;
    TimerStatus _status = TimerStatus.idle;
    DateTime? _runningSince;
    Duration _accumulated = Duration.zero;

    TimerStatus get status => _status;

    void start() {
      if (_status != TimerStatus.idle) return; // ignore repeated calls
      _runningSince = _now();
      _status = TimerStatus.running;
    }

    void pause() {
      if (_status != TimerStatus.running) return; // ignore repeated calls
      _accumulated += _now().difference(_runningSince!);
      _runningSince = null;
      _status = TimerStatus.paused;
    }

    void resume() {
      if (_status != TimerStatus.paused) return; // ignore repeated calls
      _runningSince = _now();
      _status = TimerStatus.running;
    }

    Duration stop() {
      Duration elapsed = _accumulated;
      _status = TimerStatus.idle;
      _runningSince = null;
      _accumulated = Duration.zero;
      return elapsed;
    }

    Duration elapsed(){
      return _accumulated + (_runningSince != null ? _now().difference(_runningSince!) : Duration.zero);
    }
  }