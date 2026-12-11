
#import "QYCLA_BattleChooseTeamView.h"
#import "QYCLA_GradientLabel.h"
@interface YZEBattleChooseTeamModel : NSObject

@property (nonatomic, strong) NSArray <UIColor *> *qyParm_backgroundColors;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *value;
@property (nonatomic, copy) NSString *imageName;

@end

@implementation YZEBattleChooseTeamModel

+ (instancetype)qyFunc_modelWithTitle:(NSString *)title value:(NSString *)value qyParm_backgroundColors:(NSArray <UIColor *> *)qyParm_backgroundColors {
    
    YZEBattleChooseTeamModel *model = [[YZEBattleChooseTeamModel alloc] init];
    model.title = title;
    model.value = value;
    model.qyParm_backgroundColors = qyParm_backgroundColors;
    
    return model;
}

@end

@interface YZEBattleChooseTeamCell : UICollectionViewCell
@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UILabel *qyParm_teamLabel;

@end

@implementation YZEBattleChooseTeamCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        
        UIImageView *iconImageView = [[UIImageView alloc] init];
        [self.contentView addSubview:iconImageView];
        self.iconImageView = iconImageView;
        
        UILabel *qyParm_teamLabel = [[UILabel alloc] init];
        qyParm_teamLabel.textAlignment = NSTextAlignmentCenter;
        qyParm_teamLabel.font = kGlobelMediumFont(14);
        qyParm_teamLabel.textColor = kTitleColor222;
        [self.contentView addSubview:qyParm_teamLabel];
        self.qyParm_teamLabel = qyParm_teamLabel;
        
        
        
    }
    return self;
}

- (void)qyFunc_setCellDataWithModel:(YZEBattleChooseTeamModel *)model {
    
    self.qyParm_teamLabel.text = model.title;
    
    self.iconImageView.image = [QYCLA_Image qyFunc_imageNamed:model.imageName];
    
  
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_teamLabel.frame = self.bounds;
}

@end


@interface QYCLA_BattleChooseTeamView ()<UIGestureRecognizerDelegate, UICollectionViewDataSource, UICollectionViewDelegate>

@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, strong) NSArray *qyParm_teamArrays;


@end

static NSString *const reuseId = @"YZEBattleChooseTeamCell";
@implementation QYCLA_BattleChooseTeamView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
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
       CGFloat containerViewH = kScaleWidth(227) + kSafeAreaBottomHeight;
       CGRect containerViewF = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
       UIView *containerView = [[UIView alloc] init];
       containerView.frame = containerViewF;
       containerView.backgroundColor = kColor(0xffffff);
       [self addSubview:containerView];
       self.containerView = containerView;
       [self.containerView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft | UIRectCornerTopRight cornerRadius:kScaleWidth(8)];
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"请选择想要加入的战队";
    titleLabel.textColor = kTitleColor222;
    titleLabel.font = kGlobelMediumFont(14);
    titleLabel.textAlignment = NSTextAlignmentCenter;
    [containerView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(kScaleWidth(250), kScaleWidth(40));
    layout.minimumLineSpacing = kScaleWidth(13);
    layout.sectionInset = UIEdgeInsetsMake(0, 0, 0, 0);
    
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.delegate = self;
    collectionView.dataSource = self;
    collectionView.backgroundColor = kColor(0xffffff);
    [collectionView registerClass:[YZEBattleChooseTeamCell class] forCellWithReuseIdentifier:reuseId];
    [containerView addSubview:collectionView];
    self.collectionView = collectionView;
    
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.qyParm_teamArrays.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEBattleChooseTeamCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    YZEBattleChooseTeamModel *model = self.qyParm_teamArrays[indexPath.item];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEBattleChooseTeamModel *model = self.qyParm_teamArrays[indexPath.item];
    
    [self qyFunc_hideView];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_viewDidTouchToChooseTeamWithSeatNumber:)]) {
        [self.delegate qyFunc_viewDidTouchToChooseTeamWithSeatNumber:model.value];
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
    CGFloat titleLabelY = kScaleWidth(28);
    CGFloat titleLabelW = self.containerView.width - titleLabelX * 2;
    CGFloat titleLabelH = kScaleWidth(17);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    CGFloat collectionViewX = 0;
    CGFloat collectionViewY = kScaleWidth(58);
    CGFloat collectionViewW = self.containerView.width - collectionViewX * 2;
    CGFloat collectionViewH = kScaleWidth(146);
    self.collectionView.frame = CGRectMake(collectionViewX, collectionViewY, collectionViewW, collectionViewH);
    
}

- (NSArray *)qyParm_teamArrays {
    
    if (!_qyParm_teamArrays) {
        YZEBattleChooseTeamModel *random = [YZEBattleChooseTeamModel qyFunc_modelWithTitle:@"随机选择" value:@"" qyParm_backgroundColors:@[kColor(0xD58DFF), kThemeColor]];
        random.imageName = kHMD("battle_choose_random");

        
        YZEBattleChooseTeamModel *red = [YZEBattleChooseTeamModel qyFunc_modelWithTitle:@"选择红队" value:@"1" qyParm_backgroundColors:@[kColor(0xFF59B7), kColor(0xFF3092)]];
        red.imageName = kHMD("battle_choose_red");

        
        YZEBattleChooseTeamModel *blue = [YZEBattleChooseTeamModel qyFunc_modelWithTitle:@"选择蓝队" value:@"3" qyParm_backgroundColors:@[kColor(0x00D9EE), kColor(0x00A7FF)]];
        blue.imageName = kHMD("battle_choose_blue");

        
        _qyParm_teamArrays = @[random, red , blue];
    }
    return _qyParm_teamArrays;
}


@end
