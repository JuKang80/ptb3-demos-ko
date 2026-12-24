# Screen('Computer')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-Computer
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `Screen('Computer')` 문서 전체 요약·재구성 (반환 구조체 `comp`의 전 플랫폼 공통 최상위 필드, 플랫폼 종속 필드 주의사항, 폐지된 다중 반환값 호출 구문 안내). 단, 각 플래그 필드의 자료형(`logical` vs `double`), `system` 문자열 형식, `MACAddress` 조회 실패 시 반환값, 플랫폼별 추가 필드 목록은 원문 미기재(`미확인`).

## 개요

`Screen('Computer')`는 현재 실행 중인 컴퓨터와 운영체제 환경에 관한 정보를 구조체(`comp`)로 조회해 반환하는 함수입니다.

```matlab
comp = Screen('Computer');
```

- 원문 시그니처는 `comp=Screen('Computer')`로 공백과 세미콜론 없이 표기되어 있습니다.

## 전 플랫폼 공통 최상위 필드

반환되는 구조체 `comp`에서 모든 운영체제에 공통으로 제공되는 최상위(top-level) 필드는 다음과 같습니다.

| 필드명 | 설명 |
|---|---|
| `macintosh`, `windows`, `osx`, `linux` | 현재 운영체제를 식별하는 최상위 플래그 |
| `system` | 운영체제 버전 정보 |
| `gstreamer` | `Screen()`에 GStreamer 지원이 컴파일되어 포함되어 있는지 여부 (원문 `[GStreamer](GStreamer)`) |
| `supported` | 해당 Psychtoolbox 릴리스 시점에 현재 운영체제가 공식 지원되었는지(테스트되어 정상 동작함이 확인되었는지) 여부 |
| `MACAddress` | 이더넷 어댑터(ethernet adapter)의 MAC 주소를 포함할 수 있음 |

- **`supported` 필드 해석 주의**: 이 값이 지원됨을 나타내더라도 Psychtoolbox 릴리스 당시 테스트되어 동작이 기대된다는 뜻일 뿐, 운영체제가 충분히 최신이 아니어서 지원이 종료된 경우 문제가 생겼을 때 기술 지원을 받을 수 있다는 의미는 아닙니다.
- **플랫폼 종속 필드 주의**: 위 공통 필드를 제외한 나머지 모든 필드나 추가 하위 구조체는 플랫폼에 따라 다르므로, 존재를 보장할 수 없고(원문 `"can not"`) 스크립트에서 이에 의존해서는 안 됩니다.
  - **[역주]** 원문에 다음과 같은 마크업·표기 오류가 있습니다: (1) GStreamer 링크가 `[GStreamer](GStreamer)` 형태로 깨져 Markdown 문법이 HTML 본문에 그대로 노출되어 있습니다. (2) `"can not"`은 일반적으로 한 단어 `cannot`으로 표기합니다.

## 폐지된 구문 (Obsolete Usage)

원문 그대로 `SCREEN 'Computer' not longer supports the  obsolete usage:` 안내와 함께 아래 구버전 다중 출력 호출 방식은 더 이상 지원되지 않음을 명시합니다.

```matlab
% 더 이상 지원되지 않는 폐지 구문
[model,owner,system,processor,cache,fpu,hz,busHz,vm,pci,emulating]=SCREEN('Computer')
```

- **[역주]** 원문에 다음과 같은 오타·서식 오류가 있습니다: (1) `"not longer supports"`는 `"no longer supports"`의 오타이며 `"the  obsolete usage"`에 공백이 두 칸 들어가 있습니다. (2) 상단 시그니처와 본문은 `Screen`을 썼으나 폐지 구문 안내에서는 구버전 대문자 표기 `SCREEN`을 혼용했습니다. (3) 문서 맨 아래 `"###See also:"`에서 `#`과 `See also:` 사이 공백이 누락되어 Markdown 제목으로 파싱되지 않은 채 그대로 노출되어 있으며, 관련 함수 목록도 비어 있습니다.

## 원문 미확인 사항

- `macintosh`, `windows`, `osx`, `linux`, `gstreamer`, `supported` 필드의 정확한 MATLAB 자료형(`logical` `true/false` vs `double` `0/1`): `미확인`
- `system` 필드의 OS별 세부 문자열 형식 및 이더넷 어댑터가 없거나 조회 실패 시 `MACAddress` 반환값: `미확인`
- Windows, macOS, Linux 각 플랫폼에서 추가로 제공되는 플랫폼 종속 필드 및 하위 구조체 목록: `미확인`

## 관련 함수

- 원문 `See also` 항목이 비어 있습니다(`미확인`).
