# Screen('GetCapturedImage') — 비디오 캡처 프레임 가져오기

> 📘 원문 번역본: [Screen('GetCapturedImage') — 원문 충실 번역](../../docs-full-ko/Screen/GetCapturedImage.md)

비디오 캡처 장치 `capturePtr`에서 새 프레임을 가져와 창 `windowPtr`에 표시할 텍스처 핸들 `texturePtr`을 반환합니다.

## 자주 쓰는 예시

```matlab
[frameTexture, captureTimestamp, droppedCount] = Screen('GetCapturedImage', window, capturePtr, 1);
frameTexture = Screen('GetCapturedImage', window, capturePtr, 0, frameTexture);  % 폴링 + 기존 텍스처 재활용
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 캡처한 이미지를 표시할 대상 창 핸들 | 생략 불가 |
| `capturePtr` | 이미지를 가져올 비디오 캡처 장치 핸들 | 생략 불가 |
| `waitForImage` | `1`: 새 프레임 대기, `0`: 폴링(없으면 `0`, 종료 시 `-1`), `2`/`3`: 텍스처 없이 강도·시각만 대기/폴링(`texturePtr=0`), `4`: 백그라운드 녹화 유지용 최소 부하 모드 | `1` |
| `oldTexture` | 새로 만들지 않고 덮어써 재활용할 기존 텍스처 핸들 (`0`은 생략과 동일) | 새 텍스처 생성 |
| `specialmode` | 특수 처리 모드 (`1`: `GL_TEXTURE_2D`, `2`: `uint8`/`uint16` 원시 행렬 반환, `4`: `targetmemptr` 직접 복사, `8`: 고정밀 그리기, `16`: 자동 밉맵 끔, `32`: 일괄 `Close` 방지) | 기본 텍스처 처리 |
| `targetmemptr` | `specialmode = 4`에서 원시 이미지 데이터를 직접 복사받을 `double` 인코딩 메모리 포인터 (전문가 전용) | 사용 안 함 |

반환값은 `[texturePtr, capturetimestamp, droppedcount, average_intensityOrRawImageMatrix]`이며, 4번째 반환값은 기본적으로 `0.0`~`1.0` 정규화 평균 픽셀 강도를, `specialmode = 2`일 때는 `uint8`(`0`~`255`) 또는 최상위 비트 정렬 `uint16` 원시 이미지 행렬을 반환합니다.

## 주의할 점

- `capturetimestamp`의 고정밀 정확도는 Linux + `dc1394` + 전문가용 IIDC 1394 FireWire 카메라 조합에서 검증되었으며, 그 외 OS·엔진·카메라에서는 대략적인 근사치일 수 있습니다.
- 4번째 반환값(평균 픽셀 강도 또는 원시 행렬)은 추가 연산 시간이 들므로 필요할 때만 요청하고, 저사양 GPU에서는 `oldTexture`를 넘겨 텍스처를 재활용합니다.
- `specialmode = 4`에서 `targetmemptr` 버퍼 크기가 부족하면 MATLAB/Octave가 즉시 크래시하며, `StartVideoCapture`에서 `dropframes`를 지정하지 않았을 때 `droppedcount`는 버려진 프레임 수가 아니라 대기 중인 큐 버퍼 수를 반환합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-GetCapturedImage](https://psychtoolbox.org/docs/Screen-GetCapturedImage) · 확인: 2026-12-24 · 관련: [OpenVideoCapture](OpenVideoCapture.md), [StartVideoCapture](StartVideoCapture.md), [StopVideoCapture](StopVideoCapture.md), [CloseVideoCapture](CloseVideoCapture.md)</sub>
