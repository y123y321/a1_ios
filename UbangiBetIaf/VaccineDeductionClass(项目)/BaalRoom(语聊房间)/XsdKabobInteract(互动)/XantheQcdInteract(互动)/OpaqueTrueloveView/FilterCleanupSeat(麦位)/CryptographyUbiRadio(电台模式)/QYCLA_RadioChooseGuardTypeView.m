
#import "QYCLA_RadioChooseGuardTypeView.h"

@interface YZERadioChooseGuardTypeModel : NSObject
@property (nonatomic, assign) YZEGuardType qyParm_guardType;
@property (nonatomic, assign) BOOL qyParm_guardStatus;
@property (nonatomic, copy) NSString *seat_number;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *icon;
@property (nonatomic, copy) UIColor *textColor;
@end

@implementation YZERadioChooseGuardTypeModel

+ (instancetype)qyFunc_modelWithIcon:(NSString *)icon title:(NSString *)title textColor:(UIColor *)textColor {
    
    YZERadioChooseGuardTypeModel *model = [[YZERadioChooseGuardTypeModel alloc] init];
    model.title = title;
    model.icon = icon;
    model.textColor = textColor;
    
    return model;
}

@end

@interface YZERadioChooseGuardTypeCell : UICollectionViewCell
@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UILabel *titleLabel;

@end

@implementation YZERadioChooseGuardTypeCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        UIImageView *iconImageView = [[UIImageView alloc] init];
        [self.contentView addSubview:iconImageView];
        self.iconImageView = iconImageView;
        
        UILabel *titleLabel = [[UILabel alloc] init];
        titleLabel.font = kGlobelRegularFont(11);
        titleLabel.textAlignment = NSTextAlignmentCenter;
        [self.contentView addSubview:titleLabel];
        self.titleLabel = titleLabel;
        
    }
    return self;
}

- (void)qyFunc_setCellDataWithModel:(YZERadioChooseGuardTypeModel *)model {
    
    self.iconImageView.image = [QYCLA_Image qyFunc_imageNamed:model.icon];
    
    self.titleLabel.text = model.title;
    
    self.titleLabel.textColor = model.textColor;
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat iconImageViewH = kScaleWidth(114);
    CGFloat titleLabelH = kScaleWidth(13);
    CGFloat margin = kScaleWidth(10);
    
    CGFloat iconImageViewW = kScaleWidth(90);
    CGFloat iconImageViewX = (self.width - iconImageViewW) * 0.5;
    CGFloat iconImageViewY = (self.height - iconImageViewH - titleLabelH - margin) * 0.5;
    self.iconImageView.frame = CGRectMake(iconImageViewX, iconImageViewY, iconImageViewW, iconImageViewH);
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = self.iconImageView.bottom + margin;
    CGFloat titleLabelW = self.width - titleLabelX * 2;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
}

@end

@interface QYCLA_RadioChooseGuardTypeView ()<UIGestureRecognizerDelegate, UICollectionViewDataSource, UICollectionViewDelegate>
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, weak) UIButton *qyParm_buyGuardButton;
@property (nonatomic, strong) NSArray *qyParm_teamArrays;
@property (nonatomic, strong) NSDictionary *data;
@property (nonatomic, assign) BOOL qyParm_isHost;
@end
static NSString *const reuseId = @"YZERadioChooseGuardTypeCell";
@implementation QYCLA_RadioChooseGuardTypeView

- (instancetype)initWithFrame:(CGRect)frame data:(nonnull NSDictionary *)data {
    
    if (self = [super initWithFrame:frame]) {
        
        self.data = data;
        
        self.qyParm_isHost = [[data valueForKey:kHMD("isHost")] boolValue];

        
        [self qyFunc_addGesture];
        
        [self qyFunc_setUpView];
        
        [self qyFunc_showView];
        
    }
    return self;
}

- (void)qyFunc_addGesture {
    
    kWeakObj(self);
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        kStrongObj(self);
        [self qyFunc_hideView];
    }];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}

-(BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    
    if ([touch.view isDescendantOfView:self.containerView]) {
        
        return NO;
    }
    
    return YES;
}


