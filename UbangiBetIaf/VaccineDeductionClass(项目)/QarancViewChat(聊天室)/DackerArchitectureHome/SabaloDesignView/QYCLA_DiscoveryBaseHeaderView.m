
#import "QYCLA_DiscoveryBaseHeaderView.h"
#import "WHC_AutoLayout.h"
#import <SVGA.h>

@implementation YZEDiscoveryBaseFunctionModel


+ (instancetype)qyFunc_modelWithIcon:(NSString *)icon title:(NSString *)title qyParm_touchHandler:(void (^)(void))qyParm_touchHandler {
    
    YZEDiscoveryBaseFunctionModel *model = [[YZEDiscoveryBaseFunctionModel alloc] init];
    model.title = title;
    model.icon = icon;
    model.qyParm_touchHandler = qyParm_touchHandler;
    
    return model;
}


+ (instancetype)qyFunc_modelWithIcon:(NSString *)icon title:(NSString *)title qyParm_subTitle:(NSString *)qyParm_subTitle type:(YZEDiscoveryFunctionShowType)showType qyParm_touchHandler:(void (^)(void))qyParm_touchHandler{
    
    YZEDiscoveryBaseFunctionModel *model = [[YZEDiscoveryBaseFunctionModel alloc] init];
    model.title = title;
    model.icon = icon;
    model.qyParm_touchHandler = qyParm_touchHandler;
    model.type = showType;
    model.subTitle = qyParm_subTitle;
    return model;
}

@end





@interface YZEDiscoveryNewBaseHeaderCell : UICollectionViewCell<SVGAPlayerDelegate>

@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UILabel *titleLabel;

@property (nonatomic, strong) UIImageView *qyParm_titleImgView;

@property (nonatomic, weak) UILabel *qyParm_subTitleLabel;

@property (nonatomic, weak) UIView *qyParm_iconView;

@property (nonatomic, strong) SVGAPlayer *player;

@property (nonatomic, strong) SVGAParser *parse;

@property (nonatomic, strong) UIImageView *qyParm_rightImgView;
@end

@implementation YZEDiscoveryNewBaseHeaderCell

- (instancetype)initWithFrame:(CGRect)frame{
    
    if (self = [super initWithFrame:frame]) {
        
        UIImageView *iconImageView = [[UIImageView alloc] init];
        [self.contentView addSubview:iconImageView];
        self.iconImageView = iconImageView;
        [iconImageView whc_AutoSize:0 top:0 right:0 bottom:0];
        

        UILabel *titleLabel = [[UILabel alloc] init];
        titleLabel.textColor = kColor(0xffffff);
        titleLabel.font = kGlobelRegularFont(12);
        [self.contentView addSubview:titleLabel];
        self.titleLabel = titleLabel;
        
        titleLabel.whc_LeftSpace(kScaleWidth(5)).whc_TopSpace(kScaleWidth(8));
        
        _qyParm_titleImgView = [[UIImageView alloc] init];
        [self.contentView addSubview:_qyParm_titleImgView];
        _qyParm_titleImgView.whc_LeftSpace(kScaleWidth(5)).whc_TopSpace(kScaleWidth(8));
        
        UILabel *qyParm_subTitleLabel = [[UILabel alloc] init];
        qyParm_subTitleLabel.textColor = kColor(0xffffff);
        qyParm_subTitleLabel.font = kGlobelRegularFont(10);
        [self.contentView addSubview:qyParm_subTitleLabel];
        self.qyParm_subTitleLabel = qyParm_subTitleLabel;
        qyParm_subTitleLabel.whc_LeftSpace(kScaleWidth(5)).whc_TopSpaceToView(kScaleWidth(2), _qyParm_titleImgView);
        
        
        UIView *qyParm_iconView = [UIView new];
        [self.contentView addSubview:qyParm_iconView];
        qyParm_iconView.whc_LeftSpace(0).whc_TopSpaceToView(10, _qyParm_titleImgView).whc_RightSpace(0).whc_BottomSpace(0);
        UIImageView *img1 = [UIImageView new];
        img1.tag = 1;
        [qyParm_iconView addSubview:img1];
        img1.whc_Size(kScaleWidth(22), kScaleWidth(22)).whc_TopSpace(2).whc_LeftSpace(kScaleWidth(20));
        
        UIImageView *img2 = [UIImageView new];
        img2.tag = 2;
        [qyParm_iconView addSubview:img2];
        img2.whc_Size(kScaleWidth(18), kScaleWidth(18)).whc_CenterYToView(0, img1).whc_RightSpaceToView(-4, img1);

        UIImageView *img3 = [UIImageView new];
        img3.tag = 3;
        [qyParm_iconView addSubview:img3];
        img3.whc_Size(kScaleWidth(18), kScaleWidth(18)).whc_CenterYToView(0, img1).whc_LeftSpaceToView(-4, img1);

        
        [qyParm_iconView bringSubviewToFront:img1];
        
        
        qyParm_iconView.hidden = true;
        self.qyParm_iconView = qyParm_iconView;
        qyParm_subTitleLabel.hidden = true;
        
        [qyParm_iconView.subviews enumerateObjectsUsingBlock:^(__kindof UIView * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            obj.layer.masksToBounds = true;
            CGFloat radius = kScaleWidth(9);
            if (obj.tag == 1) {
                radius = kScaleWidth(11);
            }
            obj.layer.cornerRadius = radius;
            obj.layer.borderColor = [UIColor whiteColor].CGColor;
            obj.layer.borderWidth = 0.3;
            obj.hidden = true;
        }];
        
        [self.iconImageView addSubview:self.player];

        CGFloat playerW = kScaleWidth(52);
        CGFloat playerH = kScaleWidth(36);
        self.player.whc_RightSpace(0).whc_Size(playerW, playerH).whc_BottomSpace(kScaleWidth(10));
        
        self.qyParm_rightImgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("home_fistr_icon")]];

        self.qyParm_rightImgView.hidden = true;
        self.qyParm_rightImgView.layer.anchorPoint = CGPointMake(1, 1);
        [self addSubview:self.qyParm_rightImgView];
        self.qyParm_rightImgView.whc_RightSpaceToView(-kMargin20, self).whc_BottomSpaceEqualViewOffset(self, -kMargin20);
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
}


