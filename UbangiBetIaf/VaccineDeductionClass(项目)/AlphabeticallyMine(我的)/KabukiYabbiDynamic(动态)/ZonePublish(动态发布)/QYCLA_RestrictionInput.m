
#import "QYCLA_RestrictionInput.h"

@implementation QYCLA_RestrictionInput

+ (void)qyFunc_restrictionInputTextField:(UITextField *)inputClass maxNumber:(NSInteger)maxNumber showView:(UIView *)showView showErrorMessage:(NSString *)errorMessage
{
    
    NSString *toBeString = inputClass.text;
    
    NSString *lang = [[inputClass textInputMode] primaryLanguage]; 
    if([lang isEqualToString:kHMD("zh-Hans")]) { 

        UITextRange *selectedRange = [inputClass markedTextRange];
        UITextPosition *position = [inputClass positionFromPosition:selectedRange.start offset:0];
        if(!position) {
            NSString *getStr = [self getSubString:toBeString maxNumber:maxNumber];
            if(getStr && getStr.length > 0) {
                inputClass.text = getStr;
                [Toast showTipsViewWithString:errorMessage];
                
                kLog(@"%@", inputClass.text);
            }
        }
    } else{
        NSString *getStr = [self getSubString:toBeString maxNumber:maxNumber];
        if(getStr && getStr.length > 0) {
            inputClass.text= getStr;
            [Toast showTipsViewWithString:errorMessage];
            kLog(@"%@",inputClass.text);
        }
    }
    
    if (inputClass.text.length > maxNumber) {
        inputClass.text = [inputClass.text substringWithRange:NSMakeRange(0, maxNumber)];
    }
}

+ (void)qyFunc_restrictionInputTextView:(UITextView *)inputClass maxNumber:(NSInteger)maxNumber showView:(UIView *)showView showErrorMessage:(NSString *)errorMessage
{
    NSString *toBeString = inputClass.text;
    
    if (![self isInputRuleAndBlank:toBeString]) {
        inputClass.text = [self disable_emoji:toBeString];
        return;
    }
    
    NSString *lang = [[inputClass textInputMode] primaryLanguage]; 
    if([lang isEqualToString:kHMD("zh-Hans")]) { 

        UITextRange *selectedRange = [inputClass markedTextRange];
        UITextPosition *position = [inputClass positionFromPosition:selectedRange.start offset:0];
        if(!position) {
            NSString *getStr = [self getSubString:toBeString maxNumber:maxNumber];
            if(getStr && getStr.length > 0) {
                inputClass.text = getStr;
                [Toast showTipsViewWithString:errorMessage];
                
                kLog(@"%@", inputClass.text);
            }
        }
    } else{
        NSString *getStr = [self getSubString:toBeString maxNumber:maxNumber];
        if(getStr && getStr.length > 0) {
            inputClass.text= getStr;
            [Toast showTipsViewWithString:errorMessage];
            kLog(@"%@",inputClass.text);
        }
    }
}




+ (NSString *)getSubString:(NSString*)string maxNumber:(NSInteger)maxNumber
{
    NSStringEncoding encoding = CFStringConvertEncodingToNSStringEncoding(kCFStringEncodingGB_18030_2000);
    NSData* data = [string dataUsingEncoding:encoding];
    NSInteger length = [data length];
    if (length > maxNumber) {
        NSData *data1 = [data subdataWithRange:NSMakeRange(0, maxNumber)];
        NSString *content = [[NSString alloc] initWithData:data1 encoding:encoding];
        if (!content || content.length == 0) {
            data1 = [data subdataWithRange:NSMakeRange(0, maxNumber - 1)];
            content =  [[NSString alloc] initWithData:data1 encoding:encoding];
        }
        return content;
    }
    return nil;
}





+ (BOOL)isInputRuleAndBlank:(NSString *)qyParm_str {
    NSPredicate *pred = [NSPredicate predicateWithFormat:@"SELF MATCHES %@", @"^[➋➌➍➎➏➐➑➒a-zA-Z\u4E00-\u9FA5\\d]*$"];
    BOOL qyParm_isMatch = [pred evaluateWithObject:qyParm_str];
    return qyParm_isMatch;
}

+ (NSString *)disable_emoji:(NSString *)text{
    NSRegularExpression *regex = [NSRegularExpression regularExpressionWithPattern:
                                  @"[^\\u0020-\\u007E\\u00A0-\\u00BE\\u2E80-\\uA4CF\\uF900-\\uFAFF\\uFE30-\\uFE4F\\uFF00-\\uFFEF\\u0080-\\u009F\\u2000-\\u201f\r\n]" options:NSRegularExpressionCaseInsensitive error:nil];

    NSString *modifiedString = [regex stringByReplacingMatchesInString:text
                                                               options:0
                                                                 range:NSMakeRange(0, [text length])
                                                          withTemplate:@""];




    return modifiedString;
}

@end
