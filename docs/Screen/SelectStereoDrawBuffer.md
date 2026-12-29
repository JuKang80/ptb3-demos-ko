# Screen('SelectStereoDrawBuffer') — 스테레오 좌·우안 그리기 버퍼 선택

> 📘 원문 번역본: [Screen('SelectStereoDrawBuffer') — 원문 충실 번역](../../docs-full-ko/Screen/SelectStereoDrawBuffer.md)

스테레오 표시 모드에서 이후 그리기 명령이 출력될 좌안 또는 우안 버퍼를 선택하고, 현재 또는 이전 버퍼 선택 상태 `currentbuffer`를 반환합니다.

## 자주 쓰는 예시

```matlab
Screen('SelectStereoDrawBuffer', window, 0);               % 좌안(left-eye) 버퍼 선택 후 자극 그리기
Screen('SelectStereoDrawBuffer', window, 1);               % 우안(right-eye) 버퍼 선택 후 자극 그리기
currentBuffer = Screen('SelectStereoDrawBuffer', window);  % 현재 선택된 스테레오 버퍼 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 스테레오 모드로 열린 온스크린 창 핸들 | 생략 불가 |
| `bufferid` | 이후 그리기 명령을 보낼 눈 버퍼 (`0`: 좌안, `1`: 우안) | 현재 버퍼 상태만 조회 |
| `param1` | 스테레오 모드별 추가 매개변수 (프레임 순차 모드 `1`·`11`에서는 `0`: 짝수 주사 주기, `1`: 홀수 주사 주기에 자극 시작 맞춤) | 모드별 기본 동작 |

## 주의할 점

- 매 `Screen('Flip')` 호출 이후나 오프스크린 창에 그린 이후에는 반드시 이 함수를 다시 호출해 그리기 버퍼를 재선택해야 합니다. 생략하면 그리기 결과가 정의되지 않습니다.
- 스테레오 모드 창에서만 동작하며, 단안(mono) 모드 창에서는 아무 작업도 수행하지 않습니다.
- 스테레오 표시 모드를 쓸 때는 3D OpenGL 렌더링 안정성과 애너글리프 게인 등 세부 제어를 위해 이미징 파이프라인(`PsychImaging`)을 함께 활성화하는 것을 권장합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-SelectStereoDrawBuffer](https://psychtoolbox.org/docs/Screen-SelectStereoDrawBuffer) · 확인: 2026-12-24 · 관련: [OpenWindow](OpenWindow.md), [Flip](Flip.md), [PsychImaging](../PsychImaging.md)</sub>
