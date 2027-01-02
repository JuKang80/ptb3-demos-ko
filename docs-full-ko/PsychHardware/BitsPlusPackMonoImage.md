# BitsPlusPackMonoImage — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/BitsPlusPackMonoImage
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [BitsPlusPackMonoImage — Bits++ Mono++용 14비트 단색 이미지 패킹](../../docs/PsychHardware/BitsPlusPackMonoImage.md)

---

##### > Psychtoolbox > PsychHardware > BitsPlusToolbox

```matlab
[theColorImage,reconNewWay,reconOldWay] = BitsPlusPackMonoImage(theMonoImage)
```

Mono++ 모드에서 Bits++ 장치는 빨간색(red) 채널과 초록색(green) 채널을 사용해 픽셀당 14비트의 실제 강도 해상도(true intensity resolution)를 제공합니다. 단색 이미지가 통과하도록 파란색(blue) 채널은 `0`으로 설정됩니다. 경험적으로 패킹은 왼쪽 정렬(left adjusted) 방식임을 확인했습니다. 즉, 14비트 입력의 상위 8비트(8 MSB)가 빨간색 채널에 들어가고, 하위 6비트(6 LSB)가 초록색 채널에 왼쪽 정렬되어 들어가며 나머지 두 비트는 `0`으로 설정됩니다.

이 루틴은 이 기능에 맞게 비트를 올바르게 패킹합니다.

### 변경 이력

- 11/17/03 dhb, ip: 최초 작성.
- 8/13/04 dhb: 데이터가 완전히 올바르게 패킹되지 않던 버그 수정.
- 2/26/07 mk: LSB 변환 버그 수정 — 모듈로(modulo) 연산 추가.
- 3/01/07 mk: MSB 변환 버그 수정 — `floor` 연산 추가.
- 3/04/07 dhb: 일부 디버깅 정보를 반환하고 원본 버전과 최신 버전을 비교할 수 있도록 수정.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/BitsPlusToolbox/BitsPlusPackMonoImage.m`
