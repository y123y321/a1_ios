
#import "NSString+XZTim.h"

@implementation NSString (XZTim)

+ (NSString *)getDescWithDic:(NSDictionary *)dic {
    
    NSString *msgType = dic[@"msgType"];



    
    NSString *qyParm_fromUser = dic[@"fromUser"][@"user_nickname"];



    if ([msgType isEqualToString:kHMD("word")]) {

        return [NSString stringWithFormat:@"%@:%@",qyParm_fromUser,dic[@"content"]];
    } else if ([msgType isEqualToString:kHMD("image")]) {

        return [NSString stringWithFormat:@"%@: 给您发送了一张图片",qyParm_fromUser];
    } else if ([msgType isEqualToString:@"video"]) {

        return [NSString stringWithFormat:@"%@: 给您发送了一段视频",qyParm_fromUser];
    } else if ([msgType isEqualToString:kHMD("voice")]) {



        return [NSString stringWithFormat:@"%@: 给您发送了一段语音",qyParm_fromUser];
    } else if ([msgType isEqualToString:kHMD("gift")]) {

        return [NSString stringWithFormat:@"%@: 给您赠送了一个礼物",qyParm_fromUser];
    } else if ([msgType isEqualToString:kHMD("say_hi")]) {

        return [NSString stringWithFormat:@"%@ 在向你打招呼~",qyParm_fromUser];
    }
    
    return @"";


}



@end
