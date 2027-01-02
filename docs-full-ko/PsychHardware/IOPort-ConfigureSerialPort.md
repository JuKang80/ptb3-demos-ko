# IOPort('ConfigureSerialPort') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/IOPort-ConfigureSerialPort
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [IOPort('ConfigureSerialPort') — 열린 시리얼 포트 옵션 설정 및 변경](../../docs/PsychHardware/IOPort-ConfigureSerialPort.md)

---

##### Psychtoolbox > IOPort.{mex*} 하위 함수

```matlab
IOPort('ConfigureSerialPort', handle, configString);
```

`handle`로 지정한 시리얼 포트 장치를 설정(또는 재설정)합니다.

`configString` 문자열은 공백 등 구분자(delimiter)로 구분된 `paramName=paramValue` 쌍의 토큰들로 구성됩니다. 이를 통해 특정 시리얼 포트 매개변수 `paramName`에 특정 값 `paramValue`를 지정할 수 있습니다. 모든 매개변수가 모든 운영체제에서 지원되는 것은 아니며, 모든 설정에는 합리적인 기본값이 있습니다. 특정 운영체제에서 알지 못하는 설정은 무시됩니다.

사용 가능한 설정 항목은 `'OpenSerialPort'` 도움말을 참고하십시오.

### 관련 항목 (See also)

`OpenSerialPort`
