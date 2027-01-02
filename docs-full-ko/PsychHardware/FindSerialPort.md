# FindSerialPort — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/FindSerialPort
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [FindSerialPort — 연결된 시리얼 포트 장치 이름 자동 탐색](../../docs/PsychHardware/FindSerialPort.md)

---

##### > Psychtoolbox > PsychHardware

### 문법

```matlab
PortNumber = FindSerialPort([PortString][, forIOPort=1][, dontFail=0])
```

### 목적

특정 입력 문자열과 연관된 시리얼 포트 번호/이름을 찾습니다.

선택적 매개변수 `'PortString'`을 생략하면, 이 루틴은 내장된 기본 시리얼 포트 이름 목록을 사용하여 검색합니다. 그렇지 않으면 `'PortString'`과 일치하는 이름을 가진 시리얼 포트를 찾으려 시도합니다.

선택적 플래그 `'forIOPort'`는 더 이상 의미가 없어 무시되며, 오래된 코드와의 하위 호환성을 위해서만 존재합니다. 이 함수는 모든 운영체제와 실행 환경에서 동작하는 `IOPort` 시리얼 포트 드라이버와 함께 사용하기에 적합한 시리얼 포트 장치 문자열을 항상 `'PortNumber'`로 반환합니다.

기본적으로 이 함수는 일치하는 사용 가능한 포트를 찾지 못하거나 여러 개의 일치 항목이 발견되어 매핑이 모호한 경우 오류 메시지와 함께 실행을 중단합니다. 선택적 플래그 `'dontFail'`을 `1`로 설정하면 이러한 경우에도 오류 메시지 없이 계속 진행합니다. 즉, 일치하는 포트를 찾지 못하면 빈 배열 `[]`을 `PortNumber`로 반환하고, 일치하는 포트가 여러 개인 경우 가장 먼저 감지된 일치 포트를 반환합니다.

PR-650 계열 광도계(photometer)에서 이 함수를 사용하는 방법에 관한 흥미롭고 심층적인 주석은 이 파일의 소스 코드를 참고합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/FindSerialPort.m` ([GitHub에서 최신 버전 보기](https://raw.github.com/Psychtoolbox-3/Psychtoolbox-3/beta/Psychtoolbox/PsychHardware/FindSerialPort.m) | [변경 이력 보기](https://github.com/Psychtoolbox-3/Psychtoolbox-3/commits/beta/Psychtoolbox/PsychHardware/FindSerialPort.m))
