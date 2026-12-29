# Screen('StopVideoCapture') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-StopVideoCapture
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('StopVideoCapture') — 비디오 캡처 중지](../../docs/Screen/StopVideoCapture.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
droppedframes = Screen('StopVideoCapture', capturePtr [, discardFrames=1]);
```

`'capturePtr'`로 지정된 비디오 캡처 장치를 중지합니다. 이 함수는 실시간 동기화를 유지하기 위해 또는 내부 버퍼 공간이 부족하여 내부 버퍼에서 버려야 했던 캡처 프레임의 개수를 반환합니다.

선택적 `'discardFrames'` 플래그를 `0`으로 설정하면, 캡처되었지만 아직 가져오지 않은 비디오 이미지가 삭제되지 않습니다. 대신 다음번 `'StartVideoCapture'`가 호출될 때까지 유지됩니다. 이를 통해 캡처가 중지된 뒤에도 해당 프레임들을 가져올 수 있습니다. 기본적으로 캡처를 중지할 때 대기 중인 모든 프레임은 삭제됩니다(`discardFrames == 1`).

### 관련 항목 (See also)

[CloseVideoCapture](CloseVideoCapture.md), [StartVideoCapture](StartVideoCapture.md), [StopVideoCapture](StopVideoCapture.md), [GetCapturedImage](GetCapturedImage.md)
