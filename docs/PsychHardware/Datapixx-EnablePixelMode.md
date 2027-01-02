# Datapixx('EnablePixelMode') — 왼쪽 위 픽셀 기반 디지털 출력 모드 켜기

> 📘 원문 번역본: [Datapixx('EnablePixelMode') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnablePixelMode.md)

화면 왼쪽 위 첫 번째 픽셀의 24비트 RGB 값을 디지털 출력(DOUT) 트리거 신호로 실시간 변환해 출력하는 픽셀 모드를 켜는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('EnablePixelMode');        % 왼쪽 위 24비트 픽셀→DOUT 트리거 모드 켜기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnablePixelMode'`만 전달 | — |

## 주의할 점

- 화면 프레임 갱신과 정확히 동기화된 EEG/생체신호 트리거를 보낼 때 유용하며, 픽셀 비트와 출력 핀 매핑 상세는 VIEWPixx/EEG 사용자 매뉴얼을 참고합니다.
- 일반 DOUT 출력으로 되돌릴 때는 `DisablePixelMode`와 `RegWrRd`를 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnablePixelMode](https://psychtoolbox.org/docs/Datapixx-EnablePixelMode) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisablePixelMode')](Datapixx-DisablePixelMode.md), [Datapixx('EnableVsyncMode')](Datapixx-EnableVsyncMode.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
