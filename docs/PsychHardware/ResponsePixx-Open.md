# ResponsePixx('Open') — ResponsePixx 반응 수집 초기화

DataPixx의 24비트 디지털 입력 포트를 ResponsePixx 버튼 입력 수신과 조명 구동용으로 설정하고 하드웨어 디바운싱을 활성화하는 명령입니다.

## 자주 쓰는 예시

```matlab
ResponsePixx('Open', 1000, 12e6, 5);  % 기본 5버튼, 최대 1,000개 전이 버퍼로 열기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `numSamples` | DataPixx 버퍼에 기록할 최대 버튼 전이 개수 | `1000` |
| `bufferBaseAddress` | DataPixx 내부 로깅 버퍼 메모리 시작 주소 | `12e6` |
| `nrButtons` | 스캔할 버튼 수(DataPixx 상위 16개 TTL 입력 기준 최대 `16`) | `5` |

## 주의할 점

- `'Open'`은 포트와 버퍼만 준비할 뿐 로깅을 시작하지 않으므로, 실제 수집 시작은 `'StartNow'` 또는 `'StartAtFlip'`, 중지는 `'StopNow'` 또는 `'StopAtFlip'`으로 수행합니다.

---
<sub>출처: [psychtoolbox.org/docs/ResponsePixx](https://psychtoolbox.org/docs/ResponsePixx) · 확인: 2026-12-25 · 관련: [ResponsePixx](ResponsePixx.md), [ResponsePixx('StartNow')](ResponsePixx-StartNow.md), [ResponsePixx('StartAtFlip')](ResponsePixx-StartAtFlip.md), [ResponsePixx('Close')](ResponsePixx-Close.md)</sub>
