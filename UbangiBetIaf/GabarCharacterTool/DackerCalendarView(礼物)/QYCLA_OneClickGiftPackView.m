//
//  QYCLA_OneClickGiftPackView.m
//  QYPUCT
//
//  Created by mac on 2023/9/18.
//  Copyright © 2023 xuegao. All rights reserved.
//

#define PageCount  8
#define ITEM_HEIGHE   kScaleWidth(100)
#define LINE_SPACE   kScaleWidth(3)

#import "QYCLA_OneClickGiftPackView.h"
#import "QYCLA_BaseGiftModel.h"

#import "QYCLA_BaseGiftCell.h"
#import "UIImageView+Extension.h"
#import "QYCLA_YCMenuView.h"

@interface YZEOneClickGiftPackCell : QYCLA_BaseGiftCell

@property (nonatomic, weak) UILabel *qyParm_countLabel;

@end

@implementation YZEOneClickGiftPackCell

- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    
    UILabel *qyParm_countLabel = [[UILabel alloc] init];
    qyParm_countLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_countLabel.font = kGlobelRegularFont(10);
    qyParm_countLabel.textColor = kColor(0x4A4321);
    qyParm_countLabel.backgroundColor = kColor(0xFDDF16);

    [self.contentView addSubview:qyParm_countLabel];
    self.qyParm_countLabel = qyParm_countLabel;
    
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_BaseGiftDetailModel *)model {
    
    if (model.gift_id.isNotBlank) {
        
        self.qyParm_countLabel.hidden = NO;
        
        self.qyParm_countLabel.text = model.gift_number;
        
    } else {
        self.qyParm_countLabel.hidden = YES;
        
    }
    
    [super qyFunc_setCellDataWithModel:model];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat countLabelX = kScaleWidth(1);
    CGFloat countLabelY = kScaleWidth(1);
    CGFloat countLabelW = [self.qyParm_countLabel.text qyFunc_sizeWithFont:self.qyParm_countLabel.font].width + kScaleWidth(8);
    CGFloat countLabelH = kScaleWidth(12);
    self.qyParm_countLabel.frame = CGRectMake(countLabelX, countLabelY, countLabelW, countLabelH);
    [self.qyParm_countLabel qyFunc_cornerByRoundingCorners: UIRectCornerBottomRight | UIRectCornerTopLeft cornerRadius:kScaleWidth(6)];
}

@end

@interface QYCLA_OneClickGiftPackView ()<UICollectionViewDataSource, UICollectionViewDelegate>

@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, strong) NSIndexPath *qyParm_selectIndexPath;
//@property (nonatomic, weak) UIPageControl *pageControl;
@property (nonatomic, assign) NSInteger viewIndex;


//@property (nonatomic, strong) NSMutableArray *qyParm_sectionIndexInGroup;
//@property (nonatomic, strong) NSMutableArray *qyParm_pageCountInGroup;
//@property (nonatomic, strong) NSMutableArray *qyParm_groupIndexInSection;
//@property (nonatomic, strong) NSMutableDictionary *qyParm_itemIndexs;
//@property (nonatomic, assign) NSInteger qyParm_sectionCount;
//@property (nonatomic, assign) NSInteger qyParm_curGroupIndex;

@property (nonatomic, weak) UIImageView *qyParm_defaultImageView;
@property (nonatomic, weak) UILabel *qyParm_defaultLabel;

@property (nonatomic, strong) QYCLA_YCMenuView *qyParm_menuView;

@end
static NSString *const reuseId = @"YZEOneClickGiftPackCell";
@implementation QYCLA_OneClickGiftPackView

