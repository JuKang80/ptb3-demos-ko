# PsychtoolboxVersion — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychtoolboxVersion
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychtoolboxVersion — 설치된 PTB 버전 문자열·정보 구조체 조회](../../docs/PsychBasic/PsychtoolboxVersion.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
[versionString, versionStructure] = PsychtoolboxVersion
```

현재 Psychtoolbox 릴리스를 식별하는 문자열을 반환합니다.

앞의 세 숫자는 Psychtoolbox의 기본 버전을 나타냅니다.

- 맨 왼쪽(주 버전, major version): 급격한 설계 변경의 돌발적인 도입으로 기능 집합, 응용 프로그램 프로그래밍 인터페이스(API) 또는 소프트웨어의 핵심 설계에 파괴적 변화가 생겼음을 나타냅니다. 이는 기존 소프트웨어와 완전히 호환되지 않는 전혀 새로운 제품을 의미하므로 결코 발생하지 않아야 합니다.
- 가운데(부 버전, minor version): 기능에 매우 중대한 개선이나 변경이 있었음을 나타냅니다. 예를 들어 사용자 코드의 수정이 필요하거나 실행을 위해 다른 하드웨어나 운영체제를 선택해야 할 수도 있는, 하위 호환되지 않는 프로그래밍 인터페이스 또는 기능 변경이 있을 때 증가합니다. 보통 많아야 수년에 한 번 정도만 발생합니다.
- 맨 오른쪽(패치 레벨, patch level): 맨 왼쪽과 가운데 버전 번호가 동일한 여러 릴리스를 구분하기 위한 카운터입니다. 플랫폼(MATLAB/Octave 버전, 운영체제 버전, 프로세서 아키텍처 등)에 대한 지원을 중단할 때 증가합니다. 이는 간헐적으로 발생합니다.

`versionString`에 포함된 세 정수 필드의 수치 값은 두 번째 반환 인자인 `"versionStructure"`의 필드로 제공됩니다.

Neurodebian 또는 GIT을 사용해 Psychtoolbox를 설치한 경우, 이 출처 정보가 `'Flavor'` 필드에 표시됩니다.

### SVN 사용 시 `'Flavor'` 필드가 정의하는 Psychtoolbox 하위 유형 (Using SVN, the field 'Flavor' defines the subtype of Psychtoolbox being used)

- `beta`: `'current'`라는 용어는 `'beta'`의 동의어입니다. 현 시점에서 제공하는 유일한 릴리스가 베타 릴리스입니다. `'Beta'`는 역사적인 명칭일 뿐 실제로 베타 품질이라는 뜻이 아니며, 가장 안정적이고 신뢰할 수 있는 릴리스로 간주됩니다.
- `trunk`: 개발자와 정말 모험적인 사용자를 위한 테스트·디버깅용 개발 프로토타입으로, 실제 실험(production) 용도로는 사용하지 않습니다.
- `Psychtoolbox-x.y.z`: 더 이상 지원되지 않는 구버전 Psychtoolbox입니다.
- `Debian package`: GNU/Debian, Ubuntu 또는 NeuroDebian에서 제공하는 Psychtoolbox입니다.

리비전 번호와 제공된 URL을 사용하면 인터넷의 개발자 웹사이트를 방문해 현재 사용 중인 Psychtoolbox 작업 사본과 관련된 모든 개발 로그에 직접 접근할 수 있습니다.

`PsychtoolboxVersion` 명령을 실행하는 데는 많은 시간(수 초에서 최대 1분 정도)이 걸릴 수 있다는 점에 유의합니다.

이제 대부분의 Psychtoolbox MEX 파일은 자체 버전을 반환하는 내장 `'Version'` 명령을 제공합니다. 내장 버전 번호의 버전 문자열에는 `"build"`라는 네 번째 숫자 필드가 포함됩니다. 빌드 번호는 고유한 일련번호이며, 빌드 번호만 다른 MEX 파일들은 동일한 C 소스 파일에서 컴파일된 것입니다.

---

### 관련 항목 (See also)

`Screen('Version')`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/PsychtoolboxVersion.m`
