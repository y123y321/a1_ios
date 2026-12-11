
#import "QYCLA_XZTransparentPopView.h"
#import "LEEAlert.h"
#import "QYCLA_WebBaseController.h"
#import "WHC_AutoLayout.h"

@implementation XTransparentModel



@end

@interface XZTransparentCell : UICollectionViewCell

@property (strong, nonatomic) UIImageView *qyParm_ceramicImgView;

@property (strong, nonatomic) UIImageView *centerImgView;
@property (strong, nonatomic) UILabel *titleLabel;

@property (strong, nonatomic) XTransparentModel *model;

@property (assign, nonatomic) BOOL qyParm_isAdd;

@end

@implementation XZTransparentCell

- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    UIImageView *centerImgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("img_light_more")]];

    [self.contentView addSubview:centerImgView];
    _centerImgView = centerImgView;
    [centerImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self);
    }];
    
    UIImageView *qyParm_titleImgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("img_stars_more")]];

    [self.contentView addSubview:qyParm_titleImgView];
    
    [qyParm_titleImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(centerImgView);
    }];
    
    
    CGFloat wh = kScaleWidth(68);
    self.qyParm_ceramicImgView = [[UIImageView alloc] init];
    [self.contentView addSubview:self.qyParm_ceramicImgView];
    [self.qyParm_ceramicImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(centerImgView);
        make.size.mas_equalTo(CGSizeMake(wh, wh));
    }];
    
    self.titleLabel = [[UILabel alloc] init];
//    self.titleLabel.numberOfLines = 0;
    self.titleLabel.textColor = [UIColor whiteColor];
    self.titleLabel.font = kGlobelMediumFont(14);
    self.titleLabel.textAlignment = NSTextAlignmentCenter;
    [self.contentView addSubview:self.titleLabel];
    
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_ceramicImgView.mas_bottom).offset(kScaleWidth(14));
        make.centerX.offset(0);
//        make.left.offset(kScaleWidth(15));
//        make.right.offset(-kScaleWidth(15));
    }];
    
}
- (void)setModel:(XTransparentModel *)model {
    _model = model;
    [self.qyParm_ceramicImgView qyFunc_setImageWithUrl:model.icon];
    self.titleLabel.text = [NSString stringWithFormat:@"%@x%@",model.name,model.number];
    [self qyFunc_startAnimation];
}


- (void)qyFunc_startAnimation {
    
    
    CABasicAnimation *rotateAnimation = [CABasicAnimation animationWithKeyPath:kHMD("transform.rotation")];

    rotateAnimation.fromValue = [NSNumber numberWithFloat:0.0];
    rotateAnimation.toValue = [NSNumber numberWithFloat:M_PI * 2];
    rotateAnimation.duration = 3;
    rotateAnimation.removedOnCompletion = NO;
    rotateAnimation.fillMode = kCAFillModeForwards;
    rotateAnimation.repeatCount = MAXFLOAT;
    [self.centerImgView.layer addAnimation:rotateAnimation forKey:kHMD("fix")];

}


@end



@interface QYCLA_XZTransparentPopView ()<UICollectionViewDelegate,UICollectionViewDataSource>


@property (strong, nonatomic) UICollectionView *collectionView;

@property (strong, nonatomic) UIImageView *qyParm_clImgView;

@property (strong, nonatomic) UIImageView *centerImgView;
@property (strong, nonatomic) UIImageView *qyParm_xxImgView;
@property (strong, nonatomic) UIImageView *qyParm_titleImgView;
@property (strong, nonatomic) UILabel *titleLabel;

@property (strong, nonatomic) UIButton *qyParm_sendBtn;

@end

@implementation QYCLA_XZTransparentPopView

- (instancetype)init {
    if (self == [super init]) {
        self.frame = CGRectMake(0, 0, kWidth - kMargin20*2, kScaleWidth(360));
        [self setupUI];
    }
    return self;
}


- (void)setupUI {
    
    UIImageView *bg = [UIImageView qyFunc_markImageByName:@"box_gift_bg"];
    [self addSubview:bg];
    
    UIImageView *centerImgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("img_light_pop")]];

    [self addSubview:centerImgView];
    _centerImgView = centerImgView;
    
    [centerImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self);
    }];
    
    UIImageView *qyParm_titleImgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("img_font_pop")]];
    qyParm_titleImgView.contentMode = UIViewContentModeScaleAspectFill;
    [self addSubview:qyParm_titleImgView];
    _qyParm_titleImgView = qyParm_titleImgView;
    
    [qyParm_titleImgView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(30));
        make.centerX.equalTo(self);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(138), kScaleWidth(40)));
    }];

    UIImageView *qyParm_xxImgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("img_stars_pop")]];

    [self addSubview:qyParm_xxImgView];
    _qyParm_xxImgView = qyParm_xxImgView;
    
    [qyParm_xxImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(centerImgView);
    }];
    
    _qyParm_clImgView = [[UIImageView alloc] init];
    [self addSubview:_qyParm_clImgView];
    
    [_qyParm_clImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(104), kScaleWidth(104)));
        make.center.equalTo(centerImgView);
    }];
    
    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.numberOfLines = 0;
    self.titleLabel.textColor = [UIColor whiteColor];
    self.titleLabel.font = kGlobelMediumFont(14);
    self.titleLabel.textAlignment = NSTextAlignmentCenter;
    [self addSubview:self.titleLabel];
    
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(_qyParm_clImgView.mas_bottom).offset(kMargin20);
        make.centerX.equalTo(_qyParm_clImgView);
    }];
    
    
    [self addSubview:self.collectionView];
    [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.offset(kWidth - kMargin20*3);
//        make.width.equalTo(self).multipliedBy(0.9);
        make.centerX.equalTo(self);
        make.top.equalTo(self.qyParm_titleImgView.mas_bottom);
        make.height.offset(kScaleWidth(200));
    }];
    
    [self addSubview:self.qyParm_sendBtn];
    self.qyParm_sendBtn.whc_Size(kScaleWidth(40), kScaleWidth(40)).whc_CenterXToView(0, _qyParm_clImgView).whc_TopSpaceToView(kMargin20, _titleLabel);
    
    bg.whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpace(0).whc_BottomSpaceToView(-20, self.qyParm_sendBtn);

    
    MJWeakSelf;
    [self.qyParm_sendBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        
        [LEEAlert closeWithCompletionBlock:^{
            
         
        }];
        
        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            if (!weakSelf.qyParm_btn_href.isNotBlank) return;
            QYCLA_WebBaseController *vc = [[QYCLA_WebBaseController alloc] init];
            vc.url = weakSelf.qyParm_btn_href;
            [[QYCLA_YZEGlobalTool getCurrentUIVC].navigationController pushViewController:vc animated:true];
        });
        
    }];
    
}

