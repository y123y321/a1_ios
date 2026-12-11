//
//  NSString+TFGuoString.m
//  Saving
//
//  Created by Cat King之王 on 9/16/20.
//  Copyright © 2020 tudu. All rights reserved.
//

#import "NSString+TFGuoString.h"
#import <CommonCrypto/CommonDigest.h>
#import <YYText.h>
#define     LocalStr_None           @""
static const char encodingTable[] = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";


@implementation NSString (TFGuoString)

//判断是否为空字符串
+(BOOL)isBlankString:(NSString *)aStr {
    if (!aStr) {
        return YES;
    }
    if ([aStr isKindOfClass:[NSNull class]]) {
        return YES;
    }
    NSString* str = aStr;
    if (![str isKindOfClass:[NSString class]]) {
        //做一次数据类型转换，避免传入类型不为NSString时出现崩溃的现象
        str = [NSString stringWithFormat:@"%@",aStr];
    }
    if ([str isEqualToString:@"(null)"]) {
        return YES;
    }
    if (!str.length) {
           return YES;
       }
//    NSCharacterSet *set = [NSCharacterSet whitespaceAndNewlineCharacterSet];
//    NSString *trimmedStr = [str stringByTrimmingCharactersInSet:set];
//    if (!trimmedStr.length) {
//        return YES;
//    }
    return NO;
}


+(NSString *)formatNullString:(NSString *)aStr{

       if (!aStr) {
           return @"";
       }
       if ([aStr isKindOfClass:[NSNull class]]) {
           return @"";
       }
       if (!aStr.length) {
           return @"";
       }

       if ([aStr isEqualToString:@"(null)"]) {
           return @"";
       }
       NSCharacterSet *set = [NSCharacterSet whitespaceAndNewlineCharacterSet];
       NSString *trimmedStr = [aStr stringByTrimmingCharactersInSet:set];
       if (!trimmedStr.length) {
           return @"";
       }
       return aStr;

}

//手机号的正则判断
+(BOOL)validatePhone:(NSString *)textString
{
    NSString *number = @"^1[0|1|2|3|4|5|6|7|8|9][0-9]\\d{8}$";
    NSPredicate *numberPre = [NSPredicate predicateWithFormat:@"SELF MATCHES %@",number];
    return [numberPre evaluateWithObject:textString];
}

// 正则匹配是否包含中文
+(BOOL)validateContainsChinese:(NSString *)content{
    // ^[\u4e00-\u9fa5] 以中文开头 的字符串

    // [\u4e00-\u9fa5] 包含中文

    NSRegularExpression *regularexpression = [[NSRegularExpression alloc]

    initWithPattern:@"^[\u4e00-\u9fa5]"

    options:NSRegularExpressionCaseInsensitive

    error:nil];

    return ([regularexpression numberOfMatchesInString:content

    options:NSMatchingReportProgress

    range:NSMakeRange(0, content.length)] > 0);

}

//判断邮箱格式
+(BOOL)isValidateEmail:(NSString *)email
{
    NSString *emailRegex = @"[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,4}";
    NSPredicate *emailTest = [NSPredicate predicateWithFormat:@"SELF MATCHES%@",emailRegex];
    return [emailTest evaluateWithObject:email];
}

// 谓词匹配是否为全中文
+ (BOOL)validateAllChinese:(NSString *)content{

    NSString *regEx = @"^[\u4e00-\u9fa5]+$";
    NSPredicate *predicate = [NSPredicate predicateWithFormat:@"SELF MATCHES %@", regEx];
return [predicate evaluateWithObject:content];

}



//判断只有数字
//1. 整形判断
+(BOOL)isPureInt:(NSString *)string{
    NSScanner* scan = [NSScanner scannerWithString:string];
    int val;
    return [scan scanInt:&val] && [scan isAtEnd];
}

//2.浮点形判断：
+(BOOL)isPureFloat:(NSString *)string{
    NSScanner* scan = [NSScanner scannerWithString:string];
    float val;
    return [scan scanFloat:&val] && [scan isAtEnd];
}

//取后两位并且四色五入
+(NSString *)doubleFloatWithFloat:(double)floatStr{
    
    if (floatStr == 0) {
        return @"0.00";
    }
    
    NSNumber *priceNum = [NSNumber numberWithDouble:floatStr];
    return [NSString stringWithFormat:@"%.2f",round([priceNum doubleValue]*100)/100];
}


