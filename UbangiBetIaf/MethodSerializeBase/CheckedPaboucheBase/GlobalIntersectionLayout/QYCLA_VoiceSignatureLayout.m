
#import "QYCLA_VoiceSignatureLayout.h"

@implementation QYCLA_VoiceSignatureLayout

@synthesize qyParm_detailLayout = _qyParm_detailLayout;

- (void)qyFunc_setLayoutWithModel:(QYCLA_SettingBaseModel *)qyParm_baseModel {
    [super qyFunc_setLayoutWithModel:qyParm_baseModel];

    QYCLA_VoiceSignatureModel *signatureModel = (QYCLA_VoiceSignatureModel *)qyParm_baseModel;
    
    
        _qyParm_voice = [NSString stringWithFormat:@"%@″",signatureModel.duration];
        _qyParm_voiceSignature = signatureModel.voiceSignature;
       
        CGFloat voiceButtonH = kScaleWidth(24);
        CGFloat voiceButtonX = kScaleWidth(152);
        CGFloat voiceButtonY = (self.cellHeight - voiceButtonH) * 0.5;
        CGFloat voiceButtonW = kScaleWidth(150);
        _qyParm_voiceButtonLayout = CGRectMake(voiceButtonX, voiceButtonY, voiceButtonW, voiceButtonH);
        
        CGFloat voiceImageViewX = kScaleWidth(14);
        CGFloat voiceImageViewW = kScaleWidth(17);
        CGFloat voiceImageViewH = kScaleWidth(17);
        CGFloat voiceImageViewY = (voiceButtonH - voiceImageViewH) * 0.5;
        _qyParm_voiceImageViewLayout = CGRectMake(voiceImageViewX, voiceImageViewY, voiceImageViewW, voiceImageViewH);
        
        
        CGFloat voiceLabelY = 0;
        CGFloat voiceLabelW = [_qyParm_voice qyFunc_sizeWithFont:kGlobelRegularFont(13)].width;
        CGFloat voiceLabelX = voiceButtonW - voiceLabelW - kScaleWidth(14);
        CGFloat voiceLabelH = voiceButtonH;
        _qyParm_voiceLabelLayout = CGRectMake(voiceLabelX, voiceLabelY, voiceLabelW, voiceLabelH);
        
        
    
    
        
        CGFloat templeDetail = CELL_WIDTH;
        if (qyParm_baseModel.showArrow == YES) {
            templeDetail = CELL_WIDTH - kScaleWidth(39);
            templeDetail = CGRectGetMinX(self.qyParm_arrowLayout);
        }
        
    if (qyParm_baseModel.detail.isNotBlank) {
        
        self.qyParm_detailSize = [qyParm_baseModel.detail qyFunc_sizeWithFont:kGlobelMediumFont(12)];
        
        CGFloat detailW = self.qyParm_detailSize.width;
        CGFloat detailX = templeDetail - detailW - kMargin15;
        CGFloat detailY = 0;
        _qyParm_detailLayout = CGRectMake(detailX, detailY, detailW, self.cellHeight);
    } else {
        _qyParm_detailLayout = CGRectZero;
        self.qyParm_detailSize = CGSizeZero;
    }

        
    
    
    
    
}

@end
