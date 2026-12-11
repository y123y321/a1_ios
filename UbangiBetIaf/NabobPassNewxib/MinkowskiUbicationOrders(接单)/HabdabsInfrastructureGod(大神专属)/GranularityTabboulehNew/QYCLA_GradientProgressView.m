
#import "QYCLA_GradientProgressView.h"
#import "QYCLA_CompanyCell.h"

@interface QYCLA_GradientProgressView ()

@property (nonatomic, strong) CALayer *ffPF_bgLayer;
@property (nonatomic, strong) CAGradientLayer *ffPF_gradientLayer;

@end

@implementation QYCLA_GradientProgressView

- (CALayer *)ffPF_bgLayer {
    if (!_ffPF_bgLayer) {
        _ffPF_bgLayer = [CALayer layer];
        _ffPF_bgLayer.bounds = CGRectMake(0, 0, self.frame.size.width, self.frame.size.height);
        _ffPF_bgLayer.anchorPoint = CGPointMake(0, 0);
        _ffPF_bgLayer.backgroundColor = self.ffPF_bgProgressColor.CGColor;
        _ffPF_bgLayer.cornerRadius = self.frame.size.height / 2.;
        [self.layer addSublayer:_ffPF_bgLayer];
    }
    return _ffPF_bgLayer;
}

- (CAGradientLayer *)ffPF_gradientLayer {
    if (!_ffPF_gradientLayer) {
        _ffPF_gradientLayer = [CAGradientLayer layer];
        _ffPF_gradientLayer.bounds = CGRectMake(0, 0, self.frame.size.width * self.progress, self.frame.size.height);
        _ffPF_gradientLayer.startPoint = CGPointMake(0, 0);
        _ffPF_gradientLayer.endPoint = CGPointMake(1, 0);
        _ffPF_gradientLayer.anchorPoint = CGPointMake(0, 0);
        NSArray *ffPF_colorArr = self.ffPF_colorArr;
        _ffPF_gradientLayer.colors = ffPF_colorArr;
        _ffPF_gradientLayer.cornerRadius = self.frame.size.height / 2.;
        [self.layer addSublayer:_ffPF_gradientLayer];
    }
    return _ffPF_gradientLayer;
}


- (void)setProgress:(CGFloat)progress {
    _progress = progress;
    [self updateView];
}

- (void)setFfPF_colorArr:(NSArray *)ffPF_colorArr {
    if (ffPF_colorArr.count >= 2) {
        _ffPF_colorArr = ffPF_colorArr;
        [self updateView];
    }else {
        kLog(@">>>>>颜色数组个数小于2，显示默认颜色");
    }
}


- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self config];
        [self simulateViewDidLoad];
        self.ffPF_colorArr = @[(id)kThemeColor.CGColor,(id)kThemeColor.CGColor];
        self.progress = 0;
    }
    return self;
}

- (void)simulateViewDidLoad {
    [self addSubViewTree];
}

- (void)config {
    self.ffPF_bgProgressColor = kThemeAlphaColor(0.1);
}

- (void)addSubViewTree {
    [self ffPF_bgLayer];
    [self ffPF_gradientLayer];
}

- (void)updateView {
    self.ffPF_gradientLayer.bounds = CGRectMake(0, 0, self.width * self.progress, self.height);
    self.ffPF_gradientLayer.colors = self.ffPF_colorArr;
}
- (void)setFfPF_bgProgressColor:(UIColor *)ffPF_bgProgressColor {
    _ffPF_bgProgressColor = ffPF_bgProgressColor;
    _ffPF_bgLayer.backgroundColor = self.ffPF_bgProgressColor.CGColor;
}
@end



@interface XZDefaultCell ()<UICollectionViewDataSource, UICollectionViewDelegate>

@property (strong, nonatomic) UIImageView *leftImgView;
@property (strong, nonatomic) UILabel *textLab;

@property (strong, nonatomic) UIImageView *rightImgView;

@property (strong, nonatomic) UIView *lineView;




@property (nonatomic, strong) UICollectionView *categoryCollectionView;


@end

@implementation XZDefaultCell


