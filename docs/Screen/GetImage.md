# Screen('GetImage') — 창·텍스처 화면을 이미지 행렬로 캡처

> 📘 원문 번역본: [Screen('GetImage') — 원문 충실 번역](../../docs-full-ko/Screen/GetImage.md)

온스크린 창, 오프스크린 창, 또는 텍스처의 픽셀을 MATLAB/Octave 이미지 행렬로 복사해 반환합니다. 기본값은 3채널 RGB 형식의 `uint8` 배열입니다.

## 자주 쓰는 예시

```matlab
screenImage = Screen('GetImage', window);                                % 현재 출력 중인 전면 버퍼 전체 캡처
roiImage = Screen('GetImage', window, captureRect, 'backBuffer', 0, 4);  % 백버퍼 일부를 4채널 RGBA uint8로 캡처
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 이미지를 읽어 올 온스크린 창, 오프스크린 창, 또는 텍스처 핸들 | 생략 불가 |
| `rect` | 복사할 사각형 하위 영역 (창 내부에 완전히 포함되어야 함) | 창 전체 |
| `bufferName` | 읽어 올 버퍼 이름 (`'frontBuffer'`, `'backBuffer'`, `'drawBuffer'`, 스테레오 버퍼 등; 오프스크린·텍스처에서는 무시) | `'frontBuffer'` |
| `floatprecision` | `0`: `uint8` 배열(`0`~`255`), `1`: `double` 행렬(일반 영상은 `0.0`~`1.0` 정규화) | `0` |
| `nrchannels` | 반환할 색상 채널 수 (`1`: Red/휘도, `2`: RG/LA, `3`: RGB, `4`: RGBA) | `3` |

주요 `bufferName`: `'frontBuffer'`(현재 디스플레이 출력), `'backBuffer'`(다음 `Flip` 뒤 표시될 영상), `'drawBuffer'`(이미징 파이프라인 후처리 전 백버퍼), 프레임 순차 스테레오용 `'frontLeftBuffer'`·`'frontRightBuffer'`·`'backLeftBuffer'`·`'backRightBuffer'`.

## 주의할 점

- 느린 복사 연산이며, `AsyncFlipBegin`으로 비동기 `Flip`이 대기 중인 온스크린 창에서는 호출할 수 없습니다. 이미징 파이프라인 활성 시 `'backBuffer'`는 `Flip`·`AsyncFlipBegin`·`DrawingFinished` 호출 뒤에 읽어야 최신 영상이 나옵니다.
- 기본 반환값은 `uint8`이므로 산술 연산 시 `double(screenImage) / 255`처럼 형변환해야 하며, `rect`가 창 영역을 벗어나면 오류로 중단됩니다.
- OpenGL-ES에서는 `'backBuffer'`·`'drawBuffer'` 외 버퍼와 `nrchannels = 2`를 지원하지 않으며, 디버깅용 `'aux0Buffer'`~`'aux3Buffer'`를 임의로 조회하면 크래시합니다. 자체 구현 프레임 순차 스테레오에서 전면 버퍼를 읽으면 좌·우 영상이 뒤바뀔 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-GetImage](https://psychtoolbox.org/docs/Screen-GetImage) · 확인: 2026-12-23 · 관련: [PutImage](PutImage.md), [CopyWindow](CopyWindow.md), [CreateMovie](CreateMovie.md), [FinalizeMovie](FinalizeMovie.md)</sub>
