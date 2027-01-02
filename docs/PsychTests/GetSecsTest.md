# GetSecsTest — Windows 시스템 타이밍 하드웨어 신뢰성 테스트

> 📘 원문 번역본: [GetSecsTest — 원문 충실 번역](../../docs-full-ko/PsychTests/GetSecsTest.md)

Microsoft Windows 환경에서 시스템 시계와 타이밍 하드웨어가 `GetSecs`, `WaitSecs`, `Screen('Flip')`, `PsychPortAudio` 자극 타이밍에 적합하게 동작하는지 검증하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
GetSecsTest;               % 기본 100,000개 샘플로 타이밍 하드웨어 신뢰성 점검
sampleCount = 200000;
GetSecsTest(sampleCount);  % 샘플 수를 늘려 더 정밀하게 테스트 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `n` | 각 테스트 블록에 사용할 시간 샘플 수 (클수록 정확하지만 실행 시간이 길어짐) | `100000` |

## 주의할 점

- Microsoft Windows 전용 테스트입니다(최신 Linux 배포판과 macOS에는 알려진 해당 시계 문제가 없음). 고정밀 타이머와 저정밀 기준 타이머의 단조 증가 여부, 경과 시간 비율(1.0 근접), `pause()` 대기 및 멀티코어 CPU 코어 전환 시 시계 역행·불일치 여부를 점검합니다.
- PTB의 하드웨어 오류 우회 패치를 켠 일반 모드와 끈 모드를 차례로 실행하며, 여러 그래프가 열리더라도 MATLAB 명령 창 출력 결과를 우선 확인합니다. 실행 중 명령 창에 타이머 관련 `CRITICAL-WARNING` 메시지가 나타나면 반드시 원인을 점검해야 합니다.
- 전원 관리·백그라운드 프로그램·네트워크 트래픽 등에 따라 거짓 음성(false negative)이 발생할 수 있으므로, 문제 해결 팁은 [Psychtoolbox Wiki FAQ](https://psychtoolbox.org/wikka.php?wakka=FaqGetSecsTestFails)를 참고합니다. 파일 위치는 `Psychtoolbox/PsychTests/GetSecsTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/GetSecsTest](https://psychtoolbox.org/docs/GetSecsTest) · 확인: 2026-12-25 · 관련: [GetSecs](../PsychBasic/GetSecs.md), [WaitSecs](../PsychBasic/WaitSecs.md), [Flip](../Screen/Flip.md), [PsychPortAudio](../PsychSound/PsychPortAudio.md), [VBLSyncTest](VBLSyncTest.md)</sub>