- (void)setModelData:(NSArray<XTransparentModel *> *)data{
    _data = data;
//    if (_data.count == 1) {
//        self.centerImgView.hidden = false;
//        self.titleLabel.hidden = false;
//        self.qyParm_clImgView.hidden = false;
//        self.qyParm_xxImgView.hidden = false;
//        self.collectionView.hidden = true;
//        XTransparentModel *model = _data.firstObject;
//        [self.qyParm_clImgView qyFunc_setImageWithUrl:model.icon];
//        self.titleLabel.text = [NSString stringWithFormat:
//                                @"%@\nx%@",model.name,model.number];
//        [self qyFunc_startAnimation];
//    } else {
        self.centerImgView.hidden = true;
        self.titleLabel.hidden = true;
        self.qyParm_clImgView.hidden = true;
        self.qyParm_xxImgView.hidden = true;
        self.collectionView.hidden = false;
        [self.collectionView reloadData];
        self.qyParm_sendBtn.whc_TopSpaceToView(30, self.collectionView);
//    }
//    if (_data.count == 2) {
//        self.qyParm_sendBtn.whc_TopSpaceToView(kScaleWidth(180), _qyParm_titleImgView);
//    }
}


- (void)setData:(NSArray *)data {
    _data = data;
    _data = [NSArray yy_modelArrayWithClass:[XTransparentModel class] json:data.yy_modelToJSONString];
    [self setModelData:_data];
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event{
    if(self.touchBlock){
        self.touchBlock();
    }
}

- (UIButton *)qyParm_sendBtn {
    if (!_qyParm_sendBtn) {
        _qyParm_sendBtn = [[UIButton alloc] init];
        [_qyParm_sendBtn setBackgroundImage:kIMAGEMake(@"recharge_close") forState:UIControlStateNormal];
        [_qyParm_sendBtn setTitleColor:kThemeColor forState:(UIControlStateNormal)];
        _qyParm_sendBtn.titleLabel.font = kGlobelMediumFont(16);
        [_qyParm_sendBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
            [LEEAlert closeWithCompletionBlock:nil];
        }];
    }
    return _qyParm_sendBtn;
}

- (UICollectionView *)collectionView {
    if (!_collectionView) {
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
        layout.scrollDirection = UICollectionViewScrollDirectionVertical;
        layout.minimumLineSpacing = 0;
        layout.minimumInteritemSpacing = 0;
        layout.itemSize = CGSizeMake(kScaleWidth(100), kScaleWidth(130));
        
        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        collectionView.showsHorizontalScrollIndicator = NO;
        collectionView.showsVerticalScrollIndicator = true;
        collectionView.backgroundColor = [UIColor clearColor];
        collectionView.delegate = self;
        collectionView.dataSource = self;
        [collectionView registerClass:[XZTransparentCell class] forCellWithReuseIdentifier:kHMD("XZTransparentCell")];


        self.collectionView = collectionView;
    }
    return _collectionView;
}


- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    XZTransparentCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("XZTransparentCell") forIndexPath:indexPath];


    cell.model = self.data[indexPath.row];
    return cell;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    
    return self.data.count;
}

- (void)qyFunc_startAnimation {
    CABasicAnimation *rotateAnimation = [CABasicAnimation animationWithKeyPath:kHMD("transform.rotation")];

    rotateAnimation.fromValue = [NSNumber numberWithFloat:0.0];
    rotateAnimation.toValue = [NSNumber numberWithFloat:M_PI * 2];
    rotateAnimation.duration = 3;
    rotateAnimation.removedOnCompletion = NO;
    rotateAnimation.fillMode = kCAFillModeForwards;
    rotateAnimation.repeatCount = MAXFLOAT;
    [self.centerImgView.layer addAnimation:rotateAnimation forKey:@""];




}

- (void)setQyParm_title_img_url:(NSString *)qyParm_title_img_url {
    _qyParm_title_img_url = qyParm_title_img_url;
    
    [_qyParm_titleImgView yy_setImageWithURL:[NSURL URLWithString:qyParm_title_img_url] options:(YYWebImageOptionProgressiveBlur|YYWebImageOptionProgressive)];
    
}

- (void)setQyParm_btn_img_url:(NSString *)qyParm_btn_img_url {
    _qyParm_btn_img_url = qyParm_btn_img_url;
    

//    [_qyParm_sendBtn yy_setImageWithURL:[NSURL URLWithString:qyParm_btn_img_url] forState:(UIControlStateNormal) options:YYWebImageOptionProgressiveBlur|YYWebImageOptionProgressive];
    
    
}

- (void)setQyParm_btn_href:(NSString *)qyParm_btn_href {
    _qyParm_btn_href = qyParm_btn_href;
}

@end
