# bitsEncodeDIO — 화면 프레임에 동기화된 Bits+ DIO 쓰기 인코딩

> 📘 원문 번역본: [bitsEncodeDIO — 원문 충실 번역](../../docs-full-ko/PsychHardware/bitsEncodeDIO.md)

Cambridge Research Systems Bits+ 장치에서 각 화면 프레임의 타이머 인터럽트에 동기화해 디지털 입출력(DIO)을 출력할 T-Lock 인코딩 데이터 행렬을 생성하는 함수입니다.

## 자주 쓰는 예시

```matlab
dioMask = 255;
dioData = zeros(1, 248);
encodedDIOdata = bitsEncodeDIO(dioMask, dioData, 0, window, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `Mask` | 적용할 DIO 마스크(정수) | 필수 |
| `Data` | 248개 정수로 이루어진 DIO 출력 데이터 배열 | 필수 |
| `Command` | Bits+ DIO 제어 명령 코드 | 필수 |
| `windowPtr` | `Screen('OpenWindow')`가 반환한 온스크린 창 핸들 | 필수 |
| `setGammaTable` | `1`=선형 감마 테이블 자동 설정, `0`=이미 선형 감마라고 가정 | `1` |

## 주의할 점

- `setGammaTable=0`을 사용할 때는 비디오 카드 감마 테이블이 선형 상태여야 T-Lock 패킷 비트가 손상되지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/bitsEncodeDIO](https://psychtoolbox.org/docs/bitsEncodeDIO) · 확인: 2026-12-26 · 관련: [bitsGoggles](bitsGoggles.md), [BitsLutStereoDemo](BitsLutStereoDemo.md), [BitsPlusPlus](../PsychGLImageProcessing/BitsPlusPlus.md)</sub>