- (instancetype)init {
    
    if (self = [super init]) {
        
        self.backgroundColor = kColor(0x1E183C);
        
        [self qyFunc_setUpView];
        
        [self qyFunc_setGiftPackViewStatus:YES];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    
    
    UIImageView *qyParm_defaultImageView = [[UIImageView alloc] init];
    qyParm_defaultImageView.image = kListNullImage;
    qyParm_defaultImageView.contentMode = UIViewContentModeScaleAspectFit;

    [self addSubview:qyParm_defaultImageView];
    self.qyParm_defaultImageView = qyParm_defaultImageView;
    
    UILabel *qyParm_defaultLabel = [[UILabel alloc] init];
    qyParm_defaultLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_defaultLabel.font = kGlobelRegularFont(11);
    qyParm_defaultLabel.textColor = kTitleColor999;
    qyParm_defaultLabel.text = @"背包暂时没有礼物哦～";
    [self addSubview:qyParm_defaultLabel];
    self.qyParm_defaultLabel = qyParm_defaultLabel;
    
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionVertical;
    layout.itemSize = CGSizeMake(kScaleWidth(84), ITEM_HEIGHE);
    layout.minimumLineSpacing = LINE_SPACE;
    layout.minimumInteritemSpacing = 0;
    layout.sectionInset = UIEdgeInsetsMake(0, kScaleWidth(15), 0, kScaleWidth(15));
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    [collectionView registerClass:[YZEOneClickGiftPackCell class] forCellWithReuseIdentifier:reuseId];
    collectionView.pagingEnabled = YES;
    collectionView.backgroundColor = [UIColor clearColor];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.showsHorizontalScrollIndicator = NO;
    collectionView.bounces = NO;
    [self addSubview:collectionView];
    self.collectionView = collectionView;
    
    
//    UIPageControl *pageControl = [[UIPageControl alloc] init];
//    pageControl.currentPageIndicatorTintColor = kRGBColor(0xffffff, 1.0);
//    pageControl.pageIndicatorTintColor = kRGBColor(0xffffff, 0.5);
//    [self addSubview:pageControl];
//    self.pageControl = pageControl;
    
}

- (void)qyFunc_setNetworkError{
    self.qyParm_defaultLabel.hidden = NO;
    self.qyParm_defaultImageView.hidden = NO;
    self.collectionView.hidden = YES;
    self.qyParm_defaultLabel.text = @"当前网络异常，请稍后再试";
}

- (void)qyFunc_setViewDataWithArray:(NSArray *)array {
    
    QYCLA_BaseGiftModel *firstGroup = array[0];
    
    NSMutableArray *arr = [NSMutableArray array];
    
    if (firstGroup.items.count > 0) {
        for (QYCLA_BaseGiftDetailModel *model in firstGroup.items) {
            if(![model.goods_category isEqualToString:@"treasure"]){
                [arr addObject:model];
            }
        }
    }
    
    if (arr.count > 0) {
        self.qyParm_defaultLabel.hidden = YES;
        self.qyParm_defaultImageView.hidden = YES;
        self.collectionView.hidden = NO;
    } else {
        self.qyParm_defaultLabel.hidden = NO;
        self.qyParm_defaultImageView.hidden = NO;
        self.collectionView.hidden = YES;
        self.qyParm_defaultLabel.text = @"背包暂时没有礼物哦～";
    }

    
    [self.qyParm_faceGroups removeAllObjects];
    
    [self.qyParm_faceGroups addObjectsFromArray:arr];
    

    [_collectionView reloadData];
    
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_packViewGiftDataRefresh)]) {
        [self.delegate qyFunc_packViewGiftDataRefresh];
    }
}


- (void)selectedAll:(BOOL)selected{
    for (QYCLA_BaseGiftDetailModel *qyParm_detailModel in self.qyParm_faceGroups) {
        
        if(selected){
            qyParm_detailModel.isSelect = YES;
        }else{
            qyParm_detailModel.isSelect = NO;
        }
    }
    
    [self.collectionView reloadData];
}


- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {

    return self.qyParm_faceGroups.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEOneClickGiftPackCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    QYCLA_BaseGiftDetailModel *qyParm_detailModel = _qyParm_faceGroups[indexPath.row];

    [cell qyFunc_setCellDataWithModel:qyParm_detailModel];
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_BaseGiftDetailModel *qyParm_detailModel = _qyParm_faceGroups[indexPath.row];
    qyParm_detailModel.isSelect = !qyParm_detailModel.isSelect;
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_packViewDidSelectItemAtIndexPath:)]) {
        [self.delegate qyFunc_packViewDidSelectItemAtIndexPath:[NSIndexPath indexPathForItem:indexPath.row inSection:0]];
    }
    
    [collectionView reloadData];

