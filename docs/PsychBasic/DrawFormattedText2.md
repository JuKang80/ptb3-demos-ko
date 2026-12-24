# DrawFormattedText2

- **원문 URL**: https://psychtoolbox.org/docs/DrawFormattedText2
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `DrawFormattedText2` 문서 전체 요약·재구성 (문자열·캐시 호출 시그니처, FTGL 텍스트 플러그인 요구사항, 인라인 서식 태그 및 `<color>` HEX/FPN 규칙, 위치·정렬·줄바꿈·변환 인자, 캐시 모드, 반환값 및 `DrawFormattedText`와의 차이, 클리핑·성능 주의사항). 단, `baseColor`·`wrapat`·`resetStyle`·`cacheOnly`의 기본값, `righttoleft`의 세부 동작, 캐시 모드에서 `win` 생략 시 동작은 원문 미기재(`미확인`).

## 개요

`DrawFormattedText2`는 Psychtoolbox 창(`win`)에 서식 태그와 정밀한 위치 지정·기하 변환을 적용해 문자열(`tstring`)을 그리는 함수입니다. (공식 경로: `Psychtoolbox/PsychBasic/DrawFormattedText2.m`)

```matlab
% 문자열 직접 그리기 모드
[nx, ny, textbounds, cache, wordbounds] = DrawFormattedText2(tstring, 'win', win, ...)

% 캐시 구조체 재사용 모드
[nx, ny, textbounds, cache, wordbounds] = DrawFormattedText2(cache, ...)

% 예시 호출
DrawFormattedText2('test text', 'win', window_pointer, 'baseColor', [255 0 0])
```

- **문자열 모드 허용 key-value 인자**: `win` (필수) 및 선택 인자 `sx`, `sy`, `xalign`, `yalign`, `xlayout`, `baseColor`, `wrapat`, `transform`, `vSpacing`, `righttoleft`, `winRect`, `resetStyle`, `cacheOnly`
- **캐시 모드 허용 선택 key-value 인자**: `win`, `sx`, `sy`, `xalign`, `yalign`, `transform`, `winRect`, `cacheOnly`
- **필수 텍스트 렌더러**: FTGL 기반 텍스트 플러그인에서만 동작합니다(`help DrawTextPlugin` 참고). `Screen('Preference', 'TextRenderer', 1);`로 활성화해야 합니다.
  - **[역주]** 원문에 닫는 괄호가 중복된 오타(`help DrawTextPlugin))`)가 있습니다.
- **성능 전제**: 속도를 최우선으로 설계한 함수가 아닙니다. 텍스트가 많을 때 단일 화면 갱신 주기(screen refresh) 안에 처리하려면 반드시 사전에 속도를 측정·검증해야 합니다.
- **줄바꿈**: 문자열에 개행 문자 `\n`이 포함되면 줄바꿈(linefeed 및 carriage return)을 수행해 여러 줄로 나눕니다.

## 인라인 서식 태그

문자열 안에 아래 태그를 넣으면 해당 위치 이후부터 서식이 바뀌며, 태그를 별도로 닫을 필요는 없습니다. 함수가 종료되면 폰트 렌더러 상태(폰트, 크기 등)는 함수 진입 시 상태(캐시에서 그릴 때는 캐시에 저장된 상태)로 복원됩니다.

| 태그 | 동작 |
|---|---|
| `<i>` | 기울임(italicization) 토글 |
| `<b>` | 굵게(bolding) 토글 |
| `<u>` | 밑줄(underlining) 토글 |
| `<color=colorFmt>` | 새 텍스트 색상으로 전환 |
| `<font=name>` | 새 폰트로 전환 |
| `<size=number>` | 새 폰트 크기로 전환 |

- **토글·복원 규칙**:
  - `<i>`, `<b>`, `<u>`는 같은 태그가 다시 나올 때까지(또는 문자열 끝까지) 유지됩니다.
  - `<color>`, `<font>`, `<size>`를 인자 없이 비워 두면 직전 전환 이전의 색상·폰트·크기로 되돌아갑니다(원문 `"they cause to revert back"`). 연속해서 여러 번 쓰면 시작 상태에 도달할 때까지 이전 이력을 계속 거슬러 올라갑니다.
  - **[역주]** 원문 `"they cause to revert back"`은 `cause`의 목적어가 빠지고 `revert`와 `back`이 중복된 표현입니다(`they revert to...` 또는 `they cause it to revert to...`가 자연스럽습니다).
