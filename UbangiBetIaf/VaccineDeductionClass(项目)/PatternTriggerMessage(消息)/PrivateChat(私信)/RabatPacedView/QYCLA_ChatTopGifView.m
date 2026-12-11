
#import "QYCLA_ChatTopGifView.h"
#import "QYCLA_XZGiftPackageView.h"

@interface QYCLA_ChatTopGifView ()<UICollectionViewDelegate,UICollectionViewDataSource>

@property (nonatomic, strong) UICollectionView *qyParm_faceCollectionView;

@property (nonatomic, strong) UICollectionViewFlowLayout *qyParm_faceFlowLayout;

@property (nonatomic, strong) NSArray *qyParm_modelArr;

@end

@implementation QYCLA_ChatTopGifView

- (instancetype)init {
    if (self == [super init]) {
        [self initUI];
        
        [self initData];
    }
    return self;
}

- (void)initData {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/getExpression") pamameters:@{kHMD("category_id") : @"-1"} qySucHandler:^(id  _Nonnull responseObject) {




        
        NSArray *list = responseObject[@"d"][@"list"];



        NSArray *qyParm_modelArr = [NSArray yy_modelArrayWithClass:[XZGiftItemBaseModel class] json:list.yy_modelToJSONString];
        
        self.qyParm_modelArr = qyParm_modelArr;
        
        [self.qyParm_faceCollectionView reloadData];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

- (void)initUI {
    
    self.backgroundColor = [UIColor clearColor];
    
    NSInteger iconW = kScaleWidth(60);
    NSInteger iconH = kScaleWidth(60);
    
    _qyParm_faceFlowLayout = [[UICollectionViewFlowLayout alloc] init];
    _qyParm_faceFlowLayout.itemSize = CGSizeMake(iconW, iconH);
    _qyParm_faceFlowLayout.minimumLineSpacing = kMargin16;
    _qyParm_faceFlowLayout.minimumInteritemSpacing = kMargin16;
    _qyParm_faceFlowLayout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    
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
    
    if (self.qyParm_cilkGifAction) {
        self.qyParm_cilkGifAction(self.qyParm_modelArr[indexPath.row]);
    }
}

@end
