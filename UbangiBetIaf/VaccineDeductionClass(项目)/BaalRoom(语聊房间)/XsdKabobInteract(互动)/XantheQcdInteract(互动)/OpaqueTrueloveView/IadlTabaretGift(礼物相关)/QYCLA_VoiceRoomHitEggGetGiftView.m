
#import "QYCLA_VoiceRoomHitEggGetGiftView.h"
#import "QYCLA_VoiceRoomHitEggGetGiftModel.h"
#import "UIImageView+Extension.h"
#import "QYCLA_VoiceRoomSendGiftModel.h"
#import "QYCLA_VoiceRoomBaseUserModel.h"
#import "QYCLA_CZHFileTool.h"
#import "QYCLA_SVGPas.h"
#import "QYCLA_VoiceRoomMessageSpgcetravel.h"
#import "QYCLA_VoiceRoomMessageLassonCattle.h"
#import "QYCLA_VoiceRoomMessageDragon.h"

#import "QYCLA_VoiceGameInfoModel.h"

#define showGiftView_x kScaleWidth(50)
#define showGiftView_y (kScaleWidth(80) -kScaleWidth(62))*0.5



@interface QYCLA_VoiceRoomHitEggGetGiftView ()
@property (nonatomic, strong) NSMutableArray *qyParm_animationTypeArray;
@end

@implementation QYCLA_VoiceRoomHitEggGetGiftView

- (NSMutableArray *)qyParm_animationTypeArray {
    if (!_qyParm_animationTypeArray) {
        _qyParm_animationTypeArray = [NSMutableArray array];
    }
    return _qyParm_animationTypeArray;
}
//超级礼物1
- (void)qyFunc_showSuperGiftViewWithData:(NSDictionary *)data{
    if (![data objectForKey:kHMD("send_gift_text")]) {

        return;
    }
    NSArray *qyParm_user_list = [data valueForKey:@"user_list"];
    for (NSDictionary *dic in qyParm_user_list) {
        QYCLA_VoiceRoomSendGiftModel *qyParm_giftModel = [QYCLA_VoiceRoomSendGiftModel qyFunc_modelWithJson:data];
        QYCLA_VoiceRoomBaseUserModel *tuser = [QYCLA_VoiceRoomBaseUserModel qyFunc_modelWithJson:dic];
        qyParm_giftModel.tuser = tuser;
        [self.qyParm_animationArray addObject:qyParm_giftModel];
        [self.qyParm_animationTypeArray addObject:@"1"];

    }
    [self qyFunc_startAnimating];
}

- (void)qyFunc_showAnimateWithData:(NSDictionary *)data{
    
    QYCLA_VoiceGameInfoModel *model = [QYCLA_VoiceGameInfoModel qyFunc_modelWithJson:data];
    [self.qyParm_animationArray addObject:model];
    [self.qyParm_animationTypeArray addObject:@"2"];
    [self qyFunc_startAnimating];
}


