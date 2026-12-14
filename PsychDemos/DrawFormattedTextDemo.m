% DrawFormattedTextDemo
%
% 다양한 형식의 텍스트를 그리는 데모입니다. 텍스트를 세로 및/또는 가로로
% 가운데 정렬하는 방법, 줄 바꿈을 넣는 방법, 텍스트 경계 상자(bounding box)를
% 계산하는 방법을 보여 줍니다.
%
% 아무 키나 누르면 서로 다른 데모 화면으로 넘어갑니다.
%
% 참고: PsychDemos, Screen DrawText?, DrawSomeTextDemo

% 10/16/06    mk     Wrote it.

try
    % 화면 번호가 가장 큰 디스플레이를 고르는 것은
    % 자극을 어디에 표시할지에 대한 가장 합리적인 추정입니다.
    screens=Screen('Screens');
    screenNumber=max(screens);

    % 기본 설정으로 창을 엽니다:
    w=Screen('OpenWindow', screenNumber);

    % 사용할 텍스트 글꼴, 스타일, 크기를 지정합니다:
    Screen('TextFont',w, 'Courier New');
    Screen('TextSize',w, 14);
    Screen('TextStyle', w, 1+2);

    % 텍스트 파일을 읽습니다:
    fd = fopen([PsychtoolboxRoot 'Contents.m'], 'rt');
    if fd==-1
        error('Could not open Contents.m file in PTB root folder!');
    end
    
    mytext = '';
    tl = fgets(fd);
    lcount = 0;
    while lcount < 48
        mytext = [mytext tl]; %#ok<*AGROW>
        tl = fgets(fd);
        lcount = lcount + 1;
    end
    fclose(fd);
    mytext = [mytext char(10)];
    
    % 각 줄 앞에 있는 '% ' 기호를 제거합니다:
    mytext = strrep(mytext, '% ', '');
    mytext = strrep(mytext, '%', '');

    Screen('DrawText', w, 'Top-Left aligned, max 40 chars wide: Hit any key to continue.', 0, 0, [255, 0, 0, 255]);

    % mytext에는 텍스트 파일 앞 48줄의 내용이 들어 있습니다.
    % 이를 출력해 보겠습니다. (x,y)=(10,10)에서 시작하고 40자마다 줄을
    % 바꿉니다:
    [nx, ny, bbox] = DrawFormattedText(w, mytext, 10, 20, 0, 40);
    
    % 계산된 텍스트 경계 상자를 표시합니다:
    Screen('FrameRect', w, 0, bbox);

    Screen('Flip',w);
    KbStrokeWait;

    Screen('DrawText', w, 'Top-Left aligned, max 60 chars wide, justified: Hit any key to continue.', 0, 0, [255, 0, 0, 255]);
    [nx, ny, bbox] = DrawFormattedText(w, mytext, 'wrapat', 40, 0, 60);
    % 계산된 텍스트 경계 상자를 표시합니다:
    Screen('FrameRect', w, 0, bbox);

    Screen('Flip',w);
    KbStrokeWait;

    % 왼쪽·오른쪽 양끝 정렬(justify) 텍스트를 사용합니다. x 시작(왼쪽 경계) 위치는
    % 선택적 11번째 'winrect' 인자 [50 40 100 100]의 일부로 지정합니다. 'sx' 인자는
    % 'justifytomax'가 차지하고 있어 지정할 수 없기 때문입니다. 주어진 winrect에서는
    % 왼쪽 경계 값 50만 사용되고 나머지 right/bottom/top 값은 무시됩니다:
    [nx, ny, bbox] = DrawFormattedText(w, mytext, 'justifytomax', 40, 0, [], [], [], [], [], [50 40 100 100]);
    % 계산된 텍스트 경계 상자를 표시합니다:
    Screen('FrameRect', w, 0, bbox);

    Screen('DrawText', w, 'Left- and right justified, width unconstrained: Hit any key to continue.', nx, ny, [255, 0, 0, 255]);

    Screen('Flip',w);
    KbStrokeWait;

    % 텍스트를 다시 그립니다. 이번에는 줄 길이 제한이 없습니다.
    % 텍스트의 각 단어에 대한 개별 경계 상자도 요청합니다.
    [nx, ny, bbox, wordboxes] = DrawFormattedText(w, mytext, 10, 10, [0 0 255]);
    
    % 각 단어의 경계 상자를 조금 키워 선명하게 표시합니다:
    Screen('FrameRect', w, [0 255 0], GrowRect(wordboxes, 2, 2)');

    % 계산된 전체 텍스트 경계 상자를 표시합니다:
    Screen('FrameRect', w, 0, bbox);

    Screen('DrawText', w, 'Top-Left aligned, width unconstrained, per word bounding boxes: Hit any key to continue.', nx, ny, [255, 0, 0, 255]);
    Screen('Flip',w);
    KbStrokeWait;

    % 텍스트를 다시 그립니다. 이번에는 줄 길이 제한 없이 오른쪽 정렬하고,
    % 텍스트 방향을 오른쪽에서 왼쪽으로 반전합니다:
    [nx, ny, bbox] = DrawFormattedText(w, mytext, 'right', 10, 0, [], [], [], [], 1, bbox);
    
    % 계산된 텍스트 경계 상자를 표시합니다:
    Screen('FrameRect', w, 0, bbox);

    Screen('DrawText', w, 'Top-Right aligned, reversed text direction, width unconstrained: Hit any key to continue.', bbox(RectLeft), ny, [255, 0, 0, 255]);
    Screen('Flip',w);
    KbStrokeWait;
    
    [nx, ny, bbox] = DrawFormattedText(w, mytext, 'right', 10, 0, [], [], [], [], 0, bbox);
    
    % 계산된 텍스트 경계 상자를 표시합니다:
    Screen('FrameRect', w, 0, bbox);

    Screen('DrawText', w, 'Top-Right aligned, width unconstrained: Hit any key to continue.', bbox(RectLeft), ny, [255, 0, 0, 255]);
    Screen('Flip',w);
    KbStrokeWait;
    
    % 이제 가로와 세로 모두 가운데 정렬합니다:
    [nx, ny, bbox] = DrawFormattedText(w, mytext, 'center', 'center', 0);
    
    % 계산된 텍스트 경계 상자를 표시합니다:
    Screen('FrameRect', w, 0, bbox);

    Screen('DrawText', w, 'Centered: Hit any key to continue.', nx, ny, [255, 0, 0, 255]);
    Screen('Flip',w);
    KbStrokeWait;

    % 이제 세로 가운데 정렬합니다:
    [nx, ny, bbox] = DrawFormattedText(w, mytext, 10, 'center', 0);
    
    % 계산된 텍스트 경계 상자를 표시합니다:
    Screen('FrameRect', w, 0, bbox);

    Screen('DrawText', w, 'Vertically centered: Hit any key to continue.', nx, ny, [255, 0, 0, 255]);
    Screen('Flip',w);
    KbStrokeWait;

    Screen('TextSize',w, 22);    
    winHeight = RectHeight(Screen('Rect', w));
    longtext = ['\n\nTeleprompter test: Press any key to continue.\n\n' mytext];
    longtext = repmat(longtext, 1, 3);
    
    tp=zeros(1, 2*winHeight + 1);
    sc = 0;
    
    % 전체 텍스트의 'bbox' 경계 상자를 요청하며 한 번 렌더링합니다.
    % 이렇게 하면 클리핑(clipping)이 꺼지고 매우 느려지므로, 경계 상자를 얻기
    % 위해 한 번만 실행하고 이후에는 그 상자를 재사용합니다:
    [nx, ny, bbox] = DrawFormattedText(w, longtext, 10, 0, 0);
    Screen('FillRect', w, WhiteIndex(w));
    textHeight = RectHeight(bbox);
    
    for yp = winHeight:-1:-textHeight
        % 텍스트를 다시 그립니다. 이번에도 줄 길이 제한이 없습니다:
        [nx, ny] = DrawFormattedText(w, longtext, 10, yp, 0);
        Screen('FrameRect', w, 0, bbox);

        sc = sc + 1;
        tp(sc) = Screen('Flip', w);

        if KbCheck
            break;
        end
    end
    
    tp = tp(1:sc);
    fprintf('\nAverage redraw duration for scrolling in msecs: %f\n', 1000 * mean(diff(tp)));
    if 0
        close all;
        plot(1000 * diff(tp));
        title('Redraw duration per scroll frame [msecs]:');
    end
    
    % 데모 끝부분에서 창을 닫습니다:
    sca;
catch %#ok<*CTCH>
    % 이 "catch" 블록은 위의 "try" 블록에서 오류가 발생하면 실행됩니다.
    % 무엇보다도, 열려 있는 온스크린(on-screen) 창을 여기서 닫아 줍니다.
    sca;
    fclose('all');
    psychrethrow(psychlasterror);
end
