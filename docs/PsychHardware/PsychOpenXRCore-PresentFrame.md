# PsychOpenXRCore('PresentFrame') — 마지막 렌더링 프레임 제시

- 원문: https://psychtoolbox.org/docs/PsychOpenXRCore-PresentFrame
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[tPredictedOnset, tPredictedFutureOnset] = PsychOpenXRCore('PresentFrame', openxrPtr [, when=0]);`

마지막으로 렌더링한 프레임을 OpenXR 디스플레이 장치 `openxrPtr`에 제시해요.

새로 렌더링한 내용이 담긴 현재 2D 텍스처 집합을 텍스처 스왑체인에 커밋해 XR 런타임/컴포지터가 소비하게 하고, 컴포지터에 제시를 요청해요. 스왑체인은 앞으로 나아가 다음 사이클의 새 렌더 대상으로 쓰일 미사용 이미지 텍스처를 제공해요.

보통 이 함수를 직접 호출하지는 않고, Screen('Flip')이 적절한 순간에 자동으로 호출해요.

`when`을 제공하면 Screen('Flip', win, when)으로 제공되는 목표 제시 시간을 정의해요. 0이거나 생략하면 가능한 한 빨리 제시한다는 뜻이에요. 이런 즉시 제시의 가장 이른 가능 시점은 앞선 'PresentFrame' 호출의 `tPredictedFutureOnset` 시간이에요.

[역주] 원문에 "preceeding"이라고 적혀 있어요. "preceding"의 오타로 보여요.

## 반환값

- `tPredictedOnset`: 컴포지터에 따르면 방금 제출한 프레임의 예측 시작 시점으로, Screen('Flip') 반환값과 같아요. 0은 프레임 제시가 건너뛰어졌다는 뜻이고, -1은 제시 실패를 뜻해요.
- `tPredictedFutureOnset`: 컴포지터에 따르면 다음/미래에 제출할 프레임의 예측 최선 시작 시점이에요.
