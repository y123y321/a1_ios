
#import "QYCLA_DatingResultView.h"
#import "QYCLA_VoiceRoomBaseModel.h"
#import "QYCLA_VoiceRoomSeatContainerView.h"

#import <SVGAParser.h>
#import <SVGAPlayer.h>

static CGFloat const qyParm_HEART_SHOW_DURATION = 0.3;
static CGFloat const qyParm_HEART_MOVE_CENTER_DURATION = 1.5;
static CGFloat const qyParm_HEART_CRASH_DURATION = 0.3;
static CGFloat const qyParm_COUPLE_SUCCESS_DURATION = 5.0;

@interface YZEDatingResultListModel : NSObject

@property (nonatomic, copy) NSString *first_user_id;
@property (nonatomic, copy) NSString *first_user_nickname;
@property (nonatomic, copy) NSString *first_user_avatar;
@property (nonatomic, copy) NSString *first_heart_value;
@property (nonatomic, copy) NSString *first_room_seat_number;
@property (nonatomic, copy) NSString *second_user_id;
@property (nonatomic, copy) NSString *second_user_nickname;
@property (nonatomic, copy) NSString *second_user_avatar;
@property (nonatomic, copy) NSString *second_heart_value;
@property (nonatomic, copy) NSString *second_room_seat_number;
@property (nonatomic, copy) NSString *animation_flg;

@end

@implementation YZEDatingResultListModel



@end

@interface YZEDatingResultModel : NSObject

@property (nonatomic, strong) NSArray <YZEDatingResultListModel *>*success_list;

@end

@implementation YZEDatingResultModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
   
    return @{kHMD("success_list"): [YZEDatingResultListModel class]};


}

@end


@interface YZEDatingResultSuccessView : UIView

@property (nonatomic, weak) UIImageView *qyParm_backgroundImageView;
@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_firstAvatar;
@property (nonatomic, weak) UILabel *qyParm_firstNickname;
@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_secondAvatar;
@property (nonatomic, weak) UILabel *qyParm_secondNickname;
@end

@implementation YZEDatingResultSuccessView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        
        UIImageView *qyParm_backgroundImageView = [[UIImageView alloc] init];
        qyParm_backgroundImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("room_dating_result_tips")];

        [self addSubview:qyParm_backgroundImageView];
        self.qyParm_backgroundImageView = qyParm_backgroundImageView;
        
        
        
        
        QYCLA_BUserImageView *qyParm_firstAvatar = [[QYCLA_BUserImageView alloc] init];
        qyParm_firstAvatar.contentMode = UIViewContentModeScaleAspectFill;
        [qyParm_backgroundImageView addSubview:qyParm_firstAvatar];
        self.qyParm_firstAvatar = qyParm_firstAvatar;
        
        UILabel *qyParm_firstNickname = [[UILabel alloc] init];
        qyParm_firstNickname.textColor = kColor(0xffffff);
        qyParm_firstNickname.font = kGlobelMediumFont(11);
        qyParm_firstNickname.textAlignment = NSTextAlignmentCenter;
        [qyParm_backgroundImageView addSubview:qyParm_firstNickname];
        self.qyParm_firstNickname = qyParm_firstNickname;
        
        QYCLA_BUserImageView *qyParm_secondAvatar = [[QYCLA_BUserImageView alloc] init];
        qyParm_secondAvatar.contentMode = UIViewContentModeScaleAspectFill;
        [qyParm_backgroundImageView addSubview:qyParm_secondAvatar];
        self.qyParm_secondAvatar = qyParm_secondAvatar;
        
        UILabel *qyParm_secondNickname = [[UILabel alloc] init];
        qyParm_secondNickname.textColor = kColor(0xffffff);
        qyParm_secondNickname.font = kGlobelMediumFont(11);
        qyParm_secondNickname.textAlignment = NSTextAlignmentCenter;
        [qyParm_backgroundImageView addSubview:qyParm_secondNickname];
        self.qyParm_secondNickname = qyParm_secondNickname;
        
        
        [self setFrame];
        
        [self qyFunc_showView];
        
        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(qyParm_COUPLE_SUCCESS_DURATION * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [self qyFunc_hideview];
        });
        
    }
    
    return self;
}

