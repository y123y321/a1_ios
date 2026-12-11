
#define ITEM_WIDTH  kScaleWidth(58)
#define ITEM_HEIGHT  kScaleWidth(84)

#import "QYCLA_SignInBaseView.h"
#import "QYCLA_FitFlowLayout.h"
#import "QYCLA_GradientLabel.h"
#import "QYCLA_SigninBaseModel.h"
#import <SVGAPlayer.h>
#import <SVGAParser.h>
#import "QYCLA_SignedInModel.h"
#import "QYCLA_SignInGainView.h"
#import "WHC_AutoLayout.h"

@interface YZESignInBaseCell  : UICollectionViewCell

@property (nonatomic, weak) UIImageView *qyParm_iconImage;
@property (nonatomic, weak) UILabel *detailLabel;

@property (nonatomic, strong) YZESigninConfigBaseModel *model;
@property (nonatomic, strong) QYCLA_SigninBaseModel *qyParm_baseModel;
@property (nonatomic, weak) QYCLA_GradientView *bgView;



@end

@implementation YZESignInBaseCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {

        
        
        [self qyFunc_setUpView];
        
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    QYCLA_GradientView *bgView = [[QYCLA_GradientView alloc] init];
    bgView.qyParm_gradientType = YZEGradientTypeTopToBottom;
  
    [self.contentView addSubview:bgView];
    [bgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.bottom.offset(0);
    }];
    kCornerViewBorderRadius(bgView, kScaleWidth(16), 0, UIColor.clearColor);
    self.bgView = bgView;
    
    UIImageView *qyParm_iconImage = [[UIImageView alloc] init];
    [self.contentView addSubview:qyParm_iconImage];
    self.qyParm_iconImage = qyParm_iconImage;
    [qyParm_iconImage mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.height.offset(kScaleWidth(32));
        make.top.offset(kScaleWidth(14));
        make.centerX.offset(0);
    }];
    
    UILabel *detailLabel = [[UILabel alloc] init];
    detailLabel.textColor = kColor(0xffffff);
    detailLabel.font = kGlobelSemiboldFont(14);
    [self.contentView addSubview:detailLabel];
    self.detailLabel = detailLabel;
    [detailLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(qyParm_iconImage.mas_bottom).offset(kScaleWidth(7));
        make.centerX.offset(0);
        make.height.offset(kScaleWidth(20));
    }];
    
}





- (void)qyFunc_setCellDataWithModel:(YZESigninConfigBaseModel *)model {
    self.model = model;
    
    
    NSInteger signindTotalDay = [self.qyParm_baseModel.user_signin_serial_total integerValue];
    
    NSInteger today = [model.user_signin_serial_total integerValue];
    
    BOOL qyParm_todayIsSigned = [self.qyParm_baseModel.today_is_signin isEqualToString:@"Y"];
    BOOL qyParm_isSpecial = [model.user_signin_special_flg isEqualToString:@"Y"];

    if (today <= signindTotalDay) {
        self.bgView.qyParm_gradientColorArrays = @[[UIColor ls_colorWithHexString:@"#F4EB78" alpha:1],[UIColor ls_colorWithHexString:@"#FFB948" alpha:1]];
        self.detailLabel.textColor = kWhiteColor;
    } else {
        self.bgView.qyParm_gradientColorArrays = @[[UIColor ls_colorWithHexString:@"#FDFBE4" alpha:1],[UIColor ls_colorWithHexString:@"#FFF1DA" alpha:1]];
        self.detailLabel.textColor = kColor(0xEF567D);
    }
    [self.bgView setNeedsDisplay];

    if (qyParm_isSpecial) {
        self.detailLabel.text = @"神秘礼盒";
        
        if (qyParm_todayIsSigned && today == signindTotalDay) {
            self.qyParm_iconImage.image = [QYCLA_Image qyFunc_imageNamed:kHMD("signin_treasure_chest_unlock")];
        } else {
            self.qyParm_iconImage.image = [QYCLA_Image qyFunc_imageNamed:kHMD("signin_treasure_chest_lock")];
        }
        
        [self.qyParm_iconImage mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.offset(kScaleWidth(5));
            make.width.height.offset(kScaleWidth(50));
            make.centerX.offset(0);
        }];
    } else {
        self.qyParm_iconImage.image = [QYCLA_Image qyFunc_imageNamed:kHMD("sweet_talk_integral")];
        self.detailLabel.text = [NSString stringWithFormat:@"+%@", model.user_signin_score];
        [self.qyParm_iconImage mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.offset(kScaleWidth(14));
            make.width.height.offset(kScaleWidth(32));
            make.centerX.offset(0);
        }];
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
  
    
}