- (instancetype)init {
    if (self == [super init]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    [self addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        if (self.cilkAction) {
            self.cilkAction();
        }
    }]];
    
    
    
    self.leftImgView = [[UIImageView alloc] init];
    [self addSubview:self.leftImgView];

    self.textLab = [[UILabel alloc] init];
    self.textLab.textColor = kTitleColor222;
    self.textLab.font = kGlobelRegularFont(14);
    [self addSubview:self.textLab];

    self.rightImgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("right_new")]];

    [self addSubview:self.rightImgView];

    [self.leftImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kMargin16);
        make.centerY.equalTo(self);
    }];

    [self.textLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.leftImgView.mas_right).offset(kScaleWidth(8));
        make.centerY.equalTo(self.leftImgView);
    }];

    [self.rightImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self);
        make.right.equalTo(self).offset(-kMargin16);
    }];
    
    self.rightSwitch = [[UISwitch alloc] init];
    self.rightSwitch.hidden = true;
    [self.rightSwitch addTarget:self action:@selector(switchAction:) forControlEvents:UIControlEventValueChanged];
    [self addSubview:self.rightSwitch];
    
    [self.rightSwitch mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.right.equalTo(self.rightImgView);
    }];
    
    self.descLab = [[UILabel alloc] init];
    self.descLab.textColor = kTitleColor222;
    self.descLab.font = kGlobelRegularFont(14);
    self.descLab.hidden = true;
    [self addSubview:self.descLab];

    [self.descLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self);
        make.right.equalTo(self.rightImgView.mas_left).offset(-4);
    }];


    self.lineView = [[UIView alloc] init];
    self.lineView.backgroundColor = kLineColor;
    self.lineView.hidden = true;
    [self addSubview:self.lineView];

    [self.lineView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self);
        make.left.offset(kMargin16);
        make.right.offset(-kMargin16);
        make.height.offset(1);
    }];
    
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.itemSize = CGSizeMake(kScaleWidth(44), kScaleWidth(18));
    layout.minimumInteritemSpacing = kScaleWidth(8);
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.hidden = true;
    collectionView.showsHorizontalScrollIndicator = NO;
    collectionView.backgroundColor = kWhiteColor;
    [collectionView registerClass:[WQWCompanyCategoryDetailCell class] forCellWithReuseIdentifier:kHMD("WQWCompanyCategoryDetailCell")];

    collectionView.semanticContentAttribute = UISemanticContentAttributeForceRightToLeft;
    [self addSubview:collectionView];
    self.categoryCollectionView = collectionView;
    
   
    [self.categoryCollectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self);
        make.right.equalTo(self.rightImgView.mas_left).offset(-4);
        make.left.offset(120);
        make.height.offset(kScaleWidth(30));
    }];
}

- (void)switchAction:(UISwitch *)sender {
    
    if (_seltedAction) {
        _seltedAction(sender.isOn);
    }
    
}

- (void)setLeftImgName:(NSString *)imgname title:(NSString *)title isShowRight:(BOOL)isShow {
    
    self.leftImgView.image = kIMAGEMake(imgname);
    self.textLab.text = title;
    self.rightImgView.hidden = !isShow;
}

- (void)setTitle:(NSString *)title isShowSWitch:(BOOL)isShowSWitch {
    
    self.textLab.text = title;
    self.rightSwitch.hidden = !isShowSWitch;
    self.rightImgView.hidden = isShowSWitch;
}

- (void)setTitle:(NSString *)title desLab:(NSString *)desLab {
    self.textLab.text = title;
    self.descLab.text = desLab;
    self.descLab.hidden = false;
}

- (void)setNeedLine:(BOOL)needLine {
    _needLine = needLine;
    
    self.lineView.hidden = !needLine;
}


- (void)setTips:(NSArray *)tips {
    _tips = tips;
    
    self.categoryCollectionView.hidden = false;
    [self.categoryCollectionView reloadData];
}


- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1 ;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.tips
    .count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    WQWCompanyCategoryDetailCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("WQWCompanyCategoryDetailCell") forIndexPath:indexPath];

    [cell.qyParm_titleLab setText:self.tips
     [indexPath.row]];
    
    return cell;
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    CGFloat w = [self.tips[indexPath.row] widthForFont:kGlobelRegularFont(10)];
    return CGSizeMake(w + kScaleWidth(10), kScaleWidth(18));
}


@end