- (void)qyFunc_setUpView {
    
    CGFloat containerViewX = 0;
    CGFloat containerViewY = self.height;
    CGFloat containerViewW = self.width;
    CGFloat containerViewH = kScaleWidth(275) + kSafeAreaBottomHeight;
    CGRect containerViewF = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    UIView *containerView = [[UIView alloc] init];
    containerView.frame = containerViewF;
    containerView.backgroundColor = kColor(0xffffff);
    [self addSubview:containerView];
    self.containerView = containerView;
    [self.containerView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft | UIRectCornerTopRight cornerRadius:kScaleWidth(8)];
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"请选择守护座位";
    titleLabel.textColor = kTitleColor222;
    titleLabel.font = kGlobelRegularFont(16);
    titleLabel.textAlignment = NSTextAlignmentCenter;
    [containerView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    

    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(kScaleWidth(122), kScaleWidth(140));
    layout.minimumInteritemSpacing = 0;
 
    
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.delegate = self;
    collectionView.dataSource = self;
    collectionView.backgroundColor = kColor(0xffffff);
    [collectionView registerClass:[YZERadioChooseGuardTypeCell class] forCellWithReuseIdentifier:reuseId];
    [containerView addSubview:collectionView];
    self.collectionView = collectionView;
    
    
    
    if (self.qyParm_isHost == NO) {
        UIButton *qyParm_buyGuardButton = [[UIButton alloc] init];
        [qyParm_buyGuardButton setTitle:@"开通守护" forState:UIControlStateNormal];
        [qyParm_buyGuardButton setTitleColor:kColor(0xFEFEFE) forState:UIControlStateNormal];
        qyParm_buyGuardButton.titleLabel.font = kGlobelMediumFont(14);
        qyParm_buyGuardButton.backgroundColor = kThemeColor;
        [qyParm_buyGuardButton addTarget:self action:@selector(buttonClick) forControlEvents:UIControlEventTouchUpInside];
        [containerView addSubview:qyParm_buyGuardButton];
        self.qyParm_buyGuardButton = qyParm_buyGuardButton;
    }
    
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.qyParm_teamArrays.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZERadioChooseGuardTypeCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    YZERadioChooseGuardTypeModel *model = self.qyParm_teamArrays[indexPath.item];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZERadioChooseGuardTypeModel *model = self.qyParm_teamArrays[indexPath.item];
    
    [self qyFunc_hideView];
    
    if (self.qyParm_isHost) {
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[@"room_id"] = self.room_id;



        parameters[@"user_id"] = self.user_id;



        parameters[@"seat_number"] = model.seat_number;


        [QYCLA_CommonRequestManager qyFunc_inviteSeatWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
             
        }];
    } else {
        if (model.qyParm_guardStatus == YES) {
            
            if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_guardViewDidSelectSeatWithSeat_number:)]) {
                [self.delegate qyFunc_guardViewDidSelectSeatWithSeat_number:model.seat_number];
            }
            
        } else  {
            
            if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_guardViewDidBuyGuardWithGuardType:)]) {
                [self.delegate qyFunc_guardViewDidBuyGuardWithGuardType:model.qyParm_guardType];
            }
            
        }
    }
    
    
}


- (void)buttonClick {
    
    [self qyFunc_hideView];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_guardViewDidBuyGuardWithGuardType:)]) {
        [self.delegate qyFunc_guardViewDidBuyGuardWithGuardType:YZEGuardGold];
    }
    
}


- (void)qyFunc_showView {
   
    self.containerView.top = self.height;
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.bottom = self.height;
    }];
    
}

