
typedef NS_ENUM(NSInteger, YZESetRoomHoneyStatusButtonType) {
    YZESetRoomHoneyStatusButtonOpen,
    YZESetRoomHoneyStatusButtonClose
};

#import "QYCLA_SetRoomHoneyStatusView.h"
#import "QYCLA_CustomButton.h"
@interface QYCLA_SetRoomHoneyStatusView ()
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_openButton;
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_closeButton;
@property (nonatomic, strong) UIButton *qyParm_selectButton;
@end

@implementation QYCLA_SetRoomHoneyStatusView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    self.titleLabel.text = @"甜心值";
    
    QYCLA_CustomButton *qyParm_openButton = [[QYCLA_CustomButton alloc] init];
    qyParm_openButton.start = 0;
    qyParm_openButton.margin = kScaleWidth(8);
    qyParm_openButton.qyParm_customType = YZECustomTypeTitleRightImageLeftLeft;
    [qyParm_openButton setTitle:@"开启" forState:UIControlStateNormal];
    [qyParm_openButton setTitleColor:kTitleColor666 forState:UIControlStateNormal];
    qyParm_openButton.titleLabel.font = kGlobelRegularFont(14);
    qyParm_openButton.tag = YZESetRoomHoneyStatusButtonOpen;
    [qyParm_openButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("set_room_select_yes")] forState:UIControlStateSelected];

    [qyParm_openButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("set_room_select_no")] forState:UIControlStateNormal];

    [qyParm_openButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_openButton];
    self.qyParm_openButton = qyParm_openButton;
    
    QYCLA_CustomButton *qyParm_closeButton = [[QYCLA_CustomButton alloc] init];
    qyParm_closeButton.start = 0;
    qyParm_closeButton.margin = kScaleWidth(8);
    qyParm_closeButton.qyParm_customType = YZECustomTypeTitleRightImageLeftLeft;
    [qyParm_closeButton setTitle:@"关闭" forState:UIControlStateNormal];
    [qyParm_closeButton setTitleColor:kTitleColor666 forState:UIControlStateNormal];
    qyParm_closeButton.titleLabel.font = kGlobelRegularFont(14);
    qyParm_closeButton.tag = YZESetRoomHoneyStatusButtonClose;
    [qyParm_closeButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("set_room_select_yes")] forState:UIControlStateSelected];

    [qyParm_closeButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("set_room_select_no")] forState:UIControlStateNormal];

    [qyParm_closeButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_closeButton];
    self.qyParm_closeButton = qyParm_closeButton;
    
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_RoomSettingModel *)model {
    
    if ([model.room_heart_stat_open_flg isEqualToString:@"Y"]) {




        [self buttonClick:self.qyParm_openButton];
    } else {
        [self buttonClick:self.qyParm_closeButton];
    }
}

- (void)buttonClick:(UIButton *)sender {
    
    if (sender == self.qyParm_selectButton) {
        return;
    }
    
    sender.selected = YES;
    self.qyParm_selectButton.selected = NO;
    self.qyParm_selectButton = sender;
    
    NSString *status;
    if (self.qyParm_selectButton.tag == YZESetRoomHoneyStatusButtonOpen) {
        status = @"Y";




    } else if (self.qyParm_selectButton.tag == YZESetRoomHoneyStatusButtonClose) {
        status = @"N";




    }
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_roomHoneyStatusWithStatus:)]) {
        [self.delegate qyFunc_roomHoneyStatusWithStatus:status];
    }
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat openButtonX = self.titleLabel.right;
    CGFloat openButtonY = 0;
    CGFloat openButtonW = kScaleWidth(75);
    CGFloat openButtonH = self.height;
    self.qyParm_openButton.frame = CGRectMake(openButtonX, openButtonY, openButtonW, openButtonH);
    
    
    CGFloat closeButtonX = self.qyParm_openButton.right;
    CGFloat closeButtonY = 0;
    CGFloat closeButtonW = kScaleWidth(75);
    CGFloat closeButtonH = self.height;
    self.qyParm_closeButton.frame = CGRectMake(closeButtonX, closeButtonY, closeButtonW, closeButtonH);
}


@end
