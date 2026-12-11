
#import "QYCLA_XZCollectionRoomView.h"
#import "LEEAlert.h"

@interface QYCLA_XZCollectionRoomView ()

@property (strong,nonatomic) UIImageView *qyParm_titleImgView;

@property (strong,nonatomic) UIImageView *centerImgView;

@property (strong,nonatomic) UILabel *titleLabel;
@property (strong,nonatomic) UILabel *qyParm_tipLabel;
@property (strong,nonatomic) UIButton *qyParm_tipsButton;

@property (strong,nonatomic) UIView *centerView;

@end

@implementation QYCLA_XZCollectionRoomView


- (instancetype)init {
    if (self == [super init]) {
        self.size = CGSizeMake(kScaleWidth(270), kScaleWidth(390));
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    
    self.centerView = [[UIView alloc] init];
    self.centerView.backgroundColor = [UIColor whiteColor];
    self.centerView.layer.cornerRadius = kScaleWidth(18);
    self.centerView.layer.masksToBounds = true;
    [self addSubview:self.centerView];
    
    self.qyParm_titleImgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("img_tc")]];

    self.qyParm_titleImgView.contentMode = UIViewContentModeScaleAspectFill;
    [self.centerView addSubview:self.qyParm_titleImgView];
    
    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.text = @"收藏房间，不再迷路";
    self.titleLabel.textAlignment = NSTextAlignmentCenter;
    self.titleLabel.font = kGlobelRegularFont(16);
    self.titleLabel.textColor = kColor(0x2b273a);
    [self.centerView addSubview:self.titleLabel];
    
    self.centerImgView = [[UIImageView alloc] init];
    self.centerImgView.layer.cornerRadius = kScaleWidth(6);
    self.centerImgView.layer.masksToBounds = true;
    [self.centerView addSubview:self.centerImgView];
    
    UILabel *qyParm_tipLabel = [[UILabel alloc] init];
    qyParm_tipLabel.font = kGlobelRegularFont(14);
    qyParm_tipLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_tipLabel.textColor = kColor(0x2b273a);
    [self.centerView addSubview:qyParm_tipLabel];
    self.qyParm_tipLabel = qyParm_tipLabel;
    
    self.qyParm_tipsButton = [[UIButton alloc] init];
    [self.qyParm_tipsButton setTitle:@" 不再提示我收藏此房间" forState:(UIControlStateNormal)];
    [self.qyParm_tipsButton setImage:[UIImage imageNamed:kHMD("evaluation_icon_unchecked")] forState:(UIControlStateNormal)];

    [self.qyParm_tipsButton setImage:[UIImage imageNamed:kHMD("evaluation_icon_select")] forState:(UIControlStateSelected)];

    self.qyParm_tipsButton.titleLabel.font = kGlobelRegularFont(12);
    [self.qyParm_tipsButton setTitleColor:kTitleColor999 forState:(UIControlStateNormal)];
    [self.centerView addSubview:self.qyParm_tipsButton];
    
    MJWeakSelf;
    [self.qyParm_tipsButton addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(UIButton *sender) {
        sender.selected = !sender.selected;
        weakSelf.model.isNotRemind = sender.selected;
        [QYCLA_XZCollectionManager qyFunc_storeUserModel:weakSelf.model WithRoomId:kstrForMat(weakSelf.model.roomId, kHMD("-Collection"))];

    }];
    
    UIButton *qyParm_closeBtn = [[UIButton alloc] init];
    [qyParm_closeBtn setImage:[UIImage imageNamed:kHMD("icon_cancel-3")] forState:(UIControlStateNormal)];

    [qyParm_closeBtn addTarget:self action:@selector(close) forControlEvents:(UIControlEventTouchUpInside)];
    [self addSubview:qyParm_closeBtn];
    
    UIButton *collectionBtn = [[UIButton alloc] init];
    [collectionBtn setBackgroundColor:kColor(0x7B33FF)];
    [collectionBtn setTitle:@"一键收藏" forState:(UIControlStateNormal)];
    [collectionBtn setTitleColor:[UIColor whiteColor] forState:(UIControlStateNormal)];
    collectionBtn.titleLabel.font = kGlobelRegularFont(12);
    [collectionBtn addTarget:self action:@selector(collectionAction) forControlEvents:(UIControlEventTouchUpInside)];
    collectionBtn.layer.cornerRadius = kScaleWidth(17);
    [self addSubview:collectionBtn];
    
    float vW = kScaleWidth(270);
    float vH = kScaleWidth(336);
    [self.centerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.top.offset(kMargin15);
        make.size.mas_equalTo(CGSizeMake(vW, vH));
    }];
    
    [self.qyParm_titleImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self.centerView);
    }];
    
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.centerView);
        make.top.equalTo(self.qyParm_titleImgView.mas_bottom).offset(kScaleWidth(5));
    }];
    
    [self.centerImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.centerView);
        make.top.equalTo(self.titleLabel.mas_bottom).offset(kScaleWidth(11));
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(100), kScaleWidth(100)));
    }];
    
    [qyParm_tipLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.centerImgView.mas_bottom).offset(kScaleWidth(5));
        make.left.offset(kMargin20);
        make.right.offset(-kMargin20);
    }];
    
    [self.qyParm_tipsButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.centerView);
        make.top.equalTo(self.qyParm_tipLabel.mas_bottom).offset(kScaleWidth(5));
     }];
    
    [collectionBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.centerView);
        make.top.equalTo(self.qyParm_tipsButton.mas_bottom).offset(kScaleWidth(14));
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(164), kScaleWidth(34)));
    }];
    
    [qyParm_closeBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.centerView);
        make.top.equalTo(self.centerView.mas_bottom).offset(kMargin16);
    }];
}

- (void)setModel:(QYCLA_XZCollectionManager *)model {
    _model = model;
    [self.centerImgView qyFunc_setImageWithUrl:model.roomCover];
    self.qyParm_tipLabel.text = model.roomName;
}

- (void)close {
    [LEEAlert closeWithCompletionBlock:nil];
}

- (void)collectionAction {
    [QYCLA_CommonRequestManager qyFunc_setCollectionWithRoom_id:self.model.roomId qySucHandler:^(id  _Nonnull responseObject) {
        [self close];
        [Toast showTipsViewWithString:@"收藏成功~"];
    }];
}

@end