- (void)qyFunc_startAnimating {
    
    BOOL qyParm_effetsStatus2 = [QYCLA_UserDefaults qyFunc_needCloseTitleEffects];

    if(qyParm_effetsStatus2){
        kLog(@"---动画禁用");
        [self.qyParm_animationTypeArray removeAllObjects];
        return;
    }
    
    if (self.qyParm_animationArray.count <= 0) {
        kLog(@"---动画完成");
        return;
    }
    
    if (self.isAnimating == YES) {
        kLog(@"---当前正在滚动");
        return;
    }
    
    self.isAnimating = YES;
    
    //超级礼物1 砸蛋2 转盘3 许愿瓶4 星空环游5 扭蛋机6 捕牛7
    NSString *obj = [self.qyParm_animationTypeArray firstObject];
    if ([obj isEqualToString:@"1"]){ //超级礼物
        QYCLA_VoiceRoomSendGiftModel *first = [self.qyParm_animationArray firstObject];
        [self.qyParm_animationArray removeObject:first];
        [self qyFunc_setDataWithModelBySuperBift:first];
        
    }else {
        QYCLA_VoiceGameInfoModel *first = [self.qyParm_animationArray firstObject];
        [self.qyParm_animationArray removeObject:first];
        [self qyFunc_setDataWithGameModel:first];
    }
    [self.qyParm_animationTypeArray removeFirstObject];
    
    self.qyParm_bgView.alpha = 1;
    CGFloat width = self.qyParm_bgView.whc_w;
    self.qyParm_bgView.whc_x = kWidth;
    
    [UIView animateWithDuration:2 animations:^{
        self.qyParm_bgView.whc_x = (kWidth- width)/2;
    } completion:^(BOOL finished) {
        [UIView animateWithDuration:1.8 delay:1 options:UIViewAnimationOptionTransitionNone animations:^{
            self.qyParm_bgView.whc_x = -width;
        } completion:^(BOOL finished) {
            self.isAnimating = NO;
            self.qyParm_bgView.whc_x = kWidth;
            self.qyParm_bgView.alpha = 0;
            [self qyFunc_startAnimating];
        }];
        
    }];
    
}
//超级礼物
- (void)qyFunc_setDataWithModelBySuperBift:(QYCLA_VoiceRoomSendGiftModel *)model {
    self.qyParm_backgroundImageView.image  = kIMAGEMake(kHMD("room_head_gift_bg"));
    self.qyParm_marqueeView.whc_y = showGiftView_y;


//      room_head_nomal_bg
//      self.qyParm_marqueeView.whc_y = showGiftView_height - kScaleWidth(3);

    UIImage *img2 ;
    if (model.treasure_number.isNotBlank) {
        img2 = [UIImage imageGetByGiftUrl:model.treasure_category qyParm_gift_name:model.treasure_name qyParm_gift_logo:model.treasure_icon];
    }else{
        img2 = [UIImage imageGetByGiftUrl:model.gift_id qyParm_gift_name:model.gift_name qyParm_gift_logo:model.gift_logo];
    }
    if (img2 == nil) {
        img2 = kUserImage;
        MJWeakSelf
        if (model.treasure_number.isNotBlank) {
            [UIImage imageGetByGiftUrl:model.treasure_category qyParm_gift_name:model.treasure_name qyParm_gift_logo:model.treasure_icon returnImgBlock:^(UIImage * _Nonnull img) {
                [weakSelf.qyParm_marqueeView secSetAttrStr:[weakSelf setContentLab:model :img]];
            }];
        }else{
            [UIImage imageGetByGiftUrl:model.gift_id qyParm_gift_name:model.gift_name qyParm_gift_logo:model.gift_logo returnImgBlock:^(UIImage * _Nonnull img) {
                [weakSelf.qyParm_marqueeView secSetAttrStr:[weakSelf setContentLab:model :img]];
            }];
        }
    }
    [self reloadMarq:[self setContentLab:model :img2]];
}


- (void)qyFunc_setDataWithGameModel:(QYCLA_VoiceGameInfoModel *)model {
    
    NSDictionary *dic = [NSString dictionaryToString:model.showParam];
    NSInteger startx = 0;
    NSInteger starty = 0;
    NSInteger width = kScaleWidth(360);
    NSInteger content_width = kScaleWidth(250);

    if (dic.count >0) {
        if (![NSString isBlankString:dic[@"startx"]]) {
            int value = [[NSString stringWithFormat:@"%@",dic[@"startx"]] intValue];
            startx = kScaleWidth(value);
        }
        if (![NSString isBlankString:dic[@"starty"]]) {
            int value = [[NSString stringWithFormat:@"%@",dic[@"starty"]] intValue];
            starty = kScaleWidth(value);
        }
        if (![NSString isBlankString:dic[@"width"]]) {
            int value = [[NSString stringWithFormat:@"%@",dic[@"width"]] intValue];
            if (value != 0) {
                width = kScaleWidth(value);
            }
        }
        if (![NSString isBlankString:dic[@"content_width"]]) {
            int value = [[NSString stringWithFormat:@"%@",dic[@"content_width"]] intValue];
            if (value != 0) {
                content_width = kScaleWidth(value);
            }
        }
    }
    
    self.qyParm_bgView.whc_w = width;
    self.qyParm_marqueeView.whc_w = content_width;
    self.qyParm_marqueeView.whc_x = (width - content_width)/2 + startx/2;
    self.qyParm_marqueeView.whc_y = showGiftView_y + starty/2;
    
    [self.qyParm_backgroundImageView qyFunc_setImageWithUrl:model.floatUrl];
    [self reloadMarq:[self setContentForString:model.floatText]];
}

