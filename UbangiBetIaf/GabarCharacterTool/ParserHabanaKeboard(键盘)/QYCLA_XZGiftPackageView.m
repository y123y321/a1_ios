
#import "QYCLA_XZGiftPackageView.h"


@implementation XZGiftBaseCell


- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        [self initUI];
    }
    return self;
}


- (void)initUI {
    
    CGFloat qyParm_iconWH = kScaleWidth(49);
    
    _animatedImgView = [[QYCLA_BUserBoxImageView alloc] init];
    [self.contentView addSubview:_animatedImgView];
    
    self.qyParm_infoLabel = [[UILabel alloc] init];
    self.qyParm_infoLabel.textColor = kColor(0xacacac);
    self.qyParm_infoLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:self.qyParm_infoLabel];
    
    [_animatedImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(14));
        make.centerX.equalTo(self.contentView);
        make.size.mas_equalTo(CGSizeMake(qyParm_iconWH, qyParm_iconWH));
    }];
    
    [self.qyParm_infoLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(_animatedImgView.mas_bottom).offset(kScaleWidth(4));
        make.centerX.equalTo(_animatedImgView);
    }];
    
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        
    });
    
}

- (void)setQyParm_baseModel:(XZGiftItemBaseModel *)qyParm_baseModel {
    _qyParm_baseModel = qyParm_baseModel;
    
    [_animatedImgView qyFunc_setImageWithUrl:qyParm_baseModel.expression_gif_image];
    _qyParm_infoLabel.text = qyParm_baseModel.expression_name;
}

@end


@interface QYCLA_XZGiftPackageView ()<UICollectionViewDelegate,UICollectionViewDataSource>

@property (nonatomic, strong) UICollectionView *qyParm_faceCollectionView;

@property (nonatomic, strong) UICollectionViewFlowLayout *qyParm_faceFlowLayout;

@property (nonatomic, strong) NSArray *qyParm_modelArr;


@end

@implementation QYCLA_XZGiftPackageView

- (instancetype)init {
    if (self == [super init]) {
        [self initUI];
        
    }
    return self;
}

- (void)setQyParm_classModel:(QYCLA_GiftClassModel *)qyParm_classModel {
    _qyParm_classModel = qyParm_classModel;
    [self initData];
}

- (void)initData {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/getExpression") pamameters:@{kHMD("category_id") : self.qyParm_classModel.expression_category_id} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSArray *list = responseObject[@"d"][@"list"];




        
        NSArray *qyParm_modelArr = [NSArray yy_modelArrayWithClass:[XZGiftItemBaseModel class] json:list.yy_modelToJSONString];
        
        self.qyParm_modelArr = qyParm_modelArr;
        
        [self.qyParm_faceCollectionView reloadData];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

- (void)initUI {
    
    self.backgroundColor = kBackgroundColor;
    
    NSInteger iconW = kWidth/4;
    NSInteger iconH = kScaleWidth(88);
    
    _qyParm_faceFlowLayout = [[UICollectionViewFlowLayout alloc] init];
    _qyParm_faceFlowLayout.itemSize = CGSizeMake(iconW, iconH);
    _qyParm_faceFlowLayout.minimumLineSpacing = 0;
    _qyParm_faceFlowLayout.minimumInteritemSpacing = 0;
    
    _qyParm_faceCollectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:_qyParm_faceFlowLayout];
    [_qyParm_faceCollectionView registerClass:[XZGiftBaseCell class] forCellWithReuseIdentifier:kHMD("XZGiftBaseCell")];


    
    _qyParm_faceCollectionView.delegate = self;
    _qyParm_faceCollectionView.dataSource = self;
    _qyParm_faceCollectionView.showsHorizontalScrollIndicator = NO;
    _qyParm_faceCollectionView.showsVerticalScrollIndicator = NO;
    _qyParm_faceCollectionView.backgroundColor = self.backgroundColor;
    [self addSubview:_qyParm_faceCollectionView];
    
    [self.qyParm_faceCollectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    
    UISwipeGestureRecognizer *recognizer = [[UISwipeGestureRecognizer alloc]initWithTarget:self action:@selector(handleSwipeFrom)];
    [recognizer setDirection:(UISwipeGestureRecognizerDirectionRight)];
    [_qyParm_faceCollectionView addGestureRecognizer:recognizer];
}


- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    XZGiftBaseCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("XZGiftBaseCell") forIndexPath:indexPath];


    cell.qyParm_baseModel = self.qyParm_modelArr[indexPath.row];
    return cell;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.qyParm_modelArr.count;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    if (_delegate && [_delegate respondsToSelector:@selector(qyFunc_didSeletedModel:)]) {
        [_delegate qyFunc_didSeletedModel:self.qyParm_modelArr[indexPath.row]];
    }
}

- (void)handleSwipeFrom {
    kLog(@"触发手势~");
    [QYCLA_MGJRouter openURL:kHMD("xz_/hideeGift")];



    SendMessage(kHMD("xz_/hideeGift"), nil);



}

@end
