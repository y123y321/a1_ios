
#import "QYCLA_AlbumCell.h"
#import "QYCLA_EditAlbumModel.h"
@interface YZEAlbumDetailCell : UICollectionViewCell

@property (nonatomic, weak) UIImageView *qyParm_photoImageView;

@end

@implementation YZEAlbumDetailCell


- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        UIImageView *qyParm_photoImageView = [[UIImageView alloc] init];
        qyParm_photoImageView.contentMode = UIViewContentModeScaleAspectFill;
        [self.contentView addSubview:qyParm_photoImageView];
        self.qyParm_photoImageView = qyParm_photoImageView;
        
    }
    return self;
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_EditAlbumModel *)model {
    if (model.user_image_url.isNotBlank && [model.user_image_url isEqualToString:kHMD("img_add_new")]) {

        [self.qyParm_photoImageView setImage:kIMAGEMake(model.user_image_url)];
    }else{
        [self.qyParm_photoImageView qyFunc_setImageWithUrl:model.user_image_url];
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_photoImageView.frame = self.bounds;
    [self.qyParm_photoImageView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(8)];

}

@end


@interface QYCLA_AlbumCell ()<UICollectionViewDataSource,UICollectionViewDelegate>

@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, strong) NSMutableArray *qyParm_albumArray;
@property (nonatomic, strong) QYCLA_AlbumLayout *layout;
@end

@implementation QYCLA_AlbumCell

static NSString *const reuseId = @"QYCLA_AlbumCell";
static NSString *const detailReuseId = @"YZEAlbumDetailCell";

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_AlbumCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_AlbumCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}



- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.itemSize = CGSizeMake(kScaleWidth(80 ), kScaleWidth(80));
    layout.minimumLineSpacing = kScaleWidth(16);
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.showsHorizontalScrollIndicator = false;
    collectionView.backgroundColor = kColor(0xffffff);
    [collectionView registerClass:[YZEAlbumDetailCell class] forCellWithReuseIdentifier:detailReuseId];
    [self.contentView addSubview:collectionView];
    self.collectionView = collectionView;
    
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_SettingBaseLayout *)layout {
    
    self.layout = (QYCLA_AlbumLayout *)layout;
    
    [super qyFunc_setCellDataWithLayout:layout];
    
    QYCLA_AlbumModel *model = (QYCLA_AlbumModel *)layout.qyParm_baseModel;

    self.detailLabel.hidden = YES;
    
    if (model.alnumArray.count > 0) {
        self.collectionView.hidden = NO;
        
        [self.qyParm_albumArray removeAllObjects];
        
        [self.qyParm_albumArray addObjectsFromArray:model.alnumArray];
        
    } else {
    }


    [self.collectionView reloadData];

  
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.qyParm_albumArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEAlbumDetailCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:detailReuseId forIndexPath:indexPath];
    
    QYCLA_EditAlbumModel *model = self.qyParm_albumArray[indexPath.item];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_AlbumLayout *layout = self.layout;
    if (layout.qyParm_baseModel.operationBlock) {
        layout.qyParm_baseModel.operationBlock(layout.qyParm_baseModel, [NSIndexPath indexPathForRow:1 inSection:0]);
    }
    
}

- (NSMutableArray *)qyParm_albumArray {
    
    if (!_qyParm_albumArray) {
        _qyParm_albumArray = [NSMutableArray array];
    }
    return _qyParm_albumArray;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    self.titleLabel.frame = CGRectMake(kMargin16, kScaleWidth(8), kWidth, 22);
    self.collectionView.frame = CGRectMake(kMargin16, CGRectGetMaxY(self.titleLabel.frame)+kMargin16, kWidth-kScaleWidth(64),kScaleWidth(80));
   
}
@end
