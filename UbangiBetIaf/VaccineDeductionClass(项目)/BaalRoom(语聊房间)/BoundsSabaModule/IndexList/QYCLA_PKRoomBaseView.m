
#import "QYCLA_PKRoomBaseView.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_PKRoomBaseView ()


@property (strong, nonatomic) UIImageView *qyParm_stausImgView;

@property (strong, nonatomic) UIImageView *qyParm_leftImgView;

@property (strong, nonatomic) UIImageView *qyParm_maskingView;

@property(nonatomic, assign) BOOL qyParm_inPK;

@end

@implementation QYCLA_PKRoomBaseView

- (instancetype)init {
    if (self == [super init]) {
    
        [self initUI];
    }
    return self;
}

- (instancetype)init2 :(BOOL)qyParm_inLive{
    if (self == [super init]) {
        self.qyParm_inPK = true;
        [self initUI2:qyParm_inLive];
    }
    return self;
}
- (void)initUI2  :(BOOL)qyParm_inLive{
    UIImageView *qyParm_titleImgView = [[UIImageView alloc] init];
    qyParm_titleImgView.backgroundColor = [UIColor whiteColor];
    [self addSubview:qyParm_titleImgView];
    [qyParm_titleImgView whc_AutoSize:0 top:0 right:0 bottom:0];
    self.qyParm_iconImgView = qyParm_titleImgView;

    _qyParm_maskingView = [[UIImageView alloc] init];
    _qyParm_maskingView.backgroundColor = kRGBColor(0x22222, 0.3);
    _qyParm_maskingView.hidden = true;
    [self addSubview:_qyParm_maskingView];
    [_qyParm_maskingView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(qyParm_titleImgView);
    }];
    self.qyParm_stausImgView = [[UIImageView alloc] init];
    [self addSubview:self.qyParm_stausImgView];
    

    
    self.qyParm_leftImgView = [[UIImageView alloc] init];
    [self addSubview:self.qyParm_leftImgView];
    
    [self.qyParm_leftImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(qyParm_titleImgView);
        make.bottom.equalTo(self).offset(kScaleWidth(10));
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(40), kScaleWidth(25)));
    }];
    
    UIImageView *imgoffline = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("live_pk_offline_icon"))];

    [self addSubview:imgoffline];
    self.qyParm_offlineImgView = imgoffline;
    [imgoffline whc_AutoSize:0 top:0 right:0 bottom:0];
    imgoffline.hidden = true;
    
    UIImageView *qyParm_micClosedImageView = [[UIImageView alloc] init];
    qyParm_micClosedImageView.hidden = true;
    qyParm_micClosedImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("room_function_mic_close")];


    [self addSubview:qyParm_micClosedImageView];
    self.qyParm_micClosedImageView = qyParm_micClosedImageView;
    
    [qyParm_micClosedImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.right.equalTo(qyParm_titleImgView);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(13), kScaleWidth(13)));
    }];


    kCornerViewBorderRadius(qyParm_titleImgView, kScaleWidth(qyParm_inLive?32:14), 1, [UIColor clearColor]);

}

- (void)initUI {
    
    UIImageView *qyParm_readyImgView = [[UIImageView alloc] init];
    [self addSubview:qyParm_readyImgView];
    self.qyParm_readyImgView = qyParm_readyImgView;
    
    [qyParm_readyImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self);
        make.height.equalTo(self.mas_width);
    }];
    
   
    
    float wh = kScaleWidth(60);
    
    UIImageView *qyParm_titleImgView = [[UIImageView alloc] init];
    qyParm_titleImgView.backgroundColor = [UIColor whiteColor];
    [self addSubview:qyParm_titleImgView];
    
    [qyParm_titleImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(qyParm_readyImgView);
        make.size.mas_equalTo(CGSizeMake(wh, wh));
    }];
    
    _qyParm_maskingView = [[UIImageView alloc] init];
    _qyParm_maskingView.backgroundColor = kRGBColor(0x22222, 0.3);
    _qyParm_maskingView.hidden = true;
    [self addSubview:_qyParm_maskingView];
    [_qyParm_maskingView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(qyParm_titleImgView);
    }];
    
    self.qyParm_stausImgView = [[UIImageView alloc] init];
    [self addSubview:self.qyParm_stausImgView];
    
    [self.qyParm_stausImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(qyParm_titleImgView);
        make.bottom.equalTo(qyParm_titleImgView.mas_bottom);
    }];
    
    _qyParm_nameLab = [[UILabel alloc] init];
    _qyParm_nameLab.text = kHMD("ssssssssss");

    _qyParm_nameLab.textAlignment = NSTextAlignmentCenter;
    _qyParm_nameLab.textColor = kRGBColor(0xffffff, 0.5);
    _qyParm_nameLab.font = kGlobelRegularFont(12);
    [self addSubview:_qyParm_nameLab];
    
    [_qyParm_nameLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self);
        make.top.equalTo(qyParm_readyImgView.mas_bottom).offset(4);
    }];
    
    self.qyParm_readyImgView = qyParm_readyImgView;
    self.qyParm_iconImgView = qyParm_titleImgView;
    
    
    self.qyParm_leftImgView = [[UIImageView alloc] init];
    [self addSubview:self.qyParm_leftImgView];
    
    [self.qyParm_leftImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(qyParm_readyImgView.mas_top).offset(-kScaleWidth(10));
        make.left.equalTo(qyParm_readyImgView.mas_left).offset(-kScaleWidth(10));
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(30), kScaleWidth(30)));
    }];
    
    UIImageView *qyParm_micClosedImageView = [[UIImageView alloc] init];
    qyParm_micClosedImageView.hidden = true;
    qyParm_micClosedImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("room_function_mic_close")];


    [self addSubview:qyParm_micClosedImageView];
    self.qyParm_micClosedImageView = qyParm_micClosedImageView;
    
    [qyParm_micClosedImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.right.equalTo(qyParm_titleImgView);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(13), kScaleWidth(13)));
    }];
    
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.qyParm_iconImgView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];
    });
}

