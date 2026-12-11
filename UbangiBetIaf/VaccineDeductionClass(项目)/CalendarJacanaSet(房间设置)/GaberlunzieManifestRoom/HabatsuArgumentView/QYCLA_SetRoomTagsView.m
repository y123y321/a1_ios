
#import "QYCLA_SetRoomTagsView.h"


@interface YZESetRoomTagsModel : NSObject

@property (nonatomic, assign) BOOL isSelect;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *type;
@property (nonatomic, strong) UIColor *qyParm_selectBackgroudColor;
@property (nonatomic, strong) UIColor *qyParm_selectTitleColor;
@end

@implementation YZESetRoomTagsModel

+ (instancetype)qyFunc_modelWithTypeTitle:(NSString *)title type:(NSString *)type qyParm_selectBackgroudColor:(UIColor *)qyParm_selectBackgroudColor qyParm_selectTitleColor:(UIColor *)qyParm_selectTitleColor {
    
    YZESetRoomTagsModel *model = [[YZESetRoomTagsModel alloc] init];
    model.title = title;
    model.type = type;
    model.qyParm_selectBackgroudColor = qyParm_selectBackgroudColor;
    model.qyParm_selectTitleColor = qyParm_selectTitleColor;
    
    return model;
}

@end


@interface YZESetRoomTagsCell : UICollectionViewCell


@property (nonatomic, weak) UILabel *titleLabel;

@end

@implementation YZESetRoomTagsCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        [self.contentView qyFunc_cornerAllCornersWithCornerRadius:self.height * 0.5];
        
        UILabel *titleLabel = [[UILabel alloc] init];
        titleLabel.font = kGlobelRegularFont(12);
        titleLabel.textAlignment = NSTextAlignmentCenter;
        [self.contentView addSubview:titleLabel];
        self.titleLabel = titleLabel;
        
    }
    return self;
}

- (void)qyFunc_SetCellDataWithModel:(YZESetRoomTagsModel *)model {
    
    self.titleLabel.text = model.title;
    
    if (model.isSelect == YES) {
        
        self.titleLabel.textColor = model.qyParm_selectTitleColor;
        
        self.contentView.backgroundColor = model.qyParm_selectBackgroudColor;
        
    } else {
        self.titleLabel.textColor = kTitleColor222;
        self.contentView.backgroundColor = kColor(0xeeeeee);
    }
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.titleLabel.frame = self.contentView.bounds;
    
}

@end


@interface QYCLA_SetRoomTagsView ()<UICollectionViewDataSource, UICollectionViewDelegate>
@property (nonatomic, weak) UICollectionView *collectionView;

@property (nonatomic, strong) NSIndexPath *qyParm_selectIndexPath;

@end
static NSString * const reuseId = @"YZESetRoomTagsCell";

@implementation QYCLA_SetRoomTagsView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    self.titleLabel.text = @"房间模式";
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.sectionInset = UIEdgeInsetsMake(0, 0, 0, kScaleWidth(15));
    layout.itemSize = CGSizeMake(kScaleWidth(60), TAG_HEIGHT);
    layout.minimumLineSpacing = kScaleWidth(22);
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.backgroundColor = kColor(0xffffff);
    [collectionView registerClass:[YZESetRoomTagsCell class] forCellWithReuseIdentifier:reuseId];
    [self addSubview:collectionView];
    self.collectionView = collectionView;
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_RoomSettingModel *)model {
    
    NSInteger select = 0;
    for (NSInteger i = 0; i < self.qyParm_tagsArray.count; i++) {
        YZESetRoomTagsModel *tagsModel = self.qyParm_tagsArray[i];
        if ([tagsModel.type isEqualToString:model.room_category]) {
            tagsModel.isSelect = YES;
            select = i;
        } else {
            tagsModel.isSelect = NO;
        }
    }
    
    [self collectionView:self.collectionView didSelectItemAtIndexPath:[NSIndexPath indexPathForItem:select inSection:0]];
   
    
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.qyParm_tagsArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZESetRoomTagsCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    
    [cell qyFunc_SetCellDataWithModel:self.qyParm_tagsArray[indexPath.item]];
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    
    if (self.qyParm_selectIndexPath == indexPath) {
        return;
    }
  
    
    for (YZESetRoomTagsModel *model in self.qyParm_tagsArray) {
 
        model.isSelect = NO;
    }
    
    
    YZESetRoomTagsModel *model = self.qyParm_tagsArray[indexPath.item];
    
    model.isSelect = YES;
    
    [collectionView reloadData];
    
    self.qyParm_selectIndexPath = indexPath;
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_roomSelectTypeWithType:)]) {
        [self.delegate qyFunc_roomSelectTypeWithType:model.type];
    }
    
    [self.collectionView scrollToItemAtIndexPath:indexPath
                                    atScrollPosition:UICollectionViewScrollPositionCenteredHorizontally
                                        animated:true];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    
    CGFloat collectionViewX = self.titleLabel.right;
    CGFloat collectionViewY = 0;
    CGFloat collectionViewW = self.width - collectionViewX;
    CGFloat collectionViewH = self.height;
    self.collectionView.frame = CGRectMake(collectionViewX, collectionViewY, collectionViewW, collectionViewH);
}


- (NSArray <YZESetRoomTagsModel *>*)qyParm_tagsArray {
    
    if (!_qyParm_tagsArray) {
        
        NSArray <YZERoomCategoryTypeModel *>*array = [QYCLA_YZEGlobalTool qyFunc_getRoomCategoryTypeArray];
        
        NSMutableArray *temple = [NSMutableArray array];
        
        for (YZERoomCategoryTypeModel *model in array) {
            if ([model.type isEqualToString:qyParm_MCORoomTagLive]) {
                continue;
            }
            YZESetRoomTagsModel *qyParm_tags = [YZESetRoomTagsModel qyFunc_modelWithTypeTitle:model.title type:model.type qyParm_selectBackgroudColor:model.backgroundColor qyParm_selectTitleColor:model.titleColor];
            
            [temple addObject:qyParm_tags];
        }
        
        
        _qyParm_tagsArray = [temple copy];
    }
    return _qyParm_tagsArray;
}

@end
