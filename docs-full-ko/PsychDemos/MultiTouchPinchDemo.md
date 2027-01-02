# MultiTouchPinchDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MultiTouchPinchDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MultiTouchPinchDemo — 두 손가락 핀치 감지 데모](../../docs/PsychDemos/MultiTouchPinchDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
MultiTouchPinchDemo([dev][, screenId=max][, debug=0])
```

멀티터치 터치스크린을 위한 기본 데모입니다.

데모를 실행하십시오. `ESCape` 키를 누르거나 10회의 데모 시행을 완료하면 종료됩니다.

"두 손가락 핀치(two finger pinch)" 감지를 위한 간단한 코드 구현을 보여 줍니다. 데모는 임의의 위치에 선분(line segment)을 그리고, 사용자가 터치스크린에 두 손가락을 올려 손가락 사이로 선분을 "집어 모으기(squeeze)"를 기대합니다. 두 손가락이 충분히 가까워지고 선분이 두 손가락 사이에 놓이면 하나의 시행이 완료됩니다.

다음 게시글의 선 교차 과제(line-intersection task)에서 착안했습니다:
[https://psychtoolbox.discourse.group/t/help-with-multitouch/4953](https://psychtoolbox.discourse.group/t/help-with-multitouch/4953)

이 데모는 사용 가능한 첫 번째 터치스크린을 사용하려고 시도하며, 터치스크린이 없으면 사용 가능한 첫 번째 터치패드를 사용합니다. `'dev'` 장치 핸들을 전달해 특정 터치 장치를 직접 선택할 수도 있습니다. 터치패드를 사용하려면 보통 별도 설정이 필요합니다. 자세한 내용은 `help TouchInput`을 참고하십시오.

선택적 `'screenId'` 매개변수로 표시할 특정 화면(보통 터치스크린 디스플레이 표면의 `screenId`)을 지정할 수 있으며, 생략하면 기본값인 최대 `screenId`를 선택합니다.

이 데모는 현재 Linux + X11 디스플레이 시스템에서 동작하며, Linux + Wayland에서는 동작하지 않습니다. 또한 MS-Windows 10 이상에서도 동작합니다.

기능과 설정에 대한 배경 정보는 `help TouchInput`을 참고하십시오.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/MultiTouchPinchDemo.m`
