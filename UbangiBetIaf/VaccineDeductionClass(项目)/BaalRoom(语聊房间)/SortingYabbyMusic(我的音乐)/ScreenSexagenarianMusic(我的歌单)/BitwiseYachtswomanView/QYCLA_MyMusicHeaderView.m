
#import "QYCLA_MyMusicHeaderView.h"

#import "QYCLA_CustomSlider.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_VoiceRoomMusicTool.h"
#import <MediaPlayer/MediaPlayer.h>
@interface QYCLA_MyMusicHeaderView ()
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UIButton *qyParm_sortButton;
@property (nonatomic, weak) UIButton *qyParm_playButton;
@property (nonatomic, weak) UIButton *qyParm_pauseButton;
@property (nonatomic, weak) UIButton *qyParm_nextButton;
@property (nonatomic, weak) UIButton *qyParm_volumeButton;
@property (nonatomic, weak) QYCLA_CustomSlider *qyParm_volumeSlider;

@property (nonatomic, weak) UIView *qyParm_musicView;
@property (nonatomic, weak) UILabel *qyParm_musicNameLabel;
@property (nonatomic, weak) UILabel *qyParm_currentProgressLabel;
@property (nonatomic, weak) UILabel *qyParm_totalProgressLabel;
@property (nonatomic, weak) QYCLA_CustomSlider *qyParm_progressSlider;
@end

@implementation QYCLA_MyMusicHeaderView

- (instancetype)init {
    
    if (self = [super init]) {
        
        [self qyFunc_setUpView];
        
        [self qyFunc_setData];
        
    }
    return self;
}

- (void)qyFunc_setUpView {

    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = kThemeAlphaColor( 0.64);
    [self addSubview:containerView];
    self.containerView = containerView;
    
    
    UIButton *qyParm_sortButton = [[UIButton alloc] init];
    [qyParm_sortButton addTarget:self action:@selector(qyFunc_musicSort) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_sortButton];
    self.qyParm_sortButton = qyParm_sortButton;
    
    UIButton *qyParm_playButton = [[UIButton alloc] init];
    [qyParm_playButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("my_music_play_big")] forState:UIControlStateNormal];

    [qyParm_playButton addTarget:self action:@selector(sweet_playMusic) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_playButton];
    self.qyParm_playButton = qyParm_playButton;
    
    UIButton *qyParm_pauseButton = [[UIButton alloc] init];
    [qyParm_pauseButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("my_music_pause_big")] forState:UIControlStateNormal];

    [qyParm_pauseButton addTarget:self action:@selector(sweet_pauseMusic) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_pauseButton];
    self.qyParm_pauseButton = qyParm_pauseButton;
    
    UIButton *qyParm_nextButton = [[UIButton alloc] init];
    [qyParm_nextButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("my_music_next")] forState:UIControlStateNormal];

    [qyParm_nextButton addTarget:self action:@selector(qyFunc_nextMusic) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_nextButton];
    self.qyParm_nextButton = qyParm_nextButton;
    
    UIButton *qyParm_volumeButton = [[UIButton alloc] init];
    [qyParm_volumeButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("my_music_volume_open")] forState:UIControlStateNormal];

    [qyParm_volumeButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("my_music_volume_close")] forState:UIControlStateSelected];

    [qyParm_volumeButton addTarget:self action:@selector(qyFunc_musicVolume) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_volumeButton];
    self.qyParm_volumeButton = qyParm_volumeButton;
    
    
    QYCLA_CustomSlider *qyParm_volumeSlider = [[QYCLA_CustomSlider alloc] init];
    qyParm_volumeSlider.maximumValue = 100.0;
    qyParm_volumeSlider.minimumValue = 0;
    [qyParm_volumeSlider setThumbImage:[QYCLA_Image qyFunc_imageNamed:kHMD("my_music_slider_white")] forState:UIControlStateNormal];

    


    
    
    qyParm_volumeSlider.minimumTrackTintColor = kColor(0xFFFFFF);
    qyParm_volumeSlider.maximumTrackTintColor = kRGBColor(0xffffff, 0.5);
    [qyParm_volumeSlider addTarget:self action:@selector(qyFunc_volumeChanged:) forControlEvents:UIControlEventValueChanged];
    [containerView addSubview:qyParm_volumeSlider];
    self.qyParm_volumeSlider = qyParm_volumeSlider;
    
    
    UIView *qyParm_musicView = [[UIView alloc] init];
    qyParm_musicView.backgroundColor = kColor(0xffffff);
    [self addSubview:qyParm_musicView];
    self.qyParm_musicView = qyParm_musicView;
    
    
    UILabel *qyParm_musicNameLabel = [[UILabel alloc] init];
    qyParm_musicNameLabel.textColor = kTitleColor222;
    qyParm_musicNameLabel.font = kGlobelRegularFont(17);
    [qyParm_musicView addSubview:qyParm_musicNameLabel];
    self.qyParm_musicNameLabel = qyParm_musicNameLabel;
    
    
    UILabel *qyParm_currentProgressLabel = [[UILabel alloc] init];
    qyParm_currentProgressLabel.textColor = kColor(0x9A999A);
    qyParm_currentProgressLabel.text = kHMD("00:00");

    qyParm_currentProgressLabel.font = kGlobelRegularFont(13);
    [qyParm_musicView addSubview:qyParm_currentProgressLabel];
    self.qyParm_currentProgressLabel = qyParm_currentProgressLabel;
    
    UILabel *qyParm_totalProgressLabel = [[UILabel alloc] init];
    qyParm_totalProgressLabel.textColor = kColor(0x9A999A);
    qyParm_totalProgressLabel.text = kHMD("00:00");

    qyParm_totalProgressLabel.textAlignment = NSTextAlignmentRight;
    qyParm_totalProgressLabel.font = kGlobelRegularFont(13);
    [qyParm_musicView addSubview:qyParm_totalProgressLabel];
    self.qyParm_totalProgressLabel = qyParm_totalProgressLabel;
    
    QYCLA_CustomSlider *qyParm_progressSlider = [[QYCLA_CustomSlider alloc] init];
    qyParm_progressSlider.maximumValue = 100.0;
    qyParm_progressSlider.minimumValue = 0;
    qyParm_progressSlider.value = 0;
    [qyParm_progressSlider setThumbImage:[QYCLA_Image qyFunc_imageNamed:kHMD("my_music_slider_purple")] forState:UIControlStateNormal];




    
    qyParm_progressSlider.minimumTrackTintColor = kColor(0xB38EFF);
    qyParm_progressSlider.maximumTrackTintColor = kRGBColor(0xB38EFF, 0.5);
    [qyParm_progressSlider addTarget:self action:@selector(qyFunc_progressChanged:) forControlEvents:UIControlEventValueChanged];
    [qyParm_progressSlider addTarget:self action:@selector(qyFunc_progressTouchDown:) forControlEvents:UIControlEventTouchDown];
    [qyParm_progressSlider addTarget:self action:@selector(qyFunc_progressTouchUp:) forControlEvents:UIControlEventTouchUpInside];
    [qyParm_musicView addSubview:qyParm_progressSlider];
    self.qyParm_progressSlider = qyParm_progressSlider;
    
    
    
}