- (void)qyFunc_showView {
    self.qyParm_backgroundImageView.alpha = 0;
    self.qyParm_backgroundImageView.transform = CGAffineTransformMakeScale(0.01, 0.01);
    [UIView animateWithDuration:0.5 animations:^{
        self.qyParm_backgroundImageView.alpha = 1.0;
        self.qyParm_backgroundImageView.transform = CGAffineTransformMakeScale(1.0, 1.0);
    }];
}

- (void)qyFunc_hideview {
    
    
    [UIView animateWithDuration:0.5 animations:^{
        
        self.qyParm_backgroundImageView.alpha = 0;
            self.qyParm_backgroundImageView.transform = CGAffineTransformMakeScale(0.01, 0.01);
    
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
}


- (void)qyFunc_setViewDataWithModel:(YZEDatingResultListModel *)model {
    
    [self.qyParm_firstAvatar qyFunc_setImageWithUrl:model.first_user_avatar];
    self.qyParm_firstNickname.text = model.first_user_nickname;
    
    [self.qyParm_secondAvatar qyFunc_setImageWithUrl:model.second_user_avatar];
    self.qyParm_secondNickname.text = model.second_user_nickname;
}

- (void)setFrame {

    CGFloat backgroundImageViewW = kScaleWidth(375);
    CGFloat backgroundImageViewH = kScaleWidth(295);
    CGFloat backgroundImageViewX = (self.width - backgroundImageViewW) * 0.5;
    CGFloat backgroundImageViewY = (self.height - backgroundImageViewH - 64) * 0.5;
    self.qyParm_backgroundImageView.frame = CGRectMake(backgroundImageViewX, backgroundImageViewY, backgroundImageViewW, backgroundImageViewH);
    
    CGFloat firstAvatarW = kScaleWidth(75);
    CGFloat firstAvatarH = kScaleWidth(75);
    CGFloat firstAvatarX = self.qyParm_backgroundImageView.width * 0.5 - firstAvatarW - kScaleWidth(27);
    CGFloat firstAvatarY = (self.qyParm_backgroundImageView.height - firstAvatarH) * 0.5;
    self.qyParm_firstAvatar.frame = CGRectMake(firstAvatarX, firstAvatarY, firstAvatarW, firstAvatarH);
    [self.qyParm_firstAvatar qyFunc_cornerAllCornersWithCornerRadius:firstAvatarH * 0.5];
    
    CGFloat firstNicknameW = kScaleWidth(129);
    CGFloat firstNicknameX = self.qyParm_backgroundImageView.width * 0.5 - firstNicknameW;
    CGFloat firstNicknameY = self.qyParm_firstAvatar.bottom + kScaleWidth(6);
    CGFloat firstNicknameH = kScaleWidth(13);
    self.qyParm_firstNickname.frame = CGRectMake(firstNicknameX, firstNicknameY, firstNicknameW, firstNicknameH);
    
    
    CGFloat secondAvatarW = kScaleWidth(75);
    CGFloat secondAvatarH = kScaleWidth(75);
    CGFloat secondAvatarX = self.qyParm_backgroundImageView.width * 0.5 + kScaleWidth(27);
    CGFloat secondAvatarY = (self.qyParm_backgroundImageView.height - firstAvatarH) * 0.5;
    self.qyParm_secondAvatar.frame = CGRectMake(secondAvatarX, secondAvatarY, secondAvatarW, secondAvatarH);
    [self.qyParm_secondAvatar qyFunc_cornerAllCornersWithCornerRadius:firstAvatarH * 0.5];
    
    CGFloat secondNicknameW = kScaleWidth(129);
    CGFloat secondNicknameX = self.qyParm_backgroundImageView.width * 0.5;
    CGFloat secondNicknameY = self.qyParm_secondAvatar.bottom + kScaleWidth(6);
    CGFloat secondNicknameH = kScaleWidth(13);
    self.qyParm_secondNickname.frame = CGRectMake(secondNicknameX, secondNicknameY, secondNicknameW, secondNicknameH);
    
}

@end

@interface QYCLA_DatingResultView ()<SVGAPlayerDelegate>

@property (nonatomic, strong) NSMutableArray *qyParm_resultArray;
@property (nonatomic, strong) NSMutableArray *qyParm_animationArray;
@property (nonatomic, assign) BOOL qyParm_isAnimation;
@property (nonatomic, strong) SVGAParser *qyParm_parser;
@property (nonatomic, strong) SVGAPlayer *player;

@property (nonatomic, strong) SVGAParser *qyParm_successParser;
@property (nonatomic, strong) SVGAPlayer *qyParm_successPlayer;

@end

@implementation QYCLA_DatingResultView

- (instancetype)init {
    
    if (self = [super init]) {
        
        [self qyFunc_setUpView];
        
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    
    
}



- (void)qyFunc_setViewDataWithDic:(NSDictionary *)dic {
    
    NSArray *success_list = [dic valueForKey:kHMD("success_list")];

    
    if (success_list.count <= 0) {
        return;
    }
    
    YZEDatingResultModel *model = [YZEDatingResultModel qyFunc_modelWithJson:dic];
    
    [self.qyParm_resultArray addObject:model];
    
    [self qyFunc_startShowResult];
    
}

- (void)qyFunc_startShowResult {
    
    if (self.qyParm_isAnimation == YES) {
        return;
    }
    
    if (self.qyParm_resultArray.count <= 0) {
        return;
    }
    self.qyParm_isAnimation = YES;
    
    YZEDatingResultModel *model = [self.qyParm_resultArray firstObject];
    
    [self.qyParm_animationArray addObjectsFromArray:model.success_list];
    
    [self.qyParm_resultArray removeObject:model];
    
    [self qyFunc_startAnmation];
}


- (void)qyFunc_startAnmation {
    self.player.hidden = YES;
    if (self.qyParm_animationArray.count <= 0) {
        self.qyParm_isAnimation = NO;
        [self qyFunc_startShowResult];
        return;
    }
    
    
    YZEDatingResultListModel *qyParm_listModel = self.qyParm_animationArray.firstObject;
    
    [self.qyParm_animationArray removeObject:qyParm_listModel];
    
    CGRect firstF = [self.qyParm_seatView qyFunc_getSeatFrameWithSeatNumber:qyParm_listModel.first_room_seat_number];
    CGRect secondF = [self.qyParm_seatView qyFunc_getSeatFrameWithSeatNumber:qyParm_listModel.second_room_seat_number];
    

    UIImageView *firstHeart = [self qyFunc_getHeartImageViewWithFrame:firstF];
    
    UIImageView *secondHeart = [self qyFunc_getHeartImageViewWithFrame:secondF];
    
    
    [UIView animateWithDuration:qyParm_HEART_SHOW_DURATION animations:^{
        
        firstHeart.transform = CGAffineTransformMakeScale(1.0, 1.0);
        firstHeart.alpha = 1;
        
        secondHeart.transform = CGAffineTransformMakeScale(1.0, 1.0);
        secondHeart.alpha = 1;
        
    } completion:^(BOOL finished) {
        
        
        [self qyFunc_moveToCenterWithFirstHeart:firstHeart];
        [self qyFunc_moveToCenterWithSecondHeart:secondHeart];
        
    }];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)((qyParm_HEART_SHOW_DURATION + qyParm_HEART_MOVE_CENTER_DURATION + qyParm_HEART_CRASH_DURATION) * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
      
        
        kWeakObj(self);
        [self.qyParm_successParser parseWithURL:[NSURL URLWithString:qyParm_MCOSVGA11] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
                kStrongObj(self);
                if (videoItem != nil) {
                    self.qyParm_successPlayer.hidden = NO;
                    self.qyParm_successPlayer.videoItem = videoItem;
                    [self.qyParm_successPlayer startAnimation];
                }
        } failureBlock:^(NSError * _Nonnull error) {
            kLog(@"--%@", error);
           
        }];
        [self.qyParm_successPlayer setImageWithURL:[NSURL URLWithString:qyParm_listModel.first_user_avatar] forKey:kHMD("hong-tou-xiang")];


        [self.qyParm_successPlayer setImageWithURL:[NSURL URLWithString:qyParm_listModel.second_user_avatar] forKey:kHMD("lan-tou-xiang")];


        [self.qyParm_successPlayer setImage:kIMAGEMake(kHMD("dating_success_5423")) forKey:kHMD("img_5423")];



        NSShadow *shadow = [ NSShadow  new ];
        shadow.shadowColor = kRGBColor(0x0000000, 0.6);
        shadow.shadowOffset = CGSizeMake(0, 3);

        if (qyParm_listModel.first_user_nickname.isNotBlank) {
            NSAttributedString *text = [[NSAttributedString alloc]initWithString:qyParm_listModel.first_user_nickname attributes:@{NSForegroundColorAttributeName :kColor(0xffffff),NSFontAttributeName:kGlobelMediumFont(28) ,NSShadowAttributeName:shadow} ];
            [self.qyParm_successPlayer setAttributedText:text forKey:kHMD("xiao-wen-zi")];

        }

        if (qyParm_listModel.second_user_nickname.isNotBlank) {
            NSAttributedString *text = [[NSAttributedString alloc]initWithString:qyParm_listModel.second_user_nickname attributes:@{NSForegroundColorAttributeName :kColor(0xffffff),NSFontAttributeName:kGlobelMediumFont(28) ,NSShadowAttributeName:shadow}];
            [self.qyParm_successPlayer setAttributedText:text forKey:kHMD("xiao-li-zi")];

        }
        
    });
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)((qyParm_HEART_SHOW_DURATION + qyParm_HEART_MOVE_CENTER_DURATION + qyParm_HEART_CRASH_DURATION + qyParm_COUPLE_SUCCESS_DURATION) * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{

        NSString *svga = [NSString stringWithFormat:@"dating_result_anmi_%@", qyParm_listModel.animation_flg];
        
        kWeakObj(self);
        
            [self.qyParm_parser parseWithURL:[NSURL URLWithString:[NSString stringWithFormat:@"%@%@.svga",qyParm_MCOSVGABS,svga]] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
                kStrongObj(self);
                if (videoItem != nil) {
                    self.player.hidden = NO;
                    self.player.videoItem = videoItem;
                    [self.player startAnimation];
                } else {
                    [self qyFunc_startAnmation];
                }
        } failureBlock:^(NSError * _Nonnull error) {
            kLog(@"--%@", error);
            [self qyFunc_startAnmation];
        }];
    });
}




