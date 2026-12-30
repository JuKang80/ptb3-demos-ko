# DrawFormattedText2 — 인라인 서식 태그·기하 변환·캐시를 지원하는 고급 텍스트 그리기

> 📘 원문 번역본: [DrawFormattedText2 — 원문 충실 번역](../../docs-full-ko/PsychBasic/DrawFormattedText2.md)

FTGL 텍스트 플러그인 기반으로 인라인 서식 태그(`<b>`, `<i>`, `<color=...>` 등), 정밀 정렬, 기하 변환(`transform`), 전처리 캐시(`cache`) 재사용을 지원하며 문자열을 그립니다.

## 자주 쓰는 예시

```matlab
styledText = '<b>주의:<b> <color=ff0000>빨간 글자<color>를 확인하세요.';
[nextX, nextY, textBounds, textCache] = DrawFormattedText2(styledText, 'win', window, ...
    'sx', 'center', 'sy', 'center', 'xalign', 'center', 'yalign', 'center', 'baseColor', [255 255 255]);
DrawFormattedText2(textCache, 'transform', {'rotate', 15});   % 캐시 재사용 및 15도 시계 방향 회전
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `tstring` / `cache` | 출력할 문자열(인라인 태그 `<b>`, `<i>`, `<u>`, `<color=...>`, `<font=...>`, `<size=...>` 지원) 또는 이전 호출에서 받은 `cache` 구조체 | 생략 불가 |
| `'win'` | 텍스트를 그릴 대상 창 핸들 (문자열 모드 필수, 캐시 모드 선택) | 문자열 모드 생략 불가 |
| `'sx'`, `'sy'` | 배치 기준 좌표(픽셀 숫자 또는 `'left'`/`'center'`/`'right'`, `'top'`/`'center'`/`'bottom'`; 캐시 모드 단독 지정 시 상대 이동량) | `'left'`, `'top'` |
| `'xalign'`, `'yalign'` | 바운딩 박스를 `(sx, sy)`에 맞추는 정렬 (`'left'`/`'center'`/`'right'`, `'top'`/`'center'`/`'bottom'`) | `'left'`, `'top'` |
| `'xlayout'` | 바운딩 박스 내부 각 줄의 가로 정렬 (`'left'`/`'center'`/`'right'`, 양쪽 맞춤 미지원) | `'left'` |
| `'baseColor'` | `<color>` 태그 이전 기본 텍스트 색상 (종료 후에도 활성 색상 유지) | 현재 활성 색상 |
| `'wrapat'` | 지정 문자 수 초과 시 `WrapString`으로 자동 줄바꿈 | 자동 줄바꿈 안 함 |
| `'transform'` | 지정 순서대로 적용할 변환 셀 배열 (`'translate'`, `'flip'`, `'scale'`, `'rotate'`) | 변환 없음 |
| `'vSpacing'` | 줄 간격 배수 | `1` |
| `'righttoleft'` | 우→좌(RTL) 방향 그리기 옵션 | 생략 가능 |
| `'winRect'` | 텍스트 배치 기준 사각형 `[left top right bottom]` | 대상 창 전체 영역 |
| `'resetStyle'` | `true`면 스타일을 normal로 초기화 후 해석, `false`면 진입 시 활성 스타일 유지 | 생략 가능 |
| `'cacheOnly'` | `true`면 화면에 그리지 않고 `cache` 구조체만 생성 | 생략 가능 |

반환값 `[nx, ny, textbounds, cache, wordbounds]`는 베이스라인 기준 새 커서 위치 `(nx, ny)`, 전체 근사 경계 사각형 `textbounds`, 재사용 캐시 `cache`, 단어별 경계 행렬(`n x 4`) `wordbounds`입니다.

## 주의할 점

- FTGL 텍스트 플러그인 전용이므로 `Screen('Preference', 'TextRenderer', 1)`이 활성화되어 있어야 합니다. 토글 태그(`<b>`, `<i>`, `<u>`)는 같은 태그로 다시 끄고, `<color>`·`<font>`·`<size>`는 인자 없이 쓰면 직전 상태로 복원됩니다(리터럴 출력은 `/<color>`).
- 속도가 최우선인 함수가 아니므로 텍스트가 많으면 캐시(`cache`) 모드를 활용하고 프레임 간격(IFI) 안에 그려지는지 직접 측정합니다. 특히 `wordbounds`를 요청하면 크게 느려지며 여러 `transform`을 조합하면 부정확할 수 있습니다.
- 창 밖 줄은 자동 클리핑되며 `global ptb_drawformattedtext2_disableClipping; ptb_drawformattedtext2_disableClipping = 1;`로 끌 수 있습니다. `(nx, ny)`는 베이스라인 기준이므로 이어 그릴 때 `yPositionIsBaseline == true`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/DrawFormattedText2](https://psychtoolbox.org/docs/DrawFormattedText2) · 확인: 2026-12-25 · 관련: [DrawFormattedText](DrawFormattedText.md), [DrawText](../Screen/DrawText.md), [WrapString](../PsychOneliners/WrapString.md), [DrawFormattedText2Demo](../PsychDemos/DrawFormattedText2Demo.md)</sub>
