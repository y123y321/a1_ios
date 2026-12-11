
#import "WGreatGodDayTaskVC.h"
#import "JXPagerView.h"
#import "JXCategoryView.h"
#import "WHC_AutoLayout.h"
#import "WSkillTaskRankVC.h"
#import "QYCLA_SkillModel.h"
#import "QYCLA_TaskBaseCell.h"


@interface WGreatGodDayTaskVC ()<JXPagerViewDelegate,JXCategoryViewDelegate,UITableViewDelegate,UITableViewDataSource>
@property (nonatomic, strong) JXPagerView *qyParm_pagingView;
@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;

@property(nonatomic, strong) UIView *qyParm_headerBgView;
@property (nonatomic, strong) UITableView *tableView;
@property(nonatomic, strong) NSMutableArray *dataSource;

@property(nonatomic, strong) NSMutableArray *titles;


@end

@implementation WGreatGodDayTaskVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kBackgroundColor;
    self.gk_navTitle = @"陪伴任务";
    
    _qyParm_pagingView = [[JXPagerView alloc] initWithDelegate:self];
    _qyParm_pagingView.backgroundColor = [UIColor clearColor];
    _qyParm_pagingView.mainTableView.backgroundColor = [UIColor clearColor];
    [self.view addSubview:self.qyParm_pagingView];
    [_qyParm_pagingView whc_AutoSize:kMargin16 top:0 right:kMargin16 bottom:0];
    self.qyParm_pagingView.listContainerView.collectionView.backgroundColor = [UIColor clearColor];
    kWeakObj(self);
    _qyParm_pagingView.mainTableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        kLog(@"%@", self.qyParm_pagingView.currentList);
        [self qyFunc_getData];
    }];
    [self qyFunc_getData];

}


- (void)qyFunc_getData {
    MJWeakSelf
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/user/getTechnicianTask") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *data = [responseObject valueForKey:@"d"];

        NSArray *list = data[@"list"];

        list = [NSArray yy_modelArrayWithClass:[XZSkillMyInfoModel class] json:list.yy_modelToJSONString];
        [weakSelf.dataSource removeAllObjects];
        [weakSelf.dataSource addObjectsFromArray:list];
        [weakSelf.tableView reloadData];
        CGFloat heig = kScaleWidth(52);
        heig =  heig + list.count * kScaleWidth(80);
        weakSelf.tableView.whc_Height(heig);
        weakSelf.qyParm_headerBgView.height = heig + kScaleWidth(5 + 16);
        [weakSelf.qyParm_pagingView refreshTableHeaderView];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [weakSelf.qyParm_pagingView.mainTableView.mj_header endRefreshing];
    } showLoading:true];
}



- (UIView *)tableHeaderViewInPagerView:(JXPagerView *)pagerView{
    return self.qyParm_headerBgView;
}

- (NSUInteger)tableHeaderViewHeightInPagerView:(JXPagerView *)pagerView {
    return self.qyParm_headerBgView.height;
}

- (NSUInteger)heightForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return 50;
}

- (UIView *)viewForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return self.qyParm_categoryView;
}

- (NSInteger)numberOfListsInPagerView:(JXPagerView *)pagerView {
    return self.titles.count;
}
- (id<JXPagerViewListViewDelegate>)pagerView:(JXPagerView *)pagerView initListAtIndex:(NSInteger)index{
    MJWeakSelf;
    WSkillTaskRankVC *vc = [[WSkillTaskRankVC alloc] init];
    vc.type = index == 0?kHMD("day"):kHMD("week");

    return vc;
}
 
- (UIView *)qyParm_headerBgView{
    if (!_qyParm_headerBgView) {
        kWeakObj(self)
        UIView *qyParm_bgView = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth,kScaleWidth(55))];

        [qyParm_bgView addSubview:self.tableView];
        self.tableView.whc_TopSpace(kScaleWidth(5)).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(52));
        
        _qyParm_headerBgView = qyParm_bgView;
    }
    
    
    return _qyParm_headerBgView;;
}



- (JXCategoryTitleView *)qyParm_categoryView {
    
    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 0, kWidth - kScaleWidth(32), kScaleWidth(20))];
        _qyParm_categoryView.titles = self.titles;
        _qyParm_categoryView.backgroundColor = [UIColor clearColor];
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kTitleColor222;
        _qyParm_categoryView.titleFont = kGlobelRegularFont(14);
        _qyParm_categoryView.titleSelectedFont = kGlobelMediumFont(14);
        _qyParm_categoryView.titleColor = kTitleColor666;
        _qyParm_categoryView.titleColorGradientEnabled = YES;
        
        _qyParm_categoryView.titleLabelZoomEnabled = YES;
        _qyParm_categoryView.titleLabelZoomScale = 1.2;

        _qyParm_categoryView.contentScrollView = self.qyParm_pagingView.listContainerView.collectionView;
        
        UIImageView *img = [[UIImageView alloc]initWithImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
            corner.radius = QQRadiusMakeSame(kScaleWidth(12)); 
            corner.fillColor = kWhiteColor;
        } size:CGSizeMake(kScaleWidth(343),50+ kScaleWidth(15))]];
        [_qyParm_categoryView addSubview:img];
        [_qyParm_categoryView sendSubviewToBack:img];
        img.whc_CenterX(0).whc_TopSpace(0);
        
        JXCategoryIndicatorLineView *qyParm_lineView = [[JXCategoryIndicatorLineView alloc] init];
        qyParm_lineView.indicatorColor = kThemeColor;
        qyParm_lineView.indicatorWidth = kScaleWidth(20);
        qyParm_lineView.indicatorHeight = kScaleWidth(2);
        qyParm_lineView.verticalMargin = kScaleWidth(3);
        self.qyParm_categoryView.indicators = @[qyParm_lineView];
    }
    return _qyParm_categoryView;
}
- (NSMutableArray<NSString *> *)titles {
    
    if (!_titles) {
        _titles = [NSMutableArray arrayWithArray:@[@"日榜",@"周榜"]];
    }
    return _titles;
}