- **이스케이프 규칙**:
  - 태그를 일반 문자로 출력하려면 앞에 슬래시(`/`)를 붙입니다(예: `/<color>`).
  - 태그 바로 앞에 슬래시 문자를 표시하려면 이중 슬래시(`//`)를 사용합니다(예: `//<color>`). 그 밖의 슬래시는 이스케이프하면 안 됩니다.
- **빈 줄 높이 조절**: 개행 직전에 `<size>`/`<font>` 태그를 두면 그 줄의 높이를 조절할 수 있습니다. 예를 들어 `'test\n<size=80>\n<size>text'`는 두 단어 사이의 빈 줄 높이를 선택 폰트 기준 `80pts`로 만듭니다.

### `<color>` 형식 (`HEX` / `FPN`)

1. **HEX (16진수 문자열, `0`–`255` 범위)**: `1`, `2`, `6`, `8`자리 16진수로 지정합니다.
   - `1` 또는 `2`자리: 그레이스케일
   - `6`자리: R, G, B (각 2자리, 예: `<color=ff0000>` = 빨강)
   - `8`자리: R, G, B, Alpha (각 2자리)
2. **FPN (쉼표 구분 부동소수점 배열)**: `1`(휘도), `3`(RGB), `4`(RGBA)개의 부동소수점 값이며 보통 컴포넌트당 `0.0`–`1.0` 범위로 입력합니다. 단일 요소 FPN 값이 정상 파싱되도록 **소수점을 포함**해야 합니다(예: `<color=1.,0.,0.>`, `<color=.5>`).
3. **`Screen('ColorRange')` 자동 변환**:
   - FPN을 입력했으나 `Screen('ColorRange')`가 `255`(8비트 색상)이면 `0`–`255`로 자동 스케일링·반올림합니다.
   - HEX를 입력했으나 `Screen('ColorRange')`가 `1.0`(부동소수점 색상)이면 uint8 값을 `0.0`–`1.0`으로 자동 변환합니다.

## 주요 Key-Value 인자

| 인자 | 기본값 | 설명 |
|---|---|---|
| `win` | 필수(문자열 모드) / `미확인`(캐시 모드) | 텍스트를 그릴 Psychtoolbox 창 포인터 |
| `sx`, `sy` | `'left'`, `'top'` | 텍스트 박스를 배치할 기준 위치. 픽셀 숫자 또는 `sx`=`'left'`/`'center'`/`'right'`, `sy`=`'top'`/`'center'`/`'bottom'`(창 사각형 기준) |
| `xalign`, `yalign` | `'left'`, `'top'` | 텍스트 바운딩 박스를 `(sx, sy)` 기준점에 정렬하는 방식 (`xalign`: `'left'`/`'center'`/`'right'`, `yalign`: `'top'`/`'center'`/`'bottom'`) |
| `xlayout` | `'left'` | 바운딩 박스 내부 각 줄의 가로 정렬 (`'left'`/`'center'`/`'right'`). 양쪽 맞춤(justification) 미지원 |
| `baseColor` | `미확인` | `<color>` 태그 이전 기본 텍스트 색상. 함수 종료 후에도 활성 색상으로 유지됨 |
| `wrapat` | `미확인` | 지정 문자 수를 넘는 줄을 `WrapString`(`help WrapString`)으로 자동 줄바꿈. 비-ASCII(UTF-8 uint8 등)에서는 일부 시스템에서 불안정할 수 있으며, 고정폭 폰트가 아니면 줄 길이가 고르지 않을 수 있음 |
| `transform` | `미확인` | 텍스트 전체에 적용할 기하 변환 셀 배열(아래 표 참고) |
| `vSpacing` | `1` | 줄 간격 배수 |
| `righttoleft` | `미확인` | 호출 시그니처 목록에만 기재되어 있으며 원문 본문에 세부 설명 누락(`미확인`) |
| `winRect` | 전체 창(`win`) 사각형 | 텍스트를 배치할 `[left top right bottom]` 영역 |
| `resetStyle` | `미확인` | `true`면 서식 명령 해석 전 기본 텍스트 스타일을 normal로 초기화, `false`면 함수 진입 시 활성 스타일을 토글 태그에 반영 |
| `cacheOnly` | `미확인` | `true`면 실제 그리기 없이 `cache` 출력만 생성 |

