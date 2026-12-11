
#import "QYCLA_AddPhotoView.h"

#import "QYCLA_AddPhotoCell.h"
#import "QYCLA_ImagePickerController.h"
@interface QYCLA_AddPhotoView ()<UICollectionViewDataSource, UICollectionViewDelegate>
@property (nonatomic, strong) NSMutableArray *qyParm_photoArray;
@property (nonatomic, strong) QYCLA_AddPhotoModel *qyParm_addModel;
@property (nonatomic, weak) QYCLA_ImagePickerController *qyParm_currentVc;
@end
static NSString * const reuseId = @"QYCLA_AddPhotoCell";
@implementation QYCLA_AddPhotoView

- (instancetype)init {
    
    if (self = [super init]) {
        
        self.qyParm_currentVc = (QYCLA_ImagePickerController *)[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        
        self.backgroundColor = kColor(0xffffff);
        
        [self qyFunc_setUpView];
        
        [self.qyParm_photoArray addObject:self.qyParm_addModel];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"图片反馈（最多3张）";
    titleLabel.textColor = kTitleColor666;
    titleLabel.font = kGlobelRegularFont(14);
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
     self.layout = [[UICollectionViewFlowLayout alloc] init];
     self.layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
     self.layout.itemSize = CGSizeMake(kScaleWidth(55), kScaleWidth(55));
     self.layout.minimumLineSpacing = kScaleWidth(20);
     self.layout.sectionInset = UIEdgeInsetsMake(0, kMargin15, 0, kMargin15);
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout: self.layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.backgroundColor = [UIColor clearColor];
    [collectionView registerClass:[QYCLA_AddPhotoCell class] forCellWithReuseIdentifier:reuseId];
    [self addSubview:collectionView];
    self.collectionView = collectionView;
    
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.qyParm_photoArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_AddPhotoCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    
    QYCLA_AddPhotoModel *model = self.qyParm_photoArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    kWeakObj(self);
    cell.qyParm_deleteHandler = ^{
        kStrongObj(self);
        [self qyFunc_deletePhotoWithDeleteIndexPath:indexPath];
        
    };
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    [collectionView deselectItemAtIndexPath:indexPath animated:YES];
    QYCLA_AddPhotoModel *model = self.qyParm_photoArray[indexPath.row];
    
    if (model.isAdd == YES) {
        
        [self qyFunc_showAlert];
        
    } else {
        kWeakObj(self);
        [self.qyParm_currentVc qyFunc_previewPhotoOrVideoWithIndexPath:indexPath didFinishPickingPhotosHandler:^(NSArray<UIImage *> * _Nonnull qyParm_photos, NSArray * _Nonnull assets, BOOL isSelectOriginalPhoto) {
            kStrongObj(self);
            
            [self qyFunc_showPhoto];
            
        }];
    }
    
}

- (void)qyFunc_showAlert {
    
    NSMutableArray *photoTempleArray = [NSMutableArray arrayWithArray:self.qyParm_currentVc.selectedPhotos];
    NSMutableArray *assetTempleArray = [NSMutableArray arrayWithArray:self.qyParm_currentVc.selectedAssets];
    
    [QYCLA_YZEGlobalTool qyFunc_showPhotoAlertWithCameraHandler:^{
        kWeakObj(self);
        [self.qyParm_currentVc qyFunc_takePhotoWithSuccessHandler:^(NSString * _Nonnull url, CGFloat imageWidth, CGFloat imageHeight) {
            kStrongObj(self);
            
            [self.qyParm_currentVc.selectedPhotos insertObjects:photoTempleArray atIndex:0];
            [self.qyParm_currentVc.selectedAssets insertObjects:assetTempleArray atIndex:0];
            
            [self qyFunc_showPhoto];
            
        }];
    } albumHandler:^{
        kWeakObj(self);
        [self.qyParm_currentVc qyFunc_showAndBrowseImagePickerControllerWithSelectImagesSuccessHandler:^{
            kStrongObj(self);
            [self qyFunc_showPhoto];
        } qyFiaHandler:^(NSError * _Nonnull error) {
            
        }];
    }];
    
}
- (void)qyFunc_showPhoto {
    
    [self.qyParm_photoArray removeAllObjects];
    
    for (UIImage *qyParm_selectImage in self.qyParm_currentVc.selectedPhotos) {
        QYCLA_AddPhotoModel *photoModel = [[QYCLA_AddPhotoModel alloc] init];
        photoModel.photoImage = qyParm_selectImage;
        [self.qyParm_photoArray addObject:photoModel];
    }
    
    if (self.qyParm_photoArray.count < self.qyParm_currentVc.maxImagesCount) {
        [self.qyParm_photoArray addObject:self.qyParm_addModel];
    }
    
    [self.collectionView reloadData];
}

- (void)qyFunc_deletePhotoWithDeleteIndexPath:(NSIndexPath *)deleteIndexPath {
    
    if (self.qyParm_currentVc.selectedPhotos.count <= 0) {
        return;
    }
    [self.qyParm_currentVc.selectedPhotos removeObjectAtIndex:deleteIndexPath.item];
    [self.qyParm_currentVc.selectedAssets removeObjectAtIndex:deleteIndexPath.item];
    
    [self.qyParm_photoArray removeObjectAtIndex:deleteIndexPath.item];
    
    if (self.qyParm_photoArray.count < self.qyParm_currentVc.maxImagesCount) {
        
        if (![self.qyParm_photoArray containsObject:self.qyParm_addModel]) {
            [self.qyParm_photoArray addObject:self.qyParm_addModel];
        }
    }
    
    [self.collectionView reloadData];
}

- (QYCLA_AddPhotoModel *)qyParm_addModel {
    
    if (!_qyParm_addModel) {
        _qyParm_addModel = [[QYCLA_AddPhotoModel alloc] init];
        _qyParm_addModel.isAdd = YES;
        _qyParm_addModel.photoImage = [QYCLA_Image qyFunc_imageNamed:kHMD("add_photo")];

    }
    return _qyParm_addModel;
}


- (NSMutableArray *)qyParm_photoArray {
    if (!_qyParm_photoArray) {
        _qyParm_photoArray = [NSMutableArray array];
    }
    return _qyParm_photoArray;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat titleLabelX = kMargin15;
    CGFloat titleLabelY = kMargin15;
    CGFloat titleLabelW = self.width - titleLabelX * 2;
    CGFloat titleLabelH = kScaleWidth(18);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    CGFloat collectionViewX = 0;
    CGFloat collectionViewY = self.titleLabel.bottom + kMargin15;
    CGFloat collectionViewW = self.width;
    CGFloat collectionViewH = self.layout.itemSize.height;
    self.collectionView.frame = CGRectMake(collectionViewX, collectionViewY, collectionViewW, collectionViewH);
}

@end
