# FORPCheck — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/FORPCheck
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [FORPCheck — fORP 버튼 눌림 상태 즉시 확인](../../docs/PsychHardware/FORPCheck.md)

---

##### > Psychtoolbox > PsychHardware > FORP

`FORPCheck`는 FORP 장치(HH-5-CYL)의 버튼이 눌려 있는지 확인합니다.

### 사용법

```matlab
[KeyPressed, EventTime] = FORPCheck()
```

눌린 버튼의 키 이름(`KeyPressed`)과 상태 확인 시각(`EventTime`)을 반환합니다.

- `KeyPressed`: 눌린 버튼의 키 이름. 아무 버튼도 눌리지 않았으면 빈 문자열을 반환합니다.
- `EventTime`: `GetSecs`가 반환하는 키 입력 확인 시각.

### 중요 참고 사항

`FORPWait`를 참고합니다.

각 장치를 하나씩 순회하는 과정은 상당한 시간이 걸릴 수 있습니다. 확인해야 할 장치 수를 줄이도록 불필요한 장치는 모두 연결을 해제해 두는 것을 권장합니다. 이러한 문제를 더 잘 해결할 수 있는 조언이 있다면 아래 연락처로 편하게 알려 주시기 바랍니다.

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

- 10/10/06 fs: 최초 작성.
- 10/16/06 mk: 장치 인덱스 캐싱 추가.
- 10/17/06 fs: 일부 구조 개편 및 테스트 수행.
- 02/08/07 mk: 유효한 장치 목록에 새 벤더 ID `6171` 추가.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/FORP/FORPCheck.m`