//防止精度丢失
+(NSString *)decimaNumWithFloat:(double )floatStr{
   
    if (floatStr == 0.0) {
        return @"0.00";
    }
    NSDecimalNumber * num = [NSDecimalNumber decimalNumberWithString:[NSString stringWithFormat:@"%lf",floatStr]];
    return num.stringValue;
}

//去掉无效的0
+(NSString*)removeFloatAllZeroByString:(NSString *)testNumber{
    if ([NSString isBlankString:testNumber]) {
       return @"0";
    }
    CGFloat text = testNumber.floatValue;
    testNumber = [NSString stringWithFormat:@"%.1f",text];
    NSString * outNumber = [NSString stringWithFormat:@"%@",@(testNumber.floatValue)];
    return outNumber;
}


//特殊符号转码
+(NSString *)stringEncodeForStr:(NSString *)str{

    NSString *encodedString = (NSString *)CFBridgingRelease(CFURLCreateStringByAddingPercentEscapes(NULL, (CFStringRef)str, NULL, (CFStringRef)@":/?#[]@!$ &'()*+,._-;=\"<>%{}|\\^~`·丶", kCFStringEncodingUTF8));
    return encodedString;
}

//删除小数点后面多余的0
-(NSString *)removeFloatUnuseZero {
    NSString *stringFloat = self;
    NSInteger length = [stringFloat length];
    if ([stringFloat containsString:@"."]) {
        
        for(NSInteger i = length - 1; i >= 0; i--) {
            NSString *subString = [stringFloat substringFromIndex:i];
            if(![subString isEqualToString:@"0"]) {
                if ([subString isEqualToString:@"."]) {
                    return [stringFloat substringToIndex:[stringFloat length] - 1];
                }else{
                    return stringFloat;
                }
            } else {
                stringFloat = [stringFloat substringToIndex:i];
            }
        }
    }
    return stringFloat;
}


//字符串转 字典
+(NSDictionary *)dictionaryToString:(NSString *)dicString{
    
    if ([dicString isKindOfClass:[NSDictionary class]]) {
        NSDictionary *dic = [dicString yy_modelToJSONObject];
        return dic;
    }
    if ([NSString isBlankString:dicString]) {
        return @{};
    }
    NSData *jsonData = [dicString dataUsingEncoding:NSUTF8StringEncoding];
    id responseJSON = [NSJSONSerialization JSONObjectWithData:jsonData options:NSJSONReadingMutableContainers  error:nil];
    return responseJSON;
}
//字典转json字符串
+(NSString *)jsonToString:(NSDictionary *)dic

{
    
    NSError *error;
    NSData *jsonData = [NSJSONSerialization dataWithJSONObject:dic options:NSJSONWritingPrettyPrinted error:&error];
    
    NSString *jsonString;
    
    if (!jsonData) {
        
        kLog(@"%@",error);
        
    }else{
        
        jsonString = [[NSString alloc]initWithData:jsonData encoding:NSUTF8StringEncoding];
        
    }
    
    NSMutableString *mutStr = [NSMutableString stringWithString:jsonString];
    
//    NSRange range = {0,jsonString.length};
//
//    //去掉字符串中的空格
//
//    [mutStr replaceOccurrencesOfString:@" " withString:@"" options:NSLiteralSearch range:range];
//
    NSRange range2 = {0,mutStr.length};
    
    //去掉字符串中的换行符
    
    [mutStr replaceOccurrencesOfString:@"\n" withString:@"" options:NSLiteralSearch range:range2];
    
    return mutStr;
    
}

// 字符串转json 字符串
+(NSString *)JSONString:(NSString *)aString {
    
    NSMutableString *s = [NSMutableString stringWithString:aString];
    [s replaceOccurrencesOfString:@"\"" withString:@"\\\"" options:NSCaseInsensitiveSearch range:NSMakeRange(0, [s length])];
    [s replaceOccurrencesOfString:@"/" withString:@"\\/" options:NSCaseInsensitiveSearch range:NSMakeRange(0, [s length])];
    [s replaceOccurrencesOfString:@"\n" withString:@"\\n" options:NSCaseInsensitiveSearch range:NSMakeRange(0, [s length])];
    [s replaceOccurrencesOfString:@"\b" withString:@"\\b" options:NSCaseInsensitiveSearch range:NSMakeRange(0, [s length])];
    [s replaceOccurrencesOfString:@"\f" withString:@"\\f" options:NSCaseInsensitiveSearch range:NSMakeRange(0, [s length])];
    [s replaceOccurrencesOfString:@"\r" withString:@"\\r" options:NSCaseInsensitiveSearch range:NSMakeRange(0, [s length])];
    [s replaceOccurrencesOfString:@"\t" withString:@"\\t" options:NSCaseInsensitiveSearch range:NSMakeRange(0, [s length])];
    
    return [NSString stringWithString:s];
}



