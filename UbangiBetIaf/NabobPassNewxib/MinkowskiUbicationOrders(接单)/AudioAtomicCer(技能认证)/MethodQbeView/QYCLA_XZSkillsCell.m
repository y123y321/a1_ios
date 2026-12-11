
#import "QYCLA_XZSkillsCell.h"
#import "QYCLA_SPButton.h"
#import "QYCLA_SkillModel.h"


@interface XZBaseCategoryCell : UICollectionViewCell

@property (strong, nonatomic) QYCLA_SPButton *button;

@property(strong, nonatomic) XZSkillDetailModel *model;

@property (strong, nonatomic) UIImageView *qyParm_rigthImgView;

@end

@implementation XZBaseCategoryCell

- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        [self qyFunc_config];
        self.contentView.backgroundColor = [UIColor whiteColor];
        
        [self.contentView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];
    }
    return self;
}

- (void)setModel:(XZSkillDetailModel *)model {
    _model = model;
    [_button setTitle:model.skill_name forState:(UIControlStateNormal)];
    [_button setTitleColor:[UIColor blackColor] forState:(UIControlStateNormal)];
    _button.titleLabel.font = [UIFont systemFontOfSize:kScaleWidth(12)];
    _button.imageTitleSpace = 10;
    _button.userInteractionEnabled = NO;
    
    kWeakObj(self);
    [[SDWebImageManager sharedManager] loadImageWithURL:[NSURL URLWithString:model.skill_icon] options:(SDWebImageProgressiveLoad) progress:nil completed:^(UIImage * _Nullable image, NSData * _Nullable data, NSError * _Nullable error, SDImageCacheType cacheType, BOOL finished, NSURL * _Nullable imageURL) {
        kStrongObj(self);
        [self.button setImage:[self scaleToSize:image size:CGSizeMake(kScaleWidth(50), kScaleWidth(50))] forState:(UIControlStateNormal)];
    }];
    
    _qyParm_rigthImgView.hidden = [model.certification_flg isEqualToString:@"C"] ? NO : YES;




}

- (void)qyFunc_config {
    
    _button = [[QYCLA_SPButton alloc] initWithImagePosition:(SPButtonImagePositionTop)];
    [self.contentView addSubview:_button];
    
    [_button mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.contentView);
    }];
    
    _qyParm_rigthImgView = [[UIImageView alloc] initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("underReview")]];

    _qyParm_rigthImgView.hidden = YES;
    [self.contentView addSubview:_qyParm_rigthImgView];
    
    [_qyParm_rigthImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.right.equalTo(self.contentView);
    }];
}

- (UIImage *)scaleToSize:(UIImage *)image size:(CGSize)size {
    



    UIGraphicsBeginImageContextWithOptions(size, NO, [[UIScreen mainScreen] scale]);
    [image drawInRect:CGRectMake(0, 0, size.width, size.height)];
    UIImage * scaledImage = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return scaledImage;
}

@end

@interface QYCLA_XZSkillsCell ()<UICollectionViewDataSource,UICollectionViewDelegate>

@property (weak, nonatomic) IBOutlet UICollectionView *collectionView;

@end

@implementation QYCLA_XZSkillsCell

- (void)awakeFromNib {
    [super awakeFromNib];
    
    self.selectionStyle = UITableViewCellSelectionStyleNone;
    
    [self qyFunc_setUpView];
}

- (void)qyFunc_setUpView {
    
    float margin = 9;
    float w = (kWidth - 30)/3 - (margin * 2)/3;
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionVertical;
    layout.itemSize = CGSizeMake(w, w);
    layout.minimumLineSpacing = margin;
    layout.minimumInteritemSpacing = margin;
    
    _collectionView.showsHorizontalScrollIndicator = NO;
    _collectionView.collectionViewLayout = layout;
    _collectionView.backgroundColor = [UIColor clearColor];
    _collectionView.dataSource = self;
    _collectionView.delegate = self;
    [_collectionView registerClass:[XZBaseCategoryCell class] forCellWithReuseIdentifier:kHMD("XZBaseCategoryCell")];


    [_collectionView qyFunc_contentInsetAdjustmentBehavior];
    
    self.contentView.backgroundColor = kColor(0xF6F7F9);
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    XZBaseCategoryCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("XZBaseCategoryCell") forIndexPath:indexPath];


    cell.model = _model.detail[indexPath.row];
    return cell;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return _model.detail.count;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    kWeakObj(self);
    if (_qyParm_cilkAction) {
        kStrongObj(self);
        self.qyParm_cilkAction(self.model.detail[indexPath.row]);
    }
}

- (void)setModel:(QYCLA_SkillModel *)model {
    _model = model;
    [self.collectionView reloadData];
}




@end


