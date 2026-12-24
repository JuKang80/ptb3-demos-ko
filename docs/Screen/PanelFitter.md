# Screen('PanelFitter')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-PanelFitter
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `Screen('PanelFitter')` 문서 전체 요약·재구성 (내장 패널 피터의 소스·목적지 프레임버퍼 크기 관계, 기본 리스케일링과 종횡비 주의사항, 11개 원소 파라미터 벡터 구조 및 회전 옵션, `PsychImaging('UsePanelFitter')` 권장 안내). 단, 회전 각도 `angle`의 단위·방향, 회전 중심 `(rotCX, rotCY)`의 기준 좌표계, 8개 외 부분 생략 벡터 허용 여부, 패널 피터 미활성화 창에서의 반환값, 내부 스케일링 필터링 세부 방식은 원문 미기재(`미확인`).

## 개요

`Screen('PanelFitter')`는 내장 패널 피터(builtin panel fitter)의 동작 파라미터를 조회하거나 변경하는 함수입니다.

```matlab
oldParams = Screen('PanelFitter', windowPtr [, newParams]);
```

- **프레임버퍼 크기 기준**: 소스 프레임버퍼(source framebuffer) 크기는 `Screen('OpenWindow')`의 `'clientRect'` 인자로, 목적지 프레임버퍼(destination framebuffer) 크기는 같은 함수의 `'rect'` 인자로 결정됩니다.
- **기본 동작 및 종횡비 주의**: 기본 패널 피터 동작은 소스 콘텐츠를 목적지 버퍼 전체에 완전히 맞도록 리스케일(rescale)하는 것입니다. 따라서 사용자가 소스와 목적지 프레임버퍼의 종횡비(aspect ratio)가 이미 같도록 미리 맞추지 않으면 종횡비가 유지되지 않을 수 있습니다.
- **권장 사용법**: 일반적으로 사용자가 `Screen('PanelFitter')`를 직접 호출하기보다는 `PsychImaging()`과 그 `'UsePanelFitter'` 설정 코드 같은 상위 수준(higher-level) 설정 루틴에 맡기는 것이 일반적입니다.

## 인자 및 파라미터 벡터 구조

| 항목 | 구분 / 기본값 | 설명 |
|---|---|---|
| `windowPtr` | 입력 (필수) | 패널 피터 설정을 조회·변경할 대상 창 핸들 |
| `newParams` | 입력 (선택, 기본값 `미확인`) | 새로 적용할 패널 피터 파라미터 벡터 |
| `oldParams` | 반환값 | 변경 이전의 패널 피터 파라미터 벡터 |

원문 그대로 이 함수는 새 `src` 및 `dst` 사각형을 정의해 스케일링과 필터링 속성을 암묵적으로 지정할 수 있게 하고(`"allows to define ... thereby implicitely defining"`), 출력 이미지 회전을 위한 회전 각도도 정의할 수 있게 합니다(`"allows to define"`). 파라미터는 다음 형식의 **11개 원소 벡터**입니다.

```matlab
params = [srcX0, srcY0, srcX1, srcY1, dstX0, dstY0, dstX1, dstY1, angle, rotCX, rotCY];
```

| 원소 | 필수 여부 / 기본값 | 설명 |
|---|---|---|
| `srcX0, srcY0, srcX1, srcY1` | 필수 | (스케일) 블릿(원문 `"(scaled)blit"`)에 사용할 소스 사각형의 좌상단 `(x, y)` 및 우하단 `(x, y)` 꼭짓점 |
| `dstX0, dstY0, dstX1, dstY1` | 필수 | 목적지 사각형의 좌상단 `(x, y)` 및 우하단 `(x, y)` 꼭짓점 |
| `angle` | 선택 (생략 시 `0`) | 디스플레이 회전이 필요할 때 적용할 회전 각도 (`0`이면 회전 없음) |
| `rotCX, rotCY` | 선택 (생략 시 `0`) | 회전이 요청되었을 때 사용할 회전 중심(center of rotation) 좌표 |

- **[역주]** 원문에 다음과 같은 오타·표기 오류가 있습니다: (1) `"implicitely"`는 `implicitly`의 오타입니다. (2) 목적어가 빠진 `"allows to define"` 구문이 두 차례 사용되었습니다(`allows you to define` 또는 `allows defining`이 자연스럽습니다). (3) `"(scaled)blit"`에서 닫는 괄호 뒤 공백이 누락되었습니다(`(scaled) blit`). (4) 앞 문장에서는 `"11-element vectors"`라고 설명하면서 바로 뒤에서는 `angle`, `rotCX`, `rotCY`가 선택적이며 생략 시 `0`으로 간주된다고 서술해 8개 원소 벡터 전달 가능성을 시사하지만, 9개·10개 등 부분 생략 허용 여부는 명시되어 있지 않습니다. (5) 문서 하단 `"###See also:"`에서 `#` 뒤 공백 누락으로 Markdown 제목이 렌더링되지 않고 원문 그대로 노출되어 있습니다.

## 원문 미확인 사항

- `angle`의 단위(도 degree vs 라디안 radian) 및 회전 방향(시계/반시계): `미확인`
- 회전 중심 좌표 `(rotCX, rotCY)`가 소스 프레임버퍼 좌표계 기준인지 목적지 프레임버퍼 좌표계 기준인지 여부: `미확인`
- `newParams`로 8개 원소 외에 9개·10개 원소 벡터를 전달할 수 있는지 여부 및 `oldParams`가 항상 11개 원소로 반환되는지 여부: `미확인`
- 내장 패널 피터가 활성화되지 않은 **온스크린 창**에서 호출했을 때의 반환값 또는 오류 동작: `미확인`
- 스케일링 시 실제 적용되는 **텍스처**/프레임버퍼 필터링 방식(최근접 이웃 vs 이중선형 등)의 구체적 선택 규칙: `미확인`

## 관련 함수

- `OpenWindow`
