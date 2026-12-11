
#import "QYCLA_MyDecorationDetailCell.h"
#import "QYCLA_MyDecorationDetailModel.h"
@interface QYCLA_MyDecorationDetailCell ()
@property (nonatomic, weak) UILabel *qyParm_leftTimeLabel;
@end

@implementation QYCLA_MyDecorationDetailCell

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    UILabel *qyParm_leftTimeLabel = [[UILabel alloc] init];
    qyParm_leftTimeLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_leftTimeLabel.textColor = kThemeColor2;
    qyParm_leftTimeLabel.font = kGlobelRegularFont(12);
    [self.containerView addSubview:qyParm_leftTimeLabel];
    self.qyParm_leftTimeLabel = qyParm_leftTimeLabel;
}


- (void)qyFunc_setCellDataWithModel:(QYCLA_DecorationBaseModel *)model {
    [super qyFunc_setCellDataWithModel:model];
    
    QYCLA_MyDecorationDetailModel *qyParm_detailModel = (QYCLA_MyDecorationDetailModel *)model;
    
    if ([qyParm_detailModel.expire_flg isEqualToString:@"N"]) {




        
        if ([qyParm_detailModel.ornament_effective_day integerValue] < 0) {
            self.qyParm_leftTimeLabel.text = qyParm_detailModel.show_time;
        } else {
           self.qyParm_leftTimeLabel.text = [NSString stringWithFormat:@"%@后到期", qyParm_detailModel.show_time];
        }
        
        self.qyParm_leftTimeLabel.textColor = kThemeColor2;
    } else {
        self.qyParm_leftTimeLabel.text = [NSString stringWithFormat:@"%@", qyParm_detailModel.show_time];
        self.qyParm_leftTimeLabel.textColor = kTitleColor999;
    }
    
    
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
   
    CGFloat nameLabelH = kScaleWidth(15);
    CGFloat marginH = kScaleWidth(7);
    CGFloat leftTimeH = kScaleWidth(14);
   
    

    CGFloat nameLabelX = 0;
    CGFloat nameLabelY = self.iconImageView.bottom + (self.containerView.height - self.iconImageView.height - nameLabelH - marginH - leftTimeH) * 0.5;
    CGFloat nameLabelW = self.containerView.width - nameLabelX * 2;
    self.qyParm_nameLabel.frame = CGRectMake(nameLabelX, nameLabelY, nameLabelW, nameLabelH);
    
    
   
    CGFloat leftTimeY = self.qyParm_nameLabel.bottom + marginH;
    CGFloat leftTimeX = 0;
    CGFloat leftTimeW = self.containerView.width - leftTimeX * 2;
    
    self.qyParm_leftTimeLabel.frame = CGRectMake(leftTimeX, leftTimeY, leftTimeW, leftTimeH);
    
}

@end
