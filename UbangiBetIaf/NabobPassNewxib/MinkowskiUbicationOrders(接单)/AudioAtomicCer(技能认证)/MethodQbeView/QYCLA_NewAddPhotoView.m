
#import "QYCLA_NewAddPhotoView.h"
#import "QYCLA_PhotoCell.h"

@interface QYCLA_NewAddPhotoView ()<UICollectionViewDataSource,UICollectionViewDelegate>

@property (strong, nonatomic) UICollectionView *collectionView;



@property (strong, nonatomic) QYCLA_AddPhotoModel *addModel;

@end

@implementation QYCLA_NewAddPhotoView

- (instancetype)init {
    if (self == [super init]) {
        
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
}

- (void)setAPhotots:(NSArray *)APhotots {
    _APhotots = APhotots;
    
    if (APhotots.count <= 0) {
        [self.photos removeAllObjects];
    } else {
        [self.photos addObjectsFromArray:APhotots];
    }
    [self.photos removeObject:self.addModel];
    [self addEditModel];
    
    [self.collectionView reloadData];
}

- (void)setRPhotots:(NSArray *)RPhotots {
    _RPhotots = RPhotots;
    [self.photos removeAllObjects];
    [self.photos addObjectsFromArray:RPhotots];
    [self.photos removeObject:self.addModel];
    [self addEditModel];
    [self.collectionView reloadData];
    
}

- (void)addEditModel {
    
    if (self.photos.count < _maxCount + self.isAddAllShow ? 1 : 0) {
        if (![self.photos containsObject:self.addModel]) {
            if (_isFront) {
                [self.photos insertObject:self.addModel atIndex:0];
            } else {
                [self.photos addObject:self.addModel];
            }
        }
    } else {
        
        if (!self.isAddAllShow) {
            [self.photos removeObject:self.addModel];
        }
        
    }
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.photos.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_PhotoCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("TTXQCLSA_PhotoCell") forIndexPath:indexPath];

    
    QYCLA_AddPhotoModel *model = self.photos[indexPath.row];
    model.index = indexPath.row;
    cell.photoModel = model;
    MJWeakSelf;
    cell.delAction = ^(QYCLA_AddPhotoModel * _Nonnull editModel) {
        if (weakSelf.deleteAction) {
            weakSelf.deleteAction(editModel.index,editModel);
        }
        [weakSelf.photos removeObject:editModel];
        [weakSelf addEditModel];
        [weakSelf.collectionView reloadData];
    };
    
    cell.delImgV.hidden = model.isAdd ? true : !self.isShowDel;
    
    return cell;
}


- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath {
    NSInteger wh = kScaleWidth(100);
    return CGSizeMake(wh, wh);
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_AddPhotoModel *model = self.photos[indexPath.row];
    
    if (model.isAdd) {
        if (_addAction) {
            _addAction();
        }
    } else {
        QYCLA_PhotoCell *cell = (QYCLA_PhotoCell *)[collectionView cellForItemAtIndexPath:indexPath];
        if (_showCilkAction) {
            _showCilkAction(indexPath.row,cell.contentView,self.photos);
        }
    }
}


- (UICollectionView *)collectionView{
    if (!_collectionView) {
        
        NSInteger margin = kScaleWidth(8);
        
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
        layout.minimumInteritemSpacing = 0;
        layout.minimumLineSpacing = margin;
        layout.sectionInset = UIEdgeInsetsMake(0, 0, 0, 0);
        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            if (self.isPhotoChange) {
                layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
            }
        });
        
        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        collectionView.dataSource = self;
        collectionView.showsHorizontalScrollIndicator = false;
        collectionView.delegate = self;
        collectionView.backgroundColor = [UIColor clearColor];
        collectionView.showsVerticalScrollIndicator = false;
        [collectionView registerClass:[QYCLA_PhotoCell class] forCellWithReuseIdentifier:kHMD("TTXQCLSA_PhotoCell")];

        
        _collectionView = collectionView;
        
        [self addSubview:_collectionView];
    }
    return _collectionView;
}

- (NSMutableArray *)photos {
    if (!_photos) {
        _photos = @[].mutableCopy;
    }
    return _photos;
}

- (QYCLA_AddPhotoModel *)addModel {
    if (!_addModel) {
        _addModel = [QYCLA_AddPhotoModel new];
        _addModel.isAdd = true;
    }
    return _addModel;
}

@end