//    [self qyFunc_hidePrompt:^{
//        if ([qyParm_detailModel.gift_buy_category isEqualToString:@"get"] && self.hidden == false) {
//
//            UICollectionViewCell *cell = [collectionView cellForItemAtIndexPath:indexPath];
//            [self showMenuView:qyParm_detailModel.title_show showImage:nil showView:cell.contentView loginBlock:^{
//            }];
//        }
//    }];
    
}

- (void)showMenuView:(NSString *)showStr showImage:(UIImage *)qyParm_img showView:(id)showView loginBlock:(void (^)(void))block{
    CGSize size = [showStr qyFunc_sizeWithFont:kGlobelRegularFont(10)];
    YCMenuAction *action1 = [YCMenuAction actionWithTitle:showStr image:qyParm_img handler:^(YCMenuAction *action) {
        if (block) {
            block();
        }
    }];
    CGFloat width = size.width+kScaleWidth(15);
    if (qyParm_img) {
        width += kScaleWidth(10);
    }
    self.qyParm_menuView = [QYCLA_YCMenuView menuWithActions:@[action1] width:width relyonView:showView];
    self.qyParm_menuView.qyParm_menuColor = kColor(0xFDDF16);
    self.qyParm_menuView.qyParm_menuCellHeight = kScaleWidth(23);
    self.qyParm_menuView.qyParm_dismissOnselected = NO;
    self.qyParm_menuView.qyParm_textFont = kGlobelRegularFont(10);
    self.qyParm_menuView.textColor = kColor(0x2b273a);
    self.qyParm_menuView.qyParm_cornerRaius = kScaleWidth(5);
    [self.qyParm_menuView show];
}


- (void)qyFunc_hidePrompt :(void (^)(void))block{
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.02 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        if (self.qyParm_menuView != nil) {
            [self.qyParm_menuView dismiss];
        }
        if (block) {
            block();
        }
    });
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView
{
    [self qyFunc_hidePrompt:^{}];
}






- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat collectionViewX = 0;
    CGFloat collectionViewY = 0;
    CGFloat collectionViewW = self.width - collectionViewX * 0.5;
    CGFloat collectionViewH = self.height;
    self.collectionView.frame = CGRectMake(collectionViewX, collectionViewY, collectionViewW, collectionViewH);
    
    
//    self.pageControl.top = self.collectionView.bottom + kScaleWidth(6);
//    self.pageControl.centerX = self.width * 0.5;
    
    
    CGFloat defaultLabelH = kScaleWidth(13);
    CGFloat defaultImageViewH = kScaleWidth(130);
    CGFloat margin = kScaleWidth(11);
    
    CGFloat defaultImageViewW = kScaleWidth(130);
    CGFloat defaultImageViewX = (self.width - defaultImageViewW) * 0.5;
    CGFloat defaultImageViewY = collectionViewY + (collectionViewH - defaultLabelH - defaultImageViewH - margin) * 0.5;
    self.qyParm_defaultImageView.frame = CGRectMake(defaultImageViewX, defaultImageViewY, defaultImageViewW, defaultImageViewH);
    CGFloat defaultLabelX = 0;
    CGFloat defaultLabelY = self.qyParm_defaultImageView.bottom + margin;
    CGFloat defaultLabelW = self.width - defaultLabelX * 2;
    self.qyParm_defaultLabel.frame = CGRectMake(defaultLabelX, defaultLabelY, defaultLabelW, defaultLabelH);
    
}


- (void)qyFunc_setGiftPackViewStatus:(BOOL)needHidden {
    
    self.hidden = needHidden;
    
}


- (NSMutableArray *)qyParm_faceGroups {
    
    if (!_qyParm_faceGroups) {
        _qyParm_faceGroups = [NSMutableArray array];
    }
    return _qyParm_faceGroups;
    
}


@end