+ (BOOL)array:(NSArray *)array1 isEqualTo:(NSArray *)array2 {
    if (array1.count != array2.count) {
        return NO;
    }
    for (NSString *str in array1) {
        if (![array2 containsObject:str]) {
            return NO;
        }
    }
    for (NSString *str in array2) {
        if (![array1 containsObject:str]) {
            return NO;
        }
    }
    return YES;

}

//md5 转换 32 位
+(NSString *)MD5:(NSString *)mdStr
{
    const char *original_str = [mdStr UTF8String];
    unsigned char result[CC_MD5_DIGEST_LENGTH];
    CC_MD5(original_str, strlen(original_str), result);
    NSMutableString *hash = [NSMutableString string];
    for (int i = 0; i < CC_MD5_DIGEST_LENGTH; i++)
        [hash appendFormat:@"%02X", result[i]];
    return [hash lowercaseString];
}
/**
 *  MD5加密, 16位 小写
 *
 *  @param str 传入要加密的字符串
 *
 *  @return 返回加密后的字符串
 */
#pragma mark - 16位 小写
+(NSString *)MD5ForLower16Bate:(NSString *)str
{
    
    NSString *md5Str = [self MD5:str];
    
    NSString  *string;
    for (int i=0; i<24; i++) {
        string=[md5Str substringWithRange:NSMakeRange(8, 16)];
    }
    return string;
}

+ (NSString *)randomString:(NSInteger)num {
    
    NSString *string = [[NSString alloc]init];
     for (int i = 0; i < num; i++) {
         int number = arc4random() % 36;
         if (number < 10) {
             int figure = arc4random() % 10;
             NSString *tempString = [NSString stringWithFormat:@"%d", figure];
             string = [string stringByAppendingString:tempString];
         }else {
             int figure = (arc4random() % 26) + 97;
             char character = figure;
             NSString *tempString = [NSString stringWithFormat:@"%c", character];
             string = [string stringByAppendingString:tempString];
         }
     }
     return string;
    
}

+ (NSString *)getSignForUrlPath:(NSString *)path {
    
    NSString *timeStamp = [NSString qyFunc_getCurrentTimeStamp];
    NSNumber *signTime = [[NSUserDefaults standardUserDefaults] objectForKey:@"YZSignTimeSpace"];
//    kLog(@"NSNumber= %d",signTime.intValue);
    int currentTimeInt = timeStamp.intValue + signTime.intValue;
//    kLog(@"timeStamp= %@",timeStamp);
//    kLog(@"currentTimeInt= %d",currentTimeInt);
    NSString *currentTime = @(currentTimeInt).stringValue;
    
    NSString *mdtString = [NSString randomString:16];
    NSString *signString =  [[NSUserDefaults standardUserDefaults] objectForKey:@"YZImageSign"];
    NSString *hashString = [NSString stringWithFormat:@"/v2/%@@%@@%@@%@",path,currentTime,mdtString,signString];
    NSString *defenseSign = [NSString stringWithFormat:@"%@-%@-%@" ,currentTime ,mdtString,hashString.md5String];
    return defenseSign;
}

//密码只包含数字和大小字母 8-64位
+(BOOL)judgePassWordLegal:(NSString *)pass{
    // 验证密码长度
        if(pass.length < 8 || pass.length > 64) {
            kLog(@"请输入8-64的密码");
            return NO;
        }
       
        // 验证密码是否包含数字
        NSString *numPattern = @".*\\d+.*";
        NSPredicate *numPred = [NSPredicate predicateWithFormat:@"SELF MATCHES %@", numPattern];
        if (![numPred evaluateWithObject:pass]) {
            kLog(@"密码必须包含数字");
            return NO;
        }

        // 验证密码是否包含小写字母
        NSString *lowerPattern = @".*[a-z]+.*";
        NSPredicate *lowerPred = [NSPredicate predicateWithFormat:@"SELF MATCHES %@", lowerPattern];
        if (![lowerPred evaluateWithObject:pass]) {
            NSLog(@"密码必须包含小写字母");
            return NO;
        }
       
        // 验证密码是否包含大写字母
        NSString *upperPattern = @".*[A-Z]+.*";
        NSPredicate *upperPred = [NSPredicate predicateWithFormat:@"SELF MATCHES %@", upperPattern];
        if (![upperPred evaluateWithObject:pass]) {
            NSLog(@"密码必须包含大写字母");
            return NO;
        }
        return YES;
    
}



