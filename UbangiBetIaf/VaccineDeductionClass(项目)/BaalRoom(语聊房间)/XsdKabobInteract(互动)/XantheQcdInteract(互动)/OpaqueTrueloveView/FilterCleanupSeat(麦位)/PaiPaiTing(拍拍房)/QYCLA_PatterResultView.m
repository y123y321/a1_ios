//
//  QYCLA_PatterResultView.m
//  QYPUCT
//
//  Created by panda on 15/8/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "QYCLA_PatterResultView.h"
#import "QYCLA_SVGPas.h"


@interface QYCLA_PatterResultView ()<SVGAPlayerDelegate>
@property(nonatomic, strong) SVGAPlayer *avatarPlayer;
@property(nonatomic, strong) SVGAPlayer *player;
@property(nonatomic, strong) UILabel *leftLab;
@property(nonatomic, strong) UILabel *rightLab;
@property(nonatomic, strong) YYLabel *nick;
@property(nonatomic, strong) UIView *line;



@end

@implementation QYCLA_PatterResultView




-(void)imageForUrl:(NSString *)url key:(NSString *)key text:(NSString *)text{
    kWeakSelf
    UIImageView * userImageView = [[UIImageView alloc] init];
    
    [userImageView qyFunc_setImageWithUrl:url completion:^(UIImage * _Nonnull image) {
        UIImage *oldImg =[image imageWithCornerRadius:image.size.width/2];
        AsyncRunInMain(^{
            [weakSelf.avatarPlayer setImage:oldImg forKey:key];
        });
        [userImageView removeFromSuperview];
    }];
    
    
//    UIImage *textImg = [self qyFunc_needSaveIamge:lab];
//    [weakSelf.avatarPlayer setImage:textImg forKey:key];
    
    if ([key isEqualToString:@"psd_28"]){
        self.leftLab.text = text;
//        [weakSelf.avatarPlayer setImage:textImg forKey:@"psd_282"];
    }else{
        self.rightLab.text = text;
//        [weakSelf.avatarPlayer setImage:textImg forKey:@"psd_303"];
    }
    
}
- (UIImage *)qyFunc_needSaveIamge:(UIView *)view
{
    CGSize s = CGSizeMake(view.width , view.height);
    UIGraphicsBeginImageContextWithOptions(s, NO, [UIScreen mainScreen].scale);
    [view.layer renderInContext:UIGraphicsGetCurrentContext()];
    UIImage*image = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return image;
}

-(instancetype)initWithFrame:(CGRect)frame{
    if (self = [super initWithFrame:frame]){
        [self initView];
        
    }
    return self;
}
-(void)initWithType:(NSString *)type leftImg:(NSString *)leftImg rightImg:(NSString *)rightImg leftNick:(NSString *)leftNick rightNick:(NSString *)rightNick{
    
    kWeakSelf
    if ([type isEqualToString:@"success"]){
        [KKPSVG playByName2:@"patter_success" completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
            weakSelf.player.videoItem = videoItem;
            [weakSelf.player startAnimation];
        }];
        [self nickSuccess:self.relation_name type:@"success"];
        //头像昵称
        [KKPSVG playByName2:@"avatar" completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
            weakSelf.avatarPlayer.videoItem = videoItem;
            [weakSelf.avatarPlayer startAnimation];
        }];
        
        [self imageForUrl:leftImg key:@"psd_28" text:leftNick];
        [self imageForUrl:rightImg key:@"psd_30" text:rightNick];
        
        self.avatarPlayer.hidden = false;
    }else{
        [KKPSVG playByName2:@"patter_error" completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
            weakSelf.player.videoItem = videoItem;
            [weakSelf.player startAnimation];
        }];
        [self nickSuccess:@"本场没有拍成关系的用户" type:@"fail"];
        
        self.avatarPlayer.hidden = true;
    }

    
 
    
}

