% DrawFormattedText2Demo
%
% 형식이 지정된 텍스트를 그리는 데모입니다. 텍스트를 세로 및/또는 가로로
% 정렬하고 가운데 맞추는 방법, 줄 바꿈을 넣는 방법, 텍스트를 변환하는 방법을
% 보여 줍니다.
%
% 아무 키나 누르면 서로 다른 데모 화면으로 넘어갑니다.
%
% 참고: PsychDemos, Screen DrawText?, DrawSomeTextDemo, DrawFormattedText2Demo

% 15-Sep-2016    dcn    Wrote it.
% 07-May-2017    mk     Demo per word bounding boxes.


try
    PsychDefaultSetup(1);   % PTB가 정상 동작하는지 확인하고 기본 설정을 수행합니다
    
    % 화면 번호가 가장 큰 디스플레이를 고르는 것은
    % 자극을 어디에 표시할지에 대한 가장 합리적인 추정입니다.
    screens=Screen('Screens');
    screenNumber=max(screens);

    % 기본 설정으로 창을 엽니다:
    PsychImaging('PrepareConfiguration');
    % 디버깅할 수 있도록 화면을 반투명하게 만듭니다.
    % PsychDebugWindowConfiguration;
    [w,wrect]=PsychImaging('OpenWindow', screenNumber, 128);
    
    % 이 환경 설정은 운영체제별 고품질 텍스트 렌더러를 선택합니다. 고품질
    % 렌더러가 모든 운영체제에서 기본값이므로 사실 필요는 없고, "안전한 쪽을
    % 택하자"는 의미의 설정에 가깝습니다. DrawFormattedText2는 _오직_ 이
    % 렌더러에서만 동작합니다. 따라서 렌더러를 불러오지 못하면(명령 창의
    % 경고 참고) 이 데모의 출력은 끔찍하게 보일 것입니다. 자세한 내용은
    % help DrawTextPlugin을 참고하세요.
    Screen('Preference', 'TextRenderer', 1);
    Screen('BlendFunction', w, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);   % 텍스트 렌더링에는 영향이 없고, 아래의 반투명 경계 상자에 사용됩니다
    Screen('Preference', 'TextAntiAliasing', 2);

    
    % 텍스트를 상자에 정렬하기
    [scrX,scrY] = RectCenter(wrect);
    rect = CenterRectOnPoint([0 0 300 300],scrX,scrY);
    Screen('FrameRect', w, 0, rect);
    DrawFormattedText2('top\ncenter','win',w,'sx','center','sy',scrY-150,'xalign','center','yalign','bottom','xlayout','center');
    DrawFormattedText2('top\nleft<color=ff0000>1','win',w,'sx',scrX-150,'sy',scrY-150,'xalign','right','yalign','bottom','xlayout','right');
    DrawFormattedText2('top\nleft<color=0.,1.,0.>2','win',w,'sx',scrX-150,'sy',scrY-150,'xalign', 'left','yalign','bottom');
    % 아래 호출은 새로운 baseColor를 설정합니다. 이는 이후 호출부터 기본 색상으로
    % 이어져야 하는 상태 값입니다
    DrawFormattedText2('center\n<b>inside','win',w,'sx','center','sy','center','xalign','center','yalign','center','xlayout','center','winRect',rect,'baseColor',[0 255 0]);
    DrawFormattedText2('bottom\n<i>left' ,'win',w,'sx',scrX-150,'sy',scrY+150,'xalign','right','yalign','top','xlayout','right');
    % 다음 호출은 base color를 검은색으로 되돌립니다
    DrawFormattedText2('bottom\n<u>right','win',w,'sx',scrX+150,'sy',scrY+150,'xalign', 'left','yalign','top','baseColor',0);

    Screen('Flip',w);
    KbStrokeWait;
    
    % 유니코드 텍스트입니다. 유니코드 텍스트를 그리는 방법은
    % DrawHighQualityUnicodeTextDemo를 참고하세요
    unicodetext = [26085, 26412, 35486, 60, 99, 111, 108, 111, 114, 62, ...
        12391, 12354, 12426, 12364, 12392, 12358, 12372, 12374, 12356, ...
        12414, 12375, 12383, 12290, 13, 10];
    [~,~,~,~,wbounds] = DrawFormattedText2([double('<size=40><font=-:lang=ja><color=ff0000>') unicodetext],'win',w,'sx','center','sy','center','xalign','center','yalign','center');
    % Screen('FrameRect', w, [255 255 0], wbounds.');
    
    Screen('Flip',w);
    KbStrokeWait;

    % 형식이 다양한 텍스트를 몇 줄 그리고, 캐시에서 변환을 적용해 다시 그립니다
    [~,~,bbox,cache,wbounds]=DrawFormattedText2('<font=Courier New><size=27>test\n<font=Times New Roman>scr<font><font>een<font> is\n<b><size=50>UGLY\n<size=12><b><u><i>Isn''t it?','win',w,'sx','center','sy','center','xalign','center','yalign','center');
    Screen('FrameRect', w, [255 0 0 100], bbox);
    % captbbox = bbox;
    Screen('FrameRect', w, [255 255 0], wbounds.');
    % 캐시와 sx 및/또는 sy만 지정해 호출하면 텍스트가 (sx,sy)만큼
    % 평행 이동합니다
    [~,~,bbox,~,wbounds]=DrawFormattedText2(cache,'sx', 300);
    Screen('FrameRect', w, [0 255 0], bbox);
    Screen('FrameRect', w, [255 255 0], wbounds.');
    [~,~,bbox,~,wbounds]=DrawFormattedText2(cache,'sx',-300,'transform',{'flip',1});
    Screen('FrameRect', w, [0 0 255], bbox);
    Screen('FrameRect', w, [255 255 0], wbounds.');
    [~,~,bbox,~,wbounds]=DrawFormattedText2(cache,'sy', 300,'transform',{'rotate',90});
    Screen('FrameRect', w, [0 255 255], bbox);
    Screen('FrameRect', w, [255 255 0], wbounds.');
    [~,~,bbox,~,wbounds]=DrawFormattedText2(cache,'sy',-300,'transform',{'scale',[2 1]});
    Screen('FrameRect', w, [255 0 255], bbox);
    Screen('FrameRect', w, [255 255 0], wbounds.');
    % 정렬 입력을 더 많이 지정해 호출하면 텍스트의 경계 상자가
    % 다시 배치됩니다:
    rect = [100 100 350 250];
    Screen('FrameRect', w, 0, rect);
    % 텍스트를 이 상자의 왼쪽 위에 배치합니다
    DrawFormattedText2(cache,'sx',0,'sy',0,'xalign','left','yalign','top','winRect',rect);
    % 다른 상자를 만들고 텍스트를 이 상자의 오른쪽 아래 옆에 배치합니다.
    % vspace는 다르게 지정합니다
    rect = wrect([3:4 3:4])-[650 350 300 100];
    Screen('FrameRect', w, [255 255 0], rect);
    DrawFormattedText2('simple\ntest\ntext','win',w,'sx','right','sy','bottom','xalign','left','yalign','bottom','winRect',rect,'vSpacing',1.5);
    
    Screen('Flip',w);
    % capt = Screen('GetImage', w, GrowRect(captbbox,20,20));
    KbStrokeWait;
    
    % 이전과 같지만, 이제 캐시된 Texture에 변환이 이미 적용되어 있습니다
    [~,~,bbox,cache,wbounds]=DrawFormattedText2('<font=Courier New><size=27><b>test\n<font=Times New Roman>scr<font><font>een<font> is\n<b><size=50>UGLY\n<size=12><b><u><i>Isn''t it?','win',w,'sx','center','sy','center','xalign','center','yalign','center','transform',{'rotate',-90});
    Screen('FrameRect', w, [255 0 0 100], bbox);
    % captbbox = bbox;
    Screen('FrameRect', w, [255 255 0], wbounds.');
    % 캐시와 sx 및/또는 sy만 지정해 호출하면 텍스트가 (sx,sy)만큼
    % 평행 이동합니다
    [~,~,bbox,~,wbounds]=DrawFormattedText2(cache,'sx', 300);
    Screen('FrameRect', w, [0 255 0], bbox);
    Screen('FrameRect', w, [255 255 0], wbounds.');
    [~,~,bbox,~,wbounds]=DrawFormattedText2(cache,'sx',-300,'transform',{'flip',1});
    Screen('FrameRect', w, [0 0 255], bbox);
    Screen('FrameRect', w, [255 255 0], wbounds.');
    
    Screen('Flip',w);
    % capt = Screen('GetImage', w, GrowRect(captbbox,20,20));
    KbStrokeWait;

    % 텍스트를 그린 다음 정확히 같은 위치에 180도 회전해서 다시 그립니다.
    % 경계 상자가 정확히 같아야 합니다
    [~,~,bbox1,c]=DrawFormattedText2('<size=40>t<i>e<size>x<i>t&\n<size=120>ajX\n<size=60>t<font=comic sans>estddd<color=ff0000>ddda<i>d','win',w,'sx','center','sy',200,'xalign','left','baseColor',0,'cacheMode',2);  % cachemode 2를 간단히 시험하는 중입니다. 성능상 권장되지 않습니다. 캐시 내용을 수동으로 바꾸려는 경우에만 사용하세요. 캐시 형식은 예고 없이 바뀔 수 있습니다
    [~,~,bbox2]  =DrawFormattedText2(c,'transform',{'rotate',180});
    % 이는 다음 호출과 동일합니다:
    % [~,~,bbox2]  =DrawFormattedText2(c,'transform',{'flip',3});
    Screen('FrameRect',w,[255 0 0 128],bbox1,3);
    Screen('FrameRect',w,[0 255 0 128],bbox2,3);
    fprintf('Both bounding boxes exactly the same? %d\n',isequal(bbox1,bbox2));

    [~,~,bbox1,c]=DrawFormattedText2('<size=40>t<i>e<size>x<i>t&\n<size=120>ajX\n<size=60>t<font=comic sans>estddd<color=ff0000>ddda<i>d','win',w,'sx','center','sy',200,'xalign','left','baseColor',0);
    [~,~,bbox2,~,wbounds]  =DrawFormattedText2(c,'transform',{'rotate',180});
    Screen('FrameRect',w,[255 0 0 128],bbox1,3);
    Screen('FrameRect',w,[0 255 0 128],bbox2,3);
    Screen('FrameRect', w, [255 255 0 128], GrowRect(wbounds, 2, 2)');

    Screen('Flip',w);
    KbStrokeWait;
    
    
    % 텍스트 파일을 읽습니다:
    fd = fopen([PsychtoolboxRoot 'Contents.m'], 'rt');
    if fd==-1
        error('Could not open Contents.m file in PTB root folder!');
    end
    t = fread(fd,inf,'*char').';
    fclose(fd);
    % 화면에 모두 출력합니다
    [~,~,~,~,wbounds] = DrawFormattedText2(t,'win',w,'sx','center','xalign','center','sy',150,'baseColor',0);
    Screen('FrameRect', w, [255 255 0 128], GrowRect(wbounds, 2, 2)');

    Screen('Flip',w);
    KbStrokeWait;
    
    % 이제 화면 위로 스크롤합니다. 먼저 화면 가운데에 전체 텍스트를 미리
    % 생성하고 캐시만 받습니다
    [~,~,bbox,cache]=DrawFormattedText2(t,'win',w,'sx','center','xalign','center','sy','center','baseColor',0,'cacheOnly',true);
    % 5초 동안 화면 위로 스크롤합니다
    frate = Screen('FrameRate',screenNumber);
    if frate == 0
        % 내장 디스플레이에서 프레임 레이트를 보고하지 않고 0을 반환하는
        % Mac의 문제를 처리합니다:
        frate = 60;
    end

    textHeight = RectHeight(bbox);
    step = textHeight/frate/5;
    
    tp=zeros(1, frate*5);
    for p=1:frate*5
        [~,~,bbox]=DrawFormattedText2(cache,'sy',-p*step);
        Screen('FrameRect', w, [255 0 0 128], bbox,2);

        tp(p) = Screen('Flip', w);

        if KbCheck
            break;
        end
    end
    tp = tp(1:p);
    fprintf('\nAverage redraw duration for scrolling in msecs: %f\n', 1000 * mean(diff(tp)));
    
    % 데모 끝부분에서 창을 닫습니다:
    sca;
catch me
    % 이 "catch" 블록은 위의 "try" 블록에서 오류가 발생하면 실행됩니다.
    % 무엇보다도, 열려 있는 온스크린 창을 여기서 닫아 줍니다.
    sca;
    rethrow(me)
end

% image(capt)
