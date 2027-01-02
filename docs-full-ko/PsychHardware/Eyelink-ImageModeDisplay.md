# Eyelink('ImageModeDisplay') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-ImageModeDisplay
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('ImageModeDisplay') — 트래커 카메라 이미지 표시 처리](../../docs/PsychHardware/Eyelink-ImageModeDisplay.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
[result =] Eyelink('ImageModeDisplay')
```

EyeLink 카메라 이미지의 표시를 처리합니다. 이미징 모드(imaging mode)에 있는 동안 현재 카메라 이미지를 지속적으로 요청하여 화면에 표시합니다. 카메라 이름과 임계값(threshold) 설정도 함께 표시합니다. 피험자 PC 키보드에서 누른 키는 트래커로 전송되므로 실험자가 설정 과정에서 키보드를 사용할 수 있습니다. 트래커가 이미징 모드를 종료하거나 연결이 끊어지면 함수가 종료됩니다.

반환값: 정상이면 `0`, `TERMINATE_KEY`가 눌렸으면 `32767` (`0x7FFF`), 연결이 끊어졌으면 `-1`을 반환합니다.
