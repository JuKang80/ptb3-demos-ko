# PsychEyelinkDispatchCallback — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychEyelinkDispatchCallback
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychEyelinkDispatchCallback — EyeLink Core Graphics 콜백 구현](../../docs/PsychHardware/PsychEyelinkDispatchCallback.md)

---

##### > Psychtoolbox > PsychHardware > EyelinkToolbox > EyelinkBasic

`PsychEyelinkDispatchCallback`은 EyeLink API의 EyeLink Core Graphics 부분을 구현합니다. API의 이 "Core Graphics" 부분은 API와 호스트 PC(Host PC)가 시선 추적(eye tracking) 절차를 제어하는 구간을 처리합니다. 여기에는 카메라 및 참가자 설정 중 카메라 이미지를 스트리밍하는 기능과, 캘리브레이션(calibration), 검증(validation), 드리프트 확인 및 보정(drift/check and correction) 루틴 중 참가자 화면의 지정된 위치에 타깃을 표시하는 기능이 포함됩니다. 또한 디스플레이 루틴에 연동되는 이러한 시각적 요소 처리에 더해, 이 대화형 절차를 안내하기 위해 실험자와 참가자에게 피드백 사운드를 재생하는 기능도 함께 구현합니다. 이러한 동작 모드에서는 이 구현체가 실행 중인 컴퓨터의 키보드에 입력된 키 누름을 호스트 PC로 전달하는 기능도 처리합니다. 이는 해당 동작 모드에서 호스트 PC와 디스플레이 PC가 동일하게 동작하도록 보장하기 위함입니다.

이 함수는 일반적으로 `Eyelink()` MEX 파일 내부에서 호출됩니다. 일반 사용자 코드에서는 EyeLink 기본값 구조체(`el`)를 전달하기 위해 한 번만 호출합니다. 이 과정은 `EyelinkInitDefaults.m` 파일 내부에서 처리되므로, 평소에는 사용자가 이 함수 호출을 직접 신경 쓸 필요가 없습니다. 다만 `el` 구조체의 설정을 변경한 경우에는 직접 다시 호출해야 할 수도 있습니다.

안구 이미지가 그려질 온스크린 창(onscreen window)을 지정하려면 `EyelinkInitDefaults`의 반환값을 인자로 전달해 호출하십시오. 예시는 다음과 같습니다.

```matlab
w = Screen('OpenWindow', ...);
el = EyelinkInitDefaults(w);
myEyelinkDispatchCallback(el);
```

실제로 이미지를 수신하고 화면에 표시하려면 이 함수를 EyeLink의 콜백으로 등록하십시오.

```matlab
if Eyelink('Initialize', 'myEyelinkDispatchCallback') ~= 0
    error('eyelink failed init')
end
result = Eyelink('StartSetup', 1) % 트래커를 이미지 전송이 가능한 모드로 전환
```

그런 다음 PTB 컴퓨터에서 `'return'` 키를 눌러야 합니다. 이 키 명령이 트래커 호스트로 전송되어 이미지 송신이 시작됩니다.

## 변경 이력 (History)

1. `3.2009` — `MemoryBuffer2TextureDemo.m`에서 파생됨 (MK).
2. `4.2009` — `EyelinkGetKey`를 사용하도록 업데이트 및 `eyelinktex` 지속성 크래시 수정 (edf).
3. `4.2009` — 코드 정리. 아직 상당히 알파 수준이지만 첫 번째 릴리스 준비 완료 (MK).
4. `6.2010` — 표준 동작을 복원하기 위해 일부 그리기 루틴 추가. 콜백 사용을 기본값으로 활성화. 사용자가 일반적으로 이 파일의 호출을 신경 쓸 필요 없음을 도움말에 명확히 기재 (fwc).
5. `7.2010` — 안내 문구 그리기, 안구 이미지+제목 그리기, 사운드 재생을 별도 함수로 분리.
6. `2.2010` — 십자선(cross hair) 지원 추가 및 버그 수정 (nj).
   `29.10.2018` — 캘리브레이션 타깃에서 `'DrawDots'` 제거. 일부 공백 수정.
7. `3.2020` — 이 함수의 문서를 정리하고, 두 가지 유형의 입체(stereoscopic) 캘리브레이션에 대한 추가 처리, 애니메이션 캘리브레이션 타깃용 동영상 파일 참조 기능, 오디오 피드백 재생 버그 수정을 추가함. 코드 가독성을 높이기 위해 이전에 코드가 추가된 위치의 기존 주석을 제거한 점에 대해 NJ에게 양해를 구함.
   `12.11.2025` — 중첩(nested) 헬퍼 함수는 특히 Vulkan과 같은 외부 디스플레이 백엔드(결과적으로 Apple Silicon Mac의 macOS 환경)에서 이미지 파이프라인의 심각한 오류를 일으킬 수 있으므로, 모든 중첩 헬퍼 함수를 비중첩(non-nested) 헬퍼 함수로 리팩터링함.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkBasic/PsychEyelinkDispatchCallback.m` ([GitHub 최신 버전](https://raw.github.com/Psychtoolbox-3/Psychtoolbox-3/beta/Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkBasic/PsychEyelinkDispatchCallback.m) | [변경 이력](https://github.com/Psychtoolbox-3/Psychtoolbox-3/commits/beta/Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkBasic/PsychEyelinkDispatchCallback.m))
