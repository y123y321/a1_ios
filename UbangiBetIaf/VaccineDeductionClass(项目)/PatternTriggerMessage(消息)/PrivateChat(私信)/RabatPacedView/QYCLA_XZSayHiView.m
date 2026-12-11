
#import "QYCLA_XZSayHiView.h"
#import "UIColor+NewTT_CLHex.h"

static CGFloat const qyParm_HI_TOTAL_TIME = 5.0;



@implementation XZSayCell


- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        
        _qyParm_imgView = [[UIImageView alloc] init];
        _qyParm_imgView.hidden = true;
        _qyParm_imgView.backgroundColor = [UIColor bm_colorGradientChangeWithSize:self.contentView.size direction:(IHGradientChangeDirectionVertical) startColor:kColor(0x00DEFF) endColor:kColor(0x00FF88)];
        [self.contentView addSubview:_qyParm_imgView];
        
        [_qyParm_imgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.contentView);
            make.height.offset(kScaleWidth(28));
            make.left.offset(kScaleWidth(5));
            make.right.offset(kScaleWidth(-5));
        }];
        
        _qyParm_hiLabel = [[UILabel alloc] init];
        _qyParm_hiLabel.textColor = kTitleColor666;
        _qyParm_hiLabel.font = kGlobelMediumFont(12);
        _qyParm_hiLabel.textAlignment = NSTextAlignmentCenter;
        _qyParm_hiLabel.backgroundColor = kColor(0xFFFFFF);
        [self.contentView addSubview:self.qyParm_hiLabel];
        
        [_qyParm_hiLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.center.equalTo(_qyParm_imgView);
            make.height.offset(kScaleWidth(23));
            make.left.equalTo(_qyParm_imgView).offset(kScaleWidth(4));
            make.right.equalTo(_qyParm_imgView).offset(kScaleWidth(-4));
        }];
        
        kCornerViewBorderRadius(_qyParm_hiLabel, kScaleWidth(23/2), 0, [UIColor clearColor]);
        kCornerViewBorderRadius(_qyParm_imgView, kScaleWidth(14), 0, [UIColor clearColor]);
        
    }
    return self;
}

@end


@interface QYCLA_XZSayHiView ()<UICollectionViewDelegate, UICollectionViewDataSource>

@property (strong, nonatomic) UICollectionView *collectionView;

@property (nonatomic, strong) NSTimer *qyParm_hiTimer;
@property (nonatomic, assign) CGFloat qyParm_hiTime;

@property (nonatomic, assign) BOOL qyParm_isCilk;

@property (nonatomic, strong) UILabel *qyParm_countdownLabel;

@property (nonatomic, strong) UIButton *qyParm_defaultBtn;

@end

@implementation QYCLA_XZSayHiView

- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        
        self.backgroundColor = kBackgroundColor;
        
        self.qyParm_hiTime = qyParm_HI_TOTAL_TIME;
        
        UIButton *button = [[UIButton alloc] init];
        [button setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("private_chat_hi")] forState:(UIControlStateNormal)];

        [self addSubview:button];
        _qyParm_defaultBtn = button;
        
        [button mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self);
            make.left.offset(kScaleWidth(15));
        }];
        
        
        self.qyParm_countdownLabel = [[UILabel alloc] init];
        self.qyParm_countdownLabel.text = @"5";




        self.qyParm_countdownLabel.hidden = YES;
        self.qyParm_countdownLabel.textAlignment = NSTextAlignmentCenter;
        self.qyParm_countdownLabel.font = kGlobelRegularFont(14);
        self.qyParm_countdownLabel.textColor = [UIColor whiteColor];
        self.qyParm_countdownLabel.backgroundColor = kRGBColor(0x000000, 0.5);
        [self addSubview:self.qyParm_countdownLabel];
        
        kCornerViewBorderRadius(self.qyParm_countdownLabel, kScaleWidth(23/2), 0, [UIColor clearColor]);
        
        [self.qyParm_countdownLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(button);
        }];
        
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
        layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        layout.minimumLineSpacing = 0;
        layout.minimumInteritemSpacing = 0;
        
        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        collectionView.showsHorizontalScrollIndicator = NO;
        collectionView.showsVerticalScrollIndicator = NO;
        collectionView.backgroundColor = kBackgroundColor;
        collectionView.delegate = self;
        collectionView.dataSource = self;
        [collectionView registerClass:[XZSayCell class] forCellWithReuseIdentifier:kHMD("XZSayCell")];


        [self addSubview:collectionView];
        self.collectionView = collectionView;
        
        [collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.bottom.right.equalTo(self);
            make.left.equalTo(button.mas_right).offset(kScaleWidth(15));
        }];
        
    }
    return self;
}

- (void)setTitles:(NSArray *)titles {
    _titles = titles;
    [self.collectionView reloadData];
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    
    return self.titles.count;
    
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    XZSayCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("XZSayCell") forIndexPath:indexPath];


    
    cell.qyParm_hiLabel.text = self.titles[indexPath.row][kHMD("say_hi_content")];

    
    return cell;
    
}

- (CGSize)collectionView:( UICollectionView *)collectionView layout:( UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:( NSIndexPath *)indexPath {
    NSString *content = self.titles[indexPath.row][kHMD("say_hi_content")];

    return CGSizeMake([content qyFunc_sizeWithFont:kGlobelMediumFont(12) maxH:kScaleWidth(30)].width + kScaleWidth(50), kScaleWidth(30));
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    if (_qyParm_isCilk) {
        return;
    }
    
    if (_qyParm_cilkTitleAction) {
        _qyParm_cilkTitleAction(self.titles[indexPath.row][kHMD("say_hi_content")]);

    }
    
    _qyParm_isCilk = YES;
    if (!self.qyParm_hiTimer) {
        self.qyParm_hiTimer = [NSTimer timerWithTimeInterval:0.1 target:self selector:@selector(qyFunc_hiTimeAction) userInfo:nil repeats:YES];
        [[NSRunLoop mainRunLoop] addTimer:self.qyParm_hiTimer forMode:NSRunLoopCommonModes];
    }
}

- (void)qyFunc_hiTimeAction {
    
    self.qyParm_hiTime -= 0.1;
    if (self.qyParm_hiTime <= 0) {
        self.qyParm_hiTime = qyParm_HI_TOTAL_TIME;
        if (self.qyParm_hiTimer) {
            [self.qyParm_hiTimer invalidate];
            self.qyParm_hiTimer = 0;
        }
        _qyParm_isCilk = NO;
        self.qyParm_countdownLabel.hidden = YES;
        self.qyParm_countdownLabel.text = @"5";




    } else {
        self.qyParm_countdownLabel.hidden = NO;
        self.qyParm_countdownLabel.text = [NSString stringWithFormat:kHMD("%.0f"),self.qyParm_hiTime];



    }
}



@end