// 验证密码是否包含数字
+(BOOL)judgePassWordNum:(NSString *)pass{
    // 验证密码是否包含数字
    NSString *numPattern = @".*\\d+.*";
    NSPredicate *numPred = [NSPredicate predicateWithFormat:@"SELF MATCHES %@", numPattern];
    if (![numPred evaluateWithObject:pass]) {
        NSLog(@"密码必须包含数字");
        return NO;
    }
    return YES;
}
// 验证密码是否包含小写字母
+(BOOL)judgePassWordLow:(NSString *)pass{
    NSString *lowerPattern = @".*[a-z]+.*";
    NSPredicate *lowerPred = [NSPredicate predicateWithFormat:@"SELF MATCHES %@", lowerPattern];
    if (![lowerPred evaluateWithObject:pass]) {
        NSLog(@"密码必须包含小写字母");
        return NO;
    }
    return YES;
}
// 验证密码是否包含大写字母
+(BOOL)judgePassWordUpper:(NSString *)pass{
 
    NSString *upperPattern = @".*[A-Z]+.*";
    NSPredicate *upperPred = [NSPredicate predicateWithFormat:@"SELF MATCHES %@", upperPattern];
    if (![upperPred evaluateWithObject:pass]) {
        NSLog(@"密码必须包含大写字母");
        return NO;
    }
    return YES;
}

+(NSString *)reversalString:(NSString *)originString{
    NSString *resultStr = @"";
    for (NSInteger i = originString.length -1; i >= 0; i--) {
      NSString *indexStr = [originString substringWithRange:NSMakeRange(i, 1)];
      resultStr = [resultStr stringByAppendingString:indexStr];
    }
  return resultStr;
}