- (UITableView *)tableView {
    if (!_tableView) {
        _tableView = [[UITableView alloc] init];
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.estimatedRowHeight = 0;
        _tableView.estimatedSectionFooterHeight = 0;
        _tableView.estimatedSectionHeaderHeight = 0;
        _tableView.showsVerticalScrollIndicator = false;
        _tableView.showsHorizontalScrollIndicator = false;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.scrollEnabled = false;
        _tableView.backgroundColor = [UIColor clearColor];
        
        [_tableView registerClass:[QYCLA_TaskBaseCell class] forCellReuseIdentifier:kHMD("XZTaskBaseCell")];

        
        [_tableView registerClass:[UITableViewCell class] forCellReuseIdentifier:kHMD("UITableViewCell")];


    }
    return _tableView;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
}






- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_TaskBaseCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("XZTaskBaseCell")];

    cell.infoModel = indexPath.row == 0 ? nil : self.dataSource[indexPath.row-1];
    cell.isTitle = indexPath.row;
    return cell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    if (indexPath.row == 0) {
        return kScaleWidth(52);
    } else {
        return kScaleWidth(80);
    }
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSource.count + 1;
}


- (void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath
{
    CGFloat radius = kScaleWidth(12);
    cell.backgroundColor = UIColor.clearColor;
    CAShapeLayer *normalLayer = [[CAShapeLayer alloc] init];
    CAShapeLayer *selectLayer = [[CAShapeLayer alloc] init];
    CGRect bounds = CGRectInset(cell.bounds, 0, 0);
    NSInteger rowNum = [tableView numberOfRowsInSection:indexPath.section];
    UIBezierPath *bezierPath = nil;
    if (rowNum == 1) {
        bezierPath = [UIBezierPath bezierPathWithRoundedRect:bounds
                                           byRoundingCorners:UIRectCornerAllCorners
                                                 cornerRadii:CGSizeMake(radius, radius)];
    } else {
        if (indexPath.row == 0) {
            bezierPath = [UIBezierPath bezierPathWithRoundedRect:bounds
                                               byRoundingCorners:(UIRectCornerTopLeft|UIRectCornerTopRight)
                                                     cornerRadii:CGSizeMake(radius, radius)];
            
        } else if (indexPath.row == rowNum - 1) {
            bezierPath = [UIBezierPath bezierPathWithRoundedRect:bounds
                                               byRoundingCorners:(UIRectCornerBottomLeft|UIRectCornerBottomRight)
                                                     cornerRadii:CGSizeMake(radius, radius)];
        } else {
            bezierPath = [UIBezierPath bezierPathWithRect:bounds];
        }
    }
    normalLayer.path = bezierPath.CGPath;
    selectLayer.path = bezierPath.CGPath;
    
    
    UIView *nomarBgView = [[UIView alloc] initWithFrame:bounds];
    normalLayer.fillColor = kWhiteColor.CGColor;
    [nomarBgView.layer insertSublayer:normalLayer atIndex:0];
    nomarBgView.backgroundColor = UIColor.clearColor;
    cell.backgroundView = nomarBgView;
    
}


- (NSMutableArray *)dataSource{
    if (!_dataSource) {
        _dataSource = @[].mutableCopy;
    }
    return _dataSource;
}


- (void)qyFunc_setButtonArributedWithButton:(UIButton *)button totalString:(NSString *)totalString rangeString:(NSString *)rangeString {
    
    NSMutableAttributedString *title = [[NSMutableAttributedString alloc] initWithString:totalString];

    title.yy_font = kGlobelRegularFont(12);
    
    NSMutableAttributedString *time = [[NSMutableAttributedString alloc] initWithString:rangeString];
    time.yy_font = kGlobelMediumFont(16);
    
    [title yy_appendString:@"\n"];



    [title appendAttributedString:time];
    title.yy_lineSpacing = 7;
    title.yy_color = kWhiteColor;
    title.yy_alignment = NSTextAlignmentCenter;
    [button setAttributedTitle:title forState:UIControlStateNormal];
}


@end
