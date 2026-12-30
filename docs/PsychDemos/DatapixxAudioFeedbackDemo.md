# DatapixxAudioFeedbackDemo — DATAPixx 마이크 오디오 피드백 예제

VPixx DATAPixx의 마이크 오디오 입력과 오디오 출력을 함께 사용하는 피드백 데모로, `Datapixx('SetMicrophoneSchedule')` 문서에서 `DatapixxMicrophone*Demo` 파일들과 함께 참고 예제로 안내됩니다.

## 자주 쓰는 예시

```matlab
% DATAPixx 마이크 수집 스케줄 및 관련 예제 안내 확인
Datapixx SetMicrophoneSchedule?;
help DatapixxToolbox;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(단독 문서 없음)* | 공식 단독 페이지는 제공되지 않으며, 마이크 입력·출력 스케줄 연동 예제로 참조됨 | — |

## 주의할 점

- DATAPixx의 오디오 입력과 오디오 출력은 하드웨어 타이밍 자원을 공유하므로 동시에 실행할 때는 반드시 동일한 샘플링 속도로 설정해야 합니다.
- 공식 단독 문서 페이지는 제공되지 않으며(404), 구체적인 마이크 스케줄 설정은 `Datapixx-SetMicrophoneSchedule` 및 `DatapixxToolbox` 문서를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetMicrophoneSchedule](https://psychtoolbox.org/docs/Datapixx-SetMicrophoneSchedule) (DatapixxAudioFeedbackDemo 단독 404·예제 언급 기준) · 확인: 2026-12-26 · 관련: [Datapixx-SetMicrophoneSchedule](../PsychHardware/Datapixx-SetMicrophoneSchedule.md), [DatapixxToolbox](../PsychHardware/DatapixxToolbox.md), [DatapixxDemos](DatapixxDemos.md)</sub>
