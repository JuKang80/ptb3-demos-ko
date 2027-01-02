# FORPWait — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/FORPWait
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [FORPWait — fORP 버튼 누름을 지정 시간 동안 대기](../../docs/PsychHardware/FORPWait.md)

---

##### > Psychtoolbox > PsychHardware > FORP

`FORPWait`는 지정된 시간 동안 FORP 장치(HH-5-CYL에서 테스트됨)의 버튼이 눌리는지 확인하며, 버튼이 눌리거나 지정된 시간이 경과하면 반환합니다.

### 사용법

```matlab
[KeyPressed, EventTime] = FORPWait([Seconds])
```

### 인자

- `Seconds`: 버튼 입력을 확인할 최대 시간(초 단위). 지정하지 않으면 기본값은 무한 대기(`'wait forever'`)입니다.

눌린 버튼의 키 코드(`KeyPressed`)와 상태 확인 시각(`EventTime`)을 반환합니다.

- `KeyPressed`: 눌린 버튼의 `KeyCode`. 버튼 입력 없이 대기 시간이 만료되면 빈 값을 반환합니다.
- `EventTime`: `GetSecs`가 반환하는 키 입력 시각.

### 중요 참고 사항

Current-Designs FORP 장치(HH-5-CYL)는 제조사(manufacturer)나 제품명(product) 값을 반환하지 않으므로, HH-5-CYL에 대해 `PsychHID('Devices')`가 반환하는 `VendorID`를 사용했습니다(현재로서는 이 `VendorID`가 고유한 값인지 확실히 알지 못합니다).
해결해야 했던 또 다른 문제는 `'GetReport'` 사용 시 발생하는 버그로 보이는 현상이었습니다. 다른 장치에서 `'GetReport'`를 호출하기 전에 `'ReceiveReportsStop'`을 호출하여 현재 장치의 콜백 핸들러(Callbackhandler)를 닫아야 했습니다.
이러한 문제를 더 잘 해결할 수 있는 조언이 있다면 아래 연락처로 편하게 알려 주시기 바랍니다.

```text
Florian Stendel
Visual Processing Lab
Universitaets - Augenklinik Magdeburg
Leipziger Strasse 44
39120 Magdeburg
Tel:    0049 (0)391 67 21723
Email:  vincentdhs@gmx.de
```

### 변경 이력

- 09/10/06 fs: 최초 작성.
- 19/10/06 fs: Mario Kleiner가 제안한 추가 개선 사항 반영.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/FORP/FORPWait.m`
