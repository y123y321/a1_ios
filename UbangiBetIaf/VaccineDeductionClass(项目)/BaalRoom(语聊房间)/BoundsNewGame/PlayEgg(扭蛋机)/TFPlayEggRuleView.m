//
//  TFRabbitRuleView.m
//  QYPUCT
//
//  Created by panda on 7/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "TFPlayEggRuleView.h"
#import "QYCLA_WebBaseView.h"

@interface TFPlayEggRuleView ()
@property (nonatomic, strong) UIView *containerView;
@property (nonatomic, copy) NSString *url;

@end

@implementation TFPlayEggRuleView
- (instancetype)initWithFrame:(CGRect)frame url:(NSString *)url{
    
    if (self = [super initWithFrame:frame]) {
        self.url = url;
        [self initView];
        [self qyFunc_showView];
    }
    return self;
}


-(void)initView{
    kWeakSelf
    UIView *alphaView = [[UIView alloc] initWithFrame:self.bounds];
    alphaView.userInteractionEnabled = true;
    [self addSubview:alphaView];
    [alphaView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [weakSelf qyFunc_hideView];
    }]];
    
    [self addSubview:self.containerView];
    
    UIImageView *imageView = [[UIImageView alloc] init];
    imageView.contentMode = UIViewContentModeScaleToFill;
    imageView.image = [UIImage imageNamed:@"playegg_gift_rule_bg"];
    [self.containerView addSubview:imageView];
    [imageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.right.bottom.equalTo(self.containerView);
    }];
    
    
    UIButton *deleteBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    [deleteBtn setImage:[UIImage imageNamed:@"playegg_delete"] forState:UIControlStateNormal];
    [self.containerView addSubview:deleteBtn];
    [deleteBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(66));
        make.right.offset(-kScaleWidth(10));
    }];
    [deleteBtn addTarget:self action:@selector(qyFunc_hideView) forControlEvents:UIControlEventTouchUpInside];
    
    
    QYCLA_WebBaseView *webView = [[QYCLA_WebBaseView alloc] init];
    webView.qyParm_isGoingBack = false;
    webView.backgroundColor = [UIColor clearColor];
    webView.webView.backgroundColor = [UIColor clearColor];
    [webView.webView setOpaque:false];
    [webView setUrl:self.url];
    [self.containerView addSubview:webView];
    
    [webView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(120));
        make.left.offset(0);
        make.right.offset(0);
        make.bottom.offset(-kScaleWidth(12));
    }];
    
    webView.qyParm_backUrl = ^{
        [weakSelf qyFunc_hideView];
    };
    
}

- (void)qyFunc_hideView {
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.top = self.height;
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
}

- (void)qyFunc_showView {
    self.containerView.top = self.height;
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.bottom = self.height;
    }];
}

-(UIView *)containerView{
    if (!_containerView) {
        
        CGFloat height = kScaleWidth(475) + kScaleWidth(70);
        _containerView = [[UIView alloc] initWithFrame:CGRectMake(0,kHeight, kWidth, height)];
        _containerView.backgroundColor = [UIColor clearColor];
    
    }
    return _containerView;
}
@end
