
#import "QYCLA_VoiceSignatureCell.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_CZHAvRelationTool.h"
#import "QYCLA_CZHAudioPlayer.h"
@interface QYCLA_VoiceSignatureCell ()
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_voiceButton;
@property (nonatomic, weak) UIImageView *qyParm_voiceImageView;
@property (nonatomic, weak) UILabel *qyParm_voiceLabel;
@property (nonatomic, strong) QYCLA_VoiceSignatureLayout *layout;
@end

static NSString * const reuseId = @"QYCLA_VoiceSignatureCell";
@implementation QYCLA_VoiceSignatureCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_VoiceSignatureCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_VoiceSignatureCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}

- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    
    
    QYCLA_GradientButton *qyParm_voiceButton = [[QYCLA_GradientButton alloc] init];
    qyParm_voiceButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_voiceButton.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
    [qyParm_voiceButton addTarget:self action:@selector(qyFunc_playVoice) forControlEvents:UIControlEventTouchUpInside];
    [self.contentView addSubview:qyParm_voiceButton];
    self.qyParm_voiceButton = qyParm_voiceButton;
    
    UIImageView *qyParm_voiceImageView = [[UIImageView alloc] init];
    qyParm_voiceImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("voice_image")];

    [qyParm_voiceButton addSubview:qyParm_voiceImageView];
    self.qyParm_voiceImageView = qyParm_voiceImageView;
    
    UILabel *qyParm_voiceLabel = [[UILabel alloc] init];
    qyParm_voiceLabel.textColor = kColor(0xffffff);
    qyParm_voiceLabel.font = kGlobelRegularFont(13);
    [qyParm_voiceButton addSubview:qyParm_voiceLabel];
    self.qyParm_voiceLabel = qyParm_voiceLabel;
    
    
}

- (void)qyFunc_playVoice {
    
    if ([QYCLA_CZHAudioPlayer shareInstance].isPlaying == YES) {
        [self qyFunc_pause];
    } else {
        
        dispatch_async(dispatch_get_global_queue(0, 0), ^{
            
            kWeakObj(self);
            [QYCLA_CZHAvRelationTool czh_playAudioWithVoiceUrl:self.layout.qyParm_voiceSignature qyParm_finishPlayingHandler:^{
                kStrongObj(self);
                [self qyFunc_pause];
            }];
            
        });
    }
}

- (void)qyFunc_pause {
    
    [QYCLA_CZHAvRelationTool czh_stopAudio];
    
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_SettingBaseLayout *)layout {
    
    self.layout = (QYCLA_VoiceSignatureLayout *)layout;
    
    [super qyFunc_setCellDataWithLayout:layout];
    
    QYCLA_VoiceSignatureModel *signatureModel = (QYCLA_VoiceSignatureModel *)self.layout.qyParm_baseModel;

    if (signatureModel.voiceSignature.isNotBlank && signatureModel.duration.isNotBlank) {
        
        
        self.detailLabel.hidden = YES;
        self.qyParm_voiceButton.hidden = NO;
        self.qyParm_voiceImageView.hidden = NO;
        self.qyParm_voiceLabel.hidden = NO;
        
        self.qyParm_voiceLabel.text = self.layout.qyParm_voice;
        
    } else {
       
        self.detailLabel.hidden = NO;
        self.qyParm_voiceButton.hidden = YES;
        self.qyParm_voiceImageView.hidden = YES;
        self.qyParm_voiceLabel.hidden = YES;
    }
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_voiceButton.frame = self.layout.qyParm_voiceButtonLayout;
    [self.qyParm_voiceButton qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_voiceButton.height * 0.5];
    self.qyParm_voiceImageView.frame = self.layout.qyParm_voiceImageViewLayout;
    self.qyParm_voiceLabel.frame = self.layout.qyParm_voiceLabelLayout;
}


@end
