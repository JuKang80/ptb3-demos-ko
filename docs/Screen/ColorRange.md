# Screen('ColorRange') — 색상 값 범위와 클램핑 방식 설정

> 📘 원문 번역본: [Screen('ColorRange') — 원문 충실 번역](../../docs-full-ko/Screen/ColorRange.md)

지정한 창과 연결된 오프스크린 창에서 허용하는 색상 최대값(`maximumvalue`), 클램핑 동작, `MakeTexture`의 `double` 입력 처리 방식을 조회하거나 변경합니다.

## 자주 쓰는 예시

```matlab
% 0.0~1.0 OpenGL 네이티브 색상 범위로 전환하고 이전 설정 저장
[oldMax, oldClamp, oldApply] = Screen('ColorRange', win, 1.0);
% 비클램핑 활성화 및 double 행렬 MakeTexture에도 범위 적용
Screen('ColorRange', win, 1.0, 0, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 색상 범위 설정을 조회·변경할 창 핸들 | 생략 불가 |
| `maximumvalue` | 색상 성분 최대값 (`0`은 최소 강도, `1.0`은 OpenGL 네이티브 `0.0`~`1.0` 범위로 색 깊이 독립성과 속도 이점 제공) | 하드웨어 최대 정수 (8비트/채널은 `255`) |
| `clampcolors` | 클램핑 제어 (`0`: 비클램핑 활성화·미지원 시 셰이더 우회, `-1`: PTB 자체 비클램핑 강제) | 클램핑 활성 상태 유지 |
| `applyToDoubleInputMakeTexture` | `1`이면 `Screen('MakeTexture')`의 `double` 행렬 입력에도 `maximumvalue` 범위 적용 | 기존 설정 유지 |

반환값 `[oldmaximumvalue, oldclampcolors, oldapplyToDoubleInputMakeTexture]`로 변경 직전 설정을 돌려줍니다.

## 주의할 점

- 온스크린 창의 색상 범위·클램핑 변경은 호출 **이후에** 생성한 텍스처와 오프스크린 창에만 적용됩니다. 일관된 동작을 위해 온스크린 창을 연 직후 바로 호출합니다.
- `uint8` 배열과 일반 텍스처(비디오 캡처·동영상·`MakeTexture`)는 재조정되지 않습니다. `applyToDoubleInputMakeTexture = 1`도 8비트(256단계) 정밀도로 제한되어 `clampcolors`가 적용되지 않으므로, 고정밀 비클램핑 텍스처(16/32 bpc)는 `Screen('MakeTexture')`의 `floatprecision` 플래그를 사용합니다.
- `clampcolors = 0`(셰이더 우회 사용 시)이나 `-1`은 그리기 속도가 느려질 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-ColorRange](https://psychtoolbox.org/docs/Screen-ColorRange) · 확인: 2026-12-24 · 관련: [OpenWindow](OpenWindow.md), [OpenOffscreenWindow](OpenOffscreenWindow.md), [MakeTexture](MakeTexture.md)</sub>
