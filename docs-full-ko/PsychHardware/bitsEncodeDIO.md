# bitsEncodeDIO — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/bitsEncodeDIO
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [bitsEncodeDIO — 화면 프레임에 동기화된 DIO 쓰기 인코딩](../../docs/PsychHardware/bitsEncodeDIO.md)

---

##### > Psychtoolbox > PsychHardware > BitsPlusToolbox

```matlab
encodedDIOdata = bitsEncodeDIO(Mask, Data, Command, windowPtr, [setGammaTable])
```

화면 프레임에 동기화하여 DIO 쓰기를 수행하고자 할 때 사용합니다. 각 프레임마다 타이머 인터럽트를 동기화합니다.

- `'Mask'`: 정수여야 하는 DIO 마스크입니다.
- `'Data'`: 248개 원소로 구성된 정수 배열입니다.
- `'Command'`: 명령 코드입니다.
- `'windowPtr'`: `Screen('OpenWindow')`가 반환한 창 포인터입니다.
- `'setGammaTable'`: 선택적 값으로, `1`로 설정하면 비디오 카드 감마 테이블(gamma table)을 선형 함수로 설정하도록 지시합니다. `0`으로 설정하면 감마 테이블이 이미 선형이라고 가정합니다. 기본값은 `1`로 설정되어 있습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/BitsPlusToolbox/bitsEncodeDIO.m`
