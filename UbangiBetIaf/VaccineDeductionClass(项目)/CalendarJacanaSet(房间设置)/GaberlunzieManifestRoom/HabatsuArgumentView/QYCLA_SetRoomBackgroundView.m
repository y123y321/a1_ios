
#import "QYCLA_SetRoomBackgroundView.h"
#import "QYCLA_YZEUIKit.h"

#import "QYCLA_GlobalSingletonModel.h"
#import "QYCLA_SetRoomController.h"



@interface YZESetRoomBackgroundCell : UICollectionViewCell

@property (nonatomic, weak) UIImageView *qyParm_backgroundImageView;
@property (nonatomic, weak) UILabel *qyParm_typeLabel;

@end

@implementation YZESetRoomBackgroundCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        self.layer.masksToBounds = YES;
        self.layer.cornerRadius = kScaleWidth(5);
        
        UIImageView *qyParm_backgroundImageView = [[UIImageView alloc] init];
        qyParm_backgroundImageView.contentMode = UIViewContentModeScaleAspectFill;
        [self addSubview:qyParm_backgroundImageView];
        self.qyParm_backgroundImageView = qyParm_backgroundImageView;
        
        UILabel *qyParm_typeLabel = [[UILabel alloc] init];
        
        qyParm_typeLabel.backgroundColor = kRGBColor(0x000000, 0.5);
        qyParm_typeLabel.textColor = kColor(0xEEEEEE);
        qyParm_typeLabel.font = kGlobelRegularFont(10);
        qyParm_typeLabel.textAlignment = NSTextAlignmentCenter;
        [self addSubview:qyParm_typeLabel];
        self.qyParm_typeLabel = qyParm_typeLabel;
        
    }
    return self;
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_RoomSettingBackgroundModel *)model selectColor:(UIColor *)selectColor {
    
    if(model.isAdd){
        self.qyParm_typeLabel.hidden = true;
        self.layer.borderWidth = 0;
        self.layer.borderColor = nil;
        if(model.room_background_url.isNotBlank){
            [self.qyParm_backgroundImageView qyFunc_setImageWithUrl:model.room_background_url];
            self.qyParm_typeLabel.hidden = false;
            self.qyParm_typeLabel.text = @"上传背景需要审核";
        }else{
            [self.qyParm_backgroundImageView setImage:kIMAGEMake(@"room_setting_add_bg")];
        }
        return;
    }
    
    self.qyParm_typeLabel.hidden = false;

    self.qyParm_typeLabel.text = model.room_background_name;
    if ([model.selected isEqualToString:@"Y"]) {
        self.layer.borderWidth = 1;
        self.layer.borderColor = selectColor.CGColor;
    } else {
        self.layer.borderWidth = 0;
        self.layer.borderColor = nil;
    }
    [self.qyParm_backgroundImageView qyFunc_setImageWithUrl:model.room_background_url];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_backgroundImageView.frame = self.bounds;
    
    
    CGFloat typeLabelH = kScaleWidth(20);
    CGFloat typeLabelX = 0;
    CGFloat typeLabelY = self.height - typeLabelH;
    CGFloat typeLabelW = self.width;
    self.qyParm_typeLabel.frame = CGRectMake(typeLabelX, typeLabelY, typeLabelW, typeLabelH);
}

@end

@interface QYCLA_SetRoomBackgroundView ()<UICollectionViewDataSource, UICollectionViewDelegate>
@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, strong) QYCLA_RoomSettingModel *model;
@property (nonatomic, strong) NSArray *qyParm_backgroundArray;
@property (nonatomic, strong) NSIndexPath *qyParm_selectIndexPath;

@property (nonatomic, strong) QYCLA_RoomSettingBackgroundModel *addModel;
@end

static NSString * const reuseId = @"YZESetRoomBackgroundCell";
@implementation QYCLA_SetRoomBackgroundView


- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    

    
    self.titleLabel.text = @"房间背景";

    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