- (void)setQyParm_isResult:(BOOL)qyParm_isResult {
    _qyParm_isResult = qyParm_isResult;
    if (self.qyParm_inPK) {
        return;
    }
    
    [self.qyParm_leftImgView mas_updateConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_readyImgView.mas_top).offset(-kScaleWidth(15));
        make.left.equalTo(self.qyParm_readyImgView.mas_left).offset(-kScaleWidth(15));
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(40), kScaleWidth(40)));
    }];
    self.qyParm_readyImgView.image = [UIImage new];
    
    [self.qyParm_readyImgView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    
    float wh = kScaleWidth(60);
    [self.qyParm_iconImgView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(20));
        make.centerX.equalTo(self.qyParm_readyImgView);
        make.size.mas_equalTo(CGSizeMake(wh, wh));
    }];
    
    [_qyParm_nameLab mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self).offset(5);
        make.right.equalTo(self).offset(-5);
        make.top.equalTo(self.qyParm_iconImgView.mas_bottom).offset(12);
    }];
    
    self.qyParm_nameLab.textColor = kTitleColor222;
}

- (void)setQyParm_roomType:(XZPKRoomType)qyParm_roomType {
    _qyParm_roomType = qyParm_roomType;
    if (self.qyParm_inPK) {
        if (qyParm_roomType == XZPKRoomTypeRight) {
            self.qyParm_iconImgView.layer.borderColor = kColor(0x3E8CF6).CGColor;
        }else{
            self.qyParm_iconImgView.layer.borderColor = kColor(0xFF459A).CGColor;
        }
        return;
    }
    if (_qyParm_isResult && qyParm_roomType == XZPKRoomTypeRight) {
        [self.qyParm_leftImgView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.qyParm_readyImgView.mas_right).offset(-kScaleWidth(10));
        }];
        return;
    }
    if (_qyParm_isResult) return;
    
    NSString *iconName = qyParm_roomType == XZPKRoomTypeLeft ? kHMD("PK_leftReady") : kHMD("PK_rightReady");

    self.qyParm_readyImgView.image = kIMAGEMake(iconName);
    self.qyParm_readyImgView.hidden = true;
}

- (void)setQyParm_roomstaus:(XZPKRoomStaus)qyParm_roomstaus {
    _qyParm_roomstaus = qyParm_roomstaus;
    NSString *iconName = @"";



    self.qyParm_leftImgView.image = [UIImage new];

    if (!self.qyParm_inPK) {
        if (qyParm_roomstaus == XZPKRoomStausWait || qyParm_roomstaus == XZPKRoomStausReady) {
            if (_qyParm_roomType == XZPKRoomTypeLeft) {
                iconName = qyParm_roomstaus == XZPKRoomStausWait ? kHMD("left_wait") : kHMD("left_ready");

            } else {
                iconName = qyParm_roomstaus == XZPKRoomStausWait ? kHMD("right_wait") : kHMD("right_ready");

            }
            
            self.qyParm_readyImgView.hidden = qyParm_roomstaus == XZPKRoomStausWait;
            self.qyParm_stausImgView.hidden = false;
            self.qyParm_stausImgView.image = kIMAGEMake(iconName);
            self.qyParm_maskingView.hidden = qyParm_roomstaus == XZPKRoomStausReady;
            return;
        }
        self.qyParm_stausImgView.hidden = true;
        self.qyParm_readyImgView.hidden = false;
        self.qyParm_maskingView.hidden = true;
        if (qyParm_roomstaus == XZPKRoomStausPKIn) return;
        
        if (_qyParm_isResult) {
            UIColor *bordColor = qyParm_roomstaus == XZPKRoomStausWin ? kColor(0xE99706) : qyParm_roomstaus == XZPKRoomStausLose ? kColor(0xD2D2D2) : kColor(0xC56114);
            self.qyParm_readyImgView.layer.borderColor = bordColor.CGColor;
            self.qyParm_readyImgView.layer.borderWidth = 1.5;
            self.qyParm_readyImgView.layer.cornerRadius = kScaleWidth(6);
        }
    }

    if (qyParm_roomstaus == XZPKRoomStausWin||qyParm_roomstaus ==XZPKRoomStausLose||qyParm_roomstaus ==XZPKRoomStausDraw){
        NSString *leftype = qyParm_roomstaus == XZPKRoomStausWin ? kHMD("pk_Win") : qyParm_roomstaus == XZPKRoomStausLose ? kHMD("pk_Lose") : kHMD("pk_draw");

        self.qyParm_leftImgView.image = kIMAGEMake(leftype);
    }
}



@end