@end

@interface QYCLA_SignInBaseView ()<YZEFitFlowLayoutDelegate, UICollectionViewDataSource, UICollectionViewDelegate, SVGAPlayerDelegate>

@property (nonatomic, assign) CGFloat qyParm_insetWidth;
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UIImageView *qyParm_headerImage;
@property (nonatomic, weak) UIView *contentView;
@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, weak) UILabel *qyParm_tipsLabel;
@property (nonatomic, weak) UIButton *qyParm_siginButton;
@property (nonatomic, strong) QYCLA_SigninBaseModel *qyParm_baseModel;
@property (nonatomic, strong) NSMutableArray *datasourceArray;
@property (nonatomic, strong) SVGAParser *parse;
@property (nonatomic, strong) SVGAPlayer *player;
@property (nonatomic, strong) QYCLA_SignedInModel *qyParm_signedInModel;

@end
static NSString * const reuseId = @"YZESignInBaseCell";
@implementation QYCLA_SignInBaseView

- (instancetype)initWithFrame:(CGRect)frame qyParm_insetWidth:(CGFloat)qyParm_insetWidth {
    
    if (self = [super initWithFrame:frame]) {
        
        self.qyParm_insetWidth = qyParm_insetWidth;
        
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
   
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = [UIColor clearColor];
    [self addSubview:containerView];
    self.containerView = containerView;
    

    UIImageView *qyParm_headerImage = [UIImageView qyFunc_markImageByName:@"signin_bg"];
    [containerView addSubview:qyParm_headerImage];
    self.qyParm_headerImage = qyParm_headerImage;
    [qyParm_headerImage mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.offset(0);
        make.height.offset(kScaleWidth(200));
    }];
    
    UIView *contentView = [[UIView alloc] init];
    contentView.backgroundColor = kWhiteColor;
    [containerView addSubview:contentView];
    self.contentView = contentView;
    kCornerViewBorderRadius(contentView, kScaleWidth(24), 0, UIColor.clearColor);
    [contentView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(160));
        make.left.right.offset(0);
        make.height.offset(kScaleWidth(220));
    }];
    
    
    QYCLA_FitFlowLayout *layout = [[QYCLA_FitFlowLayout alloc] init];
    layout.delegate = self;
    layout.minimumInteritemSpacing = kScaleWidth(12);
    layout.minimumLineSpacing = kScaleWidth(12);
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.backgroundColor = kColor(0xffffff);
    collectionView.contentInset = UIEdgeInsetsMake(0,kScaleWidth(11), 0, 0);
    collectionView.delegate = self;
    collectionView.dataSource = self;
    collectionView.bounces = false;
    [collectionView registerClass:[YZESignInBaseCell class] forCellWithReuseIdentifier:reuseId];
    [contentView addSubview:collectionView];
    self.collectionView = collectionView;
    
    
    UILabel *qyParm_tipsLabel = [[UILabel alloc] init];
    qyParm_tipsLabel.text = @"连续签到7天开启神秘礼盒";
    qyParm_tipsLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_tipsLabel.textColor = kColor(0x000000);
    qyParm_tipsLabel.font = kGlobelRegularFont(15);
    [qyParm_headerImage addSubview:qyParm_tipsLabel];
    self.qyParm_tipsLabel = qyParm_tipsLabel;
    [qyParm_tipsLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(contentView.mas_top).offset(-kScaleWidth(14));
        make.left.offset(kScaleWidth(14));
    }];
    
    
    UIButton *qyParm_siginButton = [[UIButton alloc] init];
    [qyParm_siginButton setBackgroundImage:kIMAGEMake(@"signin_bt_bg") forState:UIControlStateNormal];
    [qyParm_siginButton addTarget:self action:@selector(yze_sign) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_siginButton];
    self.qyParm_siginButton = qyParm_siginButton;
    [qyParm_siginButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(contentView.mas_bottom).offset(kScaleWidth(10));
        make.centerX.offset(0);
        make.width.offset(kScaleWidth(192));
        make.height.offset(kScaleWidth(78));
    }];
    [collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(20));
        make.left.offset(kScaleWidth(5));
        make.right.offset(kScaleWidth(5));
        make.bottom.offset(kScaleWidth(10));
    }];
    
    
}

