# Screen('GetCapturedImage') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-GetCapturedImage
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('GetCapturedImage') — 비디오 캡처 프레임 가져오기](../../docs/Screen/GetCapturedImage.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[ texturePtr [capturetimestamp] [droppedcount] [average_intensityOrRawImageMatrix]]=Screen('GetCapturedImage', windowPtr, capturePtr [, waitForImage=1] [,oldTexture] [,specialmode] [,targetmemptr]);
```

창 `'windowPtr'`에서의 시각적 재생·표시를 위해 비디오 캡처 장치 `'capturePtr'`로부터 새 이미지를 가져오려고 시도하며, 성공적으로 완료되면 텍스처 핸들 `'texturePtr'`을 반환합니다. `'waitForImage'`를 `1`(기본값)로 설정하면 함수는 이미지를 사용할 수 있을 때까지 대기합니다. `0`으로 설정하면 새 이미지가 있는지 폴링(poll)만 수행합니다. 준비된 이미지가 없으면 `texturePtr`로 `0`을 반환하며, 캡처가 중지되어 더 이상 준비될 이미지가 없는 경우 `-1`을 반환합니다. 이미지의 합산 강도(summed intensity)나 타임스탬프만 얻으려면 `'waitForImage'`를 `2`로 설정합니다. `'waitForImage' = 3`은 `2`와 동일하게 동작하지만 블로킹(block)하지 않고 폴링만 수행합니다. 참고: 설정 `2`와 `3`은 텍스처를 반환하지 않으므로, 새 프레임의 도착 여부와 관계없이 반환되는 `'texturePtr'`은 항상 `0`입니다. 프레임 도착 여부를 확인하려면 `0`이 아닌 `summed_intensity` 등 다른 반환 인자를 확인해야 합니다.

`'waitForImage' = 4` 설정은 특수합니다. 이 설정은 블로킹하지도 않고 어떤 정보도 반환하지 않지만, 캡처 엔진이 계속 실행되도록 유지합니다. MATLAB 내부에서 캡처 프로세스 정보나 실제 비디오 데이터에 접근할 필요 없이 PTB가 백그라운드에서 비디오 영상을 하드디스크에 녹화하도록 하고 싶을 때 유용합니다. 이는 해당 작업을 수행하는 데 리소스를 가장 적게 소모하는 방법입니다.

`'oldTexture'`(지정된 경우)에는 이미 존재하는 텍스처의 핸들을 전달할 수 있습니다. 그러면 Psychtoolbox는 새 이미지를 위해 완전히 새로운 텍스처를 생성하는 대신, 기존 텍스처의 이전 이미지 내용을 새 이미지로 덮어써서 재사용합니다. 이 `'재활용 기능(recycling facility)'`을 사용하면 일부 저사양 그래픽 하드웨어에서 더 높은 캡처 프레임률과 더 낮은 지연 시간(latency)을 얻을 수 있습니다. `'oldTexture' = 0`을 전달하는 것은 이를 생략하는 것과 동일합니다.

선택적 인자 `'specialmode'`를 사용하면 텍스처에 대한 특수 처리를 요청할 수 있습니다. 현재 `specialmode = 1`은 PTB가 다른 포맷 대신 `GL_TEXTURE_2D` 텍스처를 사용하도록 요청합니다. 이는 실시간 이미지 블러링(realtime blurring)을 수행하려는 경우가 아니라면 효율이 떨어질 수 있습니다. `specialmode = 2`를 설정하면 선택적 반환값 `'average_intensityOrRawImageMatrix'`가 합산 픽셀 강도 대신 MATLAB 내부(예: Image Processing Toolbox)에서 직접 사용할 수 있는 캡처된 원본 이미지 데이터의 MATLAB `uint8` 또는 `uint16` 행렬을 반환합니다. `uint8` 행렬은 `0`–`255` 범위의 강도를 반환합니다. 고비트 심도(high bitdepth) 비디오 캡처용 `uint16` 행렬은 16비트 강도 값을 반환하며, 최상위 비트(16번째 비트)에 카메라 센서 데이터의 최상위 비트가 담깁니다. 즉, 16비트 미만의 정밀도를 반환하는 센서를 가진 카메라의 경우 `uint16` 반환값의 최하위 비트들은 모두 `0`으로 채워집니다. 예를 들어 12비트 센서는 최하위 4비트가 모두 `0`인 `uint16` 값을 반환합니다.

`'specialmode' = 4`로 설정하고 `'targetmemptr'`에 double로 인코딩된 메모리 포인터를 제공하면, PTB는 네 번째 반환 인자로 행렬을 반환하는 대신 해당 버퍼로 원본 이미지 데이터를 복사합니다. 버퍼의 크기는 충분해야 하며, 그렇지 않으면 MATLAB 또는 Octave가 비정상 종료(crash)합니다(전문가 전용!).

`'specialmode' == 8`은 고정밀 그리기를 요구하며, 그 의미에 대한 설명은 `Screen('MakeTexture')`의 `specialFlag == 2` 설정을 참고하십시오. `'specialMode' == 16`은 `GL_TEXTURE_2D` 텍스처에 대한 자동 밉맵(mipmap) 생성을 방지합니다. `'specialMode' == 32`는 `Screen('Close')` 호출로 해당 텍스처가 닫히지 않도록 방지합니다.

`'capturetimestamp'`에는 반환된 이미지가 캡처된 시스템 시각이 담깁니다. 이 타임스탬프는 Linux에서 `dc1394` 캡처 엔진을 사용하여 적합한 전문가용 IIDC 1394 FireWire 카메라로 캡처할 때 매우 정밀한 것으로 검증되었습니다. OS X에서도 마찬가지일 수 있으나 광범위하게 테스트되지는 않았습니다. 다른 운영체제, 캡처 엔진 또는 카메라를 사용하는 경우 이 타임스탬프는 정밀도를 알 수 없는 대략적인 근사치에 불과할 수 있습니다.

선택적 반환값 `'droppedcount'`에는 실시간 동기화를 유지하기 위해 또는 내부 버퍼 메모리 부족으로 인해 드롭(drop)되어야 했던 캡처 프레임 수가 담깁니다. `Screen('StartVideoCapture')`에서 `'dropFrames'` 플래그를 지정하지 않았다면, 대신 가져올 수 있는 대기 중인 버퍼 수(즉, 전달을 위해 큐에 쌓여 있는 추가 버퍼 수)를 보고합니다.

선택적 반환값 `'average_intensityOrRawImageMatrix'`에는 이미지의 모든 채널에 있는 모든 픽셀 강도 값의 평균(전반적인 밝기의 척도)이 담깁니다. 이 값은 `0.0`–`1.0` 범위로 정규화되며, 완전히 검은 이미지는 `0.0`을, 완전히 흰 포화 이미지는 `1.0`을 반환합니다. 계산에 추가 시간이 소요되므로 필요할 때만 이 값을 조회하십시오.

### 관련 항목 (See also)

[CloseVideoCapture](CloseVideoCapture.md), `StartVideoCapture`, `StopVideoCapture`, `GetCapturedImage`
