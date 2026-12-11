
#import "QYCLA_LevelBaseBottomView.h"
#import "QYCLA_CharmLevelStatementTitleView.h"
#import "QYCLA_CharmLevelStatementExperienceView.h"
#import "QYCLA_RichLevelStatementTitleView.h"
#import "QYCLA_RichLevelStatementExperienceView.h"
#import "QYCLA_BaseGradeFoodView.h"
#import "QYCLA_LevelBaseModel.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_LevelBaseBottomView ()<UICollectionViewDelegate, UICollectionViewDataSource>

@property (nonatomic, strong) QYCLA_CharmLevelStatementTitleView *titleView;
@property (nonatomic, strong) QYCLA_CharmLevelStatementExperienceView *qyParm_experienceView;

@property (nonatomic, strong) UICollectionView *collectionView;

@property (assign, nonatomic) XZGradeLevelType type;

@property (strong, nonatomic) QYCLA_LevelBaseModel *qyParm_baseModel;

@end

@implementation QYCLA_LevelBaseBottomView


- (instancetype)initWithType:(XZGradeLevelType)type {
    if (self == [super init]) {
        _type = type;
        self.frame = CGRectMake(0, 0, kWidth, kScaleWidth(1400));
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    self.backgroundColor = [UIColor clearColor];
    
    UIView *bgCtView = [[UIView alloc] init];
    bgCtView.backgroundColor = kWhiteColor;
    [self addSubview:bgCtView];
    
    UIImageView *tipimgView = [[UIImageView alloc] initWithImage:kIMAGEMake(kHMD("icon_privilege_charm"))];

    [self addSubview:tipimgView];
    
    
    UIView *bgCtView1 = [[UIView alloc] init];
    bgCtView1.backgroundColor = kWhiteColor;
    [self addSubview:bgCtView1];
    
    UIImageView *tipimgView1 = [[UIImageView alloc] initWithImage:kIMAGEMake(kHMD("icon_privilege_text"))];

    [self addSubview:tipimgView1];
    
    
    _titleView = [[QYCLA_CharmLevelStatementTitleView alloc] init];
    
    _qyParm_experienceView = [[QYCLA_CharmLevelStatementExperienceView alloc] init];
    
    if (self.type == XZGradeLevelTypeRich) {
        _titleView = [[QYCLA_RichLevelStatementTitleView alloc] init];
        
        _qyParm_experienceView = [[QYCLA_RichLevelStatementExperienceView alloc] init];
        tipimgView.image = kIMAGEMake(kHMD("icon_privilege_rich"));

        tipimgView1.image = kIMAGEMake(kHMD("icon_privilege_rich_text"));

    }
    
    [bgCtView1 addSubview:_titleView];
    [bgCtView1 addSubview:_qyParm_experienceView];
    
    [bgCtView addSubview:self.collectionView];
    
    [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(tipimgView.mas_bottom).offset(kScaleWidth(24));
        make.left.right.bottom.equalTo(bgCtView);
    }];
    
    
    [bgCtView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(8));
        make.left.offset(kMargin16);
        make.right.offset(-kMargin16);
        make.height.offset(kScaleWidth(150));
    }];
    
    [tipimgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.centerX.equalTo(self);
    }];
    
    
    [tipimgView1 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(bgCtView.mas_bottom).offset(kScaleWidth(32));
        make.centerX.equalTo(tipimgView);
    }];
    
    [bgCtView1 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(tipimgView1.mas_bottom).offset(-kScaleWidth(20));
        make.left.offset(kMargin16);
        make.right.offset(-kMargin16);
        make.height.offset(kScaleWidth(1150));
    }];
    
    [_titleView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(tipimgView1.mas_bottom).offset(kScaleWidth(24));
        make.left.right.equalTo(bgCtView1);
        make.height.offset(kScaleWidth(88));
    }];
    
    [_qyParm_experienceView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(_titleView.mas_bottom);
        make.left.right.equalTo(bgCtView1);
        make.bottom.equalTo(bgCtView1);
    }];
    
    
    
    
    kCornerViewBorderRadius(bgCtView, kScaleWidth(12), 0, [UIColor clearColor]);
    kCornerViewBorderRadius(bgCtView1, kScaleWidth(12), 0, [UIColor clearColor]);
}

- (void)setModel:(id)model {
    _model = model;
    
    self.qyParm_baseModel = model;
    
    [self.collectionView reloadData];
}

- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    XZBaseIMGTITLECell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("XZBaseIMGTITLECell") forIndexPath:indexPath];

    cell.model = self.qyParm_baseModel.icon_rule[indexPath.row];
    cell.titleImg.whc_SizeWH(kScaleWidth(60));
    cell.titleLab.textColor = kTitleColor222;
    return cell;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.qyParm_baseModel.icon_rule.count;
}


- (UICollectionView *)collectionView{
    if (!_collectionView) {
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.minimumLineSpacing = 0;
        layout.minimumInteritemSpacing = 0;
        layout.sectionInset = UIEdgeInsetsMake(0, 0, 0, 0);
        layout.itemSize = CGSizeMake((kWidth-kScaleWidth(36))/3.0, kScaleWidth(110));
        layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        UICollectionView *collection = [[UICollectionView alloc]initWithFrame:CGRectZero collectionViewLayout:layout];
        collection.showsHorizontalScrollIndicator = NO;
        collection.showsVerticalScrollIndicator = NO;
        collection.backgroundColor = [UIColor clearColor];
    
        [collection registerClass:[XZBaseIMGTITLECell class] forCellWithReuseIdentifier:kHMD("XZBaseIMGTITLECell")];

        collection.delegate = self;
        collection.dataSource = self;
        
        
        _collectionView = collection;
    }
    return _collectionView;
}


@end