#pragma mark lab 复制 颜色 字体  文字内容
-(NSAttributedString *)setContentForString:(NSString *)htmlString{
    NSAttributedString *attrStr = [[NSAttributedString alloc] initWithData:[htmlString dataUsingEncoding:NSUnicodeStringEncoding] options:@{NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType} documentAttributes:nil error:nil];
    return attrStr;
}



- (void)reloadMarq:(NSAttributedString *)attr1 {
    [self setNeedsLayout];
    [self layoutIfNeeded];
    [self.qyParm_marqueeView setAttrStr:attr1];
}

- (NSAttributedString *)setContentLab:(QYCLA_VoiceRoomSendGiftModel *)model :(UIImage *)img {
    NSMutableAttributedString *content_titleString = [[NSMutableAttributedString alloc]initWithString:@"  "];

    content_titleString.yy_font = kGlobelMediumFont(12);
    content_titleString.yy_color = [UIColor whiteColor];

    if (model.fuser.user_nickname.isNotBlank) {
        [content_titleString yy_appendString:model.fuser.user_nickname];
    }

    UIFont *font = kGlobelRegularFont(12);
    if (model.treasure_number.isNotBlank) {
        [content_titleString appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:@"送给 " color:kColor(0xFFFF00) font:font]];

        [content_titleString appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:kstrForMat([model.tuser.user_nickname qyFunc_returnMaxLengthStr:5], @" ") color:[UIColor whiteColor] font:font]];

        if (model.treasure_name.isNotBlank) {
            NSTextAttachment *attchment = [[NSTextAttachment alloc]init];
            CGFloat mid = font.descender + font.capHeight;
            attchment.bounds = CGRectIntegral(CGRectMake(0, font.descender - 14 / 2 + mid + 2, 19, 14));
            attchment.image = img;
            NSAttributedString *attachText = [NSAttributedString attributedStringWithAttachment:attchment];
            [content_titleString appendAttributedString:attachText];
            [content_titleString yy_appendString:[NSString stringWithFormat:@"获得 %@x%@   ",model.gift_name,model.gift_number]];
        }
    }else{
        if (model.send_gift_text.isNotBlank) {
            [content_titleString yy_appendString:[NSString stringWithFormat:@"对%@%@，壕刷%@ ", model.tuser.user_nickname, model.send_gift_text,model.gift_name]];
        }else{
            [content_titleString yy_appendString:[NSString stringWithFormat:@"对%@，壕刷%@ ", model.tuser.user_nickname,model.gift_name]];
        }
        NSTextAttachment *attchment = [[NSTextAttachment alloc]init];
        CGFloat mid = font.descender + font.capHeight;
        
        attchment.bounds = CGRectIntegral(CGRectMake(0, font.descender - 25 / 2 + mid + 2, 25, 25));
        attchment.image = img;
        NSAttributedString *attachText = [NSAttributedString attributedStringWithAttachment:attchment];
        [content_titleString appendAttributedString:attachText];
        [content_titleString appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat:@" x%@      ",model.gift_number] color:kColor(0xFFFFff) font:kGlobelDINABoldFont(16)]];

    }
    return content_titleString;
}







@end


