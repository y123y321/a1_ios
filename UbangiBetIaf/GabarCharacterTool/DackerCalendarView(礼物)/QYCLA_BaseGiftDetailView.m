#define PageCount  8
#define ITEM_HEIGHE   kScaleWidth(100)
#define LINE_SPACE   kScaleWidth(3)
#import "QYCLA_BaseGiftDetailView.h"
#import "QYCLA_BaseGiftModel.h"

#import "QYCLA_BaseGiftDetailCell.h"
#import "UIImageView+Extension.h"
#import "QYCLA_EggInstructionView.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_BaseGiftDetailView ()<UICollectionViewDataSource, UICollectionViewDelegate,UIScrollViewDelegate>

@property (nonatomic, strong) UIScrollView *contetnScrollView;

@property (nonatomic, strong) NSArray <UICollectionView *> *collectionViewArray;
@property (nonatomic, strong) NSIndexPath *qyParm_selectIndexPath;
//@property (nonatomic, weak) UIPageControl *pageControl;
//@property (nonatomic, assign) NSInteger viewIndex;

@property (nonatomic, strong) NSMutableArray *qyParm_faceGroups;
//@property (nonatomic, strong) NSMutableArray *qyParm_sectionIndexInGroup;
//@property (nonatomic, strong) NSMutableArray *qyParm_pageCountInGroup;
//@property (nonatomic, strong) NSMutableArray *qyParm_groupIndexInSection;
//@property (nonatomic, strong) NSMutableDictionary *qyParm_itemIndexs;
//@property (nonatomic, assign) NSInteger qyParm_sectionCount;
//@property (nonatomic, assign) NSInteger qyParm_curGroupIndex;

@property (nonatomic, strong) UIView *qyParm_menuHeadView;

@end

static NSString *const reuseId = @"QYCLA_BaseGiftDetailCell";
@implementation QYCLA_BaseGiftDetailView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    self.backgroundColor = kRGBColor(0x05001A, 0.95);

    
    UIScrollView *scrollView = [UIScrollView new];
    scrollView.delegate = self;
    scrollView.pagingEnabled = true;
    scrollView.showsHorizontalScrollIndicator = false;
    [self addSubview:scrollView];
    self.contetnScrollView = scrollView;
    
    [scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.mas_equalTo(UIEdgeInsetsZero);
    }];
    
    
    
    self.fans_group_user_level = kHMD("9999");

}

- (void)setFans_group_user_level:(NSString *)fans_group_user_level{
    _fans_group_user_level = fans_group_user_level;
    if (![fans_group_user_level isEqualToString:@"-1"]) {

        [self qyFunc_resestView];
    }
}

- (void)qyFunc_resestView{
    for (QYCLA_BaseGiftModel *group in _qyParm_faceGroups) {
        for (QYCLA_BaseGiftDetailModel *qyParm_detailModel in group.items) {
            qyParm_detailModel.isSelect = NO;
            qyParm_detailModel.fans_group_user_level = self.fans_group_user_level;
        }
    }
    for (UICollectionView *collectionView in self.collectionViewArray) {
        [collectionView reloadData];
    }
}

- (void)qyFunc_setViewDataWithArray:(NSArray *)array {
    
    [self.qyParm_menuHeadView removeFromSuperview];
    self.qyParm_menuHeadView = nil;
    
    [self.qyParm_faceGroups removeAllObjects];
    [self.qyParm_faceGroups addObjectsFromArray:array];
    
    [self.contetnScrollView removeAllSubviews];

    CGFloat height = kScaleWidth(213 + 25);
    NSMutableArray *arr = [NSMutableArray array];
    for (int i = 0; i<array.count; i++) {
//        QYCLA_BaseGiftModel *group = array[i];
        
        UICollectionView *view = [self backListView];
        view.tag = i;
        [self.contetnScrollView addSubview:view];
        view.frame = CGRectMake(kWidth *i, 0, kWidth, height);
        
        [arr addObject:view];
    }

    self.collectionViewArray = arr;
    
    self.contetnScrollView.contentSize = CGSizeMake(array.count * kWidth, height);
    
    [self qyFunc_resestView];
}


- (UICollectionView *)backListView {
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionVertical;
    layout.itemSize = CGSizeMake(kScaleWidth(84), ITEM_HEIGHE);
    layout.minimumLineSpacing = LINE_SPACE;
    layout.minimumInteritemSpacing = 0;
    layout.sectionInset = UIEdgeInsetsMake(0, kScaleWidth(15), 0, kScaleWidth(15));

    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    [collectionView registerClass:[QYCLA_BaseGiftDetailCell class] forCellWithReuseIdentifier:reuseId];
//    collectionView.pagingEnabled = YES;
    collectionView.backgroundColor = [UIColor clearColor];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.showsHorizontalScrollIndicator = NO;
    collectionView.bounces = NO;
    collectionView.indicatorStyle = UIScrollViewIndicatorStyleWhite;

    return collectionView;
}


- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    QYCLA_BaseGiftModel *group = self.qyParm_faceGroups[collectionView.tag];
    return group.items.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_BaseGiftDetailCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    QYCLA_BaseGiftModel *group = self.qyParm_faceGroups[collectionView.tag];
    
    QYCLA_BaseGiftDetailModel *qyParm_detailModel = group.items[indexPath.row];
    [cell qyFunc_setCellDataWithModel:qyParm_detailModel];
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_BaseGiftModel *group = self.qyParm_faceGroups[collectionView.tag];
    for (QYCLA_BaseGiftModel *group in _qyParm_faceGroups) {
        for (QYCLA_BaseGiftDetailModel *qyParm_detailModel in group.items) {
            qyParm_detailModel.isSelect = NO;
        }
    }
    QYCLA_BaseGiftDetailModel *qyParm_detailModel = group.items[indexPath.row];
    
    if ([qyParm_detailModel.gift_id isEqualToString:kHMD("-100")]) {

        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_detailViewDidSelectItemAtIndexPath:)]) {
            [self.delegate qyFunc_detailViewDidSelectItemAtIndexPath:[NSIndexPath indexPathForItem:-100 inSection:collectionView.tag]];
        }
        return;
    }
    if ([qyParm_detailModel.gift_id isEqualToString:kHMD("-1234")]) {

        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_detailViewDidSelectItemAtIndexPath:)]) {
            [self.delegate qyFunc_detailViewDidSelectItemAtIndexPath:[NSIndexPath indexPathForItem:-1234 inSection:collectionView.tag]];
        }
        return;
    }

    
    
    if ([qyParm_detailModel.nobility_flg isEqualToString:@"Y"]) {

        if ([qyParm_detailModel.nobility_show_flg isEqualToString:@"N"]) {

            [Toast showTipsViewWithString:[NSString stringWithFormat:@"该礼物是%@礼物哦",qyParm_detailModel.nobility_name]];
            return;
        }
    }else if (qyParm_detailModel.gift_fans_group_level.isNotBlank && ![qyParm_detailModel.gift_fans_group_level isEqualToString:@"0"] ){

        if (qyParm_detailModel.fans_group_user_level.integerValue <= 0) {
            [Toast showTipsViewWithString:@"该礼物为粉丝团礼物"];
            return;
        }
        if (qyParm_detailModel.fans_group_user_level.integerValue < qyParm_detailModel.gift_fans_group_level.integerValue) {
            [Toast showTipsViewWithString:@"未达到粉丝团等级哦"];
            return;
        }
    }
    qyParm_detailModel.isSelect = YES;
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_detailViewDidSelectItemAtIndexPath:)]) {
        [self.delegate qyFunc_detailViewDidSelectItemAtIndexPath:[NSIndexPath indexPathForItem:indexPath.row inSection:collectionView.tag]];
    }
    for (UICollectionView *collectionView in self.collectionViewArray) {
        [collectionView reloadData];
    }
    MJWeakSelf
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        QYCLA_BaseGiftDetailCell *cell = (QYCLA_BaseGiftDetailCell *)[collectionView cellForItemAtIndexPath:indexPath];
        [cell qyFunc_upDate];
        [weakSelf qyFunc_hidePrompt:^{
            if ([qyParm_detailModel.gift_love_wall_flg isEqualToString:@"Y"]) {

                int day = ceil(qyParm_detailModel.gift_love_wall_show_hour.intValue / 24.0);
                NSString *hour = [NSString stringWithFormat:@"表白墙展示%d天",day];
                
                [weakSelf showMenuView:hour showImage:false url:nil loginBlock:^{
                }];
            }else if ([qyParm_detailModel.user_title_flg isEqualToString:@"Y"]){

                [weakSelf showMenuView:qyParm_detailModel.title_show showImage:false url:nil loginBlock:^{
                }];
            }else if ([qyParm_detailModel.gift_magical_decr_heart_value_flg isEqualToString:@"Y"]){
                [weakSelf showMenuView:qyParm_detailModel.title_show showImage:false url:nil loginBlock:^{
                }];
            } else if ([qyParm_detailModel.goods_category isEqualToString:@"treasure"]){
                [weakSelf showRuleUrl:qyParm_detailModel];

            }
        }];
    });
}

- (void)showRuleUrl:(QYCLA_BaseGiftDetailModel *)qyParm_detailModel{
    NSString *hour = [NSString stringWithFormat:@"%@",qyParm_detailModel.title_show];
    NSString *url = [NSString stringWithFormat:@"%@",qyParm_detailModel.title_gift_logo];

    MJWeakSelf
    [self showMenuView:hour showImage:qyParm_detailModel.title_rule_url.isNotBlank?true:false url:url loginBlock:^{
        if (qyParm_detailModel.title_rule_url.isNotBlank) {
            [weakSelf qyFunc_hidePrompt:^{}];
            [weakSelf qyFunc_eggInstruction:qyParm_detailModel.title_rule_url];
        }
    }];

}

