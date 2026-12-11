typedef NS_ENUM(NSInteger, YZESetRoomMicStyleButtonType) {
    YZESetRoomMicStyleButtonSort,
    YZESetRoomMicStyleButtonFree
};

#import "QYCLA_SetRoomMicStyleView.h"
#import "QYCLA_CustomButton.h"
@interface QYCLA_SetRoomMicStyleView ()
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_sortButton;
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_freeButton;
@property (nonatomic, strong) UIButton *qyParm_selectButton;
@end

@implementation QYCLA_SetRoomMicStyleView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    self.titleLabel.text = @"上麦模式";
    
    QYCLA_CustomButton *qyParm_sortButton = [[QYCLA_CustomButton alloc] init];
    qyParm_sortButton.start = 0;
    qyParm_sortButton.margin = kScaleWidth(8);
    qyParm_sortButton.qyParm_customType = YZECustomTypeTitleRightImageLeftLeft;
    [qyParm_sortButton setTitle:@"排麦" forState:UIControlStateNormal];
    [qyParm_sortButton setTitleColor:kTitleColor666 forState:UIControlStateNormal];
    qyParm_sortButton.titleLabel.font = kGlobelRegularFont(14);
    qyParm_sortButton.tag = YZESetRoomMicStyleButtonSort;
    [qyParm_sortButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("set_room_select_yes")] forState:UIControlStateSelected];

    [qyParm_sortButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("set_room_select_no")] forState:UIControlStateNormal];

    [qyParm_sortButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_sortButton];
    self.qyParm_sortButton = qyParm_sortButton;
    
    QYCLA_CustomButton *qyParm_freeButton = [[QYCLA_CustomButton alloc] init];
    qyParm_freeButton.start = 0;
    qyParm_freeButton.margin = kScaleWidth(8);
    qyParm_freeButton.qyParm_customType = YZECustomTypeTitleRightImageLeftLeft;
    [qyParm_freeButton setTitle:@"自由麦" forState:UIControlStateNormal];
    [qyParm_freeButton setTitleColor:kTitleColor666 forState:UIControlStateNormal];
    qyParm_freeButton.titleLabel.font = kGlobelRegularFont(14);
    qyParm_freeButton.tag = YZESetRoomMicStyleButtonFree;
    [qyParm_freeButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("set_room_select_yes")] forState:UIControlStateSelected];

    [qyParm_freeButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("set_room_select_no")] forState:UIControlStateNormal];

    [qyParm_freeButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_freeButton];
    self.qyParm_freeButton = qyParm_freeButton;
    
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_RoomSettingModel *)model {
    
    if ([model.room_live_model isEqualToString:kHMD("free")]) {
        [self buttonClick:self.qyParm_freeButton];
    } else if ([model.room_live_model isEqualToString:kHMD("auth")]){
        [self buttonClick:self.qyParm_sortButton];
    }
}


- (void)buttonClick:(UIButton *)sender {
    
    if (sender == self.qyParm_selectButton) {
        return;
    }
    
    sender.selected = YES;
    self.qyParm_selectButton.selected = NO;
    self.qyParm_selectButton = sender;
    
    NSString *style;
    if (self.qyParm_selectButton.tag == YZESetRoomMicStyleButtonSort) {
        style = kHMD("auth");
    } else if (self.qyParm_selectButton.tag == YZESetRoomMicStyleButtonFree) {
        style = kHMD("free");
    }
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_roomMicStyleWithStyle:)]) {
        [self.delegate qyFunc_roomMicStyleWithStyle:style];
    }
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat sortButtonX = self.titleLabel.right;
    CGFloat sortButtonY = 0;
    CGFloat sortButtonW = kScaleWidth(75);
    CGFloat sortButtonH = self.height;
    self.qyParm_sortButton.frame = CGRectMake(sortButtonX, sortButtonY, sortButtonW, sortButtonH);
    
    
    CGFloat freeButtonX = self.qyParm_sortButton.right;
    CGFloat freeButtonY = 0;
    CGFloat freeButtonW = kScaleWidth(75);
    CGFloat freeButtonH = self.height;
    self.qyParm_freeButton.frame = CGRectMake(freeButtonX, freeButtonY, freeButtonW, freeButtonH);
}

@end