- **[역주]** `winRect`와 `resetStyle` 설명에 다음 원문 표기 오류가 있습니다: (1) `"allows to specify"`(목적어 누락), (2) `"'win'dow"`(비표준 따옴표 혼합 표기), (3) `resetStyle` 마지막 문장 끝 마침표 누락(`"...style toggle tags"`). 또한 상단 시그니처에 나열된 `righttoleft`는 본문 설명이 누락되어 있습니다.

### `transform` 기하 변환 옵션

`transform`은 key-value 셀 배열로 전달하며, OpenGL의 역순 적용과 달리 **지정한 순서대로** 적용됩니다.

| 변환 키 | 인자 | 동작 |
|---|---|---|
| `'translate'` | `[dx dy]` | 가로 `dx`, 세로 `dy` 픽셀 이동 |
| `'flip'` | `axis` | `1`: 수평 미러링, `2`: 수직 미러링, `3`: 양축 미러링(180도 회전과 동일) |
| `'scale'` | `[sx sy]` | 가로 `sx`, 세로 `sy` 배율 (`1` = 변화 없음) |
| `'rotate'` | `angle` | 각도(degree) 회전. PTB 화면에서는 **양수 각도가 시계 방향** |

- 예: `{'translate', [100 0], 'rotate', 45}`는 먼저 가로 100픽셀 이동한 뒤 시계 방향으로 45도 회전하며, 이는 `{'rotate', 45, 'translate', 100*sqrt([2 2])/2}`와 같습니다.
- **[역주]** 원문에 `"The following transform are supported"`, `"for OpenGL transform are applied"`, `"transform are applied"`처럼 단수 명사 `transform`에 복수 동사 `are`가 쓰인 수 불일치와 `"45 degree clockwise"`(`45 degrees`) 오기가 있습니다.

## 캐시(`cache`) 모드

출력으로 받은 `cache`를 다음 호출의 첫 인자로 전달하면 전처리를 건너뛰고 같은 텍스트를 직접 그릴 수 있어 시간을 절약할 수 있습니다. 단, `cache` 구조체 형식은 내부 구현 세부 사항이므로 언제든 변경될 수 있습니다.

- **위치 재배치 규칙**:
  - `sx`와 `sy`만 전달하면 캐시된 텍스트 바운딩 박스를 옮기는 **상대 오프셋**으로 동작합니다(반드시 숫자여야 하며 빈 값 불가).
  - `xalign` 또는 `yalign`을 함께 전달하면 일반 호출과 동일하게 `sx`, `sy`, `xalign`, `yalign`을 완전 파싱해 재배치합니다. `winRect`는 이 경우에만 적용되며 생략 시 전체 창이 기본값입니다.
- **추가 변환**: 캐시 모드에서 `transform`을 지정하면 캐시에 이미 저장된 변환 뒤에 추가 변환을 이어 붙입니다.
- **[역주]** 캐시 설명 문단에 다음 원문 오류가 있습니다: (1) 캐시 모드 허용 인자 목록은 문서 상단에 있으나 `"a subset of the below arguments"`로 지칭했습니다. (2) `"according to these for inputs"`는 `four`의 오타입니다. (3) `"defaulting to the whole windows"`는 단수 `window`의 오타입니다.

## 반환값 및 `DrawFormattedText`와의 차이

- **`nx`, `ny`**: 텍스트 그리기 커서의 새 위치로, 이어서 다른 텍스트를 아래에 연결할 시작점으로 쓸 수 있습니다.
  - **`DrawFormattedText`와 차이점 1**: `(nx, ny)`가 텍스트의 **베이스라인(baseline)** 기준이므로, 이를 시작점으로 이어 그리려면 `yPositionIsBaseline==true`로 그려야 합니다.
