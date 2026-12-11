
#import "QYCLA_SystemBaseLayout.h"
#import "QYCLA_SystemBaseModel.h"
@implementation QYCLA_SystemBaseLayout

- (void)qyFunc_layoutWithModel:(QYCLA_SystemBaseModel *)qyParm_baseModel {
    self.qyParm_baseModel = qyParm_baseModel;
    
    _title = qyParm_baseModel.title;
    _content = qyParm_baseModel.content;
    
    CGFloat containerX = kScaleWidth(16);
    CGFloat containerW = kWidth - containerX * 2;
    CGFloat containerY = kScaleWidth(15);
    
    CGFloat titleX = kScaleWidth(15);
    CGFloat titleY = kScaleWidth(15);
    CGFloat titleW = containerW - titleX * 2;
    CGFloat qyParm_titleH = kScaleWidth(16);
    _qyParm_titleLayout = CGRectMake(titleX, titleY, titleW, qyParm_titleH);
    
    CGFloat timeX = titleX;
    CGFloat timeY = CGRectGetMaxY(_qyParm_titleLayout) + kScaleWidth(6);
    CGFloat timeW = titleW;
    CGFloat timeH = kScaleWidth(11);
    _qyParm_timeLayout = CGRectMake(timeX, timeY, timeW, timeH);
    
    
    CGFloat contentX = titleX;
    CGFloat contentY = CGRectGetMaxY(_qyParm_timeLayout) + kScaleWidth(8);
    CGFloat qyParm_contentW = titleW;
    
    NSMutableAttributedString *att = [QYCLA_YZEGlobalTool qyFunc_markString:_content color:kTitleColor999 font:kGlobelRegularFont(12)];
    YYTextLayout *layout2 = [YYTextLayout layoutWithContainer:[YYTextContainer containerWithSize:CGSizeMake(qyParm_contentW, MAXFLOAT)] text:att];

    _qyParm_contentLayout = CGRectMake(contentX, contentY, qyParm_contentW, layout2.textBoundingSize.height);

    CGFloat temple = CGRectGetMaxY(_qyParm_contentLayout) + kScaleWidth(8);
    
    if (qyParm_baseModel.baseType == YZEAppTargetOrganizationInvite) {
        
        CGFloat BUTTON_WIDTH = kScaleWidth(50);
        CGFloat BUTTON_HEIGHT  = kScaleWidth(25);
        
        if ([qyParm_baseModel.status isEqualToString:@"C"]) {




            
            CGFloat acceptButtonW = BUTTON_WIDTH;
            CGFloat acceptButtonH = BUTTON_HEIGHT;
            CGFloat acceptButtonX = containerW - kScaleWidth(16) - acceptButtonW;
            CGFloat acceptButtonY = temple;
            _qyParm_acceptButtonLayout = CGRectMake(acceptButtonX, acceptButtonY, acceptButtonW, acceptButtonH);
            
            CGFloat refuseButtonY = temple;
            CGFloat refuseButtonW = BUTTON_WIDTH;
            CGFloat refuseButtonH = BUTTON_HEIGHT;
            CGFloat refuseButtonX = acceptButtonX - refuseButtonW - kScaleWidth(15);
            _qyParm_refuseButtonLayout = CGRectMake(refuseButtonX, refuseButtonY, refuseButtonW, refuseButtonH);
            
        } else if ([qyParm_baseModel.status isEqualToString:@"Y"]) {




            
            CGFloat acceptButtonW = BUTTON_WIDTH;
            CGFloat acceptButtonH = BUTTON_HEIGHT;
            CGFloat acceptButtonX = containerW - kScaleWidth(16) - acceptButtonW;
            CGFloat acceptButtonY = temple;
            _qyParm_acceptButtonLayout = CGRectMake(acceptButtonX, acceptButtonY, acceptButtonW, acceptButtonH);
            
            _qyParm_refuseButtonLayout = CGRectZero;
            
        } else if ([qyParm_baseModel.status isEqualToString:@"N"]) {




                   
 
            _qyParm_acceptButtonLayout = CGRectZero;
            
            CGFloat acceptButtonW = BUTTON_WIDTH;
            CGFloat acceptButtonH = BUTTON_HEIGHT;
            CGFloat acceptButtonX = containerW - kScaleWidth(16) - acceptButtonW;
            CGFloat acceptButtonY = temple;
            _qyParm_refuseButtonLayout = CGRectMake(acceptButtonX, acceptButtonY, acceptButtonW, acceptButtonH);
          
        } else if ([qyParm_baseModel.status isEqualToString:@"0"]) {




              
            CGFloat acceptButtonW = BUTTON_WIDTH;
            CGFloat acceptButtonH = BUTTON_HEIGHT;
            CGFloat acceptButtonX = containerW - kScaleWidth(16) - acceptButtonW;
            CGFloat acceptButtonY = temple;
            _qyParm_acceptButtonLayout = CGRectMake(acceptButtonX, acceptButtonY, acceptButtonW, acceptButtonH);
            
            _qyParm_refuseButtonLayout = CGRectZero;
            
        }
        
        temple += (kScaleWidth(13) + BUTTON_HEIGHT);
        
    } else {
        temple += kScaleWidth(8);
    }
    
    
    CGFloat containerH = temple;
    _qyParm_containerLayout = CGRectMake(containerX, containerY, containerW, containerH);

    
    _cellHeight = CGRectGetMaxY(_qyParm_containerLayout);
    if (_qyParm_baseModel.jsonArr.count > 0) {
        __block NSInteger indexH = kScaleWidth(55);;
        [_qyParm_baseModel.jsonArr enumerateObjectsUsingBlock:^(XZSystemModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            if ([obj.show_type isEqualToString:kHMD("image")]) {

                indexH += kScaleWidth(90);
            } else if ([obj.show_type isEqualToString:kHMD("word")]) {

                indexH += kScaleWidth(50);
            }
        }];
        _cellHeight = indexH;
    }
}


@end
