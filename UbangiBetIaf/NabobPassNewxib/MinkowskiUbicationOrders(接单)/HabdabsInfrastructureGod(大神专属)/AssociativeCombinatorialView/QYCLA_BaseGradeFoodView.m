
#import "QYCLA_BaseGradeFoodView.h"
#import "QYCLA_SkillModel.h"
#import "WHC_AutoLayout.h"


@implementation XZBaseIMGTITLECell


- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    _titleImg = [[UIImageView alloc] init];
    _titleImg.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:_titleImg];
    
    self.titleLab = [[UILabel alloc] init];
    self.titleLab.textAlignment = NSTextAlignmentCenter;
    self.titleLab.textColor = kWhiteColor;
    self.titleLab.font = kGlobelRegularFont(12);
    [self.contentView addSubview:self.titleLab];
    
    self.descLab = [[UILabel alloc] init];
    self.descLab.textAlignment = NSTextAlignmentCenter;
    self.descLab.textColor = kTitleColor222;
    self.descLab.font = kGlobelDINABoldFont(10);
    [self.contentView addSubview:self.descLab];
    self.titleImg.whc_CenterX(0).whc_SizeWH(kScaleWidth(40)).whc_TopSpace(3);
    
    [self.titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.titleImg.mas_bottom).offset(kScaleWidth(5));
        make.centerX.equalTo(self.titleImg);
    }];
    
    [self.descLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.titleImg.mas_top).offset(kScaleWidth(10));
        make.centerX.equalTo(self.titleImg);
    }];
}

- (void)setModel:(XZTechnicianUserLevelModel *)model {
    _model = model;
    
    [self.titleImg qyFunc_setImageWithUrl:model.icon];
    self.titleLab.text = model.title;
    self.descLab.text = model.value.isNotBlank ? kstrForMat(model.value, @"%") : @"";



}


@end


@interface QYCLA_BaseGradeFoodView ()<UICollectionViewDelegate,UICollectionViewDataSource>

@property (strong, nonatomic) UICollectionView *collectionView;


@end

@implementation QYCLA_BaseGradeFoodView

- (instancetype)init {
    if (self == [super init]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
        

    

    
    
    UILabel *titltLab = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(10)];
    [self addSubview:titltLab];
    titltLab.text = @"等级权益";
    titltLab.whc_TopSpace(kMargin15).whc_LeftSpace(kMargin16);

    UIImageView *img = [UIImageView new];
    [self addSubview:img];
    self.titleImg = img;
    img.whc_TopSpace(kMargin15).whc_RightSpace(kMargin16);

    UILabel *lineLab = [UILabel new];
    [self addSubview:lineLab];
    lineLab.backgroundColor = [kBackgroundColor colorWithAlphaComponent:0.3];
    lineLab.whc_TopSpace(kScaleWidth(46)).whc_CenterX(0).whc_Size(kScaleWidth(310), 1);
    
    
    
    [self addSubview:self.collectionView];

    [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(lineLab.mas_bottom).offset(kScaleWidth(30));
        make.left.right.bottom.equalTo(self);
    }];
    
    
}

- (void)setData:(NSArray *)data {
    _data = data;
    
    [self.collectionView reloadData];
    
    
}

- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    XZBaseIMGTITLECell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("XZBaseIMGTITLECell") forIndexPath:indexPath];

    cell.model = self.data[indexPath.row];
    return cell;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.data.count;
}

- (UICollectionView *)collectionView{
    if (!_collectionView) {
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        layout.minimumLineSpacing = 0;
        layout.minimumInteritemSpacing = 0;
        layout.sectionInset = UIEdgeInsetsMake(0, 0, 0, 0);
        layout.itemSize = CGSizeMake(kScaleWidth(68), kScaleWidth(90));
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