- (void)qyFunc_setCellDataWithModel:(YZEDiscoveryBaseFunctionModel *)model {
    self.qyParm_iconView.hidden = true;
    self.qyParm_subTitleLabel.hidden = true;

    self.iconImageView.image = [QYCLA_Image qyFunc_imageNamed:model.icon];
    self.qyParm_titleImgView.image = [UIImage imageNamed:model.title];
    
    if (model.type == YZEDiscoveryFunctionShowDetailType) {
        self.qyParm_subTitleLabel.hidden = false;
        self.qyParm_subTitleLabel.text = model.subTitle;
        self.player.hidden = true;
    }else if (model.type == YZEDiscoveryFunctionShowIconType){
        self.qyParm_iconView.hidden = false;
        if (model.technician_show_avatar.isNotBlank) {
            NSArray *strArr = [model.technician_show_avatar componentsSeparatedByString:@","];




            for (int i = 0; i< strArr.count; i++) {
                UIImageView *img1 = [self.qyParm_iconView viewWithTag:i+1];
                [img1 qyFunc_setImageWithUrl:strArr[i]];
                img1.hidden = false;
            }
        }
        self.player.hidden = true;
    } else if (model.type == YZEDiscoveryFunctionShowIconSVGA) {
        self.qyParm_subTitleLabel.hidden = false;
        self.qyParm_subTitleLabel.text = model.subTitle;
        self.player.hidden = false;
        kWeakObj(self);
        [self.parse parseWithNamed:kHMD("header_dt") inBundle:[QYCLA_Image bundle] completionBlock:^(SVGAVideoEntity * _Nonnull videoItem) {

            kStrongObj(self);
            if (videoItem != nil) {
                self.player.videoItem = videoItem;
                [self.player startAnimation];
            }
        }  failureBlock:^(NSError * _Nonnull error) {
            kLog(@"--%@", error);
        }];
        
    }
    
    if ([model.title isEqualToString:@"放肆歌唱"]) {
        self.qyParm_rightImgView.hidden = false;
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            CABasicAnimation* animation = [CABasicAnimation animationWithKeyPath:kHMD("transform.rotation.z")];

            animation.toValue = [NSNumber numberWithFloat:M_PI/15];
            animation.duration = 1;  
            animation.repeatCount = MAXFLOAT;  
            animation.autoreverses = true;
            [self.qyParm_rightImgView.layer addAnimation:animation forKey:kHMD("animation")];

        });
    } else {
        self.qyParm_rightImgView.hidden = true;
    }
    
}

- (SVGAParser *)parse {
    if (!_parse) {
        _parse = [[SVGAParser alloc]init];
    }
    return _parse;
}

- (SVGAPlayer *)player {
    if (!_player) {
        _player = [[SVGAPlayer alloc]initWithFrame:CGRectZero];
        _player.delegate = self;
        _player.hidden = YES;
        _player.clearsAfterStop = YES;
    }
    return _player;
}
@end


@interface QYCLA_DiscoveryBaseHeaderView ()<UICollectionViewDelegate, UICollectionViewDataSource>
@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, strong) NSArray *qyParm_functionArray;
@end
static NSString * const qyParm_functionId = @"YZEDiscoveryNewBaseHeaderCell";
@implementation QYCLA_DiscoveryBaseHeaderView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}


- (void)qyFunc_setUpView {
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(kScaleWidth(79), kScaleWidth(89));
    layout.minimumLineSpacing = kScaleWidth(10);
    layout.minimumInteritemSpacing = 0;
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.sectionInset = UIEdgeInsetsMake(0, kScaleWidth(15), 0, kScaleWidth(15));
    
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.backgroundColor = [UIColor clearColor];
    collectionView.showsVerticalScrollIndicator = NO;
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.bounces = false;
    [collectionView registerClass:[YZEDiscoveryNewBaseHeaderCell class] forCellWithReuseIdentifier:qyParm_functionId];
    [self addSubview:collectionView];
    self.collectionView = collectionView;
    
}

- (void)setDataSource:(id<YZEDiscoveryBaseHeaderViewDataSource>)dataSource{
    _dataSource = dataSource;
    
    NSArray *array = [self.dataSource qyFunc_modelInheaderView:self];
    
    self.qyParm_functionArray = array;
    
    [self.collectionView reloadData];
    
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.qyParm_functionArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEDiscoveryNewBaseHeaderCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:qyParm_functionId forIndexPath:indexPath];
    
    YZEDiscoveryBaseFunctionModel *model = self.qyParm_functionArray[indexPath.item];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEDiscoveryBaseFunctionModel *model = self.qyParm_functionArray[indexPath.item];
    
    if (model.qyParm_touchHandler) {
        model.qyParm_touchHandler();
    }
    
}

- (void)layoutSubviews {
    [super layoutSubviews];


    
    self.collectionView.frame = self.bounds;
   
 
}

@end
