%Knowledge Base-2
motivated(rita).
studiesDaily(gita).

studiesDaily(rita) :- motivated(rita).
scoreGood(gita) :- studiesDaily(gita).
scoreGood(rita) :- studiesDaily(rita).
