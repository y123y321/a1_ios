//
//  SystemViewController.m
//  QYPUCT
//
//  Created by panda on 1/7/2025.
//  Copyright © 2025 xuegao. All rights reserved.
//

#import "SystemViewController.h"
#import "QYCLA_SystemAnnounceController.h"
#import "QYCLA_SystemMessageController.h"
#import "JXCategoryTitleView.h"
#import "JXCategoryView.h"

@interface SystemViewController ()<JXCategoryListContainerViewDelegate,JXCategoryViewDelegate>
@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;
@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;
@end

@implementation SystemViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    self.gk_navTitle = @"系统消息";
    self.gk_navBackgroundColor = UIColor.clearColor;
    self.view.backgroundColor = kBackgroundColor;
    
    [self.view addSubview:self.qyParm_categoryView];
    [self.view addSubview:self.qyParm_listContainerView];
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
    [self.qyParm_categoryView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.offset(0);
        make.height.offset(kScaleWidth(40));
        make.top.equalTo(self.gk_navigationBar.mas_bottom);
    }];
    [self.qyParm_listContainerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.offset(0);
        make.top.equalTo(self.qyParm_categoryView.mas_bottom);
    }];

    
}

- (JXCategoryListContainerView *)qyParm_listContainerView {
    if (_qyParm_listContainerView == nil) {
        _qyParm_listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
    }
    return _qyParm_listContainerView;
}


- (JXCategoryTitleView *)qyParm_categoryView {

    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectZero];
        _qyParm_categoryView.titles = @[@"系统消息",@"官方公告"];
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kTitleColor222;
        _qyParm_categoryView.titleSelectedFont = kGlobelMediumFont(16);
        _qyParm_categoryView.titleFont = kGlobelMediumFont(16);
        _qyParm_categoryView.titleColor = [UIColor ls_colorWithHexString:@"#737373" alpha:1];
        _qyParm_categoryView.cellSpacing = kScaleWidth(20);
        _qyParm_categoryView.averageCellSpacingEnabled = false;
        _qyParm_categoryView.contentEdgeInsetLeft = kScaleWidth(20);
        
        JXCategoryIndicatorLineView *qyParm_lineView = [[JXCategoryIndicatorLineView alloc] init];
        qyParm_lineView.indicatorColor = kColor(0x181818);
        qyParm_lineView.indicatorWidth = kScaleWidth(8);
        qyParm_lineView.indicatorHeight = kScaleWidth(4);
        
        qyParm_lineView.verticalMargin = kScaleWidth(3);

        _qyParm_categoryView.indicators = @[qyParm_lineView];


    }
    return _qyParm_categoryView;
}

- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index{
}

- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{

        if(index == 0){
            QYCLA_SystemMessageController *vc = [QYCLA_SystemMessageController new];
            return vc;
        }else if(index == 1){
            QYCLA_SystemAnnounceController *vc = [QYCLA_SystemAnnounceController new];
            return vc;
        }
 
    
    return nil;
    
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return 2;
}



/*
#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.
}
*/

@end
