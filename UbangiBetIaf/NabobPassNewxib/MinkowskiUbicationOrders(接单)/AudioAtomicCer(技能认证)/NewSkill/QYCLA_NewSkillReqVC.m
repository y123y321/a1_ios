//
//  QYCLA_NewSkillReqVC.m
//  QYPUCT
//
//  Created by xgy on 20/10/2023.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_NewSkillReqVC.h"
#import "WSkillHomeModel.h"
#import "QYCLA_SkillModel.h"
#import "QYCLA_WebBaseView.h"
#import "QYCLA_GradientButton.h"

#import "QYCLA_XZCerReviewTypeView.h"

@interface QYCLA_NewSkillReqVC ()<UIScrollViewDelegate,UIGestureRecognizerDelegate>


@property (strong, nonatomic) UIScrollView *scrollView;
@property (strong, nonatomic) QYCLA_WebBaseView *webView;
@property (strong, nonatomic) UIView *btView;

@end

@implementation QYCLA_NewSkillReqVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.gk_navTitle = @"技能管理";

    
    if ([_qyParm_skillModel.certification_flg isEqualToString:@"C"]) {

        
        self.gk_navTitle = @"审核中";
        self.view.backgroundColor = kLineColor;
        QYCLA_XZCerReviewTypeView *reviewView = [[QYCLA_XZCerReviewTypeView alloc] init];
        reviewView.qyParm_skillModel = _qyParm_skillModel;
        reviewView.qyParm_cilkSender.hidden = YES;
        [self.view addSubview:reviewView];
        kWeakSelf
        reviewView.qyParm_callBack = ^{
            [weakSelf.navigationController popToRootViewControllerAnimated:true];
        };
        
        [reviewView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.offset(kMargin16 + kNavigationBarHeight);
            make.left.right.equalTo(self.view);
            make.bottom.offset(-kMargin16);
        }];
        
        [QYCLA_BuriedPointTool insertData:kHMD("apply_under_review")];
   
        return;
    }
    
    [self setup_UI];
    
    
    MJWeakSelf
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        
        
        
        if ([[QYCLA_UserDefaults qyFunc_getUserModel].technician_check_flg isEqualToString:@"Y"] && !_model) {

            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [weakSelf.scrollView setContentOffset:CGPointMake(kWidth*1, 0)];
                [weakSelf.scrollView setBackgroundColor:[UIColor clearColor]];
                [QYCLA_BuriedPointTool insertData:kHMD("apply_under_review")];
                
            });
        }
        
    });
    
    
    if (self.model) {
        [self.webView.webView loadHTMLString:self.html5String baseURL:nil];
    }
    

}



- (void)setup_UI {
    
    
    self.view.backgroundColor = kLineColor;
    [self.scrollView addSubview:self.btView];
    
 
    kWeakObj(self);
    QYCLA_XZCerReviewTypeView *reviewView = [[QYCLA_XZCerReviewTypeView alloc] init];
    reviewView.qyParm_skillModel = _qyParm_skillModel;
    reviewView.qyParm_callBack = ^{
        kStrongObj(self);
        [self.navigationController popToRootViewControllerAnimated:YES];
    };
    [self.scrollView addSubview:reviewView];
    
    [self.scrollView.subviews mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedSpacing:0 leadSpacing:0 tailSpacing:0];
    [self.scrollView.subviews mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.equalTo(self.scrollView);
        make.width.offset(kWidth);
    }];
    
    kCornerViewBorderRadius(self.scrollView, kScaleWidth(12), 0, [UIColor clearColor]);
}




- (void)nextAction{
    NSMutableDictionary *qyParm_dict = [NSMutableDictionary dictionaryWithDictionary:@{}];
    
    [qyParm_dict setValue:self.model.skill_id forKey:kHMD("skill_id")];
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/user/addTechnician") pamameters:qyParm_dict qySucHandler:^(id  _Nonnull responseObject) {
        
        
        kLog(@"%@",responseObject);
        [Toast showTipsViewWithString:@"资料提交成功，请等待审核"];
        
        
        [self.scrollView setContentOffset:CGPointMake(kWidth, 0) animated:true];
        [self.scrollView setBackgroundColor:[UIColor clearColor]];

    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:YES];

    
    

}
- (QYCLA_WebBaseView *)webView {
    if (!_webView) {
        _webView = [[QYCLA_WebBaseView alloc] init];
        
        [_webView viewWithTag:9999].hidden = true;
    }
    return _webView;
}


- (UIView *)btView {
    if (!_btView) {
        _btView = [[UIView alloc] init];
        
        UIView *ctView = [[UIView alloc] init];
        ctView.backgroundColor = [UIColor whiteColor];
        [ctView addSubview:self.webView];
        [_btView addSubview:ctView];
        
        
        [ctView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(_btView);
            make.left.offset(kMargin16);
            make.right.offset(-kMargin16);
            make.height.equalTo(_btView).multipliedBy(0.7);
        }];
        
        [self.webView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.offset(8);
            make.left.offset(kMargin16);
            make.right.offset(-kMargin16);
            make.bottom.offset(-8);
        }];
        
        UIButton *saveBtn = [[UIButton alloc] init];
        [saveBtn setTitle:@"申请认证" forState:(UIControlStateNormal)];
        saveBtn.titleLabel.font = kGlobelMediumFont(14);
        saveBtn.backgroundColor = kThemeColor;
        [saveBtn setTitleColor:[UIColor whiteColor] forState:(UIControlStateNormal)];
        [saveBtn addTarget:self action:@selector(nextAction) forControlEvents:(UIControlEventTouchUpInside)];
        [_btView addSubview:saveBtn];
        
        [saveBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(_btView);
            make.top.equalTo(self.webView.mas_bottom).offset(kScaleWidth(40));
            make.size.mas_equalTo(CGSizeMake(kScaleWidth(240), kScaleWidth(40)));
        }];
        
        kCornerViewBorderRadius(ctView, kScaleWidth(12), 0, [UIColor clearColor]);
        
        kCornerViewBorderRadius(saveBtn, kScaleWidth(20), 0, [UIColor clearColor]);
    }
    return _btView;
}


- (UIScrollView *)scrollView {
    if (!_scrollView) {
        _scrollView = [[UIScrollView alloc] init];
        _scrollView.pagingEnabled = YES;
        _scrollView.delegate = self;
        _scrollView.scrollEnabled = NO;
        _scrollView.backgroundColor = kBackgroundColor;
        [self.view addSubview:_scrollView];
        [_scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(kMargin16 + kNavigationBarHeight);
            make.left.bottom.right.equalTo(self.view);
        }];
    }
    return _scrollView;
}




//- (void)dealloc {
//    [[NSNotificationCenter defaultCenter]removeObserver:self];
//}
//
//
//- (void)viewWillAppear:(BOOL)animated {
//    id traget = self.navigationController.interactivePopGestureRecognizer.delegate;
//    UIPanGestureRecognizer * pan = [[UIPanGestureRecognizer alloc]initWithTarget:traget action:nil];
//    [self.view addGestureRecognizer:pan];
//}


@end
