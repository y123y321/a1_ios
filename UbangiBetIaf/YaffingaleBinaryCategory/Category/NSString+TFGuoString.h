//
//  NSString+TFGuoString.h
//  Saving
//
//  Created by Cat King之王 on 9/16/20.
//  Copyright © 2020 tudu. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSString (TFGuoString)

/// 判断是否为空字符串
+(BOOL)isBlankString:(NSString * _Nullable)aStr;
/// 返回空字符串 去掉null
+(NSString *)formatNullString:(NSString *)aStr;
/// 手机号的正则判断
+(BOOL)validatePhone:(NSString *)textString;
/// 判断邮箱格式
+(BOOL)isValidateEmail:(NSString *)email;
// 谓词匹配是否为全中文
+ (BOOL)validateAllChinese:(NSString *)content;

// 判断只有数字
/// 1. 整形判断
+(BOOL)isPureInt:(NSString *)string;
/// 2.浮点形判断：
+(BOOL)isPureFloat:(NSString *)string;

/// 取后两位并且四色五入
+(NSString *)doubleFloatWithFloat:(double)floatStr;
/// 防止精度丢失
+(NSString *)decimaNumWithFloat:(double )floatStr;

/// 去掉无效的0
+(NSString*)removeFloatAllZeroByString:(NSString *)testNumber;

//删除小数点后面多余的0
-(NSString *)removeFloatUnuseZero;

/// 特殊符号转码
+(NSString *)stringEncodeForStr:(NSString *)str;

/// 判断两个数组是否相同
+ (BOOL)array:(NSArray *)array1 isEqualTo:(NSArray *)array2;
/// 字符串转 字典
+(nullable NSDictionary *)dictionaryToString:(NSString *)dicString;
/// 字典转json字符串
+(NSString *)jsonToString:(NSDictionary *)dic;
/// 字符串转json
+(NSString *)JSONString:(NSString *)aString;
//判断是否包含中文
+(BOOL)validateContainsChinese:(NSString *)content;

/// md5 转换 32 位
+(NSString *)MD5:(NSString *)mdStr;
/// MD5加密, 16位 小写
+(NSString *)MD5ForLower16Bate:(NSString *)str;

/// 密码只包含数字和字母 8-20位
+(BOOL)judgePassWordLegal:(NSString *)pass;
///  验证密码是否包含数字
+(BOOL)judgePassWordNum:(NSString *)pass;
///  验证密码是否包含小写字母
+(BOOL)judgePassWordLow:(NSString *)pass;
///  验证密码是否包含大写字母
+(BOOL)judgePassWordUpper:(NSString *)pass;
//随机字符串
+ (NSString *)randomString:(NSInteger)num;
//sign 签名
+ (NSString *)getSignForUrlPath:(NSString *)path;

    
/// 将字符串倒序排序
/// @param originString 原始字符串
+(NSString *)reversalString:(NSString *)originString;

/// base64转字符串（解密）
+ (NSString *)textFromBase64String:(NSString *)base64;

// 传入字符串数组 返回索引字典
+(NSDictionary *)createCharacter:(NSMutableArray *)strArr;

/// 秒转 时分秒 
+ (NSString*)timeformatFromSeconds:(NSInteger)seconds;

/// 秒转 时分秒 23小时21分20秒
+ (NSString*)timeChineseformatFromSeconds:(NSInteger)seconds;

/// 计算字符串size
/// @param font 字体大小
- (CGSize)ls_sizeWithFont:(UIFont *)font;

/// 去首尾空格和回车
-(NSString *)ls_stringWhitespaceAndNewline;

/// 去前后空格
-(NSString *)ls_stringWhitespace;

/// 去除所有空格
-(NSString *)ls_noWhitespace;
///  转json 文件
+ (NSString *)charData;

+(NSString *)getFormatDate:(NSString *)dateStr;

+(NSString *)getFormatDynamicDate:(NSString *)dateStr;
//去掉html 标签
+ (NSString *)removeTheHtmlFromString:(NSString *)htmlString;


-(CGSize)getSizeOfStringWihtFont:(int)fontSize addMaxSize:(CGSize)maxSize;


@end

NS_ASSUME_NONNULL_END
