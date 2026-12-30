# DrawFormattedText — 줄바꿈·정렬을 지원하는 서식 텍스트 그리기

> 📘 원문 번역본: [DrawFormattedText — 원문 충실 번역](../../docs-full-ko/PsychBasic/DrawFormattedText.md)

Psychtoolbox 창 `win`에 줄바꿈(`\n`), 가로·세로 정렬, 자동 줄바꿈, 좌우·상하 반전 등 기본 서식을 적용해 문자열을 그립니다.

## 자주 쓰는 예시

```matlab
instructionText = '스페이스바를 누르면\n실험이 시작됩니다.';
DrawFormattedText(window, instructionText, 'center', 'center', [255 255 255]);
[nextX, nextY, textBounds] = DrawFormattedText(window, '안내 문구', 'centerblock', 100, [255 255 255], 40);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `win` | 텍스트를 그릴 대상 창 핸들 | 생략 불가 |
| `tstring` | 출력할 문자열 (`\n`으로 줄바꿈 가능) | 생략 불가 |
| `sx` | 왼쪽 시작 x 좌표(픽셀) 또는 정렬 문자열(`'left'`, `'center'`, `'right'`, `'centerblock'`, `'wrapat'`, `'justifytomax'`) | `0` |
| `sy` | 첫 줄 기준선(baseline)의 y 좌표(픽셀) 또는 `'center'` | 창 상단 부근 |
| `color` | 텍스트 색상 (색상 인덱스, `[r g b]` 또는 `[r g b a]`) | 이전 텍스트 그리기 색상 유지 |
| `wrapat` | 지정 글자 수 초과 시 `WrapString`으로 자동 줄바꿈 | 자동 줄바꿈 안 함 |
| `flipHorizontal` | `1`이면 텍스트를 좌우 반전 | 반전 안 함 |
| `flipVertical` | `1`이면 텍스트를 상하 반전 | 반전 안 함 |
| `vSpacing` | 줄 간격 배수 | `1` |
| `righttoleft` | `1`이면 우→좌(RTL) 문자 방향으로 그리기 요청 | 좌→우(LTR) |
| `winRect` | 텍스트 정렬·배치 기준 사각형 `[left top right bottom]` | 대상 창 전체 영역 |

반환값 `[nx, ny, textbounds, wordbounds]`는 다음 텍스트를 이어 그릴 커서 위치 `(nx, ny)`, 전체 근사 경계 사각형 `textbounds`, 단어별 `[left top right bottom]` 경계 행렬(`n x 4`) `wordbounds`입니다.

## 주의할 점

- 레이아웃과 경계 사각형은 근사 계산이며, 여러 줄 텍스트에서는 세로 중앙 정렬이 다소 어긋날 수 있습니다. `'wrapat'`·`'justifytomax'` 양쪽 정렬은 실험적 기능(기준 줄보다 `ptb_drawformattedtext_padthresh` 기본값 `0.333` 이상 짧은 줄은 제외)이고, `wrapat`은 비-ASCII(UTF-8 등) 문자열에서 불안정할 수 있습니다.
- 창 밖으로 완전히 벗어난 줄은 성능을 위해 자동 클리핑되며, `textbounds`를 요청하면 정확도를 위해 자동 해제됩니다. 전역 변수 `ptb_drawformattedtext_disableClipping`을 `1`로 두면 클리핑을 끄고, `-1`로 두면 강제 적용합니다.
- `flipHorizontal` 또는 `flipVertical`을 사용하면 단어별 경계 사각형 `wordbounds`는 동작하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/DrawFormattedText](https://psychtoolbox.org/docs/DrawFormattedText) · 확인: 2026-12-25 · 관련: [DrawFormattedText2](DrawFormattedText2.md), [DrawText](../Screen/DrawText.md), [WrapString](../PsychOneliners/WrapString.md), [DrawFormattedTextDemo](../PsychDemos/DrawFormattedTextDemo.md)</sub>