- (void)qyFunc_setViewDataWithSigninModel:(QYCLA_SigninBaseModel *)qyParm_baseModel {
    self.qyParm_baseModel = qyParm_baseModel;
    
    [self.datasourceArray  removeAllObjects];
    
    [self.datasourceArray addObjectsFromArray:qyParm_baseModel.signin_config];
    
    [self.collectionView reloadData];
    
    if ([qyParm_baseModel.today_is_signin isEqualToString:@"Y"]) {
        self.qyParm_siginButton.userInteractionEnabled = NO;
        [self.qyParm_siginButton setTitle:@"已签到" forState:UIControlStateNormal];
    } else {
        self.qyParm_siginButton.userInteractionEnabled = YES;
    }
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.datasourceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZESignInBaseCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    cell.qyParm_baseModel = self.qyParm_baseModel;
    YZESigninConfigBaseModel *model = self.datasourceArray[indexPath.item];
    [cell qyFunc_setCellDataWithModel:model];
    return cell;
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.item == self.datasourceArray.count - 1) {
        return CGSizeMake(ceil(ITEM_WIDTH * 2 + kScaleWidth(7)), ITEM_HEIGHT);
    } else {
        return CGSizeMake(ceil(ITEM_WIDTH), ITEM_HEIGHT);
    }
}


- (void)yze_sign {
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/task/signinAdd") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *d = [responseObject valueForKey:@"d"];

        QYCLA_SignedInModel *qyParm_signedInModel = [QYCLA_SignedInModel qyFunc_modelWithJson:d];
        self.qyParm_signedInModel = qyParm_signedInModel;
        
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
        qyParm_userModel.user_score = qyParm_signedInModel.user_score;
        [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
        
        if ([qyParm_signedInModel.special_goods_flg isEqualToString:@"Y"]) {

              kWeakObj(self);
            [self.parse parseWithURL:[NSURL URLWithString:qyParm_MCOSVGA9] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
                     kStrongObj(self);
                     if (videoItem != nil) {
                         self.player.hidden = NO;
                         self.player.videoItem = videoItem;
                         [self.player startAnimation];
                     }
             }  failureBlock:^(NSError * _Nonnull error) {
                 kLog(@"--%@", error);
             }];
        } else {
            [self yze_completeSignin];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}

- (void)yze_completeSignin {
    
    NSInteger signinTotal = [self.qyParm_baseModel.user_signin_serial_total integerValue];
    signinTotal++;
    self.qyParm_baseModel.user_signin_serial_total = @(signinTotal).stringValue;
    self.qyParm_baseModel.today_is_signin = @"Y";

    [self qyFunc_setViewDataWithSigninModel:self.qyParm_baseModel];
    if (self.qyParm_signinHandler) {
        self.qyParm_signinHandler([QYCLA_UserDefaults qyFunc_getUserModel].user_score);
    }
}


- (void)svgaPlayerDidFinishedAnimation:(SVGAPlayer *)player {
    
    [player stopAnimation];
    self.player.hidden = YES;
    [self yze_completeSignin];
    [QYCLA_SignInGainView qyFunc_gainViewWithSignedInModel:self.qyParm_signedInModel];
}


- (NSMutableArray *)datasourceArray {
    if (!_datasourceArray) {
        _datasourceArray = [NSMutableArray array];
    }
    return _datasourceArray;
}

- (SVGAParser *)parse {
    if (!_parse) {
        _parse = [[SVGAParser alloc]init];
    }
    return _parse;
}

- (SVGAPlayer *)player {
    if (!_player) {
        
        CGFloat playerW = kScaleWidth(128);
        CGFloat playerH = kScaleWidth(128);
        CGFloat playerX = (self.width - playerW) * 0.5;
        CGFloat playerY = (self.height - playerH) * 0.5;
        CGRect playerF = CGRectMake(playerX, playerY, playerW, playerH);
        
        _player = [[SVGAPlayer alloc]initWithFrame:playerF];
        _player.delegate = self;
        _player.hidden = YES;
        _player.loops = 1;
        _player.clearsAfterStop = YES;
        [self addSubview:_player];
    }
    return _player;
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.containerView.frame = self.bounds;
}

@end