- (void)qyFunc_moveToCenterWithFirstHeart:(UIImageView *)firstHeart {
    

    [UIView animateWithDuration:qyParm_HEART_MOVE_CENTER_DURATION animations:^{
        
        firstHeart.center = CGPointMake(self.superview.width * 0.5 - kScaleWidth(40), self.superview.height * 0.5 - 32);
        
    } completion:^(BOOL finished) {
        [UIView animateWithDuration:qyParm_HEART_CRASH_DURATION animations:^{
           firstHeart.center = CGPointMake(self.superview.width * 0.5 - kScaleWidth(5), self.superview.height * 0.5 - 32);
        } completion:^(BOOL finished) {
            
            [UIView animateWithDuration:0.3 animations:^{
                
                firstHeart.alpha = 0;
            } completion:^(BOOL finished) {
                [firstHeart removeFromSuperview];
            }];
            
        }];
    }];
    
}

- (void)qyFunc_moveToCenterWithSecondHeart:(UIImageView *)secondHeart {
    
 
    [UIView animateWithDuration:qyParm_HEART_MOVE_CENTER_DURATION animations:^{
        
        secondHeart.center = CGPointMake(self.superview.width * 0.5 + kScaleWidth(40),self.superview.height * 0.5 - 32);
        
    } completion:^(BOOL finished) {
        [UIView animateWithDuration:qyParm_HEART_CRASH_DURATION animations:^{
           secondHeart.center = CGPointMake(self.superview.width * 0.5 + kScaleWidth(5), self.superview.height * 0.5 - 32);
        } completion:^(BOOL finished) {
            [UIView animateWithDuration:0.3 animations:^{
             
                secondHeart.alpha = 0;
            } completion:^(BOOL finished) {
                [secondHeart removeFromSuperview];
            }];
        }];
    }];
    
}


