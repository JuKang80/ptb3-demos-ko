# OptiCAL — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/OptiCAL
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [OptiCAL — CRS OptiCAL 휘도계 인터페이스](../../docs/PsychHardware/OptiCAL.md)

---

##### > Psychtoolbox > PsychHardware

`OptiCAL` — CRS `OptiCAL` 휘도계(luminance meter) 장치를 위한 Psychtoolbox `IOPort` 인터페이스입니다.

### 사용법 (Usage)

```matlab
>> handle = OptiCAL('Open', port)
>> lum = OptiCAL('Read', handle)
>> OptiCAL('Close', handle)
>> OptiCAL('CloseAll')
```

### 입력 (Inputs)

- `command`: 문자열 `'Open'`, `'Read'`, `'Close'`, 또는 `'CloseAll'`
- `port`: 장치 문자열 (예: `'/dev/ttyS0'`)
- `handle`: `double` 형식의 핸들(handle)

### 출력 (Outputs)

- `handle`: `double` 형식의 핸들(handle)
- `lum`: 휘도 값 (단위: cd/m^2)

### 참고 (Note)

직렬 포트(serial port)에 대한 읽기 및 쓰기 권한이 필요합니다 (Ubuntu: 사용자를 `dialout` 그룹에 추가하십시오). USB-to-serial 어댑터에서는 아직 테스트되지 않았습니다.

### 참고 문헌 (References)

- [1] Haenel, V. (2010). Pure python interface to CRS `OptiCAL`. 2012년 10월 18일 확인: https://github.com/esc/pyoptical
- [2] Cambridge Research Systems. (1995). `OptiCAL` user's guide v4.02. 2012년 10월 18일 확인: https://support.crsltd.com/ics/support/DLRedirect.asp?fileID=63194
- [3] Cambridge Research Systems. (2009). `OptiCAL` user's guide v4.02 errata. 2012년 10월 18일 확인: https://support.crsltd.com/ics/support/DLRedirect.asp?fileID=63194

작성자: Andreas Widmann, University of Leipzig, 2012

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/OptiCAL.m` ([GitHub 최신 버전](https://raw.github.com/Psychtoolbox-3/Psychtoolbox-3/beta/Psychtoolbox/PsychHardware/OptiCAL.m) | [변경 이력](https://github.com/Psychtoolbox-3/Psychtoolbox-3/commits/beta/Psychtoolbox/PsychHardware/OptiCAL.m))