// base64转字符串（解密）
+ (NSString *)textFromBase64String:(NSString *)base64
{
    if (base64 && ![base64 isEqualToString:LocalStr_None]) {
        //取项目的bundleIdentifier作为KEY   改动了此处
        //NSString *key = [[NSBundle mainBundle] bundleIdentifier];
        NSData *data = [self dataWithBase64EncodedString:base64];
        //IOS 自带DES解密 Begin    改动了此处
        //data = [self DESDecrypt:data WithKey:key];
        //IOS 自带DES加密 End
        return [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
    }
    else {
        return LocalStr_None;
    }
}

// 传入字符串数组 返回索引字典
+ (NSDictionary *)createCharacter:(NSMutableArray *)strArr
{
    NSMutableDictionary *dict = [NSMutableDictionary dictionary];
    for (NSString *stringdict in strArr) {
        NSString *string = stringdict;
        if ([string length]) {
            NSMutableString *mutableStr = [[NSMutableString alloc] initWithString:string];
        
            if (CFStringTransform((__bridge CFMutableStringRef)mutableStr, 0, kCFStringTransformMandarinLatin, NO)) {
            }
            if (CFStringTransform((__bridge CFMutableStringRef)mutableStr, 0, kCFStringTransformStripDiacritics, NO)) {
                NSString *str = [NSString stringWithString:mutableStr];
                str = [str uppercaseString];
                NSMutableArray *subArray = [dict objectForKey:[str substringToIndex:1]];
                if (!subArray) {
                    subArray = [NSMutableArray array];
                    [dict setObject:subArray forKey:[str substringToIndex:1]];
                }
                [subArray addObject:string];
            }
        }
    }
    return dict;
}


/******************************************************************************
 函数名称 : + (NSData *)dataWithBase64EncodedString:(NSString *)string
 函数描述 : base64格式字符串转换为文本数据
 输入参数 : (NSString *)string
 输出参数 : N/A
 返回参数 : (NSData *)
 备注信息 :
 ******************************************************************************/
+ (NSData *)dataWithBase64EncodedString:(NSString *)string
{
    if (string == nil)
        [NSException raise:NSInvalidArgumentException format:nil];
    if ([string length] == 0)
        return [NSData data];
    
    static char *decodingTable = NULL;
    if (decodingTable == NULL)
    {
        decodingTable = malloc(256);
        if (decodingTable == NULL)
            return nil;
        memset(decodingTable, CHAR_MAX, 256);
        NSUInteger i;
        for (i = 0; i < 64; i++)
            decodingTable[(short)encodingTable[i]] = i;
    }
    const char *characters = [string cStringUsingEncoding:NSASCIIStringEncoding];
       if (characters == NULL)     //  Not an ASCII string!
           return nil;
       char *bytes = malloc((([string length] + 3) / 4) * 3);
       if (bytes == NULL)
           return nil;
       NSUInteger length = 0;
       
       NSUInteger i = 0;
       while (YES)
       {
           char buffer[4];
           short bufferLength;
           for (bufferLength = 0; bufferLength < 4; i++)
           {
               if (characters[i] == '\0')
                   break;
               if (isspace(characters[i]) || characters[i] == '=')
                   continue;
               buffer[bufferLength] = decodingTable[(short)characters[i]];
               if (buffer[bufferLength++] == CHAR_MAX)      //  Illegal character!
               {
                   free(bytes);
                   return nil;
               }
           }
           if (bufferLength == 0)
               break;
           if (bufferLength == 1)      //  At least two characters are needed to produce one byte!
           {
               free(bytes);
               return nil;
           }
           
           //  Decode the characters in the buffer to bytes.
           bytes[length++] = (buffer[0] << 2) | (buffer[1] >> 4);
           if (bufferLength > 2)
               bytes[length++] = (buffer[1] << 4) | (buffer[2] >> 2);
           if (bufferLength > 3)
               bytes[length++] = (buffer[2] << 6) | buffer[3];
       }
       
       bytes = realloc(bytes, length);
       return [NSData dataWithBytesNoCopy:bytes length:length];
   }


+ (NSString*)timeformatFromSeconds:(NSInteger)seconds
{
    
    
    //format of hour
    NSString *str_hour = [NSString stringWithFormat:@"%02ld",seconds/3600];
    
    //format of minute
    NSString *str_minute = [NSString stringWithFormat:@"%02ld",(seconds%3600)/60];
    //format of second
    NSString *str_second = [NSString stringWithFormat:@"%02ld",seconds%60];
    //format of time
    NSString *format_time = nil;
   
    format_time = [NSString stringWithFormat:@"%@:%@:%@",str_hour,str_minute,str_second];
    
    
    return format_time;
}

+ (NSString*)timeChineseformatFromSeconds:(NSInteger)seconds
{
    //format of time
    NSString *format_time = nil;
    if (seconds >= 3600 *24 ) {
        NSInteger day = seconds/60/60/24;
        NSInteger hour = seconds / 3600 - (day *24);
        NSInteger min = (seconds % 3600) / 60;
        format_time = [NSString stringWithFormat:@"%ld天%02ld时%02ld分",day,hour,min];
        
    }else if (seconds < 3600 *24 && seconds >= 3600){
        NSInteger hour = seconds / 3600, min = (seconds % 3600) / 60, sec = seconds % 60;
        format_time = [NSString stringWithFormat:@"%02ld时%02ld分%02ld秒",hour,min,sec];
        
    }else if (seconds < 3600 && seconds >=60){
        NSInteger min = (seconds % 3600) / 60, sec = seconds % 60;
        format_time = [NSString stringWithFormat:@"%02ld分%02ld秒",min,sec];
    }else if (seconds < 60 && seconds >=0){
        NSInteger sec = seconds % 60;
        format_time = [NSString stringWithFormat:@"%02ld秒",sec];
    }else{
        format_time = @"";
    }
    return format_time;
}


- (CGSize)ls_sizeWithFont:(UIFont *)font{
    CGSize size = [self sizeWithAttributes:@{NSFontAttributeName: font}];
    return size;
}

-(NSString *)ls_stringWhitespaceAndNewline{
    return [self stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
}

-(NSString *)ls_stringWhitespace{
    return [self stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceCharacterSet]];
}

- (NSString *)ls_noWhitespace{
    return [self stringByReplacingOccurrencesOfString:@" " withString:@""];
}

+ (NSString *)charData{
    NSString *mainBundleDirectory=[[NSBundle mainBundle] bundlePath];
        NSString *path=[mainBundleDirectory stringByAppendingPathComponent:@"char.json"];
        NSURL *url=[NSURL fileURLWithPath:path];
        NSData *data = [[NSData alloc] initWithContentsOfURL:url];
        NSArray *array = [NSJSONSerialization JSONObjectWithData:data options:NSJSONReadingAllowFragments error:nil];
    return array.yy_modelToJSONString;
}


// 当天： 今日 HH:mm
// 昨天： 昨日 HH:mm
// 今年： MM-dd HH:mm
// 以前：yyyy-MM-dd HH:mm
/// 此刻的时间格式
+(NSString *)getFormatDate:(NSString *)dateStr{
    
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
    [dateFormatter setTimeZone:[NSTimeZone systemTimeZone]];
    
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init] ;
    [formatter setTimeZone:[NSTimeZone systemTimeZone]];
    [formatter setDateFormat:@"yyyy-MM-dd HH:mm:ss"];
    NSDate *date = [formatter dateFromString:dateStr];
    
     if ([date isToday]) {//今天
        [dateFormatter setDateFormat:@"HH:mm"];
        return [NSString stringWithFormat:@"%@ %@",@"今天" ,[dateFormatter stringFromDate:date]];
    } else if ([date isYesterday]) {//昨天
        [dateFormatter setDateFormat:@"HH:mm"];
        return [NSString stringWithFormat:@"%@ %@",@"昨天" ,[dateFormatter stringFromDate:date]];
    } else if ([date isThisYear]){
        [dateFormatter setDateFormat:@"MM-dd HH:mm"];
        return [NSString stringWithFormat:@"%@",[dateFormatter stringFromDate:date]];
    } else {//
        [dateFormatter setDateFormat:@"yyyy-MM-dd HH:mm"];
        return [NSString stringWithFormat:@"%@",[dateFormatter stringFromDate:date]];
    }
}