- (void)qyFunc_updateMusicName:(NSString *)musicName {
    self.qyParm_musicNameLabel.text = musicName;
}

- (void)qyFunc_setData {
    
    QYCLA_MyMusicModel *musicModel = [QYCLA_UserDefaults qyFunc_getMusicModel];
    
    if (musicModel.sortType == YZEMyMusicSortRandom) {
        [self.qyParm_sortButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("my_music_sort_random")] forState:UIControlStateNormal];

    } else if (musicModel.sortType == YZEMyMusicSortSingle) {
        [self.qyParm_sortButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("my_music_sort_single")] forState:UIControlStateNormal];

    } else if (musicModel.sortType == YZEMyMusicSortCycle) {
        [self.qyParm_sortButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("my_music_sort_cycle")] forState:UIControlStateNormal];

    }

    self.qyParm_volumeSlider.value = musicModel.currentVolume;
    
    self.qyParm_volumeButton.selected = !musicModel.currentVolume;
    
    [self qyFunc_updateHeaderViewData];
}

- (void)qyFunc_updateHeaderViewData {
    
    if ([QYCLA_UserDefaults qyFunc_getMusicModel].status == YZEMyMusicPlaying) {
        self.qyParm_playButton.hidden = YES;
        self.qyParm_pauseButton.hidden = NO;
    } else  {
        self.qyParm_playButton.hidden = NO;
        self.qyParm_pauseButton.hidden = YES;
    }

    [self qyFunc_updateCurrentTime];
}

- (void)qyFunc_updateCurrentTime {
    
     NSInteger current = [[QYCLA_VoiceRoomMusicTool shareInstance].qyParm_musicPlayer currentProgress] / 1000;
    
    self.qyParm_currentProgressLabel.text = [NSString stringWithFormat:kHMD("%02ld:%02ld"), current / 60, current % 60];

    
    NSInteger qyParm_total = [[QYCLA_VoiceRoomMusicTool shareInstance].qyParm_musicPlayer totalDuration] / 1000 ;

    self.qyParm_totalProgressLabel.text = [NSString stringWithFormat:kHMD("%02ld:%02ld"), qyParm_total / 60, qyParm_total % 60];

    
    CGFloat progress = (current * 1.0 / qyParm_total) * self.qyParm_progressSlider.maximumValue;
    
    self.qyParm_progressSlider.value = progress;
    
}

