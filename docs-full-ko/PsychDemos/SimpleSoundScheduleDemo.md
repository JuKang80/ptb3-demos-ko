# SimpleSoundScheduleDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/SimpleSoundScheduleDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [SimpleSoundScheduleDemo — 소리 스케줄 간단 데모](../../docs/PsychDemos/SimpleSoundScheduleDemo.md)

---

##### > Psychtoolbox > PsychDemos

`SimpleSoundScheduleDemo` — 소리 스케줄(sound schedule)의 간단한 활용 예를 보여 줍니다.

이 데모는 `PsychPortAudio`의 소리 스케줄(sound schedule) 기능을 매우 기본적인 형태로 사용하는 방법을 보여 줍니다. 어떤 트리거 이벤트(trigger event) 기준으로 특정 시점(예: 트리거 이벤트 후 5초, 10초, 15초 뒤)에 재생되도록 1초짜리 비프음 시퀀스를 정의합니다. 여기서는 키 입력을 트리거 이벤트로 사용하지만, 시각 자극 제시 시점(visual stimulus onset)이나 다른 외부 트리거 신호 수신 등 다른 이벤트로도 대체할 수 있습니다.

이 데모는 3회의 시행(trial)을 수행하며, 각 시행마다 키 입력을 기다린 뒤 3개의 비프음 스케줄을 실행합니다. 3회의 시행이 끝나면 종료합니다.

소리 스케줄의 더 복잡한 활용 방법은 `BasicSoundScheduleDemo`를 참고하십시오. 오디오 믹싱(audio mixing)과 결합된 복잡한 예제는 `BasicAMAndMixScheduleDemo`를 참고하십시오.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/SimpleSoundScheduleDemo.m`
