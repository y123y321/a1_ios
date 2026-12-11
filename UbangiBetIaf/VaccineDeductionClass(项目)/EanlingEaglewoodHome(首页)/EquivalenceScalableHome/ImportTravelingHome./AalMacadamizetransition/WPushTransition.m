

#import "WPushTransition.h"
#import "QYCLA_CompanyCategoryCell.h"
#import "QYCLA_SkillDetailSubVC.h"


@interface WPushTransition()

@property(nonatomic, assign) UINavigationControllerOperation type;

@property(nonatomic, strong) QYCLA_CompanyCategoryCell *cell;
@end

@implementation WPushTransition


- (instancetype)initWithTransitionType:(UINavigationControllerOperation)opeartion cell:(nonnull QYCLA_CompanyCategoryCell *)cell{
    if (self = [super init]) {
        self.type = opeartion;
        self.cell = cell;
    }
    return self;
}

- (NSTimeInterval)transitionDuration:(id<UIViewControllerContextTransitioning>)transitionContext{
    return 0.3;
}


- (UILabel *)backLab:(UILabel *)lab {
    UILabel *lab1 = [UILabel new];
    lab1.text = lab.text;
    lab1.font = lab.font;
    lab1.textColor = lab.textColor;
    return lab1;
}

- (void)animateTransition:(id<UIViewControllerContextTransitioning>)transitionContext{
    
    QYCLA_SkillDetailSubVC *toViewController = (QYCLA_SkillDetailSubVC *)[transitionContext viewControllerForKey:UITransitionContextToViewControllerKey];
        


    UIViewController *fromViewController = [transitionContext viewControllerForKey:UITransitionContextFromViewControllerKey];
    
    UIView *toView = nil;
    UIView *fromView = nil;
    
    if ([transitionContext respondsToSelector:@selector(viewForKey:)]) {
        fromView = [transitionContext viewForKey:UITransitionContextFromViewKey];
        toView = [transitionContext viewForKey:UITransitionContextToViewKey];
    } else {
        fromView = fromViewController.view;
        toView = toViewController.view;
    }
    
    
    UIView *containView = [transitionContext containerView];

    UIView *qyParm_bgView = [UIView new];
    qyParm_bgView.frame = [containView convertRect:self.cell.contentView.frame fromView:self.cell.contentView.superview];
    qyParm_bgView.backgroundColor = self.cell.qyParm_bgColor;
    qyParm_bgView.layer.cornerRadius = kScaleWidth(16);
    
    UILabel *lab = [self backLab: self.cell.qyParm_titleLab];
    UILabel *lab2 = [self backLab: self.cell.qyParm_subTitleLab];

    UIImageView *img1 = [[UIImageView alloc]initWithImage:self.cell.qyParm_bgImg.image];

    lab.frame = [containView convertRect:self.cell.qyParm_titleLab.frame fromView:self.cell.qyParm_titleLab.superview];
    lab2.frame = [containView convertRect:self.cell.qyParm_subTitleLab.frame fromView:self.cell.qyParm_subTitleLab.superview];
    img1.frame = [containView convertRect:self.cell.qyParm_bgImg.frame fromView:self.cell.qyParm_bgImg.superview];

    self.cell.qyParm_titleLab.hidden = true;
    self.cell.qyParm_subTitleLab.hidden = true;
    self.cell.qyParm_bgImg.hidden = true;

    
    


    toView.frame = [transitionContext finalFrameForViewController:toViewController];
    toView.alpha = 0;
    toViewController.qyParm_titleLab.alpha = 0;
    toViewController.qyParm_contentLab.alpha = 0;
    toViewController.qyParm_contentImg.alpha = 0;

    


    [containView addSubview:toView];
    [containView addSubview:qyParm_bgView];
    [containView addSubview:img1];
    [containView addSubview:lab];
    [containView addSubview:lab2];

    
    lab.width = lab.width *2;
    lab2.width = lab.width *2;
    [UIView animateWithDuration:[self transitionDuration:transitionContext] animations:^{
        lab.font = kGlobelMediumFont(22);
        lab2.font = kGlobelRegularFont(12);
        lab.origin = CGPointMake(kScaleWidth(19), kScaleWidth(38)+kNavigationBarHeight);
        CGFloat lab2Y = CGRectGetMaxY(lab.frame) + kScaleWidth(12);
        lab2.origin = CGPointMake(kMargin16, lab2Y);
        CGFloat h = img1.size.height *0.3;
        img1.size = CGSizeMake(img1.size.width *1.3, img1.size.height *1.3);
        img1.origin = CGPointMake(kWidth-kMargin16-img1.width, lab2Y - h);
        qyParm_bgView.frame = CGRectMake(0, 0, kWidth, kScaleWidth(168 + 28)+kNavigationBarHeight);
        toView.alpha = 1.0;
        
    } completion:^(BOOL finished) {
        toViewController.qyParm_titleLab.alpha = 1;
        toViewController.qyParm_contentLab.alpha = 1;
        toViewController.qyParm_contentImg.alpha = 1;
        img1.alpha = 0;
        lab.alpha = 0;
        lab2.alpha = 0;

        
        [img1 removeFromSuperview];
        [lab removeFromSuperview];
        [lab2 removeFromSuperview];
        [qyParm_bgView removeFromSuperview];
        self.cell.qyParm_titleLab.hidden = false;
        self.cell.qyParm_subTitleLab.hidden = false;
        self.cell.qyParm_bgImg.hidden = false;
        [transitionContext completeTransition:YES];
 
        [UIView animateWithDuration:0.2 animations:^{
        }completion:^(BOOL finished) {
        }];
    }];
    
}


@end
