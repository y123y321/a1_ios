
typedef NS_ENUM(NSInteger, YZESetRoomNeedCodeButtonType) {
    YZESetRoomNeedCodeButtonOpen,
    YZESetRoomNeedCodeButtonEncrypt
};

#import "QYCLA_SetRoomNeedCodeView.h"
#import "QYCLA_CustomButton.h"
@interface QYCLA_SetRoomNeedCodeView ()
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_openButton;
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_encryptButton;
@property (nonatomic, strong) UIButton *qyParm_selectButton;
@end

@implementation QYCLA_SetRoomNeedCodeView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    self.titleLabel.text = @"房间密码";
    
    QYCLA_CustomButton *qyParm_openButton = [[QYCLA_CustomButton alloc] init];
    qyParm_openButton.start = 0;
    qyParm_openButton.margin = kScaleWidth(8);
    qyParm_openButton.qyParm_customType = YZECustomTypeTitleRightImageLeftLeft;
    [qyParm_openButton setTitle:@"公开" forState:UIControlStateNormal];
    [qyParm_openButton setTitleColor:kTitleColor666 forState:UIControlStateNormal];
    qyParm_openButton.titleLabel.font = kGlobelRegularFont(14);
    qyParm_openButton.tag = YZESetRoomNeedCodeButtonOpen;
    [qyParm_openButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("set_room_select_yes")] forState:UIControlStateSelected];

    [qyParm_openButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("set_room_select_no")] forState:UIControlStateNormal];

    [qyParm_openButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_openButton];
    self.qyParm_openButton = qyParm_openButton;
    
    QYCLA_CustomButton *qyParm_encryptButton = [[QYCLA_CustomButton alloc] init];
    qyParm_encryptButton.start = 0;
    qyParm_encryptButton.margin = kScaleWidth(8);
    qyParm_encryptButton.qyParm_customType = YZECustomTypeTitleRightImageLeftLeft;
    [qyParm_encryptButton setTitle:@"加密" forState:UIControlStateNormal];
    [qyParm_encryptButton setTitleColor:kTitleColor666 forState:UIControlStateNormal];
    qyParm_encryptButton.titleLabel.font = kGlobelRegularFont(14);
    qyParm_encryptButton.tag = YZESetRoomNeedCodeButtonEncrypt;
    [qyParm_encryptButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("set_room_select_yes")] forState:UIControlStateSelected];

    [qyParm_encryptButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("set_room_select_no")] forState:UIControlStateNormal];

    [qyParm_encryptButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_encryptButton];
    self.qyParm_encryptButton = qyParm_encryptButton;
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_RoomSettingModel *)model {
    
    
    if ([model.room_auth_flg isEqualToString:@"Y"]) {




        [self buttonClick:self.qyParm_encryptButton];
    } else {
        [self buttonClick:self.qyParm_openButton];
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
    if (self.qyParm_selectButton.tag == YZESetRoomNeedCodeButtonEncrypt) {
        status = @"Y";




    } else if (self.qyParm_selectButton.tag == YZESetRoomNeedCodeButtonOpen) {
        status = @"N";




    }
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_roomNeedCodeWithStatus:)]) {
        [self.delegate qyFunc_roomNeedCodeWithStatus:status];
    }
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat openButtonX = self.titleLabel.right;
    CGFloat openButtonY = 0;
    CGFloat openButtonW = kScaleWidth(75);
    CGFloat openButtonH = self.height;
    self.qyParm_openButton.frame = CGRectMake(openButtonX, openButtonY, openButtonW, openButtonH);
    
    
    CGFloat encryptButtonX = self.qyParm_openButton.right;
    CGFloat encryptButtonY = 0;
    CGFloat encryptButtonW = kScaleWidth(75);
    CGFloat encryptButtonH = self.height;
    self.qyParm_encryptButton.frame = CGRectMake(encryptButtonX, encryptButtonY, encryptButtonW, encryptButtonH);
}

@end
