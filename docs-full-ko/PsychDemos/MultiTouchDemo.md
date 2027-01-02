# MultiTouchDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MultiTouchDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MultiTouchDemo — 멀티터치 터치스크린 고급 데모](../../docs/PsychDemos/MultiTouchDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
MultiTouchDemo([dev][, screenId=max][, verbose=0])
```

멀티터치 터치스크린을 위한 고급 데모입니다.

데모를 실행하십시오. `ESCape` 키를 누르면 종료됩니다. 화면을 터치하면 알록달록한 도형들(colorful happy blobs)이 생겨나는 모습을 볼 수 있습니다 :)

이 데모는 사용 가능한 첫 번째 터치스크린을 사용하려고 시도하며, 터치스크린이 없으면 사용 가능한 첫 번째 터치패드를 사용합니다. `'dev'` 장치 핸들을 전달해 특정 터치 장치를 직접 선택할 수도 있습니다. 터치패드를 사용하려면 보통 별도 설정이 필요합니다. 자세한 내용은 `help TouchInput`을 참고하십시오.

선택적 `'screenId'` 매개변수로 표시할 특정 화면(보통 터치스크린 디스플레이 표면의 `screenId`)을 지정할 수 있으며, 생략하면 기본값인 최대 `screenId`를 선택합니다.

`'verbose'`를 `1`로 설정하면 각 터치 지점에 대해 얻을 수 있는 모든 정보가 터치 지점 근처에 표시됩니다. 이처럼 많은 텍스트를 그리는 작업은 매우 느리므로 데모가 터치 지점을 매우 느리게만 갱신합니다!

이 데모는 터치와 그 위치, 타이밍을 추적하고 표시할 뿐 아니라 접촉 영역의 모양(shape of the contact) 정보도 활용해 그려지는 사각형의 종횡비(aspect ratio)로 시각화합니다. 또한 접촉의 방향(orientation) 정보를 얻어 그에 맞게 그리려고 시도하며, 터치 압력(touch pressure) 정보를 얻거나 추정해 사각형의 밝기(brightness)를 조절합니다. 이 데모에서 사용하지는 않았지만 터치 표면이 정보를 제공한다면 손가락이나 도구가 터치 표면 위에 떠 있는 거리(hover distance) 속성도 사용할 수 있습니다.

이 데모는 현재 Linux + X11 디스플레이 시스템에서 동작하며, Linux + Wayland에서는 동작하지 않습니다. 또한 MS-Windows 10 이상에서도 동작합니다.

기능과 설정에 대한 배경 정보는 `help TouchInput`을 참고하십시오.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/MultiTouchDemo.m`