- (void)extracted {
    [self qyFunc_setData];
}

- (void)qyFunc_musicSort {
    
    QYCLA_MyMusicModel *musicModel = [QYCLA_UserDefaults qyFunc_getMusicModel];
    
    if (musicModel.sortType == YZEMyMusicSortRandom) {
        musicModel.sortType = YZEMyMusicSortCycle;
    } else if (musicModel.sortType == YZEMyMusicSortSingle) {
        musicModel.sortType = YZEMyMusicSortRandom;
    } else if (musicModel.sortType == YZEMyMusicSortCycle) {
         musicModel.sortType = YZEMyMusicSortSingle;
    }
    [QYCLA_UserDefaults qyFunc_storeMusicModel:musicModel];
    
    [self extracted];
}

- (void)sweet_playMusic {
    
     QYCLA_MyMusicModel *musicModel = [QYCLA_UserDefaults qyFunc_getMusicModel];
    
    musicModel.status = YZEMyMusicPlaying;
    
    [QYCLA_UserDefaults qyFunc_storeMusicModel:musicModel];
    
    [self qyFunc_setData];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToPlayWithHeaderView:)]) {
        [self.delegate qyFunc_didTouchToPlayWithHeaderView:self];
    }
    
}
- (void)sweet_pauseMusic {

    
    QYCLA_MyMusicModel *musicModel = [QYCLA_UserDefaults qyFunc_getMusicModel];
    
    musicModel.status = YZEMyMusicPause;

    
    [QYCLA_UserDefaults qyFunc_storeMusicModel:musicModel];
    
    [self qyFunc_setData];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToPauseWithHeaderView:)]) {
        [self.delegate qyFunc_didTouchToPauseWithHeaderView:self];
    }
}

- (void)qyFunc_nextMusic {
    
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchNextWithHeaderView:)]) {
        [self.delegate qyFunc_didTouchNextWithHeaderView:self];
    }
    
    
}

- (void)qyFunc_musicVolume {
    
    QYCLA_MyMusicModel *musicModel = [QYCLA_UserDefaults qyFunc_getMusicModel];
    
    double volume = musicModel.currentVolume;
    
    self.qyParm_volumeButton.selected = !self.qyParm_volumeButton.isSelected;
    
    if (self.qyParm_volumeButton.isSelected == YES) {
        
        musicModel.currentVolume = 0;
        
        musicModel.lastVolume = volume;

    } else {
        
        musicModel.currentVolume = musicModel.lastVolume;
        
    }
    
    CGFloat progress = musicModel.currentVolume;
    
    self.qyParm_volumeSlider.value = progress;
    
    [QYCLA_UserDefaults qyFunc_storeMusicModel:musicModel];
   
    [[QYCLA_VoiceRoomMusicTool shareInstance].qyParm_musicPlayer setVolume:progress * 100];
    

    
}

- (void)qyFunc_volumeChanged:(UISlider *)sender {
    
    QYCLA_MyMusicModel *musicModel = [QYCLA_UserDefaults qyFunc_getMusicModel];
    
    musicModel.currentVolume = sender.value;
    
    [QYCLA_UserDefaults qyFunc_storeMusicModel:musicModel];

    self.qyParm_volumeButton.selected = sender.value <= 0;
    
    [[QYCLA_VoiceRoomMusicTool shareInstance].qyParm_musicPlayer setVolume:sender.value];
    
    kLog(@"音量--%f", sender.value);
}

- (void)qyFunc_progressTouchDown:(UISlider *)sender {
  
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchDownProgressWithHeaderView:)]) {
        [self.delegate qyFunc_didTouchDownProgressWithHeaderView:self];
    }
    
}

- (void)qyFunc_progressTouchUp:(UISlider *)sender {
 
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchUpProgressWithHeaderView:)]) {
        [self.delegate qyFunc_didTouchUpProgressWithHeaderView:self];
    }
}

- (void)qyFunc_progressChanged:(UISlider *)sender {

    NSInteger qyParm_total = [[QYCLA_VoiceRoomMusicTool shareInstance].qyParm_musicPlayer totalDuration];
    
    CGFloat progress = sender.value / sender.maximumValue;
    
    if (progress >= 1.0) {
        progress = 0.99;
    }
    
    int current = progress * qyParm_total;
    
    [[QYCLA_VoiceRoomMusicTool shareInstance].qyParm_musicPlayer seekTo:current callback:^(int errorCode) {
        
    }];
 
    [self qyFunc_updateCurrentTime];

    
}

