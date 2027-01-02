# KbDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/KbDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [KbDemo — 키보드 폴링 입력 데모](../../docs/PsychDemos/KbDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
% KbDemo
```

사용자가 키를 눌렀을 때 이를 감지하는 방법을 보여 줍니다. `KbCheck`, `KbName`, `KbWait`, `GetChar`, `CharAvail`을 참고하십시오.

`KbXXX` 함수들은 저수준(low-level) 함수로 키보드의 상태를 직접 확인합니다. 반면 `GetChar`/`CharAvail` 인터페이스는 이벤트 큐(event queue)에서 문자를 꺼내 옵니다. `KbXXX` 함수의 장점은 촘촘한 반복문(tight loop) 안에서 대기하며 키를 기다릴 수 있는 경우 지연(lag)이 더 적다는 점입니다. 하지만 코드가 키보드 상태를 확인하는 사이 순간적으로 키가 눌렸다 떼어지면 이를 놓치게 됩니다.

`GetChar`/`CharAvail`의 장점은 비동기적으로(asynchronously) 사용할 수 있다는 점입니다. 즉, 문자가 입력되는 시점에 코드가 확인하고 있는지와 무관하게 운영체제가 문자를 받아 둡니다.

이 데모는 Keyspan Digital Media Remote([https://www.keyspan.com/products/usb/remote/](https://www.keyspan.com/products/usb/remote/))에서도 정상 동작합니다. 다만 Digital Media Remote는 반응이 느려(최대 교대 키 입력 속도 2 Hz) 반응 시간(reaction time) 측정에는 적합하지 않을 수 있습니다.

일반적으로 입력된 문자는 그대로 통과하여 포커스가 맞춰진 명령 창(command window)이나 편집 중인 파일에 나타납니다. 스크립트 시작 부분에서 `ListenChar(2);`를 호출하고 끝부분에서 `ListenChar(0);`을 호출하면 MATLAB이 입력 문자를 받지 않도록 막을 수 있습니다. 주의(Caution): 정상 종료 시는 물론 모든 오류 처리 루틴에서도 반드시 `ListenChar(0)`을 호출해야 합니다. 그렇지 않으면 MATLAB 키보드가 먹통 상태가 되어 MATLAB 창에 어떤 명령도 입력할 수 없게 됩니다! 이런 상황이 발생하면 `CTRL+C`를 누르면 키보드가 다시 활성화됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/KbDemo.m`
