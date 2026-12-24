# Screen('WindowKind')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-WindowKind
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('WindowKind')` 문서 전체 요약·재구성 (창 핸들 종류 판별 반환 코드 6종, 배열 입력 지원 및 온스크린 창 개수 집계 예시, PTB-3에서 미발생 코드 `2`·`3` 안내). 단, `Screen('WindowKind', windowPtr)` 순서 호출 지원 여부, 빈 배열 입력 시 반환값, 프록시 창(`4`) 세부 용도, `See also` 목록은 원문 미기재(`미확인`).

## 개요

`Screen('WindowKind')`는 전달된 창 포인터(`windowPtr`)가 어떤 종류의 창(또는 **텍스처**)인지 정수 코드로 판별해 반환합니다.

```matlab
kind=Screen(windowPtr, 'WindowKind');
```

- **[역주]** 다른 대다수 `Screen` 하위 명령(`Screen('Subfunction', windowPtr)`)과 달리, 원문 시그니처와 예시 모두 `windowPtr`가 첫 번째 인자로 오는 구형 호출 순서(`Screen(windowPtr, 'WindowKind')`)로 기재되어 있습니다.

## 인자 및 반환값 코드

| 반환값 (`kind`) | 의미 | PTB-3 참고 |
|---|---|---|
| `0` | 유효하지 않은 `windowPtr` | 잘못되거나 닫힌 핸들 판별 |
| `-1` | 오프스크린 창(offscreen window) 또는 일반 **텍스처** | 현재 PTB에서는 모든 **텍스처**를 오프스크린 창처럼 쓸 수 있고 그 반대도 가능 |
| `1` | PTB **온스크린 창** (`our onscreen`) | `Screen('OpenWindow')` 등으로 연 **온스크린 창** |
| `2` | MATLAB 자체 **온스크린 창** (`Matlab's onscreen`) | PTB-3에서는 발생하지 않음(구버전 호환용으로만 존재) |
| `3` | 다시 그릴 수 없는 **텍스처** (`non-redrawable texture`) | 현재 PTB에는 존재하지 않는 유형 |
| `4` | 프록시 창 (`proxy window`) | 원문에 코드와 명칭만 기재 |

## 배열 입력 및 활용 예시

- **배열 입력 지원**: `windowPtr`에는 단일 핸들뿐 아니라 창 포인터 배열을 전달할 수 있습니다.
  - 원문 그대로 예시: `eg Screen(Screen('Windows'),'WindowKind')`
    - **[역주]** 원문에 `"eg"`로 표기되어 있으나 표준 약어는 `"e.g.,"`입니다.
- **온스크린 창 개수 세기**: 현재 열려 있는 PTB **온스크린 창**의 개수를 구할 때는 다음처럼 활용할 수 있습니다.

```matlab
sum(1==Screen(Screen('Windows'),'WindowKind'))
```

## PTB-3 호환성 참고

- **유형 `3` 미사용**: 원문 그대로 현재 PTB에는 유형 `'3'`의 **텍스처**가 없으며, 모든 **텍스처**는 오프스크린 창으로도 사용 가능하고 그 반대도 성립합니다(`"all textures are also useable as offscreen windows and vice versa"`).
  - **[역주]** 원문에 `"useable"`(`usable`의 이형 철자)이 쓰였습니다.
- **유형 `2` 미발생**: 원문 그대로 Psychtoolbox-3에서는 MATLAB 창 자체를 참조할 수 없으므로 값 `'2'`를 만날 일이 없으며, 구버전 Psychtoolbox와의 하위 호환성을 위해서만 남아 있습니다(`"so won't every encounter the value '2' - it only exists for backwards compatibility with old Psychtoolboxes"`).
  - **[역주]** 원문 `"so won't every encounter"`에는 주어 `you`가 빠져 있고 `"every"`는 `"ever"`의 오타입니다(올바른 표현: `"so you won't ever encounter"`).

## 원문 미확인 사항

- `Screen('WindowKind', windowPtr)`처럼 하위 명령 이름을 첫 번째 인자로 두는 표준 순서 호출 지원 여부: `미확인`
- `windowPtr`에 빈 배열(`[]`)을 전달했을 때의 반환값: `미확인`
- 프록시 창(`4`, proxy window)의 생성 방법과 구체적 역할: `미확인`
- 공식 문서 `See also` 관련 함수 목록(원문 공란): `미확인`

## 관련 함수

- `미확인` (공식 원문 `See also` 항목 공란; 본문에 `Screen('Windows')` 언급)