- (UIImage *)qyFunc_resizableImage:(UIImage *)image {
    return [image resizableImageWithCapInsets:UIEdgeInsetsMake(image.size.height*0.5, image.size.width*0.5, image.size.height*0.5, image.size.width*0.5)];
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat containerViewX = kMargin16;
    CGFloat containerViewY = kScaleWidth(25);
    CGFloat containerViewW = self.width - containerViewX * 2;
    CGFloat containerViewH = kScaleWidth(64);
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    [self.containerView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];
    
    CGFloat sortButtonW = kScaleWidth(22);
    CGFloat sortButtonH = kScaleWidth(22);
    CGFloat sortButtonX = kMargin15;
    CGFloat sortButtonY = (self.containerView.height - sortButtonH) * 0.5;
    self.qyParm_sortButton.frame = CGRectMake(sortButtonX, sortButtonY, sortButtonW, sortButtonH);
    
    
    CGFloat playButtonW = kScaleWidth(36);
    CGFloat playButtonH = kScaleWidth(36);
    CGFloat playButtonX = kScaleWidth(49);
    CGFloat playButtonY = (self.containerView.height - playButtonH) * 0.5;
    self.qyParm_playButton.frame = CGRectMake(playButtonX, playButtonY, playButtonW, playButtonH);
    self.qyParm_pauseButton.frame = self.qyParm_playButton.frame;
    
    CGFloat nextButtonW = kScaleWidth(22);
    CGFloat nextButtonH = kScaleWidth(22);
    CGFloat nextButtonX = kScaleWidth(97);
    CGFloat nextButtonY = (self.containerView.height - nextButtonH) * 0.5;
    self.qyParm_nextButton.frame = CGRectMake(nextButtonX, nextButtonY, nextButtonW, nextButtonH);
    
    CGFloat volumeSliderW = kScaleWidth(150);
    CGFloat volumeSliderX = containerViewW - volumeSliderW - kScaleWidth(13);
    CGFloat volumeSliderH = kScaleWidth(12);
    CGFloat volumeSliderY = (containerViewH - volumeSliderH) * 0.5;
    self.qyParm_volumeSlider.frame = CGRectMake(volumeSliderX, volumeSliderY, volumeSliderW, volumeSliderH);
    
    CGFloat volumeButtonW = kScaleWidth(17);
    CGFloat volumeButtonH = kScaleWidth(17);
    CGFloat volumeButtonX = self.qyParm_volumeSlider.left - volumeButtonW - kScaleWidth(11);
    CGFloat volumeButtonY = (containerViewH - volumeButtonH) * 0.5;
    self.qyParm_volumeButton.frame = CGRectMake(volumeButtonX, volumeButtonY, volumeButtonW, volumeButtonH);
    
    
    CGFloat musicViewX = self.left;
    CGFloat musicViewW = self.width;
    CGFloat musicViewY = self.containerView.bottom + kScaleWidth(7.5);
    CGFloat musicViewH = kScaleWidth(65);
    self.qyParm_musicView.frame = CGRectMake(musicViewX, musicViewY, musicViewW, musicViewH);
    
    CGFloat musicNameLabelX = kMargin16;
    CGFloat musicNameLabelY = kScaleWidth(11.5);
    CGFloat musicNameLabelW = musicViewW;
    CGFloat musicNameLabelH = kScaleWidth(18);
    self.qyParm_musicNameLabel.frame = CGRectMake(musicNameLabelX, musicNameLabelY, musicNameLabelW, musicNameLabelH);
    
    CGFloat progressSliderW = kScaleWidth(206);
    CGFloat progressSliderX = (musicViewW - progressSliderW) * 0.5;
    CGFloat progressSliderY = self.qyParm_musicNameLabel.bottom + kScaleWidth(11);
    CGFloat progressSliderH = kScaleWidth(12);
    self.qyParm_progressSlider.frame = CGRectMake(progressSliderX, progressSliderY, progressSliderW, progressSliderH);
    
    
    CGFloat currentProgressLabelX = kMargin16;
    CGFloat currentProgressLabelY = self.qyParm_musicNameLabel.bottom + kScaleWidth(11);
    CGFloat currentProgressLabelW = progressSliderX - currentProgressLabelX;
    CGFloat currentProgressLabelH = kScaleWidth(13);
    self.qyParm_currentProgressLabel.frame = CGRectMake(currentProgressLabelX, currentProgressLabelY, currentProgressLabelW, currentProgressLabelH);
    
    CGFloat totalProgressLabelX = self.qyParm_progressSlider.right;
    CGFloat totalProgressLabelY = currentProgressLabelY;
    CGFloat totalProgressLabelW = self.width - totalProgressLabelX - currentProgressLabelX;
    CGFloat totalProgressLabelH = currentProgressLabelH;
    self.qyParm_totalProgressLabel.frame = CGRectMake(totalProgressLabelX, totalProgressLabelY, totalProgressLabelW, totalProgressLabelH);
}

@end