- (void)showMenuView:(NSString *)showStr showImage:(BOOL)showImg url:(NSString *)url loginBlock:(void (^)(void))block{
    CGSize size = [showStr qyFunc_sizeWithFont:kGlobelRegularFont(10)];
    CGFloat width = size.width+kScaleWidth(15);

    if (!self.qyParm_menuHeadView) {
        UIView *headVIew = [UIView new];
        UIImageView *topheadImg = [UIImageView qyFunc_markImageByName:kHMD("gift_top_bg")];
        topheadImg.userInteractionEnabled = YES;
        [topheadImg addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
            if (block) {
                block();
            }
        }]];

        self.qyParm_menuHeadView = headVIew;
        [headVIew addSubview:topheadImg];
        
        [kWindow addSubview:self.qyParm_menuHeadView];

        topheadImg.whc_Size(kScaleWidth(351), kScaleWidth(36)).whc_Center(0, 0);
        CGFloat heig = kScaleWidth(36+14);
        headVIew.frame = CGRectMake(0, self.superview.mj_y-heig, kWidth, heig);
        
        UIButton *rightBtn = [UIButton new];
        [rightBtn setImage:kIMAGEMake(kHMD("home_right_wenhao")) forState:UIControlStateNormal];
        [headVIew addSubview:rightBtn];
        rightBtn.whc_SizeWH(kScaleWidth(12)).whc_CenterY(0).whc_RightSpace(kScaleWidth(29));
        rightBtn.hidden = true;
        rightBtn.tag = 9999;
        
        
        UIView *centerView = [[UIView alloc] init];
        [headVIew addSubview:centerView];
        
        [centerView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.center.mas_equalTo(headVIew);
        }];
        
        UILabel *lab1 = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(12)];
        [centerView addSubview:lab1];
        lab1.tag = 23;
        [lab1 mas_makeConstraints:^(MASConstraintMaker *make) {
            if (url.isNotBlank){
                make.left.mas_equalTo(10);
            }else{
                make.left.mas_equalTo(30);
            }
          
            make.top.mas_equalTo(0);
            make.bottom.mas_equalTo(0);
        }];
        
        
        UIImageView *img = [[UIImageView alloc] init];
        img.tag = 1000;
        [centerView addSubview:img];
        
        [img mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(lab1.mas_right).offset(kScaleWidth(4));
            make.centerY.mas_equalTo(lab1.mas_centerY);
            make.right.mas_equalTo(centerView.mas_right);
            make.width.mas_equalTo(kScaleWidth(24));
            make.height.mas_equalTo(kScaleWidth(24));
        }];
    }
    
    self.qyParm_menuHeadView.alpha = 1;
    UIButton *but1 = [self.qyParm_menuHeadView viewWithTag:9999];
    [but1 removeAllBlocksForControlEvents:UIControlEventTouchUpInside];
    [but1 addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        if (block) {
            block();
        }
    }];

    if (showImg) {
        but1.hidden = false;
    }else{
        but1.hidden = true;
    }
    UILabel *lab1 = [self.qyParm_menuHeadView viewWithTag:23];
    lab1.text = showStr;
    
    UIImageView *image = [self.qyParm_menuHeadView viewWithTag:1000];

    if (url.isNotBlank){
        [image qyFunc_setImageWithUrl:url];
        image.hidden = false;
    }else{
        image.hidden = YES;
    }
  
}

- (void)dealloc{
    [self.qyParm_menuHeadView removeFromSuperview];
    self.qyParm_menuHeadView = nil;
    
}

- (void)qyFunc_eggInstruction:(NSString *)ruleUrl {
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    QYCLA_EggInstructionView *instructionView = [[QYCLA_EggInstructionView alloc] initWithFrame:vc.view.bounds];
    instructionView.qyParm_isBox = true;
    [instructionView qyFunc_setInstructionUrl:[ruleUrl qyFunc_returnWebUrlForKiwi]];
    [vc.view addSubview:instructionView];
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView
{
    if(scrollView == self.contetnScrollView){
        NSInteger curSection = round(scrollView.contentOffset.x / kWidth);
        if(_delegate && [_delegate respondsToSelector:@selector(qyFunc_detailViewScrollToMenuIndex:)]){
            [_delegate qyFunc_detailViewScrollToMenuIndex:curSection];
        }
    }

    [self qyFunc_hidePrompt:^{}];
}

- (void)qyFunc_hidePrompt :(void (^)(void))block{
    if (self.qyParm_menuHeadView == nil) {
        if (block) {
            block();
        }
        return;
    }
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.02 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        if (self.qyParm_menuHeadView != nil) {
            [UIView animateWithDuration:0.1 animations:^{
                self.qyParm_menuHeadView.alpha = 0;
            }completion:^(BOOL finished) {
            }];
        }
        if (block) {
            block();
        }
    });
}

- (void)scrollToFaceGroupIndex:(NSInteger)index
{
    [self.contetnScrollView setContentOffset:CGPointMake(index * kWidth, 0) animated:false];
//    CGRect rect = CGRectMake(index * kWidth, 0, self.contetnScrollView.frame.size.width, self.contetnScrollView.frame.size.height);
//    [self.contetnScrollView scrollRectToVisible:rect animated:true];
}

- (NSMutableArray *)qyParm_faceGroups {
    if (!_qyParm_faceGroups) {
        _qyParm_faceGroups = [NSMutableArray array];
    }
    return _qyParm_faceGroups;
}
@end





