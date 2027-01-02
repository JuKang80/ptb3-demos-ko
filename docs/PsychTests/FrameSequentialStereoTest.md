# FrameSequentialStereoTest — 프레임 순차 스테레오 제시 순서·타이밍 테스트

> 📘 원문 번역본: [FrameSequentialStereoTest — 원문 충실 번역](../../docs-full-ko/PsychTests/FrameSequentialStereoTest.md)

프레임 순차(frame-sequential) 스테레오 모드에서 그래픽 하드웨어가 `Screen('Flip')` 버퍼 스왑을 왼쪽·오른쪽 스테레오 버퍼에 어떻게 동기화하는지 화면 색 변화로 지각 판별하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
FrameSequentialStereoTest;                % 기본(가장 큰 번호) 화면에서 스테레오 동기화 테스트
screenNumber = max(Screen('Screens'));
FrameSequentialStereoTest(screenNumber);  % 지정한 화면에서 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `screenid` | 프레임 순차 스테레오 테스트를 실행할 디스플레이 화면 번호 | 가장 큰 번호의 화면(`max(Screen('Screens'))`) |

## 주의할 점

- 화면 색으로 하드웨어 동기화 유형을 판별합니다. **A) 일정한 노랑**: 매 `Flip` 전 전체 스테레오 사이클이 보장되며 스왑 간격이 2 `ifi`로 줄어듭니다(좌/우 시작 버퍼는 측정 장비로 확인 필요). **B) 실행마다 항상 빨강 또는 항상 초록**: 버퍼 스왑이 항상 왼쪽(빨강) 또는 오른쪽(초록) 버퍼 시작에 고정 동기화됩니다. **C) 실행마다 색이 달라지거나 빨강·초록이 서서히 바뀜**: 고정 버퍼 동기화 없이 다음 VBL에 즉시 스왑합니다.
- **C)** 유형은 Windows에서는 소프트웨어로 보정할 수 없고, macOS에서는 보정 트릭 테스트를 지원합니다(안정된 색에 맞춰 초록이면 `g`, 빨강이면 `r` 키 입력 후 화면이 안정된 초록으로 유지되고 명령 창에 `GREEN`이 출력되면 정상, 명령 창 출력만 지각 색과 맞고 안정되지 않으면 시스템 타이밍 노이즈가 큰 상태). Linux는 포럼 요청 또는 최신 PTB의 Linux 스테레오 동기화 기능을 참고합니다.
- 파일 위치는 `Psychtoolbox/PsychTests/FrameSequentialStereoTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/FrameSequentialStereoTest](https://psychtoolbox.org/docs/FrameSequentialStereoTest) · 확인: 2026-12-25 · 관련: [OpenWindow](../Screen/OpenWindow.md), [Flip](../Screen/Flip.md), [SelectStereoDrawBuffer](../Screen/SelectStereoDrawBuffer.md), [StereoDemo](../PsychDemos/StereoDemo.md), [VBLSyncTest](VBLSyncTest.md)</sub>