- (UIImageView *)qyFunc_getHeartImageViewWithFrame:(CGRect)frame {
    
    CGFloat firstHeartW = kScaleWidth(35);
    CGFloat firstHeartH = kScaleWidth(32);
    CGFloat firstHeartX = frame.origin.x + (frame.size.width - firstHeartW) * 0.5;
    CGFloat firstHeartY = frame.origin.y + (frame.size.height - firstHeartH) * 0.5;;
    CGRect firstHeartF = CGRectMake(firstHeartX, firstHeartY, firstHeartW, firstHeartH);
    UIImageView *firstHeart = [[UIImageView alloc] init];
    firstHeart.frame = firstHeartF;
    firstHeart.image = [QYCLA_Image qyFunc_imageNamed:kHMD("room_dating_result_heart")];

    [self addSubview:firstHeart];
    
    
    firstHeart.transform = CGAffineTransformMakeScale(0.01, 0.01);
    firstHeart.alpha = 0;
    
    return firstHeart;
}

- (void)svgaPlayerDidFinishedAnimation:(SVGAPlayer *)player {
    [player stopAnimation];
    if (player == self.player) {
        [self qyFunc_startAnmation];
    }
    
}

- (SVGAParser *)qyParm_successParser {
    if (!_qyParm_successParser) {
        _qyParm_successParser = [[SVGAParser alloc] init];
    }
    return _qyParm_successParser;
}