- **`textbounds`**: 그려진 전체 문자열의 바운딩 사각형(클리핑 설정과 무관하게 항상 전체 텍스트 기준). 근사 계산이므로 일부 폰트·스타일·OS에서는 부정확할 수 있습니다.
  - 90도의 배수가 아닌 각도로 회전한 경우, 실제 글자 잉크가 아니라 **회전된 원본 바운딩 박스**를 감싸는 사각형을 반환하므로 실제보다 클 수 있습니다.
  - **`DrawFormattedText`와 차이점 2**: 입력 문자열이 캐리지 리턴으로 끝나면 `textbounds`에 마지막 빈 줄의 높이가 포함되며 가운데 정렬에도 반영됩니다(`DrawFormattedText`는 `(nx, ny)`만 이동하고 바운딩 박스에는 미포함).
  - **[역주]** `DrawFormattedText` 비교 문단의 마지막 문장 끝 마침표가 누락되어 있습니다(`"...when centering text"`).
- **`cache`**: 재사용 가능한 전처리 캐시 구조체.
- **`wordbounds` (선택)**: 호출 측에서 반환 변수를 할당하면 단어별 `[left, top, right, bottom]` 바운딩 박스를 담은 `n x 4` 행렬을 반환합니다(1행 = 1번째 단어 등).
  - 단어는 `isspace(tstring)` 공백 문자, 줄바꿈, 스타일·색상·서식 변경으로 구분되며 구분자 자체는 바운딩 박스를 갖지 않습니다.
  - **성능·변환·캐시 제한사항**: `wordbounds`를 요청하면 그리기 속도가 크게 느려질 수 있으므로 필요할 때만 할당하세요. `'scale'`·`'rotate'`·`'translate'`·`'flip'` 등 **여러 변환을 함께 적용하면 단어별 바운딩 박스가 잘못될 가능성이 높습니다**(단일 변환은 정상). 또한 캐시 모드에서 올바른 `wordbounds`를 얻으려면 `cache`를 생성하는 최초 호출에서부터 `wordbounds`를 할당받아야 합니다.
  - **[역주]** `wordbounds` 설명에 `"a n-by-4 matrix"`(`an n-by-4`), `"ie."`(`i.e.,`), 말줄임표 뒤 소문자 문장 연결(`"... white-space characters"`) 표기 오류가 있습니다.

## 추가 참고 (정확도·성능·클리핑)

- 개발 시 테스트한 폰트에서는 픽셀 정확도를 확인했으나 모든 폰트에서 보장되지는 않습니다.
- 캐시 모드를 사용해도 서식이 매우 많으면 느릴 수 있으므로 타이밍에 민감한 구간에서는 반드시 측정해 확인하세요. 다만 일반적인 입력이라면 대부분 화면의 프레임 간격(inter frame interval) 안에 충분히 그려집니다.
- **기본 클리핑**: `win` 또는 `winRect` 바깥에 완전히 벗어난 줄은 그리지 않고 클리핑해 여러 페이지 분량의 텍스트도 큰 속도 저하 없이 그릴 수 있습니다. 특수 폰트·크기·서식에서 클리핑이 레이아웃을 방해하면 아래 전역 변수로 비활성화할 수 있습니다.

```matlab
global ptb_drawformattedtext2_disableClipping;
ptb_drawformattedtext2_disableClipping = 1;
```

- **[역주]** `Further Notes` 섹션에 다음 원문 오류가 있습니다: (1) 1인칭 대명사 소문자 `"i cannot guarantee"`, (2) 불필요한 단어 `make`가 섞인 `"has a make draw from cache mode"`, (3) 아포스트로피 누락 `"if its fast enough"`(`it's`), (4) 자동사 오기 `"laying completely outside"`(`lying`), (5) `"'win'dow"` 및 `"allows to draw"`(목적어 누락).

## 원문 미확인 사항

- `baseColor`, `wrapat`, `resetStyle`, `cacheOnly`의 기본값: `미확인`
- 상단 시그니처 목록에만 표기된 `righttoleft` 인자의 세부 동작 및 기본값: `미확인`
- 캐시 모드에서 `win`을 생략했을 때 캐시에 저장된 창으로 그려지는지 여부: `미확인`
- `ptb_drawformattedtext2_disableClipping`을 `0`으로 되돌렸을 때의 클리핑 재활성화 동작: `미확인`

## 관련 함수

- `DrawFormattedText`, `DrawFormattedText2Demo`, `DrawTextPlugin`, `WrapString`, `Screen`
