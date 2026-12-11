//
//  TFGameView.m
//  QYPUCT
//
//  Created by panda on 1/8/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "TFGameView.h"
#import "QYCLA_YZEUIKit.h"
#import "QYCLA_WebBaseView.h"
#import "TFWebBaseView.h"
#import <Kiwi/Kiwi.h>


@interface TFGameView ()<UIGestureRecognizerDelegate>
@property (nonatomic,strong) UIView *containerView;

@property (nonatomic,copy) NSString *roomId;
@property (nonatomic,strong) GameModel *gameModel;

@end
@implementation TFGameView

- (instancetype)initWithFrame:(CGRect)frame roomId:(NSString *)roomId gameModel:(GameModel *)gameModel{
    
    if (self = [super initWithFrame:frame]) {
        self.roomId = roomId;
        self.gameModel = gameModel;
        
        self.backgroundColor = [UIColor clearColor];
        UIView * alphaView = [[UIView alloc] initWithFrame:self.bounds];
        alphaView.backgroundColor = [UIColor blackColor];
        alphaView.alpha = 0.3;
        [self addSubview:alphaView];
        
        self.containerView.backgroundColor = [UIColor clearColor];
        [self setUpView:self.gameModel.gameUrl];
        [self addGesture];
        
    }
    return self;
}


-(void)setUpView:(NSString *)url{
    
    
    UIView *containerView = [[UIView alloc] init];
    [self addSubview:containerView];
    self.containerView = containerView;
    
    CGFloat height = 0;
    if ([self.gameModel.gameCode isEqualToString:@"forest"]){
        height = kScaleWidth(420) + kSafeAreaBottomHeight;
    }else {
        if ([NSString isBlankString:self.gameModel.showRate]) {
            height = kHeight;
        }else{
            if (self.gameModel.showRate.floatValue > 0) {
                height = kWidth * self.gameModel.showRate.floatValue;
            }else{
                height = kHeight;
            }
        }
    }
   
    self.containerView.frame = CGRectMake(0, kHeight, kWidth, height);
    
    [[NSUserDefaults standardUserDefaults] setObject:self.gameModel.gameId forKey:[NSString stringNamed:@"webViewGameId"]];
    [[NSUserDefaults standardUserDefaults] synchronize];
    
    
    kWeakSelf
    if ([self.gameModel.gameCode isEqualToString:@"forest"]) {
        
        TFWebBaseView *webView = [[TFWebBaseView alloc] initWithFrame:CGRectZero roomId:self.roomId];
        webView.webView.backgroundColor = [UIColor clearColor];
        [webView.webView setOpaque:false];
        [webView setUrl:[self appendUrl]];
        [self.containerView addSubview:webView];
        [webView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(weakSelf.containerView);
        }];
        webView.closeClick = ^{
            [weakSelf hideView];
        };

    }else{
        
        QYCLA_WebBaseView *webView = [[QYCLA_WebBaseView alloc] initWithFrame:CGRectZero roomId:self.roomId gameModel:self.gameModel];
        webView.webView.backgroundColor = [UIColor clearColor];
        [webView.webView setOpaque:false];
        [webView setUrl:[self appendUrl]];
        [self.containerView addSubview:webView];
        [webView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(weakSelf.containerView);
        }];
        webView.qyParm_backUrl = ^{
            [weakSelf hideView];
        };
    }
    [self showView];
}

//游戏域名
-(NSString *)appendUrl{
    if ([NSString isBlankString:self.gameModel.proxyFlag]) {
        return self.gameModel.gameUrl;
    }
    NSString *api1 = [[NSUserDefaults standardUserDefaults] objectForKey:@"YZGameUrl"];
    NSString *url = [NSString stringWithFormat:@"%@%@",api1,self.gameModel.proxyPath];
    return url;
}


- (void)addGesture {
    
    kWeakSelf
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [weakSelf hideView];
    }];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{

    if ([touch.view isDescendantOfView:self.containerView]) {
        return NO;
    }
    return YES;
}


- (void)hideView {
 
    if ([self.gameModel.gameCode isEqualToString:@"forest"]) {
        //退出群主
        [[QYCLA_YZEUIKit sharedInstance]qyParm_logouGroupByGroupID:[QYCLA_UserDefaults qyFunc_getUserModel].forest_game_group WithSucc:^{
            NSLog(@"退出群主");
        } fail:^(int code, NSString *msg) {
            
        }];
    }
    
    [self leftGameRequest];
    
    
    MJWeakSelf
    [UIView animateWithDuration:0.3 animations:^{
        weakSelf.containerView.top = weakSelf.height;
    } completion:^(BOOL finished) {
  
        [weakSelf removeFromSuperview];
    }];
}

- (void)showView {
    MJWeakSelf
    self.containerView.top = self.height;
    [UIView animateWithDuration:0.3 animations:^{
        weakSelf.containerView.bottom = weakSelf.height;
    }];
}
- (void)dealloc{
    kLog(@"TFGameView销毁");
}

-(void)leftGameRequest{
    NSMutableDictionary *dic = [NSMutableDictionary dictionary];
    [dic setValue:self.gameModel.gameId forKey:@"gameId"];
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"games/common/leaveGame" pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {
        [[NSUserDefaults standardUserDefaults] removeObjectForKey:@"webViewGameId"];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {

    } showLoading:false];
}
@end