- (void)qyFunc_hideView {
    
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.top = self.height;
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = kScaleWidth(22);
    CGFloat titleLabelW = self.containerView.width - titleLabelX * 2;
    CGFloat titleLabelH = kScaleWidth(18);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    CGFloat collectionViewX = 0;
    CGFloat collectionViewY = kScaleWidth(57);
    CGFloat collectionViewW = self.containerView.width - collectionViewX * 2;
    CGFloat collectionViewH = kScaleWidth(140);
    self.collectionView.frame = CGRectMake(collectionViewX, collectionViewY, collectionViewW, collectionViewH);
    
    
    CGFloat buyGuardButtonW = kScaleWidth(270);
    CGFloat buyGuardButtonH = kScaleWidth(40);
    CGFloat buyGuardButtonX = (self.containerView.width - buyGuardButtonW) * 0.5;
    CGFloat buyGuardButtonY = self.containerView.height - buyGuardButtonH - kScaleWidth(20) - kSafeAreaBottomHeight;
    self.qyParm_buyGuardButton.frame = CGRectMake(buyGuardButtonX, buyGuardButtonY, buyGuardButtonW, buyGuardButtonH);
    [self.qyParm_buyGuardButton qyFunc_cornerAllCornersWithCornerRadius:buyGuardButtonH * 0.5];
    
}

- (NSArray *)qyParm_teamArrays {
    
    if (!_qyParm_teamArrays) {
        
        NSString *gold_flg = [self.data valueForKey:kHMD("gold_flg")];

        NSString *silver_flg = [self.data valueForKey:kHMD("silver_flg")];

        NSString *bronze_flg = [self.data valueForKey:kHMD("bronze_flg")];

        NSString *gold_show = [self.data valueForKey:kHMD("gold_show")];

        NSString *silver_show = [self.data valueForKey:kHMD("silver_show")];

        NSString *bronze_show = [self.data valueForKey:kHMD("bronze_show")];

        
      
        UIColor *goldColor = [gold_flg isEqualToString:@"Y"] ? kThemeColor2 : kTitleColor999;





        UIColor *silverColor = [silver_flg isEqualToString:@"Y"] ? kThemeColor2 : kTitleColor999;




  
        UIColor *bronzeColor = [bronze_flg isEqualToString:@"Y"] ? kThemeColor2 : kTitleColor999;




        
        NSString *goldString;
        NSString *silverString;
        NSString *bronzeString;
        if (self.qyParm_isHost == YES) {
            goldString = [gold_flg isEqualToString:@"Y"] ? @"可邀请" : @"不可邀请";
            silverString = [silver_flg isEqualToString:@"Y"] ? @"可邀请" : @"不可邀请";
            bronzeString = [bronze_flg isEqualToString:@"Y"] ? @"可邀请" : @"不可邀请";
        } else {
            goldString = [gold_flg isEqualToString:@"Y"] ? [NSString stringWithFormat:@"剩余%@", gold_show] : @"未开通";
            silverString = [silver_flg isEqualToString:@"Y"] ? [NSString stringWithFormat:@"剩余%@", silver_show] : @"未开通";
            bronzeString = [bronze_flg isEqualToString:@"Y"] ? [NSString stringWithFormat:@"剩余%@", bronze_show] : @"未开通";
        }
        
        
        YZERadioChooseGuardTypeModel *gold = [YZERadioChooseGuardTypeModel qyFunc_modelWithIcon:kHMD("guard_level_gold") title:goldString  textColor:goldColor];

        gold.seat_number = @"1";




        gold.qyParm_guardStatus = [gold_flg isEqualToString:@"Y"];




        gold.qyParm_guardType = YZEGuardGold;
        
       

        YZERadioChooseGuardTypeModel *silver = [YZERadioChooseGuardTypeModel qyFunc_modelWithIcon:kHMD("guard_level_silver") title:silverString  textColor:silverColor];

        silver.seat_number = @"2";




        silver.qyParm_guardStatus = [silver_flg isEqualToString:@"Y"];




        silver.qyParm_guardType = YZEGuardSilver;
        
        
        

        YZERadioChooseGuardTypeModel *bronze = [YZERadioChooseGuardTypeModel qyFunc_modelWithIcon:kHMD("guard_level_bronze") title:bronzeString  textColor:bronzeColor];

        bronze.seat_number = @"3";




        bronze.qyParm_guardStatus = [bronze_flg isEqualToString:@"Y"];




        bronze.qyParm_guardType = YZEGuardBronze;
        
        _qyParm_teamArrays = @[gold, silver , bronze];
    }
    return _qyParm_teamArrays;
}


@end
