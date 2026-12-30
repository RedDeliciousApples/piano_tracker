enum TimerStatus {idle, running, paused}

class PracticeTimer {
    PracticeTimer({DateTime Function() now = DateTime.now});

    TimerStatus get status;
    Duration get elapsed;

    void start();
    void pause();
    void resume();
    Duration stop(); // returns the total and resets to idle
}