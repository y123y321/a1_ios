
#import "QYCLA_SelectBaseCell.h"

@interface QYCLA_SelectBaseCell ()

@property (nonatomic, weak) UILabel *qyParm_selectLabel;

@end

@implementation QYCLA_SelectBaseCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        [self qyFunc_setUpCell];
    }
    return self;
}

- (void)qyFunc_setUpCell {
    
    
    
    UILabel *qyParm_selectLabel = [[UILabel alloc] init];
    qyParm_selectLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_selectLabel.font = kGlobelRegularFont(13);
    qyParm_selectLabel.layer.cornerRadius = self.height * 0.5;
    qyParm_selectLabel.layer.masksToBounds = YES;
    qyParm_selectLabel.layer.borderWidth = 1;
    [self.contentView addSubview:qyParm_selectLabel];
    self.qyParm_selectLabel = qyParm_selectLabel;
    
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_SelectBaseModel *)selectModel {
    
    self.qyParm_selectLabel.text = selectModel.title;
    
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
    
    if (selectModel.isSelect == YES) {
        self.qyParm_selectLabel.textColor = kColor(0xffffff);
        self.qyParm_selectLabel.backgroundColor = kThemeColor;
        self.qyParm_selectLabel.layer.borderColor = kThemeColor.CGColor;
    } else {
        self.qyParm_selectLabel.textColor = kTitleColor666;
        self.qyParm_selectLabel.backgroundColor = kColor(0xffffff);
        self.qyParm_selectLabel.layer.borderColor = kColor(0xcccccc).CGColor;
    }

}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_selectLabel.frame = self.bounds;
    
}


@end