// 当天： 几分钟前 HH:mm
// 当天： 一小时前 HH:mm
// 当天： HH:mm
// 昨天： 昨日 HH:mm
// 今年： yyyy-MM-dd HH:mm
// 以前：yyyy-MM-dd HH:mm
/// 此刻的时间格式
+(NSString *)getFormatDynamicDate:(NSString *)dateStr{
    
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
    [dateFormatter setTimeZone:[NSTimeZone systemTimeZone]];
    
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init] ;
    [formatter setTimeZone:[NSTimeZone systemTimeZone]];
    [formatter setDateFormat:@"yyyy-MM-dd HH:mm:ss"];
    NSDate *date = [formatter dateFromString:dateStr];
    
    NSInteger timeInterval = -[date timeIntervalSinceNow];
     if ([date isToday] && timeInterval < 60 *60 ) {//一分钟
         if ((timeInterval / 60) == 0) {
             return [NSString stringWithFormat:@"刚刚"];
         }else{
             return [NSString stringWithFormat:@"%@分钟前",@(timeInterval / 60)];
         }
     }else if ([date isToday] && timeInterval >=60 *60 && timeInterval < 60 *60 *2 ){
         return @"1小时前";
     }else if ([date isToday] && timeInterval >= 60 *60*2 && timeInterval < 60 *60 *3 ){
         return @"2小时前";
     }else if ([date isToday] && timeInterval >= 3600 *3){
         [dateFormatter setDateFormat:@"HH:mm"];
         return [NSString stringWithFormat:@"今天 %@",[dateFormatter stringFromDate:date]];
     }else if ([date isYesterday]) {//昨天
        [dateFormatter setDateFormat:@"HH:mm"];
        return [NSString stringWithFormat:@"昨天 %@",[dateFormatter stringFromDate:date]];
    }else if([date isThisYear]){//
        [dateFormatter setDateFormat:@"MM-dd HH:mm"];
        return [NSString stringWithFormat:@"%@",[dateFormatter stringFromDate:date]];
    } else {//
        [dateFormatter setDateFormat:@"yyyy-MM-dd HH:mm"];
        return [NSString stringWithFormat:@"%@",[dateFormatter stringFromDate:date]];
    }
}


-(CGSize)getSizeOfStringWihtFont:(int)fontSize addMaxSize:(CGSize)maxSize

{

CGSize size=[self boundingRectWithSize:maxSize options:NSStringDrawingUsesLineFragmentOrigin|NSStringDrawingUsesFontLeading attributes:@{NSFontAttributeName: [UIFont systemFontOfSize:fontSize]} context:nil].size;

return size;

}

+ (NSString *)removeTheHtmlFromString:(NSString *)htmlString {
    
     NSScanner * scanner = [NSScanner scannerWithString:htmlString];
     NSString * text = nil;
      while([scanner isAtEnd]==NO) {
          //找到标签的起始位置
         [scanner scanUpToString:@"<" intoString:nil];
        //找到标签的结束位置
        [scanner scanUpToString:@">" intoString:&text];
         //替换字符
         htmlString = [htmlString stringByReplacingOccurrencesOfString:[NSString stringWithFormat:@"%@>",text] withString:@""];
     }
     return htmlString;
}


@end