- (SVGAPlayer *)qyParm_successPlayer {
    
    if (!_qyParm_successPlayer) {
        

        _qyParm_successPlayer = [[SVGAPlayer alloc]initWithFrame:self.superview.bounds];
        _qyParm_successPlayer.delegate = self;
        _qyParm_successPlayer.loops = 1;
        _qyParm_successPlayer.clearsAfterStop = YES;
        [self addSubview:_qyParm_successPlayer];
    }
    return _qyParm_successPlayer;
}

- (SVGAParser *)qyParm_parser {
    if (!_qyParm_parser) {
        _qyParm_parser = [[SVGAParser alloc] init];
    }
    return _qyParm_parser;
}

- (SVGAPlayer *)player {
    
    if (!_player) {
        
        _player = [[SVGAPlayer alloc]initWithFrame:CGRectMake(0,0, kWidth, kHeight)];
        _player.delegate = self;
        _player.contentMode = UIViewContentModeScaleAspectFill;
        _player.loops = 1;
        _player.clearsAfterStop = YES;
        [self addSubview:_player];
    }
    return _player;
}

- (NSMutableArray *)qyParm_resultArray {
    
    if (!_qyParm_resultArray) {
        _qyParm_resultArray = [NSMutableArray array];
    }
    return _qyParm_resultArray;
}


- (NSMutableArray *)qyParm_animationArray {
    
    if (!_qyParm_animationArray) {
        _qyParm_animationArray = [NSMutableArray array];
    }
    return _qyParm_animationArray;
    
}


- (void)dealloc {
    kLog(@"--%@销毁了", self);
}

@end
