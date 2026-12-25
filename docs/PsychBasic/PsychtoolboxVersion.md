# PsychtoolboxVersion

- **원문 URL**: https://psychtoolbox.org/docs/PsychtoolboxVersion
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `PsychtoolboxVersion` 문서 전체 요약·재구성 (함수 시그니처, 3자리 기본 버전 번호 체계, `versionStructure` 및 `'Flavor'` 필드 정의, 리비전·URL 개발 로그 접근, 실행 시간 주의사항, MEX 파일 내장 `'Version'` 명령의 `build` 필드). 단, `versionStructure`의 전체 필드 이름 목록, ZIP·GitHub 릴리스 설치 시 `'Flavor'` 문자열 값, 재호출 시 캐싱 여부는 원문 미기재(`미확인`).

## 개요

`PsychtoolboxVersion`은 현재 사용 중인 Psychtoolbox 릴리스를 식별하는 버전 문자열(`versionString`)과 세부 정보 구조체(`versionStructure`)를 반환하는 함수입니다. (공식 경로: `Psychtoolbox/PsychBasic/PsychtoolboxVersion.m`)

```matlab
[versionString, versionStructure] = PsychtoolboxVersion
```

## 기본 버전 3자리 숫자 체계

`versionString`의 앞 세 숫자는 Psychtoolbox의 기본 버전(base version)을 나타내며, 이 세 정수는 두 번째 반환값 `versionStructure`의 필드에서도 숫자 값으로 확인할 수 있습니다.

| 위치 | 명칭 | 증가 의미 및 빈도 |
|---|---|---|
| 첫 번째 (왼쪽) | 주 버전 (`major version`) | 급격한 설계 변경으로 기능 집합·API·핵심 설계에 파괴적 변화가 있을 때 증가. 사실상 구 소프트웨어와 전혀 호환되지 않는 새 제품을 의미하므로 발생하지 않아야 함 |
| 두 번째 (가운데) | 부 버전 (`minor version`) | 매우 큰 기능 향상이나 변경이 있을 때 증가. 사용자 코드 수정이나 다른 하드웨어/OS 선택이 필요할 수 있는 하위 비호환 변경이 이에 해당하며, 기껏해야 몇 년에 한 번 정도만 발생 |
| 세 번째 (오른쪽) | 패치 레벨 (`patch level`) | 동일한 major·minor 번호를 가진 여러 릴리스를 구분하는 카운터. 특정 플랫폼(MATLAB/Octave 버전, OS 버전, 프로세서 아키텍처 등) 지원을 종료할 때 증가하며 간헐적으로 발생 |

## `'Flavor'` 필드 및 배포 유형

- **NeuroDebian / GIT 설치**: NeuroDebian(원문 `"Neurodebian"`) 또는 GIT으로 Psychtoolbox를 설치한 경우 해당 설치 출처가 `'Flavor'` 필드에 표시됩니다.
- **SVN 사용 시 `'Flavor'` 하위 유형**:
  - `beta`: `'current'`의 동의어이며 현재 공식적으로 제공되는 유일한 릴리스입니다. `'Beta'`는 역사적 명칭일 뿐 실제 베타 품질을 뜻하지 않으며, 가장 안정적이고 신뢰할 수 있는 릴리스로 간주됩니다.
  - `trunk`: 개발자나 모험적인 사용자의 테스트·디버깅용 개발 프로토타입으로, 실사용(production)에는 적합하지 않습니다.
  - `Psychtoolbox-x.y.z`: 더 이상 지원되지 않는 구 버전입니다.
  - `Debian package`: GNU/Debian, Ubuntu 또는 NeuroDebian에서 제공하는 Psychtoolbox입니다.
- 함께 제공되는 리비전 번호(revision number)와 URL을 이용하면 웹의 개발자 사이트에서 현재 작업 사본에 관한 모든 개발 로그에 직접 접근할 수 있습니다.
- **[역주]** 원문에 다음 문법·표기·렌더링 오류가 있습니다: (1) `"Neurodebian"`(소문자 `d`)과 `"NeuroDebian"`(대문자 `D`) 표기가 혼용되었습니다. (2) `"Using SVN, the field 'Flavor' defines..."` 문장이 `<h3>` 제목 태그로 렌더링되었고, 아래 `* beta:` 등 4개 항목은 목록(`<ul>`) 대신 별표(`*`)가 붙은 일반 문단으로 출력됩니다. (3) `beta` 설명의 `"'Beta' is a historical name, not anything is really much of beta quality about them, they are considered..."`는 쉼표 접합과 어색한 부정 구문(`nothing is really...`)을 포함합니다. (4) `"The revision number and the provided URL allows you to visit the developer website in the Internet"`에서 복수 주어에 단수 동사 `allows`가 쓰였고(`allow`가 맞음), `"in the Internet"`(`on the Internet`이 자연스러움) 표현이 사용되었습니다.

## 실행 시간 및 MEX 파일 내장 `'Version'` 명령

- **긴 실행 시간 주의**: `PsychtoolboxVersion` 실행은 **수 초에서 최대 1분 정도**까지 상당히 오래 걸릴 수 있습니다.
- **MEX 파일의 `'Version'` 명령과 `build` 번호**:
  - 대부분의 Psychtoolbox MEX 파일은 자체 버전을 반환하는 내장 `'Version'` 명령을 제공합니다(예: `Screen('Version')`).
  - MEX 파일의 내장 버전 문자열에는 네 번째 숫자 필드인 `"build"`(고유 일련번호)가 포함됩니다. `build` 번호만 서로 다른 MEX 파일들은 동일한 C 소스 파일에서 컴파일된 것입니다.
  - **[역주]** 원문 `"returns version for themselves"`에 관사가 빠져 있으며(`returns a version` 또는 `returns version information`), 문서 하단의 밑줄 구분선(`____...`)이 일반 텍스트로 그대로 렌더링되어 있습니다.

## 원문 미확인 사항

- `versionStructure`에 포함되는 전체 필드 이름 목록(예: `major`, `minor`, `point`, `flavor`, `rev`, `date` 등의 정확한 필드명과 자료형): `미확인`
- 공식 ZIP 릴리스 또는 GitHub 배포판으로 설치했을 때 `'Flavor'` 필드에 기록되는 정확한 문자열 값: `미확인`
- 동일 세션 내 재호출 시 캐싱되어 실행 시간이 단축되는지 여부: `미확인`

## 관련 함수

- `Screen('Version')`
