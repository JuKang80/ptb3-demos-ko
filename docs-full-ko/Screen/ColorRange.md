# Screen('ColorRange') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-ColorRange
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('ColorRange') — 색상 값 범위와 클램핑 방식 설정](../../docs/Screen/ColorRange.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[oldmaximumvalue, oldclampcolors, oldapplyToDoubleInputMakeTexture] = Screen('ColorRange', windowPtr [, maximumvalue][, clampcolors][, applyToDoubleInputMakeTexture]);
```

창 `'windowPtr'` 또는 이에 연결된 오프스크린 창(Offscreen windows)에 그릴 때 PTB가 전달된 색상 값에 허용하는 최대 색상 성분 값을 설정하거나 반환합니다. `'maximumvalue'`는 허용되는 최대 색상 성분 값에 대한 선택적 새 설정입니다. PTB는 전달된 색상 성분(빨강, 초록, 파랑, 알파 또는 강도)의 값이 `0`에서 `maximumvalue` 범위 안에 있을 것으로 기대합니다. `0`은 최소 출력 강도로 매핑되고 `maximumvalue`는 최대 출력 강도로 매핑되며, 클램핑(clamping)이 활성화되어 있으면 `0`~`maximumvalue` 범위를 벗어난 값은 자동으로 `0` 또는 `maximumvalue`로 포화(클램핑)됩니다. 초기 상태에서는 색상 범위 클램핑이 활성화되어 있으며 `maximumvalue`의 기본값은 비디오 하드웨어가 표시할 수 있는 가장 큰 정수(예: 대부분의 일반 소비자용 그래픽 하드웨어에 탑재된 표준 색상 성분당 8비트 프레임버퍼의 경우 `255`)입니다.

`maximumvalue == 1.0`은 특별한 의미를 갖습니다. `maximumvalue`를 `1.0`으로 설정하면 PTB가 OpenGL의 네이티브 부동소수점 색상 범위인 `0.0`~`1.0`으로 색상 값을 전달할 수 있습니다. 여기에는 두 가지 장점이 있습니다. 첫째, 색상 값이 디스플레이 장치의 색 깊이에 독립적이므로 더 높은 해상도(비트 깊이)의 하드웨어에서 실행할 때 코드를 다시 작성할 필요가 없습니다. 둘째, PTB가 모든 색상 범위 재매핑(remapping) 연산을 건너뛸 수 있어 경우에 따라 그리기 속도가 크게 빨라질 수 있습니다.

`'clampcolors'`: 기본적으로 OpenGL은 색상을 `0`~`maximumvalue` 범위로 클램핑합니다. 음수 색상은 `0`으로, `maximumvalue`보다 큰 색상 값은 `maximumvalue`로 클램핑됩니다. 선택적 플래그 `'clampcolors'`를 `0`으로 설정하면, PTB는 비클램핑(unclamped) 색상을 지원하는 하드웨어에서 색상 클램핑을 비활성화합니다. 이를 통해 임의의 부동소수점 숫자(음수 포함)를 색상 값으로 전달할 수 있습니다. 이 기능은 특수 고동적 범위(HDR, high dynamic range) 디스플레이 장치와 함께 사용하거나 PTB의 이미지 처리 파이프라인에서 특정 이미지 처리 연산을 수행할 때 유용합니다. 하드웨어/운영체제가 셰이더는 지원하지만 비클램핑 색상은 지원하지 않는 경우, `Screen`은 하드웨어 기능 부족에도 불구하고 비클램핑 색상 처리를 가능하게 하기 위해 셰이더 기반 우회(workaround) 방식을 시도하며, 이 경우 약간의 성능 저하가 따릅니다. `'clampcolors'` 값을 `-1`로 설정하여 `Screen`이 항상 자체 비클램핑 색상 구현을 사용하도록 강제할 수도 있습니다. 일부 그래픽 하드웨어에서는 이 설정으로 그려지는 객체의 색상 처리 정밀도를 높일 수 있지만, 마찬가지로 약간의 속도 저하가 발생합니다.

주의(CAUTION): 이 함수로 온스크린 창의 색상 범위나 클램핑 설정을 변경하면, 그 변경 사항은 이 함수 호출 *이후에* 생성되는 텍스처와 오프스크린 창에만 영향을 미치며 이전에 생성된 것에는 적용되지 않습니다. 따라서 코드의 일관된 동작을 보장하기 위해 온스크린 창을 생성한 직후에 이 함수를 실행하는 것이 권장됩니다. `uint8` 배열로 제공되거나 비디오 캡처, 동영상 또는 `Screen('MakeTexture')` 등에서 온 텍스처의 색상 값은 이미 해당 색 깊이에 맞는 적절한 형식일 것으로 예상되므로 크기가 재조정(rescale)되지 않습니다. 다만 원한다면 `Screen('MakeTexture')` 명령의 선택적 플래그 `'floatprecision'`을 사용하여 이미지 행렬을 클램핑 없이 16 bpc 또는 32 bpc 부동소수점 색상 정밀도로 전달할 수 있습니다.

추가로, 선택적 매개변수 `'applyToDoubleInputMakeTexture'`를 `1`로 설정하면 MATLAB `double`형 행렬로 제공되는 일반 텍스처에도 `Screen('MakeTexture')`가 `'maximumvalue'` 설정을 적용하도록 강제할 수 있습니다. 이렇게 하면 `0`과 `'maximumvalue'` 사이의 `double` 값 입력 범위를 사용할 수 있어 코드 일관성이 높아지지만, 유효한 값의 범위는 여전히 해당 범위로 제한되며 그 범위가 256단계의 8비트로만 표현됩니다. 즉 `'clampcolors'` 설정에 대한 설명은 이러한 `uint8` 저정밀도 텍스처에는 적용되지 않습니다. 제약 없는 완전한 정밀도의 텍스처가 필요하다면 여전히 `'floatprecision'` 플래그를 적절히 설정해야 하며, 이러한 텍스처는 더 많은 메모리와 처리 리소스를 필요로 합니다.

### 관련 항목 (See also)

[OpenWindow](OpenWindow.md), `OpenOffscreenWindow`