//    layout.sectionInset = UIEdgeInsetsMake(0, 0, 0, kScaleWidth(15));
    layout.itemSize = CGSizeMake(kScaleWidth(100), kScaleWidth(100));
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.minimumLineSpacing = kScaleWidth(14);
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.showsHorizontalScrollIndicator = false;
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.backgroundColor = kColor(0xffffff);
    [collectionView registerClass:[YZESetRoomBackgroundCell class] forCellWithReuseIdentifier:reuseId];
    [self addSubview:collectionView];
    self.collectionView = collectionView;
    
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_RoomSettingModel *)model {
    self.model = model;
    
    
    NSMutableArray *arr = [NSMutableArray array];
    [model.room_background_list enumerateObjectsUsingBlock:^(QYCLA_RoomSettingBackgroundModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        NSArray *catArr = [obj.room_categorys componentsSeparatedByString:@","];

        for (NSString *str1 in catArr) {
            if ([str1 isEqualToString:model.room_category]) {
                [arr addObject:obj];
                break;
            }
        }
    }];
    
    NSInteger selectidx = 0;
    for (NSInteger i = 0; i<arr.count; i++) {
        QYCLA_RoomSettingBackgroundModel *model = arr[i];
        if ([model.selected isEqualToString:@"Y"]) {
            selectidx = i;
            break;
        }
    }
    
    for (QYCLA_RoomSettingBackgroundModel *model in arr) {
        model.selected = @"N";
    }
    if (arr.count > 0) {
        QYCLA_RoomSettingBackgroundModel *model23 = arr[selectidx];
        model23.selected = @"Y";
    }
    
    [arr insertObject:self.addModel atIndex:0];
    
    self.qyParm_backgroundArray = arr;
    
    [self.collectionView reloadData];
}


- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    
    return self.qyParm_backgroundArray.count;
    
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZESetRoomBackgroundCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    [cell qyFunc_setCellDataWithModel:self.qyParm_backgroundArray[indexPath.item] selectColor:[self.model.room_category qyFunc_returnColorWithCategoryType]];
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    if(indexPath.row == 0){
        [self qyFunc_changeCover:self.addModel];
        return;
    }
    
    
    if (self.qyParm_selectIndexPath == indexPath) {
        return;
    }
    
    for (QYCLA_RoomSettingBackgroundModel *model in self.qyParm_backgroundArray) {
        model.selected = @"N";
    }
    
    QYCLA_RoomSettingBackgroundModel *newModel = self.qyParm_backgroundArray[indexPath.item];
    newModel.selected = @"Y";
    [self.collectionView reloadData];
    
    self.qyParm_selectIndexPath = indexPath;
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_rooBackgroundWithBackgroundIndex:)]) {
        [self.delegate qyFunc_rooBackgroundWithBackgroundIndex:newModel.room_background_id];
    }
    
    
    [self.collectionView scrollToItemAtIndexPath:indexPath
                                    atScrollPosition:UICollectionViewScrollPositionCenteredHorizontally
                                        animated:true];
    
}


- (void)qyFunc_changeCover:(QYCLA_RoomSettingBackgroundModel *)model {
    
    
    UIViewController *vc = [self getCurrentViewController];
    
    if ([vc isKindOfClass:[QYCLA_SetRoomController class]]) {
        QYCLA_SetRoomController *setRoom = (QYCLA_SetRoomController *)vc;
        
        CGFloat cropW = kWidth;
        CGFloat cropH = cropW/9*16;
        CGFloat cropY = kNavigationBarHeight; //(kHeight - cropH) * 0.5;
        setRoom.cropRect = CGRectMake(0, cropY, cropW, cropH);
        kWeakObj(self);
        [setRoom qyFunc_showImagePickerControllerWithSuccessHandler:^(NSString * _Nonnull url, CGFloat imageWidth, CGFloat imageHeight) {
            
            kStrongObj(self);
            model.room_background_url = url;
            [self.collectionView reloadData];
            
            if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_rooBackgroundWithAddBackgroundUrl:)]) {
                [self.delegate qyFunc_rooBackgroundWithAddBackgroundUrl:url];
            }

        }];
    }

}



- (QYCLA_RoomSettingBackgroundModel *)addModel{
    if(!_addModel){
        QYCLA_RoomSettingBackgroundModel *addmodel = [QYCLA_RoomSettingBackgroundModel new];
        addmodel.isAdd = true;
        _addModel = addmodel;
    }
    return _addModel;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.titleLabel.height = kScaleWidth(52);

    CGFloat collectionViewX = self.titleLabel.mj_x;
    CGFloat collectionViewY = self.titleLabel.height;
    CGFloat collectionViewW = self.width - collectionViewX*2;
    CGFloat collectionViewH = kScaleWidth(102);
    self.collectionView.frame = CGRectMake(collectionViewX, collectionViewY, collectionViewW, collectionViewH);

}



@end