-(void)nickSuccess:(NSString *)nick type:(NSString *)type{
    if ([type isEqualToString:@"success"]){
        //设置nick
        NSMutableAttributedString *text1 = [[NSMutableAttributedString alloc] initWithString:@"拍成【"];
        text1.yy_font = kGlobelMediumFont(15);
        text1.yy_color = [UIColor whiteColor];
       
        NSMutableAttributedString *text2 = [[NSMutableAttributedString alloc] initWithString:nick];
        text2.yy_font = kGlobelSemiboldFont(15);
        text2.yy_color = kColor(0xFFD375);
        
        
        NSString *day;
        if ([self.add_days isEqualToString:@"-1"]){
            day = @"永久";
        }else{
            day = [NSString stringWithFormat:@"%@天",self.add_days];
        }
        NSMutableAttributedString *text3 = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@"】的关系%@",day]];
        text3.yy_font = kGlobelMediumFont(15);
        text3.yy_color = [UIColor whiteColor];
        
        [text1 appendAttributedString:text2];
        [text1 appendAttributedString:text3];
        self.nick.attributedText = text1;
    }else{
        NSMutableAttributedString *text1 = [[NSMutableAttributedString alloc] initWithString:nick];
        text1.yy_font = kGlobelMediumFont(15);
        text1.yy_color = [UIColor whiteColor];
        self.nick.attributedText = text1;
    }
}
-(void)initView{
    UIView * alphaView = [[UIView alloc] init];
    alphaView.backgroundColor = kRGBColor(0x000000, 0.3);
    [self addSubview:alphaView];
    alphaView.frame = self.bounds;
    [alphaView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(alphaClick)]];
    
    
    UIView * contView = [[UIView alloc] init];
    [self addSubview:contView];
    
    [contView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.mas_equalTo(kScaleWidth(280));
        make.height.mas_equalTo(kScaleWidth(230));
        make.center.equalTo(self);
    }];
    
    UIImageView *contViewBg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"patter_relation_bg"]];
    contViewBg.contentMode = UIViewContentModeScaleAspectFill;
    [contView addSubview:contViewBg];
    [contViewBg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(contView);
    }];
    
    [contView addSubview:self.player];
    [self.player mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(contView).offset(4);
        make.centerX.equalTo(contView);
        make.width.mas_equalTo(kScaleWidth(280));
        make.height.mas_equalTo(kScaleWidth(64));
    }];
    
    [contView addSubview:self.avatarPlayer];
    [self.avatarPlayer mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.mas_equalTo(-kScaleWidth(30));
        make.centerX.equalTo(contView);
        make.width.mas_equalTo(kScaleWidth(280));
        make.height.mas_equalTo(kScaleWidth(70));
    }];
    
    [contView addSubview:self.leftLab];
    [self.leftLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(contView).offset(-kScaleWidth(44));
        make.bottom.mas_equalTo(-kScaleWidth(10));
        make.width.mas_equalTo(kScaleWidth(60));
    }];
    
    [contView addSubview:self.rightLab];
    [self.rightLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(contView).offset(kScaleWidth(54));
        make.bottom.mas_equalTo(-kScaleWidth(10));
        make.width.mas_equalTo(kScaleWidth(60));
    }];
    
    self.line= [[UIView alloc] init];
    self.line.backgroundColor = kColor(0x292676);
    [contView addSubview:self.line];
    [self.line mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.mas_equalTo(kScaleWidth(0.5));
        make.bottom.mas_equalTo(self.avatarPlayer.mas_top).offset(-kScaleWidth(10));
        make.left.mas_equalTo(kScaleWidth(8));
        make.right.mas_equalTo(-kScaleWidth(8));
    }];
    
    
    [contView addSubview:self.nick];
    
    [self.nick mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(contView);
        make.top.equalTo(self.player.mas_bottom);
        make.bottom.equalTo(self.line.mas_top);
    }];
    
    
    self.leftLab.hidden = true;
    self.rightLab.hidden = true;

}


- (void)svgaPlayerDidAnimatedToPercentage:(CGFloat)percentage{
    kLog(@"%lf",percentage);
}
- (void)svgaPlayerDidFinishedAnimation:(SVGAPlayer *)player{
    
    NSLog(@"结束");
//    self.player.hidden = YES;
    
    if (player == self.avatarPlayer){
        self.leftLab.hidden = false;
        self.rightLab.hidden = false;
    }
    [player pauseAnimation];
    
}

-(void)alphaClick{
    NSLog(@"31313");
    self.hidden = true;
}

-(SVGAPlayer *)avatarPlayer{
    if (!_avatarPlayer){
        _avatarPlayer = [SVGAPlayer new];
        _avatarPlayer.loops = 1;
        _avatarPlayer.contentMode = UIViewContentModeScaleAspectFill;
        _avatarPlayer.clearsAfterStop = false;
        _avatarPlayer.delegate = self;
        _avatarPlayer.fillMode=@"Forward";
        _avatarPlayer.userInteractionEnabled = false;
    }
    return _avatarPlayer;
}

//psd_28
//psd_30
-(SVGAPlayer *)player{
    if (!_player){
        _player = [SVGAPlayer new];
        _player.loops = 1;
        _player.contentMode = UIViewContentModeScaleAspectFill;
        _player.clearsAfterStop = false;
        _player.delegate = self;
        _player.fillMode=@"Forward";
        _player.userInteractionEnabled = false;
    }
    return _player;
}
-(UILabel *)leftLab{
    if (!_leftLab){
        _leftLab = [[UILabel alloc] init];
        _leftLab.textColor = [UIColor whiteColor];
        _leftLab.font = kGlobelRegularFont(12);
        _leftLab.textAlignment = NSTextAlignmentCenter;
    }
    return _leftLab;
}

-(UILabel *)rightLab{
    if (!_rightLab){
        _rightLab = [[UILabel alloc] init];
        _rightLab.textColor = [UIColor whiteColor];
        _rightLab.font = kGlobelRegularFont(12);
        _rightLab.textAlignment = NSTextAlignmentCenter;
    }
    return _rightLab;
}

-(YYLabel *)nick{
    if (_nick == nil) {
        _nick = [[YYLabel alloc] init];
        _nick.textAlignment = NSTextAlignmentCenter;

    }
    return _nick;
}
@end
